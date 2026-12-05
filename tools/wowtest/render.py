#!/usr/bin/env python3
"""Draw the real Forever Rotations window outside the game and screenshot it.

Loads the addon into the WoW stand-in (wowmock.lua), opens the window, selects a rotation and
exports every frame, texture and text with its anchor points (render.lua). render.html lays it out
the way the game does (anchors, sizes, word wrap, scroll frames) with fonts close to WoW's, marks
any text that does not fit its box with a red outline, and lists it.

Fonts are approximations (Liberation Sans for Friz Quadrata / Arial Narrow), so treat a cut-off
that is only a few pixels as "close to the edge", and a cut-off of whole lines as real.

Usage:
  python3 tools/wowtest/render.py DRUID "Druid - Bear Tank ALL-IN-ONE (no mods)" out.png
  python3 tools/wowtest/render.py --all OUTDIR      # every class, every rotation: report cut-off text
"""
import json
import os
import re
import subprocess
import sys

import lupa.lua51 as lupa

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(HERE))


def version():
    toc = open(os.path.join(ROOT, "ForeverRotations", "ForeverRotations.toc")).read()
    return re.search(r"## Version: (\S+)", toc).group(1)


def layout(cls, pick, unlearned=()):
    lua = lupa.LuaRuntime(unpack_returned_tuples=True)
    lua.execute(open(os.path.join(HERE, "wowmock.lua")).read())
    lua.globals().ARGS = lua.table_from({"root": ROOT, "class": cls, "pick": pick, "version": version(),
                                         "unlearned": lua.table_from(list(unlearned))})
    out = lua.execute(open(os.path.join(HERE, "render.lua")).read())
    if out.startswith("ERROR"):
        raise SystemExit(out)
    return json.loads(out)


def shoot(jobs, scale=2):
    """jobs: list of (html_path, png_path). Returns {png_path: [cut-off texts]}."""
    script = """
const { chromium } = require('playwright');
(async () => {
  const jobs = JSON.parse(process.argv[1]);
  const b = await chromium.launch();
  const p = await b.newPage({ viewport: { width: 420, height: 800 }, deviceScaleFactor: %d });
  const res = {};
  for (const [html, png] of jobs) {
    await p.goto('file://' + html);
    await p.screenshot({ path: png, clip: { x: 0, y: 0, width: 420, height: 800 } });
    res[png] = await p.evaluate(() => window.__clipped);
  }
  console.log(JSON.stringify(res));
  await b.close();
})();
""" % scale
    r = subprocess.run(["node", "-e", script, json.dumps(jobs)], capture_output=True, text=True)
    if r.returncode:
        raise SystemExit(r.stderr)
    return json.loads(r.stdout.strip().splitlines()[-1])


def page(data, path):
    tpl = open(os.path.join(HERE, "render.html")).read()
    # place the window at the top-left of the page
    win = data[0]
    win["points"] = [["TOPLEFT", {"ref": 0}, "TOPLEFT", 10, -10]]
    with open(path, "w") as f:
        f.write(tpl.replace("__DATA__", json.dumps(data)))


def presets_for(cls):
    sys.path.insert(0, os.path.join(ROOT, "tools", "sim"))
    import simulate  # noqa: E402
    sys.path.insert(0, HERE)
    from run import GROUP_CLASS  # noqa: E402
    return [p["name"] for p in simulate.load_presets() if GROUP_CLASS.get(p["group"]) == cls]


def main():
    args = sys.argv[1:]
    if args and args[0] == "--all":
        out = os.path.abspath(args[1] if len(args) > 1 else "render-out")
        os.makedirs(out, exist_ok=True)
        jobs, names = [], {}
        for cls in ["DRUID", "ROGUE", "HUNTER", "WARRIOR", "PALADIN", "WARLOCK", "SHAMAN", "MAGE", "PRIEST"]:
            for name in presets_for(cls):
                slug = re.sub(r"[^A-Za-z0-9]+", "_", name).strip("_")
                html, png = os.path.join(out, slug + ".html"), os.path.join(out, slug + ".png")
                page(layout(cls, name), html)
                jobs.append((html, png))
                names[png] = name
        res = shoot(jobs, scale=1)
        bad = 0
        for png, cut in res.items():
            if cut:
                bad += 1
                print("%s: %d cut-off text(s)" % (names[png], len(cut)))
                for c in cut:
                    print("    - " + c)
        print("%d of %d rotations have cut-off text in the window." % (bad, len(res)))
        return 1 if bad else 0
    cls, pick, png = args[0], args[1], os.path.abspath(args[2])
    html = png[:-4] + ".html"
    page(layout(cls, pick), html)
    res = shoot([(html, png)])
    for c in res[png]:
        print("cut off: " + c)
    print(png)
    return 0


if __name__ == "__main__":
    sys.exit(main())
