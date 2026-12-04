-- Inventory scan, stat weights, and gear upgrade advice.
-- Weights are generic starting points (not simmed) and can be tuned with /fc weight.
-- Forever hides item stats until discovered: items with unknown stats are listed, never guessed.
local FC = ForeverCoach

local STAT_NAMES = {
  str = "Strength", agi = "Agility", sta = "Stamina", int = "Intellect", spi = "Spirit",
  ap = "Attack Power", sp = "Spell Power", heal = "Healing", hit = "Hit", crit = "Crit",
  mp5 = "MP5", armor = "Armor", def = "Defense", block = "Block Value", avoid = "Dodge/Parry",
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
  ["DRUID|Feral Combat"] = { crit = 2.2, hit = 2.0, agi = 1.2, str = 1.2, ap = 0.6, int = 0.3, sta = 0.3, spi = 0.2 },
  ["DRUID|Feral Combat|Bear Form"] = { sta = 1.5, armor = 0.06, agi = 1.0, str = 0.5, ap = 0.3, avoid = 1.0, hit = 0.8 },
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

-- Returns mapped stats {str=..}, known(boolean)
local function itemStats(link)
  local raw = rawStats(link)
  local out, any = {}, false
  for k, v in pairs(raw) do
    local s = classify(k)
    if s and type(v) == "number" then out[s] = (out[s] or 0) + v; any = true end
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
  INVTYPE_FINGER = 11, INVTYPE_CLOAK = 15, INVTYPE_SHIELD = 17,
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
  FC.Print("Change one with /fc weight <stat> <value>  (stats: str agi sta int spi ap sp heal hit crit mp5 armor def block avoid). /fc weight reset restores defaults.")
end

function FC.SetWeight(stat, value)
  local base = select(2, FC.GetWeights())
  ForeverCoachDB.weights = ForeverCoachDB.weights or {}
  if stat == "reset" then ForeverCoachDB.weights[base] = nil; FC.Print("Weights reset for " .. base .. ".") return end
  if not STAT_NAMES[stat] then FC.Print("Unknown stat. Use: str agi sta int spi ap sp heal hit crit mp5 armor def block avoid") return end
  local v = tonumber(value)
  if not v then FC.Print("Usage: /fc weight <stat> <number>") return end
  ForeverCoachDB.weights[base] = ForeverCoachDB.weights[base] or {}
  ForeverCoachDB.weights[base][stat] = v
  FC.Print("Weight for " .. STAT_NAMES[stat] .. " set to " .. v .. " (" .. base .. ").")
end

local SLOT_NAMES = { [1] = "Head", [2] = "Neck", [3] = "Shoulders", [5] = "Chest", [6] = "Waist", [7] = "Legs",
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
    if s ~= "dps" then
      local d = (new[s] or 0) - (old[s] or 0)
      if d ~= 0 then table.insert(rows, { s = s, d = d, mag = math.abs(d) * (w[s] or 0.05) }) end
    end
  end
  table.sort(rows, function(a, b) return a.mag > b.mag end)
  local parts = {}
  for i = 1, math.min(5, #rows) do
    local r = rows[i]
    local label = (r.d > 0 and "+" or "") .. r.d .. " " .. (STAT_NAMES[r.s] or r.s)
    parts[i] = r.d > 0 and green(label) or red(label)
  end
  return table.concat(parts, "  ")
end

local function rating(gain)
  if gain >= 50 then return "Big upgrade" elseif gain >= 20 then return "Solid upgrade" end
  return "Small upgrade"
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
  if unknownEquipped > 0 then FC.Print("- " .. unknownEquipped .. " worn item(s) have undiscovered stats, so these totals are partial.") end

  -- Upgrades from bags
  local bags, loading = FC.ScanBags()
  local tierNeeded = bestArmorTier()
  local lvl = UnitLevel("player")
  local ups, unknown, later = {}, {}, {}
  for _, it in ipairs(bags) do
    local slot = it.slot
    if slot then
      local armorOk = true
      if ARMOR_SLOTS[slot] then
        local t = TIER[it.subType or ""]
        if t and t ~= tierNeeded then armorOk = false end
      end
      if not armorOk then
        -- wrong armor type for your class: skip silently
      elseif it.minLevel > lvl then
        table.insert(later, it)
      elseif not it.known then
        table.insert(unknown, it)
      else
        local candScore = score(it.stats, w)
        local cmpSlot = slot
        local curScore, curKnown, curLink
        if slot == 11 then
          local a, ak, al = equippedScore(11, w); local b2, bk, bl = equippedScore(12, w)
          if b2 < a then cmpSlot = 12; curScore, curKnown, curLink = b2, bk, bl
          else curScore, curKnown, curLink = a, ak, al end
          curKnown = ak and bk
        else
          curScore, curKnown, curLink = equippedScore(slot, w)
        end
        if curKnown ~= false or curScore == 0 then
          local gain = (candScore - curScore) / math.max(curScore, 1) * 100
          if candScore > curScore and gain >= 8 then
            local oldStats = curLink and itemStats(curLink) or {}
            table.insert(ups, { it = it, gain = gain, slot = slot, curLink = curLink, oldStats = oldStats })
          end
        end
      end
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
      local slotName = SLOT_NAMES[u.slot] or "Item"
      local head = string.format("- %s: %s  (%s)", slotName, u.it.link, rating(u.gain))
      FC.Print(head)
      if u.curLink then
        FC.Print("    replaces " .. u.curLink)
      else
        FC.Print("    fills your empty " .. slotName .. " slot")
      end
      local d = diffLine(u.it.stats, u.oldStats, w)
      if d ~= "" then FC.Print("    " .. d) end
    end
    if #ups > 8 then FC.Print("- ...and " .. (#ups - 8) .. " smaller upgrades.") end
  end
  if #later > 0 then
    FC.Print("Save for later (level too low):")
    for i = 1, math.min(4, #later) do
      FC.Print(string.format("- %s  (level %d)", later[i].link, later[i].minLevel))
    end
  end
  if #unknown > 0 then
    FC.Print("Can't score yet (" .. #unknown .. "):")
    FC.Print("- Forever hides these items' stats until you discover them. Equip or inspect them to find out.")
    for i = 1, math.min(5, #unknown) do FC.Print("    " .. unknown[i].link) end
  end
  if loading > 0 then FC.Print(loading .. " item(s) were still loading; open this tab again in a moment.") end
  FC.Print("Weights are generic starting points. Type /fc weights to see them and /fc weight <stat> <value> to tune. Trinkets and weapons are not scored.")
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
