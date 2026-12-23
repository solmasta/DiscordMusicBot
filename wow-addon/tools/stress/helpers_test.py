"""Simulated test of the questing helpers (0.9.61): party progress + waiting-for, auto-share,
quest item button, auto accept / turn in, key bindings, reminders. Mock client only."""
import os, sys, re
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt

ok = True
T = tt.Team(["Alice", "Bob"]); check = T.check
A, B = T.clients["Alice"][0], T.clients["Bob"][0]
QUEST = "Thwarting Kolkar Aggression"
ROUTE = """{ { map = 1411, x = 0.52, y = 0.43, stage = 2, key = "%s" }, { map = 1411, x = 0.54, y = 0.44, stage = 3, key = "%s" },
             { map = 1411, x = 0.56, y = 0.45, stage = 1, key = "Report to Orgnil" } }""" % (QUEST, QUEST)
for L in (A, B):
    L.execute("""MOCK.questLog = { { title = "%s", level = 10, questID = 786, objectives = { { text = "Kolkar slain: 3/8", done = false } } } }""" % QUEST)
A.execute("FQ_SetMirroredRoute(%s, 1)" % ROUTE)
T.set_party(["Alice", "Bob"], "Alice"); T.pump(25)

# ---- 1. party progress + waiting for ----
check(B.execute("local r, i = FQ_RouteSnapshot() return #r .. '/' .. i") == "3/1", "Bob follows Alice's route at step 1")
A.execute("FQ_OpenGuide(); FQ_GuideRefresh()")
team = A.execute("return ForeverQuestingGuide.team:GetText()") or ""
print("   Alice's guide: " + repr(team))
check("Bob 3/8" in team, "Alice's guide shows Bob's progress (Bob 3/8)")
check("Waiting for Bob 3/8" in team, "Alice (team leader) sees she's waiting for Bob")
B.execute("MOCK.questLog[1].objectives[1].text = 'Kolkar slain: 8/8'; MOCK.questLog[1].objectives[1].done = true; MOCK.questLog[1].complete = true")
T.pump(4)
A.execute("FQ_GuideRefresh()")
team = A.execute("return ForeverQuestingGuide.team:GetText()") or ""
print("   Alice's guide: " + repr(team))
check("Bob |cff55ff55ready" in team and "Waiting" not in team, "Bob finishes: shown as ready, no longer waiting")
B.execute("FQ_OpenGuide(); FQ_GuideRefresh()")
bt = B.execute("return ForeverQuestingGuide.team:GetText()") or ""
check("Alice 3/8" in bt and "Waiting" not in bt, "Bob (follower) sees Alice's progress, no 'waiting' line: " + repr(bt))

# ---- 2. auto-share quests the team leader accepts ----
A.execute("MOCK.pushed = 0; MOCK.dialogTitle = 'Lazy Peons'; MOCK.npcIsPlayer = false")
A.execute("table.insert(MOCK.questLog, { title = 'Lazy Peons', level = 4, questID = 5441, objectives = {} })")
A.execute("MOCK.event('QUEST_DETAIL'); MOCK.event('QUEST_ACCEPTED', 2, 5441)"); T.pump(3)
check((A.execute("return MOCK.pushed") or 0) >= 1, "Alice (team leader) accepts a quest: it's shared with the party")
B.execute("MOCK.pushed = 0; MOCK.dialogTitle = 'Lazy Peons'")
B.execute("table.insert(MOCK.questLog, { title = 'Lazy Peons', level = 4, questID = 5441, objectives = {} })")
B.execute("MOCK.event('QUEST_DETAIL'); MOCK.event('QUEST_ACCEPTED', 2, 5441)"); T.pump(3)
check((B.execute("return MOCK.pushed") or 0) == 0, "Bob (not leading) accepting a quest doesn't share it")
A.execute("MOCK.pushed = 0; MOCK.event('QUEST_ACCEPTED', 2, 5441)"); T.pump(3)
check((A.execute("return MOCK.pushed") or 0) >= 1, "accepted with no quest window first (quest log index only): still shared")
A.execute("MOCK.pushed = 0; FQ_DBView().autoShareTeam = false; MOCK.event('QUEST_DETAIL'); MOCK.event('QUEST_ACCEPTED', 2, 5441)"); T.pump(3)
check((A.execute("return MOCK.pushed") or 0) == 0, "auto-share off in Settings: not shared")

# ---- 3. quest item button ----
A.execute("FQ_SetMirroredRoute(%s, 1)" % ROUTE)
A.execute("""
MOCK.questLog[1].complete = false; MOCK.questLog[1].objectives[1].text = 'Use the Kolkar Banner: 0/1'
MOCK.bag = { [0] = { 6948, 1, 9999 } }
C_Container = { GetContainerNumSlots = function(b) return MOCK.bag[b] and #MOCK.bag[b] or 0 end,
                GetContainerItemID = function(b, s) return MOCK.bag[b] and MOCK.bag[b][s] end,
                GetContainerNumFreeSlots = function(b) return b == 0 and 5 or 0 end }
function GetItemInfoInstant(id) if id == 9999 then return id, '', '', '', 1, 12 end return id, '', '', '', 1, 0 end
function GetItemSpell(id) if id == 9999 then return 'Plant Banner', 1 end end
function GetItemInfo(id) if id == 9999 then return 'Kolkar Banner' end return 'Hearthstone' end
function GetItemCount(id) return 1 end
function InCombatLockdown() return MOCK.combat or false end
FQ_SetRouteIndex(1); FQ_GuideRefresh()""")
shown = A.execute("return QUESTrightItemButton:IsShown()")
attr = A.execute("return QUESTrightItemButton:GetAttribute('item')")
check(shown and attr == "Kolkar Banner", "the step's quest item gets a button (%s, %s)" % (shown, attr))
A.execute("MOCK.combat = true; MOCK.bag[0][3] = nil; FQ_GuideRefresh()")
check(A.execute("return QUESTrightItemButton:IsShown()"), "in combat the button isn't changed (secure)")
A.execute("MOCK.combat = false; MOCK.event('PLAYER_REGEN_ENABLED')")
check(not A.execute("return QUESTrightItemButton:IsShown()"), "out of combat: item gone, button hidden")
A.execute("FQ_HideGuide(); MOCK.bag[0][3] = 9999; FQ_ItemButtonUpdate(FQ_DBView().route[1])")
check(not A.execute("return QUESTrightItemButton:IsShown()"), "guide closed: no item button")
A.execute("FQ_OpenGuide()")

# ---- 4. auto accept / turn in ----
A.execute("FQ_SetMirroredRoute(%s, 1)" % ROUTE)
A.execute("""MOCK.calls = {}
function AcceptQuest() table.insert(MOCK.calls, 'accept') end
function CompleteQuest() table.insert(MOCK.calls, 'complete') end
function GetQuestReward(i) table.insert(MOCK.calls, 'reward' .. tostring(i)) end
function IsQuestCompletable() return true end
function GetQuestMoneyToGet() return 0 end
MOCK.choices = 0
function GetNumQuestChoices() return MOCK.choices end
MOCK.shift = false""")
def calls(): return list((A.execute("return table.concat(MOCK.calls, ',')") or "").split(",")) if A.execute("return #MOCK.calls") else []
A.execute("MOCK.dialogTitle = 'Report to Orgnil'; MOCK.event('QUEST_DETAIL')")
check(calls() == [], "auto accept is off by default")
A.execute("FQ_DBView().autoQuest = true; MOCK.event('QUEST_DETAIL')")
check(calls() == ["accept"], "setting on: a route quest is accepted")
A.execute("MOCK.calls = {}; MOCK.dialogTitle = 'Some Random Quest'; MOCK.event('QUEST_DETAIL')")
check(calls() == [], "a quest that isn't in the route isn't accepted")
A.execute("MOCK.calls = {}; MOCK.dialogTitle = 'Report to Orgnil'; MOCK.shift = true; MOCK.event('QUEST_DETAIL'); MOCK.shift = false")
check(calls() == [], "holding Shift: not accepted")
A.execute("MOCK.calls = {}; MOCK.event('QUEST_PROGRESS'); MOCK.event('QUEST_COMPLETE')")
check(calls() == [], "a hand-in that isn't a quest in your log (cloth, marks) is left to you: %s" % calls())
A.execute("table.insert(MOCK.questLog, { title = 'Report to Orgnil', level = 5, questID = 823, complete = true, objectives = {} })")
A.execute("MOCK.calls = {}; MOCK.event('QUEST_PROGRESS'); MOCK.event('QUEST_COMPLETE')")
check(calls() == ["complete", "reward0"], "turn-in with no reward choice is done for you: %s" % calls())
A.execute("MOCK.calls = {}; MOCK.choices = 3; MOCK.event('QUEST_COMPLETE')")
check(calls() == [], "with a reward choice it waits for you to choose")
A.execute("MOCK.calls = {}; MOCK.choices = 1; MOCK.event('QUEST_COMPLETE')")
check(calls() == ["reward1"], "one reward: taken")
A.execute("MOCK.calls = {}; MOCK.dialogTitle = 'Some Random Quest'; MOCK.npc = 'Bob'; MOCK.npcIsPlayer = true; MOCK.event('QUEST_DETAIL')")
check(calls() == [], "Alice leads: a quest shared by Bob isn't auto-accepted")
B.execute("""MOCK.calls = {}; function AcceptQuest() table.insert(MOCK.calls, 'accept') end
FQ_DBView().autoQuest = true; MOCK.dialogTitle = 'Some Random Quest'; MOCK.npc = 'Alice'; MOCK.npcIsPlayer = true; MOCK.event('QUEST_DETAIL')""")
check(B.execute("return #MOCK.calls") == 1, "Bob: a quest shared by the team leader is accepted")
A.execute("""MOCK.calls = {}; MOCK.npcIsPlayer = false
C_GossipInfo = { GetActiveQuests = function() return { { title = 'X', questID = 1, isComplete = false }, { title = 'Y', questID = 2, isComplete = true } } end,
  GetAvailableQuests = function() return {} end,
  SelectActiveQuest = function(id) table.insert(MOCK.calls, 'active' .. id) end, SelectAvailableQuest = function(id) table.insert(MOCK.calls, 'avail' .. id) end }
MOCK.event('GOSSIP_SHOW')""")
check(calls() == ["active2"], "gossip: the completed quest is picked: %s" % calls())

# ---- 5. key bindings ----
A.execute("FQ_DBView().autoQuest = false; FQ_SetRouteIndex(1)")
A.execute("FQ_BindNext()")
check(A.execute("local r, i = FQ_RouteSnapshot() return i") == 2, "key binding: Next step")
A.execute("FQ_BindPrev()")
check(A.execute("local r, i = FQ_RouteSnapshot() return i") == 1, "key binding: Previous step")
A.execute("FQ_BindToggle()"); h = A.execute("return FQ_GuideShown()"); A.execute("FQ_BindToggle()")
check(h != A.execute("return FQ_GuideShown()"), "key binding: show / hide the guide")
import xml.dom.minidom
doc = xml.dom.minidom.parse(os.path.join(tt.ADDON, "Bindings.xml"))
names = [b.getAttribute("name") for b in doc.getElementsByTagName("Binding")]
labels = [A.execute("return _G['BINDING_NAME_' .. '%s']" % n) for n in names]
check(len(names) == 4 and all(labels), "Bindings.xml is valid and every binding has a name: %s" % labels)

# ---- 6. reminders ----
A.execute("MOCK.event('PLAYER_LEVEL_UP', 14)")
r = A.execute("return FQ_ReminderText() or ''")
check("class trainer" in r, "level 14: trainer reminder (%r)" % r)
A.execute("MOCK.event('TRAINER_SHOW')")
check("trainer" not in (A.execute("return FQ_ReminderText() or ''")), "visiting the trainer clears it")
A.execute("MOCK.event('PLAYER_LEVEL_UP', 15)")
check("trainer" not in (A.execute("return FQ_ReminderText() or ''")), "odd levels: no trainer reminder")
A.execute("function GetInventoryItemDurability(s) if s == 5 then return 10, 100 end return 50, 100 end")
check("repair" in (A.execute("return FQ_ReminderText() or ''")), "low durability: repair reminder")
A.execute("C_Container.GetContainerNumFreeSlots = function() return 0 end")
check("Bags nearly full" in (A.execute("return FQ_ReminderText() or ''")), "full bags: sell reminder")
A.execute("FQ_GuideRefresh()")
check("repair" in (A.execute("return ForeverQuestingGuide.remind:GetText()") or ""), "reminders show in the guide window")
A.execute("FQ_DBView().reminders = false")
check(not A.execute("return FQ_ReminderText()"), "reminders off in Settings")

# ---- 7. guide window size and opacity (0.9.62) ----
A.execute("ForeverQuestingOptions:Hide(); ForeverQuestingOptions:Show()")
sl = A.execute("""local o = {} for _, c in ipairs(MOCK.frames) do if c.__kind == 'Slider' then local t = _G[c.__name .. 'Text'] o[#o+1] = c.__name .. '=' .. (t and t:GetText() or '') end end return table.concat(o, ';')""")
def slider(label):
    for part in sl.split(";"):
        if label in part: return part.split("=")[0]
size, bgs, alp = slider("Guide window size"), slider("Guide background opacity"), slider("Guide window opacity")
check(size and bgs and alp, "Settings has size, background opacity and window opacity sliders")
check(A.execute("local lo = %s:GetMinMaxValues() return lo" % size) <= 0.4, "the guide can be made as small as 0.4x")
A.execute("%s:SetValue(0.4); %s:SetValue(0.2); %s:SetValue(0.6)" % (size, bgs, alp))
check(abs(A.execute("return ForeverQuestingGuide:GetScale()") - 0.4) < 1e-6, "size 0.4x applied")
check(abs(A.execute("return ForeverQuestingGuide.solid:GetAlpha()") - 0.2) < 1e-6, "background opacity 20% applied")
check(abs(A.execute("return ForeverQuestingGuide:GetAlpha()") - 0.6) < 1e-6, "window opacity 60% applied")
check(abs(A.execute("return FQ_DBView().guideBg") - 0.2) < 1e-6 and abs(A.execute("return FQ_DBView().guideAlpha") - 0.6) < 1e-6, "opacity is saved")

T.pump(5)
T.finish(exit=False); ok = ok and T.ok
print("ALL PASS" if ok else "SOME FAILED")
sys.exit(0 if ok else 1)
