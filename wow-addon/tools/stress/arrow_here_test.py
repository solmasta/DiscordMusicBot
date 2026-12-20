"""Simulated test (0.9.68): arrow up close, learned exact NPC spots, smooth swings, and
the duplicate "Quest giver" line. Mock client only."""
import os, sys, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt
T = tt.Team(["Alice"], levels={"Alice": 40}); check = T.check
L, G = T.clients["Alice"]
L.execute("""
    local TOP, LEFT, W, H = 5000, 3000, 2000, 1000
    C_Map.GetWorldPosFromMapPos = function(map, pos)
        if not pos then return nil end
        return 1, CreateVector2D(TOP - pos.y * H, LEFT - pos.x * W)
    end
    C_Map.GetBestMapForUnit = function() return MOCK.player.map end
    MOCK.player.x, MOCK.player.y, MOCK.player.facing = 0.5, 0.5, 0
    LASTROT = nil
    ForeverQuestingArrow.tex.SetRotation = function(self, a) LASTROT = a end
""")
m = L.execute("return MOCK.player.map")
def route(x, y, stage=1, key="Stinky's Escape", npc='"Stinky" Ignatz'):
    L.execute('FQ_SetMirroredRoute({ { map = %d, x = %f, y = %f, stage = %d, key = %s, title = "pickup: x", npc = %s } }, 1)'
              % (m, x, y, stage, '"%s"' % key.replace('"', '\\"'), '"%s"' % npc.replace('"', '\\"')))
def tick(n=2):
    for _ in range(n): G.MOCK.advance(0.05)
dist = lambda: L.execute("return ForeverQuestingArrow.dist:GetText()")
# 1. far away: normal arrow and distance
route(0.6, 0.5); tick()
check(dist().endswith("yd"), "far away the arrow shows a distance (%s)" % dist())
# 2. standing at the quest giver: no spinning, it says you're there
G.MOCK.player.x = 0.6 - 3 / 2000; tick()
check(dist() == 'You\'re here: talk to "Stinky" Ignatz', "at the NPC: %s" % dist())
rot = L.execute("return LASTROT")
check(rot is not None and abs(rot) < 1e-6, "and the arrow points straight up instead of spinning")
# small step back out: stays 'here' (no flicker at the edge)
G.MOCK.player.x = 0.6 - 16 / 2000; tick()
check(dist().startswith("You're here"), "a step back out doesn't flicker (%s)" % dist())
G.MOCK.player.x = 0.6 - 60 / 2000; tick()
check(dist().endswith("yd"), "walking away shows the distance again (%s)" % dist())
# 3. turn-in step text
route(0.6, 0.5, stage=3, npc="Morgan Stern"); G.MOCK.player.x = 0.6; tick()
check(dist() == "You're here: turn in to Morgan Stern", "turn-in: %s" % dist())
# 4. learned exact spot: you picked it up 40 yards east of the data's point
G.MOCK.player.x = 0.5
L.execute("FQ_DBView().learned[\"Stinky's Escape\"] = { spots = {}, pickup = { map = %d, x = %f, y = 0.5, npc = '\"Stinky\" Ignatz' } }" % (m, 0.6 + 40 / 2000))
route(0.6, 0.5); tick()
check(dist() == "240 yd", "the arrow uses where you really talked to the NPC (%s, data spot is 200 yd)" % dist())
# but not a learned spot far from the data's one (another NPC with the same quest name)
L.execute("FQ_DBView().learned[\"Stinky's Escape\"].pickup.x = 0.9")
route(0.6, 0.5); tick()
check(dist() == "200 yd", "a learned spot far from the data's is ignored (%s)" % dist())
# 5. smooth swing: same step, target jumps 90 degrees (e.g. next objective spot) -> turns over a moment
L.execute("LASTROT = nil")
route(0.5, 0.4, key="Plain"); tick()     # due north
r0 = L.execute("return LASTROT")
L.execute("FQ_DBView().route[1].x, FQ_DBView().route[1].y = 0.55, 0.5")   # now due east, same step
G.MOCK.advance(0.04, 0.02)
r1 = L.execute("return LASTROT")
tick(10)
r2 = L.execute("return LASTROT")
check(abs(r0) < 0.01 and abs(r2 + math.pi / 2) < 0.02, "settles on the new direction (%.2f -> %.2f)" % (r0, r2))
check(-math.pi / 2 + 0.05 < r1 < -0.05, "and turns there smoothly, not in one jump (%.2f midway)" % r1)
# turning yourself is applied at once (the arrow stays locked to the world)
G.MOCK.player.facing = 3 * math.pi / 2; G.MOCK.advance(0.04, 0.02)
check(abs((L.execute("return LASTROT") + math.pi) % (2 * math.pi) - math.pi) < 0.02, "turning to face east points the arrow straight ahead at once")
# 6. hint: the quest giver line once
L.execute("FQ_DBView().learned[\"Stinky's Escape\"].pickup.x = %f" % (0.6 + 40 / 2000))
route(0.6, 0.5); tick()
hint = L.execute("return ForeverQuestingArrow.hint:GetText()") or ""
check(hint.count("Quest giver:") <= 1, "the quest giver line is shown once (%d)" % hint.count("Quest giver:"))
T.finish(exit=False)
print("ALL PASS" if T.ok else "SOME FAILED"); sys.exit(0 if T.ok else 1)
