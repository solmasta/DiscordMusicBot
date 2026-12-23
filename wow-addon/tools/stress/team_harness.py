"""Shared helpers: several simulated QUESTright clients with party addon messages between them."""
import re, os, sys
from lupa import lua51
HERE = os.path.dirname(os.path.abspath(__file__))
ADDON = os.environ.get("QR_ADDON") or os.path.join(HERE, "..", "..", "QUESTright")
FILES = [l.strip() for l in open(os.path.join(ADDON, "QUESTright.toc"), encoding="utf-8") if l.strip().endswith(".lua")]

def guide_name(zone, side):
    """the built-in guide for a zone (its levels, in the name, change with the data)"""
    src = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "QUESTright", "QUESTrightRoutes.lua"), encoding="utf-8").read()
    return re.search(r'name = "(%s \d+-\d+ quests \(%s\))"' % (re.escape(zone), side), src).group(1)

class Team:
    def __init__(self, names, levels=None, surnames=False):
        self.surnames = surnames
        self.names = list(names)
        self.levels = levels or {n: 12 for n in names}
        self.saved = {}            # name -> saved variables text (survives relog)
        self.clients = {}
        self.party, self.leader = [], None
        self.drop_until = -1
        self.chatlog = []
        self.whisper_errors = 0
        self.party_addon_ok = True     # does the server pass on hidden PARTY messages?
        self.whisper_addon_ok = True   # ... and hidden whispers?
        self.ok = True
        for n in names:
            self.clients[n] = self._client(n, False)

    def _client(self, name, in_party):
        L = lua51.LuaRuntime(unpack_returned_tuples=True)
        G = L.globals()
        L.execute(open(os.path.join(HERE, "mock_wow.lua"), encoding="utf-8").read())
        G.MOCK.installQuestAPI("classic")
        G.MOCK.version = getattr(self, "version", None)
        G.MOCK.surnames = getattr(self, "surnames", False)
        p = G.MOCK.player
        p.name, p.faction, p.race, p.level, p.map, p.x, p.y = name, "Horde", "Orc", self.levels[name], 1411, 0.5, 0.5
        if name in self.saved:
            L.execute(self.saved[name])
        if in_party:
            self._party_into(name, G, L)
        for fn in FILES:
            chunk = L.eval("loadstring")(open(os.path.join(ADDON, fn), encoding="utf-8").read(), "@" + fn)
            G.MOCK.safe("load " + fn, chunk, "QUESTright", L.table())
        L.execute("""for _, r in pairs(QUESTRIGHT_DATA or {}) do for i = 7, 9 do
            for m in (r[i] or ""):gmatch("(%d+):%d+:%d+") do MOCK.ensureMap(tonumber(m)) end end end""")
        G.MOCK.event("ADDON_LOADED", "QUESTright")
        G.MOCK.event("PLAYER_ENTERING_WORLD", True, False)
        G.MOCK.advance(4)     # (past the loading-screen pause)
        return [L, G]

    def _party_into(self, n, G, L):
        M = G.MOCK
        if n in self.party:
            M.player.group = True
            L.execute("MOCK.party = {}")
            for i, o in enumerate([x for x in self.party if x != n]):
                M.party[i + 1] = o
            M.leader = self.leader
        else:
            M.player.group = False
            L.execute("MOCK.party = {}")
            M.leader = None

    def set_party(self, names, leader, only=None):
        self.party, self.leader = list(names), leader
        for n, (L, G) in self.clients.items():
            if only and n not in only:
                continue
            self._party_into(n, G, L)
            G.MOCK.event("GROUP_ROSTER_UPDATE")

    def save(self, name):
        L = self.clients[name][0]
        self.saved[name] = L.execute("""
            local function ser(v, ind)
              if type(v) == "table" then
                local out = {"{"}
                for k, x in pairs(v) do
                  if type(x) ~= "function" then
                    local key = type(k) == "string" and string.format("[%q]", k) or "[" .. tostring(k) .. "]"
                    out[#out + 1] = key .. "=" .. ser(x) .. ","
                  end
                end
                out[#out + 1] = "}"
                return table.concat(out)
              elseif type(v) == "string" then return string.format("%q", v)
              else return tostring(v) end
            end
            return "QUESTrightDB = " .. ser(QUESTrightDB)""")

    def logout(self, name):
        """Log out: save variables; the player is offline (gets no messages) until login()."""
        self.save(name)
        del self.clients[name]

    def login(self, name, in_party_at_login=True):
        self.clients[name] = self._client(name, in_party_at_login)

    def relog(self, name, in_party_at_login=True):
        self.logout(name)
        self.login(name, in_party_at_login)

    def drop_for(self, secs):
        self.drop_until = secs * 2

    def pump(self, secs=6):
        for tick in range(int(secs * 2)):
            for n, (L, G) in list(self.clients.items()):
                box = G.MOCK.outbox
                msgs = [box[i] for i in range(1, len(box) + 1)]
                cbox = G.MOCK.chatOut
                chats = [cbox[i] for i in range(1, len(cbox) + 1)]
                L.execute("MOCK.outbox = {}; MOCK.chatOut = {}")
                if self.drop_until > 0:
                    continue
                grouped = n in self.party and G.MOCK.player.group
                def online(t):
                    return t in self.clients and self.clients[t][1].MOCK.player.group and t in self.party
                for m in msgs:
                    if m.channel in ("PARTY", "RAID") and grouped and self.party_addon_ok:
                        for t in self.party:
                            if t != n and online(t):
                                self.clients[t][1].MOCK.event("CHAT_MSG_ADDON", m.prefix, m.msg, m.channel, n + "-Forever")
                    elif m.channel == "WHISPER":
                        t = str(m.target).split("-")[0]
                        if t not in self.clients:
                            # like the real server: a name it doesn't know gets an error line back
                            self.whisper_errors += 1
                            G.MOCK.systemMessage("No player named '%s' is currently playing." % m.target)
                        elif self.whisper_addon_ok:
                            self.clients[t][1].MOCK.event("CHAT_MSG_ADDON", m.prefix, m.msg, "WHISPER", n + "-Forever")
                for m in chats:
                    if m.channel in ("PARTY", "RAID") and grouped:
                        ev = "CHAT_MSG_PARTY_LEADER" if n == self.leader else "CHAT_MSG_PARTY"
                        self.chatlog.append((n, m.msg))
                        for t in self.party:
                            if t != n and online(t):
                                self.clients[t][1].MOCK.event(ev, m.msg, n + "-Forever")
            if self.drop_until > 0:
                self.drop_until -= 1
            self.places()
            for L, G in self.clients.values():
                G.MOCK.advance(0.5)

    def places(self):
        """tell every client where the other party members are, and who is offline"""
        at = {n: (G.MOCK.player.map, G.MOCK.player.x, G.MOCK.player.y) for n, (L, G) in self.clients.items()}
        for n, (L, G) in self.clients.items():
            L.execute("MOCK.where = {" + ",".join(
                "[%s] = { map = %d, x = %r, y = %r }" % (('"%s"' % o,) + at[o]) if o in at else '["%s"] = { offline = true }' % o
                for o in set(self.party) - {n} if o in at or o in self.saved) + "}")   # (never had a client: plays without QUESTright)

    def state(self, n):
        L = self.clients[n][0]
        return (L.eval("FQ_DBView().area"), L.eval("FQ_DBView().activeGuide and FQ_DBView().activeGuide.name"))

    def slash(self, n, cmd):
        self.clients[n][1].SlashCmdList.FOREVERQUESTING(cmd)

    def check(self, cond, what):
        print(("PASS " if cond else "FAIL ") + what)
        self.ok = self.ok and bool(cond)

    def finish(self, exit=True):
        errs = {}
        for n, (L, G) in self.clients.items():
            for k, v in dict(G.MOCK.errors).items():
                errs[n + " " + k[:500]] = v
        self.check(not errs, "no Lua errors in any client" + ("" if not errs else ": " + str(errs)))
        if exit:
            sys.exit(0 if self.ok else 1)
