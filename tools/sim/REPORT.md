# Forever Rotations simulation

54 rotations, 60 s fights, a press every 0.30 s, 3 fights each. 0 error(s), 10 warning(s).

Spell numbers are Classic approximations (tools/sim/spells.py), not confirmed Forever values.

### Druid - Feral Cat ALL-IN-ONE (no mods)
cat, Single Target, 210 characters. no errors
- casts per minute: Claw 12.0, Rake 9.0, Shifting Power 8.0, Rip 4.0, Faerie Fire (Feral) 2.0, Pounce 1.0
- busy (global cooldown / casting / channelling): 60%
- rough estimate (druid only, for comparing rotations): 75 damage/s, 57 threat/s
- uptime: Rake 94%, Rip 64%, Faerie Fire (Feral) 94%
- Rip combo points: 5 cp x12

### Druid - Feral Cat BEHIND (Shred)
cat, Single Target, 213 characters. no errors
- casts per minute: Shred 9.0, Shifting Power 8.0, Rake 7.0, Rip 3.0, Faerie Fire (Feral) 2.0, Ravage 1.0
- busy (global cooldown / casting / channelling): 51%
- rough estimate (druid only, for comparing rotations): 75 damage/s, 57 threat/s
- uptime: Rake 86%, Rip 48%, Faerie Fire (Feral) 95%
- Rip combo points: 5 cp x9

### Druid - Feral Cat ANYWHERE
cat, Single Target, 254 characters. no errors
- casts per minute: Claw 10.3, Shifting Power 7.7, Faerie Fire (Feral) 7.0, Rake 5.3, Shred 3.7, Rip 3.0, Prowl 1.0, Pounce 1.0
- busy (global cooldown / casting / channelling): 64%
- rough estimate (druid only, for comparing rotations): 70 damage/s, 62 threat/s
- uptime: Rake 70%, Rip 48%, Faerie Fire (Feral) 89%
- Rip combo points: 3 cp x2, 5 cp x7

### Druid - Feral Cat LEVELLING
cat, Single Target, 221 characters. no errors
- casts per minute: Claw 16.0, Shifting Power 8.0, Rake 4.0, Ferocious Bite 3.0, Faerie Fire (Feral) 2.0, Pounce 1.0
- busy (global cooldown / casting / channelling): 58%
- rough estimate (druid only, for comparing rotations): 71 damage/s, 54 threat/s
- uptime: Rake 60%, Faerie Fire (Feral) 95%
- Ferocious Bite combo points: 5 cp x9

### Druid - Feral Cat MULTI (Rake spread)
cat, Multi-Target, 64 characters. no errors
- casts per minute: Rake 20.0
- busy (global cooldown / casting / channelling): 33%
- rough estimate (druid only, for comparing rotations): 42 damage/s, 29 threat/s
- uptime: Rake 38%

### Druid - Bear Tank ALL-IN-ONE (no mods)
bear, Single Target, 253 characters. no errors
- casts per minute: Primal Bite 9.0, Maul 5.0, Lacerate 3.0, Faerie Fire (Feral) 2.0, Demoralizing Roar 2.0, Swipe 2.0, Enrage 1.0
- busy (global cooldown / casting / channelling): 43%
- rough estimate (druid only, for comparing rotations): 61 damage/s, 110 threat/s
- uptime: Lacerate 57%, Demoralizing Roar 95%, Faerie Fire (Feral) 97%

### Druid - Bear Tank MAX THREAT
bear, Single Target, 240 characters. no errors
- casts per minute: Primal Bite 9.0, Maul 6.0, Lacerate 5.0, Faerie Fire (Feral) 2.0, Demoralizing Roar 2.0, Enrage 1.0
- busy (global cooldown / casting / channelling): 46%
- rough estimate (druid only, for comparing rotations): 67 damage/s, 122 threat/s
- uptime: Lacerate 84%, Demoralizing Roar 95%, Faerie Fire (Feral) 94%

### Druid - Bear Tank STEPS
bear, Single Target, 253 characters. no errors
- warning: Lacerate never cast: not enough Rage
- warning: Swipe never cast: not enough Rage
- casts per minute: Maul 13.0, Faerie Fire (Feral) 10.0, Primal Bite 7.0, Demoralizing Roar 2.0, Enrage 1.0
- busy (global cooldown / casting / channelling): 46%
- rough estimate (druid only, for comparing rotations): 61 damage/s, 125 threat/s
- uptime: Lacerate 0%, Demoralizing Roar 90%, Faerie Fire (Feral) 98%

### Druid - Bear Tank AOE
bear, AoE, 204 characters. no errors
- casts per minute: Swipe 18.0, Primal Bite 9.0, Lacerate 7.0, Demoralizing Roar 2.0, Enrage 1.0
- busy (global cooldown / casting / channelling): 89%
- rough estimate (druid only, for comparing rotations): 103 damage/s, 205 threat/s
- uptime: Lacerate 95%, Demoralizing Roar 92%

### Druid - Balance ALL-IN-ONE (no mods)
balance, Single Target, 181 characters. no errors
- casts per minute: Starfire 10.0, Wrath 6.0, Insect Swarm 5.0, Moonfire 5.0
- busy (global cooldown / casting / channelling): 95%
- uptime: Insect Swarm 88%, Moonfire 85%

### Druid - Balance AOE
balance, AoE, 103 characters. no errors
- casts per minute: Wrath 24.0, Hurricane 1.0
- busy (global cooldown / casting / channelling): 97%
- uptime: Insect Swarm 0%, Moonfire 0%

### Rogue - Combat ALL-IN-ONE (no mods)
rogue, Single Target, 181 characters. no errors
- casts per minute: Sinister Strike 9.0, Shank 5.0, Slice and Dice 2.0, Eviscerate 2.0
- busy (global cooldown / casting / channelling): 31%
- uptime: buff:Slice and Dice 60%
- Slice and Dice combo points: 3 cp x6
- Eviscerate combo points: 3 cp x6

### Rogue - Combat AOE
rogue, AoE, 209 characters. no errors
- casts per minute: Sinister Strike 8.0, Shank 5.0, Slice and Dice 2.0, Eviscerate 2.0, Blade Flurry 1.0
- busy (global cooldown / casting / channelling): 29%
- uptime: buff:Slice and Dice 60%
- Slice and Dice combo points: 3 cp x6
- Eviscerate combo points: 3 cp x6

### Rogue - Assassination ALL-IN-ONE (no mods)
assassination, Single Target, 171 characters. no errors
- casts per minute: Shank 6.0, Mutilate 6.0, Slice and Dice 2.0, Eviscerate 1.0
- busy (global cooldown / casting / channelling): 26%
- uptime: buff:Slice and Dice 49%
- Slice and Dice combo points: 5 cp x6
- Eviscerate combo points: 5 cp x3

### Hunter - Marksmanship ST
hunter, Single Target, 209 characters. no errors
- casts per minute: Arcane Shot 9.0, Aimed Shot 9.0, Serpent Sting 4.0, Sniper Shot 4.0, Hunter's Mark 1.0, Rapid Fire 1.0
- busy (global cooldown / casting / channelling): 87%
- uptime: Hunter's Mark 100%, Serpent Sting 90%

### Hunter - Marksmanship AOE
hunter, AoE, 222 characters. no errors
- casts per minute: Volley 9.0, Multi-Shot 5.0, Hunter's Mark 1.0, Rapid Fire 1.0
- busy (global cooldown / casting / channelling): 97%
- uptime: Hunter's Mark 100%

### Hunter - Beast Mastery ST
beastmastery, Single Target, 245 characters. no errors
- casts per minute: Aimed Shot 9.0, Serpent Sting 4.0, Summon Hawk 3.0, Hunter's Mark 1.0, Rapid Fire 1.0, Bestial Wrath 1.0, Arcane Shot 1.0
- busy (global cooldown / casting / channelling): 66%
- uptime: Hunter's Mark 100%, Serpent Sting 93%

### Hunter - Beast Mastery AOE
beastmastery, AoE, 239 characters. no errors
- casts per minute: Volley 9.0, Multi-Shot 5.0, Hunter's Mark 1.0, Rapid Fire 1.0, Bestial Wrath 1.0
- busy (global cooldown / casting / channelling): 97%
- uptime: Hunter's Mark 100%

### Hunter - Survival ST
survival, Single Target, 218 characters. no errors
- casts per minute: Raptor Strike 10.0, Strider Kick 6.0, Immolation Trap 4.0, Summon Hawk 3.0, Mongoose Bite 2.7, Hunter's Mark 1.0, Rapid Fire 1.0
- busy (global cooldown / casting / channelling): 43%
- uptime: Hunter's Mark 100%, Serpent Sting 0%

### Hunter - Survival WEAVE
survival, Single Target, 250 characters. no errors
- casts per minute: Raptor Strike 10.0, Arcane Shot 8.0, Strider Kick 5.0, Multi-Shot 4.7, Serpent Sting 4.0, Mongoose Bite 2.7, Hunter's Mark 1.0, Rapid Fire 1.0
- busy (global cooldown / casting / channelling): 63%
- uptime: Hunter's Mark 100%, Serpent Sting 79%

### Hunter - Survival AOE
survival, AoE, 222 characters. no errors
- casts per minute: Volley 9.0, Multi-Shot 5.0, Hunter's Mark 1.0, Rapid Fire 1.0
- busy (global cooldown / casting / channelling): 97%
- uptime: Hunter's Mark 100%

### Warrior - Protection ST
protwarrior, Single Target, 243 characters. no errors
- warning: Shield Slam never cast: global cooldown
- warning: Thunder Clap never cast: global cooldown
- casts per minute: Shield Block 11.0, Revenge 11.0, Sunder Armor 7.0, Demoralizing Shout 2.0, Battle Shout 1.0
- busy (global cooldown / casting / channelling): 51%
- uptime: Sunder Armor 74%, Thunder Clap 0%, Demoralizing Shout 84%

### Warrior - Protection AOE
protwarrior, AoE, 238 characters. no errors
- casts per minute: Shield Block 12.0, Revenge 11.0, Thunder Clap 11.0, Sunder Armor 5.0, Shield Slam 4.0, Demoralizing Shout 2.0, Battle Shout 1.0, Bloodthirst 1.0
- busy (global cooldown / casting / channelling): 87%
- uptime: Thunder Clap 91%, Demoralizing Shout 93%, Sunder Armor 73%

### Paladin - Retribution ST
retribution, Single Target, 163 characters. no errors
- warning: Exorcism never cast: target is not Undead/Demon (can never work in this setup)
- casts per minute: Judgement 6.0, Holy Strike 6.0, Seal of Command 2.0, Hammer of Wrath 2.0
- busy (global cooldown / casting / channelling): 26%
- uptime: buff:Seal of Command 100%, Judgement of the Crusader 0%

### Paladin - Retribution AOE
retribution, AoE, 182 characters. no errors
- warning: Exorcism never cast: target is not Undead/Demon (can never work in this setup)
- casts per minute: Consecration 8.0, Judgement 6.0, Holy Strike 6.0, Seal of Command 2.0, Hammer of Wrath 2.0
- busy (global cooldown / casting / channelling): 46%
- uptime: buff:Seal of Command 100%, Judgement of the Crusader 0%

### Paladin - Shockadin
shockadin, Single Target, 224 characters. no errors
- warning: Exorcism never cast: global cooldown
- casts per minute: Consecration 7.0, Judgement 6.0, Holy Strike 6.0, Holy Shock 6.0, Seal of Righteousness 2.0, Hammer of Wrath 2.0, Divine Favor 1.0
- busy (global cooldown / casting / channelling): 57%
- uptime: buff:Seal of Righteousness 100%, Judgement of the Crusader 0%

### Warrior - Fury ST
fury, Single Target, 151 characters. no errors
- casts per minute: Bloodthirst 7.0, Execute 7.0, Whirlwind 5.0, Battle Shout 1.0
- busy (global cooldown / casting / channelling): 49%
- uptime: buff:Battle Shout 98%, Sunder Armor 0%

### Warrior - Fury AOE
fury, AoE, 144 characters. no errors
- casts per minute: Bloodthirst 7.0, Whirlwind 6.0, Execute 6.0, Battle Shout 1.0
- busy (global cooldown / casting / channelling): 49%
- uptime: buff:Battle Shout 98%, Sunder Armor 0%

### Warrior - Arms ST
arms, Single Target, 184 characters. no errors
- casts per minute: Slam 8.3, Spearing Strike 4.0, Rend 3.0, Mortal Strike 3.0, Overpower 2.7, Execute 2.3
- busy (global cooldown / casting / channelling): 59%
- uptime: Rend 96%, Sunder Armor 0%

### Warrior - Arms AOE
arms, AoE, 202 characters. no errors
- warning: Whirlwind never cast: wrong form/stance (can never work in this setup)
- casts per minute: Slam 5.7, Spearing Strike 5.3, Rend 3.0, Mortal Strike 2.7, Overpower 2.7, Sweeping Strikes 2.0
- busy (global cooldown / casting / channelling): 48%
- uptime: Rend 94%, Sunder Armor 0%

### Warlock - Affliction ST
affliction, Single Target, 224 characters. no errors
- casts per minute: Wrack 12.0, Corruption 4.0, Bane of Agony 3.0, Siphon Life 2.0, Amplify Curse 1.0
- busy (global cooldown / casting / channelling): 97%
- uptime: Bane of Agony 100%, Corruption 95%, Siphon Life 95%

### Warlock - Affliction SM Ruin
affliction, Single Target, 245 characters. no errors
- casts per minute: Shadow Bolt 16.0, Corruption 4.0, Immolate 4.0, Siphon Life 2.0, Bane of Doom 1.0
- busy (global cooldown / casting / channelling): 92%
- uptime: Bane of Doom 100%, Corruption 94%, Immolate 82%

### Warlock - Affliction HELLFIRE
affliction, AoE, 29 characters. no errors
- casts per minute: Hellfire 4.0
- busy (global cooldown / casting / channelling): 100%
- uptime: Corruption 0%

### Warlock - Affliction RAIN
affliction, AoE, 81 characters. no errors
- casts per minute: Rain of Fire 8.0
- busy (global cooldown / casting / channelling): 99%
- uptime: Corruption 0%

### Warlock - Demonology FIRE
demonology, Single Target, 198 characters. no errors
- casts per minute: Searing Pain 29.0, Immolate 4.0, Corruption 3.0, Bane of Doom 1.0
- busy (global cooldown / casting / channelling): 92%
- uptime: Bane of Doom 100%, Immolate 94%, Corruption 90%

### Warlock - Demonology SHADOW
demonology, Single Target, 246 characters. no errors
- casts per minute: Shadow Bolt 14.0, Searing Pain 6.0, Immolate 4.0, Corruption 3.0, Bane of Doom 1.0
- busy (global cooldown / casting / channelling): 92%
- uptime: Bane of Doom 100%, Immolate 88%, Corruption 88%

### Warlock - Demonology HELLFIRE
demonology, AoE, 29 characters. no errors
- casts per minute: Hellfire 4.0
- busy (global cooldown / casting / channelling): 100%
- uptime: Bane of Agony 0%

### Warlock - Demonology RAIN
demonology, AoE, 81 characters. no errors
- casts per minute: Rain of Fire 8.0
- busy (global cooldown / casting / channelling): 99%
- uptime: Bane of Agony 0%

### Warlock - Destruction ST
destruction, Single Target, 231 characters. no errors
- casts per minute: Incinerate 15.0, Conflagrate 5.0, Immolate 4.0, Corruption 4.0, Shadowburn 4.0, Bane of Doom 1.0
- busy (global cooldown / casting / channelling): 94%
- uptime: Bane of Doom 100%, Immolate 95%, Corruption 90%

### Warlock - Destruction HELLFIRE
destruction, AoE, 119 characters. no errors
- casts per minute: Hellfire 4.0, Bane of Havoc 1.0
- busy (global cooldown / casting / channelling): 100%
- uptime: Bane of Havoc 100%

### Warlock - Destruction RAIN
destruction, AoE, 149 characters. no errors
- casts per minute: Rain of Fire 8.0, Bane of Havoc 1.0
- busy (global cooldown / casting / channelling): 99%
- uptime: Bane of Havoc 100%

### Paladin - Protection ST
protpaladin, Single Target, 214 characters. no errors
- warning: Exorcism never cast: global cooldown
- casts per minute: Consecration 7.0, Judgement 6.0, Holy Shock 6.0, Holy Shield 6.0, Holy Strike 5.0, Seal of Fury 2.0, Hammer of Wrath 2.0
- busy (global cooldown / casting / channelling): 70%
- uptime: buff:Seal of Fury 100%, buff:Holy Shield 85%

### Paladin - Protection AOE
protpaladin, AoE, 214 characters. no errors
- warning: Exorcism never cast: global cooldown
- casts per minute: Consecration 7.0, Judgement 6.0, Holy Shield 6.0, Holy Shock 6.0, Holy Strike 5.0, Seal of Fury 2.0, Hammer of Wrath 2.0
- busy (global cooldown / casting / channelling): 70%
- uptime: buff:Seal of Fury 100%, buff:Holy Shield 91%

### Shaman - Enhancement ST
enhancement, Single Target, 251 characters. no errors
- casts per minute: Stormstrike 6.0, Flame Shock 5.0, Fire Nova 5.0, Earth Shock 4.0, Magma Totem 3.0, Strength of Earth Totem 1.0, Windfury Totem 1.0
- busy (global cooldown / casting / channelling): 62%
- uptime: Flame Shock 85%, buff:Maelstrom Weapon 0%

### Shaman - Enhancement AOE
enhancement, AoE, 251 characters. no errors
- casts per minute: Fire Nova 6.0, Stormstrike 5.0, Flame Shock 4.0, Earth Shock 4.0, Magma Totem 3.0, Strength of Earth Totem 1.0, Windfury Totem 1.0
- busy (global cooldown / casting / channelling): 61%
- uptime: Flame Shock 78%, buff:Maelstrom Weapon 0%

### Mage - Arcane Fire ST
arcane, Single Target, 202 characters. no errors
- casts per minute: Arcane Blast 16.0, Fire Blast 7.0, Arcane Wrath 4.0, Scorch 4.0, Pyroblast 2.0
- busy (global cooldown / casting / channelling): 95%
- uptime: buff:Missile Barrage 0%, buff:Heating Up 0%, buff:Arcane Blast 0%

### Mage - Arcane AOE
arcane, AoE, 77 characters. no errors
- casts per minute: Arcane Explosion 35.0, Flamestrike 1.0
- busy (global cooldown / casting / channelling): 92%
- uptime: buff:Arcane Blast 0%

### Mage - Full Arcane ST
arcane, Single Target, 65 characters. no errors
- casts per minute: Arcane Blast 25.0, Arcane Wrath 5.0
- busy (global cooldown / casting / channelling): 96%
- uptime: buff:Missile Barrage 0%, buff:Arcane Blast 0%

### Mage - Frost ST
frost, Single Target, 156 characters. no errors
- casts per minute: Frostbolt 20.0, Cone of Cold 3.0, Ice Barrier 2.0
- busy (global cooldown / casting / channelling): 94%
- uptime: buff:Fingers of Frost 0%, buff:Winter's Chill 0%, buff:Frigid Power 0%

### Mage - Fire ST
fire, Single Target, 223 characters. no errors
- casts per minute: Fireball 10.0, Scorch 7.0, Fire Blast 6.0, Pyroblast 5.0
- busy (global cooldown / casting / channelling): 94%
- uptime: buff:Heating Up 0%, buff:Missile Barrage 0%, Scorch 0%

### Mage - Frostfire ST
fire, Single Target, 235 characters. no errors
- casts per minute: Frostfire Bolt 10.0, Scorch 7.0, Fire Blast 6.0, Pyroblast 5.0
- busy (global cooldown / casting / channelling): 94%
- uptime: buff:Heating Up 0%, buff:Fingers of Frost 0%, Scorch 0%

### Mage - Fire AOE
fire, AoE, 94 characters. no errors
- casts per minute: Arcane Explosion 33.0, Blast Wave 2.0, Flamestrike 1.0
- busy (global cooldown / casting / channelling): 92%

### Priest - Shadow ST
shadow, Single Target, 237 characters. no errors
- casts per minute: Mind Flay 9.0, Mind Blast 7.0, Shadow Word: Pain 4.0, Shadow Word: Death 4.0, Vampiric Embrace 4.0, Devouring Plague 1.0
- busy (global cooldown / casting / channelling): 94%
- uptime: Shadow Word: Pain 90%, Devouring Plague 40%, Vampiric Embrace 89%

### Priest - Shadow AOE
shadow, AoE, 237 characters. no errors
- casts per minute: Mind Flay 9.0, Mind Blast 7.0, Shadow Word: Pain 4.0, Shadow Word: Death 4.0, Vampiric Embrace 4.0, Devouring Plague 1.0
- busy (global cooldown / casting / channelling): 94%
- uptime: Shadow Word: Pain 90%, Devouring Plague 40%, Vampiric Embrace 89%

