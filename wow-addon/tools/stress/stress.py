#!/usr/bin/env python3
"""Stress-test QUESTright in a fake WoW client (Lua 5.1 via lupa).

    pip install lupa
    python3 tools/stress/stress.py [path/to/QUESTright] [--seed N] [--rounds N]

Runs several characters (Horde/Alliance, levels 1-60, both quest-log API styles, fresh and
old saved data) through login, every slash command with odd arguments, every button,
hundreds of accept/progress/turn-in cycles, zone changes and level-ups, then reports any
Lua errors, unknown frame methods and the slowest per-frame updates.
It proves the addon's logic doesn't crash and how fast it is; it is NOT the real game.
"""
import os, sys, time, random, argparse
from lupa import lua51

HERE = os.path.dirname(os.path.abspath(__file__))
ap = argparse.ArgumentParser()
ap.add_argument("addon", nargs="?", default=os.path.join(HERE, "..", "..", "QUESTright"))
ap.add_argument("--seed", type=int, default=1)
ap.add_argument("--rounds", type=int, default=150)
args = ap.parse_args()

TOC = os.path.join(args.addon, "QUESTright.toc")
files = [l.strip() for l in open(TOC, encoding="utf-8") if l.strip().endswith(".lua")]

SLASH = [
    "", "help", "hud", "hud show", "hud hide", "style", "style mini", "options", "config", "reset",
    "area", "area 1", "area 3", "area level 30", "area level auto", "area Westfall", "area The Barrens",
    "area Swamp of Sorrows", "area Zephras Isle", "area nowhere-at-all", "area off",
    "entrance here", "entrance 45 60", "entrance clear", "entrance", "plan", "list", "route", "next", "prev",
    "next", "clearroute", "clear", "add 50 50 Test stop", "add 10 10", "add", "add x y",
    "stop pickup Test Quest 40 40", "stop do Test Quest 41 41", "stop turnin Test Quest 42 42", "stop", "stop bogus",
    "quest Test Quest 30 30", "go Test Quest", "go nothing", "forget Test Quest", "forget",
    "hint Test Quest | look behind the tree", "hint Test Quest", "hint", "learned", "learned wolf",
    "want Test Quest", "unlearn Test Quest", "auto on", "auto off", "auto", "minimap hide", "minimap show",
    "minimap", "goto", "goto Durotar 50 50", "way 40 40 Spot", "way Elwynn Forest 32.5 50.1 Goldshire",
    "way garbage", "waypoints", "pin", "guides", "guide", "guide stop", "questie", "suggest on", "suggest off",
    "suggest", "flight", "why", "done", "done sync", "done Test Quest", "undone Test Quest", "undone",
    "team", "team share", "team tell", "team link https://example.org", "plan", "team log", "team log clear", "team test", "team debug", "team lead bob", "team follow", "team follow off", "team follow on", "invite Bob", "invite",
    "share", "share all", "share Test Quest", "share nonexistent", "pick", "pick 1",
    "%s %d %%", "area " + "x" * 500, "go " + "éèê", "  spaces   everywhere  ",
]

CHARS = [
    dict(faction="Horde", race="Orc", map=1411, x=0.43, y=0.69, level=1, api="classic", db="fresh"),
    dict(faction="Alliance", race="Human", map=1429, x=0.48, y=0.42, level=5, api="modern", db="fresh"),
    dict(faction="Horde", race="Undead", map=1458, x=0.5, y=0.5, level=38, api="classic", db="old"),
    dict(faction="Alliance", race="Night Elf", map=1439, x=0.37, y=0.44, level=20, api="classic", db="fresh"),
    dict(faction="Horde", race="Tauren", map=1413, x=0.52, y=0.30, level=60, api="modern", db="old"),
    dict(faction="Alliance", race="Dwarf", map=2001, x=0.42, y=0.23, level=2, api="classic", db="weird"),
]

OLD_DB = """
QUESTrightDB = {
  stops = { { map = 1413, x = 0.5, y = 0.5, key = "Old Quest", stage = 2, title = "do: Old Quest" } },
  route = { { map = 1441, x = 0.8, y = 0.77, key = "Entrance: Swamp of Sorrows", stage = 1, entrance = true, title = "pickup: Entrance" },
            { map = 1435, x = 0.47, y = 0.55, key = "Galen's Escape", stage = 1, title = "pickup: Galen's Escape" } },
  hints = { ["Old Quest"] = { "a hint" } },
  learned = { ["My Little Friends"] = { zone = "Swamp of Sorrows", pickup = { map = 1441, x = 0.8, y = 0.77, npc = "Someone" }, level = 38 },
              ["Old Quest"] = { zone = "The Barrens", pickup = { map = 1413, x = 0.52, y = 0.3 }, turnin = { map = 1413, x = 0.52, y = 0.3 }, spots = {} } },
  entrances = {}, saved = {}, guides = { ["My guide"] = "accept Old Quest | The Barrens 52 30 | Bob\\ndo Old Quest | 50 50\\nturnin Old Quest | 52 30 | Bob" },
  area = "Swamp of Sorrows", done = { ["Some Quest"] = true },
  activeGuide = { kind = "path", name = "Horde leveling path 1-60", step = 3 },
  hud = { shown = true, locked = false, scale = 1.5, alpha = 0.8 },
  minimap = { angle = 225, hide = false }, imap = { x = 1 }, shapeCfg = {},
}
"""
WEIRD_DB = """
QUESTrightDB = { route = { {}, { map = 999999, x = 5, y = -3 } }, learned = { [""] = {} }, area = "Not A Zone",
  activeGuide = { kind = "quest", name = "gone guide" }, guides = {}, planLevel = 200, done = {}, }
"""


def run_char(c, seed):
    random.seed(seed)
    L = lua51.LuaRuntime(unpack_returned_tuples=True)
    G = L.globals()
    L.execute(open(os.path.join(HERE, "mock_wow.lua"), encoding="utf-8").read())
    L.execute("math.randomseed(%d)" % seed)
    G.MOCK.installQuestAPI(c["api"])
    p = G.MOCK.player
    for k in ("faction", "race", "map", "x", "y", "level"):
        p[k] = c[k]
    if c["db"] == "old":
        L.execute(OLD_DB)
    elif c["db"] == "weird":
        L.execute(WEIRD_DB)
    t0 = time.time()
    for fn in files:
        src = open(os.path.join(args.addon, fn), encoding="utf-8").read()
        chunk = L.eval("loadstring")(src, "@" + fn)
        if chunk is None:
            raise SystemExit("syntax error in " + fn)
        G.MOCK.safe("load " + fn, chunk, "QUESTright", L.table())
    load_s = time.time() - t0
    # every map the data uses must exist in the fake world
    L.execute("""
      for _, r in pairs(QUESTRIGHT_DATA or {}) do
        for i = 7, 9 do for m in (r[i] or ""):gmatch("(%d+):%d+:%d+") do MOCK.ensureMap(tonumber(m)) end end
      end""")
    M = G.MOCK
    M.event("ADDON_LOADED", "QUESTright")
    M.event("PLAYER_ENTERING_WORLD", True, False)
    M.advance(8)

    # every command, twice, in a shuffled order, with the windows being clicked in between
    cmds = SLASH * 2
    random.shuffle(cmds)
    for i, cmd in enumerate(cmds):
        M.slash(cmd)
        if i % 15 == 0:
            M.advance(0.5)
            M.clickAll(1)
    M.fireAllScripts()
    M.advance(3)

    # quest life cycles
    quests = L.execute("""
      local out = {}
      for id, r in pairs(QUESTRIGHT_DATA) do out[#out + 1] = id end
      table.sort(out)
      return out""")
    ids = [quests[i] for i in range(1, len(quests) + 1)]
    log = M.questLog
    timings = {"replan": 0.0, "replan_n": 0}
    for rnd in range(args.rounds):
        r = random.random()
        if r < 0.35 and len(log) < 25:
            qid = random.choice(ids)
            q = L.eval("QUESTRIGHT_DATA")[qid]
            M.dialogTitle = q[1]
            M.npc = q[5] or "NPC"
            M.event("QUEST_DETAIL")
            nobj = random.randint(0, 3)
            entry = L.table(title=q[1], level=q[2], questID=qid, complete=(nobj == 0),
                            objectives=L.table(*[L.table(text="Kill thing %d: 0/8" % j, done=False) for j in range(nobj)]))
            log[len(log) + 1] = entry
            M.event("QUEST_ACCEPTED", len(log), qid)
            M.event("QUEST_LOG_UPDATE")
        elif r < 0.55 and len(log) > 0:
            e = log[random.randint(1, len(log))]
            objs = e.objectives
            for j in range(1, len(objs) + 1):
                if random.random() < 0.6:
                    objs[j].done = True
            e.complete = all(objs[j].done for j in range(1, len(objs) + 1))
            M.event("QUEST_LOG_UPDATE")
        elif r < 0.7 and len(log) > 0:
            i = random.randint(1, len(log))
            e = log[i]
            M.dialogTitle = e.title
            M.event("QUEST_COMPLETE")
            L.eval("table.remove")(log, i)
            M.completed[e.questID] = True
            M.event("QUEST_TURNED_IN", e.questID, 100, 0)
            M.event("QUEST_REMOVED", e.questID)
            M.event("QUEST_LOG_UPDATE")
        elif r < 0.8:
            # move around; sometimes far, sometimes to another zone
            if random.random() < 0.2:
                p.map = random.choice([1411, 1413, 1420, 1458, 1429, 1435, 1441, 1434, 2001, 1454, 1453])
                p.x, p.y = random.random(), random.random()
                M.event("ZONE_CHANGED_NEW_AREA")
            else:
                p.x = min(1, max(0, p.x + random.uniform(-0.05, 0.05)))
                p.y = min(1, max(0, p.y + random.uniform(-0.05, 0.05)))
            p.facing = random.uniform(0, 6.28)
            p.speed = random.choice([0, 7, 7, 14])
        elif r < 0.85:
            if p.level < 60:
                p.level = p.level + 1
                M.event("PLAYER_LEVEL_UP", p.level)
        elif r < 0.9:
            p.group = not p.group
            M.slash(random.choice(["share", "share all", "plan", "area", "why", "next"]))
        else:
            M.clickAll(1)
        if rnd % 10 == 0:
            t1 = time.time()
            M.safe("FQ_Replan", G.FQ_Replan, True)
            timings["replan"] = max(timings["replan"], time.time() - t1)
        M.advance(random.choice([0.2, 0.5, 1.0, 2.0]))

    # start every built-in route and leveling path through the Guides window
    G.FQ_ToggleGuides and M.safe("open guides", G.FQ_ToggleGuides)
    for _ in range(12):
        M.clickAll(1)
        M.advance(0.5)
    M.advance(5)

    errs = dict(M.errors)
    unknown = dict(M.unknown)
    slow = sorted(((v, k) for k, v in dict(M.slow).items()), reverse=True)[:5]
    return dict(load=load_s, errors=errs, unknown=unknown, slow=slow, timings=timings,
                prints=len(M.prints), frames=len(M.frames), buttons=len(M.buttons))


def main():
    total_err = {}
    unknown = {}
    for n, c in enumerate(CHARS):
        res = run_char(c, args.seed * 100 + n)
        label = "%s %s lvl %d (%s API, %s data)" % (c["faction"], c["race"], c["level"], c["api"], c["db"])
        print("== %s" % label)
        print("   load %.2fs, %d frames, %d buttons, %d chat lines, slowest replan %.0f ms"
              % (res["load"], res["frames"], res["buttons"], res["prints"], res["timings"]["replan"] * 1000))
        print("   slowest OnUpdate: " + ", ".join("%s %.1f ms" % (k if len(k) < 40 else k[:40], v * 1000) for v, k in res["slow"]))
        for k, v in res["errors"].items():
            total_err[k] = total_err.get(k, 0) + v
        for k, v in res["unknown"].items():
            unknown[k] = unknown.get(k, 0) + v
        print("   errors: %d distinct" % len(res["errors"]))
    print()
    if total_err:
        print("LUA ERRORS (%d distinct):" % len(total_err))
        for k, v in sorted(total_err.items(), key=lambda kv: -kv[1]):
            print("--- x%d\n%s" % (v, k[:1500]))
    else:
        print("No Lua errors.")
    if unknown:
        print("\nFrame methods the mock doesn't model (called, returned nothing):",
              ", ".join("%s(%d)" % kv for kv in sorted(unknown.items(), key=lambda kv: -kv[1])[:40]))
    sys.exit(1 if total_err else 0)


main()
