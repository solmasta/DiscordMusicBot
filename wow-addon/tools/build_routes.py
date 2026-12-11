#!/usr/bin/env python3
"""Builds QUESTright/QUESTrightRoutes.lua: our own pickup routes for the Forever-only zones.

Usage: build_routes.py <out.lua> <QUESTrightData.lua> <QUESTright.lua> <QUESTrightExtra.lua>
Input: tools/zone_quests/*.txt and QUESTrightData.lua (giver facts compiled from public community guides).
Method: group quests by giver, bucket givers by level (2-level steps), and inside a bucket
walk to the nearest unvisited giver. No guide's own route or text is used.
"""
import math, os, sys
here = os.path.dirname(os.path.abspath(__file__))
zones = [("Zephras Isle", "zephras_isle"), ("Riverglades", "riverglades"), ("Shen'dralas", "shendralas"), ("Mount Hyjal", "mount_hyjal")]

def load(fn):
    rows = []
    for line in open(os.path.join(here, "zone_quests", fn + ".txt"), encoding="utf-8"):
        p = [x.strip() for x in line.rstrip("\n").split("|")]
        if len(p) < 5 or "," not in p[4]: continue
        x, y = [float(v) for v in p[4].split(",")]
        rows.append((p[0], int(p[1]), p[2], p[3], x, y))
    return rows

def route(rows, fac):
    stops = {}
    for name, lvl, f, giver, x, y in rows:
        if f not in ("B", fac): continue
        st = stops.setdefault((giver, round(x, 1), round(y, 1)), {"giver": giver, "x": x, "y": y, "q": []})
        if (name, lvl) not in st["q"]: st["q"].append((name, lvl))
    for s in stops.values():
        s["q"].sort(key=lambda q: (q[1], q[0]))
        s["min"] = s["q"][0][1]
    todo = sorted(stops.values(), key=lambda s: (s["min"], s["giver"]))
    order, pos = [], None
    while todo:
        bucket = todo[0]["min"] // 2
        cur = [s for s in todo if s["min"] // 2 == bucket]
        for s in cur: todo.remove(s)
        while cur:
            if pos is None: nxt = cur[0]
            else: nxt = min(cur, key=lambda s: math.hypot(s["x"] - pos[0], s["y"] - pos[1]))
            cur.remove(nxt); order.append(nxt); pos = (nxt["x"], nxt["y"])
    return order

out = ["-- QUESTrightRoutes.lua: pickup routes for the Forever-only zones, built by tools/build_routes.py from",
       "-- giver positions compiled from public community guides (wowforeveraddon.com, bindonforever.com).",
       "-- Our own ordering; no guide's route is copied. Unverified: positions may be a little off.",
       "QUESTRIGHT_ROUTES = {"]
for zone, fn in zones:
    rows = load(fn)
    for fac, label in (("A", "Alliance"), ("H", "Horde")):
        order = route(rows, fac)
        if not order: continue
        lv = [q[1] for s in order for q in s["q"]]
        lines = ["# Pickup route for %s (%s). Where to pick up each quest, in a sensible order." % (zone, label),
                 "# Do the quests and turn them in as you normally would; this guide only guides pickups.",
                 "# Giver data: community guides (wowforeveraddon.com, bindonforever.com). Unverified."]
        n = 0
        for s in order:
            for name, lvl in s["q"]:
                lines.append("accept %s | %s %.1f %.1f | %s" % (name, zone, s["x"], s["y"], s["giver"]))
                n += 1
        lv.sort(); gname = "%s %d-%d pickups (%s)" % (zone, lv[len(lv) // 20], lv[len(lv) * 19 // 20], label)
        out.append('{ name = "%s", faction = "%s", text = [==[\n%s\n]==] },' % (gname.replace('"', ""), fac, "\n".join(lines)))
        print(gname, n, "steps,", len(order), "stops")
# Standard zones: from QUESTrightData.lua (derived from QuestieDB). First start point of each quest.
import re
from lupa import lua51 as lp
ZN = {1411: "Durotar", 1412: "Mulgore", 1413: "The Barrens", 1416: "Alterac Mountains", 1417: "Arathi Highlands",
      1418: "Badlands", 1419: "Blasted Lands", 1420: "Tirisfal Glades", 1421: "Silverpine Forest",
      1422: "Western Plaguelands", 1423: "Eastern Plaguelands", 1424: "Hillsbrad Foothills", 1425: "The Hinterlands",
      1426: "Dun Morogh", 1427: "Searing Gorge", 1428: "Burning Steppes", 1429: "Elwynn Forest", 1430: "Deadwind Pass",
      1431: "Duskwood", 1432: "Loch Modan", 1433: "Redridge Mountains", 1434: "Stranglethorn Vale",
      1435: "Swamp of Sorrows", 1436: "Westfall", 1437: "Wetlands", 1438: "Teldrassil", 1439: "Darkshore",
      1440: "Ashenvale", 1441: "Thousand Needles", 1442: "Stonetalon Mountains", 1443: "Desolace", 1444: "Feralas",
      1445: "Dustwallow Marsh", 1446: "Tanaris", 1447: "Azshara", 1448: "Felwood", 1449: "Un'Goro Crater",
      1450: "Moonglade", 1451: "Silithus", 1452: "Winterspring",
      1453: "Stormwind City", 1454: "Orgrimmar", 1455: "Ironforge", 1456: "Thunder Bluff", 1457: "Darnassus", 1458: "Undercity"}
L = lp.LuaRuntime()
L.execute(open(sys.argv[2], encoding="utf-8").read())
D = L.eval("QUESTRIGHT_DATA")
bymap = {}
for k in D.keys():
    r = D[k]
    m = re.match(r"(\d+):(\d+):(\d+)", r[7] or "")
    if not m or not r[5]: continue
    mp = int(m.group(1))
    if mp not in ZN: continue
    f = r[4] or "B"
    bymap.setdefault(mp, []).append((r[1], int(r[2]), f, r[5].split(", ")[0], int(m.group(2)) / 10, int(m.group(3)) / 10))
for mp in sorted(bymap):
    zone, rows = ZN[mp], bymap[mp]
    for fac, label in (("A", "Alliance"), ("H", "Horde")):
        order = route(rows, fac)
        n = sum(len(s["q"]) for s in order)
        if n < 15: continue
        lv = sorted(q[1] for s in order for q in s["q"])
        lines = ["# Pickup route for %s (%s). Where to pick up each quest, in a sensible order." % (zone, label),
                 "# Do the quests and turn them in as you normally would; this guide only guides pickups.",
                 "# Giver data: derived from QuestieDB (GPL v3). Our own ordering."]
        for s in order:
            for name, lvl in s["q"]:
                lines.append("accept %s | %s %.1f %.1f | %s" % (name, zone, s["x"], s["y"], s["giver"]))
        gname = "%s %d-%d pickups (%s)" % (zone, lv[len(lv) // 20], lv[len(lv) * 19 // 20], label)
        out.append('{ name = "%s", faction = "%s", text = [==[\n%s\n]==] },' % (gname.replace('"', ""), fac, "\n".join(lines)))
        print(gname, n, "steps")

# Dungeon routes: quests from the DUNGEON_QUESTS lists in QUESTright.lua, placed at their giver
# using the quest data (by name). Quests we cannot place are listed in a comment.
src = open(sys.argv[3], encoding="utf-8").read()
blk = src[src.index("local DUNGEON_QUESTS = {"):src.index("-- Quest list window for one dungeon")]
byname = {}
for k in D.keys():
    r = D[k]
    m = re.match(r"(\d+):(\d+):(\d+)", r[7] or "")
    if m and int(m.group(1)) in ZN:
        byname.setdefault(r[1], []).append((int(m.group(1)), int(m.group(2)) / 10, int(m.group(3)) / 10, r[5].split(", ")[0], int(r[2]), r[4] or "B"))
EX = lp.LuaRuntime(); EX.execute(open(sys.argv[4], encoding="utf-8").read())
extra = EX.eval("QUESTRIGHT_EXTRA")
# the same numeric map ids the addon resolves at runtime for extras
extra_map = {}
for nm in extra.keys():
    r = extra[nm]; m = re.match(r"(\d+):(\d+):(\d+)", r[4])
    if m: extra_map[nm] = (int(m.group(1)), int(m.group(2)) / 10, int(m.group(3)) / 10, r[3], int(r[1]), r[2] or "B")
# dungeon entrances (zone name, x, y) from the DUNGEONS / CLASSIC tables in QUESTright.lua
ent = {}
for m in re.finditer(r'\{ "([^"]+)", \d+, \d+, (?:nil|"[AH]"), "[^"]*",\s*"(?:[^"\\]|\\.)*",\s*\{ "([^"]+)", ([\d.]+), ([\d.]+) \} \}', src):
    ent[m.group(1)] = (m.group(2), float(m.group(3)), float(m.group(4)))
cur, dq = None, {}
for line in blk.splitlines():
    m = re.match(r'\s*\["(.+?)"\] = \{', line)
    if m: cur = m.group(1); dq[cur] = []; continue
    q = re.match(r'\s*\{ "((?:[^"\\]|\\.)*)", (\d+|nil), (nil|"[AH]")', line)
    if q and cur: dq[cur].append((q.group(1).replace('\\"', '"'), int(q.group(2)) if q.group(2) != "nil" else 0, q.group(3).strip('"') if q.group(3) != "nil" else "B"))
for dname, qs in dq.items():
    for fac, label in (("A", "Alliance"), ("H", "Horde")):
        placed, missing = [], []
        for name, lvl, f in qs:
            if f not in ("B", fac): continue
            cands = [c for c in byname.get(name, []) if c[5] in ("B", fac)]
            if cands: c = cands[0]
            elif name in extra_map and extra_map[name][5] in ("B", fac): c = extra_map[name]
            else: missing.append(name); continue
            placed.append((c[0], c[1], c[2], c[3], c[4] or lvl, name))
        if len(placed) < 1 and dname not in ent: continue
        zlevel = {}
        for z, x, y, g, l, nm in placed: zlevel[z] = min(zlevel.get(z, 99), l)
        lines = ["# Pickup route for %s (%s). Where to pick up each quest." % (dname, label),
                 "# The dungeon steps themselves are not included: do the quests and turn them in as usual.",
                 "# Giver data: QuestieDB (GPL v3) and community guides. Unverified."]
        if dname in ent:
            ez, ex, ey = ent[dname]
            lines.append("goto %s %.1f %.1f | %s entrance" % (ez, ex, ey, dname))
        for z in sorted(zlevel, key=lambda z: (zlevel[z], z)):
            rows = [(nm, l, "B", g, x, y) for zz, x, y, g, l, nm in placed if zz == z]
            for st in route(rows, "B"):
                for nm, l in st["q"]:
                    lines.append("accept %s | %s %.1f %.1f | %s" % (nm, ZN[z], st["x"], st["y"], st["giver"]))
        if missing: lines.append("# Not placed (no giver position known): " + "; ".join(missing))
        lvs = sorted(p[4] for p in placed) or sorted(l for _, l, f in qs if l)
        gname = "%s quests %d-%d (%s)" % (dname, lvs[0] if lvs else 0, lvs[-1] if lvs else 0, label)
        out.append('{ name = "%s", faction = "%s", text = [==[\n%s\n]==] },' % (gname.replace('"', ""), fac, "\n".join(lines)))
        print(gname, len(placed), "placed,", len(missing), "not placed")
out.append("}")
open(sys.argv[1], "w", encoding="utf-8").write("\n".join(out) + "\n")
