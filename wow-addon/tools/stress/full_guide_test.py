"""Simulated test (0.9.77): the built-in zone guides take you through the questing, not just
the pickups: accept, do, turn in, batch by batch. '?' steps follow the game's quest marker; a
quest held back until you can take it keeps its do / turn-in steps. Mock client only."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt
T = tt.Team(["Alice"], levels={"Alice": 12}); check = T.check
L, G = T.clients["Alice"]
L.execute("MOCK.player.faction = 'Alliance'")
for mid, nm in ((2652, "Shen'dralas"), (2548, "Riverglades"), (2521, "Zephras Isle"), (2482, "Mount Hyjal")):
    L.execute("MOCK.ensureMap(%d); MOCK.maps[%d].name = %r; MOCK.maps[%d].mapType = 3" % (mid, mid, nm, mid))
# 1. every built-in guide has do and turn-in steps
names = L.execute("local o = {} for _, g in ipairs(QUESTRIGHT_ROUTES) do o[#o + 1] = g.name end return table.concat(o, '\\n')").split("\n")
bad = [n for n in names if not L.execute("local t = FQ_BuiltinRoute(%r) return (not t:find('\\naccept ')) or (t:find('\\ndo ') and t:find('\\nturnin ')) and true or false" % n)]
check(not bad, "every built-in guide with quests has do and turn-in steps (%d guides; %s)" % (len(names), bad[:3]))
check(all("pickups" not in n for n in names), "and they're called zone quests, not pickups")
# 2. a guide starts, with accept, do and turn-in steps
WF = [n for n in names if n.startswith("Westfall") and "Alliance" in n][0]
def route(): return L.execute("local o = {} for _, s in ipairs(FQ_DBView().route) do o[#o + 1] = s.stage .. ':' .. (s.key or s.title) end return table.concat(o, '|')").split("|")
L.execute("MOCK.prints = {}; FQ_DBView().route = {}; FQ_StartGuideByName(%r)" % WF)
r = route()
check(any(x.startswith("1:") for x in r) and any(x.startswith("2:") for x in r) and any(x.startswith("3:") for x in r),
      "%s has pick up, do and turn-in steps (%d steps)" % (WF, len(r)))
i1 = r.index("1:The Killing Fields"); i2 = r.index("2:The Killing Fields"); i3 = r.index("3:The Killing Fields")
check(i1 < i2 < i3, "The Killing Fields: pick up, then do, then turn in")
check("2:A Swift Message" not in r, "a delivery quest (nothing to kill or collect) gets no do step")
# 3. an old saved guide name still works
L.execute("MOCK.prints = {}; FQ_DBView().route = {}; FQ_StartGuideByName(%r)" % WF.replace(" quests (", " pickups ("))
check(L.execute("return FQ_DBView().activeGuide.name") == WF, "an old 'pickups' guide name starts the new guide")
# 4. playing it: accept -> do -> turn in tick off
m = L.execute("return MOCK.player.map")
cur = lambda: L.execute("local r, i = FQ_RouteSnapshot() local s = r[i] return s and (s.stage .. ':' .. (s.key or s.title))")
L.execute('''FQ_SetMirroredRoute({ { map = %d, x = 0.5, y = 0.5, stage = 1, key = "Boars", title = "accept: Boars" },
    { map = %d, x = 0.6, y = 0.6, stage = 2, key = "Boars", title = "do: Boars" },
    { map = %d, x = 0.5, y = 0.5, stage = 3, key = "Boars", title = "turnin: Boars" },
    { map = %d, x = 0.4, y = 0.4, stage = 1, key = "Next One", title = "accept: Next One" } }, 1)''' % (m, m, m, m))
L.execute("MOCK.questLog = { { title = 'Boars', level = 12, questID = 900001, objectives = { { text = 'Boar: 0/5', done = false } } } }; MOCK.event('QUEST_LOG_UPDATE'); FQ_CheckProgress()")
check(cur() == "2:Boars", "picking it up moves on to doing it (%s)" % cur())
L.execute("MOCK.questLog[1].complete = true; MOCK.questLog[1].objectives[1].done = true; MOCK.event('QUEST_LOG_UPDATE'); FQ_CheckProgress()")
check(cur() == "3:Boars", "finishing it moves on to turning it in (%s)" % cur())
L.execute("table.remove(MOCK.questLog, 1); MOCK.event('QUEST_REMOVED', 900001); FQ_CheckProgress()")
check(cur() == "1:Next One", "turning it in moves on to the next quest (%s)" % cur())
# 5. '?' steps follow the game's quest marker: the objective area, then where to hand it in
L.execute("""C_Map.GetBestMapForUnit = function() return MOCK.player.map end
MOCK.marker = { x = 0.30, y = 0.70 }
C_QuestLog.GetQuestsOnMap = function(map) if map == %d then return { { questID = 900002, x = MOCK.marker.x, y = MOCK.marker.y } } end return {} end""" % m)
L.execute('''MOCK.questLog = { { title = "Bandits", level = 12, questID = 900002, objectives = { { text = 'Bandit: 0/5', done = false } } } }
local q = "the game's quest marker"
FQ_SetMirroredRoute({ { map = %d, x = 0.5, y = 0.5, stage = 2, key = "Bandits", title = "do: Bandits", src = q },
    { map = %d, x = 0.5, y = 0.5, stage = 3, key = "Bandits", title = "turnin: Bandits", src = q } }, 1)''' % (m, m))
G.MOCK.advance(2)
pos = lambda: L.execute("local r, i = FQ_RouteSnapshot() local s = r[i] return s.stage .. '@' .. s.x .. ',' .. s.y")
check(pos() == "2@0.3,0.7", "a '?' do step goes to the game's objective marker (%s)" % pos())
L.execute("MOCK.questLog[1].complete = true; MOCK.questLog[1].objectives[1].done = true; MOCK.marker = { x = 0.66, y = 0.22 }; MOCK.event('QUEST_LOG_UPDATE'); FQ_CheckProgress()")
G.MOCK.advance(2)
check(pos() == "3@0.66,0.22", "once it's done, a '?' turn-in step goes to the game's turn-in marker (%s)" % pos())
# 6. a quest held back keeps its do and turn-in steps, and they come back with it
L.execute("MOCK.questLog = {}")
L.execute('''FQ_SetMirroredRoute({ { map = %d, x = 0.5, y = 0.5, stage = 1, key = "Open Quest", title = "accept: Open Quest" },
    { map = %d, x = 0.5, y = 0.5, stage = 1, key = "Later Quest", title = "accept: Later Quest" },
    { map = %d, x = 0.6, y = 0.6, stage = 2, key = "Later Quest", title = "do: Later Quest" },
    { map = %d, x = 0.5, y = 0.5, stage = 3, key = "Later Quest", title = "turnin: Later Quest" },
    { map = %d, x = 0.4, y = 0.4, stage = 1, key = "Other", title = "accept: Other" } }, 1)''' % (m, m, m, m, m))
L.execute("HELD = true; local orig = FQ_PickupBlocked; FQ_PickupBlocked = function(t, n) if t == 'Later Quest' and HELD then return 'level 20' end return orig(t, n) end; FQ_SweepRoute(true)")
r = route()
check("2:Later Quest" not in r and "3:Later Quest" not in r, "held back: its do and turn-in steps go too (%s)" % r)
L.execute("HELD = false; FQ_RestoreUnlocked()")
r = route()
check("1:Later Quest" in r and r.index("1:Later Quest") < r.index("2:Later Quest") < r.index("3:Later Quest"),
      "unlocked: pick up, do and turn in come back in order (%s)" % r)
# 7. a follow-up's pick-up right after the turn-in that unlocks it stays where the guide put it
L.execute("MOCK.questLog = { { title = 'Parent', level = 12, questID = 900010, complete = true, objectives = {} } }")
L.execute('''FQ_SetMirroredRoute({ { map = %d, x = 0.5, y = 0.5, stage = 3, key = "Parent", title = "turnin: Parent" },
    { map = %d, x = 0.5, y = 0.5, stage = 1, key = "Child", title = "accept: Child" },
    { map = %d, x = 0.6, y = 0.6, stage = 1, key = "Far Quest", title = "accept: Far Quest" },
    { map = %d, x = 0.7, y = 0.7, stage = 2, key = "Child", title = "do: Child" },
    { map = %d, x = 0.5, y = 0.5, stage = 3, key = "Child", title = "turnin: Child" } }, 1)''' % (m, m, m, m, m))
L.execute("PARENT_DONE = false; local o2 = ORIG_PB or FQ_PickupBlocked; ORIG_PB = o2; FQ_PickupBlocked = function(t, n) if t == 'Child' and not PARENT_DONE then return 'Parent' end if t == 'Far Quest' then return nil end return o2(t, n) end; FQ_SweepRoute(true)")
r = route()
check(r == ["3:Parent", "1:Child", "1:Far Quest", "2:Child", "3:Child"], "the follow-up stays right after the turn-in that unlocks it (%s)" % r)
L.execute("PARENT_DONE = true; table.remove(MOCK.questLog, 1); MOCK.event('QUEST_REMOVED', 900010); FQ_CheckProgress()")
check(cur() == "1:Child", "turn in Parent: pick up Child is next, right there (%s)" % cur())
check(route() == ["3:Parent", "1:Child", "1:Far Quest", "2:Child", "3:Child"], "and the guide's order is kept (%s)" % route())
# a pick-up you reach while still blocked is set aside (as before)
L.execute('''FQ_SetMirroredRoute({ { map = %d, x = 0.5, y = 0.5, stage = 1, key = "Child", title = "accept: Child" },
    { map = %d, x = 0.6, y = 0.6, stage = 1, key = "Far Quest", title = "accept: Far Quest" } }, 1)''' % (m, m))
L.execute("PARENT_DONE = false; FQ_SweepRoute(true)")
check(cur() == "1:Far Quest", "a pick-up you've reached that's still locked is set aside (%s)" % cur())
T.finish(exit=False)
print("ALL PASS" if T.ok else "SOME FAILED"); sys.exit(0 if T.ok else 1)
