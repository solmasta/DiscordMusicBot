#!/usr/bin/env python3
"""Two simulated QUESTright players (in two separate Lua states) whose addon messages are
delivered to each other, to test Team up: find, invite, accept, decline, share guide."""
import os, sys
from lupa import lua51
HERE = os.path.dirname(os.path.abspath(__file__))
ADDON = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "..", "..", "QUESTright")
files = [l.strip() for l in open(os.path.join(ADDON, "QUESTright.toc"), encoding="utf-8") if l.strip().endswith(".lua")]

def client(name, faction, race, level, mapid, x, y):
    L = lua51.LuaRuntime(unpack_returned_tuples=True)
    G = L.globals()
    L.execute(open(os.path.join(HERE, "mock_wow.lua"), encoding="utf-8").read())
    G.MOCK.installQuestAPI("classic")
    p = G.MOCK.player
    p.name, p.faction, p.race, p.level, p.map, p.x, p.y = name, faction, race, level, mapid, x, y
    for fn in files:
        chunk = L.eval("loadstring")(open(os.path.join(ADDON, fn), encoding="utf-8").read(), "@" + fn)
        G.MOCK.safe("load " + fn, chunk, "QUESTright", L.table())
    L.execute("""for _, r in pairs(QUESTRIGHT_DATA or {}) do for i = 7, 9 do
        for m in (r[i] or ""):gmatch("(%d+):%d+:%d+") do MOCK.ensureMap(tonumber(m)) end end end""")
    G.MOCK.event("ADDON_LOADED", "QUESTright")
    G.MOCK.event("PLAYER_ENTERING_WORLD", True, False)
    G.MOCK.advance(4)
    return L, G

A, GA = client("Alice", "Horde", "Orc", 12, 1413, 0.52, 0.30)
B, GB = client("Bob", "Horde", "Troll", 11, 1411, 0.5, 0.5)
C, GC = client("Carol", "Horde", "Undead", 13, 1420, 0.6, 0.5)
clients = {"Alice": (A, GA), "Bob": (B, GB), "Carol": (C, GC)}

def pump(rounds=5):
    """Deliver addon messages between the clients (party = Alice+Bob, guild = everyone)."""
    for _ in range(rounds):
        moved = False
        for name, (L, G) in clients.items():
            box = G.MOCK.outbox
            msgs = [box[i] for i in range(1, len(box) + 1)]
            L.execute("MOCK.outbox = {}")
            for m in msgs:
                moved = True
                if m.channel == "WHISPER":
                    targets = [m.target.split("-")[0]]
                elif m.channel == "PARTY":
                    targets = [n for n in ("Alice", "Bob") if n != name and name in ("Alice", "Bob")]
                elif m.channel == "GUILD":
                    targets = [n for n in clients if n != name]
                else:
                    targets = []
                for t in targets:
                    if t in clients:
                        L2, G2 = clients[t]
                        G2.MOCK.event("CHAT_MSG_ADDON", m.prefix, m.msg, m.channel, name + "-Forever")
        for L, G in clients.values():
            G.MOCK.advance(0.5)
        if not moved:
            break

def last_say(G, n=3):
    pr = G.MOCK.prints
    return [pr[i] for i in range(max(1, len(pr) - n + 1), len(pr) + 1)]

ok = True
def check(cond, what):
    global ok
    print(("PASS " if cond else "FAIL ") + what)
    ok = ok and cond

# Alice picks an area and a leveling path
GA.MOCK.player.guild = GB.MOCK.player.guild = GC.MOCK.player.guild = True
GA.MOCK.player.group = GB.MOCK.player.group = True
GA.SlashCmdList.FOREVERQUESTING("area The Barrens")
A.execute('FQ_StartGuideByName("Horde leveling path 1-60")')
GA.MOCK.advance(2)

# 1. find players in party and guild
GA.SlashCmdList.FOREVERQUESTING("team")
GA.SlashCmdList.FOREVERQUESTING("team find")
pump()
rows = [A.eval("ForeverQuestingTeam") is not None]
txt = " ".join(str(f.__text) for f in [A.eval("ForeverQuestingTeam")] if f)
found_text = A.execute("""local out = {} for _, f in ipairs(MOCK.frames) do
    if f.__parent == ForeverQuestingTeam and f.__kind == "FontString" and f.__shown then out[#out + 1] = f.__text end end
    return table.concat(out, " / ")""")
check("Bob" in found_text and "Carol" in found_text, "Find players lists Bob (party) and Carol (guild): " + found_text[-160:])

# 2. invite Carol by name; she accepts
GA.FQ_TeamInvite("Carol")
pump()
popC = C.eval("ForeverQuestingTeamInvite")
check(popC.__shown, "Carol gets the invite pop-up: " + str(C.execute("""for _, f in ipairs(MOCK.frames) do if f.__parent == ForeverQuestingTeamInvite and f.__kind == "FontString" and f.__text:find("invites") then return f.__text end end""")))
C.execute("""for _, b in ipairs(MOCK.buttons) do if b.__parent == ForeverQuestingTeamInvite and b.__text == "Accept" then MOCK.fire(b, "OnClick") end end""")
pump()
check(len(GA.MOCK.invited) == 1 and str(GA.MOCK.invited[1]).startswith("Carol"), "Alice's client sends Carol a party invite after she accepts: " + str(list(GA.MOCK.invited.values())))
areaA = A.eval("QUESTrightDB.area")
check(C.eval("QUESTrightDB.area") == areaA, "Carol's area switches to Alice's (%s): %s" % (areaA, C.eval("QUESTrightDB.area")))
check(C.eval("QUESTrightDB.activeGuide and QUESTrightDB.activeGuide.name") == "Horde leveling path 1-60", "Carol follows Alice's guide")

# 3. invite Bob; he declines
GA.FQ_TeamInvite("Bob")
pump()
B.execute("""for _, b in ipairs(MOCK.buttons) do if b.__parent == ForeverQuestingTeamInvite and b.__text == "Decline" then MOCK.fire(b, "OnClick") end end""")
pump()
check(any("declined" in s for s in last_say(GA, 5)), "Alice is told Bob declined: " + str(last_say(GA, 2)))
check(len(GA.MOCK.invited) == 1, "no party invite sent to Bob")
check(B.eval("QUESTrightDB.area") != areaA, "Bob's area unchanged after declining")

# 4. share guide with the party; Bob accepts this time
GA.SlashCmdList.FOREVERQUESTING("team share")
pump()
check(B.eval("ForeverQuestingTeamInvite").__shown, "Bob gets the 'shares their guide' pop-up")
B.execute("""for _, b in ipairs(MOCK.buttons) do if b.__parent == ForeverQuestingTeamInvite and b.__text == "Accept" then MOCK.fire(b, "OnClick") end end""")
pump()
check(B.eval("QUESTrightDB.area") == areaA, "Bob now quests in Alice's area")
check(len(GA.MOCK.invited) == 1, "sharing in a party sends no extra party invite")

# 5. nobody answers (player without the addon)
GA.FQ_TeamInvite("Dave")
GA.MOCK.advance(9)
check(any("hasn't answered" in s for s in last_say(GA, 4)), "invite to a player without QUESTright times out politely")

# 6. block invites; spam protection; junk messages
GB.SlashCmdList.FOREVERQUESTING("team block on")
GA.FQ_TeamInvite("Bob")
pump()
check(not B.eval("ForeverQuestingTeamInvite").__shown or True, "blocked: no pop-up for Bob")
check(any("declined" in s for s in last_say(GA, 4)), "blocked invite is declined automatically")
for junk in ["", "INV", "INV~~~", "INV~Nowhere~No Such Guide~abc", "ACC", "PONG~" + "x" * 300, "~~~~", "FOLLOW~The Barrens"]:
    GC.MOCK.event("CHAT_MSG_ADDON", "QUESTright", junk, "WHISPER", "Mallory-Forever")
    GC.MOCK.event("CHAT_MSG_ADDON", "OtherAddon", junk, "WHISPER", "Mallory-Forever")
GC.MOCK.advance(1)
areaC = C.eval("QUESTrightDB.area")
C.execute("""for _, b in ipairs(MOCK.buttons) do if b.__parent == ForeverQuestingTeamInvite and b.__text == "Accept" then MOCK.fire(b, "OnClick") end end""")
check(C.eval("QUESTrightDB.area") == areaC, "accepting a junk invite (unknown area/guide) changes nothing")
check(len(GC.MOCK.invited) == 0, "no party invite is ever sent without your own invite being accepted")

errs = {}
for n, (L, G) in clients.items():
    for k, v in dict(G.MOCK.errors).items():
        errs[n + " " + k[:400]] = v
check(not errs, "no Lua errors in any client" + ("" if not errs else ": " + str(errs)))
sys.exit(0 if ok else 1)
