#!/usr/bin/env python3
"""Plays every built-in guide from start to finish in the mock client: a player who does exactly
what each step says, under the game's own rules (level, earlier quests, faction, class, a log of
20 quests). Reports guides that get stuck, pick-ups the game wouldn't offer, a full quest log,
and Lua errors.   playthrough.py [part/parts] [-v] [--60]
--60: start every guide at level 60, with every quest's earlier quests from other zones done."""
import os, sys, re, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt
part, parts = (int(x) for x in (sys.argv[1] if len(sys.argv) > 1 and "/" in sys.argv[1] else "1/1").split("/"))
V = "-v" in sys.argv
CLS = {"A": ("Warrior", "WARRIOR", 1), "H": ("Warrior", "WARRIOR", 1)}
GAME = """
-- which quest of this name would the game offer now? id, or nil and why not
function GAME_OFFER(name, only)
  local fac = MOCK.player.faction == 'Horde' and 'H' or 'A'
  local why = 'unknown quest'
  local function pre(all, any)
    for x in (all or ''):gmatch('%d+') do if not MOCK.completed[tonumber(x)] then return false end end
    if any and any:find('%d') then for x in any:gmatch('%d+') do if MOCK.completed[tonumber(x)] then return true end end return false end
    return true
  end
  local list = {}
  for id, r in pairs(QUESTRIGHT_DATA) do if r[1] == name then list[#list + 1] = { id, r[3], r[4], r[11] and r[11]:match(';(.*)$') or '', r[11] and r[11]:match('^([^;]*)') or '' } end end
  table.sort(list, function(a, b) return a[1] < b[1] end)
  if #list == 0 then return 900000 + #name, 'not in data' end
  if only then for i = #list, 1, -1 do if list[i][1] ~= only then table.remove(list, i) end end end
  for _, q in ipairs(list) do
    if MOCK.completed[q[1]] then why = (why == 'unknown quest') and 'done' or why
    elseif q[3] ~= '' and q[3] ~= fac then why = 'faction'
    elseif FQ_NotForMe(q[1]) then why = 'class'
    elseif EXCL(q[1]) then why = 'the other one was done'
    elseif (q[2] or 0) > MOCK.player.level then why = 'level ' .. q[2]
    elseif not pre(q[4], q[5]) then why = 'earlier quest'
    else return q[1] end
  end
  return nil, why
end
function EXCL(id) for x in ((QUESTRIGHT_EXCLUSIVE or {})[id] or ''):gmatch('%d+') do x = tonumber(x)
  if MOCK.completed[x] then return true end for _, q in ipairs(MOCK.questLog) do if q.questID == x then return true end end end end
function LOGI(name, qid) for i, q in ipairs(MOCK.questLog) do if q.title == name and (not qid or q.questID == qid) then return i end end end
-- opening the quest giver: the game lists every quest they'd offer you now
function TALK(npc)
  if not npc then return end
  if not GIVES then GIVES = {}
    for id, r in pairs(QUESTRIGHT_DATA) do for n in (r[5] or ''):gmatch('[^,]+') do n = n:gsub('^ ', ''); GIVES[n] = GIVES[n] or {}; table.insert(GIVES[n], { id, r[1] }) end end
  end
  local set = {}
  for _, q in ipairs(GIVES[npc] or {}) do if GAME_OFFER(q[2], q[1]) and not LOGI(q[2], q[1]) then set[q[1]] = true; set[q[2]] = true end end
  if next(set) then FQ_NpcOffers(npc, set) end
end
"""
T0 = tt.Team(["P"], levels={"P": 10}); L0 = T0.clients["P"][0]
n = L0.execute("return #QUESTRIGHT_ROUTES")
stat = collections.Counter(); notes = []
for gi in range(1, n + 1):
    if gi % parts != part - 1: continue
    name, fac = L0.execute("local g = QUESTRIGHT_ROUTES[%d] return g.name, g.faction" % gi)
    text = L0.execute("return QUESTRIGHT_ROUTES[%d].text" % gi)
    m = re.search(r"(\d+)-(\d+) ", name); lo = int(m.group(1)) if m else 10
    if "--60" in sys.argv: lo = 60
    T = tt.Team(["P"], levels={"P": lo}); L, G = T.clients["P"]
    P = G.MOCK.player; P.faction = "Horde" if fac == "H" else "Alliance"
    L.execute(GAME + "UnitClass = function() return 'Warrior', 'WARRIOR', 1 end; FQ_DBView().modeChosen = true; FQ_DBView().seenWizard = true; FQ_DBView().inclGroup = true; FQ_DBView().inclDungeon = true")
    if "--60" in sys.argv:       # quests that aren't in this guide are done already
        L.execute("""local t = QUESTRIGHT_ROUTES[%d].text; for _, src in ipairs({ QUESTRIGHT_DATA }) do for id, r in pairs(src) do
          if not t:find('accept ' .. r[1] .. ' |', 1, true) and not t:find('accept ' .. r[1] .. ' #' .. id .. ' |', 1, true) and not QUESTRIGHT_EXCLUSIVE[id] then MOCK.completed[id] = true end end end""" % gi)
    L.execute("FQ_StartGuideByName(%r)" % name); T.pump(1)
    prev, same, turned, steps, big, skips, stuck = None, 0, 0, 0, 0, collections.Counter(), None
    cur = L.eval("function() local r, i = FQ_RouteSnapshot() local s = r[i] if not s then return 0 end return i, s.stage or 0, s.key or s.title or '?', #r, s.qid, s.npc end")
    while steps < 2500:
        c = cur()
        if c == 0 or not isinstance(c, tuple): break
        c = c + (None,) * (6 - len(c)); i, st, key, total, qidw, npc = c; steps += 1; Q = qidw or 'nil'
        if FQ := (c[:3] == prev): same += 1
        else: same = 0
        prev = c[:3]
        L.execute("LOCKED0 = FQ_DBView().route.locked")
        if same >= 3: stuck = "step %d of %d, %s %s" % (i, total, ("", "accept", "do", "turnin")[st], key); break
        if st == 1:
            if npc and L.execute("return TALKED") != "%s%d" % (npc, len(L.execute("return FQ_DBView().route.locked or {}"))):
                L.eval("TALK")(npc); L.globals().TALKED = "%s%d" % (npc, len(L.execute("return FQ_DBView().route.locked or {}")))
                n2 = cur()
                if n2 == 0 or n2[:3] != c[:3]: continue
            off = L.eval("GAME_OFFER")(key, qidw); qid = off[0] if isinstance(off, tuple) else off
            if qid is None:
                skips[off[1]] += 1; notes.append("%s: step %d asks for '%s': %s (level %d)" % (name, i, key, off[1], P.level))
                T.slash("P", "next")
            elif L.execute("return #MOCK.questLog") >= 20:
                skips["quest log full"] += 1; notes.append("%s: step %d asks for '%s': quest log full" % (name, i, key)); T.slash("P", "next")
            else:
                # a quest that's only a talk or delivery has no objectives, and the game never flags it complete
                L.execute("table.insert(MOCK.questLog, { title = %r, level = 10, questID = %d, complete = nil, objectives = (QUESTRIGHT_DATA[%d] and (QUESTRIGHT_DATA[%d][12] or ''):find('d')) and {} or { { text = 'Thing: 0/8', type = 'monster', finished = false } } }); MOCK.event('QUEST_ACCEPTED', #MOCK.questLog, %d); MOCK.event('QUEST_LOG_UPDATE')" % (key, qid, qid, qid, qid))
                big = max(big, L.execute("return #MOCK.questLog"))
        elif st == 2:
            L.execute("local i = LOGI(%r, %s) if i then local q = MOCK.questLog[i]; if q.objectives[1] then q.complete = true; q.objectives[1].finished = true; q.objectives[1].text = 'Thing: 8/8' else NODO = (NODO or 0) + 1 end end MOCK.event('QUEST_LOG_UPDATE')" % (key, Q))
        elif st == 3:
            if L.execute("local i = LOGI(%r, %s) local q = i and MOCK.questLog[i] return q and #q.objectives > 0 and not q.complete" % (key, Q)):
                stat["DEAD END: sent to hand in a quest it never said to do"] += 1; print("DEAD END %s: step %d, %s" % (name, i, key))
            L.execute("""local i = LOGI(%r, %s) if i then local q = table.remove(MOCK.questLog, i); MOCK.completed[q.questID] = true
              MOCK.dialogTitle = q.title; TALKED = nil; MOCK.event('QUEST_COMPLETE'); MOCK.event('QUEST_TURNED_IN', q.questID, 100, 0); MOCK.event('QUEST_REMOVED', q.questID); end MOCK.event('QUEST_LOG_UPDATE')""" % (key, Q))
            turned += 1
            if turned % 6 == 0 and P.level < 60: P.level += 1; L.execute("MOCK.event('PLAYER_LEVEL_UP', MOCK.player.level)")
        else: T.slash("P", "next")
        G.MOCK.advance(1.1)
    left = L.execute("return #MOCK.questLog"); locked = L.execute("return FQ_DBView().route.locked and #FQ_DBView().route.locked or 0")
    e = [k[:200] for k in dict(L.eval("MOCK.errors"))]
    stat["guides"] += 1; stat["quests handed in"] += turned; stat["steps"] += steps
    stat["quests left in the log at the end"] += left
    for k, v in skips.items(): stat["impossible: " + re.sub(r" \d+", "", k)] += v
    if stuck: stat["STUCK"] += 1; print("STUCK  %s: %s" % (name, stuck))
    if steps >= 2500: stat["ENDLESS"] += 1; print("ENDLESS", name)
    if e: stat["LUA ERRORS"] += len(e); print("ERROR ", name, e[0])
    if turned == 0 and "\nturnin " in text: stat["NOTHING DONE"] += 1; print("NOTHING DONE", name, dict(skips))
    if left: print("left in the log: %s: %s" % (name, L.execute("local o = {} for _, q in ipairs(MOCK.questLog) do o[#o + 1] = q.title end return table.concat(o, ', ')")[:150]))
    L.execute("""LEFT = {} for _, e in ipairs(LOCKED0 or {}) do local id, why = GAME_OFFER(e.key, e.qid); LEFT[#LEFT + 1] = e.key .. '=' .. tostring(e.why) .. '=' .. (id and 'OFFERED NOW' or why) end""")
    for x in (L.execute("return table.concat(LEFT, '|')") or "").split("|"):
        if x:
            k, w, real = x.rsplit("=", 2); r = re.sub(r" \d+", "", real); stat["still set aside at the end: " + r] += 1
            if r == "earlier quest" and "--60" in sys.argv: notes.append("%s: left out: %s, needs %s" % (name, k, w))
            if r == "OFFERED NOW": notes.append("%s: '%s' never came back though the game offers it now (addon says %s, level %d)" % (name, k, w, P.level))
    stat["largest log"] = max(stat["largest log"], big)
if V:
    for x in notes: print("   ", x)
print(dict(stat))
