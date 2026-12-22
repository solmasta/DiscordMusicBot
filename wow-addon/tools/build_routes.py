#!/usr/bin/env python3
"""Builds QUESTright/QUESTrightRoutes.lua: our own zone guides (pick up, do, turn in).

Usage: build_routes.py <out.lua> <QUESTrightData.lua> <QUESTright.lua> <QUESTrightExtra.lua>
Input: tools/zone_quests/*.txt and QUESTrightData.lua (giver facts compiled from public community guides).
Method: group quests by giver, bucket givers by level (2-level steps). Inside a bucket: walk to
the nearest unvisited giver and pick up, then do the quests (nearest objective next), then turn
them in (nearest turn-in next). Where an objective or turn-in spot isn't known, the step is
marked "?" (about here) and the addon follows the game's quest marker. No guide's own route or
text is used.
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

def nn(items, pos, key):
    """nearest-neighbour order of items (dicts with x, y, map) starting at pos"""
    items, order = list(items), []
    while items:
        if pos is None: nxt = items[0]
        else:
            same = [i for i in items if i["map"] == pos[2]] or items
            nxt = min(same, key=lambda i: math.hypot(i["x"] - pos[0], i["y"] - pos[1]))
        items.remove(nxt); order.append(nxt); pos = (nxt["x"], nxt["y"], nxt["map"])
    return order, pos



# ---------------------------------------------------------------------------------------------
# Zone guide planner: one continuous walk, like a player. Always the nearest useful thing next:
# a quest you can pick up, an objective of a quest you have, or a turn-in that's ready; and
# everything at a spot together (turn-ins, then every quest on offer there, follow-ups
# included, then objectives right there). Turn-ins wait a little while there's still something
# to do, so you come back once with several quests. Quests are taken from their minimum level
# up to WIN levels above you (WIN + 2 when you're standing at the giver). Your level goes up
# about one per 6 quests. Earlier quests outside the guide are not waited for.
# ---------------------------------------------------------------------------------------------
LOG_MAX = 20
WIN = 5
TI_HOLD = 10
def dist(a, b):
    if a is None or b is None: return 0
    if a[0] != b[0]: return 150.0
    return math.hypot(a[1] - b[1], a[2] - b[2])

def plan_zone(qs, zone):
    """One continuous walk: always the nearest useful thing next (a turn-in that's ready, a quest
    you can pick up, an objective of a quest you have), everything at a spot done together."""
    ids = {q["id"] for q in qs}
    lv = sorted(q["lvl"] for q in qs)
    L = max(min((q["min"] or q["lvl"]) for q in qs), lv[len(lv) // 10] - 2)
    done, log, ready, remaining = set(), [], [], list(qs)
    pos, lines, later, force = None, [], [], False
    # where an unknown objective is: out in the zone (the middle of its quest givers)
    cx = sum(q["gx"] for q in qs) / len(qs); cy = sum(q["gy"] for q in qs) / len(qs)
    def dospot(q):
        if q["do"]: return q["do"], False
        return (zone, cx, cy), True
    def tispot(q):
        return (q["ti"][:3], False) if q["ti"] else ((zone, q["gx"], q["gy"]), True)
    def pre_ok(q):
        if force: return True
        if not (q["pre_all"] & ids) <= done: return False
        anyset = q["pre_any"] & ids
        return not anyset or bool(anyset & done)
    busy = lambda: log + ready
    def can_take(q, here):
        if q["id"] in done or len(busy()) >= LOG_MAX: return False
        # you can take it (its minimum level) and it isn't too hard: like a player, take what's on offer
        if (q["min"] or max(1, q["lvl"] - 4)) > L + 0.5 or q["lvl"] > L + (WIN + 2 if here else WIN): return False
        if any(t["name"] == q["name"] for t in busy()): return False
        return pre_ok(q)
    def accept(q):
        lines.append("accept %s | %s %.1f %.1f | %s" % (q["name"], zone, q["gx"], q["gy"], q["giver"]))
        remaining.remove(q)
        if q["known"] and not q["do"]: ready.append(q)      # delivery / talk: done on pick-up
        else: log.append(q)
    def turnin(q):
        nonlocal L
        spot, approx = tispot(q)
        if spot[0] != zone:
            later.append(q)
        else:
            npc = q["ti"][3] if q["ti"] else ""
            lines.append("turnin %s | %s %.1f %.1f%s%s" % (q["name"], spot[0], spot[1], spot[2], " ?" if approx else "", (" | " + npc) if npc else ""))
        ready.remove(q); done.add(q["id"])
        L += 1 / 6.0                                         # about 6 quests of your level make a level
    def at_spot(spot):
        """everything here: turn-ins, then pick-ups, then objectives"""
        for q in [q for q in ready if tispot(q)[0][0] == zone and dist(spot, tispot(q)[0]) < 1.5]: turnin(q)
        for q in sorted([q for q in remaining if dist(spot, (zone, q["gx"], q["gy"])) < 1.5], key=lambda q: (q["lvl"], q["name"])):
            if can_take(q, True): accept(q)
        for q in [q for q in log if dist(spot, dospot(q)[0]) < 1.5 and not dospot(q)[1]]:
            lines.append("do %s | %s %.1f %.1f" % (q["name"], spot[0], dospot(q)[0][1], dospot(q)[0][2]))
            log.remove(q); ready.append(q)
    guard = 0
    while (remaining or log or ready) and guard < 5000:
        guard += 1
        tasks = []
        # turn-ins wait while there are objectives or pick-ups to do (come back once, with
        # several quests), unless the log is nearly full
        hold = TI_HOLD if (log or any(can_take(q, False) for q in remaining)) and len(busy()) < LOG_MAX - 2 else 0
        for q in ready:
            sp = tispot(q)[0]
            if sp[0] == zone: tasks.append((dist(pos, sp) + hold, sp, "t", q))
        for q in log:
            sp, ap = dospot(q)
            tasks.append((dist(pos, sp) + (5 if ap else 0), sp, "d", q))
        for q in remaining:
            if can_take(q, False): tasks.append((dist(pos, (zone, q["gx"], q["gy"])), (zone, q["gx"], q["gy"]), "a", q))
        if not tasks:
            # out-of-zone turn-ins only, or nothing you can take yet
            for q in list(ready): turnin(q)
            if not remaining and not log: break
            higher = [(q["min"] or q["lvl"]) for q in remaining if pre_ok(q)]
            if higher and min(higher) > L + 1: L = min(higher) - 1
            elif any(q["lvl"] > L + 3 for q in remaining if pre_ok(q)): L += 0.5
            elif not force: force = True
            else: L += 1
            continue
        LOGSTAT.append(len(busy()))
        d, sp, kind, q = min(tasks, key=lambda t: t[0])
        if kind == "d" and dospot(q)[1]:
            lines.append("do %s | %s %.1f %.1f ?" % (q["name"], sp[0], sp[1], sp[2]))
            log.remove(q); ready.append(q)
            pos = sp
            continue
        pos = sp
        at_spot(sp)
    if later:
        lines.append("# Turned in outside %s: on your way out of the zone." % zone)
        for q in sorted(later, key=lambda q: q["lvl"]):
            t = q["ti"]
            lines.append("turnin %s | %s %.1f %.1f%s" % (q["name"], t[0], t[1], t[2], (" | " + t[3]) if t[3] else ""))
    return lines

LOGSTAT = []
def prereqs_std(r):
    """QUESTrightData prerequisites "any;all" -> (all set, any set)"""
    p = r[11] if len(r) >= 11 else None
    if not p: return set(), set()
    a, _, b = p.partition(";")
    return {int(x) for x in b.split(",") if x}, {int(x) for x in a.split(",") if x}

out = ["-- QUESTrightRoutes.lua: zone guides (pick up, do, turn in), built by tools/build_routes.py from",
       "-- giver positions compiled from public community guides (wowforeveraddon.com, bindonforever.com).",
       "-- Our own ordering; no guide's route is copied. Unverified: positions may be a little off.",
       "QUESTRIGHT_ROUTES = {"]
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
def pts(str_):
    return [(int(m), int(x) / 10, int(y) / 10) for m, x, y in re.findall(r"(\d+):(\d+):(\d+)", str_ or "")]
INFO = {}   # quest id, (name, giver) and (name, None) -> facts (first quest of that name)
for k in sorted(D.keys()):
    r = D[k]
    f = {"known": True}
    op = [p for p in pts(r[9]) if p[0] in ZN]
    if op:
        # the objective point with the most others near it (the middle of the area)
        best = max(op, key=lambda p: sum(1 for q in op if q[0] == p[0] and math.hypot(q[1] - p[1], q[2] - p[2]) < 8))
        f["do"] = (ZN[best[0]], best[1], best[2])
    tp = [p for p in pts(r[8]) if p[0] in ZN]
    if tp: f["turnin"] = (ZN[tp[0][0]], tp[0][1], tp[0][2], (r[6] or "").split(", ")[0])
    INFO[int(k)] = f
    INFO.setdefault((r[1], (r[5] or "").split(", ")[0]), f)
    INFO.setdefault((r[1], None), f)
info = lambda name, giver=None: INFO.get((name, giver)) or INFO.get((name, None)) or {}
FVL = lp.LuaRuntime(); FVL.execute(open(os.path.join(here, "..", "QUESTright", "QUESTrightForever.lua"), encoding="utf-8").read())
FV = FVL.eval("QUESTRIGHT_FOREVER")
fv_by = {}
for k in FV.keys():
    r = FV[k]
    fv_by.setdefault((r[1], r[6] or ""), []).append(int(k)); fv_by.setdefault((r[1], None), []).append(int(k))
def fv_pre(s_):
    s_ = s_ or ""
    if s_.startswith("|"): return set(), {int(x) for x in s_[1:].split(",") if x}
    return {int(x) for x in s_.split(",") if x}, set()
for zone, fn in zones:
    rows = load(fn)
    for fac, label in (("A", "Alliance"), ("H", "Horde")):
        qs, seen = [], set()
        for name, lvl, f, giver, x, y in rows:
            if f not in ("B", fac) or (name, giver) in seen: continue
            seen.add((name, giver))
            idl = fv_by.get((name, giver)) or fv_by.get((name, None)) or []
            idl = [i for i in idl if (FV[i][4] or "") in ("", fac)] or idl
            fid = idl[0] if idl else None
            pa, py = fv_pre(FV[fid][5]) if fid else (set(), set())
            inf = info(name, giver)
            qs.append({"id": fid or ("n:" + name), "name": name, "lvl": lvl, "min": int(FV[fid][3]) if fid else 0,
                       "giver": giver, "gx": x, "gy": y, "do": inf.get("do"), "known": inf.get("known", False),
                       "ti": inf.get("turnin"), "pre_all": pa, "pre_any": py})
        if not qs: continue
        lines = ["# Zone guide for %s (%s): pick up quests, do them, turn them in." % (zone, label),
                 "# '?' = about here: the arrow follows the game's quest marker for that step.",
                 "# Giver data: community guides (wowforeveraddon.com, bindonforever.com). Unverified."]
        lines += plan_zone(qs, zone)
        lv = sorted(q["lvl"] for q in qs)
        gname = "%s %d-%d quests (%s)" % (zone, lv[len(lv) // 20], lv[len(lv) * 19 // 20], label)
        out.append('{ name = "%s", faction = "%s", text = [==[\n%s\n]==] },' % (gname.replace('"', ""), fac, "\n".join(lines)))
        print(gname, len(lines) - 3, "steps")
bymap = {}
for k in D.keys():
    r = D[k]
    m = re.match(r"(\d+):(\d+):(\d+)", r[7] or "")
    if not m or not r[5]: continue
    mp = int(m.group(1))
    if mp not in ZN: continue
    pa, py = prereqs_std(r)
    f = INFO[int(k)]
    bymap.setdefault(mp, []).append({"id": int(k), "name": r[1], "lvl": int(r[2]), "min": int(r[3] or 0), "fac": r[4] or "B",
        "giver": r[5].split(", ")[0], "gx": int(m.group(2)) / 10, "gy": int(m.group(3)) / 10,
        "do": f.get("do"), "known": True, "ti": f.get("turnin"), "pre_all": pa, "pre_any": py})
for mp in sorted(bymap):
    zone = ZN[mp]
    for fac, label in (("A", "Alliance"), ("H", "Horde")):
        qs = [q for q in bymap[mp] if q["fac"] in ("B", fac)]
        if len(qs) < 15: continue
        lines = ["# Zone guide for %s (%s): pick up quests, do them, turn them in." % (zone, label),
                 "# '?' = about here: the arrow follows the game's quest marker for that step.",
                 "# Quest data: derived from QuestieDB (GPL v3). Our own ordering."]
        lines += plan_zone(qs, zone)
        lv = sorted(q["lvl"] for q in qs)
        gname = "%s %d-%d quests (%s)" % (zone, lv[len(lv) // 20], lv[len(lv) * 19 // 20], label)
        out.append('{ name = "%s", faction = "%s", text = [==[\n%s\n]==] },' % (gname.replace('"', ""), fac, "\n".join(lines)))
        print(gname, len(lines) - 3, "steps")

# Dungeon routes: quests from the DUNGEON_QUESTS lists in QUESTright.lua, placed at their giver
# using the quest data (by name). Quests we cannot place are listed in a comment.
src = open(sys.argv[3], encoding="utf-8").read()
blk = src[src.index("local DUNGEON_QUESTS = {"):src.index("-- Quest list window for one dungeon")]
byname = {}
for k in D.keys():
    r = D[k]
    m = re.match(r"(\d+):(\d+):(\d+)", r[7] or "")
    if m and int(m.group(1)) in ZN:
        byname.setdefault(r[1], []).append((int(m.group(1)), int(m.group(2)) / 10, int(m.group(3)) / 10, r[5].split(", ")[0], int(r[2]), r[4] or "B", int(k)))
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
            # several quests of one name (a chain): the dungeon one is the last, highest-level part
            if cands: c = max(cands, key=lambda c: (c[4], c[6]))
            elif name in extra_map and extra_map[name][5] in ("B", fac): c = extra_map[name]
            else: missing.append(name); continue
            placed.append((c[0], c[1], c[2], c[3], c[4] or lvl, name, c[6] if len(c) > 6 else None))
        if len(placed) < 1 and dname not in ent: continue
        zlevel = {}
        for z, x, y, g, l, nm, qid in placed: zlevel[z] = min(zlevel.get(z, 99), l)
        lines = ["# Dungeon guide for %s (%s): pick up its quests, go in and do them, turn them in." % (dname, label),
                 "# '?' = about here: the arrow follows the game's quest marker for that step.",
                 "# Giver data: QuestieDB (GPL v3) and community guides. Unverified."]
        got, ids = [], {p[5]: p[6] for p in placed}
        for z in sorted(zlevel, key=lambda z: (zlevel[z], z)):
            rows = [(nm, l, "B", g, x, y) for zz, x, y, g, l, nm, qid in placed if zz == z]
            for st in route(rows, "B"):
                for nm, l in st["q"]:
                    lines.append("accept %s | %s %.1f %.1f | %s" % (nm, ZN[z], st["x"], st["y"], st["giver"]))
                    got.append((nm, ZN[z], st["x"], st["y"], ids.get(nm)))
        if dname in ent:
            ez, ex, ey = ent[dname]
            lines.append("goto %s %.1f %.1f | %s entrance" % (ez, ex, ey, dname))
            for nm, z, x, y, g in got:
                lines.append("do %s | %s %.1f %.1f ?" % (nm, ez, ex, ey))
        else:
            for nm, z, x, y, g in got:
                lines.append("do %s | %s %.1f %.1f ?" % (nm, z, x, y))
        for nm, z, x, y, g in got:
            t = (INFO.get(g) if g else info(nm)).get("turnin") if (g or info(nm)) else None
            if t: lines.append("turnin %s | %s %.1f %.1f%s" % (nm, t[0], t[1], t[2], (" | " + t[3]) if t[3] else ""))
            else: lines.append("turnin %s | %s %.1f %.1f ?" % (nm, z, x, y))
        if missing: lines.append("# Not placed (no giver position known): " + "; ".join(missing))
        lvs = sorted(p[4] for p in placed) or sorted(l for _, l, f in qs if l)
        gname = "%s quests %d-%d (%s)" % (dname, lvs[0] if lvs else 0, lvs[-1] if lvs else 0, label)
        out.append('{ name = "%s", faction = "%s", text = [==[\n%s\n]==] },' % (gname.replace('"', ""), fac, "\n".join(lines)))
        print(gname, len(placed), "placed,", len(missing), "not placed")
out.append("}")
if LOGSTAT: print("average quests in the log: %.1f" % (sum(LOGSTAT) / len(LOGSTAT)))
open(sys.argv[1], "w", encoding="utf-8").write("\n".join(out) + "\n")
