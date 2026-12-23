#!/usr/bin/env python3
"""Simulated co-op: a leader and followers play a built-in guide together, each doing exactly what
their own addon tells them, each at their own speed. Reports how often a follower was left behind
(the party moved on while they still had something to do), and whether anyone gets stuck.
   coop_play.py "Durotar" H [players] [seed] [steps]      (QR_ADDON=folder: another version)"""
import os, sys, random, collections, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt
zone, side = sys.argv[1], sys.argv[2]
players = int(sys.argv[3]) if len(sys.argv) > 3 else 2
seed = int(sys.argv[4]) if len(sys.argv) > 4 else 1
maxsteps = int(sys.argv[5]) if len(sys.argv) > 5 else 60   # (-v after them: what happened)
rnd = random.Random(seed)
names = ["Alice", "Bob", "Carol", "Dave"][:players]
src = open(os.path.join(tt.ADDON, "QUESTrightRoutes.lua"), encoding="utf-8").read()
name = re.search(r'name = "(%s \d+-\d+ quests \([^)]*\))", faction = "%s"' % (re.escape(zone), side), src).group(1)
lo = max(int(re.search(r"(\d+)-(\d+) ", name).group(1)), 12)
T = tt.Team(names, levels={n: lo for n in names})
for n in names:
    L = T.clients[n][0]
    L.execute("MOCK.player.faction = '%s'; UnitClass = function() return 'Warrior', 'WARRIOR', 1 end; local d = FQ_DBView(); d.modeChosen = true; d.seenWizard = true; d.teamFollow = true" % ("Horde" if side == "H" else "Alliance"))
T.set_party(names, "Alice"); T.pump(6)
T.clients["Alice"][0].execute("FQ_StartGuideByName(%r); FQ_OpenGuide()" % name); T.pump(20)
LOGI = "local function LOGI(k, id) for i, q in ipairs(MOCK.questLog) do if q.title == k and (not id or q.questID == id) then return i, q end end end "
def step(n):
    r = T.clients[n][0].execute("local r, i = FQ_RouteSnapshot() local s = r[i] if not s then return 0, #r end local t = FQ_ObjectiveTarget and s.stage == 2 and FQ_ObjectiveTarget(s) or s return i, #r, s.stage or 0, s.key or '', s.qid or 0, t.map, t.x, t.y, t.pickup and 1 or 0")
    return r if r[0] else None
def act(n, st):
    """do what the addon says, once you're there. True: something happened"""
    L = T.clients[n][0]; i, total, stage, key, qid, m, x, y, pick = st
    if stage == 1 or pick:
        id_ = qid or L.execute("for id, r in pairs(QUESTRIGHT_DATA) do if r[1] == %r and (r[4] == '' or r[4] == '%s') then return id end end" % (key, side)) or 900000
        if L.execute(LOGI + "return LOGI(%r) ~= nil or MOCK.completed[%d] == true" % (key, id_)): return False
        if L.execute("return FQ_PickupBlocked(%r, nil, %s) ~= nil" % (key, qid or "nil")): return False
        L.execute("""local d = QUESTRIGHT_DATA[%d]; local talk = d and #d >= 12 and (d[12] or ''):find('d')
          table.insert(MOCK.questLog, { title = %r, level = %d, questID = %d, complete = (d and #d < 12 and nil) or nil, objectives = talk and {} or { { text = 'Thing: 0/8', type = 'monster', finished = false } } })
          MOCK.event('QUEST_ACCEPTED', #MOCK.questLog, %d); MOCK.event('QUEST_LOG_UPDATE')""" % (id_, key, lo, id_, id_))
        return True
    if stage == 2:
        r = L.execute(LOGI + """local i, q = LOGI(%r, %s) if not q or not q.objectives[1] or q.complete then return false end
          local o = q.objectives[1]; local have = math.min(8, tonumber(o.text:match('(%%d+)/')) + %d); o.text = 'Thing: ' .. have .. '/8'; o.finished = have == 8; q.complete = have == 8 and true or nil
          MOCK.event('QUEST_LOG_UPDATE') return true""" % (key, qid or "nil", rnd.randint(1, 4)))
        return bool(r)
    if stage == 3:
        return bool(L.execute(LOGI + """local i, q = LOGI(%r, %s) if not q or (q.objectives[1] and not q.complete) then return false end
          table.remove(MOCK.questLog, i); MOCK.completed[q.questID] = true; MOCK.dialogTitle = q.title; MOCK.event('QUEST_COMPLETE'); MOCK.event('QUEST_TURNED_IN', q.questID, 100, 0)
          MOCK.event('QUEST_REMOVED', q.questID); MOCK.event('QUEST_LOG_UPDATE') return true""" % (key, qid or "nil")))
    return False
def todo(n, key, qid, stage):
    """does this player still have this step to do, and could they?"""
    L = T.clients[n][0]; q = qid or "nil"
    if stage == 1: return bool(L.execute(LOGI + "return not LOGI(%r, %s) and not (%s and MOCK.completed[%s]) and not FQ_PickupBlocked(%r, nil, %s)" % (key, q, q, q, key, q)))
    if stage == 2: return bool(L.execute(LOGI + "local i, x = LOGI(%r, %s) return x ~= nil and x.objectives[1] ~= nil and not x.complete" % (key, q)))
    return bool(L.execute(LOGI + "local i, x = LOGI(%r, %s) return x ~= nil and (x.complete or not x.objectives[1])" % (key, q)))
speed = {n: rnd.uniform(18, 26) for n in names}      # yards per half second, near enough (mounted; keeps the run short)
lazy = {n: rnd.uniform(0.25, 0.8) for n in names}    # how often they do something when they're there
pos = {n: list(T.clients[n][0].execute("return MOCK.player.map, MOCK.player.x, MOCK.player.y")) for n in names}
stat = collections.Counter(); last = step("Alice"); since = 0; clock = 0; apart = 0
while last and last[0] and last[0] <= maxsteps and clock < 6000:
    for n in names:
        st = step(n)
        if not st or not st[0]: continue
        m, x, y = st[5], st[6], st[7]
        if m != pos[n][0]: pos[n] = [m, x, y]         # (flights and boats: just arrive)
        dx, dy = x - pos[n][1], y - pos[n][2]; d = (dx * dx + dy * dy) ** .5; s = speed[n] * 2 / 4500.0
        there = d <= max(s, 0.006)
        if not there: pos[n][1] += dx / d * s; pos[n][2] += dy / d * s
        elif rnd.random() < lazy[n]:
            pos[n][1], pos[n][2] = x, y
            act(n, st)
        T.clients[n][0].execute("MOCK.player.map, MOCK.player.x, MOCK.player.y = %d, %r, %r" % tuple(pos[n]))
    T.pump(1); clock += 1
    now = step("Alice")
    if now and now[0] and (now[0] != last[0] or now[3:5] != last[3:5]):
        if last[2]:
            stat["steps"] += 1
            for n in names[1:]:
                if todo(n, last[3], last[4], last[2]):
                    if "-v" in sys.argv: print("  %ds: %s left behind at step %d (%s %s #%s), %s; log: %s" % (clock, n, last[0], ("", "accept", "do", "hand in")[last[2]], last[3], last[4], T.clients["Alice"][0].execute("return MOCK.chat and MOCK.chat[#MOCK.chat] or ''"), step(n)))
                    stat[("", "left behind: pick-up", "left behind: objectives", "left behind: hand-in")[last[2]]] += 1
        since = 0
    else: since += 1
    if now and now[0] and not now[2]: T.slash("Alice", "next")
    if since > 700: print("STUCK", name, last[:5]); stat["STUCK"] += 1; break
    last = now
done = {n: T.clients[n][0].execute("local c = 0 for _ in pairs(MOCK.completed) do c = c + 1 end return c") for n in names}
errs = sum(len(dict(G.MOCK.errors)) for L, G in T.clients.values())
for n, (L, G) in T.clients.items():
    for k in dict(G.MOCK.errors): print("ERROR", n, k[:300])
print("%-22s %s players seed %d: %4d s, %d steps, left behind: %d pick-ups, %d objectives, %d hand-ins; quests done %s%s" % (zone, players, seed, clock, stat["steps"],
    stat["left behind: pick-up"], stat["left behind: objectives"], stat["left behind: hand-in"], "/".join(str(done[n]) for n in names), "; STUCK" if stat["STUCK"] else ""))
