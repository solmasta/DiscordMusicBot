#!/usr/bin/env python3
"""Simulated test (0.9.82): the party keeps together. The leader's step waits for partners who are
with them and can do it, moves on at once when they have, and never waits for someone who is
offline, far away, on their own route, can't do the step or makes no progress. Meanwhile each
player's arrow and text say something that's useful for them. Mock clients only."""
import os, sys, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt

def steps(T, n):
    r = T.clients[n][0].execute("local r, i = FQ_RouteSnapshot() local s = r[i] or {} return i, #r, s.stage or 0, s.key or s.title or '', s.qid, s.map, s.x, s.y, s.npc")
    return r
def at(T, n): return steps(T, n)[0]
def accept(T, n, key, qid, objs=2):
    L = T.clients[n][0]
    o = ",".join("{ text = 'Thing %d: 0/8', type = 'monster', finished = false }" % (i + 1) for i in range(objs))
    L.execute("table.insert(MOCK.questLog, { title = %r, level = 5, questID = %d, complete = nil, objectives = { %s } }); MOCK.event('QUEST_ACCEPTED', #MOCK.questLog, %d); MOCK.event('QUEST_LOG_UPDATE')" % (key, qid, o, qid))
def progress(T, n, qid, have, total=8):
    T.clients[n][0].execute("for _, q in ipairs(MOCK.questLog) do if q.questID == %d then for i, o in ipairs(q.objectives) do o.text = 'Thing ' .. i .. ': %d/%d'; o.finished = %s end q.complete = %s end end MOCK.event('QUEST_LOG_UPDATE')"
        % (qid, have, total, "true" if have >= total else "false", "true" if have >= total else "nil"))
def turnin(T, n, qid):
    T.clients[n][0].execute("""for i, q in ipairs(MOCK.questLog) do if q.questID == %d then table.remove(MOCK.questLog, i); MOCK.completed[%d] = true
        MOCK.dialogTitle = q.title; MOCK.event('QUEST_COMPLETE'); MOCK.event('QUEST_TURNED_IN', %d, 100, 0); MOCK.event('QUEST_REMOVED', %d) break end end MOCK.event('QUEST_LOG_UPDATE')""" % ((qid,) * 4))
def place(T, n, m, x, y): T.clients[n][0].execute("MOCK.player.map, MOCK.player.x, MOCK.player.y = %d, %r, %r" % (m, x, y))
def txt(T, n, what): return re.sub(r"\|c%x{8}|\|c[0-9a-f]{8}|\|r", "", str(T.clients[n][0].execute("FQ_GuideRefresh() return ForeverQuestingGuide.%s:GetText()" % what)))
def arrow(T, n):
    T.clients[n][1].MOCK.advance(1.1)
    return "%s / %s" % T.clients[n][0].execute("return ForeverQuestingArrow.title:GetText(), ForeverQuestingArrow.dist:GetText()")
def target(T, n): return T.clients[n][0].execute("local r, i = FQ_RouteSnapshot() local s = FQ_ObjectiveTarget(r[i]) or r[i] return string.format('%d:%.3f:%.3f', s.map, s.x, s.y)")

# a short route with one quest from pick-up to hand-in, then another
Q1, Q2 = ("Sarkoth", 790), ("Lazy Peons", 5441)
def team(names=("Alice", "Bob"), guide=True, blocked=False):
    T = tt.Team(list(names), levels={n: 6 for n in names})
    T.party_addon_ok = not blocked
    T.set_party(names, "Alice"); T.pump(8)
    ids = T.clients["Alice"][0].execute("local a, b for id, r in pairs(QUESTRIGHT_DATA) do if r[1] == 'Vile Familiars' then a = a or id end if r[1] == 'Lazy Peons' then b = b or id end end return a, b")
    global A1, A2
    A1, A2 = ("Vile Familiars", 792), ("Lazy Peons", 5441)
    for n in names: T.clients[n][0].execute("MOCK.completed[788] = true; MOCK.completed[4641] = true; FQ_OpenGuide()"); T.slash(n, "done")
    T.clients["Alice"][0].execute("""FQ_DBView().activeGuide = %s; FQ_SetMirroredRoute({
      { map = 1411, x = 0.422, y = 0.684, stage = 1, key = 'Vile Familiars', qid = 792, npc = 'Zureetha Fargaze' },
      { map = 1411, x = 0.451, y = 0.571, stage = 2, key = 'Vile Familiars', qid = 792 },
      { map = 1411, x = 0.422, y = 0.684, stage = 3, key = 'Vile Familiars', qid = 792, npc = 'Zureetha Fargaze' },
      { map = 1411, x = 0.446, y = 0.688, stage = 1, key = 'Lazy Peons', qid = 5441, npc = 'Foreman Thazz\\'ril' },
      { map = 1411, x = 0.460, y = 0.600, stage = 2, key = 'Lazy Peons', qid = 5441 },
      { map = 1411, x = 0.446, y = 0.688, stage = 3, key = 'Lazy Peons', qid = 5441, npc = 'Foreman Thazz\\'ril' } }, 1)""" % ("{ kind = 'quest', name = 'Our own guide' }" if guide else "nil"))
    for n in names: place(T, n, 1411, 0.422, 0.684)
    T.pump(10)
    return T

T = team(); check = T.check
check(at(T, "Alice") == 1 and at(T, "Bob") == 1, "both start on the pick-up (%s, %s)" % (at(T, "Alice"), at(T, "Bob")))
# --- picking up
accept(T, "Alice", *A1); T.pump(3)
check(at(T, "Alice") == 1, "Alice has the quest, Bob doesn't yet: the step waits (%s)" % at(T, "Alice"))
h = txt(T, "Alice", "how"); print("   Alice:", h, "|", arrow(T, "Alice"))
check("Waiting for Bob" in h and "Accept" not in h, "Alice's guide says so instead of telling her to accept it again")
check("Waiting for Bob" in arrow(T, "Alice"), "and so does her arrow")
accept(T, "Bob", *A1); T.pump(3)
check(at(T, "Alice") == 2 and at(T, "Bob") == 2, "Bob has it too: on to the next step within 3 seconds (%s, %s)" % (at(T, "Alice"), at(T, "Bob")))
# --- doing
place(T, "Alice", 1411, 0.451, 0.571); place(T, "Bob", 1411, 0.440, 0.590); T.pump(6)
progress(T, "Bob", 792, 3); progress(T, "Alice", 792, 8); T.pump(4)
check(at(T, "Alice") == 2, "Alice is done, Bob has 3/8: the step waits (%s)" % at(T, "Alice"))
h, a = txt(T, "Alice", "how"), arrow(T, "Alice"); print("   Alice:", h, "|", a, "|", txt(T, "Alice", "sub"))
check("Bob (3/8" in h and "Help Bob (3/8" in a, "Alice is told to help Bob, with his count")
check(target(T, "Alice") == "1411:0.440:0.590", "and her arrow leads to him (%s)" % target(T, "Alice"))
place(T, "Bob", 1411, 0.445, 0.560); T.pump(2)
check(target(T, "Alice") == "1411:0.445:0.560", "and follows him when he moves (%s)" % target(T, "Alice"))
hb, ab = txt(T, "Bob", "how"), arrow(T, "Bob"); print("   Bob:", hb, "|", ab, "|", target(T, "Bob"))
check("Alice's spot" not in hb and target(T, "Bob") != "1411:0.445:0.560", "Bob's arrow goes by his own objectives, not to himself")
progress(T, "Bob", 792, 8); T.pump(3)
check(at(T, "Alice") == 3 and at(T, "Bob") == 3, "Bob is done too: on to the hand-in (%s, %s)" % (at(T, "Alice"), at(T, "Bob")))
# --- handing in
place(T, "Alice", 1411, 0.422, 0.684); place(T, "Bob", 1411, 0.422, 0.690); turnin(T, "Bob", 792); T.pump(3)
hb = txt(T, "Bob", "how"); print("   Bob:", hb, "|", arrow(T, "Bob"))
check("handed in" in hb and "Turn in" not in hb, "Bob handed it in first: he's told to stay with Alice, not to hand it in again")
turnin(T, "Alice", 792); T.pump(3)
check(at(T, "Alice") == 4 and at(T, "Bob") == 4, "both handed in: on to the next quest (%s, %s)" % (at(T, "Alice"), at(T, "Bob")))
# --- quick: both already have done what's next
accept(T, "Bob", *A2); accept(T, "Alice", *A2); progress(T, "Alice", 5441, 8); progress(T, "Bob", 5441, 8); T.pump(4)
check(at(T, "Alice") == 6 and at(T, "Bob") == 6, "steps everyone has done already go by at once (%s, %s)" % (at(T, "Alice"), at(T, "Bob")))
T.finish(exit=False); ok = T.ok

# --- nobody is waited for without reason
def waiting(change, why, secs=6, ready=True, step=2):
    global ok
    T = team(); accept(T, "Alice", *A1); accept(T, "Bob", *A1); T.pump(4)
    progress(T, "Bob", 792, 2); T.pump(2)
    change(T); progress(T, "Alice", 792, 8); T.pump(secs)
    T.check(at(T, "Alice") == 3, "%s: Alice moves on (%s)" % (why, at(T, "Alice")))
    T.finish(exit=False); ok = ok and T.ok
    return T
waiting(lambda T: T.logout("Bob"), "Bob is offline")
waiting(lambda T: (place(T, "Bob", 1411, 0.75, 0.10), T.pump(62)), "Bob is far away")
waiting(lambda T: (place(T, "Bob", 1413, 0.5, 0.5), T.pump(62)), "Bob is in another zone")
waiting(lambda T: T.clients["Bob"][0].execute("FQ_SetQuestMode('solo')"), "Bob plays on his own route")
waiting(lambda T: T.slash("Alice", "team wait off"), "waiting is switched off")
T = team(); accept(T, "Alice", *A1); accept(T, "Bob", *A1); T.pump(4); progress(T, "Alice", 792, 8); T.pump(4)
T.check(at(T, "Alice") == 2, "waiting for Bob")
for i in range(1, 6): T.pump(100); progress(T, "Bob", 792, i)
T.pump(2); T.check(at(T, "Alice") == 2, "still waiting after 8 minutes, as Bob keeps making progress (%s)" % at(T, "Alice"))
T.pump(250); T.check(at(T, "Alice") == 3, "no progress for 4 minutes: Alice moves on (%s)" % at(T, "Alice"))
T.pump(5); hb = txt(T, "Bob", "how"); print("   Bob:", hb)
T.check("Not ready" in hb, "and Bob is told what he still has to finish")
T.finish(exit=False); ok = ok and T.ok
T = team(); accept(T, "Alice", *A1); accept(T, "Bob", *A1); T.pump(4); progress(T, "Alice", 792, 8); T.pump(4)
T.slash("Alice", "next"); T.pump(3)
T.check(at(T, "Alice") == 3 and at(T, "Bob") == 3, "Skip goes on without him, and stays there (%s, %s)" % (at(T, "Alice"), at(T, "Bob")))
T.finish(exit=False); ok = ok and T.ok

# --- a partner without the quest
T = team(); T.clients["Alice"][0].execute("FQ_DBView().autoShareTeam = false")
place(T, "Bob", 1411, 0.75, 0.10); T.pump(62); accept(T, "Alice", *A1); T.pump(4)
T.check(at(T, "Alice") == 2, "(setup) Bob was away when Alice took the quest")
place(T, "Bob", 1411, 0.430, 0.660); place(T, "Alice", 1411, 0.440, 0.600); T.pump(8)
hb, ab = txt(T, "Bob", "how"), arrow(T, "Bob"); print("   Bob:", hb, "|", ab, "|", txt(T, "Bob", "sub"))
T.check("Zureetha Fargaze" in hb and "Pick up: Vile Familiars" in ab and target(T, "Bob") == "1411:0.422:0.684", "Bob is close to the quest giver: his arrow and text send him there first")
accept(T, "Bob", *A1); T.pump(6)
T.check("Pick up" not in arrow(T, "Bob") and "don't have" not in txt(T, "Bob", "how"), "once he has it: on to what Alice is doing (%s)" % arrow(T, "Bob"))
T.finish(exit=False); ok = ok and T.ok
T = team(); T.clients["Bob"][0].execute("MOCK.completed[792] = true"); T.slash("Bob", "done"); T.pump(5)
hb = txt(T, "Bob", "how"); print("   Bob:", hb, "|", arrow(T, "Bob"))
T.check("already" in hb and "Accept" not in hb, "Bob did this quest long ago: not told to accept it")
accept(T, "Alice", *A1); T.pump(3)
T.check(at(T, "Alice") == 2, "and Alice doesn't wait for him to (%s)" % at(T, "Alice"))
hb = txt(T, "Bob", "how"); print("   Bob:", hb)
T.check("help Alice" in hb, "he's told to help her with it")
T.finish(exit=False); ok = ok and T.ok

# --- three players, party messages blocked (whispers only), a dungeon without positions
T = team(("Alice", "Bob", "Carol"), blocked=True)
accept(T, "Alice", *A1); accept(T, "Bob", *A1); T.pump(4)
T.check(at(T, "Alice") == 1, "three players, whispers only: waiting for Carol (%s)" % at(T, "Alice"))
T.check("Waiting for Carol" in txt(T, "Alice", "how"), "by name")
accept(T, "Carol", *A1); T.pump(4)
T.check([at(T, n) for n in ("Alice", "Bob", "Carol")] == [2, 2, 2], "then all three go on together (%s)" % [at(T, n) for n in ("Alice", "Bob", "Carol")])
T.finish(exit=False); ok = ok and T.ok
# --- no guide: the route is made from Alice's quest log, and made again when it changes
T = team(guide=False)
accept(T, "Alice", *A1); T.pump(6)
T.check(at(T, "Alice") == 1 and steps(T, "Alice")[2] == 1, "no guide: the new plan waits until Bob has the quest (%s)" % (steps(T, "Alice")[:4],))
accept(T, "Bob", *A1); T.pump(8)
a, b = steps(T, "Alice"), steps(T, "Bob")
T.check(a[2] == 2 and a[3] == "Vile Familiars" and b[:4] == a[:4], "then both go and do it (%s, %s)" % (a[:4], b[:4]))
progress(T, "Alice", 792, 8); T.pump(6); a, b = steps(T, "Alice"), steps(T, "Bob")
T.check(a[2] == 2 and b[:4] == a[:4], "Alice is done: her plan keeps the step until Bob is (%s, %s)" % (a[:4], b[:4]))
progress(T, "Bob", 792, 8); T.pump(8); a, b = steps(T, "Alice"), steps(T, "Bob")
T.check(a[2] == 3 and b[:4] == a[:4], "then the hand-in for both (%s, %s)" % (a[:4], b[:4]))
T.finish(exit=False); ok = ok and T.ok
sys.exit(0 if ok else 1)
