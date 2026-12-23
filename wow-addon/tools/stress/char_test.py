#!/usr/bin/env python3
"""Two characters on one account: each keeps its own area, guide and finished quests;
settings are shared."""
import os, sys, importlib.util
HERE = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("tt", os.path.join(HERE, "team_harness.py"))
tt = importlib.util.module_from_spec(spec); spec.loader.exec_module(tt)
T = tt.Team(["Alice", "Bob"]); check = T.check
L = lambda n, c: T.clients[n][0].execute(c.replace("db.", "FQ_DBView()."))

# An old (0.9.57) saved file: progress at the top level
T.logout("Alice"); T.logout("Bob")
old = 'QUESTrightDB = { area = "The Barrens", done = { ["Old Quest"] = true }, arrive = 12, seenWizard = true }'
T.saved["Alice"] = old
T.login("Alice", False)
check(L("Alice", "return db.area") == "The Barrens", "first character after the update keeps the old area")
L("Alice", 'FQ_StartGuideByName("Horde leveling path 1-60")')
L("Alice", 'local d = FQ_DBView(); d.arrive = 15')
T.logout("Alice")
T.saved["Bob"] = T.saved["Alice"]           # same account file
T.login("Bob", False)
check(L("Bob", "return db.area") is None, "Bob (second character) doesn't get Alice's area: %s" % L("Bob", "return db.area"))
check(L("Bob", "return db.activeGuide and db.activeGuide.name") is None, "Bob doesn't get Alice's guide")
check(not L("Bob", 'return db.done["Old Quest"]'), "Bob doesn't get Alice's finished quests")
check(L("Bob", "return db.arrive") == 15, "settings are shared (arrival distance)")
T.slash("Bob", "area Durotar")
T.logout("Bob")
T.saved["Alice"] = T.saved["Bob"]
T.login("Alice", False)
check(L("Alice", "return db.activeGuide and db.activeGuide.name") == "Horde leveling path 1-60", "back on Alice: her guide is still there")
check(L("Alice", 'return db.done["Old Quest"]') == True, "back on Alice: her finished quests are still there")
check(L("Alice", "return db.area") != "Durotar", "back on Alice: Bob's area didn't leak to her (%s)" % L("Alice", "return db.area"))
T.finish()
