#!/usr/bin/env python3
"""Load the REAL addon into a stand-in WoW API (wowmock.lua) and drive it like a player, for every
class, at level 60 and while levelling: login events, minimap button, the window, every rotation row,
pressing each rotation's macro on an action slot and on its own slot, key binding and Clear,
cast-on-key-down off/on, learning a spell, every slash command, window buttons, combat.
Fails on any Lua error or failed check. Needs the 'lupa' package (pip install lupa).

  python3 tools/wowtest/run.py            # all classes
  python3 tools/wowtest/run.py DRUID -v   # one class, show notes and printed chat
"""
import os
import re
import sys

import lupa.lua51 as lupa

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get("FR_ROOT") or os.path.dirname(os.path.dirname(HERE))
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(HERE)), "tools", "sim"))
from allclasses import LEVELLING  # noqa: E402

CLASSES = ["DRUID", "ROGUE", "HUNTER", "WARRIOR", "PALADIN", "WARLOCK", "SHAMAN", "MAGE", "PRIEST", "DEATHKNIGHT"]
GROUP_CLASS = {"cat": "DRUID", "bear": "DRUID", "balance": "DRUID", "rogue": "ROGUE", "assassination": "ROGUE",
               "hunter": "HUNTER", "beastmastery": "HUNTER", "survival": "HUNTER", "protwarrior": "WARRIOR",
               "fury": "WARRIOR", "arms": "WARRIOR", "retribution": "PALADIN", "shockadin": "PALADIN",
               "protpaladin": "PALADIN", "affliction": "WARLOCK", "demonology": "WARLOCK",
               "destruction": "WARLOCK", "enhancement": "SHAMAN", "arcane": "MAGE", "frost": "MAGE", "fire": "MAGE", "shadow": "PRIEST"}


def version():
    toc = open(os.path.join(ROOT, "ForeverRotations", "ForeverRotations.toc")).read()
    return re.search(r"## Version: (\S+)", toc).group(1)


def run(cls, profile):
    lua = lupa.LuaRuntime(unpack_returned_tuples=True)
    lua.execute(open(os.path.join(HERE, "wowmock.lua")).read())
    lev = sorted({s.replace("()", "") for g, c in GROUP_CLASS.items() if c == cls for s in LEVELLING.get(g, [])})
    args = lua.table_from({"root": ROOT, "class": cls, "profile": profile, "version": version(),
                           "levelling": lua.table_from(lev)})
    lua.globals().ARGS = args
    res = lua.execute(open(os.path.join(HERE, "test.lua")).read())
    mock = lua.globals().MOCK
    errors = list(mock.errors.values())
    fails = list(res.fails.values()) if res else []
    notes = list(res.notes.values()) if res else []
    prints = list(mock.prints.values())
    return errors, fails, notes, prints


def main():
    verbose = "-v" in sys.argv
    only = [a for a in sys.argv[1:] if not a.startswith("-")]
    total = 0
    for cls in (only or CLASSES):
        for profile in ("max", "levelling"):
            errors, fails, notes, prints = run(cls, profile)
            bad = len(errors) + len(fails)
            total += bad
            print("%-8s %-9s %s" % (cls, profile, "OK" if not bad else "%d problem(s)" % bad))
            for e in errors:
                print("   LUA ERROR: " + e.strip().replace("\n", "\n      "))
            for f in fails[:25]:
                print("   FAIL: " + f)
            if len(fails) > 25:
                print("   ... and %d more" % (len(fails) - 25))
            if verbose:
                for n in notes:
                    print("   note: " + n)
                for p in prints[-40:]:
                    print("   chat: " + re.sub(r"\|c[0-9a-fA-F]{8}|\|r", "", p))
    print("\n%s" % ("ALL OK" if not total else "%d problem(s)" % total))
    return 1 if total else 0


if __name__ == "__main__":
    sys.exit(main())
