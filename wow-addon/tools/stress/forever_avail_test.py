"""Simulated test (0.9.72): Riverglades pickups you can't take yet (Gobam's chain) aren't in the
route at all, and join it when they unlock. Uses the real QUESTrightForever.lua. Mock client only."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt
T = tt.Team(["Alice"], levels={"Alice": 42}); check = T.check
L, G = T.clients["Alice"]
L.execute("MOCK.player.faction = 'Horde'")
m = L.execute("return MOCK.player.map")
ids = L.execute("""local o = {} for id, r in pairs(QUESTRIGHT_FOREVER) do if r[1] == "Bloodmaster's Ring" or r[1] == "Our Ogre Friend" then o[#o+1] = r[1] .. "=" .. id end end table.sort(o) return table.concat(o, ",")""")
print("ids", ids)
ring = int(L.execute("return tonumber(QUESTRIGHT_FOREVER[94733][5])"))       # the ring quest Our Ogre Friend needs
ogre = 94733
L.execute("MOCK.questLog = { { title = \"Bloodmaster's Ring\", level = 41, questID = %d, objectives = {} } }" % ring)
steps = [("A Treat for a Friend", "Gobam", 1), ("A Boar's Delight", "Gobam", 1), ("Our Ogre Friend", "Jezap Jinglesprocket", 1),
         ("Bloodmaster's Ring", "Gobam", 3), ("Lack of Surplus", "Someone", 1)]
lua = ",".join('{ map = %d, x = 0.6697, y = 0.1726, stage = %d, key = "%s", title = "%s", npc = "%s" }' % (m, st, k, k, n) for k, n, st in steps)
L.execute("MOCK.player.x, MOCK.player.y = 0.6697, 0.1726; MOCK.prints = {}; FQ_SetMirroredRoute({ %s }, 1); FQ_CheckProgress()" % lua)
keys = lambda: L.execute("local o = {} for _, s in ipairs(FQ_DBView().route) do o[#o+1] = s.key end return table.concat(o, '|')")
cur = lambda: L.execute("local r, i = FQ_RouteSnapshot() return i > 0 and FQ_DBView().route[i].key or nil")
out = L.execute("return table.concat(MOCK.prints, ' / ')")
check(cur() == "Bloodmaster's Ring", "the guide starts with what you can do: turn in Bloodmaster's Ring (%s)" % cur())
check("A Treat for a Friend" not in keys() and "Our Ogre Friend" not in keys() and "A Boar's Delight" not in keys(),
      "Gobam's and Jezap's locked quests aren't in the route at all (%s)" % keys())
check(out == "", "and nothing is said about them (%r)" % out)
# turn in Bloodmaster's Ring: Our Ogre Friend unlocks (not the others yet)
L.execute("MOCK.prints = {}; table.remove(MOCK.questLog, 1); MOCK.event('QUEST_TURNED_IN', %d, 0, 0); MOCK.event('QUEST_LOG_UPDATE'); FQ_CheckProgress()" % ring)
out = L.execute("return table.concat(MOCK.prints, ' / ')")
check("Our Ogre Friend" in keys() and "A Boar's Delight" not in keys(), "turning in Bloodmaster's Ring unlocks Our Ogre Friend only (%s)" % keys())
check("Now offered to you: 'Our Ogre Friend'" in out, "with one line: %s" % out[:120])
check(cur() == "Our Ogre Friend", "and it's the next step, you're at the camp (%s)" % cur())
# accept and turn in Our Ogre Friend: A Boar's Delight
L.execute("MOCK.event('QUEST_TURNED_IN', %d, 0, 0); FQ_CheckProgress()" % ogre)
check("A Boar's Delight" in keys() and "A Treat for a Friend" not in keys(), "then A Boar's Delight (%s)" % keys())
# level: a quest with a higher minimum level stays out
hi = L.execute("for id, r in pairs(QUESTRIGHT_FOREVER) do if r[3] >= 45 and r[5] == '' and (r[4] == '' or r[4] == 'H') then return r[1] end end")
if hi:
    check(L.execute("return FQ_PickupBlocked(%r)" % hi) is not None, "a quest needing a higher level is held back (%s)" % hi)
# the other faction's quests stay out
al = L.execute("for id, r in pairs(QUESTRIGHT_FOREVER) do if r[4] == 'A' and r[3] <= 42 and r[5] == '' then local n = 0 for _, r2 in pairs(QUESTRIGHT_FOREVER) do if r2[1] == r[1] then n = n + 1 end end if n == 1 then return r[1] end end end")
if al:
    check(L.execute("return FQ_PickupBlocked(%r)" % al) == "faction", "Alliance-only quests are left out for Horde (%s)" % al)
# Friz: Smuggler's Paradise needs one of two quests; I Know a Guy is three quests further on
L.execute("FQ_DBView().doneIds = FQ_DBView().doneIds or {}; FQ_DBView().doneIds[94928] = true")
check(L.execute("return FQ_PickupBlocked(\"Smuggler's Paradise\", 'Friz Frazzlespark')") is None, "Smuggler's Paradise: one of its two earlier quests is enough")
check(L.execute("return FQ_PickupBlocked('I Know a Guy', 'Friz Frazzlespark')") == "Smuggler's Bargain", "I Know a Guy waits for Smuggler's Bargain")
check(L.execute("return FQ_PickupBlocked(\"Smuggler's Special\", 'Friz Frazzlespark')") == "Smuggler's Paradise", "Smuggler's Special waits for Smuggler's Paradise")
T.finish(exit=False)
print("ALL PASS" if T.ok else "SOME FAILED"); sys.exit(0 if T.ok else 1)
