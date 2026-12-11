#!/usr/bin/env python3
"""Forever Rotations macro simulator.

Runs every built-in rotation from ForeverRotations/ForeverRotations.lua through a simulated
fight, pressing the button every PRESS seconds, the way you would with the key held or tapped.
It models what macros can actually do in the game: /cast and /castsequence (only advances when a
spell casts; reset=N/target; "null"), [conditions], the global cooldown (one GCD spell per
press), cooldowns, cast times and channels, Energy / Rage / combo points, forms and stances,
targets and packs. Spell numbers are Classic approximations (see spells.py).

It reports, for each rotation: what was cast and how often, how busy you were, debuff uptime,
combo points used by finishers, and problems:
  ERROR    macro over 255 characters, unknown spell name, "Name (Something)" read as a rank,
           a caster spell that would knock you out of Cat/Bear Form
  WARNING  a spell in the macro that never cast in the fight, and why

Usage:
  python3 tools/sim/simulate.py                 # all rotations, write tools/sim/REPORT.md
  python3 tools/sim/simulate.py --only bear     # rotations whose name contains "bear"
  python3 tools/sim/simulate.py --only "Bear Tank AOE" --trace   # press-by-press log
  python3 tools/sim/simulate.py --strict        # exit 1 on any ERROR (used by CI)
"""
import argparse
import os
EVENT_RESET = os.environ.get("SIM_EVENT_RESET") == "1"
import random
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from spells import S, POT, AUTO_DPS, FORM_THREAT  # noqa: E402

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
LUA = os.path.join(ROOT, "ForeverRotations", "ForeverRotations.lua")

# How each spec group is played in the simulation.
GROUPS = {
    "cat":           dict(cls="DRUID", form="cat", res="energy", dist="melee"),
    "bear":          dict(cls="DRUID", form="bear", res="rage", dist="melee", tank=True),
    "balance":       dict(cls="DRUID", form="moonkin", res="mana", dist="ranged"),
    "rogue":         dict(cls="ROGUE", form=None, res="energy", dist="melee"),
    "assassination": dict(cls="ROGUE", form=None, res="energy", dist="melee"),
    "hunter":        dict(cls="HUNTER", form=None, res="mana", dist="ranged"),
    "beastmastery":  dict(cls="HUNTER", form=None, res="mana", dist="ranged"),
    "survival":      dict(cls="HUNTER", form=None, res="mana", dist="melee"),
    "protwarrior":   dict(cls="WARRIOR", form="defensive", res="rage", dist="melee", tank=True),
    "fury":          dict(cls="WARRIOR", form="berserker", res="rage", dist="melee", rage_ps=9),
    "arms":          dict(cls="WARRIOR", form="battle", res="rage", dist="melee", rage_ps=6),
    "retribution":   dict(cls="PALADIN", form=None, res="mana", dist="melee"),
    "shockadin":     dict(cls="PALADIN", form=None, res="mana", dist="melee"),
    "protpaladin":   dict(cls="PALADIN", form=None, res="mana", dist="melee"),
    "enhancement":   dict(cls="SHAMAN", form=None, res="mana", dist="melee"),
    "arcane":        dict(cls="MAGE", form=None, res="mana", dist="ranged"),
    "frost":         dict(cls="MAGE", form=None, res="mana", dist="ranged"),
    "fire":          dict(cls="MAGE", form=None, res="mana", dist="ranged"),
    "shadow":        dict(cls="PRIEST", form=None, res="mana", dist="ranged"),
    "affliction":    dict(cls="WARLOCK", form=None, res="mana", dist="ranged"),
    "demonology":    dict(cls="WARLOCK", form=None, res="mana", dist="ranged"),
    "destruction":   dict(cls="WARLOCK", form=None, res="mana", dist="ranged"),
}
PERMANENT = {"unknown spell", "read as a rank", "wrong form/stance", "must be behind", "too close",
             "out of range", "target is not Undead/Demon"}


# ---------------------------------------------------------------- reading the presets
def load_presets(path=LUA):
    src = open(path, encoding="utf-8").read()
    out = []
    for m in re.finditer(r'\{ name = "([^"]+)",(.*?)lines = \{(.*?)\n    \} \}', src, re.S):
        head = m.group(2)
        g = re.search(r'group = "([^"]+)"', head)
        pr = re.search(r'profile = "([^"]+)"', head)
        tr = re.search(r'track = \{([^}]*)\}', head)
        lines = re.findall(r'"((?:[^"\\]|\\.)*)"', m.group(3))
        gse = None
        gm = re.search(r"gse = \{(.*?)\n      \}, ", head, re.S)
        if gm:
            kp = re.search(r"keypress = \{(.*?)\}", gm.group(1), re.S)
            st = re.search(r"steps = \{(.*)\n        \},", gm.group(1), re.S)
            steps = [re.findall(r'"((?:[^"\\]|\\.)*)"', b) for b in re.findall(r"\{([^{}]*)\}", st.group(1))]
            kr = re.search(r"keyrelease = \{(.*?)\}", gm.group(1), re.S)
            gse = dict(keypress=re.findall(r'"((?:[^"\\]|\\.)*)"', kp.group(1)), steps=steps,
                       keyrelease=re.findall(r'"((?:[^"\\]|\\.)*)"', kr.group(1)) if kr else [])
        out.append(dict(name=m.group(1), group=g.group(1) if g else "", profile=pr.group(1) if pr else "",
                        track=re.findall(r'"([^"]+)"', tr.group(1)) if tr else [],
                        lines=[ln.replace("\\'", "'") for ln in lines], gse=gse))
    return out


# ---------------------------------------------------------------- macro parsing
def split_conditions(rest):
    """'[a,b][c] text' -> ([[a,b],[c]], 'text')"""
    groups = []
    rest = rest.strip()
    while rest.startswith("["):
        end = rest.index("]")
        groups.append([c.strip() for c in rest[1:end].split(",") if c.strip()])
        rest = rest[end + 1:].strip()
    return groups, rest


def filter_known(lines, unlearned):
    """Mirror of WF.filterKnown in the addon: drop unlearned spells before the macro is used, and
    keep [unlearned:Spell] fallback lines only while that spell is not learned."""
    def alt(name):
        """'Mutilate|Sinister Strike' -> first learned alternative (as WF.filterKnown does)"""
        if "|" not in name:
            return name
        opts = [x.strip() for x in name.split("|") if x.strip()]
        for o in opts:
            if re.sub(r"\(\)$", "", o) not in unlearned:
                return o
        return opts[0]
    out = []
    for line in lines:
        need = re.search(r"\[unlearned:([^\]]+)\]", line)
        if need:
            if need.group(1) not in unlearned:
                continue
            line = re.sub(r"\s+", " ", re.sub(r"\[unlearned:[^\]]+\]", "", line)).strip()
        have = re.search(r"\[learned:([^\]]+)\]", line)
        if have:
            if have.group(1) in unlearned:
                continue
            line = re.sub(r"\s+", " ", re.sub(r"\[learned:[^\]]+\]", "", line)).strip()
        m = re.match(r"/(castsequence|cast)\b\s*(.*)$", line.strip())
        if not m:
            out.append(line)
            continue
        cmd, rest = m.group(1), m.group(2)
        cond = re.match(r"((?:\[[^\]]*\])*)\s*(.*)$", rest.strip())
        conds, body = cond.group(1), cond.group(2)
        if cmd == "cast":
            keep = []
            for k, clause in enumerate(rest.split(";")):
                cm = re.match(r"\s*((?:\[[^\]]*\])*)\s*(.*)$", clause)
                cc, nm = cm.group(1), alt(cm.group(2).strip())
                if re.sub(r"\(\)$", "", nm.lstrip("!")) in unlearned:  # "Faerie Fire (Feral)()" in macros
                    continue
                keep.append((cc + " " if cc else "") + nm)
            if not keep:
                continue
            out.append("/cast " + "; ".join(keep))
        else:
            reset = ""
            mm = re.match(r"(reset=\S+)\s+(.*)$", body)
            if mm:
                reset, body = mm.group(1) + " ", mm.group(2)
            items = [alt(x.strip()) for x in body.split(",") if x.strip()]
            keep = [x for x in items if x.lower() == "null" or re.sub(r"\(\)$", "", x) not in unlearned]
            if not [x for x in keep if x.lower() != "null"]:
                continue
            out.append("/castsequence " + (conds + " " if conds else "") + reset + ", ".join(keep))
    return out


class Sim:
    def __init__(self, preset, seconds=60.0, press=0.3, seed=1, trace=False, unlearned=(),
                 pull_delay=0.0, swing_rage=5, hit_rage=6, stack_cap_blocks=False, plain=False):
        self.p = dict(preset, lines=filter_known(preset["lines"], set(unlearned)))
        # GSE-style step sequence (the default engine): keypress lines + the next step each press
        g = preset.get("gse") if not plain else None
        self.keypress = filter_known(g["keypress"], set(unlearned)) if g else None
        self.steps = [filter_known(st, set(unlearned)) for st in g["steps"]] if g else None
        self.keyrelease = filter_known(g.get("keyrelease") or [], set(unlearned)) if g else None
        self.step_i = 0
        self.g = GROUPS.get(preset["group"], dict(cls="?", form=None, res="mana", dist="melee"))
        self.T, self.press, self.trace = seconds, press, trace
        self.rng = random.Random(seed)
        self.seed_n = seed
        aoe = preset["profile"].lower() in ("aoe", "multi-target")
        self.n_targets = 4 if aoe else 1
        self.behind = "BEHIND" in preset["name"].upper()
        self.anywhere = "ANYWHERE" in preset["name"].upper()  # moves behind / in front every 10 s
        self.weave = "WEAVE" in preset["name"].upper()
        self.t = 0.0
        self.form = self.g["form"]
        self.energy, self.rage, self.cp = 100.0, 0.0, 0
        self.gcd_until = self.cast_until = self.channel_until = 0.0
        self.channel_spell = None
        self.cd = {}
        self.buffs = {}
        self.debuffs = [dict() for _ in range(self.n_targets)]  # name -> [expires, stacks]
        self.target = None
        if not any("/targetenemy" in l for l in self.p["lines"]) and not preset.get("gse"):
            self.target = 0  # the macro never targets: you click the mob yourself before pressing
        self.combat = False
        self.procs = {}  # dodge / block -> expires
        self.seq = {}    # line index -> dict(idx, last, target)
        self.casts, self.fails, self.errors = {}, {}, []
        self.finisher_cp = {}
        self.uptime = {}
        self.busy = 0.0
        self.log = []
        self.next_swing = 0.0
        self.damage = self.threat = 0.0
        self.dot_rate = {}   # debuff name -> damage per second per stack (primary target)
        self.stealth = self.g.get("form") == "cat" and not self.anywhere  # cats start from Prowl
        # (Cat Single Target starts out of Prowl, walking up: the macro casts Prowl itself)
        self.next_hit = 1.0 + pull_delay   # the mob reaches you and starts hitting
        self.swing_rage, self.hit_rage = swing_rage, hit_rage
        self.stack_cap_blocks = stack_cap_blocks  # model: a stacking debuff at max stacks cannot be recast
        self.form_pops = 0

    # -- state helpers
    def hp(self):
        return max(0.0, 1.0 - self.t / self.T)

    def dist(self):
        if self.p["group"] == "survival" and self.n_targets > 1:
            return "ranged"  # Survival AoE is played at range (Multi-Shot, Volley)
        if self.weave:
            return "melee" if int(self.t / 3) % 2 == 0 else "ranged"
        if self.anywhere and self.g.get("form") == "cat" and self.t < 3.0 and not getattr(self, "charged", False):
            return "ranged"  # Cat Single Target: the fight starts 3 s away, walking up (Prowl on the way)
        return self.g["dist"]

    def has_debuff(self, name, ti=None):
        ti = self.target if ti is None else ti
        if ti is None:
            return False
        d = self.debuffs[ti].get(name)
        return bool(d and d[0] > self.t)

    def fail(self, name, why):
        self.fails.setdefault(name, {}).setdefault(why, 0)
        self.fails[name][why] += 1
        return False

    def error(self, msg):
        if msg not in self.errors:
            self.errors.append(msg)

    # -- conditions
    def cond_ok(self, groups):
        if not groups:
            return True
        for grp in groups:
            ok = True
            for c in grp:
                if c.startswith("@"):
                    continue
                c = c.split(":")[0]  # [nochanneling:Hurricane] -> nochanneling
                if c == "noharm":
                    ok = ok and self.target is None
                elif c == "harm":
                    ok = ok and self.target is not None
                elif c == "dead":
                    ok = ok and False  # targets never die mid-fight in this model
                elif c == "nodead":
                    ok = ok and True
                elif c == "combat":
                    ok = ok and self.combat
                elif c == "nocombat":
                    ok = ok and not self.combat
                elif c == "nochanneling":
                    ok = ok and self.channel_until <= self.t
                elif c == "channeling":
                    ok = ok and self.channel_until > self.t
                elif c.startswith("form") or c.startswith("noform") or c.startswith("stance") or c.startswith("nostance"):
                    want = c.split(":", 1)[1] if ":" in c else None
                    idx = {"bear": "1", "cat": "3", "moonkin": "5"}.get(self.form, "0" if self.form is None else "1")
                    has = (idx != "0") if want is None else (idx in want.split("/"))
                    ok = ok and (has if not c.startswith("no") else not has)
                elif c == "stealth":
                    ok = ok and self.stealth
                elif c == "nostealth":
                    ok = ok and not self.stealth
                elif c == "exists":
                    ok = ok and self.target is not None
                else:
                    self.error("unknown macro condition [%s]" % c)
            if ok:
                return True
        return False

    # -- casting
    def attempt(self, name, from_seq=False):
        if name.lower() == "null":
            return False
        name = name.lstrip("!")  # "!Prowl" = do not toggle off
        if name.endswith("()"):
            name = name[:-2]  # Classic spelling for a name with brackets: "Faerie Fire (Feral)()"
        elif "(" in name:
            self.error("'%s': Classic clients read '(...)' as a spell rank, so this does not cast %s"
                       % (name, name))
            return self.fail(name, "read as a rank")
        s = S.get(name)
        if s is None:
            self.error("'%s' is not a spell the simulator knows (typo, or add it to tools/sim/spells.py)" % name)
            return self.fail(name, "unknown spell")
        t = self.t
        if getattr(self, "_sent", False):
            # an earlier line this press was sent to the server and refused: the game answers every
            # later cast of the same press with "another action is in progress"
            return self.fail(name, "press used up by a refused cast")
        if self.cast_until > t:
            return self.fail(name, "busy casting")
        gcd = s.get("gcd", True)
        if gcd and self.gcd_until > t:
            return self.fail(name, "global cooldown")
        if self.cd.get(name, 0) > t:
            if s.get("server_cd"):
                # Forever cooldown the game client does not know: the cast is sent anyway, the server
                # refuses it, and nothing after it in the macro runs on this press (4.67)
                self._sent = True
                return self.fail(name, "refused by the server (cooldown) - blocks the rest of the press")
            return self.fail(name, "on cooldown")
        if s.get("caster") and self.form in ("cat", "bear"):
            self.form_pops += 1
            self.error("'%s' is a caster spell: casting it in %s Form knocks you out of the form"
                       % (name, self.form.capitalize()))
            self.form = None
        forms = s.get("forms")
        if forms is not None and self.form not in forms:
            return self.fail(name, "wrong form/stance")
        needs = s.get("needs", set())
        harmful = name not in ("Battle Shout", "Shield Block", "Rapid Fire", "Bestial Wrath", "Blade Flurry",
                               "Seal of Command", "Seal of Righteousness", "Seal of Fury", "Holy Shield", "Divine Favor",
                               "Magma Totem", "Strength of Earth Totem", "Windfury Totem", "Fire Nova", "Prowl", "Amplify Curse",
                               "Enrage", "Sweeping Strikes", "Shifting Power", "Summon Hawk", "Slice and Dice",
                               "Hellfire", "Consecration", "Demoralizing Roar", "Demoralizing Shout",
                               "Thunder Clap", "Whirlwind", "Immolation Trap",
                               "Volley", "Hurricane", "Rain of Fire", "Flamestrike", "Arcane Explosion", "Ice Barrier", "Cone of Cold", "Blast Wave", "Blizzard")  # ground-targeted: no target needed
        if harmful and self.target is None:
            return self.fail(name, "no target")
        rng = s.get("range")
        if rng == "melee" and self.dist() != "melee":
            return self.fail(name, "out of range")
        if rng == "charge" and self.dist() == "melee":
            return self.fail(name, "too close (needs 8-25 yards)")
        if rng == "ranged" and self.dist() == "melee" and self.g["cls"] == "HUNTER":
            return self.fail(name, "too close")
        if self.anywhere:
            # alternate every 10 s; odd fights start behind, even fights start in front
            self.behind = (int(t / 10) + self.seed_n) % 2 == 1
        if os.environ.get("SIM_FRONT"):
            self.behind = False  # solo levelling: the mob faces you the whole fight
        if "behind" in needs and not self.behind:
            if os.environ.get("SIM_SERVER_BEHIND") and self.energy >= s.get("cost", 0):
                # "must be behind" checked by the server: the cast is sent, refused, press used up
                self._sent = True
            return self.fail(name, "must be behind")
        if "below20" in needs and self.hp() >= 0.2:
            return self.fail(name, "target above 20%")
        if "melee_swing" in needs and self.procs.get("queued", 0) > t:
            return self.fail(name, "already queued for the next swing")
        if "dodge" in needs and self.procs.get("dodge", 0) <= t:
            return self.fail(name, "needs a dodge")
        if "stealth" in needs and not self.stealth:
            return self.fail(name, "needs stealth (Prowl)")
        if "block" in needs and self.procs.get("block", 0) <= t:
            return self.fail(name, "needs a block/dodge/parry")
        if "seal" in needs and not any(self.buffs.get(x, 0) > t for x in
                                       ("Seal of Command", "Seal of Righteousness", "Seal of Fury")):
            return self.fail(name, "no seal active")
        if "immolate" in needs and not self.has_debuff("Immolate"):
            return self.fail(name, "needs Immolate on target")
        if "undead" in needs:
            return self.fail(name, "target is not Undead/Demon")
        if self.stack_cap_blocks and s.get("debuff") and s["debuff"][1] > 1 and self.target is not None:
            cur = self.debuffs[self.target].get(name)
            if cur and cur[0] > t and cur[1] >= s["debuff"][1]:
                return self.fail(name, "already at max stacks")
        res, cost = s.get("res"), s.get("cost", 0)
        if res == "energy" and self.energy < cost:
            return self.fail(name, "not enough Energy")
        if res == "rage" and self.rage < cost:
            return self.fail(name, "not enough Rage")
        if s.get("finisher") and self.cp < 1:
            return self.fail(name, "no combo points")
        # success
        if res == "energy":
            self.energy -= cost
        elif res == "rage":
            self.rage -= cost
        if gcd:
            self.gcd_until = t + (1.0 if self.g["res"] == "energy" else 1.5)
        if s.get("cast"):
            self.cast_until = t + s["cast"]
            self.gcd_until = max(self.gcd_until, self.cast_until)
        if self.channel_until > t and name != self.channel_spell:
            self.channel_until = t  # a new cast interrupts the channel
        if s.get("channel"):
            self.channel_until = t + s["channel"]
            self.channel_spell = name
            self.gcd_until = max(self.gcd_until, t + 1.5)
        if s.get("cd"):
            self.cd[name] = t + s["cd"]
            for other in s.get("shares", ()):  # shared cooldown (Shaman shocks)
                self.cd[other] = t + s["cd"]
        pot = POT.get(name)
        if pot:
            cp_now = self.cp if s.get("finisher") else 0
            n_hit = min(self.n_targets, s.get("aoe", 1)) if s.get("aoe") and not s.get("debuff") else 1
            dmg = (pot.get("direct", 0) + pot.get("per_cp", 0) * cp_now) * n_hit
            mult = FORM_THREAT.get(self.g.get("form"), 1.0) * pot.get("threat", 1.0)
            self.damage += dmg
            self.threat += dmg * mult + pot.get("flat", 0) * (min(self.n_targets, s.get("aoe", 1)))
            total = pot.get("dot", 0) + pot.get("dot_per_cp", 0) * cp_now
            if total and s.get("debuff"):
                self.dot_rate[name] = total / s["debuff"][0]
        if s.get("range") == "charge":
            self.charged = True  # Feral Charge: you are in melee range now
        if s.get("stealth"):
            self.stealth = True
        elif self.stealth:
            self.stealth = False
        if s.get("cp"):
            self.cp = min(5, self.cp + s["cp"])
        if s.get("finisher"):
            self.finisher_cp.setdefault(name, []).append(self.cp)
            if s.get("buff"):
                self.buffs[name] = t + 9 + 3 * self.cp
            self.cp = 0
        elif s.get("buff"):
            self.buffs[name] = t + s["buff"]
        if s.get("debuff"):
            dur, maxst = s["debuff"]
            n = s.get("aoe", 1)
            idx = [self.target] if self.target is not None else []
            if n > 1:
                idx = list(range(self.n_targets))[:n]
            for ti in idx:
                cur = self.debuffs[ti].get(name)
                st = min(maxst, (cur[1] + 1) if cur and cur[0] > t else 1)
                self.debuffs[ti][name] = [t + dur, st]
        if s.get("energy_gain"):
            self.energy = min(100, self.energy + s["energy_gain"])
        if s.get("rage_gain"):
            self.rage = min(100, self.rage + s["rage_gain"])
        if "melee_swing" in needs:
            self.procs["queued"] = max(self.next_swing, t + 0.1)  # one per swing
        if "dodge" in needs:
            self.procs["dodge"] = 0
        if "block" in needs:
            self.procs["block"] = 0
        self.casts[name] = self.casts.get(name, 0) + 1
        if harmful or name in ("Thunder Clap", "Demoralizing Roar", "Demoralizing Shout", "Whirlwind",
                               "Hellfire", "Consecration"):
            self.combat = True
        return True

    def run_line(self, i, line):
        line = line.strip()
        m = re.match(r"/(\w+)\s*(.*)$", line)
        if not m:
            return None
        cmd, rest = m.group(1).lower(), m.group(2)
        groups, body = split_conditions(rest)
        if not self.cond_ok(groups):
            if cmd == "cast" and ";" in rest:
                for clause in rest.split(";")[1:]:
                    cg, name = split_conditions(clause)
                    if self.cond_ok(cg) and name.strip():
                        return (name.strip(), self.attempt(name.strip()))
            return None
        if cmd == "targetenemy":
            alive = list(range(self.n_targets))
            if self.target is None:
                self.target = 0
            elif not groups:
                self.target = alive[(alive.index(self.target) + 1) % len(alive)]
            return None
        if cmd == "startattack":
            # Out of melee range auto attack is switched on but no swing lands, so you are not in
            # combat yet: "[nocombat] Feral Charge" after it still works (4.74).
            if self.target is not None and not (self.anywhere and self.g.get("form") == "cat"
                                                and self.dist() == "ranged"):
                self.combat = True
                self.stealth = False
            return None
        if cmd in ("petattack", "stopattack", "click"):
            return None
        if cmd == "stopmacro":
            return ("__stop__", True)
        if cmd == "cast":
            # "/cast [a] X; [b] Y": the first clause whose conditions are true is cast
            for k, clause in enumerate(rest.split(";")):
                cg, name = split_conditions(clause)
                if k == 0:
                    cg = groups  # already checked above for the first clause
                elif not self.cond_ok(cg):
                    continue
                name = name.strip()
                if name:
                    return (name, self.attempt(name))
            return None
        if cmd == "castsequence":
            reset = None
            mm = re.match(r"reset=(\S+)\s+(.*)$", body)
            if mm:
                reset, body = mm.group(1), mm.group(2)
            spells = [x.strip() for x in body.split(",") if x.strip()]
            st = self.seq.setdefault(body, dict(idx=0, last=0.0, target=self.target))
            if reset:
                parts = reset.split("/")
                if "target" in parts and st["target"] != self.target and not EVENT_RESET:
                    st["idx"] = 0
                for part in parts:
                    if part.replace(".", "").isdigit() and st["idx"] > 0 and self.t - st["last"] >= float(part):
                        st["idx"] = 0
            st["target"] = self.target
            st["reset_target"] = bool(reset) and "target" in reset.split("/")
            # As in the game: the reset=N timer starts again every time the line runs (every press),
            # not only when a spell casts, so a key pressed steadily never reaches it.
            st["last"] = self.t
            name = spells[st["idx"]]
            ok = self.attempt(name, from_seq=True)
            if ok:
                st["idx"] = (st["idx"] + 1) % len(spells)
            st.setdefault("waits", {}).setdefault(name, 0)
            if not ok:
                st["waits"][name] += 1
            return (name, ok)
        self.error("unknown slash command /%s" % cmd)
        return None

    def press_once(self):
        self._sent = False
        target_before = self.target
        did, tried = [], []
        self._why = {}
        lines = self.p["lines"]
        if self.steps:
            lines = self.keypress + self.steps[self.step_i] + self.keyrelease
            self.step_i = (self.step_i + 1) % len(self.steps)
        for i, line in enumerate(lines):
            before = {k: dict(v) for k, v in self.fails.items()}
            r = self.run_line(i, line)
            if r and r[0] == "__stop__":
                break
            if r and r[1]:
                did.append(r[0])
            elif r:
                why = [w for w, n in self.fails.get(r[0], {}).items() if n > before.get(r[0], {}).get(w, 0)]
                tried.append("%s (%s)" % (r[0], why[0] if why else "null step"))
        if EVENT_RESET and self.target != target_before:
            # As in the game's own code: the target change is an event handled after the macro has
            # run, so a castsequence on a later line of the same press still uses its old place; the
            # reset comes after it (and drops that cast's step).
            for k, st in self.seq.items():
                if st.get("reset_target"):
                    st["idx"] = 0
                st["target"] = self.target
        if self.trace:
            res = {"energy": "E%3d" % self.energy, "rage": "R%3d" % self.rage}.get(self.g["res"], "")
            self.log.append("%5.1fs %s cp%d  CAST: %-28s skipped: %s" % (self.t, res, self.cp, ", ".join(did) or "-",
                                                                   "; ".join(tried)))

    def tick(self, dt):
        t = self.t
        if self.g["res"] == "energy":
            self.energy = min(100.0, self.energy + 10 * dt)
        if self.g.get("tank") and t >= self.next_hit and self.target is not None:
            self.combat = True  # the mob you pulled reaches you and attacks: you are in combat
        if self.g["res"] == "rage" and self.combat:
            if self.g.get("tank"):
                if t >= self.next_hit:
                    attackers = min(self.n_targets, 3)
                    self.next_hit = t + 2.0 / attackers
                    self.rage = min(100.0, self.rage + self.hit_rage)
                    blk = 0.8 if self.buffs.get("Shield Block", 0) > t else 0.35
                    if self.rng.random() < blk:
                        self.procs["block"] = t + 5
            else:
                self.rage = min(100.0, self.rage + self.g.get("rage_ps", 6) * dt)
        if self.combat and t >= self.next_swing:
            self.next_swing = t + 2.5
            if self.g["res"] == "rage" and self.g.get("tank"):
                self.rage = min(100.0, self.rage + self.swing_rage)
            if self.rng.random() < 0.06:
                self.procs["dodge"] = t + 5
        if self.combat and self.target is not None:
            aa = AUTO_DPS.get(self.p["group"], 0) * dt
            self.damage += aa
            self.threat += aa * FORM_THREAT.get(self.g.get("form"), 1.0)
            for nm, rate in self.dot_rate.items():
                d = self.debuffs[self.target].get(nm)
                if d and d[0] > t:
                    tick_dmg = rate * d[1] * dt
                    self.damage += tick_dmg
                    self.threat += tick_dmg * FORM_THREAT.get(self.g.get("form"), 1.0) * POT[nm].get("threat", 1.0)
        if max(self.gcd_until, self.cast_until, self.channel_until) > t:
            self.busy += dt
            self.gap = 0.0
        elif self.procs.get("queued", 0) > t:
            self.gap = 0.0  # a next-swing ability (Maul, Heroic Strike, Cleave) is queued
        else:
            self.gap = getattr(self, "gap", 0.0) + dt
            if t >= 5:
                self.max_gap = max(getattr(self, "max_gap", 0.0), self.gap)
        for tr in self.p["track"]:
            if tr.startswith("buff:"):
                up = self.buffs.get(tr[5:], 0) > t
            else:
                up = self.target is not None and self.has_debuff(tr)
            self.uptime[tr] = self.uptime.get(tr, 0.0) + (dt if up else 0.0)

    def run(self):
        dt, nextp = 0.05, 0.0
        while self.t < self.T:
            if self.t >= nextp - 1e-9:
                self.press_once()
                nextp += self.press
            self.tick(dt)
            self.t += dt
        return self


# ---------------------------------------------------------------- report
def _plain_len(lines):
    out = []
    for ln in lines:
        ln = re.sub(r"\[(un)?learned:[^\]]+\]\s*", "", ln)
        ln = re.sub(r"([^,;|\]]+)((?:\|[^,;|]+)+)",
                    lambda m: max([m.group(1)] + m.group(2).split("|")[1:], key=len), ln)
        out.append(ln)
    return len("\n".join(out))


def macro_len(p):
    """Longest press the game gets: the plain macro, and for a GSE-style sequence every
    keypress + step (each press is its own 255-character macro)."""
    n = _plain_len(p["lines"])
    if p.get("gse"):
        n = max([n] + [_plain_len(p["gse"]["keypress"] + st + p["gse"].get("keyrelease", []))
                       for st in p["gse"]["steps"]])
    return n


def _old_macro_len(p):
    """Length of the macro the game gets: [learned:]/[unlearned:] markers removed, the longest
    alternative of "A|B" counted, lines that only exist while a spell is unlearned included."""
    out = []
    for ln in p["lines"]:
        ln = re.sub(r"\[(un)?learned:[^\]]+\]\s*", "", ln)
        ln = re.sub(r"([^,;|\]]+)((?:\|[^,;|]+)+)",
                    lambda m: max([m.group(1)] + m.group(2).split("|")[1:], key=len), ln)
        out.append(ln)
    return len("\n".join(out))


def analyse(p, seconds, press, seeds, unlearned=(), **kw):
    sims = [Sim(p, seconds, press, seed=s, unlearned=unlearned, **kw).run() for s in range(1, seeds + 1)]
    first = sims[0]
    casts, fails, unc = {}, {}, {}
    for s in sims:
        for k, v in s.casts.items():
            casts[k] = casts.get(k, 0) + v / seeds
        for k, d in s.fails.items():
            for why, n in d.items():
                fails.setdefault(k, {}).setdefault(why, 0)
                fails[k][why] += n
        for k, v in s.uptime.items():
            unc[k] = unc.get(k, 0) + v / seeds
    errors = list(first.errors)
    if macro_len(p) > 255:
        errors.insert(0, "macro is %d characters (limit 255)" % macro_len(p))
    used = set()
    used_lines = first.p["lines"] if not first.steps else first.keypress + [l for st in first.steps for l in st]
    for line in [ln.replace("()", "") for ln in used_lines]:
        m = re.match(r"/(castsequence|cast)\b\s*(.*)$", line.strip())
        if not m:
            continue
        _, body = split_conditions(m.group(2))
        body = re.sub(r"^reset=\S+\s+", "", body)
        for x in body.split(","):
            x = x.strip()
            if x and x.lower() != "null":
                used.add(x)
    warnings = []
    for name in sorted(used):
        if casts.get(name, 0) == 0 and name in S:
            why = fails.get(name, {})
            top = max(why, key=why.get) if why else "never reached (an earlier line always used the press)"
            permanent = top in PERMANENT
            warnings.append("%s never cast: %s%s" % (name, top, " (can never work in this setup)" if permanent else ""))
    fin = {}
    for s in sims:
        for k, v in s.finisher_cp.items():
            fin.setdefault(k, []).extend(v)
    busy = sum(s.busy for s in sims) / seeds / seconds * 100
    dps = sum(s.damage for s in sims) / seeds / seconds
    tps = sum(s.threat for s in sims) / seeds / seconds
    return dict(p=p, dps=dps, tps=tps, casts=casts, uptime={k: v / seconds * 100 for k, v in unc.items()}, errors=errors,
                warnings=warnings, fin=fin, busy=busy, sim=first)


def fmt(a, seconds):
    p = a["p"]
    out = ["### %s" % p["name"],
           "%s, %s, %d characters. %s" % (p["group"], p["profile"] or "-", macro_len(p),
                                          "**%d error(s)**" % len(a["errors"]) if a["errors"] else "no errors")]
    for e in a["errors"]:
        out.append("- ERROR: " + e)
    for w in a["warnings"]:
        out.append("- warning: " + w)
    per_min = ", ".join("%s %.1f" % (k, v * 60 / seconds) for k, v in sorted(a["casts"].items(), key=lambda kv: -kv[1]))
    out.append("- casts per minute: " + (per_min or "nothing cast"))
    out.append("- busy (global cooldown / casting / channelling): %.0f%%" % a["busy"])
    if a.get("dps"):
        out.append("- rough estimate (druid only, for comparing rotations): %.0f damage/s, %.0f threat/s"
                   % (a["dps"], a["tps"]))
    if a["uptime"]:
        out.append("- uptime: " + ", ".join("%s %.0f%%" % (k, v) for k, v in a["uptime"].items()))
    for k, v in a["fin"].items():
        if v:
            hist = {}
            for c in v:
                hist[c] = hist.get(c, 0) + 1
            out.append("- %s combo points: %s" % (k, ", ".join("%d cp x%d" % (c, n) for c, n in sorted(hist.items()))))
    return "\n".join(out)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--only", help="only rotations whose name contains this (case-insensitive)")
    ap.add_argument("--seconds", type=float, default=60)
    ap.add_argument("--press", type=float, default=0.3, help="seconds between presses (default 0.3)")
    ap.add_argument("--seeds", type=int, default=5, help="fights per rotation (random dodges/blocks)")
    ap.add_argument("--trace", action="store_true", help="print a press-by-press log")
    ap.add_argument("--unlearned", default="", help='comma-separated spells this character has not learned, '
                    'e.g. "Primal Bite,Enrage" (the addon leaves them out, and so does the simulation)')
    ap.add_argument("--pull-delay", type=float, default=0.0, help="seconds before the mob starts hitting you")
    ap.add_argument("--swing-rage", type=float, default=5, help="Rage from each of your own swings (tanks)")
    ap.add_argument("--hit-rage", type=float, default=6, help="Rage from each hit you take (tanks)")
    ap.add_argument("--stack-cap-blocks", action="store_true",
                    help="model a client where a stacking debuff (Lacerate, Sunder) cannot be recast at max stacks")
    ap.add_argument("--strict", action="store_true", help="exit 1 if any rotation has an ERROR or a spell that never casts")
    ap.add_argument("--report", default=os.path.join(os.path.dirname(os.path.abspath(__file__)), "REPORT.md"))
    a = ap.parse_args()
    presets = load_presets()
    if a.only:
        presets = [p for p in presets if a.only.lower() in p["name"].lower()]
    if not presets:
        print("no rotations match")
        return 1
    unl = [x.strip() for x in a.unlearned.split(",") if x.strip()]
    kw = dict(pull_delay=a.pull_delay, swing_rage=a.swing_rage, hit_rage=a.hit_rage,
              stack_cap_blocks=a.stack_cap_blocks)
    results = [analyse(p, a.seconds, a.press, a.seeds, unl, **kw) for p in presets]
    total_err = sum(len(r["errors"]) for r in results)
    total_warn = sum(len(r["warnings"]) for r in results)
    lines = ["# Forever Rotations simulation", "",
             "%d rotations, %.0f s fights, a press every %.2f s, %d fights each. %d error(s), %d warning(s)."
             % (len(results), a.seconds, a.press, a.seeds, total_err, total_warn), "",
             "Spell numbers are Classic approximations (tools/sim/spells.py), not confirmed Forever values.", ""]
    for r in results:
        lines += [fmt(r, a.seconds), ""]
        if a.trace:
            s = Sim(r["p"], a.seconds, a.press, seed=1, trace=True, unlearned=unl, pull_delay=a.pull_delay,
                    swing_rage=a.swing_rage, hit_rage=a.hit_rage, stack_cap_blocks=a.stack_cap_blocks).run()
            lines += ["```"] + s.log + ["```", ""]
    text = "\n".join(lines)
    if not a.only and not unl:
        with open(a.report, "w", encoding="utf-8") as f:
            f.write(text + "\n")
    print(text)
    # --strict also fails on a spell that never casts (a dead line), unless it can never work in
    # this test setup or is listed in RARE_OK with the reason. This would have caught the 4.51 Bear
    # STEPS bug (Maul before the step spent all the Rage: Lacerate / Swipe never cast).
    dead = [(r["p"]["name"], w) for r in results for w in r["warnings"]
            if "never cast" in w and "can never work in this setup" not in w
            and (r["p"]["name"], w.split(" never cast")[0]) not in RARE_OK]
    if a.strict and dead and not unl:
        print("\nSTRICT: spells that never cast (dead lines):")
        for n, w in dead:
            print("  %s: %s" % (n, w))
    return 1 if (a.strict and (total_err or (dead and not unl))) else 0


# Spells that are last in a long priority list and only cast in situations the 60 s test fight
# does not have. Reviewed in the 4.52 audit.
RARE_OK = {
    # Rage arrives in chunks from hits in the game; the test fight gives a steady trickle, and
    # Sunder (15) spends it before Thunder Clap / Shield Slam (20) can be afforded. Guide order kept.
    ("Warrior - Protection ST", "Shield Slam"), ("Warrior - Protection ST", "Thunder Clap"),
    # Exorcism is the last filler (guide: "fill in gaps ... against Demon or Undead").
    ("Paladin - Shockadin", "Exorcism"), ("Paladin - Protection ST", "Exorcism"),
    ("Paladin - Protection AOE", "Exorcism"), ("Paladin - Shockadin AOE", "Exorcism"),
}


if __name__ == "__main__":
    sys.exit(main())
