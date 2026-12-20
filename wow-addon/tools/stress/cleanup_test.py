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
T.finish(exit=False)
print("ALL PASS" if T.ok else "SOME FAILED"); sys.exit(0 if T.ok else 1)
