-- ForeverCoach core: modern Classic-era client (Interface 16001, Lua 5.1).
-- Tracks fights from the combat log, learns a per-class/spec baseline from your own play,
-- and raises live hints.

ForeverCoach = ForeverCoach or {}
local FC = ForeverCoach

FC.fight = nil
FC.lastActivity = 0
FC.lastCast = {}      -- spell name -> time of last cast this fight
FC.spellIndex = {}    -- spell name -> { id=, book=, rank= }
FC.hintAt = {}
FC.opts = { hints = true }
FC.guid = nil
FC.petGUID = nil

local EXPORT_MAX = 20
local MIN_FIGHT = 15

local function now() return GetTime() end
local function q(s) return (string.gsub(s or "", '"', "'")) end
local function num(v) if v == nil or (issecretvalue and issecretvalue(v)) then return 0 end return tonumber(v) or 0 end

-- Some clients hide values in combat ("secret numbers"): arithmetic or comparisons on them raise errors.
-- Every read of a game value goes through these helpers; a hidden value reads as nil and the hint is skipped.
local issecret = issecretvalue or function() return false end
FC.IsSecret = issecret
local function clean(v)
  if v == nil or issecret(v) then return nil end
  return v
end
FC.Clean = clean

function FC.Print(msg)
  DEFAULT_CHAT_FRAME:AddMessage("|cff66ccffForeverCoach:|r " .. msg)
end

-- ------------------------------------------------------------ API helpers
function FC.SpellName(id)
  if C_Spell and C_Spell.GetSpellName then return C_Spell.GetSpellName(id) end
  if GetSpellInfo then return (GetSpellInfo(id)) end
end

-- Talent tab info differs between client generations (name first vs id first).
function FC.TabInfo(i)
  local a, b, c, d, e = GetTalentTabInfo(i)
  if type(a) == "number" then return b, e or 0 end
  return a, c or 0
end

function FC.GetSpec()
  local best, bestPts = "Unspec", 0
  if GetNumTalentTabs then
    for i = 1, GetNumTalentTabs() do
      local name, pts = FC.TabInfo(i)
      if name and pts > bestPts then best, bestPts = name, pts end
    end
  end
  return best
end

function FC.GetKey()
  local _, class = UnitClass("player")
  return (class or "?") .. "|" .. FC.GetSpec()
end

-- Returns cur, max, powerType; cur/max are nil while hidden.
function FC.Power()
  local cur = UnitPower and clean(UnitPower("player")) or nil
  local max = UnitPowerMax and clean(UnitPowerMax("player")) or nil
  local ptype = UnitPowerType and clean((UnitPowerType("player"))) or nil
  return cur, max, ptype
end

function FC.ManaPct()
  local cur, max, ptype = FC.Power()
  if cur and max and ptype == 0 and max > 0 then return 100 * cur / max end
  return nil
end

-- Health as a fraction 0..1, or nil while hidden.
function FC.HealthFrac()
  local h = clean(UnitHealth("player"))
  local m = clean(UnitHealthMax("player"))
  if not h or not m or m <= 0 then return nil end
  return h / m
end

function FC.MaxHealth()
  return clean(UnitHealthMax("player"))
end

function FC.ScanSpellbook()
  local idx = {}
  pcall(function()
    if C_SpellBook and C_SpellBook.GetNumSpellBookSkillLines then
      local bank = (Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player) or 0
      for line = 1, C_SpellBook.GetNumSpellBookSkillLines() do
        local li = C_SpellBook.GetSpellBookSkillLineInfo(line)
        if li then
          for i = li.itemIndexOffset + 1, li.itemIndexOffset + li.numSpellBookItems do
            local info = C_SpellBook.GetSpellBookItemInfo(i, bank)
            if info and info.name then
              local _, sub = C_SpellBook.GetSpellBookItemName(i, bank)
              idx[info.name] = { id = info.spellID, rank = sub or "" }
            end
          end
        end
      end
    elseif GetNumSpellTabs then
      local getName = GetSpellBookItemName or GetSpellName
      local book = BOOKTYPE_SPELL or "spell"
      for tab = 1, GetNumSpellTabs() do
        local _, _, offset, count = GetSpellTabInfo(tab)
        for i = offset + 1, offset + count do
          local n, sub = getName(i, book)
          if n then idx[n] = { book = i, rank = sub or "" } end
        end
      end
    end
  end)
  if next(idx) then FC.spellIndex = idx end
end

function FC.SpellID(name)
  local info = FC.spellIndex[name]
  if info and info.id then return info.id end
  if C_Spell and C_Spell.GetSpellInfo then
    local ok, t = pcall(C_Spell.GetSpellInfo, name)
    if ok and type(t) == "table" then return t.spellID end
  end
  if GetSpellInfo then
    local ok, _, _, _, _, _, _, id = pcall(GetSpellInfo, name)
    if ok then return id end
  end
end

-- Base cooldown in seconds (nil when unknown or hidden).
function FC.BaseCooldown(name)
  local id = FC.SpellID(name)
  if not id then return nil end
  local ms
  pcall(function()
    if GetSpellBaseCooldown then ms = GetSpellBaseCooldown(id)
    elseif C_Spell and C_Spell.GetSpellBaseCooldown then ms = C_Spell.GetSpellBaseCooldown(id) end
  end)
  ms = clean(ms)
  if type(ms) == "number" and ms > 0 then return ms / 1000 end
  return nil
end

-- True when the spell is off cooldown (a running global cooldown counts as ready).
function FC.SpellReady(name)
  local info = FC.spellIndex[name]
  if not info then return false end
  local start, dur
  if C_Spell and C_Spell.GetSpellCooldown then
    local cd = C_Spell.GetSpellCooldown(info.id or name)
    if cd then start, dur = cd.startTime, cd.duration end
  elseif GetSpellCooldown then
    if info.book then start, dur = GetSpellCooldown(info.book, BOOKTYPE_SPELL or "spell")
    else start, dur = GetSpellCooldown(name) end
  end
  start, dur = clean(start), clean(dur)
  if not start then return false end
  return start == 0 or (dur or 0) <= 1.5
end

local function auraByIndex(unit, i, filter)
  if C_UnitAuras and C_UnitAuras.GetAuraDataByIndex then
    local d = C_UnitAuras.GetAuraDataByIndex(unit, i, filter)
    if d then return d.name, d.applications or 0, d.expirationTime or 0 end
    return nil
  end
  if UnitAura then
    local name, _, count, _, _, expires = UnitAura(unit, i, filter)
    if name then return name, count or 0, expires or 0 end
  end
end

-- Returns stacks, seconds remaining when found (any of names), else nil.
function FC.FindAura(unit, names, filter)
  if type(names) == "string" then names = { names } end
  for i = 1, 40 do
    local n, count, expires = auraByIndex(unit, i, filter)
    if not n then break end
    n, count, expires = clean(n), clean(count), clean(expires)
    if n then
      for j = 1, #names do
        if n == names[j] then
          local rem = (expires and expires > 0) and (expires - now()) or 9999
          return math.max(count or 1, 1), rem
        end
      end
    end
  end
  return nil
end

-- ------------------------------------------------------------ fight state
local function refreshPet()
  FC.petGUID = UnitExists("pet") and UnitGUID("pet") or nil
end

function FC.StartFight()
  FC.guid = FC.guid or UnitGUID("player")
  refreshPet()
  FC.fight = {
    start = now(), stamp = time(),
    dmg = 0, heal = 0, taken = 0, deaths = 0,
    idle = 0, spells = {}, takenBy = {}, hints = 0,
  }
  FC.lastCast = {}
  FC.lastActivity = now()
  FC.logBuf = {}
  FC.logStart = now()
  if FC.LogReset then pcall(FC.LogReset) end
  if ForeverCoachDB and ForeverCoachDB.logAuto and FC.LogOpen then pcall(FC.LogOpen) end
  FC.Log("sys", "|cff66ccff--- Fight started ---|r")
  if FC.GuideStart then FC.GuideStart() end
end

local function row(name)
  local f = FC.fight
  if not f.spells[name] then f.spells[name] = { c = 0, d = 0, h = 0 } end
  return f.spells[name]
end

function FC.Activity()
  local f = FC.fight
  local t = now()
  if f then
    local gap = t - FC.lastActivity
    if gap > 2.5 then
      f.idle = f.idle + (gap - 1.5)
      if gap > 3.5 and t - f.start > 3 then FC.Log("idle", string.format("Idle for %.1fs: nothing cast", gap)) end
    end
  end
  FC.lastActivity = t
end

local function noteCast(name)
  local f = FC.fight
  if not f or not name then return end
  row(name).c = row(name).c + 1
  FC.lastCast[name] = now()
  if FC.HintCast then pcall(FC.HintCast, name) end
  FC.Activity()
end

local function noteDamage(name, amount, crit)
  local f = FC.fight
  if not f or not name then return end
  local r = row(name)
  r.d = r.d + amount
  r.hits = (r.hits or 0) + 1
  if crit then r.cr = (r.cr or 0) + 1 end
  f.dmg = f.dmg + amount
end

local function noteHeal(name, amount)
  local f = FC.fight
  if not f or not name then return end
  row(name).h = row(name).h + amount
  f.heal = f.heal + amount
end

-- ------------------------------------------------------------ live combat log buffer
-- kinds: dealt, taken, heal, cast, aura, hint, sys. The log window (LogWindow.lua) renders these.
FC.logBuf = {}
local LOG_MAX = 400
function FC.Log(kind, text, spell)
  local base = (FC.fight and FC.fight.start) or FC.logStart or now()
  local e = { kind = kind, t = now() - base, text = text, spell = spell, at = now() }
  local buf = FC.logBuf
  table.insert(buf, e)
  if #buf > LOG_MAX then table.remove(buf, 1) end
  if FC.LogHook then pcall(FC.LogHook, e) end
end

local function nm(v)
  v = clean(v)
  return type(v) == "string" and v or "?"
end
local function amt(v) return math.floor(num(v) + 0.5) end
-- "BIG HIT" marker for hits over 20% of your max health
local function big(v)
  local m = clean(UnitHealthMax and UnitHealthMax("player"))
  if type(m) == "number" and m > 0 and num(v) >= 0.2 * m then return "|cffff3030BIG HIT|r " end
  return ""
end
FC.BigHitTag = big

-- ------------------------------------------------------------ combat log
local function onCombatLogRaw()
  local f = FC.fight
  if not f then return end
  local _, sub, _, srcGUID, _, _, _, dstGUID, _, _, _, a12, a13, _, a15, a16 = CombatLogGetCurrentEventInfo()
  sub, srcGUID, dstGUID = clean(sub), clean(srcGUID), clean(dstGUID)
  if not sub then return end
  a12, a13, a15, a16 = clean(a12), clean(a13), clean(a15), clean(a16)
  local me = srcGUID == FC.guid
  local pet = (not me) and FC.petGUID ~= nil and srcGUID == FC.petGUID
  local function ev(i) return (select(i, CombatLogGetCurrentEventInfo())) end

  if dstGUID == FC.guid then
    local srcName = nm(ev(5))
    if sub == "SWING_DAMAGE" then
      f.taken = f.taken + num(a12)
      f.takenBy[srcName] = (f.takenBy[srcName] or 0) + num(a12)
      FC.Log("taken", big(a12) .. srcName .. " hits you for " .. amt(a12) .. (clean(ev(18)) and " (crit)" or ""))
    elseif sub == "SPELL_DAMAGE" or sub == "RANGE_DAMAGE" or sub == "SPELL_PERIODIC_DAMAGE" then
      f.taken = f.taken + num(a15)
      f.takenBy[srcName .. ": " .. (a13 or "?")] = (f.takenBy[srcName .. ": " .. (a13 or "?")] or 0) + num(a15)
      FC.Log("taken", big(a15) .. srcName .. " hits you with " .. (a13 or "?") .. " for " .. amt(a15) .. (clean(ev(21)) and " (crit)" or ""), a13)
    elseif sub == "ENVIRONMENTAL_DAMAGE" then
      f.taken = f.taken + num(a13)
      FC.Log("taken", "Environment hits you for " .. amt(a13))
    elseif sub == "UNIT_DIED" then
      f.deaths = f.deaths + 1
      f.deathSeen = true
    elseif not me and (sub == "SPELL_HEAL" or sub == "SPELL_PERIODIC_HEAL") then
      FC.Log("heal", srcName .. " heals you with " .. (a13 or "?") .. " for " .. math.max(0, amt(a15) - amt(a16)), a13)
    elseif sub == "SWING_MISSED" then
      FC.Log("taken", srcName .. " missed you (" .. nm(a12) .. ")")
    elseif sub == "SPELL_MISSED" or sub == "RANGE_MISSED" then
      FC.Log("taken", srcName .. "'s " .. (a13 or "attack") .. " missed you (" .. nm(a15) .. ")")
    elseif sub == "SPELL_AURA_APPLIED" and not me and clean(a15) == "DEBUFF" then
      FC.Log("aura", "Debuff on you: " .. (a13 or "?") .. " (from " .. srcName .. ")", a13)
    end
  end

  if not (me or pet) then return end
  local tag = me and "" or "Pet: "
  local dstName = nm(ev(9))
  if sub == "SPELL_CAST_SUCCESS" then
    if me then
      noteCast(a13)
      FC.Log("cast", "You cast " .. (a13 or "?"), a13)
    end
  elseif sub == "SPELL_DAMAGE" or sub == "RANGE_DAMAGE" or sub == "SPELL_PERIODIC_DAMAGE" then
    local crit = clean(ev(21)) and true or false
    noteDamage(tag .. (a13 or "?"), num(a15), crit)
    f.target = f.target or dstName
    FC.Log("dealt", (me and "Your " or "Your pet's ") .. (a13 or "?") .. (sub == "SPELL_PERIODIC_DAMAGE" and " ticks " or " hits ")
      .. dstName .. " for " .. amt(a15) .. (crit and " |cffffd100(crit)|r" or ""), a13)
  elseif sub == "SWING_DAMAGE" then
    local crit = clean(ev(18)) and true or false
    noteDamage(tag .. (me and "Auto Attack" or "Melee"), num(a12), crit)
    f.target = f.target or dstName
    FC.Log("dealt", (me and "You hit " or "Your pet hits ") .. dstName .. " for " .. amt(a12) .. (crit and " |cffffd100(crit)|r" or ""))
  elseif sub == "SPELL_HEAL" or sub == "SPELL_PERIODIC_HEAL" then
    local eff = num(a15) - num(a16)
    if eff > 0 then noteHeal(tag .. (a13 or "?"), eff) end
    FC.Log("heal", (me and "Your " or "Your pet's ") .. (a13 or "?") .. " heals " .. dstName .. " for " .. math.max(0, amt(eff))
      .. (num(a16) > 0 and (" (" .. amt(a16) .. " overheal)") or ""), a13)
  elseif me and (sub == "SWING_MISSED" or sub == "SPELL_MISSED" or sub == "RANGE_MISSED") then
    local what = (sub == "SWING_MISSED") and "attack" or (a13 or "spell")
    FC.Log("dealt", "|cffff9040Your " .. what .. " missed " .. dstName .. " (" .. nm(sub == "SWING_MISSED" and a12 or a15) .. ")|r")
  elseif me and sub == "SPELL_AURA_APPLIED" then
    FC.Log("aura", (a13 or "?") .. " applied to " .. dstName, a13)
  elseif me and sub == "SPELL_AURA_REFRESH" then
    FC.Log("aura", (a13 or "?") .. " refreshed on " .. dstName, a13)
  elseif me and sub == "SPELL_AURA_REMOVED" then
    FC.Log("aura", (a13 or "?") .. " faded from " .. dstName, a13)
  end
end

local clErrors = 0
local function onCombatLog()
  local ok = pcall(onCombatLogRaw)
  if not ok then clErrors = clErrors + 1 end
end
function FC.CombatLogErrors() return clErrors end

-- ------------------------------------------------------------ learning
local function totalCasts(f)
  local n = 0
  for _, r in pairs(f.spells) do n = n + r.c end
  return n
end

function FC.Summarize(f, dur)
  local casts = totalCasts(f)
  local s = {
    dur = dur, dps = f.dmg / dur, hps = f.heal / dur, dtps = f.taken / dur,
    idle = math.min(100, 100 * f.idle / dur), deaths = f.deaths, casts = casts, spells = {},
    hints = f.hints or 0, takenBy = {},
  }
  for who, dmg in pairs(f.takenBy or {}) do table.insert(s.takenBy, { who, dmg }) end
  table.sort(s.takenBy, function(a, b) return a[2] > b[2] end)
  while #s.takenBy > 5 do table.remove(s.takenBy) end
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
  if not b then b = { n = 0, dps = 0, hps = 0, idle = 0, bestDps = 0, spells = {} }; db.baselines[key] = b end
  b.dps = ema(b.dps, s.dps, b.n)
  b.hps = ema(b.hps, s.hps, b.n)
  b.idle = ema(b.idle, s.idle, b.n)
  if s.mana then b.mana = ema(b.mana, s.mana, b.n) end
  if s.dps > b.bestDps then b.bestDps = s.dps end
  for name, r in pairs(s.spells) do
    local bs = b.spells[name]
    if not bs then bs = { share = r.share, iv = r.iv, seen = 0 }; b.spells[name] = bs end
    bs.seen = bs.seen + 1
    bs.share = ema(bs.share, r.share, b.n)
    if r.iv > 0 then bs.iv = (bs.iv and bs.iv > 0) and ema(bs.iv, r.iv, b.n) or r.iv end
  end
  b.n = b.n + 1
end

function FC.Compare(key, s)
  local b = ForeverCoachDB.baselines and ForeverCoachDB.baselines[key]
  local out = {}
  if not b or b.n < 3 then return out end
  if b.dps > 0 and s.dps > 0 and s.dps < b.dps * 0.85 then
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

function FC.Export(key, s, stamp)
  local db = ForeverCoachDB
  db.export = db.export or {}
  local parts = {}
  for name, r in pairs(s.spells) do
    table.insert(parts, string.format('{"n":"%s","c":%d,"d":%d,"h":%d}', q(name), r.c, r.d, r.h))
  end
  local tb = {}
  for _, t in ipairs(s.takenBy or {}) do table.insert(tb, string.format('{"n":"%s","d":%d}', q(t[1]), math.floor(t[2]))) end
  local takenParts = table.concat(tb, ",")
  local _, class = UnitClass("player")
  table.insert(db.export, string.format(
    '{"id":%d,"class":"%s","spec":"%s","level":%d,"zone":"%s","dur":%.1f,"dps":%.1f,"hps":%.1f,"dtps":%.1f,"idle":%.1f,"deaths":%d,"hints":%d,"takenBy":[%s],"spells":[%s]}',
    stamp, class or "?", q(FC.GetSpec()), UnitLevel("player"), q(GetRealZoneText and GetRealZoneText() or ""),
    s.dur, s.dps, s.hps, s.dtps, s.idle, s.deaths, s.hints or 0, takenParts, table.concat(parts, ",")))
  while #db.export > EXPORT_MAX do table.remove(db.export, 1) end
  db.exportBaselines = {}
  for k, b in pairs(db.baselines or {}) do
    local sp = {}
    for name, bs in pairs(b.spells) do
      if bs.share >= 2 then
        table.insert(sp, string.format('{"n":"%s","share":%.1f,"iv":%.1f}', q(name), bs.share, bs.iv or 0))
      end
    end
    table.insert(db.exportBaselines, string.format(
      '{"key":"%s","n":%d,"dps":%.1f,"hps":%.1f,"idle":%.1f,"best":%.1f,"spells":[%s]}',
      q(k), b.n, b.dps, b.hps, b.idle, b.bestDps, table.concat(sp, ",")))
  end
end

-- On clients that restrict the combat log to Blizzard's own UI, C_DamageMeter is the
-- allowed source of damage and healing totals. Everything is pcall'd and secret-guarded.
local USE_METER = (C_DamageMeter ~= nil)
function FC.UsingMeter() return USE_METER end

local function spellNameById(id)
  id = clean(id)
  if not id then return nil end
  if C_Spell and C_Spell.GetSpellName then
    local ok, n = pcall(C_Spell.GetSpellName, id)
    if ok and n then return clean(n) end
  end
  if GetSpellInfo then
    local ok, n = pcall(GetSpellInfo, id)
    if ok then return clean(n) end
  end
  return nil
end

local function meterFill(f)
  local DMT = Enum and Enum.DamageMeterType
  local ST = Enum and Enum.DamageMeterSessionType
  if not (DMT and ST and C_DamageMeter) then return end
  local function total(mtype, perSpell, target)
    local sess = C_DamageMeter.GetCombatSessionFromType and C_DamageMeter.GetCombatSessionFromType(ST.Current, mtype)
    if not sess or not sess.combatSources then return 0 end
    for _, src in ipairs(sess.combatSources) do
      local guid = clean(src.sourceGUID)
      if clean(src.isLocalPlayer) or (guid and guid == FC.guid) then
        local amt = clean(src.totalAmount)
        if perSpell and guid and C_DamageMeter.GetCombatSessionSourceFromType then
          local ok, det = pcall(C_DamageMeter.GetCombatSessionSourceFromType, ST.Current, mtype, guid)
          if ok and det and det.combatSpells then
            for _, sp in ipairs(det.combatSpells) do
              local name = spellNameById(sp.spellID)
              local v = clean(sp.totalAmount)
              if name and type(v) == "number" then
                if not f.spells[name] then f.spells[name] = { c = 0, d = 0, h = 0 } end
                f.spells[name][target] = f.spells[name][target] + v
              end
            end
          end
        end
        return type(amt) == "number" and amt or 0
      end
    end
    return 0
  end
  local ok, d = pcall(total, DMT.DamageDone, true, "d")
  if ok then f.dmg = d end
  local ok2, h = pcall(total, DMT.HealingDone, true, "h")
  if ok2 then f.heal = h end
  local ok3, t = pcall(total, DMT.DamageTaken, false, "d")
  if ok3 then f.taken = t end
end

-- Running totals for the log window header. Returns dmg, heal, taken, dur (numbers) or nil.
local function meterTotal(mtype)
  local ST = Enum and Enum.DamageMeterSessionType
  if not (ST and C_DamageMeter and C_DamageMeter.GetCombatSessionFromType) then return nil end
  local ok, sess = pcall(C_DamageMeter.GetCombatSessionFromType, ST.Current, mtype)
  if not ok or type(sess) ~= "table" or type(sess.combatSources) ~= "table" then return nil end
  for _, src in ipairs(sess.combatSources) do
    local g = clean(src.sourceGUID)
    if clean(src.isLocalPlayer) or (g and g == FC.guid) then
      local v = clean(src.totalAmount)
      return type(v) == "number" and v or nil
    end
  end
  return 0
end
function FC.LiveTotals()
  local f = FC.fight
  if not f then return nil end
  local dur = now() - f.start
  if dur < 1 then dur = 1 end
  if USE_METER then
    local DMT = Enum and Enum.DamageMeterType
    if not DMT then return nil end
    local d, h, t = meterTotal(DMT.DamageDone), meterTotal(DMT.HealingDone), meterTotal(DMT.DamageTaken)
    if d == nil and h == nil and t == nil then return nil end
    return d or 0, h or 0, t or 0, dur
  end
  return f.dmg, f.heal, f.taken, dur
end

function FC.EndFight()
  local f = FC.fight
  if not f then return end
  local dur = now() - f.start
  FC.fight = nil
  if dur < MIN_FIGHT then
    if FC.LogArchive then pcall(FC.LogArchive, f, { dur = dur, dps = f.dmg / math.max(dur, 1) }, nil) end
    return
  end
  if USE_METER then pcall(meterFill, f) end
  local key = FC.GetKey()
  local s = FC.Summarize(f, dur)
  s.mana = FC.ManaPct()
  ForeverCoachDB.hist = ForeverCoachDB.hist or {}
  table.insert(ForeverCoachDB.hist, { k = key, dps = s.dps, idle = s.idle, d = s.deaths, m = s.mana })
  while #ForeverCoachDB.hist > 30 do table.remove(ForeverCoachDB.hist, 1) end
  local notes = FC.Compare(key, s)
  FC.Learn(key, s)
  FC.Export(key, s, f.stamp)
  ForeverCoachDB.last = s
  ForeverCoachDB.lastKey = key
  FC.logStart = now() - dur
  FC.lastLine = string.format("Last fight %.0fs   DPS %.0f   HPS %.0f   Damage taken/s %.0f", s.dur, s.dps, s.hps, s.dtps)
  FC.Log("sys", string.format("|cff66ccff--- Fight over: %.0fs, DPS %.0f, HPS %.0f, damage taken/s %.0f ---|r", s.dur, s.dps, s.hps, s.dtps))
  pcall(function()
    local list = {}
    for n, r in pairs(f.spells) do if (r.d or 0) > 0 then table.insert(list, { n, r.d }) end end
    table.sort(list, function(a, b) return a[2] > b[2] end)
    if #list > 0 and f.dmg > 0 then
      local parts = {}
      for i = 1, math.min(3, #list) do parts[i] = string.format("%s %.0f%%", list[i][1], 100 * list[i][2] / f.dmg) end
      FC.Log("sys", "|cff66ccffTop damage: " .. table.concat(parts, ", ") .. "|r")
    end
    if notes[1] then FC.Log("hint", "|cffffa633Coach: " .. notes[1] .. "|r") end
    if FC.LogArchive then FC.LogArchive(f, s, key) end
  end)
  FC.Print(string.format("Fight %.0fs  DPS %.0f  HPS %.0f  idle %.0f%%", s.dur, s.dps, s.hps, s.idle))
  for i = 1, #notes do FC.Print("- " .. notes[i]) end
  if #notes > 0 and FC.UI then FC.UI.Show(notes[1]) end
  if FC.AgentFightEnd then pcall(FC.AgentFightEnd, s, key) end
  if FC.UI and FC.UI.Refresh and FC.UI.IsShown and FC.UI.IsShown() then FC.UI.Refresh() end
end

-- ------------------------------------------------------------ questions for the AI coach
-- /fc ask <question> saves a question; the optional companion answers it into Advice.lua.
local MAX_Q = 5
local function qjson(s) return (string.gsub(string.gsub(s or "", "\\", "/"), '"', "'")) end
function FC.AskExport()
  local db = ForeverCoachDB
  db.exportQuestions = {}
  for _, e in ipairs(db.questions or {}) do
    table.insert(db.exportQuestions, string.format('{"id":%d,"q":"%s"}', e.id, qjson(e.q)))
  end
end
function FC.Ask(text)
  ForeverCoachDB = ForeverCoachDB or {}
  local db = ForeverCoachDB
  text = string.gsub(text or "", "^%s+", "")
  text = string.gsub(text, "%s+$", "")
  if text == "" then
    FC.Print("Ask me anything about your character, for example: /fc ask why did I die, /fc ask what should I press, /fc ask is Rake good")
    return
  end
  if string.len(text) > 300 then text = string.sub(text, 1, 300) end
  if FC.AgentAsk then
    local lines = FC.AgentAsk(text) or {}
    FC.Print("Q: " .. text)
    for _, l in ipairs(lines) do FC.Print("  " .. l) end
    return
  end
  FC.AskRecord(text)
  FC.Print("Q: " .. text)
  local last = db.questions[#db.questions]
  for _, l in ipairs(last and last.answer or { "I couldn't answer that right now. Try again out of combat." }) do FC.Print("  " .. l) end
  if FC.UI and FC.UI.IsShown and FC.UI.IsShown() then FC.UI.Refresh() end
end

-- Stores a question (and the answer shown) so the optional companion can answer it too.
function FC.AskRecord(text, lines)
  ForeverCoachDB = ForeverCoachDB or {}
  local db = ForeverCoachDB
  db.questions = db.questions or {}
  local id = time()
  for _, e in ipairs(db.questions) do if e.id >= id then id = e.id + 1 end end
  local entry = { id = id, q = text, answer = lines }
  if not lines and FC.LocalAnswer then
    local ok, lines = pcall(FC.LocalAnswer, text)
    if ok and type(lines) == "table" then entry.answer = lines end
  end
  table.insert(db.questions, entry)
  while #db.questions > MAX_Q do table.remove(db.questions, 1) end
  FC.AskExport()
end

-- ------------------------------------------------------------ live hints
-- prio: 1 = urgent (survival), 2 = keep-up (bleeds, stacks, buffs), 3 = ready / info.
-- A less urgent hint never replaces a more urgent one that is still on screen.
FC.hintLog = FC.hintLog or {}
-- Hints go through a small scheduler (Hints.lua): during a tick every hint is a candidate and only the
-- most important one is shown. Outside a tick (e.g. fight start) a hint is shown at once.
function FC.HintAllowed(key, cooldown, prio, spell)
  if not FC.opts.hints then return false end
  local t = now()
  if FC.hintAt[key] and t - FC.hintAt[key] < (cooldown or 8) * (FC.HintBackoff and FC.HintBackoff(key, prio) or 1) then return false end
  if FC.HintMuted and FC.HintMuted(key, spell) then return false end
  if FC.HintLevelOk and not FC.HintLevelOk(prio or 3) then return false end
  -- you just pressed it: no need to say so
  if spell and FC.lastCast and FC.lastCast[spell] and t - FC.lastCast[spell] < 1.5 then return false end
  return true
end

function FC.HintEmit(key, msg, prio, spell)
  local t = now()
  FC.hintAt[key] = t
  if FC.fight then FC.fight.hints = (FC.fight.hints or 0) + 1 end
  FC.Log("hint", "|cffffa633Coach: " .. msg .. "|r", spell)
  local last = FC.hintLog[#FC.hintLog]
  if last and last.msg == msg then last.at = t else table.insert(FC.hintLog, { at = t, msg = msg }) end
  while #FC.hintLog > 8 do table.remove(FC.hintLog, 1) end
  FC.lastHint = { key = key, msg = msg, spell = spell, prio = prio, at = t }
  if FC.HintShown then pcall(FC.HintShown, key, spell, prio) end
  if FC.UI then FC.UI.Show(msg, prio or 3, spell) end
end

function FC.Hint(key, msg, cooldown, prio, spell)
  if not FC.HintAllowed(key, cooldown, prio, spell) then return end
  if FC.hintCandidates then
    table.insert(FC.hintCandidates, { key = key, msg = msg, prio = prio or 3, spell = spell, n = #FC.hintCandidates })
    return
  end
  FC.HintEmit(key, msg, prio, spell)
end

local function watched(name)
  local w = ForeverCoachAdvice and ForeverCoachAdvice.watch
  if not w then return false end
  for i = 1, #w do if w[i] == name then return true end end
  return false
end

function FC.Tick()
  local f = FC.fight
  if not f then return end
  FC.hintCandidates = {}
  local ok, err = pcall(FC.TickRaw)
  local cands = FC.hintCandidates
  FC.hintCandidates = nil
  if FC.HintPick then FC.HintPick(cands) elseif cands[1] then FC.HintEmit(cands[1].key, cands[1].msg, cands[1].prio, cands[1].spell) end
  if not ok then error(err) end
end

function FC.TickRaw()
  local f = FC.fight
  if not f then return end
  local t = now()
  -- Casting or channeling counts as being busy.
  local casting = false
  pcall(function()
    if (UnitCastingInfo and clean((UnitCastingInfo("player")))) or (UnitChannelInfo and clean((UnitChannelInfo("player")))) then
      casting = true
    end
  end)
  if casting then FC.lastActivity = t end
  if t - FC.lastActivity > 3 and UnitAffectingCombat("player") then
    local sug = FC.SuggestNext and FC.SuggestNext()
    FC.Hint("idle", sug and ("You stopped attacking. Try " .. sug .. ".") or "You stopped attacking. Keep your rotation going.", 6, 3, sug)
  end
  if FC.GuideTick then FC.GuideTick() end
  if FC.HintsTick then pcall(FC.HintsTick) end
  local hp = FC.HealthFrac()
  if hp and hp < 0.25 then FC.Hint("lowhp", "Health is low. Use a defensive, drink a potion, or back off.", 5, 1) end
  local b = ForeverCoachDB.baselines and ForeverCoachDB.baselines[FC.GetKey()]
  if not b or b.n < 3 then return end
  for name, bs in pairs(b.spells) do
    local minIv = watched(name) and 5 or 8
    if bs.seen >= 3 and bs.iv and bs.iv >= minIv and (bs.share >= 3 or watched(name)) then
      local last = FC.lastCast[name] or f.start
      if FC.spellIndex[name] and t - last > bs.iv * 1.5 and FC.SpellReady(name) then
        FC.Hint("cd" .. name, name .. " is ready. You normally use it about every " .. math.floor(bs.iv + 0.5) .. "s.", 10, 3, name)
      end
    end
  end
end

-- ------------------------------------------------------------ events
local frame = CreateFrame("Frame", "ForeverCoachFrame")
frame:RegisterEvent("ADDON_LOADED")
frame:RegisterEvent("PLAYER_ENTERING_WORLD")
frame:RegisterEvent("PLAYER_REGEN_DISABLED")
frame:RegisterEvent("PLAYER_REGEN_ENABLED")
frame:RegisterEvent("SPELLS_CHANGED")
frame:RegisterEvent("CHARACTER_POINTS_CHANGED")
frame:RegisterEvent("UNIT_PET")
if USE_METER then
  -- No combat log on this client: count our own casts from the player's cast events instead.
  frame:RegisterEvent("UNIT_SPELLCAST_SUCCEEDED")
else
  frame:RegisterEvent("COMBAT_LOG_EVENT_UNFILTERED")
end

local elapsed = 0
local tickErrors = 0
frame:SetScript("OnUpdate", function(self, e)
  elapsed = elapsed + e
  if elapsed >= 1 then
    elapsed = 0
    if not pcall(FC.Tick) then
      tickErrors = tickErrors + 1
      if tickErrors == 5 then FC.Print("Live hints hit repeated errors and are paused for this session. Fight tracking still works.") end
      if tickErrors >= 5 then FC.opts.hints = false end
    end
  end
end)

frame:SetScript("OnEvent", function(self, event, arg1, arg2, arg3)
  if event == "COMBAT_LOG_EVENT_UNFILTERED" then
    onCombatLog()
  elseif event == "UNIT_SPELLCAST_SUCCEEDED" then
    if arg1 == "player" and FC.fight then
      local n = spellNameById(arg3)
      if n then noteCast(n); FC.Log("cast", "You cast " .. n, n) end
    end
  elseif event == "ADDON_LOADED" then
    if arg1 == "ForeverCoach" then
      ForeverCoachDB = ForeverCoachDB or {}
      if ForeverCoachDB.hints ~= nil then FC.opts.hints = ForeverCoachDB.hints end
    end
  elseif event == "PLAYER_ENTERING_WORLD" then
    FC.guid = UnitGUID("player")
    refreshPet()
    if not FC.announced then
      FC.announced = true
      local ver, build, _, toc = GetBuildInfo()
      FC.Print("loaded (client " .. tostring(ver) .. ", interface " .. tostring(toc) .. "). Type /fc to open.")
    end
    FC.ScanSpellbook()
    FC.ShowAdvice()
  elseif event == "SPELLS_CHANGED" or event == "CHARACTER_POINTS_CHANGED" then
    FC.ScanSpellbook()
  elseif event == "UNIT_PET" then
    if arg1 == "player" then refreshPet() end
  elseif event == "PLAYER_REGEN_DISABLED" then
    FC.StartFight()
  elseif event == "PLAYER_REGEN_ENABLED" then
    FC.EndFight()
  end
end)

-- ------------------------------------------------------------ advice / slash
function FC.ShowAdvice(always)
  local a = ForeverCoachAdvice
  if not a or not a.tips or #a.tips == 0 then
    if always then FC.ShowLocalAdvice() end
    return
  end
  FC.Print("AI coach (" .. (a.generated or "?") .. ")" .. ((a.focus and a.focus ~= "") and (" - focus: " .. a.focus) or ""))
  for i = 1, #a.tips do FC.Print(i .. ". " .. a.tips[i]) end
end

function FC.Stats()
  local key = FC.GetKey()
  local b = ForeverCoachDB.baselines and ForeverCoachDB.baselines[key]
  if not b then FC.Print("No data for " .. key .. " yet. Fight something for 15s+.") return end
  FC.Print(string.format("%s: %d fights, avg DPS %.0f (best %.0f), HPS %.0f, idle %.0f%%", key, b.n, b.dps, b.bestDps, b.hps, b.idle))
  local list = {}
  for name, bs in pairs(b.spells) do
    if bs.share >= 1 then table.insert(list, { name, bs.share }) end
  end
  table.sort(list, function(x, y) return x[2] > y[2] end)
  for i = 1, math.min(8, #list) do FC.Print(string.format("  %s %.0f%%", list[i][1], list[i][2])) end
end

SLASH_FOREVERCOACH1 = "/fc"
SLASH_FOREVERCOACH2 = "/forevercoach"
SlashCmdList["FOREVERCOACH"] = function(msg)
  local rawMsg = msg or ""
  msg = string.lower(rawMsg)
  if msg == "" or msg == "ui" or msg == "window" then FC.UI.Toggle()
  elseif msg == "help" then
    FC.Print("/fc (window) | advice | gear | build | weights | weight <stat> <n> | score <item> | ask <question> | log | button | stats | minimap | hints on|off|all|important|urgent|mute|unmute|sound on|off|move|stats | reset")
  elseif msg == "advice" then FC.ShowAdvice(true)
  elseif msg == "stats" then FC.Stats()
  elseif msg == "build" then FC.ShowBuild()
  elseif msg == "gear" then FC.ShowGear()
  elseif msg == "ask" or string.sub(msg, 1, 4) == "ask " then
    local rest = string.sub(rawMsg, 5)
    if string.lower(string.gsub(rest, "%s", "")) == "clear" then
      ForeverCoachDB.questions = {}; FC.AskExport(); FC.Print("Questions cleared.")
    else FC.Ask(rest) end
  elseif msg == "log" then FC.LogToggle()
  elseif msg == "log death" or msg == "death" then FC.LogOpen("Death")
  elseif msg == "log breakdown" or msg == "breakdown" then FC.LogOpen("Breakdown")
  elseif msg == "log live" then FC.LogOpen("Live")
  elseif msg == "button" then
    ForeverCoachDB.showFloat = not ForeverCoachDB.showFloat
    if FC.ApplyFloatVisibility then FC.ApplyFloatVisibility() end
    FC.Print("On-screen button " .. (ForeverCoachDB.showFloat and "shown. Drag it where you like." or "hidden."))
  elseif msg == "weights" then FC.ShowWeights()
  elseif msg == "score" or string.sub(msg, 1, 6) == "score " then FC.ScoreItem(rawMsg)
  elseif string.sub(msg, 1, 7) == "weight " then
    local stat, val = string.match(msg, "^weight%s+(%S+)%s*(%S*)")
    FC.SetWeight(stat, val)
  elseif msg == "hints on" then FC.opts.hints = true; ForeverCoachDB.hints = true; FC.Print("Live hints on.")
  elseif msg == "hints off" then FC.opts.hints = false; ForeverCoachDB.hints = false; FC.Print("Live hints off.")
  elseif msg == "hints all" or msg == "hints important" or msg == "hints urgent" then
    ForeverCoachDB.hintLevel = string.sub(msg, 7)
    FC.Print("Hint detail: " .. ForeverCoachDB.hintLevel .. ({ all = " (everything)", important = " (urgent and keep-up hints only)", urgent = " (only urgent warnings)" })[ForeverCoachDB.hintLevel])
  elseif msg == "hints mute" then FC.HintMuteLast()
  elseif msg == "hints unmute" then FC.HintUnmute(); FC.Print("All muted hints are back.")
  elseif msg == "hints sound on" then ForeverCoachDB.hintSound = true; FC.Print("Urgent hints now play a warning sound.")
  elseif msg == "hints sound off" then ForeverCoachDB.hintSound = false; FC.Print("Hint sound off.")
  elseif msg == "hints move" then if FC.UI.MoveHint then FC.UI.MoveHint() end
  elseif msg == "hints stats" or msg == "hints" then for _, l in ipairs(FC.HintSummary()) do FC.Print(l) end
  elseif msg == "minimap" then
    if FC.MinimapReset then FC.MinimapReset() end
  elseif msg == "reset" then
    ForeverCoachDB.baselines = {}; ForeverCoachDB.export = {}; ForeverCoachDB.exportBaselines = {}
    ForeverCoachDB.hist = {}; ForeverCoachDB.last = nil
    FC.Print("Learning data cleared.")
  else
    FC.Print("Unknown command. /fc help")
  end
end
