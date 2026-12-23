#!/usr/bin/env python3
"""Team up when the server doesn't pass hidden addon messages on: whisper fallback,
Share my guide (normal party chat) with Join, and Test connection."""
import os, sys, importlib.util
HERE = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("tt", os.path.join(HERE, "team_harness.py"))
tt = importlib.util.module_from_spec(spec); spec.loader.exec_module(tt)
check = None

def lua(T, n, code): return T.clients[n][0].execute(code)
def said(T, n):
    return lua(T, n, "return table.concat(MOCK.prints, '\\n')")
def clear_said(T, n): lua(T, n, "MOCK.prints = {}")
def rows(T, n):
    lua(T, n, "ForeverQuestingTeam:Show(); FQ_RefreshTeam()")
    r = lua(T, n, """local out = {}
        for _, c in ipairs(MOCK.frames) do
            if c.__parent == ForeverQuestingTeam and c.text and c.btn and c:IsShown() then out[#out + 1] = c.text:GetText() or "" end
        end return table.concat(out, "\\n")""")
    return r.split("\n")
def row(T, n, who): return next((r for r in rows(T, n) if ("|r" in r and r.split("|r")[0].endswith(who))), "")
def popup_shown(T, n): return bool(lua(T, n, "return ForeverQuestingTeamJoin and ForeverQuestingTeamJoin:IsShown() or false"))
def click(T, n, frame, label):
    lua(T, n, """for _, c in ipairs(MOCK.frames) do
        if c.__parent == %s and c:GetText() == %r then c.__scripts.OnClick(c) end end""" % (frame, label))

ok = True
# ---------------- 1. hidden PARTY messages blocked, hidden whispers work ----------------
T = tt.Team(["Alice", "Bob"]); check = T.check
T.party_addon_ok = False
T.slash("Alice", "area The Barrens"); T.pump(1)
T.set_party(["Alice", "Bob"], "Alice"); T.pump(10)
check(T.state("Bob")[0] == "The Barrens", "party messages blocked: Bob still follows Alice through whispers %s" % (T.state("Bob"),))
T.pump(9)
r = row(T, "Alice", "Bob")
check("lv " in r and "no QUESTright" not in r, "party messages blocked: Alice sees Bob has QUESTright: " + r)
clear_said(T, "Alice")
T.slash("Alice", "team test"); T.pump(8)
out = said(T, "Alice")
check("OK through whispers" in out, "Test connection reports 'OK through whispers'")
T.finish(exit=False); ok = ok and T.ok

# ---------------- 2. ALL hidden messages blocked: Share my guide through party chat ----------------
T = tt.Team(["Alice", "Bob"]); check = T.check
T.party_addon_ok = False; T.whisper_addon_ok = False
T.slash("Alice", "area The Barrens"); T.pump(1)
T.set_party(["Alice", "Bob"], "Alice"); T.pump(12)
check(T.state("Bob")[0] != "The Barrens", "(setup) with every hidden message blocked, Bob can't follow on his own")
clear_said(T, "Alice")
T.slash("Alice", "team test"); T.pump(8)
out = said(T, "Alice")
check("no answer" in out and "Share my guide" in out, "Test connection says no answer and points to Share my guide")
lua(T, "Alice", 'FQ_StartGuideByName("Horde leveling path 1-60")'); T.pump(2)
lua(T, "Alice", "ForeverQuestingTeam:Show()")
click(T, "Alice", "ForeverQuestingTeam", "Share my guide"); T.pump(4)
line = next((m for (who, m) in T.chatlog if who == "Alice"), "")
check(line.startswith("[QUESTright] Join my guide:") and "|" not in line, "Share my guide posts a plain party chat line: " + line)
check(T.state("Alice")[1] == "Horde leveling path 1-60", "(setup) Alice is on a guide")
check(T.state("Bob") == T.state("Alice"), "Bob (follower) joins the leader's shared guide automatically %s vs %s" % (T.state("Bob"), T.state("Alice")))
reply = next((m for (who, m) in T.chatlog if who == "Bob"), "")
check(reply.startswith("[QUESTright] Joined"), "Bob's QUESTright answers in chat: " + reply)
T.slash("Alice", "team log"); T.slash("Bob", "team log")
alog = lua(T, "Alice", "for _, c in ipairs(MOCK.frames) do if c.__kind == 'EditBox' and c.__parent == ForeverQuestingTeamLogScroll then return c:GetText() end end")
blog = lua(T, "Bob", "for _, c in ipairs(MOCK.frames) do if c.__kind == 'EditBox' and c.__parent == ForeverQuestingTeamLogScroll then return c:GetText() end end")
print("   Alice's log (last lines):"); [print("     " + l) for l in str(alog).splitlines()[-6:]]
check("chat to PARTY: [QUESTright] Join my guide" in str(alog) and "send PARTY" in str(alog) and "event GROUP_ROSTER_UPDATE" in str(alog),
      "Alice's Team log shows her sends, the chat share and party events")
check("chat from Alice-Forever: [QUESTright] Join my guide" in str(blog) and "now following Alice" in str(blog),
      "Bob's Team log shows the share he received and that he followed")
T.pump(9)
r = row(T, "Alice", "Bob")
check("no QUESTright" not in r and "(chat)" in r and "lv 12" in r and "no area" not in r, "Alice now sees Bob has QUESTright (via chat): " + r)
T.finish(exit=False); ok = ok and T.ok

# ---------------- 3. a non-leader shares: they lead the team, no promotion or invite needed ----------------
T = tt.Team(["Alice", "Bob", "Carol"]); check = T.check
T.slash("Alice", "area The Barrens"); T.pump(1)
T.set_party(["Alice", "Bob", "Carol"], "Alice"); T.pump(8)
T.slash("Carol", "area Durotar"); T.pump(1)
T.clients["Carol"][0].execute('FQ_StartGuideByName("%s")' % tt.guide_name("Durotar", "Horde")); T.pump(1)
T.slash("Carol", "team share"); T.pump(45)
check(T.state("Bob") == T.state("Carol") and not popup_shown(T, "Bob"),
      "Carol (not party leader) shares: Bob, who was following, now follows Carol with no pop-up %s" % (T.state("Bob"),))
rc = T.clients["Carol"][0].execute("local r, i = FQ_RouteSnapshot() return #r .. '/' .. i")
rb = T.clients["Bob"][0].execute("local r, i = FQ_RouteSnapshot() return #r .. '/' .. i")
check(rc == rb and rc != "0/0", "Bob shows Carol's exact route and step (%s vs %s)" % (rb, rc))
check(T.clients["Carol"][0].execute("return FQ_TeamLeaderName()") == "Carol", "Carol is the team leader without being promoted or invited")
check(popup_shown(T, "Alice") and T.state("Alice")[0] == "The Barrens", "Alice (party leader, leading her own) gets a Join pop-up instead and stays put")
T.slash("Carol", "next"); T.slash("Carol", "next"); T.pump(4)
check(T.clients["Bob"][0].execute("local r, i = FQ_RouteSnapshot() return i") == T.clients["Carol"][0].execute("local r, i = FQ_RouteSnapshot() return i"),
      "Carol moves on: Bob moves with her")
r = row(T, "Bob", "Carol")
check("[Team lead]" in r, "Bob's Team window marks Carol as team lead: " + r)
click(T, "Alice", "ForeverQuestingTeamJoin", "Join"); T.pump(20)
check(T.state("Alice") == T.state("Carol"), "Alice clicks Join: the party leader follows Carol too %s" % (T.state("Alice"),))
T.slash("Bob", "team follow"); T.pump(4)
check(T.clients["Bob"][0].execute("return FQ_TeamLeaderName()") == "Alice", "Follow leader: Bob goes back to following the party leader")
clear_said(T, "Alice")
T.slash("Alice", "team test"); T.pump(8)
out = said(T, "Alice")
check(out.count(": OK") >= 2, "normal server: Test connection says both are OK")
T.finish(exit=False); ok = ok and T.ok

# ---------------- 4. a member whose only message is a Test-connection ping ----------------
T = tt.Team(["Alice", "Bob", "Carol"]); check = T.check
T.logout("Carol"); T.saved.pop("Carol", None)                       # Carol's client is "quiet": we only inject her ping
T.set_party(["Alice", "Bob", "Carol"], "Alice"); T.pump(12)
row(T, "Alice", "Carol"); T.pump(9)
before = row(T, "Alice", "Carol")
check("no QUESTright" in before, "(setup) Alice hasn't heard from Carol: " + before)
T.clients["Alice"][1].MOCK.event("CHAT_MSG_ADDON", "QUESTright", "PING~123~0.9.58", "PARTY", "Carol-Forever")
T.pump(2)
after = row(T, "Alice", "Carol")
check("no QUESTright" not in after and "v0.9.58" in after, "Carol pressed Test connection: Alice's window now shows she has QUESTright: " + after)
T.finish(exit=False); ok = ok and T.ok

# ---------------- 5. level requirements are shown ----------------
T = tt.Team(["Alice", "Bob"], levels={"Alice": 30, "Bob": 12}); check = T.check
T.set_party(["Alice", "Bob"], "Alice"); T.pump(4)
T.clients["Bob"][0].execute("MOCK.prints = {}")
T.slash("Alice", "area Stranglethorn Vale"); T.pump(6)
out = said(T, "Bob")
check("levels 30-45" in out and "too hard" in out, "Bob (lv 12) is told Stranglethorn is for 30-45 and too hard for him")
T.clients["Alice"][0].execute("MOCK.prints = {}")
T.slash("Alice", "team share"); T.pump(3)
line = next((m for (who, m) in reversed(T.chatlog) if who == "Alice"), "")
check("(levels 30-45)" in line, "the shared chat line shows the level range: " + line)
check("Note: Bob is level 12" in said(T, "Alice"), "Alice is told Bob's level doesn't fit")
r = row(T, "Bob", "Alice")
check("lv 30" in r, "Bob's window shows Alice's level: " + r)
T.finish(exit=False); ok = ok and T.ok
sys.exit(0 if ok else 1)
