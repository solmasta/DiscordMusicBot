"""Simulated test (0.9.81), from a player's screenshots in the Badlands: the guide's text, the
distance line, the route and the arrow must all lead to the same place, and in co-op the whole
party to the leader's place. The quest is "Study of the Elements: Rock", three quests with one
name: 710 (Small Stone Shards), 711 (Large Stone Slabs), 712 (Bracers of Rock Binding).
Mock client only."""
import os, re, sys, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt
ROCK = "Study of the Elements: Rock"
W, H = None, None
def setup(L, x, y, log, done=()):
    L.execute("MOCK.ensureMap(1418); MOCK.player.map, MOCK.player.x, MOCK.player.y, MOCK.player.facing = 1418, %f, %f, 1.4; MOCK.player.level = 38" % (x, y))
    L.execute("FQ_DBView().modeChosen = true; FQ_DBView().seenWizard = true; if FQ_SetQuestMode then FQ_SetQuestMode('coop', true) end")
    for d in done: L.execute("MOCK.completed[%d] = true; FQ_DBView().doneIds = FQ_DBView().doneIds or {}; FQ_DBView().doneIds[%d] = true" % (d, d))
    L.execute("MOCK.questLog = {%s}; MOCK.event('QUEST_LOG_UPDATE')" % ",".join(log))
def q(title, qid, text, complete=False, level=42):
    return "{ title = %r, level = %d, questID = %d, complete = %s, objectives = { { text = %r, type = 'item', finished = %s, done = %s } } }" % (
        title, level, qid, str(complete).lower(), text, str(complete).lower(), str(complete).lower())
BRACERS = q(ROCK, 712, "Bracers of Rock Binding: 0/5")
# spots learned while doing part 1 (the small elementals north-west of here), as 0.9.80 saved them
OLD = "FQ_DBView().learned[%r] = { level = 42, spots = { { map = 1418, x = 0.188, y = 0.470, n = 9, obj = 1 }, { map = 1418, x = 0.20, y = 0.44, n = 3, obj = 1 } }, pickup = { map = 1418, x = 0.26, y = 0.449, npc = 'Lotwil Veriatus' } }" % ROCK
def txt(L, what): return str(L.execute("local g = ForeverQuestingGuide return (g.%s:GetText())" % what) or "")
def arrow(L): return str(L.execute("return (ForeverQuestingArrow.title:GetText() or '') .. ' / ' .. (ForeverQuestingArrow.dist:GetText() or '')"))
def yd(s):
    m = re.search(r"([\d.]+)(k?) ?ya?r?d", s); return None if not m else float(m.group(1)) * (1000 if m.group(2) else 1)
def step(L, what): return L.execute("local r, i = FQ_RouteSnapshot() return r[i] and r[i].%s" % what)
def target(L): return L.execute("local r, i = FQ_RouteSnapshot() local s = FQ_ObjectiveTarget(r[i]) if s then return string.format('%s@%.3f,%.3f', tostring(s.title), s.x, s.y) end return 'none'")

T = tt.Team(["Dyanae"], levels={"Dyanae": 38}); check = T.check; L = T.clients["Dyanae"][0]
setup(L, 0.216, 0.515, [BRACERS], (710, 711)); L.execute(OLD); T.slash("Dyanae", "plan"); L.execute("FQ_OpenGuide()"); T.pump(4); L.execute("FQ_GuideRefresh()")
how, sub, ar, hint = txt(L, "how"), txt(L, "sub"), arrow(L), txt(L, "hint")
print("   arrow:", ar); print("   guide:", sub, "|", how[:330])
check(abs((yd(ar) or 0) - (yd(how) or 1e9)) <= 2 and abs((yd(ar) or 0) - (yd(sub) or 1e9)) <= 2, "the guide text and the arrow give the same distance (%s, %s, %s)" % (yd(ar), yd(sub), yd(how)))
check("south" in how and "to your left" in how, "and the same direction: south-west, to your left")
sx, sy = step(L, "x"), step(L, "y")
check(sy > 0.7, "the route step itself (map pin, travel order) is at the Bracers of Rock Binding, not at part 1's enemies (%.3f, %.3f)" % (sx, sy))
both = how + "\n" + hint
check(both.count("DANGEROUS") == 1, "the level warning is shown once")
check(hint.count("Bring 5 Bracers") <= 1, "the quest text is shown once")
check("Learned" not in hint, "no spots 'learned' from another part")

# progress made on part 3 is remembered for part 3 only
L.execute("MOCK.player.x, MOCK.player.y = 0.066, 0.738; MOCK.questLog[1].objectives[1].text = 'Bracers of Rock Binding: 1/5'; MOCK.event('QUEST_LOG_UPDATE')"); T.pump(2)
qs = L.execute("local o = {} for _, s in ipairs(FQ_DBView().learned[%r].spots) do o[#o + 1] = tostring(s.q) end return table.concat(o, ',')" % ROCK)
check(qs == "712", "a spot you learn is kept with its own quest (%s)" % qs)

# the party: Dyanae leads; Sol has turned in part 1 only, or everything, or is on part 2; Bubba has the same part
def party(sol_log, sol_done, blocked=False):
    T = tt.Team(["Dyanae", "Sol"], levels={"Dyanae": 38, "Sol": 40}); T.party_addon_ok = not blocked
    D, S = T.clients["Dyanae"][0], T.clients["Sol"][0]
    setup(D, 0.216, 0.515, [BRACERS], (710, 711)); D.execute(OLD); setup(S, 0.45, 0.70, sol_log, sol_done)
    T.set_party(["Dyanae", "Sol"], "Dyanae"); T.pump(4); T.slash("Dyanae", "plan"); T.pump(1)
    D.execute("FQ_OpenGuide()"); S.execute("FQ_OpenGuide()"); T.pump(45)
    D.execute("FQ_GuideRefresh()"); S.execute("FQ_GuideRefresh()"); return T, D, S
for what, log, done, expect in (("has turned in all three", [], (710, 711, 712), "turned in"),
                                ("has turned in part 1 only", [], (710,), "have it"),
                                ("is still on part 2", [q(ROCK, 711, "Large Stone Slab: 2/3", level=39)], (710,), "earlier part"),
                                ("has part 3 too", [BRACERS], (710, 711), "0/5")):
    T, D, S = party(log, done)
    check(step(S, "key") == ROCK and target(S) == target(D) and "Bracers" in target(S), "Sol %s: his arrow leads to Dyanae's spot (%s | %s)" % (what, target(D), target(S)))
    team = txt(D, "team").replace("|cff55ff55", "").replace("|cffff9933", "").replace("|r", "").replace("|cff888888", "")
    check(expect in team and ("turned in" in team) == (expect == "turned in"), "and Dyanae's guide says so: %s" % team.replace("\n", " / "))
    a, h = arrow(S), txt(S, "how")
    check(abs((yd(a) or 0) - (yd(h) or 1e9)) <= 2, "Sol's text and arrow agree too (%s | %s)" % (a, yd(h)))
T.finish(exit=False); ok = T.ok

# every quest: for 600 of them, somewhere random on the same map, the three numbers agree
import random
random.seed(81)
T = tt.Team(["Dyanae"], levels={"Dyanae": 30}); check = T.check; L = T.clients["Dyanae"][0]
L.execute("FQ_DBView().modeChosen = true; FQ_OpenGuide()")
ids = [int(i) for i in str(L.execute("local o = {} for id, r in pairs(QUESTRIGHT_DATA) do if r[4] ~= 'A' and ((r[10] or '') ~= '' or (r[8] or '') ~= '') then o[#o + 1] = id end end table.sort(o) return table.concat(o, ',')")).split(",")]
shared = [i for i in ids if L.execute("return FQ_SharedName(QUESTRIGHT_DATA[%d][1])" % i)]
bad, n = [], 0
for i in random.sample(shared, 300) + random.sample(ids, 300):
    stage = 2 if L.execute("return (QUESTRIGHT_DATA[%d][10] or '') ~= ''" % i) and random.random() < .7 else 3
    if stage == 3 and not L.execute("return (QUESTRIGHT_DATA[%d][8] or '') ~= ''" % i): continue
    r = L.execute('''local id, stage, rx, ry = %d, %d, %f, %f
        local r = QUESTRIGHT_DATA[id]
        local m, x, y
        if stage == 2 then local g = FQ_ObjectiveGroups(r[1], id); if not g or not g[1] then return end m, x, y = g[1].pts[1].map, g[1].pts[1].x, g[1].pts[1].y
        else m, x, y = r[8]:match("(%%d+):(%%d+):(%%d+)"); m, x, y = tonumber(m), x / 1000, y / 1000 end
        MOCK.ensureMap(m); MOCK.player.map, MOCK.player.x, MOCK.player.y = m, rx, ry
        MOCK.questLog = { { title = r[1], level = r[2], questID = id, complete = stage == 3, objectives = { { text = "Something else: 0/1", done = stage == 3, finished = stage == 3 } } } }
        FQ_SetMirroredRoute({ { map = m, x = x, y = y, stage = stage, key = r[1], qid = FQ_SharedName(r[1]) and id or nil, title = r[1] } }, 1)
        MOCK.advance(2.5); FQ_GuideRefresh(); return 'ok' ''' % (i, stage, random.uniform(.05, .95), random.uniform(.05, .95)))
    if r != 'ok': continue
    n += 1
    a, h, s = arrow(L), txt(L, "how"), txt(L, "sub")
    if "You're here" in a or "right here" in h or "You're at" in h or "You're in" in h: continue
    ya, yh, ys = yd(a), yd(h), yd(s)
    if None in (ya, yh, ys) or max(ya, yh, ys) - min(ya, yh, ys) > (2 if ya < 10000 else 60): bad.append((i, stage, a, s, h[:160]))
for b in bad[:6]: print("   ", b)
check(n > 400 and not bad, "%d quests at random places: arrow, distance line and text agree (%d don't)" % (n, len(bad)))
T.finish(exit=False); sys.exit(0 if ok and T.ok else 1)
