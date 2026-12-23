#!/usr/bin/env python3
"""Team up window: the leader is marked, and the leader can hand the lead to a party member who
uses QUESTright (not to someone without it). Everyone then follows the new leader."""
import os, sys, importlib.util
HERE = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("tt", os.path.join(HERE, "team_harness.py"))
tt = importlib.util.module_from_spec(spec); spec.loader.exec_module(tt)
T = tt.Team(["Alice", "Bob", "Carol"])
check = T.check

def text_rows(n):
    """Shown rows of the Team window: (text, make-leader button shown, who)."""
    L, G = T.clients[n]
    L.execute("ForeverQuestingTeam:Show(); FQ_RefreshTeam()")
    return L.execute("""local out = {}
        for _, c in ipairs(MOCK.frames) do
            if c.__parent == ForeverQuestingTeam and c.text and c.btn and c:IsShown() then
                out[#out + 1] = { c.text:GetText() or "", c.btn:IsShown() and true or false, c.btn.who }
            end
        end
        return out""")

# Carol doesn't have QUESTright: her client never runs (she's only in the party roster)
T.logout("Carol"); T.saved.pop("Carol", None)   # (in the party, online, without QUESTright)
T.slash("Alice", "area The Barrens"); T.pump(1)
T.set_party(["Alice", "Bob", "Carol"], "Alice"); T.pump()
L, G = T.clients["Alice"]
L.execute("ForeverQuestingTeam:Show()")
first = [r[1] for r in text_rows("Alice").values()]
check(any("Carol" in r and "checking" in r for r in first), "right after opening, unknown members show 'checking...'")
T.pump(9)
print("   Alice's window:")
try:
    rs = text_rows("Alice")
    got = [(r[1], r[2], r[3]) for r in rs.values()] if rs is not None else []
except Exception as e:
    got = []; print("   (couldn't read rows: %s)" % e)
for r in got: print("    ", r)
check(any("Alice" in r[0] and "[Leader]" in r[0] for r in got), "leader is marked [Leader]")
check(any(r[2] == "Bob" and r[1] for r in got), "leader sees Make leader for Bob (has QUESTright)")
check(any("Carol" in r[0] and not r[1] and "no QUESTright" in r[0] for r in got), "no button for Carol (no QUESTright)")

rsB = text_rows("Bob")
gotB = [(r[1], r[2], r[3]) for r in rsB.values()]
check(not any(r[1] for r in gotB), "a non-leader sees no Make leader buttons")

# Alice refuses Carol, promotes Bob
G.MOCK.promoted = None
T.slash("Alice", "team lead carol")
check(G.MOCK.promoted is None, "can't give the lead to someone without QUESTright")
T.slash("Alice", "team lead bob")
check(G.MOCK.promoted == "Bob", "Alice gives the lead to Bob (%s)" % G.MOCK.promoted)
T.slash("Bob", "team lead alice")
check(T.clients["Bob"][1].MOCK.promoted is None, "Bob can't promote while he's not the leader")

# The game makes Bob leader; Bob picks an area, Alice follows him
T.set_party(["Alice", "Bob", "Carol"], "Bob"); T.pump(2)
T.slash("Bob", "area Durotar"); T.pump(6)
check(T.state("Alice")[0] == "Durotar", "after the handover, Alice follows Bob %s" % (T.state("Alice"),))
rs = text_rows("Alice")
check(any("Bob" in r[1] and "[Leader]" in r[1] for r in rs.values()), "Bob is now marked [Leader]")

# Reported bug: the leader reloads (or logs in again) and starts a guide; members WITH the addon
# must still be listed as having it, without anyone else doing anything.
L.execute("ForeverQuestingTeam:Hide()")
T.relog("Bob", in_party_at_login=True)          # Bob is the leader now
T.pump(3)
T.clients["Bob"][0].execute('FQ_StartGuideByName("Horde leveling path 1-60")'); T.pump(35)
rs = [r[1] for r in text_rows("Bob").values()]
T.pump(9); rs = [r[1] for r in text_rows("Bob").values()]
for r in rs: print("    ", r)
check(any("Alice" in r and "lv " in r and "no QUESTright" not in r for r in rs),
      "after the leader relogs and starts a guide, Alice still shows as having QUESTright")
check(any("Alice" in r and "|cff999999v" in r for r in rs), "members show their QUESTright version")
# Tell party members without QUESTright where to get it
G = T.clients["Bob"][1]; Lb = T.clients["Bob"][0]
Lb.execute("MOCK.chatOut = {}")
T.slash("Bob", "team tell")
sent = Lb.execute("local o = {} for _, m in ipairs(MOCK.chatOut) do o[#o + 1] = m.channel .. '>' .. tostring(m.target) .. ': ' .. m.msg end return table.concat(o, '\\n')")
print("    " + str(sent))
check("WHISPER>Carol:" in str(sent) and "curseforge.com" in str(sent) and "Alice" not in str(sent),
      "Tell others whispers only Carol (no QUESTright) a CurseForge link")
Lb.execute("MOCK.chatOut = {}")
T.slash("Bob", "team tell")
check(Lb.execute("return #MOCK.chatOut") == 0, "she isn't whispered twice in one session")
T.slash("Bob", "team link https://example.org/qr")
check(Lb.execute("return FQ_DBView().addonLink") == "https://example.org/qr", "/fq team link sets the link (case kept)")
T.finish()
sys.exit(0 if T.ok else 1)
