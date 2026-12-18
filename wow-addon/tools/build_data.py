#!/usr/bin/env python3
"""Builds QUESTright/QUESTrightData.lua from the QuestieDB Forever data (GPL-3).

Usage: build_data.py <path-to-questiedb-checkout> <output.lua>
Keeps only what QUESTright needs: quest name, levels, faction, giver/turn-in NPC names and
spawn points, and a few objective spots. Coordinates are map-percent, stored as tenths.
"""
import re, sys, lupa

root, out = sys.argv[1], sys.argv[2]
L = lupa.LuaRuntime(unpack_returned_tuples=True)

def block(path, marker):
    s = open(path, encoding="utf-8").read()
    i = s.index(marker)
    i = s.index("[[", i) + 2
    j = s.index("]]", i)
    return L.execute(s[i:j])

def tolist(t):
    if t is None: return []
    return [t[k] for k in sorted(k for k in t.keys() if isinstance(k, (int, float)))]

D = root + "/data/Forever/"
quests = block(D + "foreverQuestDB.lua", "QuestieDB.questData")
npcs = block(D + "foreverNpcDB.lua", "QuestieDB.npcData")
objs = block(D + "foreverObjectDB.lua", "QuestieDB.objectData")
items = block(D + "foreverItemDB.lua", "QuestieDB.itemData")

zf = root + "/support/Forever/Zones/areaIdToUiMapId.lua"
zs = open(zf, encoding="utf-8").read()
zmap = {}
for m in re.finditer(r"areaIdToUiMapId(Override)?\s*=\s*\[\[", zs):
    i = m.end(); j = zs.index("]]", i)
    t = L.execute(zs[i-0:j] if zs[i:i+6] == "return" else "return" + zs[i:j])
    for k in t.keys(): zmap[int(k)] = int(t[k])
# the generated table must apply first, override last: rerun in file order already did override first; reapply
for m in re.finditer(r"areaIdToUiMapIdOverride\s*=\s*\[\[", zs):
    i = m.end(); j = zs.index("]]", i)
    t = L.execute("return" + zs[i:j].split("return", 1)[1] if zs[i:i+6] == "return" else zs[i:j])
    for k in t.keys(): zmap[int(k)] = int(t[k])

def points(ent, idx_spawns, cap):
    """map-percent points for an entity, thinned on a grid; returns list of (map, x10, y10)."""
    sp = ent[idx_spawns]
    pts = []
    if sp is None: return pts
    seen = set()
    for area in sorted(sp.keys()):
        mp = zmap.get(int(area), 0)
        if not mp: continue
        for c in tolist(sp[area]):
            x, y = c[1], c[2]
            if x is None or y is None or x < 0 or y < 0: continue
            cell = (mp, int(x // 4), int(y // 4))
            if cell in seen: continue
            seen.add(cell)
            pts.append((mp, int(round(x * 10)), int(round(y * 10))))
    if len(pts) > cap:
        step = len(pts) / cap
        pts = [pts[int(i * step)] for i in range(cap)]
    return pts

def enc(pts):
    return ";".join("%d:%d:%d" % p for p in pts)

def ents(ids, db, spawn_idx, cap):
    names, pts = [], []
    for i in ids:
        e = db[i]
        if e is None: continue
        if e[1] and e[1] not in names: names.append(e[1])
        pts += points(e, spawn_idx, cap)
    return names, pts[:cap]

def esc(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'

A, H = 1101, 690
rows = []
n_pts = 0
for qid in sorted(k for k in quests.keys()):
    q = quests[qid]
    name = q[1]
    if not name: continue
    sb, fb = q[2], q[3]
    sc = tolist(sb[1]) if sb else []
    so = tolist(sb[2]) if sb else []
    fc = tolist(fb[1]) if fb else []
    fo = tolist(fb[2]) if fb else []
    sn, sp = ents(sc, npcs, 7, 3)
    if not sp:
        n2, p2 = ents(so, objs, 4, 3); sn, sp = sn + n2, p2
    fn, fp = ents(fc, npcs, 7, 3)
    if not fp:
        n2, p2 = ents(fo, objs, 4, 3); fn, fp = fn + n2, p2
    # objective spots: creatures, objects, then item drops
    op = []
    groups = []          # per objective: (name as the quest log shows it, spots)
    ob = q[10]
    if ob:
        for c in tolist(ob[1]):
            e = npcs[c[1]] if c and c[1] else None
            if e:
                op += points(e, 7, 4)
                groups.append((e[1], points(e, 7, 10)))
        for o in tolist(ob[2]):
            e = objs[o[1]] if o and o[1] else None
            if e:
                op += points(e, 4, 4)
                groups.append((e[1], points(e, 4, 10)))
        for it in tolist(ob[3]):
            e = items[it[1]] if it and it[1] else None
            if e:
                gp = []
                for nid in tolist(e[2])[:3]:
                    ne = npcs[nid]
                    if ne:
                        op += points(ne, 7, 3)
                        gp += points(ne, 7, 6)
                for oid in tolist(e[3])[:3]:
                    oe = objs[oid]
                    if oe:
                        op += points(oe, 4, 3)
                        gp += points(oe, 4, 6)
                groups.append((e[1], gp[:10]))
    grp = "|".join("%s@%s" % (str(n).replace("|", "").replace("@", ""), enc(p)) for n, p in groups if n and p)
    if len(op) > 8:
        step = len(op) / 8
        op = [op[int(i * step)] for i in range(8)]
    mask = q[6]
    fac = ""
    if mask:
        m = int(mask) & 0xFFFFFFFF
        a, h = bool(m & A), bool(m & H)
        fac = "A" if a and not h else ("H" if h and not a else "")
    lvl = q[5] or q[4] or 0
    mn = q[4] or 0
    if not sp and not fp and not op: continue
    n_pts += len(sp) + len(fp) + len(op)
    # prerequisites: "any;all" quest IDs (Questie's preQuestSingle = any one of, preQuestGroup = all of)
    pre_any = [int(x) for x in tolist(q[13]) if x]
    pre_all = [int(x) for x in tolist(q[12]) if x]
    pre = ""
    if pre_any or pre_all:
        pre = ",".join(map(str, pre_any)) + (";" + ",".join(map(str, pre_all)) if pre_all else "")
    tail = ""
    if grp or pre: tail += "," + esc(grp)
    if pre: tail += "," + esc(pre)
    rows.append("[%d]={%s,%d,%d,%s,%s,%s,%s,%s,%s%s}" % (
        qid, esc(name), int(lvl), int(mn), esc(fac), esc(", ".join(sn[:2])), esc(", ".join(fn[:2])),
        esc(enc(sp)), esc(enc(fp)), esc(enc(op)), tail))

hdr = """-- QUESTrightData.lua: quest data for WoW Forever, generated by tools/build_data.py.
-- Derived from QuestieDB (https://github.com/Questie/QuestieDB) and Questie, whose data is
-- the work of many contributors. Used under the GNU GPL v3; see LICENSE.md. Questie's
-- licensing notes: https://github.com/Questie/Questie/blob/master/LICENSE.md
-- Row: [questId] = { name, level, minLevel, faction ("A"/"H"/""), giver names, turn-in names,
--                    start points, turn-in points, objective points, objective spots }
-- Objective spots (10th, optional): "Name@points|Name@points", one per quest objective (the
-- creature, object or item name the quest log shows, with where to find it).
-- Prerequisites (11th, optional): "a,b;c,d": needs any one of a, b turned in, and all of c, d.
-- Points are "uiMapID:x:y;..." with x and y in tenths of a percent of the map.
QUESTRIGHT_DATA = {
"""
open(out, "w", encoding="utf-8").write(hdr + ",\n".join(rows) + "\n}\n")
print(len(rows), "quests,", n_pts, "points")
