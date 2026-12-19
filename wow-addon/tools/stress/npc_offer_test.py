"""Simulated test (0.9.70): the route said "Accept I Know a Guy" from Friz Frazzlespark, but
he only offered Smuggler's Paradise. Talking to an NPC now checks what they really offer.
Mock client only."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt
T = tt.Team(["Alice"], levels={"Alice": 42}); check = T.check
L, G = T.clients["Alice"]
m = L.execute("return MOCK.player.map")
L.execute("""MOCK.gossip = {}
C_GossipInfo = C_GossipInfo or {}
C_GossipInfo.GetAvailableQuests = function() local o = {} for i, t in ipairs(MOCK.gossip) do o[i] = { title = t, questID = 90000 + i } end return o end
C_GossipInfo.GetActiveQuests = function() return {} end
MOCK.player.x, MOCK.player.y = 0.771, 0.529""")
F = "Friz Frazzlespark"
steps = [("I Know a Guy", F), ("Shipping and Handling", F), ("Smuggler's Special", F), ("Smuggler's Paradise", F), ("Key Ingredients", "Someone Else")]
lua = ",".join('{ map = %d, x = 0.771, y = 0.529, stage = 1, key = "%s", title = "pickup: %s", npc = "%s" }' % (m, k.replace('"', ''), k, n) for k, n in steps)
L.execute("FQ_SetMirroredRoute({ %s }, 1); FQ_TeamStopMirror = FQ_TeamStopMirror" % lua)
# not following anyone: make sure it's our own route
L.execute("if FQ_TeamMirroring and FQ_TeamMirroring() and FQ_TeamUnfollow then FQ_TeamUnfollow() end")
mir = L.execute("return FQ_TeamMirroring and FQ_TeamMirroring() and true or false")
cur = lambda: L.execute("local r, i = FQ_RouteSnapshot() return i > 0 and FQ_DBView().route[i].key or nil")
check(cur() == "I Know a Guy", "starts on I Know a Guy")
L.execute("MOCK.npc = 'Friz Frazzlespark'; MOCK.gossip = { \"Smuggler's Paradise\" }; MOCK.prints = {}; MOCK.event('GOSSIP_SHOW')")
out = L.execute("return table.concat(MOCK.prints, ' / ')")
check(cur() == "Smuggler's Paradise", "talking to Friz: the guide moves to what he offers (%s)" % cur())
check("doesn't offer 'I Know a Guy', 'Shipping and Handling', 'Smuggler's Special' right now" in out, "and says which he doesn't offer: %s" % out[:200])
check(out.count("doesn't offer") == 1, "in one line")
# accept it; Key Ingredients (another NPC) stays in the route
L.execute("table.insert(MOCK.questLog, { title = \"Smuggler's Paradise\", level = 43, questID = 90001, objectives = {} }); MOCK.event('QUEST_LOG_UPDATE'); FQ_CheckProgress()")
check(cur() == "Key Ingredients", "after accepting, on to the next NPC's quest (%s)" % cur())
# the guide doesn't send you back for the skipped ones
L.execute("FQ_CheckProgress()")
check(cur() == "Key Ingredients", "skipped quests don't come back by themselves")
# turn something in to Friz: his skipped quests are tried again, as the next step (you're there)
L.execute("MOCK.prints = {}; MOCK.event('QUEST_COMPLETE'); MOCK.event('QUEST_TURNED_IN', 90001, 0, 0); FQ_CheckProgress()")
check(cur() in ("I Know a Guy", "Shipping and Handling", "Smuggler's Special"), "after a turn-in to Friz, his skipped quests are tried again (%s)" % cur())
# he offers I Know a Guy now
L.execute("MOCK.gossip = { 'I Know a Guy' }; MOCK.prints = {}; MOCK.event('GOSSIP_SHOW')")
check(cur() == "I Know a Guy", "the one he offers now is the step (%s)" % cur())
# a different NPC's gossip changes nothing
L.execute("MOCK.npc = 'Rex Hardwire'; MOCK.gossip = {}; MOCK.event('GOSSIP_SHOW')")
check(cur() == "I Know a Guy", "talking to another NPC changes nothing")
# level up: everything skipped is tried again
L.execute("MOCK.npc = 'Friz Frazzlespark'; MOCK.gossip = { 'I Know a Guy' }; MOCK.event('GOSSIP_SHOW')")
n0 = L.execute("local n = 0 for _ in pairs(FQ_DBView().notOffered or {}) do n = n + 1 end return n")
L.execute("MOCK.event('PLAYER_LEVEL_UP', 43)")
n1 = L.execute("local n = 0 for _ in pairs(FQ_DBView().notOffered or {}) do n = n + 1 end return n")
check(n0 > 0 and n1 == 0, "a level up tries them all again (%d -> %d)" % (n0, n1))

# Gobam: no yellow !, so talking to him opens nothing. At the NPC, Skip becomes "Not offered".
G2 = ["A Treat for a Friend", "A Boar's Delight", "Pay to Play"]
lua = ",".join('{ map = %d, x = 0.6697, y = 0.1726, stage = 1, key = "%s", title = "pickup: %s", npc = "Gobam" }' % (m, k, k) for k in G2)
lua += ',{ map = %d, x = 0.30, y = 0.30, stage = 1, key = "Far Quest", title = "pickup: Far Quest", npc = "Someone" }' % m
L.execute("FQ_DBView().notOffered = {}; MOCK.player.x, MOCK.player.y = 0.6697, 0.1726; FQ_SetMirroredRoute({ %s }, 1)" % lua)
T.slash("Alice", "guide")
G.MOCK.advance(0.5)
skipTxt = L.execute("for _, f in ipairs(MOCK.frames) do if f.GetText and (f:GetText() == 'Not offered >' or f:GetText() == 'Skip >') and f.GetScript and f:GetScript('OnClick') then return f:GetText() end end")
check(skipTxt == "Not offered >", "at Gobam, the Skip button says Not offered (%s)" % skipTxt)
L.execute("MOCK.prints = {}; for _, f in ipairs(MOCK.frames) do if f.GetText and f:GetText() == 'Not offered >' and f.GetScript and f:GetScript('OnClick') then f:GetScript('OnClick')(f) break end end")
out = L.execute("return table.concat(MOCK.prints, ' / ')")
check(cur() == "Far Quest", "Not offered sets aside all of Gobam's pickups (%s)" % cur())
check("Gobam doesn't offer 'A Treat for a Friend', 'A Boar's Delight', 'Pay to Play'" in out, "and says so: %s" % out[:160])
G.MOCK.advance(0.5)
skipTxt = L.execute("for _, f in ipairs(MOCK.frames) do if f.GetText and (f:GetText() == 'Not offered >' or f:GetText() == 'Skip >') and f.GetScript and f:GetScript('OnClick') then return f:GetText() end end")
check(skipTxt == "Skip >", "away from the quest giver it's Skip again (%s)" % skipTxt)
T.finish(exit=False)
print("ALL PASS" if T.ok else "SOME FAILED"); sys.exit(0 if T.ok else 1)
