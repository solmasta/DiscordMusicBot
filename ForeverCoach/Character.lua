-- Character scan + local build checks (modern Classic-era client)
local FC = ForeverCoach

local SLOTS = {
  [1] = "Head", [2] = "Neck", [3] = "Shoulder", [5] = "Chest", [6] = "Waist", [7] = "Legs",
  [8] = "Feet", [9] = "Wrist", [10] = "Hands", [11] = "Ring1", [12] = "Ring2", [13] = "Trinket1",
  [14] = "Trinket2", [15] = "Back", [16] = "MainHand", [17] = "OffHand", [18] = "Ranged",
}
-- Slots worth enchanting (head/legs are via tokens, so not nagged).
local ENCHANT_SLOTS = { 5, 8, 9, 10, 15, 16 }

FC.Char = { issues = {} }
local dirty = true

local function q(s) return (string.gsub(s or "", '"', "'")) end

local function unspentPoints()
  if GetUnspentTalentPoints then return GetUnspentTalentPoints() or 0 end
  if UnitCharacterPoints then return UnitCharacterPoints("player") or 0 end
  return 0
end

function FC.ScanCharacter()
  local items, issues = {}, {}
  local level = UnitLevel("player")

  for slot, label in pairs(SLOTS) do
    local link = GetInventoryItemLink("player", slot)
    if link then
      local id, ench = string.match(link, "item:(%d+):(%d*)")
      local name = string.match(link, "%[(.-)%]")
      local quality, ilvl = 0, 0
      if GetItemInfo then
        local _, _, qual, lvl = GetItemInfo(link)
        quality = qual or 0; ilvl = lvl or 0
      end
      local pct = 100
      if GetInventoryItemDurability then
        local dur, maxdur = GetInventoryItemDurability(slot)
        if dur and maxdur and maxdur > 0 then pct = 100 * dur / maxdur end
      end
      if pct < 30 then table.insert(issues, label .. " durability is " .. math.floor(pct) .. "%.") end
      table.insert(items, string.format('{"slot":"%s","name":"%s","id":%d,"ench":%d,"q":%d,"ilvl":%d,"dur":%d}',
        label, q(name), tonumber(id) or 0, tonumber(ench) or 0, quality, ilvl, math.floor(pct)))
    elseif slot ~= 17 and slot ~= 18 and (slot ~= 2 or level >= 20) then
      table.insert(issues, label .. " slot is empty.")
    end
  end

  if level >= 30 then
    for i = 1, #ENCHANT_SLOTS do
      local slot = ENCHANT_SLOTS[i]
      local link = GetInventoryItemLink("player", slot)
      if link then
        local ench = string.match(link, "item:%d+:(%d*)")
        if (tonumber(ench) or 0) == 0 then table.insert(issues, SLOTS[slot] .. " has no enchant.") end
      end
    end
  end

  -- Talents (full tree, so the AI sees Forever's custom talents)
  local talents, trees = {}, {}
  pcall(function()
    if GetNumTalentTabs then
      for tab = 1, GetNumTalentTabs() do
        local tname, pts = FC.TabInfo(tab)
        table.insert(trees, string.format('{"tree":"%s","points":%d}', q(tname), pts or 0))
        for i = 1, GetNumTalents(tab) do
          local name, _, tier, _, rank, maxRank = GetTalentInfo(tab, i)
          if name then
            table.insert(talents, string.format('{"t":"%s","n":"%s","r":%d,"m":%d,"tier":%d}',
              q(tname), q(name), rank or 0, maxRank or 0, tier or 0))
          end
        end
      end
    end
  end)
  local free = unspentPoints()
  if free > 0 then table.insert(issues, free .. " unspent talent point(s).") end

  -- Spellbook (highest rank per ability)
  local spells = {}
  for name, info in pairs(FC.spellIndex or {}) do
    table.insert(spells, string.format('{"n":"%s","r":"%s"}', q(name), q(info.rank)))
  end

  -- What the built-in guide says for this spec (so the AI builds on it instead of contradicting it)
  local guideJson = "null"
  pcall(function()
    local g = FC.GetGuide and FC.GetGuide()
    if g and g.tips then
      local gt = {}
      for _, t in ipairs(g.tips) do table.insert(gt, '"' .. q(t) .. '"') end
      guideJson = string.format('{"src":"%s","tips":[%s]}', q(g.src or ""), table.concat(gt, ","))
    end
  end)

  local _, class = UnitClass("player")
  local ap = 0
  if UnitAttackPower then
    local base, pos, neg = UnitAttackPower("player")
    ap = (base or 0) + (pos or 0) + (neg or 0)
  end
  local _, armor = UnitArmor("player")
  local json = string.format(
    '{"class":"%s","race":"%s","level":%d,"hp":%d,"str":%d,"agi":%d,"sta":%d,"int":%d,"spi":%d,"ap":%d,"armor":%d,"free_points":%d,"trees":[%s],"talents":[%s],"spells":[%s],"items":[%s],"weights":%s,"bags":[%s],"guide":%s}',
    class or "?", q(UnitRace("player")), level, UnitHealthMax("player"),
    (UnitStat("player", 1)), (UnitStat("player", 2)), (UnitStat("player", 3)),
    (UnitStat("player", 4)), (UnitStat("player", 5)), ap, armor or 0, free,
    table.concat(trees, ","), table.concat(talents, ","), table.concat(spells, ","), table.concat(items, ","),
    (FC.WeightsJson and FC.WeightsJson() or "{}"), (FC.BagJson and FC.BagJson() or ""), guideJson)
  ForeverCoachDB = ForeverCoachDB or {}
  ForeverCoachDB.exportCharacter = { json }
  FC.Char.issues = issues
  dirty = false
end

function FC.ShowBuild()
  if not pcall(FC.ScanCharacter) then FC.Print("Couldn't read your character right now (try again out of combat).") end
  if FC.ShowTalents then pcall(FC.ShowTalents) end
  local iss = FC.Char.issues
  if #iss == 0 then FC.Print("Gear check: nothing obvious to fix.") else
    FC.Print("Gear check:")
    for i = 1, #iss do FC.Print("- " .. iss[i]) end
  end
  local a = ForeverCoachAdvice
  if a and a.build and #a.build > 0 then
    FC.Print("AI build advice" .. ((a.statpriority and a.statpriority ~= "") and (" (stats: " .. a.statpriority .. ")") or "") .. ":")
    for i = 1, #a.build do FC.Print(i .. ". " .. a.build[i]) end
  else
    FC.ShowLocalBuild()
  end
end

local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:RegisterEvent("CHARACTER_POINTS_CHANGED")
f:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
f:RegisterEvent("PLAYER_LOGOUT")
local t = 0
f:SetScript("OnEvent", function(self, event)
  if event == "PLAYER_LOGOUT" then pcall(FC.ScanCharacter) return end
  dirty = true
end)
f:SetScript("OnUpdate", function(self, e)
  t = t + e
  if t < 2 then return end
  t = 0
  if dirty and not UnitAffectingCombat("player") then pcall(FC.ScanCharacter) end
end)
