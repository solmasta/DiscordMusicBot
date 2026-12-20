"""Simulated test (0.9.75): options to include group (elite) and dungeon quests. Off (default):
they're left out of suggested pickups; on: included, with a "bring help" line in the guide.
Uses the real QUESTrightData / QUESTrightTags. Mock client only."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt
T = tt.Team(["Alice"], levels={"Alice": 11}); check = T.check
L, G = T.clients["Alice"]
L.execute("MOCK.player.faction = 'Alliance'")
check(L.execute("return FQ_QuestTag(176)") == "G", "Wanted: \"Hogger\" is a group quest")
check(L.execute("return FQ_QuestTag(166)") == "D", "The Defias Brotherhood is a dungeon quest")
check(L.execute("return FQ_QuestTag(nil, QUESTRIGHT_DATA[176][1])") == "G", "found by name too")
check(L.execute("return FQ_QuestTag(783)") is None, "an ordinary quest has no tag")
def avail(qid, lvl):
    r = L.execute("local r = QUESTRIGHT_DATA[%d] return r and r[7]" % qid)
    mp = int(r.split(":")[0])
    area = L.execute("local i = C_Map.GetMapInfo(%d) return i and i.name" % mp)
    name = L.execute("return QUESTRIGHT_DATA[%d][1]" % qid)
    lst = L.execute("local o = {} for _, e in ipairs(FQ_OwnAvailable(%r, %d) or {}) do o[#o + 1] = e.name end return table.concat(o, '|')" % (area, lvl))
    return name in lst.split("|"), area
inc, area = avail(176, 11)
check(not inc, "off: Hogger isn't suggested in %s" % area)
L.execute("FQ_DBView().inclGroup = true")
inc, _ = avail(176, 11)
check(inc, "Include group quests on: Hogger is suggested")
lv = L.execute("return QUESTRIGHT_DATA[214][2]")
L.execute("MOCK.player.level = %d; FQ_DBView().doneIds = FQ_DBView().doneIds or {}; FQ_DBView().doneIds[155] = true" % lv)
inc, area = avail(214, lv)
check(not inc, "dungeon quests still off: Red Silk Bandanas isn't suggested in %s" % area)
T.slash("Alice", "dungeons on")
check(L.execute("return FQ_DBView().inclDungeon") is True, "/fq dungeons on switches it on")
inc, _ = avail(214, lv)
check(inc, "on: Red Silk Bandanas (Deadmines) is suggested")
T.slash("Alice", "dungeons off")
check(L.execute("return FQ_DBView().inclDungeon") is None, "/fq dungeons off switches it off")
# raid quests are never suggested
check(L.execute("return tostring(FQ_TagAllowed('R'))") == "false", "raid quests are never suggested")
# the guide warns on a group quest's step
m = L.execute("return MOCK.player.map")
L.execute('FQ_SetMirroredRoute({ { map = %d, x = 0.4, y = 0.4, stage = 1, key = QUESTRIGHT_DATA[176][1], title = "pickup", npc = "Marshal Dughan" } }, 1); ForeverQuestingGuide:Show(); FQ_GuideRefresh()' % m)
txt = L.execute("return ForeverQuestingGuide.hint:GetText()") or ""
check("bring help" in txt, "the guide says it's a group quest (%s)" % txt[:200])
# clean up: in solo, a dungeon quest in your log is listed (not ticked) unless dungeon quests are on
L.execute("FQ_SetQuestMode('solo', true); MOCK.questLog = { { title = 'The Defias Brotherhood', level = %d, questID = 166, objectives = {} } }" % lv)
check(L.execute("local l = FQ_CleanupList() return l[1] and (l[1].why .. '=' .. tostring(l[1].tick))") == "dungeon quest=false", "clean up lists a dungeon quest, not ticked")
L.execute("FQ_DBView().inclDungeon = true")
check(L.execute("return #FQ_CleanupList()") == 0, "not when dungeon quests are included")
T.finish(exit=False)
print("ALL PASS" if T.ok else "SOME FAILED"); sys.exit(0 if T.ok else 1)
