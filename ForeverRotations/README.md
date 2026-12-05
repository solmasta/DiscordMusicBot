# Forever Rotations

One-button rotation macros for **Druids (Feral cat, Feral bear, Balance); Combat and Assassination Rogues; Beast Mastery, Marksmanship and Survival Hunters; Arms, Fury and Protection Warriors; Retribution, Shockadin and Protection Paladins; Affliction, Demonology and Destruction Warlocks; Enhancement Shamans; Arcane, Fire and Frost Mages; and Shadow Priests in WoW:
Forever**. On any other class the addon stays quiet: no minimap button, no timers, no chat messages.

Every built-in rotation is one plain macro, put on your bar as its own macro text. Your own
rotations can also be GSE-style sequences, run through a hidden sequence button where each press
runs the next step. Sequences can have many steps (each press up to the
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

Every rotation is **one button with no modifier keys**: just press it. Each spec has exactly two:
one **Single Target** rotation and one **AoE** rotation. (4.53 removed the extra variants: Cat
Behind / Levelling, Bear Max Threat / GSE Steps, the Smart rotations, Survival Weaving, Affliction SM
Ruin, Demonology Shadow, the Rain of Fire versions, Full Arcane and Frostfire. If one of them was
selected or on your bars, it becomes the spec's matching rotation at login, in the same bar spot.)
Every rotation uses only abilities from the Forever class guides.

| Spec | Single Target | AoE |
|---|---|---|
| **Feral Cat (Druid)** | Feral Charge in, then Rake, Faerie Fire, Claw x3, Ferocious Bite; Shifting Power for Energy. | Rakes each new target you Tab to, then Claw and Rip, Faerie Fire. Never changes target itself. |
| **Bear Tank (Druid)** | Primal Bite, Lacerate, Swipe, Demoralizing Roar, Faerie Fire; Maul until you learn Lacerate. | Primal Bite, Demoralizing Roar, Lacerate + 3 Swipes, twice. |
| **Balance (Druid)** | Insect Swarm and Moonfire kept up; Wrath, Starfire, Starfire. | Hurricane at your cursor. 5+ enemies or trash. |
| **Combat Rogue** | Shank on cooldown; Sinister Strike, SnD, Eviscerate. | Blade Flurry on cooldown + the single-target loop. |
| **Assassination Rogue** | Shank on cooldown; Mutilate, SnD, Eviscerate. | The single-target loop + Fan of Knives with spare Energy. |
| **Marksmanship Hunter** | Mark, Serpent Sting, then Arcane / Aimed / Sniper Shot. | Multi-Shot when ready, else Volley at your cursor. |
| **Beast Mastery Hunter** | Mark, Sting, Hawk x2 + Arcane Shot, Aimed Shot; cooldowns. | Cooldowns, Multi-Shot when ready, else Volley at your cursor. |
| **Survival Hunter** | Full melee: Raptor Strike queued, Mongoose Bite, trap, Strider Kick. | Multi-Shot when ready, else Volley at your cursor. |
| **Arms Warrior** | Rend kept up, Mortal Strike, Overpower, Slam, Spearing Strike, Execute. | Rend, Sweeping Strikes, Mortal Strike, Overpower, Whirlwind, Slam. |
| **Fury Warrior** | Execute, Whirlwind, Bloodthirst; Battle Shout each fight. | Whirlwind, Execute, Bloodthirst; Battle Shout each fight. |
| **Protection Warrior** | Shield Block, Revenge, Shield Slam; Sunder, Thunder Clap, shouts. | Thunder Clap on cooldown, Shield Block, Revenge, shouts kept up, Sunder. |
| **Retribution Paladin** | Seal of Command, Judgement, Hammer of Wrath, Holy Strike, Exorcism. | Seal of Command, Judgement, Consecration, Hammer of Wrath, Holy Strike. |
| **Protection Paladin** | Seal of Fury, Judgement, Consecration, Holy Shield, Holy Strike. | Seal of Fury, Judgement, Consecration, Holy Shield, Holy Shock, Holy Strike. |
| **Shockadin Paladin** | Righteousness, Divine Favor, Judgement, Consecration, Holy Strike, Holy Shock. | Consecration first, then Righteousness, Divine Favor, Judgement, Holy Strike, Holy Shock. |
| **Affliction Warlock** | Agony, Corruption, Siphon Life; Wrack between. | Channel Hellfire in the pack. |
| **Demonology Warlock** | Pet in, Doom, Immolate, Corruption; Searing Pain filler. | Channel Hellfire in the pack. |
| **Destruction Warlock** | Pet in, Doom, Immolate, Corruption, Conflagrate, Shadowburn; Incinerate. | Bane of Havoc on your target, then Hellfire. |
| **Enhancement Shaman** | Totems each fight, Flame Shock and Earth Shock in turn, Stormstrike, Fire Nova. | Magma Totem, Fire Nova on cooldown, Flame Shock, Stormstrike, Earth Shock. |
| **Arcane Mage** | Fire Blast x3 into Pyroblast, Arcane Wrath, Arcane Blast x4 then Scorch x4. | Flamestrike at your cursor once, then Arcane Explosion. |
| **Fire Mage** | Pyroblast pre-cast, Scorch to 5, Fire Blast, Fireball x2 into Pyroblast. | Flamestrike at the pointer once, Blast Wave, then Arcane Explosion. |
| **Frost Mage** | Ice Barrier, Frostbolt x5 into Cone of Cold at 5 Winter's Chill. | Ice Barrier, Cone of Cold, Blizzard at the pointer. |
| **Shadow Priest** | Mind Blast pre-cast, SW: Pain, Devouring Plague, Mind Blast, SW: Death, Vampiric Embrace, Mind Flay. | SW: Pain on every target you Tab to, Devouring Plague, Mind Blast, SW: Death, Mind Flay. |

How to use each rotation (the window shows the same text under **How to use** when you select one):

- **Feral Cat - Single Target:** Cat Form, one target, any position. It targets the nearest enemy when you have none (or yours died). From 8-25 yards the first press Feral Charges in (out of combat only); after a kill one press picks the next enemy and the next press Rakes it; then keep pressing: Rake, Faerie Fire (the Feral one once you have it, else the normal one), three Claws, Ferocious Bite (Rip until you learn Ferocious Bite), and round again; Shifting Power in combat while you wait for Energy. The loop starts again at Rake on a new target and when combat ends. No Prowl opener: Prowl and Ravage yourself if you want one.
- **Feral Cat - AoE:** Cat Form, 2+ enemies. Press Tab to move to the next enemy; the first press on each new target Rakes it, so every mob bleeds. Stay on one target and it Claws to 5 combo points and Rips, with Faerie Fire after the second Claw (the Feral one once you have it, else the normal one). Shifting Power while you wait for Energy. It never changes your target by itself (it only picks one when you have none or yours died; that press only targets, so the next one Rakes the new mob).
- **Bear Tank - Single Target:** Bear Form, tanking one target. Press steadily: Enrage before the pull, Primal Bite when ready, Demoralizing Roar on each new target, Lacerate, Swipe and Faerie Fire in turn (the Feral one once you have it, else the normal one), Swipe with spare Rage, and Maul on every swing until you learn Lacerate. Spells you have not learned are skipped (at 20-39: mostly Maul, Swipe and Demoralizing Roar). Barkskin and Frenzied Regeneration when damage spikes. The bar icon is a fixed picture.
- **Bear Tank - AoE:** Bear Form, tanking a pack. Enrage before the pull, Primal Bite when ready, Demoralizing Roar on the whole pack, then Lacerate and three Swipes twice, then Demoralizing Roar again (about every 15-20 seconds). Growl or Challenging Roar yourself when a mob runs at someone else.
- **Balance - Single Target:** Moonkin Form, one target. Press steadily (Wrath and Starfire have cast times). Keeps Insect Swarm and Moonfire up (recast every 12 seconds) and casts two Starfires after each Wrath. Low on mana? Cast Wrath on its own.
- **Balance - AoE:** 5+ enemies or trash. Point your mouse at the pack and press: Hurricane lands there, and Wrath on your target while Hurricane is on cooldown. Pressing again while it channels does nothing, so it won't cancel itself.
- **Combat - Single Target:** One target. Press every time it is ready: Shank when ready, Sinister Strikes, Slice and Dice, Eviscerate. Kick, Cold Blood and Adrenaline Rush stay on their own keys.
- **Combat - AoE:** 2+ enemies standing together. Same as Single Target, plus Blade Flurry whenever it is ready so your hits also strike a second enemy.
- **Assassination - Single Target:** One target. Press every time it is ready: Shank when ready, Mutilate, Slice and Dice, Eviscerate. Press Cold Blood yourself before a 5-point Eviscerate.
- **Assassination - AoE:** 2+ enemies. Same as Single Target, plus Fan of Knives with Energy the loop cannot use yet (only if you have it; otherwise this is the single-target rotation). Not from the guide: it has no AoE section.
- **Marksmanship - Single Target:** Ranged, one target. Sends your pet in, then Hunter's Mark (recast every 2 minutes), Serpent Sting every 15 seconds, Rapid Fire when ready, then the best shot off cooldown. Use traps, Viper Sting and Tranquilizing Shot yourself when needed.
- **Marksmanship - AoE:** Ranged, packs. Point your mouse at the pack and press: sends your pet in, Hunter's Mark, Rapid Fire and Multi-Shot when ready, otherwise Volley at the cursor for its full duration. Drop Explosive Trap yourself.
- **Beast Mastery - Single Target:** Ranged, one target. Sends your pet in, then Hunter's Mark (recast every 2 minutes), Serpent Sting every 15 seconds, Rapid Fire and Bestial Wrath when ready, Summon Hawk twice then Arcane Shot, Aimed Shot otherwise. Intimidation and traps stay on your own keys.
- **Beast Mastery - AoE:** Ranged, packs. Point your mouse at the pack and press: sends your pet in, Hunter's Mark, Rapid Fire, Bestial Wrath and Multi-Shot when ready, otherwise Volley at the cursor for its full duration. Drop Explosive Trap yourself.
- **Survival - Single Target:** Melee, one target. Sends your pet in, Hunter's Mark (recast every 2 minutes), keeps Raptor Strike queued, Rapid Fire when ready, then Mongoose Bite, Immolation Trap, Strider Kick and Summon Hawk. Run out for Serpent Sting yourself when the guide says.
- **Survival - AoE:** Ranged, packs. Point your mouse at the pack and press: sends your pet in, Hunter's Mark, Rapid Fire and Multi-Shot when ready, otherwise Volley at the cursor for its full duration. Drop Explosive Trap yourself.
- **Arms - Single Target:** Battle Stance, one target. Press steadily: Rend on each new target and every 21 seconds, then Mortal Strike, Overpower (after a dodge), Slam, Spearing Strike, and Execute below 20% between them. Press Heroic Strike yourself above 40 Rage (not in the execute phase).
- **Arms - AoE:** Battle Stance, packs. Press steadily: Rend on your target, Sweeping Strikes when ready, then Mortal Strike, Overpower (after a dodge), Whirlwind, Spearing Strike and Slam. Press Cleave yourself above 45 Rage when Sweeping Strikes is more than 5 seconds away.
- **Fury - Single Target:** Berserker Stance, one target. Press steadily: Execute below 20%, otherwise Whirlwind and Bloodthirst on cooldown, Battle Shout once per fight. Press Heroic Strike yourself above 65 Rage (Hamstring above 85); Death Wish in the execute phase.
- **Fury - AoE:** Berserker Stance, packs. Press steadily: Whirlwind on cooldown, Execute when your target is below 20%, Bloodthirst, Battle Shout once per fight. Press Cleave yourself above 60 Rage; Death Wish for big pulls.
- **Protection - Single Target:** Defensive Stance, tanking one target. Press steadily: Shield Block and Revenge, Shield Slam when ready, otherwise Thunder Clap, Demoralizing Shout and Battle Shout once per fight, and Sunder Armor (stacks to 5). Press Heroic Strike yourself above 30 Rage; Taunt, Shield Wall and Execute stay on their own keys.
- **Protection - AoE:** Defensive Stance, tanking a pack. Press steadily: Thunder Clap whenever ready, Shield Block, Revenge, Demoralizing Shout and Battle Shout once per fight, then Shield Slam, Bloodthirst and Sunder Armor. Press Cleave yourself above 30 Rage; Challenging Shout and Retaliation stay on their own keys.
- **Retribution - Single Target:** Melee, one target. Press steadily: Seal of Command at the start of combat and every 30 seconds, then Judgement, Hammer of Wrath (below 20%), Holy Strike and Exorcism (Undead and Demons) on cooldown. Judge Seal of the Crusader before the pull and swap to Seal of Righteousness at 3 Unsealed Wrath stacks yourself.
- **Retribution - AoE:** Melee, packs. Press steadily: Seal of Command at the start of combat and every 30 seconds, then Judgement, Consecration, Hammer of Wrath (below 20%), Holy Strike and Exorcism (Undead and Demons) on cooldown. If mana runs low, use the single-target rotation (no Consecration).
- **Paladin Tank - Single Target:** Righteous Fury and your aura on before the pull. Press steadily: Seal of Fury at the start of combat and every 30 seconds, Judgement, Consecration, Holy Shock, Holy Shield and Holy Strike on cooldown, Exorcism on Undead/Demons, Hammer of Wrath below 20%. Templar's Bulwark and Divine Shield stay on your own keys.
- **Paladin Tank - AoE:** Righteous Fury and your aura on before the pull. Press steadily: Seal of Fury at the start of combat and every 30 seconds, Judgement, Consecration, Holy Shield, Holy Shock and Holy Strike on cooldown, Exorcism on Undead/Demons, Hammer of Wrath below 20%. Holy Wrath on Undead/Demon packs yourself.
- **Shockadin - Single Target:** Melee (Holy Shock also reaches at range), one target or a pack: the guide uses the same priority for both. Press steadily: Seal of Righteousness at the start of combat and every 30 seconds, Divine Favor when ready, then Judgement, Consecration, Holy Strike, Holy Shock, Hammer of Wrath (below 20%) and Exorcism on cooldown. Judge Seal of the Crusader before the pull yourself.
- **Shockadin - AoE:** Melee, a pack. Same priority as Single Target with Consecration first: Consecration whenever ready, Seal of Righteousness at the start of combat and every 30 seconds, Divine Favor, Judgement, Holy Strike, Holy Shock, Hammer of Wrath (below 20%) and Exorcism.
- **Affliction - Single Target:** No demon (Wrack build), one target. Cast your assigned Curse yourself, then press steadily: Amplify Curse when ready, Bane of Agony, Corruption and Siphon Life when each is due, otherwise Wrack. Cast Shadow Bolt yourself on Shadow Trance procs, Life Tap after a full Wrack when you need mana. On trash that dies fast, skip this and just Corruption plus Wrack.
- **Affliction - AoE:** 3 or more targets, standing in the pack. Press to channel Hellfire; pressing again while it channels does nothing. It damages you and can pull mobs off the tank. On packs that live longer than about 20 seconds, DoT each mob first.
- **Demonology - Single Target:** Fire build, Imp out, one target. Cast your Curse yourself, then press steadily: sends your pet in, Bane of Doom every minute, Immolate and Corruption when due, otherwise Searing Pain. Below 35% cast Soul Fire yourself whenever Decimation is up; Life Tap when the Imp runs low.
- **Demonology - AoE:** 3 or more targets next to you. Press to channel Hellfire; pressing again while it channels does nothing. Put Bane of Agony on mobs still running in yourself. Hellfire damages you and can pull mobs off the tank.
- **Destruction - Single Target:** One target (skip the pet step if you sacrificed it). Cast your Curse yourself, then press steadily: sends your pet in, Bane of Doom every minute, Immolate and Corruption when due, Conflagrate and Shadowburn on cooldown, otherwise Incinerate. Keep 2 Soul Shards; Life Tap in the gaps yourself.
- **Destruction - AoE:** 3 or more targets next to you. First press targets the nearest enemy if you have none and puts Bane of Havoc on it, then Hellfire; pressing while it channels does nothing. Hellfire damages you and can pull mobs off the tank.
- **Enhancement - Single Target:** Melee, one target. Press steadily: Magma Totem, Strength of Earth and Windfury Totem once per fight, Flame Shock and Earth Shock in turn (Flame Shock every 12 s), Stormstrike on cooldown, Fire Nova. Press Lightning Bolt yourself when the timer box shows Maelstrom Weapon x5. Rage of the Farseer stays on its own key.
- **Enhancement - AoE:** Melee, packs: stand where Magma Totem hits the most mobs. Press steadily: Magma Totem and group totems once per fight, Fire Nova on cooldown, Flame Shock and Earth Shock in turn (tab to another mob to spread Flame Shock), Stormstrike. Press Lightning Bolt yourself at Maelstrom Weapon x5.
- **Arcane - Single Target:** Arcane Fire build, one target. Press steadily: Fire Blast on cooldown and Pyroblast after every third one (3 Heating Up stacks), Arcane Wrath when ready, Arcane Blast four times then four Scorches while the stacks run out, Scorch to fill. Press Arcane Missiles yourself when the timer box shows Missile Barrage; Arcane Power, Presence of Mind and Evocation stay on your own keys.
- **Arcane - AoE:** Packs. Point your mouse where the mobs will gather and press: Flamestrike lands there (the guide pre-casts it while mobs are being grouped), then every press is Arcane Explosion around you, so stand in the pack. Mind your threat and mana.
- **Fire - Single Target:** Deep Fire, one target. First press out of combat pre-casts Pyroblast. Then press steadily: Scorch to 5 stacks on each new target and one more after every second Pyroblast, Fire Blast on cooldown, Fireball, Fireball, Pyroblast (3 Heating Up stacks). Press Arcane Missiles yourself when the timer box shows Missile Barrage; Combustion and Evocation stay on your own keys.
- **Fire - AoE:** Fire, a group of enemies. Point the mouse at the pack: the first press drops Flamestrike there, then press steadily in melee range: Blast Wave when ready (if talented), Arcane Explosion otherwise. Flamestrike comes back after the fight ends.
- **Frost - Single Target:** Frost, one target. Stand close enough for Cone of Cold. Press steadily: Ice Barrier when ready, five Frostbolts then Cone of Cold (5 Winter's Chill stacks), Frostbolt whenever Cone of Cold cannot be cast. Press Ice Lance yourself when the timer box shows Fingers of Frost; Cold Snap, Mana Ruby and Evocation stay on your own keys. Pre-pull: Ice Barrier, then Frostbolt.
- **Frost - AoE:** Frost, a pack. Point the mouse at the pack: Ice Barrier when ready, Cone of Cold when ready (face the pack, short range), Blizzard at the pointer otherwise; presses during Blizzard do nothing so it is never cut short. Arcane Explosion until you learn Blizzard. Not from the guide: it has no AoE section.
- **Shadow - Single Target:** Shadow, one target. First press out of combat pre-casts Mind Blast. Then press steadily: Shadow Word: Pain and Devouring Plague kept up, Mind Blast and Shadow Word: Death on cooldown, Vampiric Embrace kept up, Mind Flay to fill (never cut short). A new target gets Shadow Word: Pain straight away. Fade before the pull is optional and on your own key; watch your health with Shadow Word: Death.
- **Shadow - AoE:** Shadow, several enemies. Same as single target, but press Tab to move to the next enemy: the next press puts Shadow Word: Pain on it. Devouring Plague and Vampiric Embrace go out on cooldown, so start on the main target. SW: Pain on many targets costs a lot of mana: only Tab to the ones that live long enough.

## How fast to press

| Rotation | Press speed |
|---|---|
| Feral Cat - Single Target | Tap fast, about every 0.25 to 0.5 seconds. Extra presses are ignored: the loop only moves on when a spell actually casts. |
| Feral Cat - AoE | Tap fast, about every 0.25 to 0.5 seconds. Extra presses are ignored: the loop only moves on when a spell actually casts. |
| Bear Tank - Single Target, Bear Tank - AoE, Combat - Single Target, Combat - AoE, Assassination - Single Target, Assassination - AoE, Protection - Single Target, Protection - AoE | Tap fast, about every 0.25 to 0.5 seconds. Extra presses are ignored: the loop only moves on when a spell actually casts. |
| Balance - Single Target | Tap steadily, about every 0.25 to 0.5 seconds. Presses during a cast are ignored; one near the end of a cast queues the next spell. |
| Balance - AoE | Press once per Hurricane. Pressing again while it channels does nothing. |
| Marksmanship - Single Target, Beast Mastery - Single Target | Tap steadily, about every 0.25 to 0.5 seconds. Aimed Shot has a cast time; presses during it are ignored. |
| Marksmanship - AoE, Beast Mastery - AoE, Survival - AoE | Tap steadily, about every 0.5 seconds. While Volley channels, presses do nothing, so it always runs its full duration. |
| Survival - Single Target | Tap fast, about every 0.25 to 0.5 seconds. Raptor Strike waits for your next swing, so extra presses are harmless. |
| Arms - Single Target, Arms - AoE, Fury - Single Target, Fury - AoE, Retribution - Single Target, Retribution - AoE, Shockadin - Single Target, Shockadin - AoE | Tap fast, about every 0.25 to 0.5 seconds. Abilities on cooldown are skipped, so extra presses cost nothing. |
| Paladin Tank - Single Target, Paladin Tank - AoE, Enhancement - Single Target, Enhancement - AoE | Tap steadily, about every 0.3 to 0.5 seconds. Abilities on cooldown are skipped, so extra presses cost nothing. |
| Affliction - Single Target | Tap steadily, about every 0.5 seconds. While Wrack channels a press does nothing unless a DoT is due, which is when the guide says to stop Wrack. |
| Affliction - AoE, Demonology - AoE | Once per Hellfire. Pressing again while it channels does nothing. |
| Demonology - Single Target, Destruction - Single Target | Tap steadily, about every 0.5 seconds. Presses during a cast are ignored; one near the end of a cast queues the next spell. |
| Destruction - AoE | Once for Havoc, then once per Hellfire. Pressing again while it channels does nothing. |
| Arcane - Single Target, Fire - Single Target, Fire - AoE, Frost - Single Target | Tap steadily, about every 0.3 to 0.5 seconds. Presses during a cast are ignored; one near the end of a cast queues the next spell. |
| Arcane - AoE | Tap steadily, about every 0.3 to 0.5 seconds. Arcane Explosion is instant, so it casts on every global cooldown. |
| Frost - AoE | Tap steadily, about every 0.3 to 0.5 seconds. Presses while Blizzard channels do nothing. |
| Shadow - Single Target, Shadow - AoE | Tap steadily, about every 0.3 to 0.5 seconds. Presses while Mind Flay channels do nothing (it is never cut short); one near the end of a cast queues the next spell. |
| Your own multi-step rotations | About once per global cooldown (1 to 1.5 seconds): each press runs the next step even if nothing casts, unless your steps are built for spamming. |

Turning on **Fast response** (bottom of the window) adds a 400 ms spell queue and cast on key down, so a fast tap
just before the global cooldown ends is queued instead of lost. The window shows the speed for the
selected rotation under **How to use**. In the stress test, pressing every 2 seconds instead of every
0.25 seconds lost only about 10% of casts, so a steady rhythm matters more than raw speed.

How they were chosen:

- **Feral Cat:** your own macro (4.70), picked from a simulator comparison, with Shifting Power
  added on the last line: Rake, Faerie Fire, three Claws, Ferocious Bite (Rip until you learn
  Ferocious Bite), restarting on a new target and when combat ends, so it never sticks on a mob.
  Simulator, normal Faerie Fire: 41% idle and 72 damage/s (the 4.69 Shred/Claw loops: 40% and 75; the macro without Shifting Power: 67% and
  59). Faerie Fire is an item of the loop, never a line of its own before other lines: its 6 s
  cooldown on Forever is unknown to the game client, so during the cooldown the cast is sent, the
  server refuses it, and nothing after it runs on that press (that is what made 4.65 do only
  Attack and Faerie Fire). Shifting Power behaves the same, so it is the last line. 4.71 mimics
  your ZappaMacroEngine sequence (Feral Charge step, then the loop, with auto target) in one macro:
  Feral Charge out of combat as the opener (from 8-25 yards; in melee range the game skips it).
  4.72 moves it to the last cast line ("[nocombat] Feral Charge; Shifting Power"), after the
  loop: a refused charge (too close, cooling down) spends the press like Faerie Fire, and in 4.71
  it came before the attacks, so a press could end with only the target picked. Out of range
  Rake fails in the game itself and the press goes on to the charge. 4.74 puts /startattack
  right after the target line (you asked); from range no swing lands, so you are not in combat
  and the charge still goes off. 4.75 fixes "not resetting after a kill": the game resets a
  castsequence on a new target only after the macro has run, so the press that picked the next
  mob still cast the old step (Claw, Faerie Fire) on it. Now the casts need a live enemy and the
  target line comes after them: after a kill one press only targets, and the next one Rakes.
  4.76 fixes "cat only works after I shapeshift out and back in": at login the macro could be
  written before the spellbook had loaded, when the game answers "known" for every spell, so it
  kept Faerie Fire (Feral) you had not learned and the loop stopped at it. Nothing rebuilt it
  until your first shapeshift. Now, until the spellbook loads, the basic spell is used (Faerie
  Fire, Rip), and for a minute after each login the addon rebuilds the macros as soon as the
  spellbook arrives. No Prowl opener in the macro.

## Prowl bar (Druid)

Going into Prowl switches your main action bar from the Cat bar to the Prowl bar. When one of the
addon's macros is on the Cat bar, the addon copies it to the same button of the Prowl bar (out of
combat; it says so in chat and names what it replaced), so the same button and its key keep running
the rotation in Prowl, and after the opener you are back on the Cat bar with the same button. It
looks again whenever the bar switches. `/forever bars` lists what is on each button of both bars.
If the copy cannot be made the addon says so: a key from **Set key** runs the rotation in every
form and in Prowl, whatever bar is showing.
- **Feral Cat AoE:** not from the guide (Cat Form has no AoE ability in Forever; Swipe is a
  Bear ability). You press Tab; the first press on each new target Rakes it (the loop restarts on a
  target change), so a pack ends up with Rake on every mob. It never changes target by itself.
- **Bear Tank:** the tank guide's priorities, plus its debuffs (Demoralizing Roar, Faerie Fire) and
  the Enrage opener. Maul only until you learn Lacerate: Maul is off the global cooldown and was
  queued whenever a press hit the global cooldown, so it took the Rage Lacerate and Swipe needed
  (simulator: 45% busy without the change, 70% with it, more damage and threat). The AoE rotation
  has no Maul once Swipe is learned.
- **Balance:** the Balance guide's cycle; both DoTs are refreshed every 8 casts. A missed Wrath
  (no Eclipse charges) cannot be seen by a macro. The AoE rotation needs a client that supports
  casting at the cursor, and it will not re-cast while Hurricane is already channelling.
- **Not from a guide (no AoE section in the pasted guides), built from Classic basics on request:**
  Assassination AoE (the single-target loop plus Fan of Knives with spare Energy, if your client has
  it), Frost AoE (Ice Barrier, Cone of Cold, Blizzard at the pointer) and Shockadin AoE (the
  Shockadin priority with Consecration first; the guide uses one priority for both).
- **Rogues:** Slice and Dice uptime comes first in both guides, so the loops were picked by
  simulation (assumed Slice and Dice 9s +3s per extra combo point; Mutilate +2 points). Slice and Dice
  stays up about 48 / 73 / 94% (Combat) and 58 / 85 / 95% (Assassination) of the time at 10 / 15 /
  20 energy per second, while still spending points on Eviscerate.

A macro cannot read combo points, Rage, buff timers or how many enemies are nearby, so the loops
count casts and restart when combat ends or you change target.

Not in any macro (press them yourself): Barkskin, Frenzied Regeneration, Growl, Challenging Roar, Kick, Kidney Shot, Gouge, Vanish, Garrote, Cold Blood, Adrenaline Rush,
trinkets, potions and Thistle Tea. The macros never change your form.

## Spells you have not learned yet

Rotations are built for level 60, but you can use them while levelling. Any spell that is not in
your **spellbook** yet (read from the spellbook itself, so spells you have not learned never count) (Primal Bite at a low level, a talent you did not take) is **left out** of the
macro automatically, so it never stalls on it; the window lists them under **How to use** as
"Skipped until you learn them". As soon as you learn one (level up, trainer, talents) the rotation
is rebuilt with it, out of combat. Spells on **cooldown** need nothing: a `/cast` on cooldown just
fails and the next line runs.

**Alternatives:** `Mutilate|Sinister Strike` in a rotation means "Mutilate if learned, otherwise
Sinister Strike" (works in `/cast` and `/castsequence`). Used by Assassination (Sinister Strike
until Mutilate), Feral Cat - Single Target (Rip until Ferocious Bite), Retribution (Seal of Righteousness until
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

## Debuff timers

A small movable box shows how long **your** debuffs for the rotation you are pressing have left
on the target (cat: Rake, Rip, Faerie Fire; bear: Lacerate, Demoralizing Roar). It follows the
rotation you last pressed, including ones on their own action-bar macros, and only ever shows
your own class's spells that this character knows. Green above 5
seconds, yellow at 5 or less, red at 2 or less, DOWN when missing. Display only. Toggle it with
**Debuff timers** in the window or with `/forever bleeds`.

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
see it: tick **Minimap button** at the bottom of the window, or type `/forever minimap reset` to show it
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

A rotation that fits in one macro (every built-in one) is put on your bar as its **actual macro
text**, like a macro you write yourself, with spells you have not learned left out; it is rewritten
when you learn one. Only your own multi-step sequences use the hidden step button
(`/click ForeverRotations...`). A key set with **Set key** runs the macro, or the step button for
step sequences, and follows when you switch rotations.

## Cast on key down

Step-sequence macros press a hidden button with `/click`. With the game's **cast on key down**
option on (the default, and what Fast response sets) the line must be `/click Button LeftButton 1`;
a plain `/click Button` is ignored in that mode and the macro does nothing. The addon writes the
right form and rewrites its macros by itself whenever that option changes.

## Version

The installed version shows in the window title, the minimap button tooltip, the chat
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

`tools/wowtest/render.py` draws the real window from the same addon code (anchors, sizes, word
wrap, scroll boxes; fonts close to the game's) and screenshots it with the pre-installed Chromium,
marking any text that does not fit its box. `--all` checks the window with every rotation selected:

```
python3 tools/wowtest/render.py DRUID "Druid - Bear Tank ALL-IN-ONE (no mods)" window.png
python3 tools/wowtest/render.py --all render-out
```

## Slash commands

`/forever` (or `/wf`) opens the window. Also: `list`, `<number or name>`, `macro`, `show`,
`try <spell>`, `bind <key>`, `unbind`, `minimap [reset|free|info]`, `bleeds [on|off]`, `fast [off]`, `keys`,
`debug`, `diag`, `bars` (Druid: Cat and Prowl bar buttons), `spell <name>` (what your spellbook has under that name and whether the rotations use it), `help`.

## Notes

- English game clients only for now: the macros use English spell names.
- Macros are limited to 255 characters; every rotation fits.
- At login the macro is refreshed from your last rotation, unless you edited it yourself.
