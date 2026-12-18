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
    stacks = { { spell = "Lacerate", n = 5 } },
    dots = { { spell = "Demoralizing Roar", any = true } },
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
    dots = { { spell = "Rake" }, { spell = "Rip" } },
    overcap = { at = 90, msg = "Energy near cap: spend it (Shred/Claw, or Rake/Rip if due)." },
    tips = {
      "Keep Rake up if the target lives 6+ seconds, and a 5-combo-point Rip up on the same terms.",
      "Shred when Clearcasting is active (Claw if you can't Shred, e.g. in front of the target). Otherwise Shred as your filler to build combo points.",
      "Cast Shifting Power on cooldown, but only if no Energy will be wasted.",
      "Pool Energy so you can refresh Rake and Rip instantly. Spend it only to avoid overcapping before Shifting Power is ready or the target dies.",
      "Under 3 seconds of life left with over 3 combo points: Ferocious Bite.",
      "Group utility (Innervate, Rebirth, Abolish Poison, Remove Curse) is worth more than the last 1% of damage. Faerie Fire isn't in this rotation list, but a commenter says the abilities page wants it always up.",
      "Shifting Power turns mana (the cost of Cat Form) into 40 Energy on an 8 second cooldown, so you need a little spare mana for it.",
      "Your auto-attack damage in Cat and Bear Form now scales with your equipped weapon's DPS (per a guide commenter, not the guide itself), so weapon DPS matters. The Gear tab doesn't score weapons, so compare them yourself.",
      "Rend and Tear boosts your melee abilities against bleeding targets, which is another reason to keep Rake and Rip rolling.",
      "Stat priority (Cat): crit, then hit up to the 8% cap, then dodge/parry reduction, haste, weapon DPS, Agility = Strength, Attack Power, then Intellect, Spirit, Stamina. Hit: Nature's Reach gives 2%/4%, so you need less from gear (a commenter corrected the stat page on this). If you ever tank, Stamina becomes your top stat.",
      "Shifting Power costs mana and, per commenters, interrupts the 5-second mana regeneration from Spirit.",
      "If the tank dies, switch to Bear Form and pick up the enemies. Night Elf: Elune's Light gives +10% crit for 15 seconds, so line it up with your burst.",
    },
  },

  ["DRUID|Balance"] = {
    src = "Forever Balance Druid rotation guide (patch 1.60.1)",
    stance = "Moonkin Form",
    ready = {},
    -- DoTs the guide says to keep rolling; the addon reads the real debuff off your target.
    dots = { { spell = "Moonfire" }, { spell = "Insect Swarm" } },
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
    stacks = { { spell = "Sunder Armor", n = 5, any = true, group = true } },
    dots = { { spell = "Thunder Clap", any = true }, { spell = "Demoralizing Shout", any = true } },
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
  if not GetNumShapeshiftForms then return "" end
  for i = 1, GetNumShapeshiftForms() do
    local _, active, _, spellID = GetShapeshiftFormInfo(i)
    if active and spellID then return FC.SpellName(spellID) or "" end
  end
  return ""
end

FC.ActiveForm = activeForm

function FC.GetGuide()
  local _, class = UnitClass("player")
  local base = class .. "|" .. FC.GetSpec()
  return FC.Guides[base .. "|" .. activeForm()] or FC.Guides[base] or FC.Guides[(class or "?") .. "|*"]
end

local function known(name) return FC.spellIndex and FC.spellIndex[name] end

-- Why a spell matters, in a few words (shown in live hints).
local WHY = {
  Rake = "bleed damage", Rip = "your strongest bleed (use at 5 combo points)", Lacerate = "bleed damage and threat",
  ["Demoralizing Roar"] = "enemies hit you for less", ["Demoralizing Shout"] = "enemies hit you for less",
  ["Thunder Clap"] = "slows enemy attacks and adds threat", ["Sunder Armor"] = "lowers armor and builds threat",
  ["Hunter's Mark"] = "extra ranged damage on the target", ["Serpent Sting"] = "damage over time",
  Moonfire = "damage over time", ["Insect Swarm"] = "damage over time",
  ["Primal Bite"] = "your main bear damage and threat", ["Shifting Power"] = "restores 40 Energy",
  ["Rapid Fire"] = "a big burst of damage", ["Bestial Wrath"] = "a big burst of damage",
  Judgement = "damage and seal effects", Consecration = "area damage and threat",
  ["Holy Shield"] = "blocks more attacks and builds threat",
}

FC.WHY = WHY

-- Best thing to press right now: a ready guide spell, else your most-used spell that is ready.
function FC.SuggestNext()
  local g = FC.GetGuide()
  if g and g.ready then
    for _, n in ipairs(g.ready) do
      if known(n) and FC.SpellReady(n) then return n end
    end
  end
  local b = ForeverCoachDB and ForeverCoachDB.baselines and ForeverCoachDB.baselines[FC.GetKey()]
  if b and b.n >= 3 then
    local best, share = nil, 0
    for n, bs in pairs(b.spells) do
      if bs.share > share and FC.spellIndex[n] and FC.SpellReady(n) then best, share = n, bs.share end
    end
    return best
  end
end

local function targetValid()
  local ok, res = pcall(function()
    return UnitExists("target") and UnitCanAttack("player", "target") and not UnitIsDead("target")
  end)
  return ok and res
end

-- Called when combat starts: pre-pull reminders (stance, pet, buffs).
function FC.GuideStart()
  local g = FC.GetGuide()
  if not g then return end
  if g.stance and known(g.stance) and activeForm() ~= g.stance then
    FC.Hint("stance", "You are not in " .. g.stance .. ". Switch before the fight gets going.", 30, 1, g.stance)
  end
  if g.needPet and not UnitExists("pet") then
    FC.Hint("pet", "Your pet is not out. It is a big part of your damage, so summon it.", 30, 1)
  end
  if not g.prebuff then return end
  for i = 1, #g.prebuff do
    local names = g.prebuff[i]
    local anyKnown = false
    for j = 1, #names do if known(names[j]) then anyKnown = true end end
    if anyKnown and not FC.FindAura("player", names, "HELPFUL") then
      local label = names[1]
      if #names > 1 then
        if string.find(names[1], "^Seal of") then label = "a Seal"
        else for j = 1, #names do if known(names[j]) then label = names[j]; break end end end
      end
      FC.Hint("pre" .. names[1], "Buff missing: " .. label .. ". Cast it when you can.", 30, 2, (#names > 1) and nil or names[1])
    end
  end
end

-- Called every second in combat.
function FC.GuideTickRaw()
  local g = FC.GetGuide()
  if not g then return end
  local fight = FC.fight
  local manaPct = FC.ManaPct()
  local cur, _, ptype = FC.Power()

  if g.ready then
    for i = 1, #g.ready do
      local n = g.ready[i]
      local gate = g.manaGate and g.manaGate[n]
      if FC.SpellReady(n) and (not gate or not manaPct or manaPct >= gate) then
        FC.Hint("g" .. n, n .. " is ready" .. (WHY[n] and (": " .. WHY[n] .. ". Use it now.") or ". Use it on cooldown."), 8, 3, n)
      end
    end
  end

  if g.dump and known(g.dump.spell) and cur and cur >= g.dump.at and ptype == 1 then
    FC.Hint("dump", "Rage is piling up. Spend the extra with " .. g.dump.spell .. ", but keep enough for " .. (g.dump.keep or "your key ability") .. ".", 8, 3, g.dump.spell)
  end
  if g.overcap and cur and cur >= g.overcap.at then
    FC.Hint("overcap", g.overcap.msg, 4, 2)
  end
  if g.lowmana and manaPct and manaPct < g.lowmana then
    FC.Hint("lowmana", "Mana is running low. Use cheaper spells now and drink after the fight.", 20, 2)
  end
  if g.manaSpell and manaPct and manaPct <= g.manaSpell.at and FC.SpellReady(g.manaSpell.spell) then
    FC.Hint("manaSpell", "Mana is low. Use " .. g.manaSpell.spell .. " now.", 15, 2, g.manaSpell.spell)
  end

  -- Debuffs and stacks read straight off your target.
  -- no point applying damage over time to a target that is about to die
  local th = FC.TargetHealthFrac and FC.TargetHealthFrac()
  if fight and targetValid() and (GetTime() - fight.start) > 3 and not (th and th < 0.2) then
    if g.dots then
      for i = 1, #g.dots do
        local d = g.dots[i]
        if known(d.spell) then
          local c, rem = FC.FindAura("target", d.spell, d.any and "HARMFUL" or "HARMFUL|PLAYER")
          if not c then
            FC.Hint("dot" .. d.spell, d.spell .. " is not on your target. Apply it" .. (WHY[d.spell] and (" (" .. WHY[d.spell] .. ")") or "") .. ".", 8, 2, d.spell)
          elseif rem < (d.refresh or 2.5) then
            FC.Hint("dot" .. d.spell, d.spell .. " is about to run out. Refresh it" .. (WHY[d.spell] and (" (" .. WHY[d.spell] .. ")") or "") .. ".", 5, 2, d.spell)
          end
        end
      end
    end
    if g.stacks then
      for i = 1, #g.stacks do
        local st = g.stacks[i]
        local inGroup = (not st.group) or (IsInGroup and IsInGroup())
        if known(st.spell) and inGroup then
          local c = FC.FindAura("target", st.spell, st.any and "HARMFUL" or "HARMFUL|PLAYER")
          if (c or 0) < st.n then
            FC.Hint("stk" .. st.spell, st.spell .. " is at " .. (c or 0) .. " of " .. st.n .. " stacks. Keep casting it" .. (WHY[st.spell] and (" (" .. WHY[st.spell] .. ")") or "") .. ".", 6, 2, st.spell)
          end
        end
      end
    end
  end

  local hp = FC.HealthFrac()
  if g.defensives and hp and hp < 0.4 then
    for i = 1, #g.defensives do
      local n = g.defensives[i]
      if FC.SpellReady(n) then FC.Hint("def" .. n, "Health is low. Press " .. n .. " now.", 6, 1, n) end
    end
  end
end

function FC.GuideTick()
  local ok = pcall(FC.GuideTickRaw)
  return ok
end

function FC.GuideNotes()
  local g = FC.GetGuide()
  if not g or not g.tips then return end
  FC.Print("Guide: " .. g.src)
  for i = 1, #g.tips do FC.Print("- " .. g.tips[i]) end
end


-- Leveling help (shown on the Coach tab below level 60). Keyed "CLASS|Spec tree".
-- order: talent points in the order the guide takes them, starting at level 10.
-- train: { spell, "levels it is trained at" } the guide calls mandatory.
FC.Leveling = {
  ["DRUID|Feral Combat"] = {
    src = "Forever Feral Druid leveling guide, 0/34/17 build (patch 1.60.1)",
    order = {
      { "Ferocity", 5 }, { "Feral Swiftness", 2 }, { "Feral Instinct", 3 }, { "Feral Charge", 1 },
      { "Savage Fury", 2 }, { "Sharpened Claws", 2 }, { "Predatory Discipline", 1 }, { "Blood Frenzy", 2 },
      { "Lacerate", 1 }, { "Predatory Strikes", 1 }, { "Leader of the Pack", 1 }, { "Natural Instinct", 2 },
      { "Predatory Strikes", 2 }, { "Rend and Tear", 5 }, { "Shifting Power", 1 }, { "Primal Bite", 1 },
      { "Heart of the Wild", 5 }, { "Natural Shapeshifter", 3 }, { "Reflection", 3 }, { "Naturalist", 5 },
      { "Swiftmend", 1 }, { "Brutal Impact", 2 },
    },
    train = {
      { "Claw", "20, 28, 38, 48, 58" }, { "Rake", "24, 34, 44, 54" }, { "Omen of Clarity", "20" },
      { "Rip", "20, 28, 36, 44, 52, 60" }, { "Primal Bite", "50, 60" }, { "Swipe", "16, 24, 34, 44, 54" },
      { "Faerie Fire", "18, 30, 42, 54" }, { "Barkskin", "44" },
    },
    skip = "Abolish Poison (Cure Poison is enough), Track Humanoids, Cower, Soothe Animal, Entangling Roots past rank 1, Starfire (use Wrath).",
    tips = {
      "Cat Form unlocks at level 20, so early levels feel slow. Spell power gear helps your spells until then, and Thorns scales with it.",
      "Get used to tanking early: jumping into dungeons helps with a lot of open-world elite quests.",
      "Mana is your weakness while leveling. This build takes Natural Shapeshifter and Reflection to cut drinking time, though some players say those points are better spent elsewhere.",
      "Eat Well Fed food: in Forever it also gives +5% experience from kills.",
    },
  },
}

-- Plain-text leveling section for the Coach tab.
function FC.ShowLeveling()
  local _, class = UnitClass("player")
  local lv = UnitLevel("player")
  if not lv or lv >= 60 then return end
  local L = FC.Leveling[class .. "|" .. FC.GetSpec()]
  if not L then return end
  FC.Print("Leveling help (level " .. lv .. "):")
  -- Talent order, expanded one point per level starting at level 10
  local pts = {}
  for _, e in ipairs(L.order) do
    for r = 1, e[2] do table.insert(pts, { e[1], r, e[2] }) end
  end
  local first = lv >= 10 and lv or 10
  local line = {}
  for l = first, math.min(first + 2, 60) do
    local p = pts[l - 9]
    if p then table.insert(line, string.format("level %d: %s%s", l, p[1], p[3] > 1 and (" (rank " .. p[2] .. ")") or "")) end
  end
  if lv < 10 then
    FC.Print("- You get your first talent point at level 10.")
  elseif #line > 0 then
    FC.Print("- Talent points to take next: " .. table.concat(line, ", ") .. ".")
  end
  -- Abilities with a training level close to yours
  local soon = {}
  for _, t in ipairs(L.train) do
    for lvlStr in string.gmatch(t[2], "%d+") do
      local tl = tonumber(lvlStr)
      if tl and tl >= lv - 3 and tl <= lv + 3 then table.insert(soon, t[1] .. " (level " .. tl .. ")") end
    end
  end
  if #soon > 0 then FC.Print("- Train soon at your class trainer: " .. table.concat(soon, ", ") .. ".") end
  if L.skip then FC.Print("- Safe to skip training (saves gold): " .. L.skip) end
  for _, t in ipairs(L.tips or {}) do FC.Print("- " .. t) end
  FC.Print("- Source: " .. L.src)
end
