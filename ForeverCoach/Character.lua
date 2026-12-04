-- Character scan + local build checks (Vanilla 1.12 / Lua 5.0)
local FC = ForeverCoach

local SLOTS = {
  [1] = "Head", [2] = "Neck", [3] = "Shoulder", [5] = "Chest", [6] = "Waist", [7] = "Legs",
  [8] = "Feet", [9] = "Wrist", [10] = "Hands", [11] = "Ring1", [12] = "Ring2", [13] = "Trinket1",
  [14] = "Trinket2", [15] = "Back", [16] = "MainHand", [17] = "OffHand", [18] = "Ranged",
}
-- Slots worth enchanting in Vanilla (head/legs are via tokens, so not nagged).
local ENCHANT_SLOTS = { 5, 8, 9, 10, 15, 16 }

FC.Char = { issues = {} }
local dirty = true

local function q(s) local r = string.gsub(s or "", '"', "'") return r end

function FC.ScanCharacter()
  local items, issues, parts = {}, {}, {}
  local level = UnitLevel("player")
  for slot, label in pairs(SLOTS) do
    local link = GetInventoryItemLink("player", slot)
    if link then
      local _, _, id, ench = string.find(link, "item:(%d+):(%d+)")
      local _, _, name = string.find(link, "%[(.-)%]")
      local quality, ilvl = 0, 0
      if GetItemInfo then
        local _, _, qual, minLvl = GetItemInfo(id or 0)
        quality = qual or 0; ilvl = minLvl or 0
      end
      local dur, maxdur = nil, nil
      if GetInventoryItemDurability then dur, maxdur = GetInventoryItemDurability(slot) end
      local pct = (dur and maxdur and maxdur > 0) and (100 * dur / maxdur) or 100
      if pct < 30 then table.insert(issues, label .. " durability is " .. math.floor(pct) .. "%.") end
      table.insert(parts, string.format('{"slot":"%s","name":"%s","id":%d,"ench":%d,"q":%d,"req":%d,"dur":%d}',
        label, q(name), tonumber(id) or 0, tonumber(ench) or 0, quality, ilvl, math.floor(pct)))
    elseif slot ~= 17 and slot ~= 18 and slot ~= 2 or (slot == 2 and level >= 20) then
      if slot ~= 17 then table.insert(issues, label .. " slot is empty.") end
    end
  end
  if level >= 30 then
    for i = 1, table.getn(ENCHANT_SLOTS) do
      local slot = ENCHANT_SLOTS[i]
      local link = GetInventoryItemLink("player", slot)
      if link then
        local _, _, ench = string.find(link, "item:%d+:(%d+)")
        if (tonumber(ench) or 0) == 0 then table.insert(issues, SLOTS[slot] .. " has no enchant.") end
      end
    end
  end
  -- Talents
  local talents, tabs = {}, {}
  for tab = 1, GetNumTalentTabs() do
    local tname, _, pts = GetTalentTabInfo(tab)
    table.insert(tabs, string.format('{"tree":"%s","points":%d}', q(tname), pts or 0))
    for i = 1, GetNumTalents(tab) do
      local name, _, tier, _, rank, maxRank = GetTalentInfo(tab, i)
      if name then
        -- Full tree (spent or not): Forever's talents are customized, so the AI must see them all.
        table.insert(talents, string.format('{"t":"%s","n":"%s","r":%d,"m":%d,"tier":%d}',
          q(tname), q(name), rank or 0, maxRank or 0, tier or 0))
      end
    end
  end
  local free = UnitCharacterPoints and UnitCharacterPoints("player") or 0
  if free and free > 0 then table.insert(issues, free .. " unspent talent point(s).") end
  -- Spellbook (highest rank per ability) so advice only names abilities this server actually gives you
  local book, order = {}, {}
  for i = 1, 300 do
    local sname, srank = GetSpellName(i, BOOKTYPE_SPELL)
    if not sname then break end
    if not book[sname] then table.insert(order, sname) end
    book[sname] = srank or ""
  end
  local spells = {}
  for i = 1, table.getn(order) do
    spells[i] = string.format('{"n":"%s","r":"%s"}', q(order[i]), q(book[order[i]]))
  end
  -- Stats
  local _, class = UnitClass("player")
  local ap = UnitAttackPower("player") or 0
  local _, armor = UnitArmor("player")
  local json = string.format(
    '{"class":"%s","race":"%s","level":%d,"hp":%d,"mana":%d,"str":%d,"agi":%d,"sta":%d,"int":%d,"spi":%d,"ap":%d,"armor":%d,"free_points":%d,"trees":[%s],"talents":[%s],"spells":[%s],"items":[%s]}',
    class or "?", q(UnitRace("player")), level, UnitHealthMax("player"), UnitManaMax("player"),
    (UnitStat("player", 1)), (UnitStat("player", 2)), (UnitStat("player", 3)),
    (UnitStat("player", 4)), (UnitStat("player", 5)), ap, armor or 0, free or 0,
    table.concat(tabs, ","), table.concat(talents, ","), table.concat(spells, ","), table.concat(parts, ","))
  ForeverCoachDB = ForeverCoachDB or {}
  ForeverCoachDB.exportCharacter = { json }
  FC.Char.issues = issues
  dirty = false
end

function FC.ShowBuild()
  FC.ScanCharacter()
  local iss = FC.Char.issues
  if table.getn(iss) == 0 then FC.Print("Gear check: nothing obvious to fix.") else
    FC.Print("Gear check:")
    for i = 1, table.getn(iss) do FC.Print("- " .. iss[i]) end
  end
  local a = ForeverCoachAdvice
  if a and a.build and table.getn(a.build) > 0 then
    FC.Print("AI build advice" .. ((a.statpriority and a.statpriority ~= "") and (" (stats: " .. a.statpriority .. ")") or "") .. ":")
    for i = 1, table.getn(a.build) do FC.Print(i .. ". " .. a.build[i]) end
  else
    FC.ShowLocalBuild()
  end
end

local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:RegisterEvent("CHARACTER_POINTS_CHANGED")
f:RegisterEvent("UNIT_INVENTORY_CHANGED")
f:RegisterEvent("PLAYER_LEAVING_WORLD")
local t = 0
f:SetScript("OnEvent", function(self_, p1_, p2_) local this = self_ or this; local event = p1_ or event; local arg1 = p2_ or arg1
  if event == "UNIT_INVENTORY_CHANGED" and arg1 ~= "player" then return end
  if event == "PLAYER_LEAVING_WORLD" then FC.ScanCharacter() return end
  dirty = true
end)
f:SetScript("OnUpdate", function(self_, p1_) local this = self_ or this; local arg1 = p1_ or arg1
  t = t + arg1
  if t < 2 then return end
  t = 0
  if dirty and not UnitAffectingCombat("player") then FC.ScanCharacter() end
end)
