#!/usr/bin/env python3
"""Simulated test (0.9.82): quests with nothing to do ("go and talk to X") are ready to hand in, as
the game never flags them complete; quests whose objectives just aren't loaded yet are not. The
text for things inside a dungeon, dropped by a mob or sold by a vendor says so. A party leader
whose addon calls the same guide by another name doesn't restart ours. Mock client only."""
import os, sys, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt
T = tt.Team(["Alice"], levels={"Alice": 40}); check = T.check
L, G = T.clients["Alice"]
L.execute("FQ_DBView().modeChosen = true; FQ_DBView().seenWizard = true")
kind = lambda k: L.execute("local best for id, r in pairs(QUESTRIGHT_DATA) do if (r[12] or '') == %r and r[4] ~= 'A' and r[6] ~= '' and r[8] ~= '' and not FQ_SharedName(r[1]) and (not best or id < best) then best = id end end return best, QUESTRIGHT_DATA[best][1]" % k)
def log(title, qid, objs): L.execute("MOCK.questLog = { { title = %r, level = 20, questID = %d, complete = nil, objectives = { %s } } }; MOCK.event('QUEST_LOG_UPDATE')" % (title, qid, ",".join("{ text = %r }" % o for o in objs)))
def ready(title): return L.execute("local inLog, complete = FQ_StepState({ key = %r }) return inLog and complete and true or false" % title)
qid, name = kind("d")
log(name, qid, []); G.MOCK.advance(1.5)
check(ready(name), "a quest that's only a talk or delivery is ready to hand in at once (%s)" % name)
L.execute("FQ_SetMirroredRoute({ { map = 1411, x = 0.5, y = 0.5, stage = 2, key = %r }, { map = 1411, x = 0.6, y = 0.5, stage = 3, key = %r } }, 1); FQ_CheckProgress()" % (name, name))
check(L.execute("local r, i = FQ_RouteSnapshot() return r[i].stage") == 3, "so the guide goes on to the hand-in")
qid, name = kind("")
log(name, qid, []); G.MOCK.advance(5)
check(not ready(name), "a quest that has something to do isn't, when its objectives aren't there yet (%s)" % name)
log(name, qid, ["Thing: 0/8"]); G.MOCK.advance(2); log(name, qid, []); G.MOCK.advance(40)
check(not ready(name), "nor when they've been there and are gone for a moment")
log("Some New Quest", 999001, []); G.MOCK.advance(1); a = ready("Some New Quest"); G.MOCK.advance(2); ready("Some New Quest"); G.MOCK.advance(3)
check(not a and ready("Some New Quest"), "a quest not in the data: after a few seconds without any")
log("Another New Quest", 999002, ["Thing: 0/3"]); G.MOCK.advance(8)
check(not ready("Another New Quest"), "not while it has something to do")
# where things are: inside a dungeon, from a mob, at a vendor
def find(tag, but=""):
    return L.execute("""local best for id, r in pairs(QUESTRIGHT_DATA) do if (r[10] or ''):find('@%s=') and not (r[10]):find('|') and not (%r ~= '' and r[10]:find('@%s=')) and r[4] ~= 'A' and not FQ_SharedName(r[1]) and (not best or id < best) then best = id end end
      return best, QUESTRIGHT_DATA[best][1], QUESTRIGHT_DATA[best][10]""" % (tag, but, but or "zz"))
for tag, but, want in (("i", "", "way into"), ("f", "i", "(from "), ("b", "i", "Buy ")):
    qid, name, rec = find(tag, but); what = rec.split("@")[0]; val = re.search("@%s=([^@]+)" % tag, rec).group(1)
    m, x, y = re.search(r"@(\d+):(\d+):(\d+)", rec).groups()
    log(name, qid, [what + ": 0/1"])
    L.execute("MOCK.ensureMap(%s); MOCK.player.map, MOCK.player.x, MOCK.player.y = %s, 0.1, 0.1; FQ_SetMirroredRoute({ { map = %s, x = 0.5, y = 0.5, stage = 2, key = %r } }, 1); FQ_OpenGuide()" % (m, m, m, name)); G.MOCK.advance(2)
    how, hint = L.execute("FQ_GuideRefresh() return ForeverQuestingGuide.how:GetText(), ForeverQuestingGuide.hint:GetText()")
    first = val.split(",")[0]
    if tag == "f": check(first in hint and what in how, "%s: says what drops it (%s)" % (name, first))
    else: check(want in how and first in how and first in hint, "%s: %s (%s)" % (name, {"i": "sends you to the dungeon's way in", "b": "sends you to the vendor"}[tag], first))
T.finish(exit=False); ok = T.ok
# the same guide under another version's name
T = tt.Team(["Alice", "Bob"], levels={"Alice": 12, "Bob": 12}); check = T.check; T.set_party(["Alice", "Bob"], "Alice"); T.pump(6)
name = tt.guide_name("Durotar", "Horde"); other = re.sub(r"\d+-\d+", "1-45", name)
T.clients["Alice"][0].execute("FQ_StartGuideByName(%r); FQ_OpenGuide()" % name); T.pump(15); T.slash("Alice", "next"); T.slash("Alice", "next"); T.pump(4)
B = T.clients["Bob"][0]; at = lambda: B.execute("local r, i = FQ_RouteSnapshot() return #r, i")
was = at(); B.execute("MOCK.event('CHAT_MSG_ADDON', 'QUESTright', 'STATE~~%s~12~0.9.81-beta', 'PARTY', 'Alice-Forever')" % other); T.pump(3)
check(was[1] == 3 and at() == was, "Alice's guide called '%s': Bob keeps her route and step (%s, %s)" % (other, was, at()))
check(B.execute("return FQ_SameGuide(%r, %r) and not FQ_SameGuide(%r, 'Westfall 10-20 quests (Alliance)')" % (name, other, name)), "same guide, whatever the levels in its name")
T.finish(exit=False); sys.exit(0 if ok and T.ok else 1)
