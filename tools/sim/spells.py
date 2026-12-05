"""Spell data for the Forever Rotations simulator.

Numbers are Classic-era approximations (costs, cooldowns, durations), NOT confirmed Forever
values: the simulator tests how the macros behave (what casts, what gets stuck, what can never
cast, what would knock you out of a form), not exact damage.

Fields (all optional):
  res/cost   resource and amount            gcd      False for off-global-cooldown spells
  cd         cooldown in seconds            cast     cast time; channel: channel length
  range      "melee" or "ranged"            forms    forms/stances it can be used in
  caster     True: a caster-form spell (casting it in Cat/Bear Form shifts you out)
  cp         combo points gained            finisher True: spends combo points
  debuff     (duration, max stacks)         buff     duration of a buff on yourself
  needs      "behind", "below20", "dodge", "block", "seal", "immolate", "undead",
             "nocombat" (macro-enforced), "melee_swing" (next-swing ability)
  rage_gain / energy_gain   resource it gives
"""

S = {}


def sp(name, **kw):
    S[name] = kw


# ---------------------------------------------------------------- Druid
CAT, BEAR, MOONKIN = "cat", "bear", "moonkin"
sp("Rake", res="energy", cost=35, cp=1, debuff=(9, 1), range="melee", forms={CAT})
sp("Claw", res="energy", cost=40, cp=1, range="melee", forms={CAT})
sp("Shred", res="energy", cost=60, cp=1, range="melee", forms={CAT}, needs={"behind"})
sp("Rip", res="energy", cost=30, finisher=True, debuff=(12, 1), range="melee", forms={CAT})
sp("Ferocious Bite", res="energy", cost=35, finisher=True, range="melee", forms={CAT})
sp("Pounce", res="energy", cost=50, cp=1, debuff=(18, 1), range="melee", forms={CAT}, needs={"stealth"})
sp("Prowl", gcd=False, cd=10, forms={CAT}, stealth=True)
sp("Cat Form", forms={None, BEAR, MOONKIN})  # shifting in: only from [noform] lines
sp("Feral Charge", cd=15, range="charge")  # 8-25 yards: charges you into melee range
sp("Ravage", res="energy", cost=60, cp=1, range="melee", forms={CAT}, needs={"stealth", "behind"})
sp("Shifting Power", cd=8, server_cd=True, energy_gain=40, forms={CAT})  # Forever spell: cooldown only the server knows (4.67)
sp("Faerie Fire", cd=6, server_cd=True, debuff=(40, 1))  # Forever: usable in every form (form stays); 6 s cooldown only the server knows (4.67)
sp("Faerie Fire (Feral)", cd=6, server_cd=True, debuff=(40, 1), forms={CAT, BEAR})  # written "Faerie Fire (Feral)()" in macros
sp("Primal Bite", res="rage", cost=15, cd=6, range="melee", forms={BEAR})
sp("Lacerate", res="rage", cost=15, debuff=(15, 5), range="melee", forms={BEAR})
sp("Swipe", res="rage", cost=20, range="melee", forms={BEAR}, aoe=3)
sp("Maul", res="rage", cost=15, gcd=False, range="melee", forms={BEAR}, needs={"melee_swing"})
sp("Demoralizing Roar", res="rage", cost=10, debuff=(30, 1), forms={BEAR}, aoe=99)
sp("Enrage", gcd=False, cd=60, rage_gain=20, forms={BEAR})
sp("Wrath", cast=2.0, caster=True, forms={None, MOONKIN})
sp("Starfire", cast=3.0, caster=True, forms={None, MOONKIN})
sp("Moonfire", caster=True, debuff=(12, 1), forms={None, MOONKIN})
sp("Insect Swarm", caster=True, debuff=(12, 1), forms={None, MOONKIN})
sp("Hurricane", channel=10, cd=60, caster=True, forms={None, MOONKIN}, aoe=99)

# ---------------------------------------------------------------- Rogue
sp("Sinister Strike", res="energy", cost=40, cp=1, range="melee")
sp("Mutilate", res="energy", cost=60, cp=2, range="melee")
sp("Shank", res="energy", cost=40, cd=10, cp=1, range="melee")  # Forever ability, assumed values
sp("Slice and Dice", res="energy", cost=25, finisher=True, buff=21)
sp("Eviscerate", res="energy", cost=35, finisher=True, range="melee")
sp("Blade Flurry", res="energy", cost=25, cd=120, gcd=False, buff=15)

# ---------------------------------------------------------------- Hunter
sp("Hunter's Mark", debuff=(120, 1))
sp("Serpent Sting", debuff=(15, 1), range="ranged")
sp("Rapid Fire", cd=300, gcd=False, buff=15)
sp("Arcane Shot", cd=6, range="ranged")
sp("Aimed Shot", cast=3.0, cd=6, range="ranged")
sp("Sniper Shot", cd=10, range="ranged")  # Forever ability, assumed values
sp("Multi-Shot", cd=10, range="ranged", aoe=3)
sp("Volley", channel=6, range="ranged", aoe=99)
sp("Bestial Wrath", cd=120, gcd=False)
sp("Summon Hawk", cd=20)  # Forever ability, assumed values
sp("Raptor Strike", cd=6, gcd=False, range="melee", needs={"melee_swing"})
sp("Mongoose Bite", cd=5, range="melee", needs={"dodge"})
sp("Strider Kick", cd=10, range="melee")  # Forever ability, assumed values
sp("Immolation Trap", cd=15)

# ---------------------------------------------------------------- Warrior (forms = stances)
BAT, DEF, BER = "battle", "defensive", "berserker"
sp("Shield Block", res="rage", cost=10, cd=5, gcd=False, buff=5, forms={DEF})
sp("Revenge", res="rage", cost=5, cd=5, range="melee", forms={DEF}, needs={"block"})
sp("Shield Slam", res="rage", cost=20, cd=6, range="melee")
sp("Bloodthirst", res="rage", cost=30, cd=6, range="melee")
sp("Sunder Armor", res="rage", cost=15, debuff=(30, 5), range="melee")
sp("Thunder Clap", res="rage", cost=20, cd=4, debuff=(30, 1), forms={BAT, DEF}, aoe=4)
sp("Battle Shout", res="rage", cost=10, buff=120)
sp("Demoralizing Shout", res="rage", cost=10, debuff=(30, 1), aoe=99)
sp("Execute", res="rage", cost=15, range="melee", forms={BAT, BER}, needs={"below20"})
sp("Whirlwind", res="rage", cost=25, cd=10, forms={BER}, aoe=4)  # Classic: Berserker Stance only
sp("Mortal Strike", res="rage", cost=30, cd=6, range="melee")
sp("Overpower", res="rage", cost=5, cd=5, range="melee", forms={BAT}, needs={"dodge"})
sp("Slam", res="rage", cost=15, cd=6, range="melee")  # guide: "Slam on cooldown"
sp("Spearing Strike", res="rage", cost=15, cd=10, range="melee")  # Forever ability, assumed
sp("Rend", res="rage", cost=10, debuff=(21, 1), range="melee", forms={BAT, DEF})
sp("Heroic Strike", res="rage", cost=15, gcd=False, range="melee", needs={"melee_swing"})
sp("Cleave", res="rage", cost=20, gcd=False, range="melee", needs={"melee_swing"}, aoe=2)
sp("Sweeping Strikes", res="rage", cost=30, cd=30, gcd=False, buff=10, forms={BAT})

# ---------------------------------------------------------------- Paladin
sp("Seal of Command", buff=30)
sp("Seal of Righteousness", buff=30)
sp("Seal of Fury", buff=30)
sp("Holy Shield", cd=10, buff=10)
sp("Judgement", cd=10, gcd=False, needs={"seal"})
sp("Hammer of Wrath", cast=1.0, cd=6, needs={"below20"})
sp("Holy Strike", cd=10, range="melee")
sp("Exorcism", cd=15, needs={"undead"})
sp("Consecration", cd=8, aoe=99)
sp("Holy Shock", cd=10)
sp("Divine Favor", cd=120, gcd=False)

# ---------------------------------------------------------------- Warlock
sp("Corruption", debuff=(18, 1))
sp("Bane of Agony", debuff=(24, 1))
sp("Bane of Doom", debuff=(60, 1))
sp("Bane of Havoc", debuff=(300, 1))
sp("Siphon Life", debuff=(30, 1))
sp("Immolate", cast=1.5, debuff=(15, 1))
sp("Shadow Bolt", cast=2.5)
sp("Searing Pain", cast=1.5)
sp("Incinerate", cast=2.0)
sp("Conflagrate", cd=10, needs={"immolate"})
sp("Shadowburn", cd=15)
sp("Wrack", channel=5)
sp("Hellfire", channel=15, aoe=99)
sp("Rain of Fire", channel=8, aoe=99)
sp("Amplify Curse", cd=180, gcd=False)

# ---------------------------------------------------------------- Shaman
sp("Magma Totem", buff=20)
sp("Strength of Earth Totem", buff=120)
sp("Windfury Totem", buff=120)
sp("Flame Shock", cd=6, debuff=(12, 1), shares={"Earth Shock"})
sp("Earth Shock", cd=6, shares={"Flame Shock"})
sp("Stormstrike", cd=10, range="melee")
sp("Fire Nova", cd=10, aoe=99)
sp("Lightning Bolt", cast=2.5)


# ---------------------------------------------------------------- Mage
sp("Fire Blast", cd=8, range="ranged")
sp("Pyroblast", cast=1.5)   # instant with Heating Up in Forever; a short cast here
sp("Arcane Blast", cast=2.0)
sp("Arcane Wrath", cast=1.5, cd=12)
sp("Scorch", cast=1.5)
sp("Fireball", cast=3.0)
sp("Arcane Missiles", channel=5)
sp("Flamestrike", cast=3.0, aoe=99)
sp("Arcane Explosion", aoe=99)
sp("Frostbolt", cast=2.5)
sp("Cone of Cold", cd=10, aoe=99)  # short cone: assumed in range
sp("Ice Barrier", cd=30, buff=60)
sp("Ice Lance", cd=8)
sp("Frostfire Bolt", cast=3.0)
sp("Blast Wave", cd=45, aoe=99)
sp("Mind Blast", cd=8, cast=1.5)
sp("Shadow Word: Pain", debuff=(18, 1))
sp("Devouring Plague", cd=180, debuff=(24, 1))
sp("Shadow Word: Death", cd=12)
sp("Vampiric Embrace", cd=10, debuff=(60, 1))
sp("Mind Flay", channel=3)
sp("Smite", cast=2.5)
sp("Blizzard", channel=8, aoe=99)
sp("Fan of Knives", res="energy", cost=50, cd=10, range="melee", aoe=99)

# ---------------------------------------------------------------- rough damage / threat (druid)
# Level ~30-40 Classic-ish values, only to COMPARE rotations with each other. Not real numbers.
#   direct: damage on cast; per_cp: extra per combo point (finishers); dot: total over the debuff
#   (per stack for stacking debuffs); threat: multiplier on damage; flat: flat threat.
POT = {
    "Claw": dict(direct=55), "Shred": dict(direct=105), "Rake": dict(direct=25, dot=75),
    "Rip": dict(dot=0, dot_per_cp=75), "Ferocious Bite": dict(direct=40, per_cp=60),
    "Pounce": dict(dot=150), "Ravage": dict(direct=220),
    "Maul": dict(direct=70, threat=1.75), "Swipe": dict(direct=40, threat=1.75),
    "Lacerate": dict(direct=30, dot=60, threat=1.75), "Primal Bite": dict(direct=150, threat=1.5),
    "Demoralizing Roar": dict(flat=40), "Faerie Fire (Feral)": dict(flat=110),
}
# auto attack damage per second while in combat, by spec group
AUTO_DPS = {"cat": 30, "bear": 28}
# form threat multiplier on all damage
FORM_THREAT = {"cat": 0.71, "bear": 1.3}
