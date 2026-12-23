#!/usr/bin/env python3
"""Followers see exactly the leader's route and step, even when their own quest history differs."""
import os, sys, importlib.util
HERE = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("tt", os.path.join(HERE, "team_harness.py"))
tt = importlib.util.module_from_spec(spec); spec.loader.exec_module(tt)
GUIDE = os.environ.get("QR_GUIDE") or tt.guide_name("Durotar", "Horde")

def snap(T, n):
    L = T.clients[n][0]
    r = L.execute("""local route, idx = FQ_RouteSnapshot(); local o = {}
        for i, st in ipairs(route or {}) do o[#o + 1] = (st.title or "?") .. "@" .. (st.map or 0) .. ":" .. string.format("%.3f,%.3f", st.x or 0, st.y or 0) end
        return table.concat(o, "\\n"), idx""")
    return (r[0] or "").split("\n") if r[0] else [], r[1]
def title_at(T, n):
    lines, idx = snap(T, n)
    return lines[idx - 1] if idx and 0 < idx <= len(lines) else None

ok = True
for blocked in (False, True):
    T = tt.Team(["Alice", "Bob", "Carol"]); check = T.check
    T.party_addon_ok = not blocked
    tag = " [party messages blocked, whispers only]" if blocked else ""
    # Bob has already finished the first quests of the guide: his own copy would skip them
    first = T.clients["Alice"][0].execute("""for _, g in ipairs(QUESTRIGHT_ROUTES) do if g.name == %r then return g.text end end""" % GUIDE)
    check(bool(first), "(setup) built-in guide %r exists" % GUIDE)
    keys = []
    for line in str(first).splitlines():
        if line.startswith("accept "):
            keys.append(line[7:].split("|")[0].strip())
    for k in keys[:3]:
        T.clients["Bob"][0].execute('FQ_DBView().done[%r] = true' % k)
    T.set_party(["Alice", "Bob"], "Alice"); T.pump(4)
    T.clients["Alice"][0].execute('FQ_StartGuideByName(%r)' % GUIDE)
    T.pump(60 if blocked else 45)
    a, ai = snap(T, "Alice"); b, bi = snap(T, "Bob")
    check(len(a) > 3 and a == b and ai == bi, "Bob sees Alice's exact route and step%s (%d/%d stops, step %s/%s)" % (tag, len(a), len(b), ai, bi))
    # Alice moves on two steps
    T.slash("Alice", "next"); T.slash("Alice", "next"); T.pump(4)
    check(title_at(T, "Bob") == title_at(T, "Alice") and snap(T, "Bob")[1] == snap(T, "Alice")[1],
          "Alice skips ahead: Bob is on the same step%s (%s)" % (tag, title_at(T, "Bob")))
    # Carol joins later
    T.set_party(["Alice", "Bob", "Carol"], "Alice"); T.pump(70 if blocked else 50)
    check(snap(T, "Carol") == snap(T, "Alice"), "Carol joins later and gets the same route and step%s" % tag)
    # Bob builds his own route: stops following
    T.clients["Bob"][0].execute('local b = nil for _, c in ipairs(MOCK.frames) do if c.GetText and c:GetText() == "Rebuild" then b = c end end if b then b.__scripts.OnClick(b) end')
    T.pump(2); T.slash("Alice", "next"); T.pump(4)
    check(snap(T, "Bob")[1] != snap(T, "Alice")[1] or snap(T, "Bob")[0] != snap(T, "Alice")[0], "after Rebuild, Bob plans his own (no longer mirrored)%s" % tag)
    T.slash("Bob", "team follow"); T.pump(70 if blocked else 50)
    check(snap(T, "Bob") == snap(T, "Alice"), "Follow leader: Bob is back on Alice's route and step%s" % tag)
    # guide window label
    T.clients["Bob"][0].execute("FQ_OpenGuide()"); T.pump(1)
    lbl = T.clients["Bob"][0].execute("for _, c in ipairs(MOCK.frames) do local t = c.__text if type(t) == 'string' and t:find(\"Alice's route\") then return t end end")
    check(bool(lbl), "Bob's guide window says it's Alice's route: %s" % lbl)
    T.finish(exit=False); ok = ok and T.ok
sys.exit(0 if ok else 1)
