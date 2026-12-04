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

  ["HUNTER|Survival"] = {
    src = "Forever Survival Hunter (full melee) rotation guide (patch 1.60.1)",
    prebuff = { { "Trueshot Aura" } },
    ready = { "Rapid Fire", "Immolation Trap", "Strider Kick", "Summon Hawk" },
    -- The guide gives no durations for these, so only "apply if missing" hints (no refresh timers).
    dots = { { spell = "Hunter's Mark" }, { spell = "Serpent Sting" } },
    tips = {
      "Full melee priority: keep Hunter's Mark up, keep Raptor Strike queued, use Mongoose Bite, Immolation Trap, Strider Kick, and Summon Hawk when talented.",
      "If Serpent Sting has dropped and you have the Strider Kick buff: run out, cast Serpent Sting plus Auto Shot, then run back in.",
      "Rapid Fire is your only DPS cooldown: use it whenever it's up, ideally with an on-use trinket or racial.",
      "Utility only when a fight needs it: Freezing or Frost Trap on adds, Viper Sting for mana drain, Tranquilizing Shot to dispel an enrage (if you have it).",
      "Hunter's Mark and Trueshot Aura mainly help you and other Hunters, but keep both up.",
    },
  },

  ["HUNTER|Beast Mastery"] = {
    src = "Forever Beast Mastery Hunter rotation guide (patch 1.60.1)",
    needPet = true,
    prebuff = { { "Trueshot Aura" } },
    ready = { "Bestial Wrath", "Rapid Fire", "Summon Hawk", "Arcane Shot", "Aimed Shot" },
    -- The guide gives no durations for these, so only "apply if missing" hints (no refresh timers).
    dots = { { spell = "Hunter's Mark" }, { spell = "Serpent Sting" } },
    tips = {
      "Priority: keep Hunter's Mark and Serpent Sting up, use Summon Hawk, cast Arcane Shot every third rotation instead of Summon Hawk, and use Aimed Shot.",
      "Rapid Fire and Bestial Wrath are your two DPS cooldowns: use them whenever they're up, ideally with an on-use trinket or racial.",
      "Intimidation: use it whenever there's a target to stun, otherwise it's only a tiny DPS gain.",
      "Utility only when a fight needs it: Freezing or Frost Trap on adds, Viper Sting for mana drain, Tranquilizing Shot to dispel an enrage (if you have it).",
      "Hunter's Mark and Trueshot Aura mainly help you and other Hunters, but keep both up.",
    },
  },

  ["HUNTER|Marksmanship"] = {
    src = "Forever Marksmanship Hunter rotation guide (patch 1.60.1)",
    prebuff = { { "Trueshot Aura" } },
    ready = { "Rapid Fire", "Arcane Shot", "Aimed Shot", "Sniper Shot" },
    -- The guide gives no durations for these, so only "apply if missing" hints (no refresh timers).
    dots = { { spell = "Hunter's Mark" }, { spell = "Serpent Sting" } },
    tips = {
      "Priority: keep Hunter's Mark on the target, keep Serpent Sting up, then Arcane Shot, Aimed Shot, and Sniper Shot when talented.",
      "Rapid Fire is your only DPS cooldown: use it whenever it's up, ideally with an on-use trinket or racial.",
      "Hunter's Mark and Trueshot Aura mainly help you and other Hunters, but keep both up.",
      "Utility only when a fight needs it: Freezing or Frost Trap on adds, Viper Sting for mana drain, Tranquilizing Shot to dispel an enrage (if you have it).",
      "The author says trap-weaving on single target isn't worth it: ranged and melee attack timers clash and you'd mess up other cooldowns.",
    },
  },

  ["DRUID|Feral Combat|Cat Form"] = {
    src = "Forever Feral Druid DPS rotation guide (patch 1.60.1)",
    ready = { "Shifting Power" },
    overcap = { at = 90, msg = "Energy near cap: spend it (Shred/Claw, or Rake/Rip if due)." },
    tips = {
      "Keep Rake up if the target lives 6+ seconds, and a 5-combo-point Rip up on the same terms.",
      "Shred when Clearcasting is active (Claw if you can't Shred, e.g. in front of the target). Otherwise Shred as your filler to build combo points.",
      "Cast Shifting Power on cooldown, but only if no Energy will be wasted.",
      "Pool Energy so you can refresh Rake and Rip instantly. Spend it only to avoid overcapping before Shifting Power is ready or the target dies.",
      "Under 3 seconds of life left with over 3 combo points: Ferocious Bite.",
      "Group utility (Innervate, Rebirth, Abolish Poison, Remove Curse) is worth more than the last 1% of damage. Faerie Fire isn't in this rotation list, but a commenter says the abilities page wants it always up.",
    },
  },

  ["DRUID|Balance"] = {
    src = "Forever Balance Druid rotation guide (patch 1.60.1)",
    stance = "Moonkin Form",
    ready = {},
    -- DoTs the guide says to keep rolling; durations can change with idols/tier sets.
    dots = { { spell = "Moonfire", dur = 15 }, { spell = "Insect Swarm", dur = 14 } },
    manaSpell = { spell = "Innervate", at = 10 },
    lowmana = 25,
    tips = {
      "Open with Wrath, apply Insect Swarm and Moonfire, then cycle 1 Wrath + 2 Starfire. Each Wrath that lands banks 2 Eclipse charges, and both Starfires spend them.",
      "Refresh each DoT as it falls off (Moonfire 15s, Insect Swarm 14s), then pick the cycle back up with a Wrath.",
      "A Wrath that misses or resists banks no Eclipse charges, and an uncharged Starfire is your slowest cast, so plan for the miss. Hit matters more for Balance than most casters.",
      "Omen of Clearcasting procs off your spells and Wrath doesn't consume it, so a proc during a Wrath makes the next Starfire free.",
      "Low on mana: chain-cast Wrath while you wait for a Dark/Demonic Rune, Major Mana Potion or Innervate. Dropping Moonfire is your other lever, since it's the most expensive spell on a single target.",
      "Innervate at about 10% mana (it may help the raid more on another player). Skyborne Read Leyline gives extra mana; Night Elf Elune's Light goes with a spellpower potion.",
      "Agree before the pull on which druid keeps Faerie Fire on the boss. Moonkin Form gives the raid a spell crit buff.",
      "Leveling (from the author): chain Wrath with Entangling Roots under level 20, use Starfire as soon as you get it, and chain Hurricane on 4+ enemies from around level 40 if you can drink between packs.",
    },
  },

  ["PALADIN|Protection"] = {
    src = "Forever Protection Paladin rotation guide (patch 1.60.1)",
    prebuff = {
      { "Righteous Fury" },
      { "Retribution Aura" },
      { "Seal of Fury", "Seal of Righteousness", "Seal of Wisdom", "Seal of Light", "Seal of the Crusader", "Seal of Justice", "Seal of Command" },
    },
    ready = { "Judgement", "Consecration", "Holy Shock", "Holy Shield", "Holy Strike" },
    manaGate = { Consecration = 30 },   -- only nag about Consecration when mana is above this %
    defensives = { "Templar's Bulwark", "Lay on Hands" },
    lowmana = 15,
    tips = {
      "Single target: keep Seal of Fury up, Judgement (off the GCD), Consecration if mana allows, Holy Shock (if talented), Holy Shield, Holy Strike. Exorcism on Undead/Demons, Hammer of Wrath when tanking 0-1 targets.",
      "AoE: Seal of Fury, Judgement, Consecration (mana permitting), Holy Wrath on Undead/Demons if you're not tanking, Holy Shield, Holy Shock, Holy Strike, Exorcism, Hammer of Wrath on 0-1 targets.",
      "Try to land 2 Holy Strikes inside each Holy Shield window; don't burn Holy Strike if Holy Shield is about to come off cooldown.",
      "Open with your assigned seal debuff: Seal of the Crusader or Seal of Wisdom on the first Judgement, but skip it if the target won't live 20-30 seconds. Swift Judgement resets Judgement for extra opening threat.",
      "Consecration is the first thing to drop when mana is tight. Keep Righteous Fury and Retribution Aura up before pulling.",
      "Save Templar's Bulwark (a flat absorb) for heavy incoming damage. Divine Shield plus Seal of Fury's taunt, or plus Swift Judgement, forces a mob to hit you while you're immune.",
      "Spare globals are for utility: Cleanse, Blessing of Protection or Freedom on allies (reapply your blessing after), and a 1-hour Blessing of Kings.",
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
  if g.needPet and not UnitExists("pet") then
    FC.Hint("pet", "No pet out - summon your pet.", 30)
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
    local manaPct = 100
    if UnitPowerType("player") == 0 and UnitManaMax("player") > 0 then
      manaPct = 100 * UnitMana("player") / UnitManaMax("player")
    end
    for i = 1, table.getn(g.ready) do
      local n = g.ready[i]
      local gate = g.manaGate and g.manaGate[n]
      if ready(n) and (not gate or manaPct >= gate) then FC.Hint("g" .. n, n .. " is ready (use it on cooldown if you have the Rage).", 8) end
    end
  end
  if g.dump and known(g.dump.spell) and UnitMana("player") >= g.dump.at then
    FC.Hint("dump", "Rage is high: " .. g.dump.spell .. " to dump (keep enough for " .. (g.dump.keep or "your key ability") .. ").", 8)
  end
  if g.overcap and UnitMana("player") >= g.overcap.at then
    FC.Hint("overcap", g.overcap.msg, 4)
  end
  if g.lowmana and UnitPowerType("player") == 0 and UnitManaMax("player") > 0
     and 100 * UnitMana("player") / UnitManaMax("player") < g.lowmana then
    FC.Hint("lowmana", "Low mana: skip Consecration and drink before the next pull.", 20)
  end
  if g.manaSpell and UnitPowerType("player") == 0 and UnitManaMax("player") > 0
     and 100 * UnitMana("player") / UnitManaMax("player") <= g.manaSpell.at and ready(g.manaSpell.spell) then
    FC.Hint("manaSpell", "Mana is low - use " .. g.manaSpell.spell .. ".", 15)
  end
  if g.dots and FC.fight and UnitExists("target") and UnitCanAttack("player", "target") and not UnitIsDead("target") then
    local t = GetTime()
    for i = 1, table.getn(g.dots) do
      local d = g.dots[i]
      if known(d.spell) then
        local last = FC.lastSpellSeen[d.spell]
        if not last then
          if t - FC.fight.start > 3 then FC.Hint("dot" .. d.spell, "Apply " .. d.spell .. ".", 10) end
        elseif d.dur and t - last > d.dur - 1.5 then
          FC.Hint("dot" .. d.spell, "Refresh " .. d.spell .. ".", 6)
        end
      end
    end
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
