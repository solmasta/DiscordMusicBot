"""Simulated test (0.9.70): the route said "Accept Crate Run" from Friz Frazzlespark, but
he only offered Harbor Errand. Talking to an NPC now checks what they really offer.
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
steps = [("Crate Run", F), ("Box Delivery", F), ("Odd Cargo", F), ("Harbor Errand", F), ("Spice Hunt", "Someone Else")]
lua = ",".join('{ map = %d, x = 0.771, y = 0.529, stage = 1, key = "%s", title = "pickup: %s", npc = "%s" }' % (m, k.replace('"', ''), k, n) for k, n in steps)
L.execute("FQ_SetMirroredRoute({ %s }, 1); FQ_TeamStopMirror = FQ_TeamStopMirror" % lua)
# not following anyone: make sure it's our own route
L.execute("if FQ_TeamMirroring and FQ_TeamMirroring() and FQ_TeamUnfollow then FQ_TeamUnfollow() end")
mir = L.execute("return FQ_TeamMirroring and FQ_TeamMirroring() and true or false")
cur = lambda: L.execute("local r, i = FQ_RouteSnapshot() return i > 0 and FQ_DBView().route[i].key or nil")
check(cur() == "Crate Run", "starts on Crate Run")
L.execute("MOCK.npc = 'Friz Frazzlespark'; MOCK.gossip = { \"Harbor Errand\" }; MOCK.prints = {}; MOCK.event('GOSSIP_SHOW')")
out = L.execute("return table.concat(MOCK.prints, ' / ')")
check(cur() == "Harbor Errand", "talking to Friz: the guide moves to what he offers (%s)" % cur())
check("offer" not in out and "Skipped" not in out, "without talking about the ones he doesn't offer (%r)" % out[:200])
keys = L.execute("local o = {} for _, s in ipairs(FQ_DBView().route) do o[#o+1] = s.key end return table.concat(o, '|')")
# accept it; Spice Hunt (another NPC) stays in the route
L.execute("table.insert(MOCK.questLog, { title = \"Harbor Errand\", level = 43, questID = 90001, objectives = {} }); MOCK.event('QUEST_LOG_UPDATE'); FQ_CheckProgress()")
check(cur() == "Spice Hunt", "after accepting, on to the next NPC's quest (%s)" % cur())
# the guide doesn't send you back for the skipped ones
L.execute("FQ_CheckProgress()")
check(cur() == "Spice Hunt", "skipped quests don't come back by themselves")
# turn something in to Friz: his skipped quests are tried again, as the next step (you're there)
L.execute("MOCK.prints = {}; MOCK.event('QUEST_COMPLETE'); MOCK.event('QUEST_TURNED_IN', 90001, 0, 0); FQ_CheckProgress()")
check(cur() in ("Crate Run", "Box Delivery", "Odd Cargo"), "after a turn-in to Friz, his skipped quests are tried again (%s)" % cur())
# he offers Crate Run now
L.execute("MOCK.gossip = { 'Crate Run' }; MOCK.prints = {}; MOCK.event('GOSSIP_SHOW')")
check(cur() == "Crate Run", "the one he offers now is the step (%s)" % cur())
# a different NPC's gossip changes nothing
L.execute("MOCK.npc = 'Rex Hardwire'; MOCK.gossip = {}; MOCK.event('GOSSIP_SHOW')")
check(cur() == "Crate Run", "talking to another NPC changes nothing")
# level up: everything skipped is tried again
L.execute("MOCK.npc = 'Friz Frazzlespark'; MOCK.gossip = { 'Crate Run' }; MOCK.event('GOSSIP_SHOW')")
n0 = L.execute("local n = 0 for _ in pairs(FQ_DBView().notOffered or {}) do n = n + 1 end return n")
L.execute("MOCK.event('PLAYER_LEVEL_UP', 43)")
n1 = L.execute("local n = 0 for _ in pairs(FQ_DBView().notOffered or {}) do n = n + 1 end return n")
check(n0 > 0 and n1 == 0, "a level up tries them all again (%d -> %d)" % (n0, n1))

T.finish(exit=False)
print("ALL PASS" if T.ok else "SOME FAILED"); sys.exit(0 if T.ok else 1)
