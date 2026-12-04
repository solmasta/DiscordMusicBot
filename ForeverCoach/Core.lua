-- ForeverCoach core (Vanilla 1.12 / Lua 5.0)
-- Tracks each fight from combat log chat lines, learns a per-class/spec baseline,
-- and raises live hints when you drift from it.

ForeverCoach = {}
local FC = ForeverCoach

FC.fight = nil
FC.lastActivity = 0
FC.lastSpellSeen = {}   -- spell -> time of last counted cast (this fight)
FC.spellIndex = {}      -- spell -> spellbook index (highest rank)
FC.hintAt = {}          -- throttle per hint key
FC.opts = { hints = true }

local EXPORT_MAX = 20
local MIN_FIGHT = 15
-- Lines for the same spell closer than this are one cast. Channels (Arcane Missiles,
-- Blizzard) tick every 1s, while back-to-back casts are at least a 1.5s GCD apart.
local CAST_MERGE = 1.25

local function now() return GetTime() end

local function trim(s) local r = string.gsub(s, '"', "'") return r end

function FC.Print(msg)
  DEFAULT_CHAT_FRAME:AddMessage("|cff66ccffForeverCoach:|r " .. msg)
end

-- ---------------------------------------------------------------- spec / key
function FC.GetSpec()
  local best, bestPts = "Unspec", 0
  for i = 1, GetNumTalentTabs() do
    local name, _, pts = GetTalentTabInfo(i)
    if name and pts and pts > bestPts then best, bestPts = name, pts end
  end
  return best
end

function FC.GetKey()
  local _, class = UnitClass("player")
  return (class or "?") .. "|" .. FC.GetSpec()
end

function FC.ScanSpellbook()
  FC.spellIndex = {}
  if not GetSpellName then return end  -- newer clients: spellbook API differs
  for i = 1, 300 do
    local name = GetSpellName(i, BOOKTYPE_SPELL)
    if not name then break end
    FC.spellIndex[name] = i
  end
end

-- ---------------------------------------------------------------- fight state
function FC.StartFight()
  if FC.GuideStart then FC.GuideStart() end
  FC.fight = {
    start = now(), stamp = time(),
    dmg = 0, heal = 0, taken = 0, deaths = 0,
    idle = 0, spells = {},
  }
  FC.lastSpellSeen = {}
  FC.lastActivity = now()
end

local function spellRow(name)
  local f = FC.fight
  if not f.spells[name] then f.spells[name] = { c = 0, d = 0, h = 0 } end
  return f.spells[name]
end

-- A "cast" is counted when the same spell hasn't appeared within CAST_MERGE seconds
-- (multi-hit spells, channel ticks and AoE ticks log several lines).
local function noteSpell(name, dmg, heal)
  local f = FC.fight
  if not f then return end
  local t = now()
  local row = spellRow(name)
  if not FC.lastSpellSeen[name] or t - FC.lastSpellSeen[name] > CAST_MERGE then
    row.c = row.c + 1
  end
  FC.lastSpellSeen[name] = t
  row.d = row.d + (dmg or 0)
  row.h = row.h + (heal or 0)
  f.dmg = f.dmg + (dmg or 0)
  f.heal = f.heal + (heal or 0)
  FC.Activity()
end

function FC.Activity()
  local f = FC.fight
  local t = now()
  if f then
    local gap = t - FC.lastActivity
    if gap > 2.5 then f.idle = f.idle + (gap - 1.5) end
  end
  FC.lastActivity = t
end

-- ---------------------------------------------------------------- log parsing
local function num(s) return tonumber(s) or 0 end

function FC.ParseOutgoing(msg)
  -- Spell hits / crits
  local _, _, spell, tgt, amt = string.find(msg, "^Your (.-) hits (.-) for (%d+)")
  if not spell then _, _, spell, tgt, amt = string.find(msg, "^Your (.-) crits (.-) for (%d+)") end
  if spell then noteSpell(spell, num(amt), 0) return end
  -- White damage
  local _, _, t2, a2 = string.find(msg, "^You hit (.-) for (%d+)")
  if not t2 then _, _, t2, a2 = string.find(msg, "^You crit (.-) for (%d+)") end
  if t2 then
    local f = FC.fight
    if f then f.dmg = f.dmg + num(a2); local r = spellRow("Auto Attack"); r.d = r.d + num(a2) end
    FC.Activity() return
  end
  -- DoT ticks: "Wolf suffers 12 Nature damage from your Insect Swarm."
  local _, _, tt, am3, sc, sp = string.find(msg, "^(.-) suffers (%d+) (.-) damage from your (.-)%.")
  if sp then
    local f = FC.fight
    if f then f.dmg = f.dmg + num(am3); local r = spellRow(sp); r.d = r.d + num(am3) end
    return
  end
  -- Casts with no damage line (buffs, CC, etc.)
  local _, _, cs = string.find(msg, "^You cast (.-) on")
  if not cs then _, _, cs = string.find(msg, "^You cast (.-)%.") end
  if not cs then _, _, cs = string.find(msg, "^You perform (.-) on") end
  if cs then noteSpell(cs, 0, 0) return end
end

function FC.ParseHeal(msg)
  local _, _, spell, tgt, amt = string.find(msg, "^Your (.-) critically heals (.-) for (%d+)")
  if not spell then _, _, spell, tgt, amt = string.find(msg, "^Your (.-) heals (.-) for (%d+)") end
  if spell then noteSpell(spell, 0, num(amt)) return end
  -- HoT ticks
  local _, _, a1, s1 = string.find(msg, "^You gain (%d+) health from (.-)%.")
  if not s1 then _, _, _, a1, s1 = string.find(msg, "^(.-) gains (%d+) health from your (.-)%.") end
  if s1 and FC.fight then
    local r = spellRow((string.gsub(s1, "^your ", "")))
    r.h = r.h + num(a1)
    FC.fight.heal = FC.fight.heal + num(a1)
  end
end

-- Pet damage (Hunters, Warlocks): counted in total DPS, listed as "Pet: <ability>".
-- Pet lines read "Rex's Claw hits Wolf for 20." / "Rex hits Wolf for 15."
function FC.ParsePet(msg)
  local f = FC.fight
  if not f then return end
  local pn = UnitName("pet")
  if not pn then return end
  local esc = string.gsub(pn, "(%W)", "%%%1")
  local _, _, sp, tgt, amt = string.find(msg, "^" .. esc .. "'s (.-) hits (.-) for (%d+)")
  if not sp then _, _, sp, tgt, amt = string.find(msg, "^" .. esc .. "'s (.-) crits (.-) for (%d+)") end
  if not sp then
    _, _, tgt, amt = string.find(msg, "^" .. esc .. " hits (.-) for (%d+)")
    if not tgt then _, _, tgt, amt = string.find(msg, "^" .. esc .. " crits (.-) for (%d+)") end
    if tgt then sp = "Melee" end
  end
  if not sp then
    _, _, tgt, amt, sp = string.find(msg, "^(.-) suffers (%d+) .- damage from " .. esc .. "'s (.-)%.")
  end
  if sp and amt then
    local r = spellRow("Pet: " .. sp)
    r.d = r.d + num(amt)
    f.dmg = f.dmg + num(amt)
  end
end

function FC.ParseIncoming(msg)
  local _, _, amt = string.find(msg, "hits you for (%d+)")
  if not amt then _, _, amt = string.find(msg, "crits you for (%d+)") end
  if not amt then _, _, amt = string.find(msg, "suffers? (%d+) .- damage") end
  if amt and FC.fight then FC.fight.taken = FC.fight.taken + num(amt) end
end

-- ---------------------------------------------------------------- learning
local function totalCasts(f)
  local n = 0
  for _, r in pairs(f.spells) do n = n + r.c end
  return n
end

function FC.Summarize(f, dur)
  local casts = totalCasts(f)
  local s = {
    dur = dur,
    dps = f.dmg / dur, hps = f.heal / dur, dtps = f.taken / dur,
    idle = math.min(100, 100 * f.idle / dur),
    deaths = f.deaths, casts = casts, spells = {},
  }
  for name, r in pairs(f.spells) do
    s.spells[name] = {
      c = r.c, d = r.d, h = r.h,
      share = casts > 0 and (100 * r.c / casts) or 0,
      iv = r.c > 1 and (dur / r.c) or 0,
    }
  end
  return s
end

local function ema(old, new, n)
  if not old then return new end
  local a = n < 5 and (1 / (n + 1)) or 0.2
  return old + (new - old) * a
end

function FC.Learn(key, s)
  local db = ForeverCoachDB
  db.baselines = db.baselines or {}
  local b = db.baselines[key]
  if not b then b = { n = 0, dps = 0, hps = 0, idle = 0, bestDps = 0, spells = {} } db.baselines[key] = b end
  b.dps = ema(b.dps, s.dps, b.n)
  b.hps = ema(b.hps, s.hps, b.n)
  b.idle = ema(b.idle, s.idle, b.n)
  if s.mana then b.mana = ema(b.mana, s.mana, b.n) end
  if s.dps > b.bestDps then b.bestDps = s.dps end
  for name, r in pairs(s.spells) do
    local bs = b.spells[name]
    if not bs then bs = { share = r.share, iv = r.iv, seen = 0 } b.spells[name] = bs end
    bs.seen = bs.seen + 1
    bs.share = ema(bs.share, r.share, b.n)
    if r.iv > 0 then bs.iv = (bs.iv and bs.iv > 0) and ema(bs.iv, r.iv, b.n) or r.iv end
  end
  b.n = b.n + 1
end

-- Compare a finished fight to the baseline *before* it was learned.
function FC.Compare(key, s)
  local b = ForeverCoachDB.baselines and ForeverCoachDB.baselines[key]
  local out = {}
  if not b or b.n < 3 then return out end
  if b.dps > 0 and s.dps < b.dps * 0.85 and s.dps > 0 then
    table.insert(out, string.format("DPS %.0f is %d%% below your usual %.0f.", s.dps, 100 - 100 * s.dps / b.dps, b.dps))
  end
  if s.idle > b.idle + 10 then
    table.insert(out, string.format("Idle time %.0f%% (usually %.0f%%).", s.idle, b.idle))
  end
  for name, bs in pairs(b.spells) do
    if bs.share >= 8 and bs.seen >= 3 then
      local cur = s.spells[name]
      if not cur or cur.share < bs.share * 0.3 then
        table.insert(out, "You usually use " .. name .. " here; it barely showed up.")
      end
    end
  end
  return out
end

function FC.Export(key, s)
  local db = ForeverCoachDB
  db.export = db.export or {}
  local parts = {}
  for name, r in pairs(s.spells) do
    table.insert(parts, string.format('{"n":"%s","c":%d,"d":%d,"h":%d}', trim(name), r.c, r.d, r.h))
  end
  local _, class = UnitClass("player")
  local json = string.format(
    '{"id":%d,"class":"%s","spec":"%s","level":%d,"zone":"%s","dur":%.1f,"dps":%.1f,"hps":%.1f,"dtps":%.1f,"idle":%.1f,"deaths":%d,"spells":[%s]}',
    FC.fight.stamp, class or "?", trim(FC.GetSpec()), UnitLevel("player"), trim(GetRealZoneText() or ""),
    s.dur, s.dps, s.hps, s.dtps, s.idle, s.deaths, table.concat(parts, ","))
  table.insert(db.export, json)
  while table.getn(db.export) > EXPORT_MAX do table.remove(db.export, 1) end
  -- baselines as one compact JSON string per key
  db.exportBaselines = {}
  for k, b in pairs(db.baselines or {}) do
    local sp = {}
    for name, bs in pairs(b.spells) do
      if bs.share >= 2 then
        table.insert(sp, string.format('{"n":"%s","share":%.1f,"iv":%.1f}', trim(name), bs.share, bs.iv or 0))
      end
    end
    table.insert(db.exportBaselines, string.format(
      '{"key":"%s","n":%d,"dps":%.1f,"hps":%.1f,"idle":%.1f,"best":%.1f,"spells":[%s]}',
      trim(k), b.n, b.dps, b.hps, b.idle, b.bestDps, table.concat(sp, ",")))
  end
end

function FC.EndFight()
  local f = FC.fight
  if not f then return end
  local dur = now() - f.start
  FC.fight = nil
  if dur < MIN_FIGHT then return end
  local key = FC.GetKey()
  local s = FC.Summarize(f, dur)
  if UnitPowerType("player") == 0 and UnitManaMax("player") > 0 then
    s.mana = 100 * UnitMana("player") / UnitManaMax("player")
  end
  ForeverCoachDB.hist = ForeverCoachDB.hist or {}
  table.insert(ForeverCoachDB.hist, { k = key, dps = s.dps, idle = s.idle, d = s.deaths, m = s.mana })
  while table.getn(ForeverCoachDB.hist) > 30 do table.remove(ForeverCoachDB.hist, 1) end
  FC.fight = f -- Export reads stamp
  local notes = FC.Compare(key, s)
  FC.Learn(key, s)
  FC.Export(key, s)
  FC.fight = nil
  ForeverCoachDB.last = s
  ForeverCoachDB.lastKey = key
  FC.Print(string.format("Fight %.0fs  DPS %.0f  HPS %.0f  idle %.0f%%", s.dur, s.dps, s.hps, s.idle))
  for i = 1, table.getn(notes) do FC.Print("- " .. notes[i]) end
  if table.getn(notes) > 0 and FC.UI then FC.UI.Show(notes[1]) end
end

-- ---------------------------------------------------------------- live hints
function FC.Hint(key, msg, cooldown)
  if not FC.opts.hints then return end
  local t = now()
  if FC.hintAt[key] and t - FC.hintAt[key] < (cooldown or 8) then return end
  FC.hintAt[key] = t
  if FC.UI then FC.UI.Show(msg) end
end

local function watched(name)
  local w = ForeverCoachAdvice and ForeverCoachAdvice.watch
  if not w then return false end
  for i = 1, table.getn(w) do if w[i] == name then return true end end
  return false
end

function FC.Tick()
  local f = FC.fight
  if not f then return end
  local t = now()
  if t - FC.lastActivity > 3 and UnitAffectingCombat("player") then
    FC.Hint("idle", "Idle - keep your rotation going!", 6)
  end
  if FC.GuideTick then FC.GuideTick() end
  if UnitHealth("player") / math.max(1, UnitHealthMax("player")) < 0.25 then
    FC.Hint("lowhp", "Low health!", 5)
  end
  local b = ForeverCoachDB.baselines and ForeverCoachDB.baselines[FC.GetKey()]
  if not b or b.n < 3 then return end
  for name, bs in pairs(b.spells) do
    local minIv = watched(name) and 5 or 8
    if bs.seen >= 3 and bs.iv and bs.iv >= minIv and (bs.share >= 3 or watched(name)) then
      local last = FC.lastSpellSeen[name] or f.start
      local idx = FC.spellIndex[name]
      if idx and t - last > bs.iv * 1.5 then
        local start = GetSpellCooldown(idx, BOOKTYPE_SPELL)
        if start == 0 then FC.Hint("cd" .. name, name .. " is ready - use it!", 10) end
      end
    end
  end
end

-- ---------------------------------------------------------------- events
local frame = CreateFrame("Frame", "ForeverCoachFrame")
local events = {
  "VARIABLES_LOADED", "PLAYER_ENTERING_WORLD", "PLAYER_REGEN_DISABLED", "PLAYER_REGEN_ENABLED",
  "PLAYER_DEAD", "SPELLS_CHANGED", "CHARACTER_POINTS_CHANGED",
  "CHAT_MSG_COMBAT_SELF_HITS", "CHAT_MSG_SPELL_SELF_DAMAGE", "CHAT_MSG_SPELL_PERIODIC_CREATURE_DAMAGE",
  "CHAT_MSG_SPELL_PERIODIC_HOSTILEPLAYER_DAMAGE", "CHAT_MSG_SPELL_SELF_BUFF",
  "CHAT_MSG_SPELL_PERIODIC_SELF_BUFFS", "CHAT_MSG_SPELL_PERIODIC_FRIENDLYPLAYER_BUFFS",
  "CHAT_MSG_COMBAT_CREATURE_VS_SELF_HITS", "CHAT_MSG_SPELL_CREATURE_VS_SELF_DAMAGE",
  "CHAT_MSG_SPELL_PERIODIC_SELF_DAMAGE", "CHAT_MSG_COMBAT_PET_HITS", "CHAT_MSG_SPELL_PET_DAMAGE",
}
for i = 1, table.getn(events) do frame:RegisterEvent(events[i]) end

local elapsed = 0
frame:SetScript("OnUpdate", function(self_, p1_) local this = self_ or this; local arg1 = p1_ or arg1
  elapsed = elapsed + arg1
  if elapsed >= 1 then elapsed = 0; FC.Tick() end
end)

frame:SetScript("OnEvent", function(self_, p1_, p2_) local this = self_ or this; local event = p1_ or event; local arg1 = p2_ or arg1
  if event == "VARIABLES_LOADED" then
    ForeverCoachDB = ForeverCoachDB or {}
    if ForeverCoachDB.hints ~= nil then FC.opts.hints = ForeverCoachDB.hints end
  elseif event == "PLAYER_ENTERING_WORLD" then
    if not FC.announced then
      FC.announced = true
      local ver, build, _, toc = GetBuildInfo()
      FC.Print("loaded (client " .. tostring(ver) .. ", build " .. tostring(build) .. (toc and (", interface " .. tostring(toc)) or "") .. "). Type /fc for commands.")
      if not GetSpellName then FC.Print("This client looks newer than 1.12, so fight tracking is limited. Please tell me the version shown above.") end
    end
    FC.ScanSpellbook()
    FC.ShowAdvice()
  elseif event == "SPELLS_CHANGED" or event == "CHARACTER_POINTS_CHANGED" then
    FC.ScanSpellbook()
  elseif event == "PLAYER_REGEN_DISABLED" then
    FC.StartFight()
  elseif event == "PLAYER_REGEN_ENABLED" then
    FC.EndFight()
  elseif event == "PLAYER_DEAD" then
    if FC.fight then FC.fight.deaths = FC.fight.deaths + 1 end
  elseif string.find(event, "_PET_") then
    FC.ParsePet(arg1)
  elseif string.find(event, "VS_SELF") then
    FC.ParseIncoming(arg1)
  elseif string.find(event, "_BUFF") then
    FC.ParseHeal(arg1)
    FC.ParseOutgoing(arg1)
  elseif string.find(event, "^CHAT_MSG") then
    FC.ParseOutgoing(arg1)
  end
end)

-- Count button presses as activity so channeling / long casts don't read as idle.
local function wrap(name)
  local orig = _G[name]
  if not orig then return end
  if hooksecurefunc then
    hooksecurefunc(name, function() FC.Activity() end)
    return
  end
  _G[name] = (function(a, b, c)
    FC.Activity()
    return orig(a, b, c)
  end)
end
wrap("CastSpellByName")
wrap("CastSpell")
wrap("UseAction")

-- ---------------------------------------------------------------- advice / slash
function FC.ShowAdvice(always)
  local a = ForeverCoachAdvice
  if not a or not a.tips or table.getn(a.tips) == 0 then
    if always then FC.ShowLocalAdvice() end
    return
  end
  FC.Print("AI coach (" .. (a.generated or "?") .. ")" .. ((a.focus and a.focus ~= "") and (" - focus: " .. a.focus) or ""))
  for i = 1, table.getn(a.tips) do FC.Print(i .. ". " .. a.tips[i]) end
end

function FC.Stats()
  local key = FC.GetKey()
  local b = ForeverCoachDB.baselines and ForeverCoachDB.baselines[key]
  if not b then FC.Print("No data for " .. key .. " yet. Fight something for 15s+.") return end
  FC.Print(string.format("%s: %d fights, avg DPS %.0f (best %.0f), HPS %.0f, idle %.0f%%", key, b.n, b.dps, b.bestDps, b.hps, b.idle))
  local list = {}
  for name, bs in pairs(b.spells) do if bs.share >= 1 then table.insert(list, { name, bs.share }) end end
  table.sort(list, function(x, y) return x[2] > y[2] end)
  for i = 1, math.min(6, table.getn(list)) do FC.Print(string.format("  %s %.0f%%", list[i][1], list[i][2])) end
end

SLASH_FOREVERCOACH1 = "/fc"
SLASH_FOREVERCOACH2 = "/forevercoach"
SlashCmdList["FOREVERCOACH"] = function(msg)
  msg = string.lower(msg or "")
  if msg == "" or msg == "ui" or msg == "window" then FC.UI.Toggle()
  elseif msg == "help" then
    FC.Print("/fc (window) | advice | build | stats | minimap | hints on|off | reset")
  elseif msg == "advice" then FC.ShowAdvice(true)
  elseif msg == "stats" then FC.Stats()
  elseif msg == "build" or msg == "gear" then FC.ShowBuild()
  elseif msg == "hints on" then FC.opts.hints = true; ForeverCoachDB.hints = true; FC.Print("Live hints on.")
  elseif msg == "hints off" then FC.opts.hints = false; ForeverCoachDB.hints = false; FC.Print("Live hints off.")
  elseif msg == "minimap" then
    if FC.MinimapReset then FC.MinimapReset() end
  elseif msg == "reset" then
    ForeverCoachDB.baselines = {}; ForeverCoachDB.export = {}; ForeverCoachDB.exportBaselines = {}
    FC.Print("Learning data cleared.")
  else
    FC.Print("/fc advice | build | stats | minimap | hints on|off | reset   (use /reload after a session so the companion can read your data)")
  end
end
