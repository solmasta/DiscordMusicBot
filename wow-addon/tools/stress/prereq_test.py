"""Simulated test (0.9.67): a pickup route asked for "The Atal'ai Exile" at Fel'zerul, but it is
only offered after "Pool of Tears" is turned in. Mock client only."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt

ok = True
T = tt.Team(["Alice"], levels={"Alice": 42}); check = T.check
L = T.clients["Alice"][0]
L.execute("""MOCK.questLog = { { title = "Pool of Tears", level = 43, questID = 1424, objectives = { { text = "Atal'ai Artifact: 0/10", done = false } } } }
MOCK.player.map, MOCK.player.x, MOCK.player.y = 1435, 0.479, 0.548""")   # at Fel'zerul, Stonard
ROUTE = """{ { map = 1435, x = 0.479, y = 0.548, stage = 1, key = "The Atal'ai Exile", title = "pickup: The Atal'ai Exile" },
             { map = 1435, x = 0.479, y = 0.548, stage = 1, key = "The Temple of Atal'Hakkar", title = "pickup: The Temple of Atal'Hakkar" },
             { map = 1435, x = 0.30, y = 0.30, stage = 1, key = "Lack of Surplus", title = "pickup: Lack of Surplus" } }"""
L.execute("MOCK.prints = {}; FQ_SetMirroredRoute(%s, 1); FQ_CheckProgress()" % ROUTE)
cur = L.execute("local r, i = FQ_RouteSnapshot() return FQ_DBView().route[i].key")
out = L.execute("return table.concat(MOCK.prints, ' / ')")
check(cur == "Lack of Surplus", "locked pickups are skipped: now on %s" % cur)
check("Atal'ai" not in out and "Skipped" not in out, "nothing is said about quests you can't pick up yet: %r" % out[:120])
keys = L.execute("local o = {} for _, s in ipairs(FQ_DBView().route) do o[#o+1] = s.key end return table.concat(o, '|')")
check("The Atal'ai Exile" not in keys and "The Temple of Atal'Hakkar" not in keys, "and they're not in the route, so not in Coming up either (%s)" % keys)
check(L.execute("return FQ_QuestLocked(\"The Atal'ai Exile\")") == "Pool of Tears", "The Atal'ai Exile needs Pool of Tears")
# suggestions for the area leave locked quests out
names = L.execute("FQ_DBView().inclGroup = true; local o = {} for _, q in ipairs(FQ_OwnAvailable('Swamp of Sorrows', 42) or {}) do o[#o+1] = q.name end return table.concat(o, '|')") or ""
check("The Atal'ai Exile" not in names and "Pool of Tears" in names, "area suggestions leave out quests that aren't offered yet")
# turn in Pool of Tears at Fel'zerul: the Exile comes back, as the next step (you're standing there)
L.execute("MOCK.player.x, MOCK.player.y = 0.479, 0.548; MOCK.prints = {}")
L.execute("table.remove(MOCK.questLog, 1); MOCK.event('QUEST_TURNED_IN', 1424, 0, 0); MOCK.event('QUEST_LOG_UPDATE'); FQ_CheckProgress()")
cur = L.execute("local r, i = FQ_RouteSnapshot() return FQ_DBView().route[i].key")
out = L.execute("return table.concat(MOCK.prints, ' / ')")
check(cur == "The Atal'ai Exile", "after turning in Pool of Tears, The Atal'ai Exile is the next step (%s)" % cur)
check("Now offered to you: 'The Atal'ai Exile'" in out, "it says so: %s" % out[:100])
check(L.execute("local o = {} for _, s in ipairs(FQ_DBView().route.locked or {}) do o[#o+1] = s.key end return table.concat(o, '|')") == "The Temple of Atal'Hakkar",
      "The Temple of Atal'Hakkar is still waiting for its own prerequisite")
# a quest you already have is never 'locked'
L.execute("table.insert(MOCK.questLog, { title = 'The Temple of Atal\\'Hakkar', level = 50, questID = 1445, objectives = {} })")
check(L.execute("return FQ_QuestLocked(\"The Temple of Atal'Hakkar\")") is None, "a quest in your log is never treated as locked")
T.finish(exit=False); ok = ok and T.ok
print("ALL PASS" if ok else "SOME FAILED")
sys.exit(0 if ok else 1)
