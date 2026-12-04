# Forever Rotations

One-button rotation macros for **Druids (Feral cat, Feral bear, Balance); Combat and Assassination Rogues; Beast Mastery, Marksmanship and Survival Hunters; Arms, Fury and Protection Warriors; Retribution, Shockadin and Protection Paladins; Affliction, Demonology and Destruction Warlocks; Enhancement Shamans; Arcane, Fire and Frost Mages; and Shadow Priests in WoW:
Forever**. On any other class the addon stays quiet: no minimap button, no timers, no chat messages.

The addon works like GSE: your `WFRotation` macro clicks a hidden sequence button, and each press
runs the next step of the rotation you picked. Sequences can have many steps (each press up to the
game's 255-character macro limit), lines that run on every press, once at the start or after each
loop, sequential or priority stepping, and separate versions for open world, dungeons, raids and PvP
that switch automatically when you zone. You can write your own in the window and share them as
text. Every built-in rotation uses only abilities listed in the Forever class guides on Wowhead.

## Install

Copy the `ForeverRotations` folder to `World of Warcraft/<your Forever folder>/Interface/AddOns/`
and restart the game (or `/reload`).

## Use

1. Click the minimap button or type `/forever` to open the window.
2. Click a rotation. It becomes the **active** rotation straight away (the list marks it **ACTIVE**).
3. Either:
   - **Set key:** press a key or extra mouse button. That key always runs the **active** rotation, in
     every form, with no action bar slot needed. Clicking another rotation changes what the key does.
   - **Pick up macro:** puts **that rotation's own macro** (for example `FR Cat ST`, `FR Bear AoE`) on
     your cursor. Drop it on any action bar slot. Pick up several to have Single Target and AoE side by
     side: each slot always runs its own rotation, whichever one is active in the window.

Use action bar slots on a bar that does not change when you shapeshift. The key also appears in Esc >
Options > Key Bindings > AddOns > Forever Rotations; `/forever bind F` and `/forever unbind` work too.
Shapeshift into your form yourself: the macros never change form.

## Rotations

Every rotation is **one button with no modifier keys**: just press it. Each spec has a
**Single Target** rotation and, where its Forever kit has an AoE ability, an **AoE** rotation.
Every rotation uses only abilities from the Forever class guides.

| Spec | Single Target | AoE |
|---|---|---|
| **Feral Cat** | Pounce from Prowl, Shifting Power, Faerie Fire (Feral), Rake, Claw, Claw, Rake, Claw, Rip (5-point Rip). **Behind:** Ravage opener, Shred. **Levelling:** Rake, Claw x4, Ferocious Bite. **Front or Behind:** Prowl, Ravage / Pounce, Shred when behind / Claw in front, Rip, Faerie Fire (3-step GSE sequence) | **Multi-Target:** Rake, then switch to the next enemy (spreads Rake over a pack) |
| **Bear Tank** | Enrage before the pull, Primal Bite, Demoralizing Roar and Faerie Fire (Feral) kept up, Lacerate and Swipe in turn, Maul every swing, Swipe with spare Rage. **Max Threat:** all spare Rage into Maul | Enrage, Primal Bite, Demoralizing Roar on the pack, then Lacerate + 3 Swipes |
| **Balance** | Insect Swarm and Moonfire every 12 s, otherwise Wrath, Starfire, Starfire | Hurricane at your mouse pointer (5+ enemies or trash) |
| **Combat Rogue** | Shank on cooldown; Sinister Strike x2, Slice and Dice, Sinister Strike x2, Eviscerate | Blade Flurry on cooldown + the single-target loop |
| **Assassination Rogue** | Shank on cooldown; Mutilate x2, Slice and Dice, Mutilate x2, Eviscerate | none: the guide says Assassination has no AoE |
| **Beast Mastery Hunter** | Hunter's Mark, Serpent Sting, Rapid Fire and Bestial Wrath when ready, Summon Hawk x2 then Arcane Shot, Aimed Shot | Rapid Fire, Bestial Wrath and Multi-Shot when ready, otherwise Volley at your mouse pointer |
| **Survival Hunter** | Melee: pet in, Hunter's Mark, Raptor Strike queued, Rapid Fire, then Mongoose Bite, Immolation Trap, Strider Kick, Summon Hawk. Weaving: melee abilities up close, Serpent Sting / Arcane Shot / Multi-Shot at range | Multi-Shot when ready, otherwise Volley at your mouse pointer |
| **Marksmanship Hunter** | Hunter's Mark every 2 minutes, Serpent Sting every 15 s, Rapid Fire when ready, then Arcane / Aimed / Sniper Shot | Multi-Shot when ready, otherwise Volley at your mouse pointer (never interrupts a Volley) |
| **Arms Warrior** | Rend (every 21 s), Mortal Strike, Overpower, Slam, Spearing Strike, Execute below 20% | Rend, Sweeping Strikes, Mortal Strike, Overpower, Whirlwind, Spearing Strike, Slam |
| **Fury Warrior** | Execute below 20%, Whirlwind, Bloodthirst, Battle Shout every 2 minutes | Whirlwind, Execute (target below 20%), Bloodthirst, Battle Shout |
| **Protection Warrior** | Shield Block, Revenge, Shield Slam when ready, Thunder Clap and Demoralizing Shout every 30 s, Battle Shout every 2 min, Sunder Armor filler | Thunder Clap on cooldown, Shield Block, Revenge, Demoralizing Shout every 30 s, Battle Shout every 2 min, Shield Slam / Bloodthirst, Sunder Armor |
| **Retribution Paladin** | Seal of Command (combat start, every 30 s), Judgement, Hammer of Wrath, Holy Strike, Exorcism | Same with Consecration after Judgement |
| **Affliction Warlock** | Wrack build: Amplify Curse + Bane of Agony, Corruption, Siphon Life when due, otherwise Wrack. **SM Ruin:** pet in, Bane of Doom, Corruption, Siphon Life, Immolate, Shadow Bolt | **Hellfire** in the pack, or **Rain of Fire** at your mouse pointer from range |
| **Demonology Warlock** | **Fire:** pet in, Bane of Doom, Immolate, Corruption, Searing Pain filler. **Shadow:** pet in, Bane of Doom, Searing Pain every 10 s (Demonic Brand), Immolate, Corruption, Shadow Bolt filler | **Hellfire** in the pack, or **Rain of Fire** at your mouse pointer |
| **Destruction Warlock** | Pet in, Bane of Doom, Immolate, Corruption, Conflagrate and Shadowburn on cooldown, Incinerate filler | Bane of Havoc on your target, then **Hellfire** in the pack or **Rain of Fire** at your mouse pointer |
| **Enhancement Shaman** | Magma Totem every 20 s, Strength of Earth + Windfury Totem every 2 min, Flame Shock kept up, Stormstrike, Earth Shock, Fire Nova (Lightning Bolt at 5 Maelstrom stacks is yours to press) | Magma Totem, Fire Nova on cooldown, Flame Shock, Stormstrike, Earth Shock |
| **Arcane Mage** | **Arcane Fire:** Fire Blast x3 into Pyroblast, Arcane Blast to 4 stacks, Arcane Wrath, Scorch. **Full Arcane:** Arcane Wrath, Arcane Blast (Arcane Missiles on Missile Barrage is yours to press) | Flamestrike at your cursor once, then Arcane Explosion |
| **Fire Mage** | Deep Fire: Pyroblast pre-cast, Scorch to 5 and kept up, Fire Blast on cooldown, Fireball x2 into Pyroblast (3 Heating Up). Frostfire: the same with Frostfire Bolt (Arcane Missiles on Missile Barrage and the Fingers of Frost choices are yours) | Flamestrike at the pointer once, Blast Wave, Arcane Explosion |
| **Frost Mage** | Ice Barrier on cooldown, Frostbolt x5 into Cone of Cold at 5 Winter's Chill, Frostbolt filler (Ice Lance on Fingers of Frost is yours to press) | not yet: paste the guide's AoE section to add one |
| **Shadow Priest** | Mind Blast pre-cast, SW: Pain and Devouring Plague kept up, Mind Blast and SW: Death on cooldown, Vampiric Embrace kept up, Mind Flay never cut short | Same, with SW: Pain on every enemy you Tab to |
| **Protection Paladin** | Seal of Fury kept up, Judgement, Consecration, Holy Shock, Holy Shield, Holy Strike, Exorcism, Hammer of Wrath | Same with Holy Shield before Holy Shock |
| **Shockadin Paladin** | One priority for both: Seal of Righteousness, Divine Favor, Judgement, Consecration, Holy Strike, Holy Shock, Hammer of Wrath, Exorcism | (same rotation) |

**Smart rotations (GSE-style versions):** **Bear Tank - Smart** and **Combat - Smart** are one rotation
with two versions: the AoE version inside dungeons and the single-target version everywhere else (open
world, raids, PvP). The addon switches by itself when you zone or join a group, and the window header
shows which version is active. Each version is exactly the matching Single Target / AoE rotation.

How to use each rotation (the window shows the same text under **How to use** when you select one):

- **Feral Cat - Single Target:** Cat Form, one target (elites, bosses, anything that lives a while), from the front or behind. Opens with Pounce if you are in Prowl, then keeps Rake up and Rips at 5 combo points, Shifting Power whenever ready, Faerie Fire (Feral) kept up. Quest mobs that die fast: use Feral Cat - Levelling. Behind the target: Feral Cat - Behind.
- **Feral Cat - Behind:** Cat Form, one target, standing BEHIND it. Opens with Ravage (Pounce before you learn Ravage) if you are in Prowl, then the Single Target loop with Shred (Claw until you learn Shred), Shifting Power and Faerie Fire (Feral). If you end up in front, Shred will not cast and the loop waits: step behind, or use Single Target.
- **Feral Cat - Front or Behind:** Cat Form, one target, any position. Out of combat it puts you in Prowl; walk up and keep pressing: Ravage if you are behind, otherwise it opens with Rake. With the GSE-style engine (default) it is a 3-step sequence: every press does the opener line (Ravage behind, Pounce in front, from Prowl), then the next step: both loops plus Shifting Power or Faerie Fire. Then Shred whenever you are behind and Claw when you are not, Rake kept up and Rip at 5 combo points, Shifting Power and Faerie Fire (Feral) when you are short on Energy.
- **Feral Cat - Levelling:** Cat Form, questing: mobs that die in about 20 seconds. Opens with Pounce if you are in Prowl, then Rake, four Claws and Ferocious Bite (Rip until you learn Bite), Shifting Power whenever ready, Faerie Fire (Feral) kept up. Elites and bosses: use Feral Cat - Single Target (bleeds).
- **Feral Cat - Multi-Target:** Cat Form, 2+ enemies. Each press Rakes your target and moves to the next one, so every mob bleeds. Spends no combo points: switch to Single Target to finish one off.
- **Bear Tank - Single Target:** Bear Form, tanking one target. Press steadily: Enrage before the pull, Primal Bite when ready, Demoralizing Roar every 30 s and Faerie Fire (Feral) every 40 s, Lacerate and Swipe in turn, Maul on every swing, Swipe with spare Rage. Spells you have not learned are skipped (at 20-39: mostly Maul, Swipe and Demoralizing Roar). Barkskin and Frenzied Regeneration when damage spikes. The bar icon is a fixed picture.
- **Bear Tank - Max Threat:** Bear Form, a target you must hold (bosses, elites, a DPS pulling aggro). Same as Single Target but every spare point of Rage goes into Maul (no Swipe): the most single-target threat in the simulator. Use Single Target when you also want Swipe hitting nearby mobs.
- **Bear Tank - GSE Steps:** Bear Form, tanking. A GSE-style step sequence: every press targets the nearest enemy, attacks, casts Primal Bite when ready and queues Maul (nothing happens outside Bear Form; Enrage before the pull). Then the next of five steps: Demoralizing Roar every 30 seconds and Faerie Fire, Lacerate, Swipe and Faerie Fire, Lacerate, Swipe and Faerie Fire. Spells you have not learned are skipped (Swipe instead of Lacerate). Needs the GSE-style engine (Options); without it the plain Single Target macro is used.
- **Bear Tank - Smart:** Bear Form. Uses the AoE rotation inside dungeons and the single-target one everywhere else, switching when you zone. Enrage before the pull, Primal Bite when ready, Demoralizing Roar kept up; press Maul yourself when Rage is high.
- **Bear Tank - AoE:** Bear Form, tanking a pack. Enrage before the pull, Primal Bite when ready, Demoralizing Roar on the whole pack every 30 seconds, then Lacerate and three Swipes. Growl or Challenging Roar yourself when a mob runs at someone else.
- **Balance - Single Target:** Moonkin Form, one target. Press steadily (Wrath and Starfire have cast times). Keeps Insect Swarm and Moonfire up (recast every 12 seconds) and casts two Starfires after each Wrath. Low on mana? Cast Wrath on its own.
- **Balance - AoE:** 5+ enemies or trash. Point your mouse at the pack and press: Hurricane lands there. Pressing again while it channels does nothing, so it won't cancel itself.
- **Combat - Single Target:** One target. Press every time it is ready: Shank when ready, Sinister Strikes, Slice and Dice, Eviscerate. Kick, Cold Blood and Adrenaline Rush stay on their own keys.
- **Combat - Smart:** Uses the Blade Flurry version inside dungeons (packs) and the single-target one in raids and the open world, switching when you zone. Press it every time it is ready.
- **Combat - AoE (Blade Flurry):** 2+ enemies standing together. Same as Single Target, plus Blade Flurry whenever it is ready so your hits also strike a second enemy.
- **Beast Mastery - Single Target:** Ranged, one target. Sends your pet in, then Hunter's Mark (recast every 2 minutes), Serpent Sting every 15 seconds, Rapid Fire and Bestial Wrath when ready, Summon Hawk twice then Arcane Shot, Aimed Shot otherwise. Intimidation and traps stay on your own keys.
- **Beast Mastery - AoE:** Ranged, packs. Point your mouse at the pack and press: sends your pet in, Hunter's Mark, Rapid Fire, Bestial Wrath and Multi-Shot when ready, otherwise Volley at the cursor for its full duration. Drop Explosive Trap yourself.
- **Survival - Weaving:** One target, weaving: after each ability run in to melee or back out past 8 yards. Sends your pet in and Marks the target (every 2 minutes); in melee it casts Raptor Strike, Mongoose Bite, Strider Kick, at range Serpent Sting, Arcane Shot, Multi-Shot. Drop Immolation Trap yourself in melee.
- **Survival - AoE:** Ranged, packs. Point your mouse at the pack and press: sends your pet in, Hunter's Mark, Rapid Fire and Multi-Shot when ready, otherwise Volley at the cursor for its full duration. Drop Explosive Trap yourself.
- **Survival - Melee:** Melee, one target. Sends your pet in, Hunter's Mark (recast every 2 minutes), keeps Raptor Strike queued, Rapid Fire when ready, then Mongoose Bite, Immolation Trap, Strider Kick and Summon Hawk. Run out for Serpent Sting yourself when the guide says.
- **Marksmanship - Single Target:** Ranged, one target. Sends your pet in, then Hunter's Mark (recast every 2 minutes), Serpent Sting every 15 seconds, Rapid Fire when ready, then the best shot off cooldown. Use traps, Viper Sting and Tranquilizing Shot yourself when needed.
- **Marksmanship - AoE:** Ranged, packs. Point your mouse at the pack and press: sends your pet in, Hunter's Mark, Rapid Fire and Multi-Shot when ready, otherwise Volley at the cursor for its full duration. Drop Explosive Trap yourself.
- **Fury - Single Target:** Berserker Stance, one target. Press steadily: Execute below 20%, otherwise Whirlwind and Bloodthirst on cooldown, Battle Shout every 2 minutes. Press Heroic Strike yourself above 65 Rage (Hamstring above 85); Death Wish in the execute phase.
- **Fury - AoE:** Berserker Stance, packs. Press steadily: Whirlwind on cooldown, Execute when your target is below 20%, Bloodthirst, Battle Shout every 2 minutes. Press Cleave yourself above 60 Rage; Death Wish for big pulls.
- **Arms - Single Target:** Battle Stance, one target. Press steadily: Rend on each new target and every 21 seconds, then Mortal Strike, Overpower (after a dodge), Slam, Spearing Strike, and Execute below 20% between them. Press Heroic Strike yourself above 40 Rage (not in the execute phase).
- **Arms - AoE:** Battle Stance, packs. Press steadily: Rend on your target, Sweeping Strikes when ready, then Mortal Strike, Overpower (after a dodge), Whirlwind, Spearing Strike and Slam. Press Cleave yourself above 45 Rage when Sweeping Strikes is more than 5 seconds away.
- **Protection - Single Target:** Defensive Stance, tanking one target. Press steadily: Shield Block and Revenge, Shield Slam or Bloodthirst when ready, otherwise Thunder Clap and Demoralizing Shout every 30 seconds, Battle Shout every 2 minutes, and Sunder Armor (stacks to 5). Press Heroic Strike yourself above 30 Rage; Taunt, Shield Wall and Execute stay on their own keys.
- **Protection - AoE:** Defensive Stance, tanking a pack. Press steadily: Thunder Clap whenever ready, Shield Block, Revenge, Demoralizing Shout every 30 seconds and Battle Shout every 2 minutes, then Shield Slam, Bloodthirst and Sunder Armor. Press Cleave yourself above 30 Rage; Challenging Shout and Retaliation stay on their own keys.
- **Retribution - Single Target:** Melee, one target. Press steadily: Seal of Command at the start of combat and every 30 seconds, then Judgement, Hammer of Wrath (below 20%), Holy Strike and Exorcism (Undead and Demons) on cooldown. Judge Seal of the Crusader before the pull and swap to Seal of Righteousness at 3 Unsealed Wrath stacks yourself.
- **Retribution - AoE:** Melee, packs. Press steadily: Seal of Command at the start of combat and every 30 seconds, then Judgement, Consecration, Hammer of Wrath (below 20%), Holy Strike and Exorcism (Undead and Demons) on cooldown. If mana runs low, use the single-target rotation (no Consecration).
- **Paladin Tank - Single Target:** Righteous Fury and your aura on before the pull. Press steadily: Seal of Fury at the start of combat and every 30 seconds, Judgement, Consecration, Holy Shock, Holy Shield and Holy Strike on cooldown, Exorcism on Undead/Demons, Hammer of Wrath below 20%. Templar's Bulwark and Divine Shield stay on your own keys.
- **Paladin Tank - AoE:** Righteous Fury and your aura on before the pull. Press steadily: Seal of Fury at the start of combat and every 30 seconds, Judgement, Consecration, Holy Shield, Holy Shock and Holy Strike on cooldown, Exorcism on Undead/Demons, Hammer of Wrath below 20%. Holy Wrath on Undead/Demon packs yourself.
- **Shockadin - All-in-One:** Melee (Holy Shock also reaches at range), one target or a pack: the guide uses the same priority for both. Press steadily: Seal of Righteousness at the start of combat and every 30 seconds, Divine Favor when ready, then Judgement, Consecration, Holy Strike, Holy Shock, Hammer of Wrath (below 20%) and Exorcism on cooldown. Judge Seal of the Crusader before the pull yourself.
- **Affliction - Single Target:** No demon (Wrack build), one target. Cast your assigned Curse yourself, then press steadily: Amplify Curse when ready, Bane of Agony, Corruption and Siphon Life when each is due, otherwise Wrack. Cast Shadow Bolt yourself on Shadow Trance procs, Life Tap after a full Wrack when you need mana. On trash that dies fast, skip this and just Corruption plus Wrack.
- **Affliction - SM Ruin:** SM Ruin build, demon out, one target. Cast your Curse yourself, then press steadily: sends your pet in, Bane of Doom every minute, Corruption, Siphon Life and Immolate when due, otherwise Shadow Bolt. In the last minute switch to Amplify Curse + Bane of Agony yourself; Life Tap in the gaps.
- **Affliction - Hellfire:** 3 or more targets, standing in the pack. Press to channel Hellfire; pressing again while it channels does nothing. It damages you and can pull mobs off the tank. On packs that live longer than about 20 seconds, DoT each mob first.
- **Affliction - Rain of Fire:** 3 or more targets when you cannot stand in the pack. Point your mouse at the pack and press: Rain of Fire there for its full duration.
- **Demonology - Fire:** Fire build, Imp out, one target. Cast your Curse yourself, then press steadily: sends your pet in, Bane of Doom every minute, Immolate and Corruption when due, otherwise Searing Pain. Below 35% cast Soul Fire yourself whenever Decimation is up; Life Tap when the Imp runs low.
- **Demonology - Shadow:** Shadow build, Sayaad out, one target. Cast your Curse yourself, then press steadily: sends your pet in, Bane of Doom every minute, Searing Pain every 10 seconds to keep Demonic Brand up, Immolate and Corruption when due, otherwise Shadow Bolt. Life Tap in the gaps yourself.
- **Demonology - Hellfire:** 3 or more targets next to you. Press to channel Hellfire; pressing again while it channels does nothing. Put Bane of Agony on mobs still running in yourself. Hellfire damages you and can pull mobs off the tank.
- **Demonology - Rain of Fire:** 3 or more targets when you cannot stand in the pack. Point your mouse at the pack and press: Rain of Fire there for its full duration.
- **Destruction - Single Target:** One target (skip the pet step if you sacrificed it). Cast your Curse yourself, then press steadily: sends your pet in, Bane of Doom every minute, Immolate and Corruption when due, Conflagrate and Shadowburn on cooldown, otherwise Incinerate. Keep 2 Soul Shards; Life Tap in the gaps yourself.
- **Destruction - Hellfire:** 3 or more targets next to you. First press puts Bane of Havoc on your target, then Hellfire; pressing while it channels does nothing. Hellfire damages you and can pull mobs off the tank.
- **Destruction - Rain of Fire:** 3 or more targets when you cannot stand in the pack. Target a mob, point your mouse at the pack and press: Bane of Havoc on your target, then Rain of Fire at the pointer for its full duration.
- **Enhancement - Single Target:** Melee, one target. Press steadily: Magma Totem every 20 seconds, Strength of Earth and Windfury Totem every 2 minutes, Flame Shock kept up, Stormstrike on cooldown, then Earth Shock and Fire Nova. Press Lightning Bolt yourself when the timer box shows Maelstrom Weapon x5. Rage of the Farseer stays on its own key.
- **Enhancement - AoE:** Melee, packs: stand where Magma Totem hits the most mobs. Press steadily: Magma Totem every 20 seconds, group totems every 2 minutes, Fire Nova on cooldown, Flame Shock (tab to another mob to spread it), Stormstrike, Earth Shock. Press Lightning Bolt yourself at Maelstrom Weapon x5.
- **Arcane - Arcane Fire:** Arcane Fire build, one target. Press steadily: Fire Blast on cooldown and Pyroblast after every third one (3 Heating Up stacks), Arcane Blast up to 4 stacks then let them run out, Arcane Wrath when ready, Scorch to fill. Press Arcane Missiles yourself when the timer box shows Missile Barrage; Arcane Power, Presence of Mind and Evocation stay on your own keys.
- **Arcane - Full Arcane:** Full Arcane build or a fire-immune boss, one target. Press steadily: Arcane Wrath when ready, Arcane Blast otherwise. Press Arcane Missiles yourself on Missile Barrage. Opener from the guide: pre-cast Arcane Wrath, Arcane Blast to 4, then Arcane Power. Uses a lot of mana: Evocation when you run low.
- **Arcane - AoE:** Packs. Point your mouse where the mobs will gather and press: Flamestrike lands there (the guide pre-casts it while mobs are being grouped), then every press is Arcane Explosion around you, so stand in the pack. Mind your threat and mana.
- **Fire - Deep Fire:** Deep Fire, one target. First press out of combat pre-casts Pyroblast. Then press steadily: Scorch to 5 stacks on each new target and once every 25 s after, Fire Blast on cooldown, Fireball, Fireball, Pyroblast (3 Heating Up stacks). Press Arcane Missiles yourself when the timer box shows Missile Barrage; Combustion and Evocation stay on your own keys.
- **Fire - Frostfire:** Frostfire build, one target. First press out of combat pre-casts Pyroblast. Then press steadily: Scorch to 5 stacks on each new target and once every 25 s after, Fire Blast on cooldown, Frostfire Bolt, Frostfire Bolt, Pyroblast (3 Heating Up stacks). Fingers of Frost choices (Pyroblast or Frostfire Bolt on a proc, Ice Lance queued into the second) stay with you, as do Combustion and Evocation.
- **Fire - AoE:** Fire, a group of enemies. Point the mouse at the pack: the first press drops Flamestrike there, then press steadily in melee range: Blast Wave when ready (if talented), Arcane Explosion otherwise. Flamestrike comes back after the fight ends.
- **Frost - Single Target:** Frost, one target. Stand close enough for Cone of Cold. Press steadily: Ice Barrier when ready, five Frostbolts then Cone of Cold (5 Winter's Chill stacks), Frostbolt whenever Cone of Cold cannot be cast. Press Ice Lance yourself when the timer box shows Fingers of Frost; Cold Snap, Mana Ruby and Evocation stay on your own keys. Pre-pull: Ice Barrier, then Frostbolt.
- **Shadow - Single Target:** Shadow, one target. First press out of combat pre-casts Mind Blast. Then press steadily: Shadow Word: Pain and Devouring Plague kept up, Mind Blast and Shadow Word: Death on cooldown, Vampiric Embrace kept up, Mind Flay to fill (never cut short). A new target gets Shadow Word: Pain straight away. Fade before the pull is optional and on your own key; watch your health with Shadow Word: Death.
- **Shadow - AoE:** Shadow, several enemies. Same as single target, but press Tab to move to the next enemy: the next press puts Shadow Word: Pain on it. Devouring Plague and Vampiric Embrace go out on cooldown, so start on the main target. SW: Pain on many targets costs a lot of mana: only Tab to the ones that live long enough.
- **Assassination - Single Target:** One target. Press every time it is ready: Shank when ready, Mutilate, Slice and Dice, Eviscerate. Press Cold Blood yourself before a 5-point Eviscerate.

## How fast to press

| Rotation | Press speed |
|---|---|
| Cat, Bear, Rogue, Warrior, Retribution, Shockadin and Paladin Tank and Enhancement rotations (Single Target, AoE, Smart) | Tap fast, about every 0.25 to 0.5 seconds. Extra presses are ignored: the loop only moves on when a spell actually casts. |
| Feral Cat - Multi-Target | About once a second. Every press moves your target, so tapping faster just cycles targets without casting. |
| Balance - Single Target | Steadily, about every 0.25 to 0.5 seconds. Presses during a cast are ignored; one near the end of a cast queues the next spell. |
| Balance - AoE | Once per Hurricane. Pressing again while it channels does nothing. |
| Affliction - Single Target | Steadily, about every 0.5 seconds. While Wrack channels a press does nothing unless a DoT is due. |
| Affliction - SM Ruin, Demonology - Fire and Shadow, Destruction - Single Target | Steadily, about every 0.5 seconds. Presses during a cast are ignored. |
| Hellfire / Rain of Fire (all Warlock specs) | Once per channel. Pressing again while it channels does nothing. |
| Your own multi-step rotations | About once per global cooldown (1 to 1.5 seconds): each press runs the next step even if nothing casts, unless your steps are built for spamming. |

Turning on **Fast response** (Options) adds a 400 ms spell queue and cast on key down, so a fast tap
just before the global cooldown ends is queued instead of lost. The window shows the speed for the
selected rotation under **How to use**. In the stress test, pressing every 2 seconds instead of every
0.25 seconds lost only about 10% of casts, so a steady rhythm matters more than raw speed.

How they were chosen:

- **Feral Cat:** the guide's priorities: Rake kept up, a 5 combo point Rip, Shred from behind or Claw.
  Two Rakes per loop (each also gives a combo point) keep Rake up about twice as long as one.
  Shifting Power is cast whenever ready and Faerie Fire kept up; Ferocious Bite stays on your own key.
- **Feral Cat Multi-Target:** not from the guide (Cat Form has no AoE ability in Forever; Swipe is a
  Bear ability). Each press Rakes your target and then switches to the next enemy, so a pack ends up
  with Rake on every mob. It moves your target on every press, even when you lack Energy, and it
  spends no combo points.
- **Bear Tank:** the tank guide's priorities, plus its debuffs (Demoralizing Roar, Faerie Fire) and
  the Enrage opener. **Maul is only in Max Threat**: the guide says to Maul only with spare Rage
  (over 35 single target, over 50 AoE) so it never costs you Primal Bite, and a macro cannot read
  Rage. Use Max Threat on hard hitters; otherwise press Maul yourself when Rage is high.
- **Balance:** the Balance guide's cycle; both DoTs are refreshed every 8 casts. A missed Wrath
  (no Eclipse charges) cannot be seen by a macro. The AoE rotation needs a client that supports
  casting at the cursor, and it will not re-cast while Hurricane is already channelling.
- **Rogues:** Slice and Dice uptime comes first in both guides, so the loops were picked by
  simulation (assumed Slice and Dice 9s +3s per extra combo point; Mutilate +2 points). Slice and Dice
  stays up about 48 / 73 / 94% (Combat) and 58 / 85 / 95% (Assassination) of the time at 10 / 15 /
  20 energy per second, while still spending points on Eviscerate.

A macro cannot read combo points, Rage, buff timers or how many enemies are nearby, so the loops
count casts and restart when combat ends or you change target.

Not in any macro (press them yourself): Maul, Barkskin, Frenzied Regeneration, Growl, Challenging Roar,
Demoralizing Roar, Faerie Fire, Kick, Kidney Shot, Gouge, Vanish, Garrote, Cold Blood, Adrenaline Rush,
trinkets, potions and Thistle Tea. The macros never change your form.

## Built-in step sequences

With the GSE-style engine on (the default), **Feral Cat - Front or Behind** and **Bear Tank - GSE
Steps** are real step sequences: some lines run on every press (targeting, the Prowl / Ravage / Pounce opener) and each
press then runs the next of three steps. Each press is its own macro, so the 255-character limit
applies per press and the whole sequence can hold more.

## Spells you have not learned yet

Rotations are built for level 60, but you can use them while levelling. Any spell that is not in
your **spellbook** yet (read from the spellbook itself, so spells you have not learned never count) (Primal Bite at a low level, a talent you did not take) is **left out** of the
macro automatically, so it never stalls on it; the window lists them under **How to use** as
"Skipped until you learn them". As soon as you learn one (level up, trainer, talents) the rotation
is rebuilt with it, out of combat. Spells on **cooldown** need nothing: a `/cast` on cooldown just
fails and the next line runs.

**Alternatives:** `Mutilate|Sinister Strike` in a rotation means "Mutilate if learned, otherwise
Sinister Strike" (works in `/cast` and `/castsequence`). Used by Assassination (Sinister Strike
until Mutilate), Feral Cat - Behind (Claw until Shred), Retribution (Seal of Righteousness until
Seal of Command), Affliction (Shadow Bolt until Wrack) and Destruction (Shadow Bolt until
Incinerate). Fury uses Heroic Strike until Bloodthirst and Cleave until Whirlwind; Balance AoE
uses Wrath until Hurricane.

**Levelling fallbacks:** a rotation line written `/cast [unlearned:Lacerate] Maul` is used only
while you have not learned Lacerate, and a line marked `[learned:Shred]` only once you have learned
Shred (the addon removes the marker before the game sees it). The
bear tank rotations use this: Maul fills until you learn Lacerate, and the AoE rotation uses Maul
until you learn Swipe, so a low-level bear never runs out of buttons. `/forever diag` prints the
loaded macro and which spells are being skipped.

## Browse, use and customize rotations

**Edit the macro right in the window:** click in the **Macro** box, change the lines, then press
**Save** (next to the Macro heading). The meter shows the length as you type (limit 255 per press).
Your own rotation is updated in place; a built-in one is saved as your copy, **My <name>**, under
the same spec, and becomes active; the original stays untouched. **Undo** throws the edit away.
One-macro rotations show the plain macro lines; multi-step sequences show the sequence text format.

- **Use:** click a rotation for your class; it becomes active straight away.
- **All classes:** tick it above the list to see every built-in rotation, including other classes'.
  Those are marked with the class they are for: you can read them, **Export** them or **Customize** a copy.
- **Customize:** opens an editor on a copy of the selected rotation (or on your own one, to change it).
  Fill in plain fields instead of writing the text format:
  - **Name**, and **Version** (click to switch between Everywhere, Open world, Dungeons, Raids, PvP;
    the addon uses the version for where you are, else Everywhere).
  - **Order:** Sequential (1, 2, 3...) or Priority (1, 1-2, 1-2-3...).
  - **Every press, before / after**, **First press only**, **After each loop**: optional macro lines.
  - **Steps:** one per line, a spell name or macro lines joined with `;;`.
  - A live meter shows the number of steps and the longest press (limit 255 characters).
  **Save and use** stores it under **MY SEQUENCES** and makes it active. **Text mode** shows the same
  thing as text.
- **New** starts an empty rotation in the same editor. **Delete** removes one of yours.
- **Import / Export:** share a rotation as text: Export shows it to copy; Import takes pasted text.

The text format, for Text mode, Import and Export:

```
name: My Cat
group: cat
version: default
step: sequential
keypress: /targetenemy [noharm][dead] ;; /startattack
keyrelease:
pre:
post:
steps:
/castsequence reset=combat/target Rake, Claw, Claw, Rip
version: dungeon
step: sequential
keypress: /startattack
steps:
/cast Rake ;; /targetenemy
```

- `version:` is `default`, `world`, `dungeon`, `raid` or `pvp`; the one for where you are is used,
  else `default`.
- `step:` is `sequential` (1, 2, 3, ...) or `priority` (1, 1-2, 1-2-3, ...). Each press runs the
  next step, whether or not its spell could be cast.
- `keypress` / `keyrelease` run on every press before / after the step; `pre` runs once at the start;
  `post` runs after each full loop. `;;` separates lines; a bare spell name means `/cast` it.
- Each press (pre + keypress + step + keyrelease + post) must fit in 255 characters; the window shows
  the longest press.
- Sequences restart when combat ends or (out of combat) you change target.

`/forever debug` prints every press (click type, next step, characters); `/forever diag` prints the
engine state. If a rotation misbehaves, those two outputs are what to send.

## Bleed timers

A small movable box shows how long **your** debuffs for the rotation you are pressing have left
on the target (cat: Rake, Rip, Faerie Fire; bear: Lacerate, Demoralizing Roar). It follows the
rotation you last pressed, including ones on their own action-bar macros, and only ever shows
your own class's spells that this character knows. Green above 5
seconds, yellow at 5 or less, red at 2 or less, DOWN when missing. Display only. Toggle it in
the window or with `/forever bleeds`.

## Fast response (optional, off by default)

A held key never repeats a macro in WoW, so you tap the key. The **Fast response** checkbox
(or `/forever fast`) turns on two normal game options so taps register as early as possible:
cast on key down, and a 400 ms spell queue. This changes those options for all your action
buttons. While it is on, the addon re-applies both options at every login and zone change, so
changing them by hand won't stick; turn fast response off first. `/forever fast off` restores
your previous settings.

## Testing without the game

`tools/sim/simulate.py` (in the repository, not the addon) runs every rotation through simulated
60-second fights, pressing every 0.3 seconds, with Energy, Rage, combo points, cooldowns, the
global cooldown, forms, stances, procs and packs modelled. It reports what each rotation casts,
debuff uptime and problems: macros over 255 characters, unknown spell names, names the game would
read as a rank, caster spells that would knock you out of Cat/Bear Form, and spells that never
cast. Spell numbers are Classic approximations, so it checks behaviour, not exact damage. For druid
rotations it also gives a rough damage/threat estimate, used only to compare rotations.

`tools/sim/allclasses.py` runs every rotation in four scenarios (level 60, a fresh pull from 0
Rage, a levelling character missing its talents and later spells, and a client that will not
recast a stacking debuff at 5 stacks) and fails if any rotation
gets stuck; the result is in `tools/sim/ALL_CLASSES.md`. Both run on every change.

```
python3 tools/sim/allclasses.py
python3 tools/sim/simulate.py
python3 tools/sim/simulate.py --only "Bear Tank" --trace
python3 tools/sim/simulate.py --only "Bear Tank" --unlearned "Primal Bite"
```

## Faerie Fire in forms

Cat and Bear rotations only cast **Faerie Fire (Feral)**, the form version, written
`Faerie Fire (Feral)()` (Classic macros need the trailing `()` for a name with brackets). If your
character does not have it, the line is left out. The caster Faerie Fire is never cast in a form,
because it knocks you out of Cat/Bear Form.

## Minimap button

Left-click opens the window, right-click picks up the active macro, drag moves it. If you cannot
see it: tick **Minimap button** in the window's Options, or type `/forever minimap reset` to show it
in its default spot. `/forever minimap free` lets you drag it anywhere on the screen, and
`/forever minimap info` prints where it is. The button sits on top of the screen next to the minimap
(not inside it), so a minimap that hides its children cannot hide it. On clients with the minimap
Addons menu, Forever Rotations is listed there too.

**Key binding and your action bar:** a key bound with **Set key** runs the rotation instead of what
it did before. If you pick a key like **1**, it stops working for Action Button 1 while it runs the
rotation. Chat tells you what the key did before; **Clear** (or `/forever unbind`) gives it back,
and number keys always go back to their action bar button. `/forever keys` shows which keys run the
rotation. Best is a key you do not use for anything else (a mouse side button, F, a Shift key).

## Plain macros on your bar

A rotation that fits in one macro (almost all of them) is put on your bar as its **actual macro
text**, like a macro you write yourself, with spells you have not learned left out; it is rewritten
when you learn one. Only real step sequences (Feral Cat - Front or Behind, Bear Tank - GSE Steps,
the zone-switching Smart rotations and your own multi-step sequences) use the hidden step button
(`/click ForeverRotations...`). A key set with **Set key** runs the macro, or the step button for
step sequences, and follows when you switch rotations.

## Cast on key down

Step-sequence macros press a hidden button with `/click`. With the game's **cast on key down**
option on (the default, and what Fast response sets) the line must be `/click Button LeftButton 1`;
a plain `/click Button` is ignored in that mode and the macro does nothing. The addon writes the
right form and rewrites its macros by itself whenever that option changes.

## Version

The installed version shows in the window title and footer, the minimap button tooltip, the chat
line when you log in, and with `/forever version`.

## Testing the addon code like the game does

`tools/wowtest/run.py` loads the **real addon files** into a stand-in for the WoW API
(`tools/wowtest/wowmock.lua`, Lua 5.1 through the `lupa` package) and plays every class at level 60
and while levelling: login events, the minimap button, the window and every rotation row, pressing
each rotation's macro on an action slot and on its own slot through the real step code, key binding
and Clear, cast on key down off and on, learning a spell, every slash command, window buttons and
combat. The stand-in copies the client behaviours that broke the addon in game (unknown events
raise an error, spell lookups by name answer for unlearned spells, a key-up `/click` does nothing in
key-down mode, macros over 255 characters), and it catches each of those past bugs.

```
pip install lupa
python3 tools/wowtest/run.py
python3 tools/wowtest/run.py DRUID -v
```

## Slash commands

`/forever` (or `/wf`) opens the window. Also: `list`, `<number or name>`, `macro`, `show`,
`try <spell>`, `bind <key>`, `unbind`, `minimap [reset|free|info]`, `bleeds [on|off]`, `fast [off]`, `keys`,
`debug`, `diag`, `help`.

## Notes

- English game clients only for now: the macros use English spell names.
- Macros are limited to 255 characters; every rotation fits.
- At login the macro is refreshed from your last rotation, unless you edited it yourself.
