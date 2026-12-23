"""Simulated test (0.9.63): arrow to objective spots, clicking a quest in the quest log,
session summary. Mock client only, not the real game."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt

ok = True
T = tt.Team(["Alice", "Bob"]); check = T.check
A = T.clients["Alice"][0]
Q1, Q2, Q3 = "Vanquish the Betrayers", "A Solvent Spirit", "Thwarting Kolkar Aggression"
A.execute("""MOCK.questLog = {
  { title = "%s", level = 7, questID = 784, objectives = {
      { text = "Kul Tiras Sailor slain: 2/10", done = false }, { text = "Kul Tiras Marine slain: 0/8", done = false },
      { text = "Lieutenant Benedict slain: 0/1", done = false } } },
  { title = "%s", level = 7, questID = 818, objectives = { { text = "Intact Makrura Eye: 1/4", done = false }, { text = "Crawler Mucus: 0/8", done = false } } },
  { title = "%s", level = 8, questID = 786, complete = true, objectives = {} } }""" % (Q1, Q2, Q3))
ROUTE = """{ { map = 1411, x = 0.61, y = 0.588, stage = 2, key = "%s" }, { map = 1411, x = 0.652, y = 0.498, stage = 2, key = "%s" },
             { map = 1411, x = 0.52, y = 0.435, stage = 3, key = "%s" }, { map = 1411, x = 0.559, y = 0.744, stage = 3, key = "%s" } }""" % (Q1, Q2, Q1, Q2)
A.execute("MOCK.player.x, MOCK.player.y = 0.57, 0.53")   # standing in the camp, by a sailor spot (57.1, 53.1)
A.execute("FQ_SetMirroredRoute(%s, 1); FQ_OpenGuide(); MOCK.advance(3)" % ROUTE)

# ---- 1. arrow to objective spots ----
def spot():
    A.execute("MOCK.advance(2.1)")
    r = A.execute("local s = FQ_ObjectiveTarget(FQ_DBView().route[1]) if s then return s.title .. '@' .. s.x .. ',' .. s.y end")
    return r
s1 = spot()
print("   first spot:", s1)
check(s1 and (s1.startswith("Kul Tiras Sailor") or s1.startswith("Kul Tiras Marine")), "'do' step: arrow goes to the nearest mob spot (%s)" % s1)
arrow_title = A.execute("return ForeverQuestingArrow.title:GetText()")
check("(nearest spot)" in str(arrow_title), "arrow says it's the nearest spot: %s" % arrow_title)
A.execute("FQ_GuideRefresh()")
sub = A.execute("return ForeverQuestingGuide.sub:GetText()")
check("to the nearest" in str(sub) and "spot" in str(sub), "guide shows the distance to the nearest spot: %s" % sub)
# walk onto it: the arrow stays there while you work the camp...
x, y = s1.split("@")[1].split(",")
A.execute("MOCK.player.x, MOCK.player.y = %s, %s" % (x, y))
s2 = spot()
check(s2 == s1, "reached that spot: the arrow stays there (%s)" % s2)
here = A.execute("return ForeverQuestingArrow.dist:GetText()")
check("You're here" in str(here), "and says you're there: %s" % here)
A.execute("MOCK.player.x = MOCK.player.x + 0.008")          # 40 yards off, after another sailor
check(spot() == s1, "still the same spot a few steps away")
A.execute("MOCK.advance(60); MOCK.questLog[1].objectives[1].text = 'Kul Tiras Sailor slain: 5/10'"); spot(); A.execute("MOCK.advance(60)")
check(spot() == s1, "and while you make progress there")
A.execute("MOCK.advance(95)")
s2 = spot()
check(s2 and s2 != s1, "nothing for a minute and a half: on to the next one (%s)" % s2)
# a name that's part of another name (Plaguehound / Plaguehound Runt): the finished one is left alone
A.execute("QS0 = MOCK.questLog; MOCK.questLog = { { title = 'Demon Dogs', level = 55, questID = 5542, objectives = { { text = 'Plaguehound Runt slain: 0/20' }, { text = 'Plaguehound slain: 10/10', done = true }, { text = 'Frenzied Plaguehound slain: 0/5' } } } }")
dogs = A.execute("local o = {} for _, l in ipairs(FQ_WhereLines('Demon Dogs')) do o[#o + 1] = l:match('^(.-) %-') end return table.concat(o, ', ')")
check(dogs == "Plaguehound Runt, Frenzied Plaguehound", "a finished mob whose name is part of another's isn't looked for any more (%s)" % dogs)
A.execute("MOCK.questLog = QS0")
# finish the sailors and marines: only the lieutenant is left
A.execute("for i = 1, 2 do MOCK.questLog[1].objectives[i].done = true end")
s3 = spot()
check(s3 and s3.startswith("Lieutenant Benedict"), "finished objectives are skipped: now %s" % s3)
A.execute("FQ_DBView().objectiveSpots = false")
check(spot() is None, "setting off: no objective spots")
A.execute("FQ_DBView().objectiveSpots = true")
A.execute("MOCK.player.x, MOCK.player.y = 0.60, 0.50")
step2 = A.execute("FQ_SetRouteIndex(2); MOCK.advance(2.1); local s = FQ_ObjectiveTarget(FQ_DBView().route[2]) return s and s.title")
check(step2 in ("Intact Makrura Eye", "Crawler Mucus"), "item objectives point at where they drop (%s)" % step2)
check(A.execute("return FQ_ObjectiveTarget(FQ_DBView().route[3])") is None, "turn-in steps don't use objective spots")

# ---- 2. clicking a quest in the quest log ----
A.execute("FQ_SetRouteIndex(1)")
def click(idx, mod=False):
    A.execute("MOCK.shift = %s; QuestLogTitleButton_OnClick({ index = %d }, 'LeftButton'); MOCK.shift = false" % ("true" if mod else "false", idx))
click(2)
check(A.execute("local r, i = FQ_RouteSnapshot() return i") == 2, "clicking '%s' (in the route) moves the guide to its step" % Q2)
click(1, mod=True)
check(A.execute("local r, i = FQ_RouteSnapshot() return i") == 2, "Shift-click keeps its usual job (guide doesn't move)")
click(3)
act = A.execute("local a = FQ_DBView() return nil")
pq = A.execute("local p = FQ_PointedQuest() return p and (p.title .. '|' .. p.what)")
check(pq == Q3 + "|turn-in", "clicking a finished quest that isn't in the route points at its turn-in (%s)" % pq)
A.execute("FQ_GuideRefresh()")
et = A.execute("return ForeverQuestingGuide.emptyText:GetText()") or ""
b1 = A.execute("for _, c in ipairs(MOCK.frames) do if c.GetText and c:GetText() == 'Back to my route' and c:IsShown() then return 1 end end")
check("Pointing at" in et and b1, "guide says it's pointing at that quest, with Back to my route: %r" % et[:80])
A.execute("for _, c in ipairs(MOCK.frames) do if c.GetText and c:GetText() == 'Back to my route' and c:IsShown() then c.__scripts.OnClick(c) break end end")
check(A.execute("local r, i = FQ_RouteSnapshot() return i") == 2, "Back to my route returns to the step you were on")
A.execute("FQ_DBView().logClick = false"); click(1)
check(A.execute("local r, i = FQ_RouteSnapshot() return i") == 2, "setting off: clicks don't move the guide")
A.execute("FQ_DBView().logClick = true")
T.slash("Alice", "point solvent")
check(A.execute("local r, i = FQ_RouteSnapshot() return i") == 2, "/fq point <quest> works too")
# a follower doesn't leave the leader's route
B = T.clients["Bob"][0]
B.execute("MOCK.questLog = { { title = '%s', level = 7, questID = 784, objectives = {} }, { title = '%s', level = 7, questID = 818, objectives = {} } }" % (Q1, Q2))
T.set_party(["Alice", "Bob"], "Alice"); T.pump(25)
bi = B.execute("local r, i = FQ_RouteSnapshot() return i")
B.execute("MOCK.selected = 0; QuestLogTitleButton_OnClick({ index = 1 }, 'LeftButton')")
check(B.execute("local r, i = FQ_RouteSnapshot() return i") == bi and bi == 2, "following the leader: a click doesn't take you off the leader's step")

# ---- 3. session summary ----
A.execute("MOCK.event('QUEST_ACCEPTED', 1, 784); MOCK.event('QUEST_TURNED_IN', 786, 1250, 375); MOCK.event('QUEST_TURNED_IN', 784, 900, 0)")
A.execute("MOCK.prints = {}")
T.slash("Alice", "summary")
out = A.execute("return table.concat(MOCK.prints, '\\n')")
print("   " + out.replace("\n", "\n   "))
check("2 quests turned in" in out and "1 accepted" in out and "2150 XP" in out and "3s 75c" in out, "/fq summary counts quests, XP and money")
check(Q3 in out and Q1 in out, "/fq summary lists the quests turned in")
A.execute("MOCK.event('PLAYER_LOGOUT')")
T.relog("Alice")
A = T.clients["Alice"][0]
A.execute("MOCK.event('PLAYER_ENTERING_WORLD', true, false); MOCK.prints = {}; MOCK.advance(8)")
out = A.execute("return table.concat(MOCK.prints, '\\n')")
check("Last session" in out and "2 quests turned in" in out, "next login: one line about last session")
T.relog("Bob")
B = T.clients["Bob"][0]
B.execute("MOCK.event('PLAYER_ENTERING_WORLD', true, false); MOCK.prints = {}; MOCK.advance(8)")
check("Last session" not in B.execute("return table.concat(MOCK.prints, '\\n')"), "it's per character: Bob doesn't get Alice's")

T.pump(3)
T.finish(exit=False); ok = ok and T.ok
print("ALL PASS" if ok else "SOME FAILED")
sys.exit(0 if ok else 1)
