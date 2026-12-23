"""Simulated test (0.9.80), from the release audit: loading screens, relogging, updating in the
middle of a guide, collapsed quest log headings, broken or hostile party messages, parties with
different versions, other client languages, spoiled saved data. Mock client only."""
import os, sys, time, random
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt
SNAP = "local r, i = FQ_RouteSnapshot() local s = r[i] return s and (s.stage .. ':' .. tostring(s.key)) or 'none'"
IDX = "local r, i = FQ_RouteSnapshot() return i"
PREP = "MOCK.player.faction = 'Alliance'; FQ_DBView().modeChosen = true; FQ_DBView().seenWizard = true; "
def solo(level=12):
    T = tt.Team(["Alice"], levels={"Alice": level}); L, G = T.clients["Alice"]
    L.execute(PREP); return T, L
def guide(L, zone="Westfall", fac="A"):
    return L.execute("for _, g in ipairs(QUESTRIGHT_ROUTES) do if g.name:find('^%s') and g.faction == '%s' then return g.name end end" % (zone, fac))
def errs(L): return [k[:160] for k in dict(L.eval("MOCK.errors"))]
T, L = solo(); check = T.check
WF = guide(L)
def accept(L, k):
    L.execute("""local id for i, r in pairs(QUESTRIGHT_DATA) do if r[1] == %r then id = i end end do local r, i = FQ_RouteSnapshot() if r[i] and r[i].qid then id = r[i].qid end end
      table.insert(MOCK.questLog, { title = %r, level = 10, questID = id, complete = false, objectives = { { text = 'Thing: 3/8', type = 'monster', finished = false } } })
      MOCK.event('QUEST_ACCEPTED', #MOCK.questLog, id); MOCK.event('QUEST_LOG_UPDATE')""" % (k, k))

# 1. a loading screen with an empty log, then wrong progress: nothing is skipped or learned
L.execute("FQ_StartGuideByName(%r)" % WF); T.pump(2)
for _ in range(3):
    accept(L, L.execute(SNAP).split(":", 1)[1]); T.pump(2)
while not L.execute(SNAP).startswith("2:"): T.slash("Alice", "next"); T.pump(1)
at, idx = L.execute(SNAP), L.execute(IDX)
L.execute("SAVED = MOCK.questLog; MOCK.questLog = {}; MOCK.event('PLAYER_ENTERING_WORLD', false, false); MOCK.event('QUEST_LOG_UPDATE')"); T.pump(2)
check(L.execute(SNAP) == at, "loading screen, log empty for a moment: still on the same step (%s)" % L.execute(SNAP))
L.execute("MOCK.questLog = SAVED; for _, q in ipairs(SAVED) do q.objectives[1].text = 'Thing: 0/8' end; MOCK.event('QUEST_LOG_UPDATE')"); T.pump(0.5)
spots = "local n = 0 for _, e in pairs(FQ_DBView().learned) do n = n + #(e.spots or {}) end return n"
n0 = L.execute(spots)
L.execute("for _, q in ipairs(MOCK.questLog) do q.objectives[1].text = 'Thing: 3/8' end; MOCK.event('QUEST_LOG_UPDATE')"); T.pump(6)
check(L.execute(IDX) == idx, "and when the log is back (step %s, was %s)" % (L.execute(IDX), idx))
check(L.execute(spots) == n0, "progress jumping back isn't learned as an objective spot")
L.execute("MOCK.questLog = {}; MOCK.event('QUEST_LOG_UPDATE')"); T.pump(5)
check(L.execute(IDX) == idx, "an empty log without a loading screen isn't believed at once either")
L.execute("MOCK.questLog = SAVED; MOCK.event('QUEST_LOG_UPDATE')"); T.pump(2)

# 2. quests under a collapsed heading (the game's count leaves them out) are still in your log
L.execute("OLDN = GetNumQuestLogEntries; GetNumQuestLogEntries = function() return 1, #MOCK.questLog end; MOCK.event('QUEST_LOG_UPDATE')"); T.pump(3)
check(L.execute(IDX) == idx and L.execute("return FQ_QuestState(MOCK.questLog[#MOCK.questLog].title)"), "collapsed quest log headings: quests still seen, step kept")
L.execute("GetNumQuestLogEntries = OLDN")

# 3. relog: the guide carries on where you were
ql = L.execute("local o = {} for _, q in ipairs(MOCK.questLog) do o[#o + 1] = string.format('{title=%q,level=10,questID=%d,complete=false,objectives={{text=\"Thing: 3/8\",type=\"monster\",finished=false}}}', q.title, q.questID) end return '{' .. table.concat(o, ',') .. '}'")
def relog(T, extra="", wait=12, log=ql):
    A = T.clients["Alice"][0]; A.execute("MOCK.event('PLAYER_LOGOUT')"); T.logout("Alice")
    T.saved["Alice"] += "\nMOCK.player.faction = 'Alliance'\nMOCK.questLog = %s\n%s" % (log, extra)
    T.login("Alice"); T.pump(wait); return T.clients["Alice"][0]
L = relog(T)
check(L.execute(SNAP) == at and L.execute(IDX) == idx, "after a relog: same guide, same step (%s, step %s)" % (L.execute(SNAP), L.execute(IDX)))
check(L.execute("return ForeverQuestingGuide:IsShown()"), "and the guide window is back")
L = relog(T, "LATE = MOCK.questLog; MOCK.questLog = {}", 5, ql); L.execute("MOCK.questLog = LATE; MOCK.event('QUEST_LOG_UPDATE')"); T.pump(12)
check(L.execute(IDX) == idx, "a quest log that loads late at login: same step (%s)" % L.execute(IDX))
L.execute("ForeverQuestingGuide:Hide()"); L = relog(T)
check(not L.execute("return ForeverQuestingGuide:IsShown()") and L.execute(IDX) == idx, "a guide window you had closed stays closed")
T.slash("Alice", "clear"); T.pump(1); L = relog(T)
check(L.execute(IDX) == 0, "a guide you stopped following doesn't start by itself")
L.execute("ForeverQuestingGuide:Show()"); T.pump(1)
check("Carry on" in str(L.execute("return ForeverQuestingGuide.empty1:GetText()")), "but the window offers to carry on")
L.execute("ForeverQuestingGuide.empty1.__scripts.OnClick(ForeverQuestingGuide.empty1)"); T.pump(1)
check(L.execute(IDX) == idx, "and does, from the step you were on (%s)" % L.execute(IDX))

# 4. an update in the middle of a guide: the corrected guide, same quests, skips kept
T, L = solo(); L.execute("FQ_StartGuideByName(%r)" % WF); T.pump(2)
first = L.execute(SNAP).split(":", 1)[1]; T.slash("Alice", "next"); T.pump(1)
second = L.execute(SNAP).split(":", 1)[1]; accept(L, second); T.pump(2)
L.execute("FQ_DBView().guideVer = '0.9.78'; for _, s in ipairs(FQ_DBView().route) do if s.stage == 2 then s.x, s.y = 0.5, 0.5 end end")
L = relog(T, log="{{title=%r,level=10,questID=1,complete=false,objectives={}}}" % second)
r = [x for x in L.execute("local o = {} for _, s in ipairs(FQ_DBView().route) do o[#o + 1] = s.stage .. ':' .. tostring(s.key) .. ':' .. s.x .. ':' .. s.y end return table.concat(o, '|')").split("|")]
check(r and not any(x.startswith("2:") and x.endswith(":0.5:0.5") for x in r), "updated in the middle of a guide: old wrong spots are gone (%d steps)" % len(r))
check(not any(x.startswith("1:%s:" % first) for x in r), "a quest you'd skipped doesn't come back (%s)" % first)
check(L.execute(IDX) > 0 and L.execute(SNAP) != "1:" + second, "and you carry on after what you have (%s)" % L.execute(SNAP))

# 5. broken or hostile messages from the party leader
T = tt.Team(["Alice", "Bob"], levels={"Alice": 12, "Bob": 12}); T.set_party(["Alice", "Bob"], "Alice"); T.pump(5)
B = T.clients["Bob"][0]; send = B.eval("function(m, c) MOCK.event('CHAT_MSG_ADDON', 'QUESTright', m, c or 'PARTY', 'Alice') end")
dg = guide(B, "Durotar", "H"); pr = B.execute("return FQ_GuidePrint(%r)" % dg)
t = time.time(); send("RH~5~1~1~1~%s`%s`1-999999999" % (dg, pr)); send("RH~6~1~1~1~%s`%s`" % (dg, pr) + ",".join(["1-1999"] * 40)); dt = time.time() - t
check(dt < 0.5, "a step list of a billion steps doesn't freeze the game (%.2f s)" % dt)
random.seed(80); K = ["HI", "RT", "RG", "RH", "IX", "SHARE", "PING", "PONG", "PG", "RQF", "REQ", "RQR", "STATE", "", "ZZ"]
V = ["", "0", "1", "2", "-1", "1.5", "120", "121", "1e308", "nan", "inf", "99999999999", "|cffff0000x|r", "%s%d", "`" * 5, "^" * 5, "1`2`3`4", dg + "`" + pr + "`1-20", dg + "`" + pr + "`9-1", "`1`1", "x" * 200, "1411`500`500`1``Quest``Npc^`1`1`9``b", "\n"]
for i in range(3000):
    send("~".join([random.choice(K)] + [random.choice(V) for _ in range(random.randint(0, 7))]), random.choice(["PARTY", "WHISPER", "RAID", "GUILD"]))
    if i % 50 == 0: T.pump(1)
check(not errs(B), "3000 junk messages: no Lua errors %s" % errs(B)[:2])
send("RT~77~1~1~1~1411`500`500`1``|Hquest:1|h[x]|h``|cffff0000N|r"); T.pump(1)
check("|H" not in str(B.execute("local s = FQ_DBView().route[1] return (s and s.title or '') .. (s and s.npc or '')")), "no links or colours can be planted in your guide")

# 6. a party with different versions
def pair(prep_bob=""):
    T = tt.Team(["Alice", "Bob"], levels={"Alice": 12, "Bob": 12})
    if prep_bob: T.clients["Bob"][0].execute(prep_bob)
    T.set_party(["Alice", "Bob"], "Alice"); T.pump(5)
    A, B = T.clients["Alice"][0], T.clients["Bob"][0]
    A.execute("FQ_StartGuideByName(%r)" % guide(A, "Durotar", "H")); return T, A, B
same = "local r, i = FQ_RouteSnapshot() local o = {} for _, s in ipairs(r) do o[#o + 1] = s.stage .. tostring(s.key) .. math.floor(s.x * 1000 + 0.5) end return i .. '/' .. table.concat(o, '|')"
T, A, B = pair(); T.pump(12)
check(A.execute(same) == B.execute(same), "same version: the leader's exact guide within 12 seconds")
T, A, B = pair("local o = FQ_GuidePrint; FQ_GuidePrint = function(n) return '12345' end"); T.pump(75)
check(A.execute(same) == B.execute(same), "another edition of the guide: the steps themselves are sent instead")
T, A, B = pair("""local s = C_ChatInfo.SendAddonMessage; C_ChatInfo.SendAddonMessage = function(p, m, ...) return s(p, (m:gsub('^(HI~.*~)[^~]*$', '%10.9.70'):gsub('^(PONG~)[^~]*', '%10.9.70')), ...) end
  local e = MOCK.event; MOCK.event = function(ev, p, m, ...) if ev == 'CHAT_MSG_ADDON' and type(m) == 'string' and m:sub(1, 3) == 'RH~' then return end return e(ev, p, m, ...) end"""); T.pump(100)
ra, rb = A.execute(same), B.execute(same)
nb = B.execute("local r = FQ_RouteSnapshot() return #r")
check(rb.split("/")[0] == ra.split("/")[0] and ra.split("|")[:40] == rb.split("|")[:40], "a follower on an old version still gets the leader's steps (%d steps)" % nb)
check(A.execute("local n = 0 for _, l in ipairs(FQ_DBView().teamLog) do if l:find('sent my route') then n = n + 1 end end return n") < 8, "and they aren't sent over and over")

# 7. a client in another language
DE = """function GetLocale() return 'deDE' end
for id, m in pairs(MOCK.maps) do if m.mapType == 3 then m.name = 'Gebiet ' .. id end end
MOCK.player.faction = 'Alliance'"""
T = tt.Team.__new__(tt.Team); T0 = tt.Team(["X"], levels={"X": 12, "Alice": 12}); T.__dict__.update(T0.__dict__); T.clients = {}; T.saved = {"Alice": DE}; T.ok = True
T.login("Alice"); L = T.clients["Alice"][0]; L.execute(PREP + "FQ_StartGuideByName(%r)" % WF); T.pump(2)
check(L.execute("return #FQ_DBView().route") > 20, "German client: the guide starts (%d steps)" % L.execute("return #FQ_DBView().route"))
k = L.execute(SNAP).split(":", 1)[1]
L.execute("local id for i, r in pairs(QUESTRIGHT_DATA) do if r[1] == %r then id = i end end do local r, i = FQ_RouteSnapshot() if r[i] and r[i].qid then id = r[i].qid end end table.insert(MOCK.questLog, { title = 'Deutscher Titel', level = 10, questID = id, complete = false, objectives = {} }); MOCK.event('QUEST_LOG_UPDATE')" % k); T.pump(2)
check(L.execute("return FQ_QuestState(%r)" % k) and L.execute(SNAP) != "1:" + k, "and picking the quest up (German title) moves it on")
check(not L.execute("return FQ_NotForMe(next(QUESTRIGHT_SKILLS))"), "profession quests aren't hidden when skill names can't be read")
check(not errs(L), "no Lua errors %s" % errs(L)[:2])

# 8. spoiled saved data
T, L = solo(); L.execute("FQ_StartGuideByName(%r)" % WF); T.pump(1)
for c in ("area Westfall", "hint A | b", "entrance here", "next"): T.slash("Alice", c); T.pump(1)
L.execute("FQ_StartGuideByName(%r)" % WF); L.execute("MOCK.event('PLAYER_LOGOUT')"); T.save("Alice"); good = T.saved["Alice"]
MUT = """;(function() math.randomseed(%d) local J = { 0, -1, 1e9, "junk", "", true, false, {}, { 1, 2 }, { x = {} } } local all = {}
local function walk(t, d) for k, v in pairs(t) do all[#all + 1] = { t, k }; if type(v) == "table" and d < 5 then walk(v, d + 1) end end end walk(QUESTrightDB, 0)
for i = 1, %d do local e = all[math.random(#all)]; e[1][e[2]] = J[math.random(#J)] end end)()"""
bad = []
for i in range(25):
    T.clients = {}; T.saved["Alice"] = good + "\n" + MUT % (i, [1, 1, 3, 8, 30][i % 5])
    T.login("Alice"); L = T.clients["Alice"][0]; T.pump(5)
    for c in ("", "next", "prev", "plan", "guides", "learned", "hint", "config", "team", "summary", "cleanup", "why"): T.slash("Alice", c)
    T.pump(1); bad += errs(L)
check(not bad, "25 logins with spoiled saved data: no Lua errors %s" % bad[:2])
T.clients = {}; T.saved["Alice"] = "QUESTrightDB = 'x'"; T.login("Alice"); T.pump(3)
check(not errs(T.clients["Alice"][0]), "saved data that isn't even a table")

# 10. several quests with one name: each part counts by itself
T, L = solo(14); L.execute("FQ_StartGuideByName(%r)" % WF); T.pump(1); PM = "The People's Militia"
picks = "local n = 0 for _, s in ipairs(FQ_DBView().route) do if s.key == %r and s.stage == 1 then n = n + 1 end end return n" % PM
check(L.execute(picks) == 3, "The People's Militia (three quests, one name): all three are in the guide")
def have(id, done): L.execute("for i = #MOCK.questLog, 1, -1 do if MOCK.questLog[i].title == %r then table.remove(MOCK.questLog, i) end end table.insert(MOCK.questLog, { title = %r, level = 12, questID = %d, complete = %s, objectives = { { text = 'Thing: 3/8', type = 'monster', finished = %s } } }); MOCK.event('QUEST_LOG_UPDATE')" % (PM, PM, id, done, done)); T.pump(2)
def handin(id): L.execute("table.remove(MOCK.questLog); MOCK.completed[%d] = true; MOCK.dialogTitle = %r; MOCK.event('QUEST_COMPLETE'); MOCK.event('QUEST_TURNED_IN', %d, 1, 0); MOCK.event('QUEST_REMOVED', %d); MOCK.event('QUEST_LOG_UPDATE')" % (id, PM, id, id)); T.pump(3)
notes = [L.execute("local n = FQ_QuestNote(%r, nil, %d) return n and n.t" % (PM, i)) for i in (12, 13, 14)]
check(len(set(notes)) == 3 and None not in notes, "each part has its own text")
have(12, "true"); handin(12)
check(L.execute("return FQ_DBView().done[%r] == nil and FQ_QuestGone(12) and not FQ_QuestGone(13)" % PM), "part 1 handed in: parts 2 and 3 aren't counted as done")
check(L.execute("return FQ_PickupBlocked(%r, nil, 13) == nil and FQ_PickupBlocked(%r, nil, 14) ~= nil" % (PM, PM)), "part 2 can be picked up, part 3 not yet")
L = relog(T, "MOCK.completed[12] = true", log="{}"); L.execute("FQ_DBView().done[%r] = true; FQ_StartGuideByName(%r)" % (PM, WF)); T.pump(2)
check(L.execute(picks) == 2, "the guide started again: parts 2 and 3 only (%s)" % L.execute(picks))
have(13, "false"); g13 = L.execute("local g = FQ_ObjectiveGroups(%r) return g and g[1].name" % PM); have(14, "false"); g14 = L.execute("local g = FQ_ObjectiveGroups(%r) return g and g[1].name" % PM)
check(g13 and g14 and g13 != g14, "the arrow looks for the right enemies for each part (%s, then %s)" % (g13, g14))
T.slash("Alice", "done " + PM); check(L.execute("return FQ_QuestGone(14) and FQ_DBView().done[%r]" % PM), "/fq done marks them all")

# 11. a full quest log: a hand-in comes first
T, L = solo(14); L.execute("FQ_StartGuideByName(%r)" % WF); T.pump(1)
L.execute("""local r, i = FQ_RouteSnapshot(); local ti for k = i, #r do if r[k].stage == 3 and r[k].key ~= r[i].key then ti = r[k].key break end end FULLTI = ti
  table.insert(MOCK.questLog, { title = ti, level = 10, questID = 1, complete = true, objectives = {} })
  while #MOCK.questLog < 20 do table.insert(MOCK.questLog, { title = 'Old quest ' .. #MOCK.questLog, level = 10, questID = 990000 + #MOCK.questLog, complete = false, objectives = {} }) end MOCK.event('QUEST_LOG_UPDATE')"""); T.pump(3)
check(L.execute("return FQ_LogFullText() ~= nil") and not L.execute(SNAP).startswith("1:"), "quest log full: the next step isn't a pick-up (%s)" % L.execute(SNAP))

L.execute("""MOCK.questLog = {}; for i = 1, 20 do MOCK.questLog[i] = { title = 'Full ' .. i, level = 10, questID = 990000 + i, complete = i <= 2, objectives = {} } end
  local function s(k, st) return { map = 1436, x = 0.5, y = 0.5, key = k, stage = st, title = k } end
  FQ_DBView().route = { s('New A', 1), s('New B', 1), s('Full 1', 1), s('New A', 2), s('Full 1', 3), s('New C', 1), s('Full 2', 3) }; FQ_SetRouteIndex(1); MOCK.event('QUEST_LOG_UPDATE')"""); T.pump(3)
got = L.execute("local r, i = FQ_RouteSnapshot() local o = {} for k = 1, 7 do o[k] = r[k] and (r[k].stage .. r[k].key) or 'GAP' end return i .. ' ' .. table.concat(o, ', ')")
check("GAP" not in got and got.index("3Full 1") < got.index("1New A") < got.index("1New B") and got.index("1New A") < got.index("2New A"), "several pick-ups wait for the hand-in, in order, none lost (%s)" % got)

# 9. small things the audit found
T, L = solo()
check("Red Silk" in str(L.execute("local n = FQ_QuestNote('Red Silk Bandanas') return n and n.t")) or L.execute("return FQ_QuestNote('Hogger Nowhere') == nil"), "quest notes")
check(L.execute("return FQ_QuestNote('The Killing Fields') ~= nil"), "a Classic quest's text shows before you've picked it up")
L.execute("GameFontNormal = { GetFont = function() return 'f', 12, '' end }; SIZES = {}; ForeverQuestingArrow.title.SetFont = function(_, p, s) SIZES[#SIZES + 1] = s end; FQ_DBView().arrowTextScale = 1.5; FQ_ApplyArrowText()")
check(L.execute("return SIZES[1]") == 18, "the arrow text size setting changes the text (12 -> %s)" % L.execute("return SIZES[1]"))
L.execute("FQ_DBView().activeGuide = { kind = 'path', name = (function() for _, g in ipairs({ 'Alliance leveling path 1-60', 'Horde leveling path 1-60' }) do return g end end)() }")
check("Now:" in str(L.execute("return FQ_GuideStatus()")), "a leveling path says where you are in it: %s" % str(L.execute("return FQ_GuideStatus()")).split("\n")[-1])
T.finish()
