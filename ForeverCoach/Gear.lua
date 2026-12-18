-- Inventory scan, stat weights, and gear upgrade advice.
-- Weights are generic starting points (not simmed) and can be tuned with /fc weight.
-- Forever hides item stats until discovered: items with unknown stats are listed, never guessed.
local FC = ForeverCoach

local STAT_NAMES = {
  str = "Strength", agi = "Agility", sta = "Stamina", int = "Intellect", spi = "Spirit",
  ap = "Attack Power", sp = "Spell Power", heal = "Healing", hit = "Hit", crit = "Crit",
  mp5 = "MP5", armor = "Armor", def = "Defense", block = "Block Value", avoid = "Dodge/Parry",
  dps = "Weapon DPS",
}

local WEIGHTS = {
  ["WARRIOR|Arms"]       = { str = 2.0, agi = 1.4, ap = 1.0, hit = 2.5, crit = 2.0, sta = 0.4 },
  ["WARRIOR|Fury"]       = { str = 2.0, agi = 1.5, ap = 1.0, hit = 2.5, crit = 2.0, sta = 0.4 },
  ["WARRIOR|Protection"] = { sta = 2.0, armor = 0.06, def = 1.5, block = 0.5, avoid = 1.2, str = 0.8, agi = 1.0, hit = 1.0, ap = 0.3 },
  ["PALADIN|Holy"]       = { int = 1.5, heal = 1.0, sp = 1.0, mp5 = 2.0, spi = 0.5, crit = 0.6, sta = 0.3 },
  ["PALADIN|Protection"] = { sta = 1.5, sp = 1.0, int = 0.5, armor = 0.03, def = 1.0, block = 0.6, avoid = 0.8, str = 0.5, hit = 1.0, mp5 = 1.0, crit = 0.4 },
  ["PALADIN|Retribution"]= { str = 2.0, agi = 1.0, ap = 1.0, hit = 2.5, crit = 2.0, sta = 0.3 },
  ["HUNTER|Beast Mastery"]   = { agi = 2.0, ap = 1.0, hit = 2.5, crit = 2.0, sta = 0.3, int = 0.3, str = 0.3 },
  ["HUNTER|Marksmanship"]    = { agi = 2.0, ap = 1.0, hit = 2.5, crit = 2.2, sta = 0.3, int = 0.3, str = 0.3 },
  ["HUNTER|Survival"]        = { agi = 2.0, ap = 1.0, hit = 2.5, crit = 2.0, sta = 0.5, int = 0.3, str = 0.5 },
  ["ROGUE|Assassination"]    = { agi = 2.0, str = 1.0, ap = 1.0, hit = 2.5, crit = 2.0, sta = 0.3 },
  ["ROGUE|Combat"]           = { agi = 2.0, str = 1.0, ap = 1.0, hit = 2.5, crit = 2.0, sta = 0.3 },
  ["ROGUE|Subtlety"]         = { agi = 2.0, str = 1.0, ap = 1.0, hit = 2.5, crit = 2.0, sta = 0.4 },
  ["PRIEST|Discipline"]  = { int = 1.2, heal = 1.0, sp = 1.0, spi = 0.8, mp5 = 2.0, sta = 0.3 },
  ["PRIEST|Holy"]        = { heal = 1.0, sp = 1.0, int = 1.2, spi = 0.8, mp5 = 2.0, sta = 0.3 },
  ["PRIEST|Shadow"]      = { sp = 1.0, hit = 2.0, int = 0.5, spi = 0.3, crit = 1.0, sta = 0.4 },
  ["SHAMAN|Elemental"]   = { sp = 1.0, hit = 2.0, crit = 1.5, int = 0.6, sta = 0.3 },
  ["SHAMAN|Enhancement"] = { str = 1.5, agi = 1.5, ap = 1.0, hit = 2.5, crit = 1.8, sta = 0.4 },
  ["SHAMAN|Restoration"] = { heal = 1.0, sp = 1.0, int = 1.2, mp5 = 2.0, spi = 0.3, sta = 0.3 },
  ["MAGE|Arcane"]        = { sp = 1.0, int = 0.9, hit = 2.0, crit = 1.3, spi = 0.2, sta = 0.3 },
  ["MAGE|Fire"]          = { sp = 1.0, hit = 2.0, crit = 1.8, int = 0.7, sta = 0.3 },
  ["MAGE|Frost"]         = { sp = 1.0, hit = 2.0, int = 0.7, crit = 1.0, spi = 0.2, sta = 0.3 },
  ["WARLOCK|Affliction"] = { sp = 1.0, sta = 0.6, hit = 2.0, crit = 0.8, int = 0.3, spi = 0.2 },
  ["WARLOCK|Demonology"] = { sp = 1.0, sta = 0.7, hit = 2.0, crit = 1.0, int = 0.3, spi = 0.2 },
  ["WARLOCK|Destruction"]= { sp = 1.0, sta = 0.5, hit = 2.0, crit = 1.8, int = 0.3, spi = 0.2 },
  ["DRUID|Balance"]      = { sp = 1.0, hit = 2.0, crit = 1.3, int = 0.6, spi = 0.4, sta = 0.3 },
  ["DRUID|Restoration"]  = { heal = 1.0, sp = 1.0, int = 1.2, mp5 = 2.0, spi = 0.6, sta = 0.3 },
  ["DRUID|Feral Combat"] = { dps = 3, crit = 2.2, hit = 2.0, agi = 1.2, str = 1.2, ap = 0.6, int = 0.3, sta = 0.3, spi = 0.2 },
  ["DRUID|Feral Combat|Bear Form"] = { dps = 2, sta = 1.5, armor = 0.06, agi = 1.0, str = 0.5, ap = 0.3, avoid = 1.0, hit = 0.8 },
}

local CLASS_DEFAULT = {
  WARRIOR = WEIGHTS["WARRIOR|Fury"], PALADIN = WEIGHTS["PALADIN|Retribution"], HUNTER = WEIGHTS["HUNTER|Marksmanship"],
  ROGUE = WEIGHTS["ROGUE|Combat"], PRIEST = WEIGHTS["PRIEST|Holy"], SHAMAN = WEIGHTS["SHAMAN|Elemental"],
  MAGE = WEIGHTS["MAGE|Fire"], WARLOCK = WEIGHTS["WARLOCK|Destruction"], DRUID = WEIGHTS["DRUID|Balance"],
}

local function className() local _, c = UnitClass("player") return c or "?" end

local function weightKeys()
  local base = className() .. "|" .. FC.GetSpec()
  local form = FC.ActiveForm and FC.ActiveForm() or ""
  return base, (form ~= "" and (base .. "|" .. form) or nil)
end

function FC.GetWeights()
  local base, withForm = weightKeys()
  local src = (withForm and WEIGHTS[withForm]) or WEIGHTS[base] or CLASS_DEFAULT[className()] or {}
  local w = {}
  for k, v in pairs(src) do w[k] = v end
  local ai = ForeverCoachAdvice and ForeverCoachAdvice.weights
  if ai then for k, v in pairs(ai) do if STAT_NAMES[k] and type(v) == "number" then w[k] = v end end end
  local over = ForeverCoachDB and ForeverCoachDB.weights and ForeverCoachDB.weights[base]
  if over then for k, v in pairs(over) do w[k] = v end end
  if w.dps == nil then
    -- Weapon DPS: matters a lot for melee damage dealers, little for casters and healers.
    if (w.str or w.agi or w.ap) and (w.hit or 0) >= 2 then w.dps = 2.5
    elseif (w.str or w.agi or w.ap) then w.dps = 1
    else w.dps = 0.3 end
  end
  return w, base
end

-- ------------------------------------------------------------ item data
local function classify(key)
  local k = string.lower(key)
  if string.find(k, "damage_per_second", 1, true) then return "dps" end
  if string.find(k, "attack_power", 1, true) then return "ap" end
  if string.find(k, "spell_power", 1, true) or string.find(k, "spell_damage", 1, true) then return "sp" end
  if string.find(k, "healing", 1, true) then return "heal" end
  if string.find(k, "hit", 1, true) then return "hit" end
  if string.find(k, "crit", 1, true) then return "crit" end
  if string.find(k, "mana_regen", 1, true) then return "mp5" end
  if string.find(k, "defense", 1, true) then return "def" end
  if string.find(k, "block", 1, true) then return "block" end
  if string.find(k, "dodge", 1, true) or string.find(k, "parry", 1, true) then return "avoid" end
  if string.find(k, "strength", 1, true) then return "str" end
  if string.find(k, "agility", 1, true) then return "agi" end
  if string.find(k, "stamina", 1, true) then return "sta" end
  if string.find(k, "intellect", 1, true) then return "int" end
  if string.find(k, "spirit", 1, true) then return "spi" end
  if string.find(k, "resistance0", 1, true) then return "armor" end
  return nil
end

local function rawStats(link)
  if C_Item and C_Item.GetItemStats then
    local ok, r = pcall(C_Item.GetItemStats, link)
    if ok and type(r) == "table" then return r end
  end
  if GetItemStats then
    local t = {}
    local ok, r = pcall(GetItemStats, link, t)
    if ok then return r or t end
  end
  return {}
end


-- ------------------------------------------------------------ tooltip parsing
-- GetItemStats misses many "Equip:" effects (attack power, crit %, hit %, mana per 5, spell power)
-- and weapon DPS, so item tooltips are read as well. English client text.
local function tipLines(link)
  local out = {}
  if C_TooltipInfo and C_TooltipInfo.GetHyperlink then
    local ok, data = pcall(C_TooltipInfo.GetHyperlink, link)
    if ok and type(data) == "table" and type(data.lines) == "table" then
      for _, ln in ipairs(data.lines) do
        if TooltipUtil and TooltipUtil.SurfaceArgs then pcall(TooltipUtil.SurfaceArgs, ln) end
        local t = FC.Clean(ln.leftText)
        if type(t) == "string" then table.insert(out, t) end
      end
      if #out > 0 then return out end
    end
  end
  local ok = pcall(function()
    if not FC.scanTip then
      FC.scanTip = CreateFrame("GameTooltip", "ForeverCoachScanTip", nil, "GameTooltipTemplate")
    end
    local tip = FC.scanTip
    tip:SetOwner(UIParent, "ANCHOR_NONE")
    tip:ClearLines()
    tip:SetHyperlink(link)
    for i = 1, tip:NumLines() do
      local fs = _G["ForeverCoachScanTipTextLeft" .. i]
      local t = fs and FC.Clean(fs:GetText())
      if type(t) == "string" then table.insert(out, t) end
    end
  end)
  return out
end

local PLAIN = { strength = "str", agility = "agi", stamina = "sta", intellect = "int", spirit = "spi" }

-- Returns { stat = number }, found(boolean)
local function parseTip(link)
  local st, found = {}, false
  local function add(s, v)
    v = tonumber(v)
    if s and v then st[s] = (st[s] or 0) + v; found = true end
  end
  for _, raw in ipairs(tipLines(link)) do
    local t = string.lower(raw)
    local n, name = string.match(t, "^%+(%d+) (%a+)$")
    if n and PLAIN[name] then add(PLAIN[name], n) end
    local a = string.match(t, "^(%d+) armor$")
    if a then add("armor", a) end
    local d = string.match(t, "%(([%d%.]+) damage per second%)")
    if d then add("dps", d) end
    if string.find(t, "^equip:") or string.find(t, "^%+") then
      local v
      v = string.match(t, "attack power by (%d+)") or string.match(t, "%+(%d+) attack power")
      if v and not string.find(t, "ranged attack power", 1, true) and not string.find(t, "versus", 1, true) then add("ap", v) end
      v = string.match(t, "critical strike by (%d+%.?%d*)%%") or string.match(t, "critical strike chance by (%d+%.?%d*)%%")
      if v and not string.find(t, "spell", 1, true) then add("crit", v) end
      v = string.match(t, "chance to hit by (%d+%.?%d*)%%")
      if v and not string.find(t, "spell", 1, true) then add("hit", v) end
      v = string.match(t, "restores (%d+) mana per 5")
      if v then add("mp5", v) end
      v = string.match(t, "healing done by spells and effects by up to (%d+)")
      if v then add("heal", v) end
      v = string.match(t, "damage and healing done by magical spells and effects by up to (%d+)")
      if v then add("sp", v); add("heal", v) end
      v = string.match(t, "spell damage and healing by up to (%d+)")
      if v then add("sp", v); add("heal", v) end
      v = string.match(t, "chance to dodge an attack by (%d+%.?%d*)%%") or string.match(t, "chance to parry an attack by (%d+%.?%d*)%%")
      if v then add("avoid", v) end
      v = string.match(t, "defense skill by (%d+)") or string.match(t, "increased defense %+(%d+)")
      if v then add("def", v) end
      v = string.match(t, "block value of your shield by (%d+)")
      if v then add("block", v) end
    end
  end
  return st, found
end

-- Returns mapped stats {str=..}, known(boolean). Merges the item API with the parsed tooltip.
local function itemStats(link)
  local raw = rawStats(link)
  local out, any = {}, false
  for k, v in pairs(raw) do
    local s = classify(k)
    if s and type(v) == "number" then out[s] = (out[s] or 0) + v; any = true end
  end
  local tip, tfound = {}, false
  local ok, a, b = pcall(parseTip, link)
  if ok then tip, tfound = a, b end
  if tfound then
    for s, v in pairs(tip) do
      -- same stat from both sources: take the larger rather than adding twice
      if not out[s] or v > out[s] then out[s] = v end
    end
    any = true
  end
  return out, any
end

local function score(stats, w)
  local total = 0
  for s, v in pairs(stats) do total = total + (w[s] or 0) * v end
  return total
end

local EQUIPLOC_SLOT = {
  INVTYPE_HEAD = 1, INVTYPE_NECK = 2, INVTYPE_SHOULDER = 3, INVTYPE_CHEST = 5, INVTYPE_ROBE = 5,
  INVTYPE_WAIST = 6, INVTYPE_LEGS = 7, INVTYPE_FEET = 8, INVTYPE_WRIST = 9, INVTYPE_HAND = 10,
  INVTYPE_FINGER = 11, INVTYPE_CLOAK = 15, INVTYPE_SHIELD = 17, INVTYPE_HOLDABLE = 17, INVTYPE_WEAPONOFFHAND = 17,
  INVTYPE_WEAPON = 16, INVTYPE_2HWEAPON = 16, INVTYPE_WEAPONMAINHAND = 16, INVTYPE_TRINKET = 13,
  INVTYPE_RANGED = 18, INVTYPE_RANGEDRIGHT = 18, INVTYPE_THROWN = 18, INVTYPE_RELIC = 18,
}
local ARMOR_SLOTS = { [1] = true, [3] = true, [5] = true, [6] = true, [7] = true, [8] = true, [9] = true, [10] = true }
local TIER = { Cloth = 1, Leather = 2, Mail = 3, Plate = 4 }

local function bestArmorTier()
  local c, lvl = className(), UnitLevel("player")
  if c == "WARRIOR" or c == "PALADIN" then return lvl >= 40 and 4 or 3 end
  if c == "HUNTER" or c == "SHAMAN" then return lvl >= 40 and 3 or 2 end
  if c == "ROGUE" or c == "DRUID" then return 2 end
  return 1
end

local function itemInfo(link)
  if C_Item and C_Item.GetItemInfo then
    local name, _, quality, ilvl, minLevel, _, subType, _, equipLoc = C_Item.GetItemInfo(link)
    if name then return name, quality, ilvl, minLevel, subType, equipLoc end
  end
  if GetItemInfo then
    local name, _, quality, ilvl, minLevel, _, subType, _, equipLoc = GetItemInfo(link)
    if name then return name, quality, ilvl, minLevel, subType, equipLoc end
  end
end


-- Vanilla weapon rules by class (Forever's ruleset is custom, so unknown types are only flagged).
local WEAPONS = {
  WARRIOR = "One-Handed Axes Two-Handed Axes One-Handed Maces Two-Handed Maces One-Handed Swords Two-Handed Swords Daggers Fist Weapons Polearms Staves",
  PALADIN = "One-Handed Axes Two-Handed Axes One-Handed Maces Two-Handed Maces One-Handed Swords Two-Handed Swords Polearms",
  HUNTER = "One-Handed Axes Two-Handed Axes One-Handed Swords Two-Handed Swords Daggers Fist Weapons Polearms Staves",
  ROGUE = "One-Handed Maces One-Handed Swords Daggers Fist Weapons",
  PRIEST = "One-Handed Maces Daggers Staves Wands",
  SHAMAN = "One-Handed Axes Two-Handed Axes One-Handed Maces Two-Handed Maces Daggers Fist Weapons Staves",
  MAGE = "One-Handed Swords Daggers Staves Wands",
  WARLOCK = "One-Handed Swords Daggers Staves Wands",
  DRUID = "One-Handed Maces Two-Handed Maces Daggers Fist Weapons Polearms Staves",
}
local function weaponAllowed(subType)
  local list = WEAPONS[className()]
  if not list or not subType then return true end
  return string.find(list, subType, 1, true) ~= nil
end

local function twoHandMismatch(it)
  local link = GetInventoryItemLink("player", 16)
  if not link then return false end
  local _, _, _, _, _, eqLoc = itemInfo(link)
  return (eqLoc == "INVTYPE_2HWEAPON") ~= (it.equipLoc == "INVTYPE_2HWEAPON")
end

local function bagCount(bag)
  if C_Container and C_Container.GetContainerNumSlots then return C_Container.GetContainerNumSlots(bag) or 0 end
  if GetContainerNumSlots then return GetContainerNumSlots(bag) or 0 end
  return 0
end

local function bagLink(bag, slot)
  if C_Container and C_Container.GetContainerItemLink then return C_Container.GetContainerItemLink(bag, slot) end
  if GetContainerItemLink then return GetContainerItemLink(bag, slot) end
end

local function safeInCombat()
  local ok, res = pcall(function() return UnitAffectingCombat("player") and true or false end)
  return not ok or res
end

-- Scans bags; returns list of { link, name, quality, ilvl, minLevel, subType, slot, stats, known }, loadingCount
function FC.ScanBags()
  local out, loading = {}, 0
  for bag = 0, 4 do
    for slot = 1, bagCount(bag) do
      local link = bagLink(bag, slot)
      if link and IsEquippableItem and IsEquippableItem(link) then
        local name, quality, ilvl, minLevel, subType, equipLoc = itemInfo(link)
        if not name then
          loading = loading + 1
        else
          local stats, known = itemStats(link)
          table.insert(out, { link = link, name = name, quality = quality or 0, ilvl = ilvl or 0,
            minLevel = minLevel or 0, subType = subType, equipLoc = equipLoc,
            slot = EQUIPLOC_SLOT[equipLoc or ""], stats = stats, known = known })
        end
      end
    end
  end
  return out, loading
end

local function equippedScore(slot, w)
  local link = GetInventoryItemLink("player", slot)
  if not link then return 0, true, nil end
  local stats, known = itemStats(link)
  return score(stats, w), known, link
end

-- ------------------------------------------------------------ judging one item
-- One place that decides "is this good for me?". Used by the Gear tab, item tooltips,
-- loot rolls, quest rewards and the coach agent.
local DUAL_WIELD = { WARRIOR = true, ROGUE = true, HUNTER = true }
local PHYS_HIT_CAP = 8   -- % hit from gear and talents that stops special attacks missing a boss

local function wornLink(slot) local l = GetInventoryItemLink("player", slot); return l end
local function wornLoc(slot)
  local l = wornLink(slot)
  if not l then return nil end
  local _, _, _, _, _, loc = itemInfo(l)
  return loc
end
local function isWeaponLoc(loc)
  return loc == "INVTYPE_WEAPON" or loc == "INVTYPE_WEAPONOFFHAND" or loc == "INVTYPE_WEAPONMAINHAND"
end

-- Your hit % from gear/talents, if the game tells us; nil otherwise.
local function currentHit()
  if not GetHitModifier then return nil end
  local ok, v = pcall(GetHitModifier)
  v = ok and FC.Clean(v) or nil
  return type(v) == "number" and v or nil
end

-- Only physical fighters who are not dual wielding get a hard cap here (dual wield keeps gaining).
local function hitRoom(w, oldHit)
  if (w.hit or 0) == 0 or not (w.ap or w.agi or w.str) or (w.sp or 0) >= 1 then return nil end
  if isWeaponLoc(wornLoc(17)) then return nil end
  local cur = currentHit()
  if not cur then return nil end
  return math.max(0, PHYS_HIT_CAP - (cur - (oldHit or 0)))
end

-- Weights adjusted for the slot: ranged weapon DPS matters to Hunters, a melee weapon less so.
local function slotWeights(w, slot, loc)
  local spec = FC.GetSpec()
  local c = className()
  local sw = {}
  for k, v in pairs(w) do sw[k] = v end
  if slot == 18 then
    if c == "HUNTER" then sw.dps = math.max(w.dps or 0, 2.5)
    elseif c == "PRIEST" or c == "MAGE" or c == "WARLOCK" then sw.dps = (UnitLevel("player") < 60) and 1 or 0.3
    else sw.dps = 0.2 end
  elseif slot == 16 or slot == 17 then
    if c == "HUNTER" and spec ~= "Survival" then sw.dps = (w.dps or 0) * 0.2 end
    if slot == 17 or loc == "INVTYPE_WEAPONOFFHAND" then sw.dps = (sw.dps or 0) * 0.5 end
  end
  return sw
end

local function scoreUseful(stats, w, room)
  if room and stats.hit and stats.hit > room then
    local copy = {}
    for k, v in pairs(stats) do copy[k] = v end
    copy.hit = room
    return score(copy, w), true
  end
  return score(stats, w), false
end

local function statsOf(link)
  if not link then return {}, true end
  return itemStats(link)
end

-- Returns a table describing the verdict. status is one of:
-- upgrade, sidegrade, worse, unknown, cantwear, noslot, special, loading
function FC.EvaluateItem(link)
  local name, quality, ilvl, minLevel, subType, equipLoc = itemInfo(link)
  if not name then return { status = "loading", link = link } end
  local r = { link = link, name = name, quality = quality or 0, ilvl = ilvl or 0, minLevel = minLevel or 0,
    subType = subType, equipLoc = equipLoc }
  local slot = EQUIPLOC_SLOT[equipLoc or ""]
  r.slot = slot
  if not slot then r.status = "noslot"; return r end
  local lvl = UnitLevel("player") or 1
  r.later = r.minLevel > lvl

  -- armor type
  if ARMOR_SLOTS[slot] then
    local t = TIER[subType or ""]
    local best = bestArmorTier()
    if t and t > best then
      r.status = "cantwear"
      r.reason = subType .. " is heavier armor than your class can wear" .. ((t == best + 1 and (className() == "WARRIOR" or className() == "PALADIN" or className() == "HUNTER" or className() == "SHAMAN") and lvl < 40) and " until level 40" or "") .. "."
      return r
    elseif t and t < best then
      r.lowerTier = true
    end
  end
  if (slot == 16 or slot == 18) and subType and not weaponAllowed(subType) and subType ~= "Miscellaneous" then
    if slot == 16 then r.check = true end
  end

  local stats, known = itemStats(link)
  r.stats, r.known = stats, known
  if not known then
    if slot == 13 then r.status = "special"; r.reason = "Its value is in its use or proc effect, so judge it yourself."; return r end
    r.status = "unknown"; r.reason = "Forever hides its stats until you discover them."; return r
  end

  local w = slotWeights((FC.GetWeights()), slot, equipLoc)

  -- what it would replace
  local cmp, curStats, curScore, curLinks = {}, {}, 0, {}
  local function addWorn(s)
    local l = wornLink(s)
    if l then
      table.insert(curLinks, l)
      local st = statsOf(l)
      for k, v in pairs(st) do curStats[k] = (curStats[k] or 0) + v end
    end
  end
  if slot == 11 or slot == 13 then
    local a, b = slot, slot + 1
    local wa = slotWeights(w, a)
    local sa = wornLink(a) and score((statsOf(wornLink(a))), wa) or 0
    local sb = wornLink(b) and score((statsOf(wornLink(b))), wa) or 0
    if not wornLink(a) then cmp = { a } elseif not wornLink(b) then cmp = { b } elseif sb < sa then cmp = { b } else cmp = { a } end
  elseif equipLoc == "INVTYPE_2HWEAPON" then
    cmp = { 16 }
    if wornLoc(16) ~= "INVTYPE_2HWEAPON" and wornLink(17) then cmp = { 16, 17 }; r.replacesBoth = true end
  elseif slot == 17 then
    if wornLoc(16) == "INVTYPE_2HWEAPON" then
      r.status = "sidegrade"; r.reason = "You use a two-handed weapon, so an off-hand only helps if you switch to a one-hander."
      return r
    end
    cmp = { 17 }
  elseif equipLoc == "INVTYPE_WEAPON" and DUAL_WIELD[className()] and isWeaponLoc(wornLoc(17)) then
    local s16 = score((statsOf(wornLink(16))), slotWeights(w, 16))
    local s17 = score((statsOf(wornLink(17))), slotWeights(w, 17))
    cmp = { (s17 < s16) and 17 or 16 }
  else
    cmp = { slot }
    if slot == 16 and wornLoc(16) == "INVTYPE_2HWEAPON" and equipLoc ~= "INVTYPE_2HWEAPON" then
      r.needsOffhand = true
    end
  end
  for _, s in ipairs(cmp) do addWorn(s) end
  r.cmpSlot = cmp[1]
  r.curLink = curLinks[1]
  r.curLinks = curLinks
  r.curStats = curStats

  local ww = slotWeights((FC.GetWeights()), r.cmpSlot, equipLoc)
  local room = hitRoom(ww, curStats.hit)
  r.score, r.hitCapped = scoreUseful(stats, ww, room)
  r.curScore = scoreUseful(curStats, ww, room)
  if #curLinks == 0 then
    r.gain = 100
  else
    r.gain = (r.score - r.curScore) / math.max(r.curScore, 1) * 100
  end
  if r.score <= 0 and #curLinks == 0 then
    r.status = "sidegrade"; r.reason = "None of its stats matter for your spec."
  elseif r.needsOffhand then
    r.status = (r.gain >= 8) and "sidegrade" or "worse"
    r.reason = "You wear a two-hander; this needs an off-hand too, so compare it yourself."
  elseif r.gain >= 8 then r.status = "upgrade"
  elseif r.gain > -8 then r.status = "sidegrade"
  else r.status = "worse" end
  return r
end

local function pct(g) return string.format("%+.0f%%", g) end

-- One short line for tooltips and chat. color = true adds colour codes.
function FC.ItemVerdict(r)
  if not r then return nil end
  local s = r.status
  local slotName = ({ [16] = "weapon", [17] = "off-hand", [18] = "ranged slot", [1] = "head", [2] = "neck", [3] = "shoulders",
    [5] = "chest", [6] = "waist", [7] = "legs", [8] = "feet", [9] = "wrists", [10] = "hands", [11] = "ring", [12] = "ring",
    [13] = "trinket", [14] = "trinket", [15] = "back" })[r.cmpSlot or r.slot or 0] or "slot"
  if s == "upgrade" then
    local t = (r.curLink and (pct(r.gain) .. " upgrade for your " .. slotName) or ("fills your empty " .. slotName))
    if r.replacesBoth then t = t .. " (replaces both weapons)" end
    if r.later then t = t .. ", at level " .. r.minLevel end
    return "|cff40ff40Upgrade:|r " .. t, "upgrade"
  elseif s == "sidegrade" then
    return "|cffffd100About the same|r " .. (r.reason and ("- " .. r.reason) or ("as your " .. slotName .. " (" .. pct(r.gain or 0) .. ")")), "sidegrade"
  elseif s == "worse" then
    return "|cff9aa0a6Not an upgrade:|r " .. string.format("%.0f%% worse than your %s", -(r.gain or 0), slotName), "worse"
  elseif s == "cantwear" then
    return "|cffff6060Can't use:|r " .. (r.reason or ""), "cantwear"
  elseif s == "unknown" or s == "special" then
    return "|cff9aa0a6Can't score:|r " .. (r.reason or ""), s
  end
end

-- ------------------------------------------------------------ reports
local function statLine(stats)
  local parts = {}
  for s, v in pairs(stats) do
    if s ~= "dps" and s ~= "armor" then table.insert(parts, "+" .. v .. " " .. (STAT_NAMES[s] or s)) end
  end
  table.sort(parts)
  return table.concat(parts, ", ")
end

function FC.ShowWeights()
  local w, base = FC.GetWeights()
  local list = {}
  for s, v in pairs(w) do table.insert(list, { s, v }) end
  table.sort(list, function(a, b) return a[2] > b[2] end)
  local parts = {}
  for i = 1, #list do parts[i] = (STAT_NAMES[list[i][1]] or list[i][1]) .. " " .. list[i][2] end
  FC.Print("Stat weights for " .. base .. " (generic, not simmed): " .. table.concat(parts, ", "))
  FC.Print("Change one with /fc weight <stat> <value>  (stats: str agi sta int spi ap sp heal hit crit mp5 armor def block avoid dps). /fc weight reset restores defaults.")
end

function FC.SetWeight(stat, value)
  local base = select(2, FC.GetWeights())
  ForeverCoachDB.weights = ForeverCoachDB.weights or {}
  if stat == "reset" then ForeverCoachDB.weights[base] = nil; FC.Print("Weights reset for " .. base .. ".") return end
  if not STAT_NAMES[stat] then FC.Print("Unknown stat. Use: str agi sta int spi ap sp heal hit crit mp5 armor def block avoid dps") return end
  local v = tonumber(value)
  if not v then FC.Print("Usage: /fc weight <stat> <number>") return end
  ForeverCoachDB.weights[base] = ForeverCoachDB.weights[base] or {}
  ForeverCoachDB.weights[base][stat] = v
  if FC.GearCacheReset then FC.GearCacheReset() end
  FC.Print("Weight for " .. STAT_NAMES[stat] .. " set to " .. v .. " (" .. base .. ").")
end

local SLOT_NAMES = { [16] = "Weapon", [1] = "Head", [2] = "Neck", [3] = "Shoulders", [5] = "Chest", [6] = "Waist", [7] = "Legs",
  [8] = "Feet", [9] = "Wrists", [10] = "Hands", [11] = "Ring", [12] = "Ring", [15] = "Back", [17] = "Shield" }

local function green(t) return "|cff40ff40" .. t .. "|r" end
local function red(t) return "|cffff6060" .. t .. "|r" end

-- "+14 Agility, -3 Stamina" for new vs old, biggest weighted changes first
local function diffLine(new, old, w)
  local rows = {}
  local seen = {}
  for s in pairs(new) do seen[s] = true end
  for s in pairs(old) do seen[s] = true end
  for s in pairs(seen) do
    local d = (new[s] or 0) - (old[s] or 0)
    if s == "dps" then d = math.floor(d * 10 + 0.5) / 10 end
    if d ~= 0 then table.insert(rows, { s = s, d = d, mag = math.abs(d) * (w[s] or 0.05) }) end
  end
  table.sort(rows, function(a, b) return a.mag > b.mag end)
  local parts = {}
  for i = 1, math.min(5, #rows) do
    local r = rows[i]
    local label = (r.d > 0 and "+" or "") .. (r.s == "dps" and string.format("%.1f", r.d) or r.d) .. " " .. (STAT_NAMES[r.s] or r.s)
    parts[i] = r.d > 0 and green(label) or red(label)
  end
  return table.concat(parts, "  ")
end

local function rating(gain)
  if gain >= 50 then return "Big upgrade" elseif gain >= 20 then return "Solid upgrade" end
  return "Small upgrade"
end

-- Slots to keep an eye on: empty ones first, then the lowest item level for your level.
local CHECK_SLOTS = { 1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 15, 16, 17, 18 }
function FC.WeakestSlots(n)
  local out = {}
  local c = className()
  local twoHand = (function() local l = GetInventoryItemLink("player", 16); if not l then return false end
    local _, _, _, _, _, loc = itemInfo(l); return loc == "INVTYPE_2HWEAPON" end)()
  for _, slot in ipairs(CHECK_SLOTS) do
    local skip = (slot == 17 and twoHand) or (slot == 18 and not (c == "HUNTER" or c == "PRIEST" or c == "MAGE" or c == "WARLOCK"))
    if not skip then
      local link = GetInventoryItemLink("player", slot)
      local name = SLOT_NAMES[slot] or "Slot"
      if slot == 17 then name = "Off-hand" elseif slot == 18 then name = "Ranged" end
      if not link then
        table.insert(out, { slot = slot, name = name, ilvl = -1, text = name .. " (empty)" })
      else
        local _, _, ilvl = itemInfo(link)
        if ilvl then table.insert(out, { slot = slot, name = name, ilvl = ilvl, link = link, text = name .. " (item level " .. ilvl .. ")" }) end
      end
    end
  end
  table.sort(out, function(a, b) return a.ilvl < b.ilvl end)
  local res = {}
  for i = 1, math.min(n or 3, #out) do res[i] = out[i] end
  return res
end

function FC.ShowGear()
  if safeInCombat() then FC.Print("Gear scanning only runs out of combat.") return end
  local w, base = FC.GetWeights()

  -- Totals from what you're wearing
  local totals = {}
  local unknownEquipped = 0
  for slot = 1, 18 do
    local link = GetInventoryItemLink("player", slot)
    if link then
      local stats, known = itemStats(link)
      if not known then unknownEquipped = unknownEquipped + 1 end
      for s, v in pairs(stats) do if s ~= "dps" then totals[s] = (totals[s] or 0) + v end end
    end
  end
  local tl = {}
  for s, v in pairs(totals) do if s ~= "armor" then table.insert(tl, { s, v * (w[s] or 0.01), v }) end end
  table.sort(tl, function(a, b) return a[2] > b[2] end)
  local parts = {}
  for i = 1, math.min(6, #tl) do parts[i] = (STAT_NAMES[tl[i][1]] or tl[i][1]) .. " " .. tl[i][3] end
  FC.Print("Your gear (" .. base .. "):")
  if #parts > 0 then FC.Print("- Main stats: " .. table.concat(parts, ", ")) end
  local hit = currentHit()
  local room = hitRoom(w, 0)
  if hit and room ~= nil then
    if hit >= PHYS_HIT_CAP then
      FC.Print("- Hit: " .. hit .. "% - you're at the " .. PHYS_HIT_CAP .. "% cap, so more Hit is worth nothing to you now. Items are scored that way.")
    elseif hit > 0 then
      FC.Print("- Hit: " .. hit .. "% of the " .. PHYS_HIT_CAP .. "% cap. Hit past the cap isn't counted in scores.")
    end
  end
  if unknownEquipped > 0 then FC.Print("- " .. unknownEquipped .. " worn item(s) have undiscovered stats, so these totals are partial.") end

  -- Bags
  local bags, loading = FC.ScanBags()
  local ups, unknown, later, sell, side = {}, {}, {}, {}, {}
  for _, it in ipairs(bags) do
    local ok, r = pcall(FC.EvaluateItem, it.link)
    if ok and r then
      if r.status == "upgrade" then
        if r.later then table.insert(later, r) else table.insert(ups, r) end
      elseif r.status == "unknown" then table.insert(unknown, r)
      elseif (r.status == "worse" or r.status == "cantwear") and r.quality <= 2 then table.insert(sell, r)
      elseif r.status == "sidegrade" and r.reason then table.insert(side, r) end
    end
  end
  table.sort(ups, function(a, b) return a.gain > b.gain end)
  if #ups == 0 then
    FC.Print("Upgrades:")
    FC.Print("- Nothing in your bags is clearly better than what you wear (needs 8%+ by your weights).")
  else
    FC.Print("Upgrades (" .. #ups .. "):")
    for i = 1, math.min(8, #ups) do
      local u = ups[i]
      local slotName = SLOT_NAMES[u.cmpSlot] or "Item"
      if u.cmpSlot == 17 then slotName = "Off-hand" elseif u.cmpSlot == 18 then slotName = "Ranged" elseif u.cmpSlot == 13 or u.cmpSlot == 14 then slotName = "Trinket" end
      local head = string.format("- %s: %s  (%s)", slotName, u.link, rating(u.gain))
      if u.check then head = head .. "  |cffffa633check your class can use this weapon type|r" end
      FC.Print(head)
      if u.replacesBoth then
        FC.Print("    replaces both " .. u.curLinks[1] .. " and " .. (u.curLinks[2] or "your off-hand"))
      elseif u.curLink then
        FC.Print("    replaces " .. u.curLink)
      else
        FC.Print("    fills your empty " .. slotName .. " slot")
      end
      local d = diffLine(u.stats, u.curStats or {}, w)
      if d ~= "" then FC.Print("    " .. d) end
      local notes = {}
      if u.hitCapped then table.insert(notes, "some of its Hit is past your cap and isn't counted") end
      if u.lowerTier then table.insert(notes, "lighter armor type than you can wear, but still better") end
      if #notes > 0 then FC.Print("    |cff9aa0a6" .. table.concat(notes, "; ") .. "|r") end
    end
    if #ups > 8 then FC.Print("- ...and " .. (#ups - 8) .. " smaller upgrades.") end
  end
  if #later > 0 then
    FC.Print("Save for later (upgrades once you reach the level):")
    for i = 1, math.min(4, #later) do
      FC.Print(string.format("- %s  (level %d, %s)", later[i].link, later[i].minLevel, pct(later[i].gain)))
    end
  end
  local weak = FC.WeakestSlots(3)
  if #weak > 0 then
    local t = {}
    for i, s in ipairs(weak) do t[i] = s.text end
    FC.Print("Weakest slots (look for upgrades here first):")
    FC.Print("- " .. table.concat(t, ", "))
  end
  if #side > 0 then
    FC.Print("Worth a look:")
    for i = 1, math.min(3, #side) do FC.Print("- " .. side[i].link .. ": " .. side[i].reason) end
  end
  if #sell > 0 then
    FC.Print("Probably safe to sell (" .. #sell .. "):")
    FC.Print("- Worse than what you wear, or you can't use it. Keep anything you want for another spec, form or a friend.")
    local names = {}
    for i = 1, math.min(6, #sell) do names[i] = sell[i].link end
    FC.Print("    " .. table.concat(names, " "))
  end
  if #unknown > 0 then
    FC.Print("Can't score yet (" .. #unknown .. "):")
    FC.Print("- Forever hides these items' stats until you discover them. Equip or inspect them to find out.")
    for i = 1, math.min(5, #unknown) do FC.Print("    " .. unknown[i].link) end
  end
  if loading > 0 then FC.Print(loading .. " item(s) were still loading; open this tab again in a moment.") end
  FC.Print("Weights are generic starting points. Type /fc weights to see them and /fc weight <stat> <value> to tune. Hover any item to see its score on the tooltip.")
end

-- /fc score <item link>: shows how an item was read and scored (to check the parsing).
function FC.ScoreItem(arg)
  local link = arg and string.match(arg, "|H(item:[^|]+)|h")
  if not link then FC.Print("Usage: /fc score then shift-click an item into the chat box, e.g. /fc score [Item]") return end
  local name, quality, ilvl, minLevel, subType, equipLoc = itemInfo(link)
  if not name then FC.Print("The game has not loaded that item yet. Try again in a moment.") return end
  local w = FC.GetWeights()
  local stats, known = itemStats(link)
  FC.Print("Item read:")
  FC.Print("- " .. name .. " (" .. (subType or "?") .. ", " .. (equipLoc or "?") .. ", needs level " .. (minLevel or 0) .. ")")
  if not known then
    FC.Print("- No stats could be read. Forever hides them until you discover them.")
    return
  end
  local parts = {}
  for s, v in pairs(stats) do
    local label = STAT_NAMES[s] or s
    table.insert(parts, { label .. " " .. (s == "dps" and string.format("%.1f", v) or v), (w[s] or 0) * v })
  end
  table.sort(parts, function(a, b) return a[2] > b[2] end)
  local txt = {}
  for i, p in ipairs(parts) do txt[i] = string.format("%s (worth %.1f)", p[1], p[2]) end
  FC.Print("- Stats found: " .. table.concat(txt, ", "))
  FC.Print("- Total score: " .. string.format("%.1f", score(stats, w)))
  local okv, r = pcall(FC.EvaluateItem, link)
  if okv and r then
    local v = FC.ItemVerdict(r)
    if v then FC.Print("- Verdict: " .. v) end
    if r.hitCapped then FC.Print("- Some of its Hit is past your hit cap, so it isn't counted.") end
  end
  local slot = EQUIPLOC_SLOT[equipLoc or ""]
  if slot then
    local cur, ck, cl = equippedScore(slot, w)
    if cl then FC.Print("- You wear " .. cl .. " scoring " .. string.format("%.1f", cur) .. (ck and "." or " (partial: some stats hidden).")) end
  end
end

-- JSON for the optional AI companion (bag items with mapped stats)
function FC.BagJson()
  local ok, res = pcall(function()
    local bags = FC.ScanBags()
    local parts = {}
    for i, it in ipairs(bags) do
      if i > 60 then break end
      local st = {}
      for s, v in pairs(it.stats) do table.insert(st, string.format('"%s":%s', s, tostring(v))) end
      table.insert(parts, string.format('{"name":"%s","slot":%d,"ilvl":%d,"req":%d,"sub":"%s","known":%s,"stats":{%s}}',
        (string.gsub(it.name, '"', "'")), it.slot or 0, it.ilvl, it.minLevel, (string.gsub(it.subType or "", '"', "'")),
        it.known and "true" or "false", table.concat(st, ",")))
    end
    return table.concat(parts, ",")
  end)
  return ok and res or ""
end

function FC.WeightsJson()
  local w = FC.GetWeights()
  local parts = {}
  for s, v in pairs(w) do table.insert(parts, string.format('"%s":%s', s, tostring(v))) end
  return "{" .. table.concat(parts, ",") .. "}"
end
