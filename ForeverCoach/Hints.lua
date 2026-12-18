-- Smarter live hints.
--   * One hint at a time: each second the most important candidate wins; calmer pacing for tips.
--   * Learns: hints you act on stay, hints you keep ignoring show up less often.
--   * New situations: interrupt the target's cast, execute range, reactive abilities (Overpower,
--     Revenge, ...), Clearcasting procs, threat warnings, tank taunts, and health dropping fast.
--   * Detail levels (all / important / urgent), muting, optional sound for urgent hints.
local FC = ForeverCoach
local function clean(v) if FC.Clean then return FC.Clean(v) end return v end
local function db() ForeverCoachDB = ForeverCoachDB or {}; return ForeverCoachDB end
local function known(n) return FC.spellIndex and FC.spellIndex[n] end
local function ready(n) return known(n) and FC.SpellReady(n) end

-- ------------------------------------------------------------ levels, muting, learning
local LEVELS = { all = 3, important = 2, urgent = 1 }
function FC.HintLevel() return db().hintLevel or "all" end
function FC.HintLevelOk(prio) return (prio or 3) <= (LEVELS[FC.HintLevel()] or 3) end

function FC.HintMuted(key, spell)
  local m = db().hintMuted
  if not m then return false end
  return m[key] or (spell and m["spell:" .. spell]) or false
end

local function stats() db().hintStats = db().hintStats or {}; return db().hintStats end

-- Hints you nearly always ignore come back three times less often (urgent ones never back off).
function FC.HintBackoff(key, prio)
  if (prio or 3) <= 1 then return 1 end
  local s = stats()[key]
  if s and s.shown >= 6 and (s.followed or 0) / s.shown < 0.15 then return 3 end
  return 1
end

local pending = {}   -- spell -> { key, at }
function FC.HintShown(key, spell, prio)
  local s = stats()[key] or { shown = 0, followed = 0, text = nil }
  s.shown = s.shown + 1
  s.text = FC.lastHint and FC.lastHint.msg or s.text
  s.spell = spell
  stats()[key] = s
  if spell then pending[spell] = { key = key, at = GetTime() } end
  if db().hintSound and (prio or 3) == 1 and PlaySound then
    pcall(PlaySound, (SOUNDKIT and SOUNDKIT.RAID_WARNING) or 8959)
  end
end

-- Called when you cast something: did it follow a hint?
function FC.HintCast(spell)
  local p = spell and pending[spell]
  if p and GetTime() - p.at <= 8 then
    local s = stats()[p.key]
    if s then s.followed = (s.followed or 0) + 1 end
  end
  if spell then pending[spell] = nil end
end

-- ------------------------------------------------------------ the scheduler
local lastShown, lastPrio = 0, 3
local function gap(prio)
  if prio == 1 then return 0 end
  if prio == 2 then return 2 end
  return 4
end
function FC.HintPick(cands)
  if not cands or #cands == 0 then return end
  table.sort(cands, function(a, b) if a.prio ~= b.prio then return a.prio < b.prio end return a.n < b.n end)
  local c = cands[1]
  local t = GetTime()
  if t - lastShown < gap(c.prio) and not (c.prio < lastPrio) then return end
  lastShown, lastPrio = t, c.prio
  FC.HintEmit(c.key, c.msg, c.prio, c.spell)
end

-- ------------------------------------------------------------ helpers
function FC.TargetHealthFrac()
  local ok, h, m = pcall(function() return clean(UnitHealth("target")), clean(UnitHealthMax("target")) end)
  if not ok or type(h) ~= "number" or type(m) ~= "number" or m <= 0 then return nil end
  return h / m
end

local function enemyTarget()
  local ok, r = pcall(function() return UnitExists("target") and UnitCanAttack("player", "target") and not UnitIsDead("target") end)
  return ok and r
end

local function usable(n)
  if not known(n) then return false end
  local ok, u, noMana
  if C_Spell and C_Spell.IsSpellUsable then ok, u, noMana = pcall(C_Spell.IsSpellUsable, n)
  elseif IsUsableSpell then ok, u, noMana = pcall(IsUsableSpell, n) end
  if not ok then return false end
  u = clean(u)
  return u and true or false
end

-- "yes", "no" or "unknown" (some clients hide cooldowns during combat)
local function readyState(n)
  local info = FC.spellIndex and FC.spellIndex[n]
  if not info then return "no" end
  if FC.SpellReady(n) then return "yes" end
  local start
  pcall(function()
    if C_Spell and C_Spell.GetSpellCooldown then
      local cd = C_Spell.GetSpellCooldown(info.id or n)
      start = cd and cd.startTime
    elseif GetSpellCooldown then
      start = GetSpellCooldown(info.book or n, info.book and (BOOKTYPE_SPELL or "spell") or nil)
    end
  end)
  if start ~= nil and clean(start) == nil then return "unknown" end
  return "no"
end

-- First ready spell; if none is known to be ready but readiness is hidden, returns name, true.
local function firstReady(list, needUsable)
  local maybe
  for _, n in ipairs(list) do
    local st = readyState(n)
    if st == "yes" and (not needUsable or usable(n)) then return n, false end
    if st == "unknown" and not maybe and (not needUsable or usable(n)) then maybe = n end
  end
  if maybe then return maybe, true end
end
local function useText(n, unsure) return n .. (unsure and " (if it's ready)" or "") end

local function role()
  local _, class = UnitClass("player")
  local spec = FC.GetSpec()
  local form = FC.ActiveForm and FC.ActiveForm() or ""
  local R = FC.ROLES or {}
  local r = R[(class or "") .. "|" .. spec .. "|" .. form] or R[(class or "") .. "|" .. spec] or ""
  if string.find(r, "^Tank") then return "tank" end
  if string.find(r, "^Healer") then return "healer" end
  return "dps"
end
FC.PlayerRole = role

local INTERRUPTS = { "Kick", "Pummel", "Shield Bash", "Earth Shock", "Counterspell", "Feral Charge", "Bash", "Silence",
  "Hammer of Justice", "Concussion Blow", "Intimidation", "War Stomp", "Spell Lock", "Scatter Shot" }
local EXECUTES = { "Execute", "Hammer of Wrath", "Shadowburn", "Ferocious Bite", "Eviscerate", "Drain Soul" }
local REACTIVE = {
  Overpower = "the target dodged", Revenge = "you blocked, dodged or parried", Riposte = "you parried",
  Counterattack = "you parried", ["Mongoose Bite"] = "the target dodged",
}
local TAUNTS = { "Taunt", "Growl", "Mocking Blow", "Challenging Shout", "Challenging Roar" }
local DROPS = { "Feign Death", "Fade", "Vanish", "Cower", "Soulshatter" }
local DEFENSIVES = { "Shield Wall", "Last Stand", "Barkskin", "Frenzied Regeneration", "Evasion", "Divine Shield",
  "Divine Protection", "Lay on Hands", "Ice Block", "Ice Barrier", "Power Word: Shield", "Desperate Prayer",
  "Death Coil", "Nature's Swiftness", "Templar's Bulwark", "Deterrence" }

-- ------------------------------------------------------------ each second in combat
local hpHist = {}
function FC.HintsTick()
  local t = GetTime()
  local hostile = enemyTarget()

  -- 1. Interrupt the target's cast
  if hostile then
    local ok, name, _, _, _, _, _, _, notInt = pcall(UnitCastingInfo, "target")
    if not (ok and clean(name)) and UnitChannelInfo then
      local ok2, cname, _, _, _, _, _, cnotInt = pcall(UnitChannelInfo, "target")
      if ok2 then name, notInt = cname, cnotInt; ok = true end
    end
    name, notInt = clean(name), clean(notInt)
    if ok and type(name) == "string" and not notInt then
      local int, unsure = firstReady(INTERRUPTS)
      if int then FC.Hint("interrupt", "Target is casting " .. name .. ". Interrupt it with " .. useText(int, unsure) .. "!", 3, 1, int) end
    end
  end

  -- 2. Health dropping fast
  local hp = FC.HealthFrac and FC.HealthFrac()
  if hp then
    table.insert(hpHist, { t = t, hp = hp })
    while hpHist[1] and t - hpHist[1].t > 3.5 do table.remove(hpHist, 1) end
    local drop = hpHist[1] and (hpHist[1].hp - hp) or 0
    if drop >= 0.3 and hp < 0.7 then
      local d, unsure = firstReady(DEFENSIVES)
      FC.Hint("hpfall", string.format("You lost %d%% health in 3 seconds. ", math.floor(drop * 100)) ..
        (d and ("Use " .. useText(d, unsure) .. " now.") or "Back off, heal or use a potion."), 8, 1, d)
    end
  end

  -- 3. Threat (groups only, where the client supports it)
  if hostile and IsInGroup and IsInGroup() then
    local r = role()
    if r == "tank" then
      local ok, onMe = pcall(function() return UnitExists("targettarget") and UnitIsUnit("targettarget", "player") end)
      local ok2, other = pcall(function() return UnitExists("targettarget") and not UnitIsUnit("targettarget", "player") and UnitIsFriend("player", "targettarget") end)
      if ok and ok2 and not onMe and other then
        local tn, unsure = firstReady(TAUNTS)
        if tn then FC.Hint("taunt", "Your target is attacking a party member. " .. useText(tn, unsure) .. " it back!", 4, 1, tn) end
      end
    elseif UnitDetailedThreatSituation then
      local ok, tanking, _, pct = pcall(UnitDetailedThreatSituation, "player", "target")
      tanking, pct = clean(tanking), clean(pct)
      if ok and not tanking and type(pct) == "number" and pct >= 90 then
        local dropper, unsure = firstReady(DROPS)
        FC.Hint("threat", string.format("You're at %d%% threat and about to pull the enemy. ", math.floor(pct)) ..
          (dropper and ("Use " .. useText(dropper, unsure) .. " or ease off.") or "Ease off for a moment."), 5, 1, dropper)
      end
    end
  end

  if not hostile then return end
  local th = FC.TargetHealthFrac()

  -- 4. Reactive abilities that just lit up
  for n, why in pairs(REACTIVE) do
    if ready(n) and usable(n) then
      FC.Hint("react" .. n, n .. " is usable now (" .. why .. "). Use it before it goes away.", 4, 2, n)
    end
  end

  -- 5. Execute range
  if th and th < 0.2 then
    for _, n in ipairs(EXECUTES) do
      if readyState(n) ~= "no" and usable(n) then
        local cp = 5
        if n == "Ferocious Bite" or n == "Eviscerate" then
          local okc, c = pcall(function() return GetComboPoints and GetComboPoints("player", "target") or 5 end)
          cp = (okc and clean(c)) or 0
        end
        if cp >= 3 then
          FC.Hint("exec", "Target is under 20% health. Finish it with " .. n .. ".", 6, 2, n)
          break
        end
      end
    end
  end

  -- 6. Free-cast procs
  if FC.FindAura then
    local c = FC.FindAura("player", "Clearcasting", "HELPFUL")
    if c then FC.Hint("cc", "Clearcasting: your next ability costs nothing. Use your most expensive one.", 6, 2) end
  end
end

-- ------------------------------------------------------------ commands and summaries
function FC.HintMuteLast()
  local h = FC.lastHint
  if not h then FC.Print("No hint has been shown yet.") return end
  db().hintMuted = db().hintMuted or {}
  db().hintMuted[h.key] = true
  FC.Print("Muted: \"" .. h.msg .. "\". /fc hints unmute brings all hints back.")
end

function FC.HintMuteWord(word)
  word = string.lower(word or "")
  if word == "" then return 0 end
  db().hintMuted = db().hintMuted or {}
  local n = 0
  for key, s in pairs(stats()) do
    if string.find(string.lower(key), word, 1, true) or (s.text and string.find(string.lower(s.text), word, 1, true)) then
      db().hintMuted[key] = true; n = n + 1
    end
  end
  for name in pairs(FC.spellIndex or {}) do
    if string.lower(name) == word then db().hintMuted["spell:" .. name] = true; n = n + 1 end
  end
  return n
end

function FC.HintUnmute() db().hintMuted = {} end

function FC.HintSummary()
  local out = {}
  local list, shown, followed = {}, 0, 0
  for key, s in pairs(stats()) do
    if s.spell then shown = shown + s.shown; followed = followed + (s.followed or 0) end
    table.insert(list, { key = key, s = s })
  end
  if shown > 0 then
    table.insert(out, string.format("You acted on %d%% of the hints that named a spell (%d of %d).", math.floor(100 * followed / shown), followed, shown))
  end
  table.sort(list, function(a, b) return (a.s.shown - (a.s.followed or 0)) > (b.s.shown - (b.s.followed or 0)) end)
  local n = 0
  for _, e in ipairs(list) do
    if n < 3 and e.s.spell and e.s.shown >= 3 and (e.s.followed or 0) / e.s.shown < 0.3 then
      table.insert(out, string.format("- You often skip: %s (acted on %d of %d)", e.s.text or e.key, e.s.followed or 0, e.s.shown))
      n = n + 1
    end
  end
  local muted = {}
  for k in pairs(db().hintMuted or {}) do table.insert(muted, k) end
  if #muted > 0 then table.insert(out, "Muted hints: " .. #muted .. ". Say \"unmute hints\" or type /fc hints unmute to bring them back.") end
  table.insert(out, "Hint detail: " .. FC.HintLevel() .. ". Change it with /fc hints all, /fc hints important or /fc hints urgent.")
  if #out == 1 then table.insert(out, 1, "No hint history yet. Fight a few enemies with hints on.") end
  return out
end
