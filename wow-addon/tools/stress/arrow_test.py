#!/usr/bin/env python3
"""Waypoint arrow accuracy, using the real game's map/world coordinate rules:
map x grows east, map y grows south; world x is north, world y is west, in yards.
Checks the arrow's turn and the distance for targets all around, at several facings."""
import os, sys, math, importlib.util
HERE = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("tt", os.path.join(HERE, "team_harness.py"))
tt = importlib.util.module_from_spec(spec); spec.loader.exec_module(tt)
T = tt.Team(["Alice"]); check = T.check
L, G = T.clients["Alice"]
L.execute("""
    -- a 2000 x 1000 yard zone, top-left corner at world (north=5000, west=3000)
    local TOP, LEFT, W, H = 5000, 3000, 2000, 1000
    C_Map.GetWorldPosFromMapPos = function(map, pos)
        if not pos then return nil end
        return 1, CreateVector2D(TOP - pos.y * H, LEFT - pos.x * W)
    end
    C_Map.GetBestMapForUnit = function() return MOCK.player.map end
    MOCK.player.x, MOCK.player.y = 0.5, 0.5
    LASTROT = nil
    ForeverQuestingArrow.tex.SetRotation = function(self, a) LASTROT = a end
""")
# target offsets in yards (east, north) and the bearing clockwise from north
dirs = {"N": (0, 1), "NE": (1, 1), "E": (1, 0), "SE": (1, -1), "S": (0, -1), "SW": (-1, -1), "W": (-1, 0), "NW": (-1, 1)}
facings = {"facing north": 0.0, "facing west": math.pi / 2, "facing south": math.pi, "facing east": 3 * math.pi / 2}
worst_ang, worst_d = 0, 0
for fname, face in facings.items():
    for dname, (e, n) in dirs.items():
        dist = 150
        de, dn = e * dist / math.hypot(e, n), n * dist / math.hypot(e, n)
        tx, ty = 0.5 + de / 2000, 0.5 - dn / 1000       # map: x east, y south
        G.MOCK.player.facing = face
        L.execute("LASTROT = nil")
        T.slash("Alice", "way %.4f %.4f Test" % (tx * 100, ty * 100))
        G.MOCK.advance(0.1); G.MOCK.advance(0.1)
        rot = L.execute("return LASTROT")
        shown = L.execute("return ForeverQuestingArrow.dist:GetText()")
        bearing = math.atan2(de, dn)                      # clockwise from north
        facing_cw = -face                                 # GetPlayerFacing is counter-clockwise
        want_rel = (bearing - facing_cw + math.pi) % (2 * math.pi) - math.pi
        # the arrow art points up; SetRotation turns it counter-clockwise, so it gets -rel
        got_rel = None if rot is None else (-rot + math.pi) % (2 * math.pi) - math.pi
        err = 999 if got_rel is None else abs((got_rel - want_rel + math.pi) % (2 * math.pi) - math.pi)
        worst_ang = max(worst_ang, err)
        yd = int(str(shown).split()[0]) if shown and str(shown)[0].isdigit() else -1
        worst_d = max(worst_d, abs(yd - dist))
check(worst_ang < 0.01, "arrow points the right way for 8 directions x 4 facings (worst error %.2f degrees)" % math.degrees(worst_ang))
check(worst_d <= 2, "distance is right (150 yards; worst off by %d)" % worst_d)
# arrival: within the arrival distance a plain waypoint is reached
G.MOCK.player.facing = 0
T.slash("Alice", "way 50.2 50.0 Close")        # 4 yards east
G.MOCK.advance(0.1); G.MOCK.advance(0.1)
check(not L.execute("return ForeverQuestingArrow:IsShown()"), "a waypoint 4 yards away counts as arrived")
T.finish()
