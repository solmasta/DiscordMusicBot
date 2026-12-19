"""Simulated test (0.9.69): text under the arrow (Off / Short / Full), name and distance
switches, text size. Mock client only."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt
T = tt.Team(["Alice"], levels={"Alice": 40}); check = T.check
L = T.clients["Alice"][0]
m = L.execute("return MOCK.player.map")
L.execute("""MOCK.questLog = { { title = "Captain's Documents", level = 41, questID = 1166, objectives = {
    { text = "Captain's Documents: 0/1", done = false }, { text = "Ogre Scalp: 3/3", done = true } } } }""")
L.execute('FQ_SetMirroredRoute({ { map = %d, x = 0.6, y = 0.5, stage = 2, key = "Captain\'s Documents", title = "Captain\'s Documents" } }, 1); FQ_ApplyScales()' % m)
hint = lambda: L.execute("return ForeverQuestingArrow.hint:GetText()") or ""
shown = lambda w: L.execute("return ForeverQuestingArrow.%s:IsShown() and true or false" % w)
h = hint()
check(L.execute("return FQ_ArrowTextMode()") == "short", "short is the default")
check("Captain's Documents: 0/1" in h and "Ogre Scalp" not in h, "short: only what's still to do (%r)" % h)
check("Tip:" not in h and "Objective:" not in h and "Spot not learned" not in h, "short: no tips or descriptions")
check(h.count("\n") <= 2, "short: at most a few lines")
# the old 'tips off' choice is kept
L.execute("FQ_DBView().arrowTips = false; FQ_ApplyArrowText()")
check(L.execute("return FQ_ArrowTextMode()") == "off" and not shown("hint"), "an old 'tips off' choice stays off")
L.execute("FQ_DBView().arrowText = 'full'; FQ_ApplyArrowText()")
h = hint()
check(shown("hint") and "Tip:" in h and "Ogre Scalp" in h, "full: the whole hint, as before")
check("Spot not learned" not in h or L.execute("return #(FQ_ObjectiveGroups(\"Captain's Documents\") or {})") == 0,
      "full: no 'spot not learned' when objective spots are known")
L.execute("FQ_DBView().arrowText = 'off'; FQ_ApplyArrowText()")
check(not shown("hint"), "off: nothing under the arrow")
L.execute("FQ_DBView().arrowText = nil; FQ_DBView().arrowTips = nil; FQ_DBView().arrowName = false; FQ_DBView().arrowDist = false; FQ_ApplyArrowText()")
check(not shown("title") and not shown("dist") and shown("hint"), "name and distance can be hidden")
L.execute("FQ_DBView().arrowName = nil; FQ_DBView().arrowDist = nil; FQ_DBView().arrowTextScale = 1.3; FQ_ApplyArrowText()")
check(shown("title") and shown("dist"), "and shown again")
# pickup step: who to talk to; level warning short
L.execute("FQ_DBView().arrowTextScale = nil")
L.execute('FQ_SetMirroredRoute({ { map = %d, x = 0.6, y = 0.5, stage = 1, key = "Stinky\'s Escape", title = "pickup", npc = "Stinky Ignatz", level = 44 } }, 1); FQ_ApplyArrowText()' % m)
h = hint()
check("From Stinky Ignatz" in h and "Level 44 quest (+4)" in h and "DANGEROUS" not in h, "pickup, short: who and a short level warning (%r)" % h)
# settings window builds with the new controls
T.slash("Alice", "options")
texts = L.execute("local o = {} for _, f in ipairs(MOCK.frames) do if f.GetText and f:GetText() then o[#o+1] = f:GetText() end end return table.concat(o, '|')") or ""
check("Text under the arrow: Short" in texts and "Arrow shows distance" in texts and "Arrow text size" in texts, "Settings has the new arrow text controls")
T.finish(exit=False)
print("ALL PASS" if T.ok else "SOME FAILED"); sys.exit(0 if T.ok else 1)
