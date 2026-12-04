-- Built-in spec guides (data-driven). Each entry drives live hints and extra tips in /fc advice.
-- Keyed "CLASS|Spec tree" or "CLASS|Spec tree|Active form name". Add more entries the same way.
-- Only spells you actually know (from your spellbook) are ever mentioned.
local FC = ForeverCoach

FC.Guides = {
  ["DRUID|Feral Combat|Bear Form"] = {
    src = "Forever Feral Druid tank guide (patch 1.60.1)",
    prebuff = { { "Mark of the Wild", "Gift of the Wild" }, { "Thorns" } },
    ready = { "Primal Bite" },      -- "cast whenever available"
    defensives = { "Barkskin", "Frenzied Regeneration" },
    dump = { spell = "Maul", at = 60, keep = "Primal Bite" },
    tips = {
      "Priority: Primal Bite on cooldown, keep 5 Lacerate stacks up, fill with Lacerate (Swipe if immune to bleeds), Maul only to dump spare Rage.",
      "Don't Maul away the Rage you need for Primal Bite, especially when off-tanking or taking little damage.",
      "Keep Demoralizing Roar and Faerie Fire up unless your group already provides them.",
      "Barkskin works while shapeshifted here; Frenzied Regeneration is best used during sustained damage, not at the last moment.",
      "Innervate and Rebirth drop you out of Bear Form: use them on tank swaps, not mid-tank.",
    },
  },
}

local function activeForm()
  if not GetShapeshiftFormInfo then return "" end
  for i = 1, 10 do
    local _, name, active = GetShapeshiftFormInfo(i)
    if not name then break end
    if active then return name end
  end
  return ""
end

function FC.GetGuide()
  local _, class = UnitClass("player")
  local base = class .. "|" .. FC.GetSpec()
  return FC.Guides[base .. "|" .. activeForm()] or FC.Guides[base]
end

local function hasBuff(names)
  for i = 0, 31 do
    local idx = GetPlayerBuff(i, "HELPFUL")
    if not idx or idx < 0 then break end
    GameTooltip:SetOwner(UIParent, "ANCHOR_NONE")
    GameTooltip:SetPlayerBuff(idx)
    local t = GameTooltipTextLeft1 and GameTooltipTextLeft1:GetText()
    if t then
      for j = 1, table.getn(names) do if t == names[j] then return true end end
    end
  end
  return false
end

local function known(name) return FC.spellIndex and FC.spellIndex[name] end

local function ready(name)
  local idx = known(name)
  if not idx then return false end
  local start = GetSpellCooldown(idx, BOOKTYPE_SPELL)
  return start == 0
end

-- Called when combat starts: remind about missing pre-pull buffs.
function FC.GuideStart()
  local g = FC.GetGuide()
  if not g or not g.prebuff then return end
  for i = 1, table.getn(g.prebuff) do
    local names = g.prebuff[i]
    if known(names[1]) or (names[2] and known(names[2])) then
      if not hasBuff(names) then FC.Hint("pre" .. names[1], "Missing buff: " .. names[1], 30) end
    end
  end
end

-- Called every second in combat.
function FC.GuideTick()
  local g = FC.GetGuide()
  if not g then return end
  if g.ready then
    for i = 1, table.getn(g.ready) do
      local n = g.ready[i]
      if ready(n) then FC.Hint("g" .. n, n .. " is ready (use it on cooldown if you have the Rage).", 8) end
    end
  end
  if g.dump and known(g.dump.spell) and UnitMana("player") >= g.dump.at then
    FC.Hint("dump", "Rage is high: " .. g.dump.spell .. " to dump (keep enough for " .. (g.dump.keep or "your key ability") .. ").", 8)
  end
  if g.defensives and UnitHealth("player") / math.max(1, UnitHealthMax("player")) < 0.4 then
    for i = 1, table.getn(g.defensives) do
      local n = g.defensives[i]
      if ready(n) then FC.Hint("def" .. n, "Low health - " .. n .. " is ready!", 6) end
    end
  end
end

function FC.GuideNotes()
  local g = FC.GetGuide()
  if not g or not g.tips then return end
  FC.Print("Guide: " .. g.src)
  for i = 1, table.getn(g.tips) do FC.Print("- " .. g.tips[i]) end
end
