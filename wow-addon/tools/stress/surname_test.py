#!/usr/bin/env python3
"""WoW Forever names have a surname ("Circe Cerredwin"), but whispers and addon messages only
use the first name. Team up must still match players, and must never spam
"No player named ... is currently playing."."""
import os, sys, importlib.util
HERE = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("tt", os.path.join(HERE, "team_harness.py"))
tt = importlib.util.module_from_spec(spec); spec.loader.exec_module(tt)
T = tt.Team(["Alice", "Bob", "Carol"], surnames=True); check = T.check
T.logout("Carol")                        # Carol has no QUESTright
T.slash("Alice", "area The Barrens"); T.pump(1)
T.set_party(["Alice", "Bob", "Carol"], "Alice"); T.pump(15)
check(T.state("Bob")[0] == "The Barrens", "with surnames, Bob still follows Alice: %s" % (T.state("Bob"),))
L = T.clients["Alice"][0]
L.execute("ForeverQuestingTeam:Show(); FQ_RefreshTeam()"); T.pump(9)
rows = L.execute("""local o = {} for _, c in ipairs(MOCK.frames) do
    if c.__parent == ForeverQuestingTeam and c.text and c.btn and c:IsShown() then o[#o + 1] = c.text:GetText() end end
    return table.concat(o, "\\n")""")
bob = next((r for r in str(rows).splitlines() if "Bob" in r), "")
check("lv " in bob and "no QUESTright" not in bob, "Alice's window shows Bob has QUESTright: " + bob)
check("[Leader]" in str(rows), "leader marked")
logs = "\n".join(str(T.clients[n][0].execute("return table.concat(FQ_DBView().teamLog or {}, '\\n')")) for n in ("Alice", "Bob"))
bad = [l for l in logs.splitlines() if "send WHISPER to" in l and " Testson" in l]
check(not bad, "no whisper is ever sent to a 'First Surname' name" + ("" if not bad else ": " + bad[0]))
e1 = T.whisper_errors
T.pump(60)
e2 = T.whisper_errors
shown = sum(int(T.clients[n][0].execute("return #MOCK.systemShown")) for n in ("Alice", "Bob"))
check(e2 - e1 == 0 and e1 <= 4, "whispers to someone the server can't find stop at once (%d errors, then %d more in a minute)" % (e1, e2 - e1))
check(shown == 0, "the 'No player named' lines are hidden (%d shown)" % shown)
T.clients["Alice"][0].execute('FQ_StartGuideByName("%s")' % tt.guide_name("Durotar", "Horde")); T.pump(50)
a = T.clients["Alice"][0].execute("local r, i = FQ_RouteSnapshot() return #r .. '/' .. i")
b = T.clients["Bob"][0].execute("local r, i = FQ_RouteSnapshot() return #r .. '/' .. i")
check(a == b and a != "0/0", "Bob shows Alice's route with surnames (%s vs %s)" % (a, b))
T.finish()
