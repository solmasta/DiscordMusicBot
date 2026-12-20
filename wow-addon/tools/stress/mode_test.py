"""Simulated test (0.9.72): Solo / Co-op questing, the mode window, and the area and route
buttons moved out of Settings. Mock client only."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt
T = tt.Team(["Alice", "Bob"]); check = T.check
A, GA = T.clients["Alice"]; B, GB = T.clients["Bob"]
T.set_party(["Alice", "Bob"], "Alice"); T.pump(4); GA.MOCK.advance(4); GB.MOCK.advance(4)
shown = lambda L, n: L.execute("return _G['%s'] and _G['%s']:IsShown() and true or false" % (n, n))
check(shown(B, "ForeverQuestingMode"), "first login asks: How will you quest?")
texts = B.execute("local o = {} for _, f in ipairs(MOCK.frames) do if f.GetText and f:GetText() then o[#o+1] = f:GetText() end end return table.concat(o, '|')")
check("Solo questing" in texts and "Co-op questing" in texts, "with two choices, Solo questing and Co-op questing")
def click(L, label):
    return L.execute("for _, f in ipairs(MOCK.frames) do if f.GetText and f:GetText() == '%s' and f.GetScript and f:GetScript('OnClick') and f:IsVisible() then f:GetScript('OnClick')(f) return true end end return false" % label)
# Bob picks Solo: Alice's guide is ignored
check(click(B, "Solo questing"), "Bob clicks Solo questing")
check(B.execute("return FQ_QuestMode()") == "solo" and not shown(B, "ForeverQuestingMode"), "Bob is solo, the window closes")
T.slash("Alice", "area Stranglethorn Vale"); T.pump(6)
check(B.execute("return FQ_DBView().area") != "Stranglethorn Vale", "solo: the leader's area isn't followed")
# Bob switches to Co-op: follows Alice
B.execute("FQ_OpenModes()")
check(click(B, "Co-op questing"), "Bob clicks Co-op questing")
T.pump(8)
check(B.execute("return FQ_QuestMode()") == "coop", "Bob is co-op")
check(shown(B, "ForeverQuestingTeam"), "co-op opens the team window")
check(B.execute("return FQ_DBView().area") == "Stranglethorn Vale", "co-op: Bob follows Alice's area")
# not asked again
check(B.execute("return FQ_DBView().modeChosen") == True, "the choice is remembered (not asked again)")
# per character: another character on the same account asks for its own
check(A.execute("return FQ_DBView().modeChosen") != True, "Alice hasn't chosen yet: her own choice")
# /fq mode solo
T.slash("Bob", "mode solo")
check(B.execute("return FQ_QuestMode()") == "solo", "/fq mode solo works")
# guide button shows the mode
B.execute("ForeverQuestingGuide:Show()"); GB.MOCK.advance(0.5)
check(B.execute("return ForeverQuestingGuide.teamBtn:GetText()") == "Solo", "the guide's button says Solo")
T.slash("Bob", "mode coop"); GB.MOCK.advance(0.5)
check(B.execute("return ForeverQuestingGuide.teamBtn:GetText()") == "Co-op", "and Co-op")
# Settings no longer has Clear area / Clear route
T.slash("Bob", "options")
texts = B.execute("local o = {} for _, f in ipairs(MOCK.frames) do if f.GetText and f:GetText() and f:IsVisible() then o[#o+1] = f:GetText() end end return table.concat(o, '|')")
check("Clear area" not in texts and "Clear route" not in texts and "How I quest: Co-op" in texts, "Settings: no Clear area / Clear route, and a How I quest setting")
# Clear area in the area picker
B.execute("FQ_OpenPicker()")
check(click(B, "Clear area"), "the area picker has Clear area")
check(B.execute("return FQ_DBView().area") is None, "and it clears the area")
T.finish(exit=False)
print("ALL PASS" if T.ok else "SOME FAILED"); sys.exit(0 if T.ok else 1)
