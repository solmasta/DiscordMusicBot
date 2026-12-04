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

  ["PALADIN|Protection"] = {
    src = "Forever Protection Paladin guide (patch 1.60.1); numbers in it are disputed in comments, so none are used here",
    prebuff = {
      { "Righteous Fury" },
      { "Seal of Fury", "Seal of Righteousness", "Seal of Wisdom", "Seal of Light", "Seal of the Crusader", "Seal of Justice", "Seal of Command" },
    },
    ready = { "Holy Shield", "Holy Strike" },
    defensives = { "Templar's Bulwark", "Divine Protection" },
    lowmana = 15,
    tips = {
      "Keep Righteous Fury up and a Seal active before pulling. Seal of Fury's Judgement is your taunt (it taunts for a few seconds), so keep it ready for loose mobs.",
      "Use Holy Strike and Holy Shield on cooldown; Consecration is your AoE threat on up to 4 targets.",
      "Mana is your limit. Players report you can't sustain Consecration on cooldown: use it when mana allows and drink before pulling.",
      "Pick Seals to match what the group needs: Wisdom for mana, Light for healing, Crusader for extra Holy damage taken, Fury for threat and absorb.",
      "Templar's Bulwark is a big 8-second absorb with a Forbearance lockout. Save it for predictable burst, since you have no percent damage reduction cooldown.",
      "Your snap threat is weak unless you take Holy talents, so let the tank-to-DPS threat gap build before heavy AoE.",
    },
  },

  ["WARRIOR|Protection"] = {
    src = "Forever Protection Warrior guide (patch 1.60.1)",
    stance = "Defensive Stance",
    prebuff = { { "Battle Shout" } },
    ready = { "Shield Block", "Shield Slam", "Bloodthirst" },
    defensives = { "Last Stand", "Shield Wall" },
    dump = { spell = "Heroic Strike", at = 40, keep = "Shield Slam / Revenge" },
    tips = {
      "Single target: Shield Block, Revenge, Shield Slam (or Bloodthirst on Fury-Prot), then keep 5 Sunder Armor stacks in a group, then Thunder Clap, Battle Shout, Demoralizing Shout. Rend only if you're already high on threat. Heroic Strike with spare Rage.",
      "AoE: Thunder Clap first, then Shield Block, Revenge, Shield Slam/Bloodthirst, Sunder on the priority target, Battle Shout, Demoralizing Shout, and Cleave with spare Rage.",
      "Sunder Armor is the biggest raid DPS button you press, and Thunder Clap matters more defensively than Demoralizing Shout. If you're the only Warrior, keep Battle Shout, Sunder, Thunder Clap and Demoralizing Shout up.",
      "Shield Wall is your best defensive: use it proactively before heavy damage, not when you're already low. It needs Defensive Stance.",
      "Execute is your best damage under 20% health, but it needs you to leave Defensive Stance: don't swap while Rage is high or damage is heavy.",
      "Retaliation (Battle Stance) is a big cooldown against several enemies, especially with a two-hander. Mocking Blow (Battle Stance) is your backup taunt; Challenging Shout is the AoE taunt.",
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
  if not g then return end
  if g.stance and known(g.stance) and activeForm() ~= g.stance then
    FC.Hint("stance", "Not in " .. g.stance .. ".", 30)
  end
  if not g.prebuff then return end
  for i = 1, table.getn(g.prebuff) do
    local names = g.prebuff[i]
    local anyKnown = false
    for j = 1, table.getn(names) do if known(names[j]) then anyKnown = true end end
    if anyKnown and not hasBuff(names) then
      local label = table.getn(names) > 1 and "a Seal" or names[1]
      FC.Hint("pre" .. names[1], "Missing buff: " .. label, 30)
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
  if g.lowmana and UnitPowerType("player") == 0 and UnitManaMax("player") > 0
     and 100 * UnitMana("player") / UnitManaMax("player") < g.lowmana then
    FC.Hint("lowmana", "Low mana: skip Consecration and drink before the next pull.", 20)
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
