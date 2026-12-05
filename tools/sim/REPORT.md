# Forever Rotations simulation

44 rotations, 60 s fights, a press every 0.30 s, 5 fights each. 0 error(s), 9 warning(s).

Spell numbers are Classic approximations (tools/sim/spells.py), not confirmed Forever values.

### Druid - Feral Cat ANYWHERE
cat, Single Target, 220 characters. no errors
- warning: Cat Form never cast: never reached (an earlier line always used the press)
- casts per minute: Claw 15.0, Shifting Power 7.0, Rake 5.0, Faerie Fire (Feral) 5.0, Ferocious Bite 5.0, Feral Charge 1.0
- busy (global cooldown / casting / channelling): 65%
- rough estimate (druid only, for comparing rotations): 75 damage/s, 63 threat/s
- uptime: Rake 75%, Rip 0%, Faerie Fire (Feral) 96%, Faerie Fire 0%
- Ferocious Bite combo points: 4 cp x25

### Druid - Feral Cat MULTI (Rake spread)
cat, AoE, 141 characters. no errors
- casts per minute: Claw 17.0, Shifting Power 7.0, Rake 5.0, Faerie Fire (Feral) 4.0, Rip 4.0
- busy (global cooldown / casting / channelling): 62%
- rough estimate (druid only, for comparing rotations): 74 damage/s, 60 threat/s
- uptime: Rake 66%, Rip 68%, Faerie Fire (Feral) 94%, Faerie Fire 0%
- Rip combo points: 5 cp x20

### Druid - Bear Tank ALL-IN-ONE (no mods)
bear, Single Target, 236 characters. no errors
- casts per minute: Primal Bite 8.0, Lacerate 5.0, Swipe 5.0, Faerie Fire (Feral) 5.0, Enrage 1.0, Demoralizing Roar 1.0
- busy (global cooldown / casting / channelling): 59%
- rough estimate (druid only, for comparing rotations): 65 damage/s, 123 threat/s
- uptime: Lacerate 95%, Demoralizing Roar 50%, Faerie Fire (Feral) 81%, Faerie Fire 0%

### Druid - Bear Tank AOE
bear, AoE, 207 characters. no errors
- casts per minute: Swipe 18.0, Primal Bite 9.0, Lacerate 6.0, Demoralizing Roar 3.0, Enrage 1.0
- busy (global cooldown / casting / channelling): 91%
- rough estimate (druid only, for comparing rotations): 102 damage/s, 206 threat/s
- uptime: Lacerate 95%, Demoralizing Roar 98%

### Druid - Balance ALL-IN-ONE (no mods)
balance, Single Target, 181 characters. no errors
- casts per minute: Starfire 14.0, Wrath 7.0, Insect Swarm 1.0, Moonfire 1.0
- busy (global cooldown / casting / channelling): 95%
- uptime: Insect Swarm 20%, Moonfire 20%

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
- Slice and Dice combo points: 3 cp x10
- Eviscerate combo points: 3 cp x10

### Rogue - Combat AOE
rogue, AoE, 209 characters. no errors
- casts per minute: Sinister Strike 8.0, Shank 5.0, Slice and Dice 2.0, Eviscerate 2.0, Blade Flurry 1.0
- busy (global cooldown / casting / channelling): 29%
- uptime: buff:Slice and Dice 60%
- Slice and Dice combo points: 3 cp x10
- Eviscerate combo points: 3 cp x10

### Rogue - Assassination ALL-IN-ONE (no mods)
assassination, Single Target, 171 characters. no errors
- casts per minute: Shank 6.0, Mutilate 6.0, Slice and Dice 2.0, Eviscerate 1.0
- busy (global cooldown / casting / channelling): 26%
- uptime: buff:Slice and Dice 49%
- Slice and Dice combo points: 5 cp x10
- Eviscerate combo points: 5 cp x5

### Rogue - Assassination AOE
assassination, AoE, 191 characters. no errors
- casts per minute: Shank 6.0, Mutilate 4.0, Fan of Knives 3.0, Slice and Dice 1.0, Eviscerate 1.0
- busy (global cooldown / casting / channelling): 26%
- uptime: buff:Slice and Dice 40%
- Slice and Dice combo points: 5 cp x5
- Eviscerate combo points: 5 cp x5

### Hunter - Marksmanship ST
hunter, Single Target, 209 characters. no errors
- casts per minute: Arcane Shot 9.0, Aimed Shot 9.0, Sniper Shot 5.0, Hunter's Mark 1.0, Rapid Fire 1.0, Serpent Sting 1.0
- busy (global cooldown / casting / channelling): 86%
- uptime: Hunter's Mark 100%, Serpent Sting 25%

### Hunter - Marksmanship AOE
hunter, AoE, 222 characters. no errors
- casts per minute: Volley 9.0, Multi-Shot 5.0, Hunter's Mark 1.0, Rapid Fire 1.0
- busy (global cooldown / casting / channelling): 97%
- uptime: Hunter's Mark 100%

### Hunter - Beast Mastery ST
beastmastery, Single Target, 245 characters. no errors
- casts per minute: Aimed Shot 9.0, Summon Hawk 3.0, Hunter's Mark 1.0, Rapid Fire 1.0, Bestial Wrath 1.0, Serpent Sting 1.0, Arcane Shot 1.0
- busy (global cooldown / casting / channelling): 61%
- uptime: Hunter's Mark 100%, Serpent Sting 25%

### Hunter - Beast Mastery AOE
beastmastery, AoE, 239 characters. no errors
- casts per minute: Volley 9.0, Multi-Shot 5.0, Hunter's Mark 1.0, Rapid Fire 1.0, Bestial Wrath 1.0
- busy (global cooldown / casting / channelling): 97%
- uptime: Hunter's Mark 100%

### Hunter - Survival ST
survival, Single Target, 218 characters. no errors
- casts per minute: Raptor Strike 10.0, Strider Kick 6.0, Immolation Trap 4.0, Summon Hawk 3.0, Mongoose Bite 2.0, Hunter's Mark 1.0, Rapid Fire 1.0
- busy (global cooldown / casting / channelling): 41%
- uptime: Hunter's Mark 100%, Serpent Sting 0%

### Hunter - Survival AOE
survival, AoE, 222 characters. no errors
- casts per minute: Volley 9.0, Multi-Shot 5.0, Hunter's Mark 1.0, Rapid Fire 1.0
- busy (global cooldown / casting / channelling): 97%
- uptime: Hunter's Mark 100%

### Warrior - Protection ST
protwarrior, Single Target, 254 characters. no errors
- warning: Thunder Clap never cast: global cooldown
- casts per minute: Shield Block 10.8, Revenge 10.0, Sunder Armor 7.6, Demoralizing Shout 1.0, Battle Shout 1.0, Shield Slam 0.4
- busy (global cooldown / casting / channelling): 50%
- uptime: Sunder Armor 72%, Thunder Clap 0%, Demoralizing Shout 50%

### Warrior - Protection AOE
protwarrior, AoE, 245 characters. no errors
- casts per minute: Shield Block 12.0, Revenge 11.0, Thunder Clap 11.0, Sunder Armor 6.0, Shield Slam 4.0, Demoralizing Shout 1.0, Battle Shout 1.0, Bloodthirst 1.0
- busy (global cooldown / casting / channelling): 87%
- uptime: Thunder Clap 91%, Demoralizing Shout 50%, Sunder Armor 73%

### Paladin - Retribution ST
retribution, Single Target, 163 characters. no errors
- warning: Exorcism never cast: target is not Undead/Demon (can never work in this setup)
- casts per minute: Holy Strike 6.0, Judgement 3.0, Hammer of Wrath 2.0, Seal of Command 1.0
- busy (global cooldown / casting / channelling): 23%
- uptime: buff:Seal of Command 50%, Judgement of the Crusader 0%

### Paladin - Retribution AOE
retribution, AoE, 182 characters. no errors
- warning: Exorcism never cast: target is not Undead/Demon (can never work in this setup)
- casts per minute: Consecration 8.0, Holy Strike 6.0, Judgement 3.0, Hammer of Wrath 2.0, Seal of Command 1.0
- busy (global cooldown / casting / channelling): 43%
- uptime: buff:Seal of Command 50%, Judgement of the Crusader 0%

### Paladin - Shockadin
shockadin, Single Target, 224 characters. no errors
- warning: Exorcism never cast: global cooldown
- casts per minute: Consecration 7.0, Holy Strike 6.0, Holy Shock 6.0, Judgement 3.0, Hammer of Wrath 2.0, Seal of Righteousness 1.0, Divine Favor 1.0
- busy (global cooldown / casting / channelling): 55%
- uptime: buff:Seal of Righteousness 50%, Judgement of the Crusader 0%

### Paladin - Shockadin AOE
shockadin, AoE, 224 characters. no errors
- warning: Exorcism never cast: global cooldown
- casts per minute: Consecration 8.0, Holy Strike 6.0, Holy Shock 5.0, Judgement 3.0, Hammer of Wrath 2.0, Divine Favor 1.0, Seal of Righteousness 1.0
- busy (global cooldown / casting / channelling): 56%
- uptime: buff:Seal of Righteousness 50%, Judgement of the Crusader 0%

### Warrior - Fury ST
fury, Single Target, 154 characters. no errors
- casts per minute: Bloodthirst 7.0, Execute 7.0, Whirlwind 5.0, Battle Shout 1.0
- busy (global cooldown / casting / channelling): 49%
- uptime: buff:Battle Shout 98%, Sunder Armor 0%

### Warrior - Fury AOE
fury, AoE, 147 characters. no errors
- casts per minute: Bloodthirst 7.0, Whirlwind 6.0, Execute 6.0, Battle Shout 1.0
- busy (global cooldown / casting / channelling): 49%
- uptime: buff:Battle Shout 98%, Sunder Armor 0%

### Warrior - Arms ST
arms, Single Target, 184 characters. no errors
- casts per minute: Slam 8.8, Spearing Strike 5.0, Mortal Strike 3.0, Execute 2.6, Overpower 2.0, Rend 1.0
- busy (global cooldown / casting / channelling): 55%
- uptime: Rend 35%, Sunder Armor 0%

### Warrior - Arms AOE
arms, AoE, 202 characters. no errors
- warning: Whirlwind never cast: wrong form/stance (can never work in this setup)
- casts per minute: Slam 6.8, Spearing Strike 5.6, Mortal Strike 3.0, Sweeping Strikes 2.0, Overpower 2.0, Rend 1.0
- busy (global cooldown / casting / channelling): 45%
- uptime: Rend 35%, Sunder Armor 0%

### Warlock - Affliction ST
affliction, Single Target, 224 characters. no errors
- casts per minute: Wrack 11.0, Amplify Curse 1.0, Bane of Agony 1.0, Corruption 1.0, Siphon Life 1.0
- busy (global cooldown / casting / channelling): 98%
- uptime: Bane of Agony 40%, Corruption 30%, Siphon Life 50%

### Warlock - Affliction HELLFIRE
affliction, AoE, 29 characters. no errors
- casts per minute: Hellfire 4.0
- busy (global cooldown / casting / channelling): 100%
- uptime: Corruption 0%

### Warlock - Demonology FIRE
demonology, Single Target, 198 characters. no errors
- casts per minute: Searing Pain 34.0, Bane of Doom 1.0, Immolate 1.0, Corruption 1.0
- busy (global cooldown / casting / channelling): 92%
- uptime: Bane of Doom 100%, Immolate 25%, Corruption 30%

### Warlock - Demonology HELLFIRE
demonology, AoE, 29 characters. no errors
- casts per minute: Hellfire 4.0
- busy (global cooldown / casting / channelling): 100%
- uptime: Bane of Agony 0%

### Warlock - Destruction ST
destruction, Single Target, 231 characters. no errors
- casts per minute: Incinerate 23.0, Shadowburn 4.0, Bane of Doom 1.0, Immolate 1.0, Corruption 1.0, Conflagrate 1.0
- busy (global cooldown / casting / channelling): 95%
- uptime: Bane of Doom 100%, Immolate 25%, Corruption 30%

### Warlock - Destruction HELLFIRE
destruction, AoE, 119 characters. no errors
- casts per minute: Hellfire 4.0, Bane of Havoc 1.0
- busy (global cooldown / casting / channelling): 100%
- uptime: Bane of Havoc 100%

### Paladin - Protection ST
protpaladin, Single Target, 214 characters. no errors
- warning: Exorcism never cast: global cooldown
- casts per minute: Consecration 7.0, Holy Shock 6.0, Holy Shield 6.0, Holy Strike 5.0, Judgement 3.0, Hammer of Wrath 2.0, Seal of Fury 1.0
- busy (global cooldown / casting / channelling): 67%
- uptime: buff:Seal of Fury 50%, buff:Holy Shield 85%

### Paladin - Protection AOE
protpaladin, AoE, 214 characters. no errors
- warning: Exorcism never cast: global cooldown
- casts per minute: Consecration 7.0, Holy Shield 6.0, Holy Shock 6.0, Holy Strike 5.0, Judgement 3.0, Hammer of Wrath 2.0, Seal of Fury 1.0
- busy (global cooldown / casting / channelling): 67%
- uptime: buff:Seal of Fury 50%, buff:Holy Shield 91%

### Shaman - Enhancement ST
enhancement, Single Target, 244 characters. no errors
- casts per minute: Stormstrike 6.0, Flame Shock 5.0, Fire Nova 5.0, Earth Shock 4.0, Magma Totem 1.0, Strength of Earth Totem 1.0, Windfury Totem 1.0
- busy (global cooldown / casting / channelling): 57%
- uptime: Flame Shock 85%, buff:Maelstrom Weapon 0%

### Shaman - Enhancement AOE
enhancement, AoE, 244 characters. no errors
- casts per minute: Fire Nova 6.0, Stormstrike 6.0, Flame Shock 4.0, Earth Shock 4.0, Magma Totem 1.0, Strength of Earth Totem 1.0, Windfury Totem 1.0
- busy (global cooldown / casting / channelling): 57%
- uptime: Flame Shock 80%, buff:Maelstrom Weapon 0%

### Mage - Arcane Fire ST
arcane, Single Target, 237 characters. no errors
- casts per minute: Arcane Blast 12.0, Scorch 8.0, Fire Blast 7.0, Arcane Wrath 5.0, Pyroblast 2.0
- busy (global cooldown / casting / channelling): 94%
- uptime: buff:Missile Barrage 0%, buff:Heating Up 0%, buff:Arcane Blast 0%

### Mage - Arcane AOE
arcane, AoE, 77 characters. no errors
- casts per minute: Arcane Explosion 35.0, Flamestrike 1.0
- busy (global cooldown / casting / channelling): 92%
- uptime: buff:Arcane Blast 0%

### Mage - Frost ST
frost, Single Target, 156 characters. no errors
- casts per minute: Frostbolt 20.0, Cone of Cold 3.0, Ice Barrier 2.0
- busy (global cooldown / casting / channelling): 94%
- uptime: buff:Fingers of Frost 0%, buff:Winter's Chill 0%, buff:Frigid Power 0%

### Mage - Frost AOE
frost, AoE, 136 characters. no errors
- casts per minute: Blizzard 7.0, Cone of Cold 4.0, Ice Barrier 2.0
- busy (global cooldown / casting / channelling): 98%
- uptime: buff:Frigid Power 0%, buff:Fingers of Frost 0%

### Mage - Fire ST
fire, Single Target, 226 characters. no errors
- casts per minute: Fireball 10.0, Scorch 7.0, Fire Blast 6.0, Pyroblast 5.0
- busy (global cooldown / casting / channelling): 94%
- uptime: buff:Heating Up 0%, buff:Missile Barrage 0%, Scorch 0%

### Mage - Fire AOE
fire, AoE, 94 characters. no errors
- casts per minute: Arcane Explosion 33.0, Blast Wave 2.0, Flamestrike 1.0
- busy (global cooldown / casting / channelling): 92%

### Priest - Shadow ST
shadow, Single Target, 237 characters. no errors
- casts per minute: Mind Flay 10.0, Mind Blast 7.0, Vampiric Embrace 5.0, Shadow Word: Death 4.0, Shadow Word: Pain 1.0, Devouring Plague 1.0
- busy (global cooldown / casting / channelling): 94%
- uptime: Shadow Word: Pain 30%, Devouring Plague 40%, Vampiric Embrace 89%

### Priest - Shadow AOE
shadow, AoE, 237 characters. no errors
- casts per minute: Mind Flay 10.0, Mind Blast 7.0, Vampiric Embrace 5.0, Shadow Word: Death 4.0, Shadow Word: Pain 1.0, Devouring Plague 1.0
- busy (global cooldown / casting / channelling): 94%
- uptime: Shadow Word: Pain 30%, Devouring Plague 40%, Vampiric Embrace 89%

