"""Simulated test (0.9.74): quest log clean up. Gray and failed quests are listed (and ticked),
group quests only in solo questing (not ticked); the guide's "Clean up log" button shows only
when there's something to clean; abandoning needs a second click. Mock client only."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt
T = tt.Team(["Alice"], levels={"Alice": 30}); check = T.check
L, G = T.clients["Alice"]
L.execute("FQ_SetQuestMode('solo', true); ForeverQuestingGuide:Show()")
def log(qs):
    L.execute("MOCK.questLog = {}")
    for q in qs:
        L.execute("MOCK.questLog[#MOCK.questLog + 1] = { title = %r, level = %d, questID = %d, group = %s, failed = %s, complete = %s, objectives = {} }"
                  % (q[0], q[1], q[2], q[3] if len(q) > 3 and q[3] else "nil", "true" if "failed" in q else "nil", "true" if "complete" in q else "nil"))
    G.MOCK.event("QUEST_LOG_UPDATE"); G.MOCK.advance(1.5)
cleanList = lambda: L.execute("local o = {} for _, e in ipairs(FQ_CleanupList()) do o[#o + 1] = e.title .. '=' .. tostring(e.tick) end return table.concat(o, ',')")
shown = lambda: L.execute("return ForeverQuestingGuide.cleanBtn:IsShown() and ForeverQuestingGuide.cleanBtn:GetText() or 'hidden'")
# 1. nothing to clean: no button
log([("Wolves", 29, 1), ("Bears", 31, 2)])
check(cleanList() == "", "a log of quests worth doing has nothing to clean up")
L.execute("FQ_GuideRefresh()")
check(shown() == "hidden", "and the guide shows no clean up button")
# 2. gray, failed, group, and a gray quest that's ready to turn in
log([("Wolves", 29, 1), ("Old Rats", 20, 3), ("Escort Gone Wrong", 28, 4, None, "failed"),
     ("Big Ogre", 30, 5, 3), ("Old Done", 18, 6, None, "complete")])
check(cleanList() == "Old Rats=true,Escort Gone Wrong=true,Big Ogre=false",
      "gray and failed quests are listed and ticked; group quest listed, not ticked; finished ones are kept (%s)" % cleanList())
L.execute("FQ_GuideRefresh()")
check(shown() == "Clean up log (3)", "the guide shows the clean up button (%s)" % shown())
# 3. co-op: group quests aren't suggested
L.execute("FQ_SetQuestMode('coop', true)")
check(cleanList() == "Old Rats=true,Escort Gone Wrong=true", "in co-op group quests stay (%s)" % cleanList())
L.execute("FQ_SetQuestMode('solo', true)")
# 4. the window: one click asks to confirm, the second abandons the ticked ones
L.execute("FQ_OpenCleanup()")
L.execute("GOBTN = ForeverQuestingCleanup.go")
check(L.execute("return GOBTN and GOBTN:GetText()") == "Abandon 2 quests", "the window has 2 quests ticked (%s)" % L.execute("return GOBTN and GOBTN:GetText()"))
L.execute("GOBTN:GetScript('OnClick')(GOBTN)")
check(L.execute("return #MOCK.questLog") == 5, "one click abandons nothing")
check(L.execute("return GOBTN:GetText()") == "Click again to abandon", "it asks to click again")
L.execute("GOBTN:GetScript('OnClick')(GOBTN)")
G.MOCK.advance(2)
left = L.execute("local o = {} for _, q in ipairs(MOCK.questLog) do o[#o + 1] = q.title end return table.concat(o, ',')")
check(left == "Wolves,Big Ogre,Old Done", "the second click abandons the ticked quests only (%s)" % left)
check(not L.execute("return FQ_DBView().done['Old Rats']"), "an abandoned quest isn't counted as done")
L.execute("FQ_GuideRefresh()")
check(shown() == "Clean up log (1)", "the button now counts what's left (%s)" % shown())
# 5. a failed quest isn't treated as complete
log([("Escort Gone Wrong", 28, 4, None, "failed")])
check(L.execute("local s = FQ_QuestState and select(2, FQ_QuestState('Escort Gone Wrong')) return tostring(s)") != "true", "a failed quest isn't read as complete")
L.execute("ForeverQuestingCleanup:Hide()"); T.slash("Alice", "cleanup")
check(L.execute("return ForeverQuestingCleanup:IsShown()"), "/fq cleanup opens the window")
# 6. show all my quests, select all, abandon everything
L.execute("ForeverQuestingCleanup:Hide()")
log([("Wolves", 29, 1), ("Bears", 31, 2), ("Old Rats", 20, 3), ("Done One", 30, 7, None, "complete")])
L.execute("FQ_OpenCleanup(false)")
check(L.execute("return ForeverQuestingCleanup.go:GetText()") == "Abandon 1 quest", "normally only the quest you don't need is listed and ticked")
L.execute("local c = ForeverQuestingCleanup.allChk c:SetChecked(true) c:GetScript('OnClick')(c)")
lst = L.execute("local o = {} for _, e in ipairs(FQ_CleanupList(true)) do o[#o + 1] = e.title .. '=' .. tostring(e.tick) end return table.concat(o, ',')")
check(lst == "Wolves=false,Bears=false,Old Rats=true,Done One=false", "Show all my quests lists every quest, only the unneeded one ticked (%s)" % lst)
check(L.execute("return ForeverQuestingCleanup.selAll:GetText()") == "Select all", "with a Select all button")
L.execute("local b = ForeverQuestingCleanup.selAll b:GetScript('OnClick')(b)")
check(L.execute("return ForeverQuestingCleanup.go:GetText()") == "Abandon 4 quests", "Select all ticks all 4 (%s)" % L.execute("return ForeverQuestingCleanup.go:GetText()"))
check(L.execute("return ForeverQuestingCleanup.selAll:GetText()") == "Select none", "and the button becomes Select none")
L.execute("local b = ForeverQuestingCleanup.selAll b:GetScript('OnClick')(b)")
check(L.execute("return ForeverQuestingCleanup.go:GetText()") == "Abandon", "Select none clears every tick")
L.execute("local b = ForeverQuestingCleanup.selAll b:GetScript('OnClick')(b)")
L.execute("local g = ForeverQuestingCleanup.go g:GetScript('OnClick')(g)")
check(L.execute("return #MOCK.questLog") == 4, "the first Abandon click still only asks to confirm")
L.execute("local g = ForeverQuestingCleanup.go g:GetScript('OnClick')(g)")
G.MOCK.advance(2)
check(L.execute("return #MOCK.questLog") == 0, "the second click abandons every quest")
check(not L.execute("return FQ_DBView().done['Done One']"), "abandoned quests aren't counted as done")
log([("Wolves", 29, 1)])
L.execute("ForeverQuestingCleanup:Hide()"); T.slash("Alice", "cleanup all")
check(L.execute("return ForeverQuestingCleanup:IsShown() and ForeverQuestingCleanup.allChk:GetChecked() and true or false"), "/fq cleanup all opens it showing all quests")
T.finish(exit=False)
print("ALL PASS" if T.ok else "SOME FAILED"); sys.exit(0 if T.ok else 1)
