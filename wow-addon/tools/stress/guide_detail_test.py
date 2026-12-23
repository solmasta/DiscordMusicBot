"""Simulated test (0.9.79): each guide step says what to do and where (quest text, objective
places with coordinates, hand-in NPC, elites), the arrow goes to the real objective spot of
WoW Forever's own quests, and a quest for another class or a profession you don't have leaves
the guide without a message. Mock client only."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt
T = tt.Team(["Alice"], levels={"Alice": 40}); check = T.check
L, G = T.clients["Alice"]
L.execute("MOCK.player.faction = 'Horde'")
for mid, nm in ((2652, "Shen'dralas"), (2548, "Riverglades"), (2521, "Zephras Isle"), (2482, "Mount Hyjal")):
    L.execute("MOCK.ensureMap(%d); MOCK.maps[%d].name = %r; MOCK.maps[%d].mapType = 3" % (mid, mid, nm, mid))
# 1. A Boar's Delight: what, where, elites, hand in
L.execute("MOCK.questLog = { { title = \"A Boar's Delight\", level = 41, questID = 94734, objectives = { { text = 'Sweetberry: 0/8', type = 'item', finished = false }, { text = 'Riverweed: 0/12', type = 'item', finished = false } } } }")
t = L.execute("return FQ_HintTextFor({ key = \"A Boar's Delight\", stage = 2, map = 2548, x = 0.79, y = 0.36 })")
check("Gather 8 Sweetberry and 12 Riverweed" in t, "the do step says what the quest asks")
spots = L.execute("local o = {} for _, g in ipairs(FQ_ObjectiveGroups(\"A Boar's Delight\")) do for _, p in ipairs(g.pts) do o[#o+1] = string.format('%s (%.1f, %.1f)', g.name, p.x * 100, p.y * 100) end end return table.concat(o, '|')").split('|')
import re
said = re.findall(r'\d+ (Sweetberry|Riverweed) - [^(]+(\([\d., ]+\))', t)
check(len(said) == 2 and all('%s %s' % x in spots for x in said), "and where each objective is, at the arrow's own spots (%s)" % said)
check("Gul'gash (49)" in t, "and the elites nearby")
check("hand in to Gobam at Bolder'ok (67.0, 17.2)" in t, "and who to hand it in to, where")
t1 = L.execute("return FQ_HintTextFor({ key = 'A Treat for a Friend', stage = 1, map = 2548, x = 0.67, y = 0.17, npc = 'Gobam' })")
check("Pick up from" in t1, "a pick-up step says who gives it and where (%s)" % t1.split("\n")[0])
# 2. the arrow: the objective spots of a Forever quest
g = L.execute("local g = FQ_ObjectiveGroups(\"A Boar's Delight\") return g and (#g .. ':' .. g[1].name .. ':' .. g[1].pts[1].map .. ':' .. g[1].pts[1].x) or 'none'")
check(g == "2:Sweetberry:2548:0.787", "the arrow knows the real objective spots (%s)" % g)
# 3. another class's quest leaves the guide, silently
L.execute("UnitClass = function() return 'Warrior', 'WARRIOR', 1 end")
cls = L.execute("for id, m in pairs(QUESTRIGHT_CLASSES) do if m == 64 and QUESTRIGHT_DATA[id] and QUESTRIGHT_DATA[id][4] ~= 'A' then return id end end")
nm = L.execute("return QUESTRIGHT_DATA[%d][1]" % cls)
check(L.execute("return FQ_NotForMe(%d)" % cls), "a shaman quest is not for a warrior (%s)" % nm)
check(L.execute("return FQ_PickupBlocked(%r)" % nm) == "done", "so the guide drops it")
L.execute("UnitClass = function() return 'Shaman', 'SHAMAN', 7 end")
check(not L.execute("return FQ_NotForMe(%d)" % cls), "but a shaman keeps it")
L.execute("GetNumSkillLines = function() return 2 end; GetSkillLineInfo = function(i) if i == 1 then return 'Professions', 1, 1 end return 'Mining', nil end")
sk = L.execute("for id, s in pairs(QUESTRIGHT_SKILLS) do if s == 197 then return id end end")
check(L.execute("return FQ_NotForMe(%d)" % sk), "a tailoring quest is not for a miner")
L.execute("MOCK.prints = {}")
L.execute("MOCK.questLog = {}")
t2 = L.execute("return FQ_HintTextFor({ key = 'Hogger Nowhere', stage = 2, map = 2548, x = 0.5, y = 0.5, src = [[the game\'s quest marker]] })")
check("Exact spot not known" in t2, "a step whose spot isn't known says so")
check("Exact spot not known" not in t, "and one with a known spot doesn't")
T.finish()
