#!/usr/bin/env python3
"""Builds QUESTright/QUESTrightRoutes.lua: our own pickup routes for the Forever-only zones.

Usage: build_routes.py <out.lua> <QUESTrightData.lua>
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
      1450: "Moonglade", 1451: "Silithus", 1452: "Winterspring"}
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
out.append("}")
open(sys.argv[1], "w", encoding="utf-8").write("\n".join(out) + "\n")
