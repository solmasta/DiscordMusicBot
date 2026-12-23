#!/usr/bin/env python3
"""Builds QUESTright/QUESTrightRoutes.lua: our own zone and dungeon guides (pick up, do, turn in).

Usage: build_routes.py <QUESTrightData.lua> <QUESTrightTags.lua> <QUESTright.lua> <out.lua>
Every quest comes from QUESTrightData.lua. A quest goes in a guide only when every part of it has
a real place: who gives it, where to do it (or it's a plain delivery) and who takes it back.
Method, per zone and side:
 1. plan the route everyone can do (no elites, dungeons, class, race or profession quests): one
    continuous walk, always the nearest useful thing next, everything at a spot together;
 2. shorten it: visits move, or join another visit to the same spot, whenever that's less walking
    and still in order (pick up, do, turn in; earlier quests first; your level; log size);
 3. add the group, class, race, profession and dungeon quests where they cost the least extra walking
    (the addon leaves out the ones you've switched off or can't take). One run per dungeon.
No guide's own route or text is used.
"""
import bisect, collections, math, multiprocessing, os, re, sys
from lupa import lua51 as lp
here = os.path.dirname(os.path.abspath(__file__))
data, tagfile, addon, outfile = sys.argv[1:5]
L_ = lp.LuaRuntime()
for f in (data, tagfile): L_.execute(open(f, encoding="utf-8").read())
D, TAGS, CLS, SKL, RACE, DUN = [L_.eval("QUESTRIGHT_" + n) for n in ("DATA", "TAGS", "CLASSES", "SKILLS", "RACES", "DUNGEONS")]
ZN = {1411: "Durotar", 1412: "Mulgore", 1413: "The Barrens", 1416: "Alterac Mountains", 1417: "Arathi Highlands",
      1418: "Badlands", 1419: "Blasted Lands", 1420: "Tirisfal Glades", 1421: "Silverpine Forest",
      1422: "Western Plaguelands", 1423: "Eastern Plaguelands", 1424: "Hillsbrad Foothills", 1425: "The Hinterlands",
      1426: "Dun Morogh", 1427: "Searing Gorge", 1428: "Burning Steppes", 1429: "Elwynn Forest", 1430: "Deadwind Pass",
      1431: "Duskwood", 1432: "Loch Modan", 1433: "Redridge Mountains", 1434: "Stranglethorn Vale",
      1435: "Swamp of Sorrows", 1436: "Westfall", 1437: "Wetlands", 1438: "Teldrassil", 1439: "Darkshore",
      1440: "Ashenvale", 1441: "Thousand Needles", 1442: "Stonetalon Mountains", 1443: "Desolace", 1444: "Feralas",
      1445: "Dustwallow Marsh", 1446: "Tanaris", 1447: "Azshara", 1448: "Felwood", 1449: "Un'Goro Crater",
      1450: "Moonglade", 1451: "Silithus", 1452: "Winterspring",
      1453: "Stormwind City", 1454: "Orgrimmar", 1455: "Ironforge", 1456: "Thunder Bluff", 1457: "Darnassus", 1458: "Undercity",
      2482: "Mount Hyjal", 2521: "Zephras Isle", 2548: "Riverglades", 2652: "Shen'dralas"}
# which landmass: a quest that has you do something across the sea isn't part of a zone's guide
KAL = {1411, 1412, 1413, 1438, 1439, 1440, 1441, 1442, 1443, 1444, 1445, 1446, 1447, 1448, 1449, 1450, 1451, 1452, 1454, 1456, 1457, 2482, 2652}
ISLE = {2521}
def land(m): return "K" if m in KAL else ("Z" if m in ISLE else "E")
NUM = {v: k for k, v in ZN.items()}
# a city inside or beside a zone: a short way, not a trip
CITY = {1453: 1429, 1455: 1426, 1454: 1411, 1456: 1412, 1457: 1438, 1458: 1420}
SHARED = collections.Counter(D[k][1] for k in D.keys())

def pts(s): return [(int(m), int(x) / 10, int(y) / 10) for m, x, y in re.findall(r"(\d+):(\d+):(\d+)", s or "") if int(m) in ZN]
class Q: pass
ALL = {}
why = collections.Counter()
for k in sorted(int(i) for i in D.keys()):
    r = D[k]
    q = Q()
    q.id, q.name, q.lvl, q.min, q.fac = k, r[1], int(r[2]), int(r[3] or 0), r[4] or "B"
    q.tag = TAGS[k]
    q.special = bool(CLS[k] or SKL[k] or RACE[k])
    kind = r[12] or ""
    q.deliver = "d" in kind
    q.groups, q.inside = [], None
    for part in (r[10] or "").split("|"):
        if "@" not in part: continue
        ps = pts(part.split("@")[1])
        m = re.search(r"@i=([^@]+)", part)
        if m: q.inside = m.group(1)
        if ps: q.groups.append(ps)
    st, tp = pts(r[7]), pts(r[8])
    q.pre_any = q.pre_all = frozenset()
    if r[11]:
        a, _, b = r[11].partition(";")
        q.pre_any = frozenset(int(x) for x in a.split(",") if x); q.pre_all = frozenset(int(x) for x in b.split(",") if x)
    ALL[k] = q
    q.ok = False
    if not st or not r[5]: why["no giver place"] += 1; continue
    if not tp: why["no hand-in place"] += 1; continue
    if "r" in kind: why["repeatable"] += 1; continue
    if "?" in kind or not (q.groups or q.deliver): why["objective place unknown"] += 1; continue
    if q.tag in ("R", "P"): why["raid or battleground"] += 1; continue
    q.st = st[0]
    q.giver = r[5].split(", ")[0]
    same = [p for p in tp if p[0] == q.st[0]]
    q.tp = (same or tp)[0]
    q.finisher = (r[6] or "").split(", ")[0]
    if any(all(land(p[0]) != land(q.st[0]) for p in g) for g in q.groups): why["done across the sea"] += 1; q.ok = "sea"; continue
    q.ok = True; why["in guides"] += 1
print(dict(why))

# ---------------------------------------------------------------------------------------------
LOG_MAX, LOG_HARD = 17, 19      # quests in the log while planning; and at most after moving steps
WIN = 5                         # quests up to this many levels above you
TI_HOLD = 10                    # hand-ins wait this much for things still to do nearby
FAR = 150.0                     # another zone
SPOT = 1.5                      # the same place (map percent)
def dist(a, b):
    if a is None or b is None: return 0.0
    if a[0] != b[0]:
        if CITY.get(a[0]) == b[0] or CITY.get(b[0]) == a[0]: return 60.0
        return FAR if land(a[0]) == land(b[0]) else FAR * 3
    return math.hypot(a[1] - b[1], (a[2] - b[2]) * 0.667)
def tag(q): return "%s #%d" % (q.name, q.id) if SHARED[q.name] > 1 else q.name
def need(q): return q.min or max(1, q.lvl - 4)

class Step:
    __slots__ = ("kind", "q", "at", "end")
    def __init__(s, kind, q, at, end=None): s.kind, s.q, s.at, s.end = kind, q, at, end or at
def tour(q, pos):
    """the objectives from here: (first spot, last spot, walking in between), nearest next"""
    left, first, cur, w = list(q.groups), None, pos, 0.0
    while left:
        g, p = min(((g, p) for g in left for p in g), key=lambda t: dist(cur, t[1]) if cur else 0)
        left.remove(g)
        if first is None: first = p
        else: w += dist(cur, p)
        cur = p
    return first, cur, w

def plan(qs, zone, dungeon=False):
    """-> (steps, level after the k-th hand-in)"""
    ids = {q.id for q in qs}
    lv = sorted(q.lvl for q in qs)
    L = max(min(need(q) for q in qs), lv[len(lv) // 10] - 2)
    done, log, ready, remaining = set(), [], [], list(qs)
    pos, steps, force, prof = None, [], False, [L]
    def pre_ok(q):
        if force: return True
        if not (q.pre_all & ids) <= done: return False
        a = q.pre_any & ids
        return not a or bool(a & done)
    def can_take(q, here):
        if len(log) + len(ready) >= LOG_MAX: return False
        if need(q) > L + 0.5 or q.lvl > L + (WIN + 2 if here else WIN): return False
        if any(t.name == q.name for t in log + ready): return False
        return pre_ok(q)
    def accept(q):
        steps.append(Step("accept", q, q.st)); remaining.remove(q)
        (log if q.groups else ready).append(q)
    def turnin(q):
        nonlocal L
        steps.append(Step("turnin", q, q.tp)); ready.remove(q); done.add(q.id)
        L += 1 / 6.0; prof.append(L)              # about 6 quests of your level make a level
    def do(q):
        nonlocal pos
        a, b, _ = tour(q, pos)
        steps.append(Step("do", q, a, b)); log.remove(q); ready.append(q); pos = b
    guard = 0
    while (remaining or log or ready) and guard < 6000:
        guard += 1
        tasks = []
        takeable = [q for q in remaining if can_take(q, False)]
        hold = TI_HOLD if (log or takeable) and len(log) + len(ready) < LOG_MAX - 1 else 0
        away = pos is not None and pos[0] != zone
        for q in ready: tasks.append((dist(pos, q.tp) + hold + (60 if away and q.tp[0] == zone else 0), "t", q, q.tp))
        for q in log:
            a, b, w = tour(q, pos)
            tasks.append((dist(pos, a) + 0.15 * min(w, 60) + (60 if q.inside else 0), "d", q, a))
        for q in takeable: tasks.append((dist(pos, q.st) + (60 if away and q.st[0] == zone else 0), "a", q, q.st))
        best = min(tasks, key=lambda t: (t[0], t[2].id)) if tasks else None
        if best is None or (best[0] >= 60 and remaining and not dungeon):
            # nothing to do nearby: a level or so more opens the zone's next quests before a trip away
            more = [max(need(q) - 0.5, q.lvl - WIN) for q in remaining if pre_ok(q) and not any(t.name == q.name for t in log + ready)]
            up = min(more) if more else None
            if up is not None and L < up <= L + (1.6 if best else 60) and len(log) + len(ready) < LOG_MAX:
                L = up; prof[-1] = L; continue
            if best is None:
                if not force: force = True
                else: L += 1; prof[-1] = L
                continue
        _, kind, q, sp = best
        pos = sp
        # everything at this spot: hand-ins, then pick-ups, then objectives right here
        for t in [t for t in ready if dist(sp, t.tp) < SPOT]: turnin(t)
        for t in sorted([t for t in remaining if dist(sp, t.st) < SPOT], key=lambda t: (t.lvl, t.name)):
            if can_take(t, True): accept(t)
        for t in [t for t in ready if t.deliver and dist(sp, t.tp) < SPOT]: turnin(t)
        if kind == "d":
            if q in log: do(q)
            here_ = pos
            for t in [t for t in log if any(dist(sp, p) < 3 for g in t.groups for p in g) and (len(t.groups) == 1)]:
                steps.append(Step("do", t, min((p for g in t.groups for p in g), key=lambda p: dist(sp, p)))); log.remove(t); ready.append(t)
            pos = here_
    return steps, prof

# ---- shorten ----
def walk(steps): return sum(dist(a.end, b.at) for a, b in zip(steps, steps[1:]))
def valid(steps, ids, prof, forced):
    """in order, and never more in the log than fits"""
    acc, did, tin, n = set(), set(), set(), 0
    names = collections.Counter()
    for s in steps:
        q = s.q
        if s.kind == "accept":
            if q.id not in forced:
                if not (q.pre_all & ids) <= tin: return False
                a = q.pre_any & ids
                if a and not a & tin: return False
                if need(q) > prof[min(len(tin), len(prof) - 1)] + 0.5: return False
            if names[q.name]: return False
            names[q.name] += 1; acc.add(q.id); n += 1
            if n > LOG_HARD: return False
        elif s.kind == "do":
            if q.id not in acc: return False
            did.add(q.id)
        else:
            if q.id not in acc or (q.groups and q.id not in did): return False
            tin.add(q.id); n -= 1; names[q.name] -= 1
    return True
def visits(steps):
    out, i = [], 0
    while i < len(steps):
        j = i + 1
        while j < len(steps) and steps[j].kind != "do" and steps[i].kind != "do" and dist(steps[j].at, steps[i].at) < SPOT: j += 1
        out.append((i, j)); i = j
    return out
def shorten(steps, prof, rounds=60):
    ids = {s.q.id for s in steps}
    forced = set()
    # the ones the plan itself had to take out of order stay as they are
    tin = set()
    for s in steps:
        if s.kind == "turnin": tin.add(s.q.id)
        if s.kind == "accept":
            a = s.q.pre_any & ids
            if not (s.q.pre_all & ids) <= tin or (a and not a & tin) or need(s.q) > prof[min(len(tin), len(prof) - 1)] + 0.5: forced.add(s.q.id)
    if not valid(steps, ids, prof, forced): return steps
    def d3(a, b): return dist(a.end, b.at) if a and b else 0.0
    for _ in range(rounds):
        moved = False
        V = visits(steps)
        # a visit whose steps can all join other visits to the same place: one stop fewer
        for (i, j) in V:
            if steps[i].kind == "do": continue
            others = [(a, b) for a, b in V if (a, b) != (i, j) and steps[a].kind != "do" and dist(steps[a].at, steps[i].at) < SPOT]
            if not others: continue
            for (a, b) in sorted(others, key=lambda v: abs(v[0] - i)):
                blk, rest = steps[i:j], steps[:i] + steps[j:]
                ins = b if a < i else a - (j - i)
                # hand-ins first there, then pick-ups
                new = rest[:ins] + blk + rest[ins:]
                if walk(new) < walk(steps) - 0.01 and valid(new, ids, prof, forced): steps = new; moved = True; break
            if moved: break
            # or split between the visits before and after
            new = steps[:i] + steps[j:]
            before = [v for v in others if v[0] < i]; after = [v for v in others if v[0] > i]
            if before and after:
                early = [s for s in steps[i:j] if s.kind == "accept"]; late = [s for s in steps[i:j] if s.kind == "turnin"]
                a1, b1 = before[-1]; a2 = after[0][0] - (j - i)
                new = steps[:i] + steps[j:]
                new = new[:a2] + late + new[a2:]
                new = new[:b1] + early + new[b1:]
                if walk(new) < walk(steps) - 0.01 and valid(new, ids, prof, forced): steps = new; moved = True; break
        if moved: continue
        # a visit (or a few in a row) that fits better somewhere else
        best = None
        n = len(steps)
        for vi in range(len(V)):
            for ln in (1, 2, 3):
                if vi + ln > len(V): break
                i, j = V[vi][0], V[vi + ln - 1][1]
                p, x = steps[i - 1] if i else None, steps[j] if j < n else None
                gain = d3(p, steps[i]) + d3(steps[j - 1], x) - d3(p, x)
                if gain < 2: continue
                for a, _ in V + [(n, n)]:
                    if i <= a <= j: continue
                    u, w = steps[a - 1] if a else None, steps[a] if a < n else None
                    delta = d3(u, steps[i]) + d3(steps[j - 1], w) - d3(u, w) - gain
                    if delta < -2: 
                        if best is None or delta < best[0]:
                            blk, rest = steps[i:j], steps[:i] + steps[j:]
                            b = a if a < i else a - (j - i)
                            new = rest[:b] + blk + rest[b:]
                            if valid(new, ids, prof, forced): best = (delta, new)
        if best: steps = best[1]; continue
        break
    return steps

# ---- add the group, class and dungeon quests ----
def insert_extras(steps, prof, extras, zone):
    ids = {s.q.id for s in steps} | {q.id for q in extras}
    def lv_at():
        out, k = [], 0
        for s in steps:
            out.append(prof[min(k, len(prof) - 1)])
            if s.kind == "turnin": k += 1
        out.append(prof[min(k, len(prof) - 1)])
        return out
    def detour(i, at, end):
        a = steps[i - 1].end if i else None
        b = steps[i].at if i < len(steps) else None
        return (dist(a, at) if a else 0) + (dist(end, b) if b else 0) - (dist(a, b) if a and b else 0)
    def first_ok(q):
        """after the hand-ins it needs, and once you're high enough"""
        tin = {s.q.id: i for i, s in enumerate(steps) if s.kind == "turnin"}
        lo = 0
        for p in q.pre_all & ids: lo = max(lo, tin.get(p, len(steps) - 1) + 1)
        a = [tin[p] + 1 for p in q.pre_any & ids if p in tin]
        if q.pre_any & ids: lo = max(lo, min(a) if a else len(steps))
        lv = lv_at()
        want = max(need(q) - 0.5, q.lvl - WIN)
        k = bisect.bisect_left(lv, want)
        return max(lo, min(k, len(steps)))
    def name_free(q, i):
        """not while another quest of the same name is in the log"""
        held = False
        for s in steps[:i]:
            if s.q.name == q.name: held = s.kind != "turnin"
        return not held
    def put(q, lo, kind, at, end=None, hi=None):
        n = len(steps)
        lo = min(lo, n)
        c = [(detour(i, at, end or at) + 0.02 * (i - lo), i) for i in range(lo, (hi if hi is not None else n) + 1)]
        _, i = min(c)
        steps.insert(i, Step(kind, q, at, end)); return i
    todo, placed = sorted(extras, key=lambda q: (q.lvl, q.id)), {s.q.id for s in steps}
    order = []
    while todo:                                   # earlier quests first
        nxt = [q for q in todo if not ((q.pre_all | q.pre_any) & {t.id for t in todo if t is not q})] or todo[:1]
        q = nxt[0]; todo.remove(q); order.append(q)
    waves = []                                    # dungeon quests: together, one run
    for q in order:
        if q.inside:
            w = next((w for w in waves if w[0].inside == q.inside and not any((q.pre_all | q.pre_any) & {t.id} for t in w)), None)
            if w: w.append(q)
            else: waves.append([q])
            continue
        i = put(q, max(first_ok(q), next((k + 1 for k in range(len(steps) - 1, -1, -1) if steps[k].q.name == q.name), 0)), "accept", q.st)
        if q.groups:
            a, b, _ = tour(q, steps[i].at)
            i = put(q, i + 1, "do", a, b)
        put(q, i + 1, "turnin", q.tp)
    for w in waves:
        last = 0
        for q in w:
            i = put(q, first_ok(q), "accept", q.st); last = max(last + (1 if i <= last else 0), i)
        ent = w[0].groups[0][0]
        n = len(steps)
        c = [(detour(i, ent, ent), i) for i in range(last + 1, n + 1)]
        _, i = min(c)
        for q in w: steps.insert(i, Step("do", q, ent)); i += 1
        for q in w: put(q, i, "turnin", q.tp)
    return steps

out = ["-- QUESTrightRoutes.lua: zone and dungeon guides (pick up, do, turn in), built by tools/build_routes.py",
       "-- from QUESTrightData.lua (derived from QuestieDB, GNU GPL v3). Our own ordering.",
       "QUESTRIGHT_ROUTES = {"]
def text(steps, zone, dungeon=None):
    lines, away = [], False
    for s in steps:
        if s.at[0] != NUM.get(zone) and not away and not dungeon:
            away = True
            if all(t.at[0] != NUM.get(zone) for t in steps[steps.index(s):]): lines.append("# From here on it's outside %s: do these on your way out." % zone)
        z = ZN[s.at[0]]
        if s.kind == "accept": lines.append("accept %s | %s %.1f %.1f | %s" % (tag(s.q), z, s.at[1], s.at[2], s.q.giver))
        elif s.kind == "do": lines.append("do %s | %s %.1f %.1f" % (tag(s.q), z, s.at[1], s.at[2]))
        else: lines.append("turnin %s | %s %.1f %.1f%s" % (tag(s.q), z, s.at[1], s.at[2], (" | " + s.q.finisher) if s.q.finisher else ""))
        if s.at[0] == NUM.get(zone): away = False
    return lines
def emit(gname, fac, lines):
    out.append('{ name = "%s", faction = "%s", text = [==[\n%s\n]==] },' % (gname.replace('"', ""), fac, "\n".join(lines)))
CLEAN = lambda q: q.tag is None and not q.special
only = os.environ.get("ZONE")
def zone_guide(job):
    mp, fac, label = job
    zone, stat = ZN[mp], collections.Counter()
    qs = [q for q in ALL.values() if q.ok is True and q.st[0] == mp and q.fac in ("B", fac)]
    if len(qs) < 12: return None
    extra = set()
    if mp in CITY:
        # a city: what's done there or just outside, and deliveries to take along when you leave.
        # What's done far away isn't a city route.
        near = {mp, CITY[mp]}
        gone = {q.id for q in qs if q.groups and not all(any(p[0] in near for p in g) for g in q.groups)}
        while True:
            more = {q.id for q in qs if q.id not in gone and ((q.pre_all & gone) or (q.pre_any and q.pre_any <= gone))}
            if not more: break
            gone |= more
        qs = [q for q in qs if q.id not in gone]; stat["done far from its city"] += len(gone)
        extra = {q.id for q in qs if q.tp[0] not in near}
    # the solo route: what everyone can do, and nothing that waits for a quest that isn't
    ids = {q.id for q in qs}
    bad = lambda p: p not in ids and (p not in ALL or ALL[p].ok is not True or not CLEAN(ALL[p]))
    extra |= {q.id for q in qs if not CLEAN(q) or any(bad(p) for p in q.pre_all) or (q.pre_any and all(bad(p) for p in q.pre_any))}
    while True:
        more = {q.id for q in qs if q.id not in extra and ((q.pre_all & extra) or (q.pre_any and all(p in extra or bad(p) for p in q.pre_any)))}
        if not more: break
        extra |= more
    main = [q for q in qs if q.id not in extra]
    if main:
        steps, prof = plan(main, mp)
        w0 = walk(steps); steps = shorten(steps, prof); stat["before"] += round(w0); stat["after"] += round(walk(steps))
    else: steps, prof = [], [min(need(q) for q in qs)]
    steps = insert_extras(steps, prof, [q for q in qs if q.id in extra], mp)
    lv = sorted(q.lvl for q in (main if len(main) >= 8 else qs))
    lo = max(1, lv[len(lv) // 20], min(need(q) for q in (main or qs)))
    gname = "%s %d-%d quests (%s)" % (zone, lo, max(lo, lv[len(lv) * 19 // 20]), label)
    lines = ["# Zone guide for %s (%s): pick up quests, do them, turn them in." % (zone, label),
             "# Quest data: derived from QuestieDB (GPL v3). Our own ordering."] + text(steps, zone)
    stat["guides"] += 1; stat["quests"] += len(qs); stat["solo"] += len(main)
    return gname, fac, lines, stat, "%-48s %3d quests, %3d for everyone" % (gname, len(qs), len(main))

# ---- dungeons: its quests, the ones that lead to them, and one trip inside ----
src = open(addon, encoding="utf-8").read()
ent = {}
for m in re.finditer(r'\{ "([^"]+)", \d+, \d+, (?:nil|"[AH]"), "[^"]*",\s*"(?:[^"\\]|\\.)*",\s*\{ "([^"]+)", ([\d.]+), ([\d.]+) \} \}', src):
    ent[m.group(1)] = (NUM[m.group(2)], float(m.group(3)), float(m.group(4)))
CHAIN = 14
def lead_up(q, seen):
    """the quests before this one, first part first; None when one of them can't be done by the guide"""
    out_ = []
    def add(x):
        if x.id in seen or x in out_: return True
        for p in sorted(x.pre_all):
            if p not in ALL or not ALL[p].ok or not add(ALL[p]): return False
        a = [ALL[p] for p in sorted(x.pre_any) if p in ALL and ALL[p].ok]
        if x.pre_any:
            if not a: return False
            if not any(y.id in seen or y in out_ for y in a) and not add(a[0]): return False
        out_.append(x); return True
    return out_ if add(q) and len(out_) <= CHAIN else None
def dungeon_guide(job):
    dname, fac, label = job
    idl = [int(x) for x in (DUN[dname] or "").split(",") if x]
    mine = [ALL[i] for i in idl if i in ALL and ALL[i].fac in ("B", fac) and ALL[i].ok]
    if not mine or all(q.special for q in mine): return None       # (nothing, or only for one class, race or profession)
    seen, qs = set(), []
    for q in mine:
        ch = lead_up(q, seen)
        if ch is None or any(x.fac not in ("B", fac) for x in ch): ch = [q] if q.id not in seen else []
        for x in ch: seen.add(x.id); qs.append(x)
    steps, prof = plan(qs, ent[dname][0], dungeon=True)
    steps = shorten(steps, prof)
    lines = ["# Dungeon guide for %s (%s): the quests that lead there, its own quests, then hand them in." % (dname, label),
             "# Quest data: derived from QuestieDB (GPL v3). Our own ordering."]
    body = text(steps, "", dungeon=dname)
    k = next((i for i, s in enumerate(steps) if s.kind == "do" and s.q.inside), None)
    if k is not None: body.insert(k, "goto %s %.1f %.1f | %s entrance" % (ZN[ent[dname][0]], ent[dname][1], ent[dname][2], dname))
    lv = sorted(q.lvl for q in mine)
    gname = "%s quests %d-%d (%s)" % (dname, lv[0], lv[-1], label)
    return gname, fac, lines + body, {"dungeon guides": 1}, "%-48s %3d quests (%d lead there)" % (gname, len(mine), len(qs) - len(mine))
SIDES = (("A", "Alliance"), ("H", "Horde"))
if __name__ == "__main__":
    jobs = [(zone_guide, (mp, f, l)) for mp in sorted(ZN) for f, l in SIDES if not only or ZN[mp] == only]
    if not only: jobs += [(dungeon_guide, (d, f, l)) for d in ent for f, l in SIDES]
    total = collections.Counter()
    with multiprocessing.get_context("fork").Pool(4) as pool:
        for r in [pool.apply_async(f, (j,)) for f, j in jobs]:
            g = r.get()
            if not g: continue
            emit(*g[:3]); total.update(g[3])
            if "-v" in sys.argv: print(g[4])
    out.append("}")
    print(dict(total))
    open(outfile, "w", encoding="utf-8").write("\n".join(out) + "\n")
