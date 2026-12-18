"""Simulated test (0.9.66): the guide kept falling back to "How it works / Choose where to quest"
with the arrow on an old "Map pin" when an objective was done. The game repeats "map pin changed"
and "tracked quest changed" for many reasons; each one threw the route away. Mock client only."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt

def run():
    T = tt.Team(["Alice"]); check = T.check
    L = T.clients["Alice"][0]
    Q1, Q2 = "Vanquish the Betrayers", "A Solvent Spirit"
    L.execute("""MOCK.questLog = {
      { title = "%s", level = 7, questID = 784, objectives = { { text = "Kul Tiras Sailor slain: 2/10", done = false } } },
      { title = "%s", level = 7, questID = 818, objectives = { { text = "Crawler Mucus: 0/8", done = false } } } }""" % (Q1, Q2))
    ROUTE = """{ { map = 1411, x = 0.61, y = 0.588, stage = 2, key = "%s" }, { map = 1411, x = 0.652, y = 0.498, stage = 2, key = "%s" },
                 { map = 1411, x = 0.52, y = 0.435, stage = 3, key = "%s" } }""" % (Q1, Q2, Q1)
    # an old map pin, and the game's tracked quest
    L.execute("""MOCK.pin = { uiMapID = 1435, position = { x = 0.45, y = 0.55 } }
        C_Map.HasUserWaypoint = function() return MOCK.pin ~= nil end
        C_Map.GetUserWaypoint = function() return MOCK.pin end
        C_SuperTrack = { GetSuperTrackedQuestID = function() return MOCK.tracked or 0 end }
        MOCK.tracked = 818""")
    L.execute("MOCK.event('USER_WAYPOINT_UPDATED'); MOCK.event('SUPER_TRACKING_CHANGED')")   # pin from before
    L.execute("FQ_SetMirroredRoute(%s, 1); FQ_OpenGuide(); MOCK.advance(2)" % ROUTE)
    def idx(): return L.execute("local r, i = FQ_RouteSnapshot() return i")
    check(idx() == 1, "route running at step 1")
    # objective progress: the game fires these again (same pin, same tracked quest)
    for n in range(3, 6):
        L.execute("MOCK.questLog[1].objectives[1].text = 'Kul Tiras Sailor slain: %d/10'" % n)
        L.execute("MOCK.event('QUEST_LOG_UPDATE'); MOCK.event('USER_WAYPOINT_UPDATED'); MOCK.event('SUPER_TRACKING_CHANGED'); MOCK.advance(1)")
    check(idx() == 1, "objective progress (pin and tracking events repeated): the route stays (step %s)" % idx())
    arrow = L.execute("return ForeverQuestingArrow.title:GetText()")
    check("Map pin" not in str(arrow), "the arrow stays on the step, not the old map pin (%s)" % arrow)
    L.execute("MOCK.tracked = 784; MOCK.event('SUPER_TRACKING_CHANGED'); MOCK.advance(1)")
    check(idx() == 1, "the game tracking another quest doesn't throw the route away")
    # a NEW pin: go there, route waiting
    L.execute("MOCK.pin = { uiMapID = 1411, position = { x = 0.30, y = 0.30 } }; MOCK.event('USER_WAYPOINT_UPDATED'); FQ_GuideRefresh()")
    et = L.execute("return ForeverQuestingGuide.emptyText:GetText()") or ""
    back = L.execute("for _, c in ipairs(MOCK.frames) do if c.GetText and c:GetText() == 'Back to my route' and c:IsShown() then return 1 end end")
    check("map pin" in et and back, "placing a new pin heads there with Back to my route: %r" % et[:60])
    L.execute("MOCK.event('USER_WAYPOINT_UPDATED'); MOCK.advance(1)")
    L.execute("MOCK.pin = nil; MOCK.event('USER_WAYPOINT_UPDATED'); MOCK.advance(1)")
    check(idx() == 1, "removing the pin puts you back on your route (step %s)" % idx())
    # arriving at a new pin also brings the route back
    L.execute("MOCK.pin = { uiMapID = 1411, position = { x = 0.31, y = 0.31 } }; MOCK.event('USER_WAYPOINT_UPDATED')")
    L.execute("MOCK.player.map, MOCK.player.x, MOCK.player.y = 1411, 0.31, 0.31; MOCK.advance(1)")
    check(idx() == 1, "arriving at the pin puts you back on your route (step %s)" % idx())
    T.finish(exit=False)
    return T.ok

ok = run()
print("ALL PASS" if ok else "SOME FAILED")
sys.exit(0 if ok else 1)
