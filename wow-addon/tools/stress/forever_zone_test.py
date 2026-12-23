"""Simulated test (0.9.64): the Forever-only zones' pickup routes start, with the game's real
Forever map IDs (above 2500). 0.9.63 and older said "I don't know a zone called 'Shen'dralas'"."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt

ok = True
T = tt.Team(["Alice"], levels={"Alice": 58}); check = T.check
L = T.clients["Alice"][0]
# the mock's stand-in numbers (2001-2004) are replaced by the real ones
L.execute("for id, m in pairs(MOCK.maps) do if id >= 2001 and id <= 2004 then m.name = 'Old ' .. id end end")
ZONES = ((2652, "Shen'dralas"), (2548, "Riverglades"), (2521, "Zephras Isle"), (2482, "Mount Hyjal"))
for mid, nm in ZONES:
    L.execute("MOCK.ensureMap(%d); MOCK.maps[%d].name = %r; MOCK.maps[%d].mapType = 3" % (mid, mid, nm, mid))
ROUTES = {2652: "Shen'dralas 38-45 pickups (Horde)", 2548: "Riverglades 36-45 pickups (Horde)",
          2521: "Zephras Isle 2-10 pickups (Horde)", 2482: "Mount Hyjal 56-60 pickups (Horde)"}
def start(g):
    L.execute("MOCK.prints = {}; FQ_DBView().route = {}")
    L.execute("FQ_StartGuideByName(%r)" % g)
    return L.execute("local r = FQ_DBView().route return r[1] and r[1].map"), L.execute("return table.concat(MOCK.prints, ' / ')")
for mid, g in ROUTES.items():
    m, out = start(g)
    check(m == mid and "Started" in out, "%s starts on map %s (%s)" % (g, mid, out[:70]))
# a client with another (or no) name for the zone: QUESTright's own Forever map numbers
L.execute("MOCK.maps[2652].name = 'Something else'")
m, out = start("Shen'dralas 38-45 pickups (Horde)")
check(m == 2652, "the game has no 'Shen'dralas' map name: still found (%s)" % m)
# curly apostrophe in an imported guide
check(L.execute("return FQ_FindMapByName('Shen\u2019dralas')") == 2652, "a curly apostrophe (Shen\u2019dralas) matches too")
# a broken guide says so once, not over and over
L.execute("FQ_DBView().guides['Broken'] = 'accept X | Nowhere Land 10 10'; MOCK.prints = {}")
for _ in range(5): L.execute("FQ_StartGuideByName('Broken')")
n = L.execute("local n = 0 for _, p in ipairs(MOCK.prints) do if p:find('Nowhere Land') then n = n + 1 end end return n")
check(n == 1, "a guide error is shown once, not every time (%d)" % n)
T.finish(exit=False); ok = ok and T.ok
print("ALL PASS" if ok else "SOME FAILED")
sys.exit(0 if ok else 1)
