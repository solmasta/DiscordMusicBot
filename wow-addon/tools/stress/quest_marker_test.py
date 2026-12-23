"""Simulated test (0.9.73): "do" steps for quests without quest data use the quest's marker on
your zone map (the shaded objective area), not the game's travel waypoint. Mock client only."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt
T = tt.Team(["Alice"], levels={"Alice": 41}); check = T.check
L, G = T.clients["Alice"]
m = L.execute("return MOCK.player.map")
L.execute("""MOCK.player.x, MOCK.player.y = 0.806, 0.478
MOCK.questLog = { { title = "A Boar's Delight", level = 41, questID = 94734, objectives = {
    { text = "Sweetberry: 0/8", done = false }, { text = "Riverweed: 0/12", done = false } } } }
C_QuestLog.GetNextWaypoint = function(id) if id == 94734 then return %d, 0.80, 0.38 end end      -- a travel hint, north
C_QuestLog.GetQuestsOnMap = function(map) if map == %d then return { { questID = 94734, x = 0.52, y = 0.55 } } end return {} end  -- the marker, west
""" % (m, m))
check(L.execute("local mm, x, y = FQ_GameQuestPos(94734) return x") == 0.52, "the quest's map marker comes first")
# an older route holding the wrong (north) spot follows the marker
L.execute('FQ_SetMirroredRoute({ { map = %d, x = 0.80, y = 0.38, stage = 2, key = "A Boar\'s Delight", title = "do: A Boar\'s Delight", src = "the game\'s quest marker" } }, 1)' % m)
G.MOCK.advance(5)
st = L.execute("local r, i = FQ_RouteSnapshot() local s = r[i] return s.x .. ',' .. s.y")
check(st == "0.52,0.55", "a stale spot in your route follows the quest's map marker within seconds (%s)" % st)
# no marker on this map: the waypoint is still used
L.execute("C_QuestLog.GetQuestsOnMap = function() return {} end")
check(L.execute("local mm, x, y = FQ_GameQuestPos(94734) return x") == 0.80, "with no marker on the map, the game's waypoint is used")
T.finish(exit=False)
print("ALL PASS" if T.ok else "SOME FAILED"); sys.exit(0 if T.ok else 1)
