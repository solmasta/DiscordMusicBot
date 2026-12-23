#!/usr/bin/env python3
"""Builds QUESTright/QUESTrightData.lua from QuestieDB's corrected WoW Forever data (GPL-3).

Usage: build_data.py <dump folder> <questiedb checkout> <QUESTrightNotes.lua> <output.lua>
The dump folder comes from dump_questiedb.lua (every Questie correction applied) and
dump_questie_hidden.lua (quests that aren't in the game, and holiday quests).
Keeps only what QUESTright needs: quest name, levels, faction, giver and turn-in NPCs with
their places, and for each objective the camps where it is (the densest groups of spawns, best
drop rates first), who drops or sells it, and the dungeon it is in. Coordinates are map percent,
stored as tenths.
"""
import os, re, sys
from lupa import lua51
dump, root, notes, out = sys.argv[1:5]
here = os.path.dirname(os.path.abspath(__file__))
L = lua51.LuaRuntime(unpack_returned_tuples=True)
quests, npcs, objs, items, hid = [L.execute(open(os.path.join(dump, f + ".lua"), encoding="utf-8").read()) for f in ("quest", "npc", "object", "item", "hidden")]
HIDDEN = {int(k) for k in hid.hidden.keys()} | {int(k) for k in hid.event.keys()}
L.execute(open(os.path.join(here, "data", "forever_facts.lua"), encoding="utf-8").read())
FACTS = L.eval("QUESTRIGHT_FOREVER")
L.execute(open(notes, encoding="utf-8").read())
NOTES = L.eval("QUESTRIGHT_NOTES")

def tolist(t):
    if t is None: return []
    return [t[k] for k in sorted(k for k in t.keys() if isinstance(k, (int, float)))]
def clean(s): return re.sub(r"[|@]", "", str(s)).strip()

# area -> uiMapID, dungeons (area -> name) with their entrances
zs = open(root + "/support/Forever/Zones/areaIdToUiMapId.lua", encoding="utf-8").read()
zmap = {int(a): int(b) for a, b in re.findall(r"^\s*\[(\d+)\]\s*=\s*(\d+)", zs, re.M)}
k = zs.find("areaIdToUiMapIdOverride")
if k >= 0:
    for a, b in re.findall(r"^\s*\[(\d+)\]\s*=\s*(\d+)", zs[k:zs.index("]]", k)], re.M): zmap[int(a)] = int(b)
dz = open(root + "/support/Forever/Zones/dungeons.lua", encoding="utf-8").read()
dun = {}
for m in re.finditer(r'^\s*\[(\d+)\]\s*=\s*\{"([^"]+)",\s*(nil|\{[\d,\s]*\})\s*,\s*\d+\s*,\s*\{(.*)\}\}', dz, re.M):
    ent = [(zmap.get(int(a), 0), round(float(x) * 10), round(float(y) * 10)) for a, x, y in re.findall(r"\{(\d+),\s*([\d.]+),\s*([\d.]+)\}", m.group(4))]
    ent = [e for e in ent if e[0]]
    nm = m.group(2).split(":")[0]
    for a in [m.group(1)] + (re.findall(r"\d+", m.group(3)) if m.group(3) != "nil" else []):
        dun.setdefault(int(a), (nm, ent))
BATTLE = {2597, 3277, 3358}
# drop rates (percent) by item and creature
rates = {}
for fn, key in (("classicItemDrops.lua", None), ("itemDropCorrections.lua", None)):
    cur = None
    for line in open(root + "/support/Forever/DropTables/" + fn, encoding="utf-8"):
        m = re.match(r"^    \[(\d+)\] = \{", line)
        if m: cur = int(m.group(1)); continue
        m = re.match(r"^        \[(\d+)\] = ([\d.]+)", line)
        if m and cur: rates.setdefault(cur, {})[int(m.group(1))] = float(m.group(2))

def spawns(ent, idx):
    """[(uiMap, x, y)] outside, and the dungeon it's in when it's only found inside one"""
    sp = ent[idx] if ent is not None else None
    pts, inside = [], None
    if sp is None: return pts, None
    for area in sorted(sp.keys()):
        a = int(area)
        if a in dun and a not in BATTLE:
            inside = inside or a
            continue
        mp = zmap.get(a, 0)
        if not mp: continue
        for c in tolist(sp[area]):
            x, y = c[1], c[2]
            if x is None or y is None or x <= 0 or y <= 0: continue
            pts.append((mp, x, y))
    return pts, (None if pts else inside)

# map widths in yards (a map is 3 wide by 2 high)
WIDTH = {1411: 5287, 1412: 5137, 1413: 10133, 1416: 2800, 1417: 3600, 1418: 2487, 1419: 3350, 1420: 4518, 1421: 4200,
         1422: 4300, 1423: 4031, 1424: 3200, 1425: 3850, 1426: 4925, 1427: 2231, 1428: 2929, 1429: 3470, 1430: 2500,
         1431: 2700, 1432: 2758, 1433: 2170, 1434: 6381, 1435: 2293, 1436: 3500, 1437: 4135, 1438: 5091, 1439: 6550,
         1440: 5766, 1441: 4400, 1442: 4883, 1443: 4495, 1444: 6950, 1445: 5250, 1446: 6900, 1447: 5070, 1448: 5750,
         1449: 3700, 1450: 2308, 1451: 3483, 1452: 7100, 1453: 1737, 1454: 1402, 1455: 790, 1456: 1043, 1457: 1058, 1458: 959}
R2 = 55 ** 2         # a camp: spawns within 55 yards of its middle
def d2(a, b):
    if a[0] != b[0]: return 1e12
    w = WIDTH.get(a[0], 4000) / 100.0
    return ((a[1] - b[1]) * w) ** 2 + ((a[2] - b[2]) * 0.667 * w) ** 2
def camps(pts, cap, home=()):
    """The densest places among the spawns: each is a real spawn with the most others around it.
    In the quest's own zones when there are any there."""
    if home:
        near = [p for p in pts if p[0] in home]
        if near: pts = near
    pts = pts[:900]
    out, left = [], list(dict.fromkeys(pts))
    count = {p: sum(p[3] if len(p) > 3 else 1 for q in left if d2(p, q) <= R2) for p in left}
    best = None
    while left and len(out) < cap:
        p = max(left, key=lambda p: count[p])
        best = best or count[p]
        if out and count[p] < best * 0.2: break          # a stray far from the others
        out.append((p[0], int(round(p[1] * 10)), int(round(p[2] * 10))))
        left = [q for q in left if d2(p, q) > R2 * 3.4]
    return out
def enc(pts): return ";".join("%d:%d:%d" % p[:3] for p in pts)
def esc(s): return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'

def group(name, pts, home, inside=None, frm=(), buy=None):
    """one objective: name@camps, then @i=dungeon it's in, @f=who drops it, @b=who sells it"""
    ps = camps(pts, 10, home)
    dn = None
    if not ps and inside in dun: dn, ent = dun[inside]; ps = ent
    if not ps: return None
    s = clean(name) + "@" + enc(ps)
    if dn: s += "@i=" + clean(dn)
    if frm: s += "@f=" + ", ".join(clean(n) for n in frm[:3])
    if buy: s += "@b=" + clean(buy)
    return s

def item_group(iid, name, home, fac, depth=0):
    e = items[iid]
    if e is None: return None
    name = name or e[1]
    rt = rates.get(iid, {})
    ids = [int(n) for n in tolist(e[2]) if npcs[n] is not None]
    objids = [int(n) for n in tolist(e[3]) if objs[n] is not None]
    if ids:
        known = [n for n in ids if rt.get(n, 0) > 0]
        if known:
            top = max(rt[n] for n in known)
            ids = [n for n in ids if rt.get(n, 0) >= top * 0.35 or (n not in rt and len(ids) <= 4)]
    pts, src, inside = [], {}, None
    for n in ids[:60]:
        p, ins = spawns(npcs[n], 7)
        p = [q for q in p if q[0] in home] or p
        w = max(0.1, rt.get(n, 50) / 100.0)
        for q in p: pts.append(q + (w,))
        if p: src[npcs[n][1]] = src.get(npcs[n][1], 0) + w * len(p)
        inside = inside or ins
    for n in objids[:30]:
        p, ins = spawns(objs[n], 4)
        for q in p: pts.append(q + (1.0,))
        if p and objs[n][1] != name: src[objs[n][1]] = src.get(objs[n][1], 0) + len(p)
        inside = inside or ins
    near = [q for q in pts if q[0] in home]
    if near and len({n for n in src}) > 3:          # drops in many places: name the ones here
        src = {k: v for k, v in src.items()}
    frm = [k for k, _ in sorted(src.items(), key=lambda kv: -kv[1])]
    if pts: return group(name, pts, home, frm=frm)
    # sold by a vendor (one your side can use, in the quest's zones if possible): sooner than a drop
    # that's only found inside a dungeon
    vend = []
    for n in tolist(e[14]):
        v = npcs[n]
        if v is None: continue
        if fac and v[13] and fac not in str(v[13]): continue
        p, _ = spawns(v, 7)
        for q in p[:1]: vend.append((0 if q[0] in home else 1, v[1], q))
    if vend:
        vend.sort(key=lambda t: t[0])
        lead = vend[0][0]
        same = [v for v in vend if v[0] == lead][:10]
        return clean(name) + "@" + enc([(q[0], int(round(q[1] * 10)), int(round(q[2] * 10))) for _, _, q in same]) + "@b=" + clean(same[0][1] if len(same) == 1 else "a vendor")
    if inside:
        who = [npcs[n][1] for n in ids if spawns(npcs[n], 7)[1]][:3] or [objs[n][1] for n in objids][:2]
        return group(name, [], home, inside=inside, frm=[w for w in who if w and w != name])
    # inside another item (a bag or crate that drops)
    if depth == 0:
        for c in tolist(e[4]):
            g = item_group(int(c), name, home, fac, 1)
            if g: return g
    return None

def ents(ids, db, idx, cap, fac=None):
    """names and places of quest givers / turn-ins: those your side can talk to"""
    names, pts, sides = [], [], set()
    for i in ids:
        e = db[i]
        if e is None or not e[1]: continue
        if idx == 7:
            f = str(e[13] or "")
            if fac and f and fac not in f: continue
            sides.add(f)
        p, inside = spawns(e, idx)
        if e[1] not in names: names.append(e[1])
        if inside: p = [(m, x / 10, y / 10) for m, x, y in dun[inside][1]]
        pts += p
    out, seen = [], set()
    for m, x, y in pts:
        c = (m, int(x // 4), int(y // 4))
        if c in seen: continue
        seen.add(c); out.append((m, int(round(x * 10)), int(round(y * 10))))
    return names, out[:cap], sides

# races: the base game's and WoW Forever's new one on each side (bit = race ID - 1)
A, H = 1101 | (1 << 32), 690 | (1 << 33)
rows, stat = [], {}
def st(k): stat[k] = stat.get(k, 0) + 1
for qid in sorted(int(k) for k in quests.keys()):
    if qid in HIDDEN: st("not in the game or holiday"); continue
    q = quests[qid]
    name = q[1]
    if not name or re.search(r"REUSE|\bUNUSED\b|<.*>|^\[", name): continue
    mask = int(q[6] or 0)
    a, h = bool(mask & A), bool(mask & H)
    fac = "A" if a and not h else ("H" if h and not a else "")
    sb, fb = q[2], q[3]
    sc, so, si = [tolist(sb[i]) if sb is not None else [] for i in (1, 2, 3)]
    fc, fo = [tolist(fb[i]) if fb is not None else [] for i in (1, 2)]
    if not fac:
        # both sides by its rules, but only one side can talk to the giver
        f = {str(npcs[i][13] or "AH") for i in sc if npcs[i] is not None}
        if f == {"A"}: fac = "A"
        elif f == {"H"}: fac = "H"
    sn, sp, _ = ents(sc, npcs, 7, 3, fac)
    if not sp:
        n2, p2, _ = ents(so, objs, 4, 3); sn, sp = sn + n2, p2
    fn, fp, _ = ents(fc, npcs, 7, 3, fac)
    if not fp:
        n2, p2, _ = ents(fo, objs, 4, 3); fn, fp = fn + n2, p2
    zone = int(q[17] or 0)
    home = {m for m in ([zmap.get(zone, 0)] if zone > 0 and zone not in dun else []) if m} or {p[0] for p in sp + fp}
    # objectives
    grp, bare = [], []            # bare: objectives whose place isn't known
    ob, given = q[10], 0
    def add(g, nm):
        if g: grp.append(g)
        else: bare.append(clean(nm or ""))
    if ob is not None:
        for c in tolist(ob[1]):
            e = npcs[c[1]] if c and c[1] else None
            if e is None: bare.append(""); continue
            p, ins = spawns(e, 7)
            add(group(c[2] or e[1], p, home, ins), c[2] or e[1])
        for o in tolist(ob[2]):
            e = objs[o[1]] if o and o[1] else None
            if e is None: bare.append(""); continue
            p, ins = spawns(e, 4)
            add(group(o[2] or e[1], p, home, ins), o[2] or e[1])
        made = [int(x) for x in tolist(q[21]) if items[x] is not None]
        for it in tolist(ob[3]):
            if not (it and it[1]) or items[it[1]] is None: continue
            if q[11] and int(q[11]) == int(it[1]): given += 1; continue       # you get it with the quest
            g = item_group(int(it[1]), None, home, fac)
            if not g and made:
                # put together from other things: where those are
                parts = [p for p in (item_group(m, None, home, fac) for m in made if m != q[11]) if p]
                grp += parts; made = []
                if parts: continue
            add(g, items[it[1]][1])
        for kc in tolist(ob[5]):
            p, ins = [], None
            for i in tolist(kc[1]):
                if npcs[i] is None: continue
                p2, i2 = spawns(npcs[i], 7); p += p2; ins = ins or i2
            nm = kc[3] or (npcs[kc[2]][1] if kc[2] and npcs[kc[2]] is not None else name)
            add(group(nm, p, home, None if p else ins), nm)
    t = q[9]
    if t is not None and t[2] is not None:
        pts, ins = [], None
        for area in t[2].keys():
            for c in tolist(t[2][area]):
                if int(area) in dun: ins = int(area)
                elif zmap.get(int(area)): pts.append((zmap[int(area)], c[1], c[2]))
        add(group(t[1] or name, pts, (), None if pts else ins), t[1])
    # Questie's hand-made spots ("summon it here", "use the item there"): for an objective whose own place isn't known
    for x in tolist(q[29]):
        pts, ins = [], None
        if x[1] is not None:
            for area in x[1].keys():
                for c in tolist(x[1][area]):
                    if int(area) in dun: ins = int(area)
                    elif zmap.get(int(area)): pts.append((zmap[int(area)], c[1], c[2]))
        for r in tolist(x[5]):
            e, ix = (npcs[r[2]], 7) if r[1] == "monster" else (objs[r[2]], 4) if r[1] == "object" else (None, 0)
            if e is not None: p2, i2 = spawns(e, ix); pts += p2; ins = ins or i2
        if (bare or not grp) and (pts or ins):
            g = group((bare[0] if bare and bare[0] else None) or x[3] or name, pts, (), None if pts else ins)
            if g:
                grp.append(g)
                if bare: bare.pop(0)
    n = NOTES[qid]
    if (bare or not grp) and n is not None and n.o is not None:
        # WoW Forever's own quests: the places on bindonforever.com
        have = {g.split("@")[0].lower() for g in grp}
        for o in tolist(n.o):
            if o[4] and clean(o[1] or "").lower() not in have:
                w = clean(o[1] or "")
                grp.append("%s@%d:%d:%d" % (w if 0 < len(w) <= 48 else clean(name), int(o[4]), int(o[5]), int(o[6])))
                if bare: bare.pop(0)
    if not grp and zone in dun and (ob is not None or t is not None):
        # it's in there somewhere: the way in
        g = group(next((b for b in bare if b), name), [], home, zone)
        if g: grp.append(g)
    lvl = q[5] or q[4] or 0
    mn = q[4] or 0
    if lvl < 0: lvl = max(mn, 1)
    if not sp and not fp and not grp: st("no places at all"); continue
    # prerequisites: "any;all" quest IDs (Questie's preQuestSingle = any one of, preQuestGroup = all of)
    pre_any = [int(x) for x in tolist(q[13]) if x]
    pre_all = [int(x) for x in tolist(q[12]) if x]
    if not pre_any and not pre_all and FACTS[qid] is not None:
        p = FACTS[qid][5] or ""
        ids = [int(x) for x in re.findall(r"\d+", p) if quests[int(x)] is not None]
        if p.startswith("|"): pre_any = ids
        else: pre_all = ids
    pre_any = [p for p in pre_any if p not in HIDDEN] if any(p not in HIDDEN for p in pre_any) else ([] if pre_any else [])
    pre_all = [p for p in pre_all if p not in HIDDEN]
    if q[25] and int(q[25]) not in HIDDEN and int(q[25]) > 0 and not pre_any and not pre_all: st("has a parent quest")
    pre = ""
    if pre_any or pre_all:
        pre = ",".join(map(str, pre_any)) + (";" + ",".join(map(str, pre_all)) if pre_all else "")
    left = [b for b in bare]
    deliver = ob is None or sum(len(tolist(ob[i])) for i in (1, 2, 3, 4, 5, 6)) - given <= 0
    kind = ""
    if t is not None: deliver = False
    # 12th: "d" = nothing to do but go there and talk; "?" = something to do, place not known
    if deliver and not grp: kind = "d"
    elif not grp: kind = "?"
    st({"d": "talk or deliver", "?": "objective place unknown", "": "objective places known"}[kind])
    if int(q[24] or 0) % 2 == 1: kind += "r"; st("repeatable")
    g10 = "|".join(grp)
    rows.append("[%d]={%s,%d,%d,%s,%s,%s,%s,%s,%s,%s,%s%s}" % (
        qid, esc(str(name)), int(lvl), int(mn), esc(fac), esc(", ".join(sn[:2])), esc(", ".join(fn[:2])),
        esc(enc(sp)), esc(enc(fp)), '""', esc(g10), esc(pre), ("," + esc(kind)) if kind else ""))

hdr = """-- QUESTrightData.lua: quest data for WoW Forever, generated by tools/build_data.py.
-- Derived from QuestieDB (https://github.com/Questie/QuestieDB) and Questie, with their
-- corrections; the data is the work of many contributors. Used under the GNU GPL v3; see
-- LICENSE.md. Questie's licensing notes: https://github.com/Questie/Questie/blob/master/LICENSE.md
-- Some prerequisites of WoW Forever's own quests: bindonforever.com, with thanks.
-- Row: [questId] = { name, level, minLevel, faction ("A"/"H"/""), giver names, turn-in names,
--                    start points, turn-in points, "" (not used), objectives, prerequisites, kind }
-- Objectives: "Name@points|Name@points", one per quest objective (the name the quest log shows,
-- with the camps where it is, best first). After the points: "@i=dungeon it's in", "@f=who drops
-- it", "@b=who sells it".
-- Prerequisites: "a,b;c,d": needs any one of a, b turned in, and all of c, d.
-- Kind (12th): "d" = nothing to do but talk to someone; "?" = something to do, place not known;
-- "r" = repeatable (any of these together).
-- Points are "uiMapID:x:y;..." with x and y in tenths of a percent of the map.
QUESTRIGHT_DATA = {
"""
open(out, "w", encoding="utf-8").write(hdr + ",\n".join(rows) + "\n}\n")
print(len(rows), "quests;", ", ".join("%s: %d" % kv for kv in sorted(stat.items(), key=lambda kv: -kv[1])))
