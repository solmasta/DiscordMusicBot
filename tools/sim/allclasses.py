#!/usr/bin/env python3
"""Run every rotation through several scenarios and write tools/sim/ALL_CLASSES.md.

Scenarios:
  max level    everything learned, mob already on you, tanks get boss-sized Rage per hit
  fresh pull   0 Rage, the mob reaches you after 2 s, smaller hits (a normal pull)
  levelling    the class's talents and later spells not learned yet (see LEVELLING below)
  no refresh at max stacks   a stacking debuff (Lacerate, Sunder Armor) cannot be recast at 5 stacks

A rotation FAILS a scenario if it is idle (no global cooldown, cast or channel running) for 20
seconds or more in a row after the first 5 seconds (stuck), or if the simulator reports an ERROR.
Idle stretches of 6 to 20 seconds are listed as notes: melee and hunter auto attacks keep going,
so those are waits for cooldowns, not hangs.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import simulate as sim  # noqa: E402

# Spells a levelling character typically does not have yet, per spec group.
LEVELLING = {
    "cat": ["Shred", "Shifting Power", "Rip", "Faerie Fire (Feral)()"],
    "bear": ["Primal Bite", "Lacerate", "Enrage", "Faerie Fire (Feral)()", "Faerie Fire (Feral)"],
    "balance": ["Insect Swarm", "Starfire", "Hurricane"],
    "rogue": ["Shank", "Blade Flurry"],
    "assassination": ["Mutilate", "Shank", "Fan of Knives"],
    "hunter": ["Aimed Shot", "Sniper Shot", "Volley", "Rapid Fire"],
    "beastmastery": ["Bestial Wrath", "Summon Hawk", "Aimed Shot", "Volley"],
    "survival": ["Mongoose Bite", "Strider Kick", "Summon Hawk", "Volley"],
    "protwarrior": ["Shield Slam", "Bloodthirst", "Revenge"],
    "fury": ["Bloodthirst", "Whirlwind", "Execute"],
    "arms": ["Mortal Strike", "Sweeping Strikes", "Spearing Strike", "Slam"],
    "retribution": ["Seal of Command", "Consecration", "Hammer of Wrath"],
    "shockadin": ["Holy Shock", "Divine Favor", "Hammer of Wrath"],
    "arcane": ["Arcane Wrath", "Arcane Blast", "Pyroblast", "Scorch", "Flamestrike"],
    "frost": ["Ice Barrier", "Cone of Cold", "Blizzard"],
    "shadow": ["Mind Flay", "Shadow Word: Death", "Vampiric Embrace", "Devouring Plague"],
    "fire": ["Pyroblast", "Frostfire Bolt", "Blast Wave", "Flamestrike"],
    "enhancement": ["Stormstrike", "Magma Totem", "Windfury Totem", "Fire Nova"],
    "protpaladin": ["Seal of Fury", "Holy Shield", "Holy Shock", "Consecration", "Hammer of Wrath"],
    "affliction": ["Wrack", "Siphon Life", "Amplify Curse", "Rain of Fire"],
    "demonology": ["Bane of Doom", "Rain of Fire"],
    "destruction": ["Incinerate", "Conflagrate", "Shadowburn", "Bane of Havoc"],
}
SCENARIOS = [
    ("max level", dict(pull_delay=0, swing_rage=8, hit_rage=15), False),
    ("fresh pull", dict(pull_delay=2, swing_rage=4, hit_rage=6), False),
    ("levelling", dict(pull_delay=2, swing_rage=3, hit_rage=4), True),
    # some clients refuse to recast a stacking debuff (Lacerate, Sunder Armor) at its max stacks
    ("no refresh at max stacks", dict(pull_delay=0, swing_rage=8, hit_rage=15, stack_cap_blocks=True), False),
]


def longest_gap(preset, kw, unlearned):
    s = sim.Sim(preset, 60, 0.3, seed=1, unlearned=unlearned, **kw).run()
    return getattr(s, "max_gap", 0.0)


def main():
    presets = sim.load_presets()
    out = ["# All classes: scenario sweep", "",
           "Every rotation in four scenarios (see tools/sim/allclasses.py). FAIL = an ERROR, or idle "
           "for 20+ seconds in a row (stuck). Notes list idle stretches of 6-20 s.", ""]
    fails = 0
    for p in presets:
        out.append("### " + p["name"])
        for name, kw, lvl in SCENARIOS:
            unl = LEVELLING.get(p["group"], []) if lvl else []
            a = sim.analyse(p, 60, 0.3, 3, unl, **kw)
            gap = longest_gap(p, kw, unl)
            bad = a["errors"] or gap >= 20
            fails += 1 if bad else 0
            casts = ", ".join("%s %.0f" % (k, v) for k, v in sorted(a["casts"].items(), key=lambda kv: -kv[1]))
            up = ", ".join("%s %.0f%%" % (k, v) for k, v in a["uptime"].items())
            out.append("- **%s** %s%s: %s%s" % (name, "FAIL" if bad else "ok",
                                                (" (missing %s)" % ", ".join(unl)) if unl else "",
                                                casts or "nothing cast", ("; uptime " + up) if up else ""))
            if gap >= 6:
                out.append("  - note: idle up to %.1f s in a row (waiting on cooldowns; auto attack keeps going)" % gap)
            for e in a["errors"]:
                out.append("  - ERROR: " + e)
        out.append("")
    out.insert(2, "**%d rotations x %d scenarios, %d FAIL.**" % (len(presets), len(SCENARIOS), fails))
    path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "ALL_CLASSES.md")
    open(path, "w", encoding="utf-8").write("\n".join(out) + "\n")
    print("\n".join(out))
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
