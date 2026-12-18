#!/usr/bin/env python3
"""Team up test: three simulated QUESTright players (separate Lua states) whose party addon
messages are delivered to each other. The party leader's area and guide must reach every
member automatically, with no invites or pop-ups."""
import os, sys
from lupa import lua51
HERE = os.path.dirname(os.path.abspath(__file__))
ADDON = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, "..", "..", "QUESTright")
files = [l.strip() for l in open(os.path.join(ADDON, "QUESTright.toc"), encoding="utf-8") if l.strip().endswith(".lua")]
NAMES = ["Alice", "Bob", "Carol"]
LEVELS = {"Alice": 12, "Bob": 11, "Carol": 13, "Dave": 12}

def client(name):
    L = lua51.LuaRuntime(unpack_returned_tuples=True)
    G = L.globals()
    L.execute(open(os.path.join(HERE, "mock_wow.lua"), encoding="utf-8").read())
    G.MOCK.installQuestAPI("classic")
    p = G.MOCK.player
    p.name, p.faction, p.race, p.level, p.map, p.x, p.y = name, "Horde", "Orc", LEVELS[name], 1411, 0.5, 0.5
    for fn in files:
        chunk = L.eval("loadstring")(open(os.path.join(ADDON, fn), encoding="utf-8").read(), "@" + fn)
        G.MOCK.safe("load " + fn, chunk, "QUESTright", L.table())
    L.execute("""for _, r in pairs(QUESTRIGHT_DATA or {}) do for i = 7, 9 do
        for m in (r[i] or ""):gmatch("(%d+):%d+:%d+") do MOCK.ensureMap(tonumber(m)) end end end""")
    G.MOCK.event("ADDON_LOADED", "QUESTright")
    G.MOCK.event("PLAYER_ENTERING_WORLD", True, False)
    G.MOCK.advance(3)
    return L, G

clients = {n: client(n) for n in NAMES}
party = []

def set_party(names, leader):
    global party
    party = list(names)
    for n, (L, G) in clients.items():
        M = G.MOCK
        if n in party:
            M.player.group = True
            L.execute("MOCK.party = {}")
            for i, o in enumerate([x for x in party if x != n]):
                M.party[i + 1] = o
            M.leader = leader
        else:
            M.player.group = False
            L.execute("MOCK.party = {}")
            M.leader = None
        M.event("GROUP_ROSTER_UPDATE")

def pump(secs=6):
    for _ in range(int(secs * 2)):
        for n, (L, G) in clients.items():
            box = G.MOCK.outbox
            msgs = [box[i] for i in range(1, len(box) + 1)]
            L.execute("MOCK.outbox = {}")
            for m in msgs:
                if m.channel in ("PARTY", "RAID") and n in party:
                    for t in party:
                        if t != n:
                            clients[t][1].MOCK.event("CHAT_MSG_ADDON", m.prefix, m.msg, m.channel, n + "-Forever")
        for L, G in clients.values():
            G.MOCK.advance(0.5)

def state(n):
    L = clients[n][0]
    return (L.eval("QUESTrightDB.area"), L.eval("QUESTrightDB.activeGuide and QUESTrightDB.activeGuide.name"))

def slash(n, cmd): clients[n][1].SlashCmdList.FOREVERQUESTING(cmd)
def says(n, k=4):
    pr = clients[n][1].MOCK.prints
    return " | ".join(str(pr[i]) for i in range(max(1, len(pr) - k + 1), len(pr) + 1))

ok = True
def check(cond, what):
    global ok
    print(("PASS " if cond else "FAIL ") + what)
    ok = ok and cond

# Alice sets up, then forms a party with Bob and Carol (normal game invites)
slash("Alice", "area The Barrens")
pump(1)
set_party(NAMES, "Alice")
pump()
check(state("Bob")[0] == "The Barrens" and state("Carol")[0] == "The Barrens",
      "joining the party is enough: Bob and Carol follow Alice's area automatically %s %s" % (state("Bob"), state("Carol")))

# Alice starts a guide -> everyone follows, no clicks
clients["Alice"][0].execute('FQ_StartGuideByName("Horde leveling path 1-60")')
pump()
a = state("Alice")
check(state("Bob") == a and state("Carol") == a, "Alice starts a guide; Bob and Carol follow it: %s / %s / %s" % (a, state("Bob"), state("Carol")))

# Alice changes area again -> followers update
slash("Alice", "area Durotar")
pump()
a = state("Alice")
check(state("Bob")[0] == "Durotar" and state("Carol")[0] == "Durotar", "Alice changes area; everyone switches: %s %s" % (state("Bob"), state("Carol")))

# Bob picks his own area: he stops following but stays in the party
slash("Bob", "area Mulgore")
pump()
check(state("Bob")[0] == "Mulgore", "Bob can pick his own area")
check("no longer following" in says("Bob", 6), "Bob is told he stopped following (still in the party)")
slash("Alice", "area The Barrens")
pump()
check(state("Bob")[0] == "Mulgore" and state("Carol")[0] == "The Barrens", "Alice's next change moves Carol, not Bob: Bob %s, Carol %s" % (state("Bob"), state("Carol")))

# Bob presses Follow leader -> back in step, no re-invite
slash("Bob", "team follow")
pump()
check(state("Bob") == state("Alice"), "one click (Follow leader) puts Bob back in step: %s" % (state("Bob"),))

# Window shows everyone
slash("Alice", "team")
pump(2)
txt = clients["Alice"][0].execute("""local out = {} for _, f in ipairs(MOCK.frames) do
    local p = f.__parent
    if (p == ForeverQuestingTeam or (p and p.__parent == ForeverQuestingTeam)) and f.__kind == "FontString" and f:IsShown() then out[#out + 1] = f.__text end end
    return table.concat(out, " / ")""")
check("Bob" in txt and "Carol" in txt and "party leader" in txt, "Alice's Team window lists Bob and Carol and says she leads: ..." + txt[-150:])

# Leadership passes to Carol -> everyone follows Carol
set_party(NAMES, "Carol")
pump(2)
slash("Carol", "area Thousand Needles")
pump()
check(state("Alice")[0] == "Thousand Needles" and state("Bob")[0] == "Thousand Needles", "new leader Carol: Alice and Bob follow her")

# A non-leader's state message is ignored
clients["Bob"][1].MOCK.event("CHAT_MSG_ADDON", "QUESTright", "STATE~Westfall~~12", "PARTY", "Alice-Forever")
pump(1)
check(state("Bob")[0] == "Thousand Needles", "only the leader can move the party (spoofed non-leader message ignored)")
clients["Bob"][1].MOCK.event("CHAT_MSG_ADDON", "QUESTright", "STATE~Westfall~~12", "WHISPER", "Mallory-Forever")
pump(1)
check(state("Bob")[0] == "Thousand Needles", "whispers from outside the party are ignored")

# Someone reloads (UI reload = new client): caught up without anything from the leader
clients["Bob"] = client("Bob")
set_party(NAMES, "Carol")
pump()
check(state("Bob")[0] == "Thousand Needles", "after a reload Bob is back in step automatically: %s" % (state("Bob"),))

# Leaving the party: nothing changes, no errors
set_party(["Alice", "Carol"], "Carol")
slash("Carol", "area Desolace")
pump()
check(state("Bob")[0] == "Thousand Needles" and state("Alice")[0] == "Desolace", "Bob left: he isn't moved any more; Alice still follows Carol")

# Following switched off
slash("Alice", "team follow off")
slash("Carol", "area Feralas")
pump()
check(state("Alice")[0] == "Desolace", "with following switched off, Alice stays put")

errs = {}
for n, (L, G) in clients.items():
    for k, v in dict(G.MOCK.errors).items():
        errs[n + " " + k[:500]] = v
check(not errs, "no Lua errors in any client" + ("" if not errs else ": " + str(errs)))
sys.exit(0 if ok else 1)
