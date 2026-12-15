#!/usr/bin/env python3
"""'Coming back' cases for Team up: players log out and in at different times, group info
arrives late, messages get lost. Everyone must end up on the leader's area and guide."""
import os, sys, importlib.util
HERE = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("tt", os.path.join(HERE, "team_harness.py"))
tt = importlib.util.module_from_spec(spec); spec.loader.exec_module(tt)
T = tt.Team(["Alice", "Bob", "Carol"])
check = T.check

# Day 1: party plays together, then everyone logs out
T.slash("Alice", "area The Barrens"); T.pump(1)
T.set_party(["Alice", "Bob", "Carol"], "Alice"); T.pump()
check(T.state("Bob")[0] == "The Barrens", "day 1: Bob follows Alice")

# Everyone logs out for the night
for n in ["Alice", "Bob", "Carol"]:
    T.logout(n)
# Day 2: Alice (leader) logs in first and changes area while the others are offline
T.login("Alice", in_party_at_login=True)
T.slash("Alice", "area Durotar"); T.pump(3)
# Bob logs in later; the game tells him about the party only after the loading screen
T.login("Bob", in_party_at_login=False)
T.pump(1)
T.set_party(["Alice", "Bob", "Carol"], "Alice", only=["Bob"])
T.pump(8)
check(T.state("Bob")[0] == "Durotar", "Bob logs in after the leader (group info late): back on Alice's area %s" % (T.state("Bob"),))

# Carol logs in; her first requests are lost (busy server)
T.login("Carol", in_party_at_login=True)
T.drop_for(4)
T.pump(40)
check(T.state("Carol")[0] == "Durotar", "Carol's first messages lost: caught up anyway %s" % (T.state("Carol"),))

# Leader logs out and back in while the followers stay online and the leader changed nothing
T.relog("Alice", in_party_at_login=True)
T.pump(6)
check(T.state("Bob")[0] == "Durotar" and T.state("Carol")[0] == "Durotar", "leader relog: followers unchanged and in step")

# Follower had picked his own area before logging out: after logging back in he follows again
T.slash("Bob", "area Mulgore"); T.pump(2)
T.relog("Bob", in_party_at_login=True); T.pump(8)
check(T.state("Bob")[0] == "Durotar", "a new session starts in step again: %s" % (T.state("Bob"),))

T.finish()
