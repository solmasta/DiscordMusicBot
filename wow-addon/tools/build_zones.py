#!/usr/bin/env python3
"""Builds QUESTright/QUESTrightZones.lua from tools/zone_quests/*.txt (community quest guides).
Rows: name | level | faction (A/H/B) | giver | x, y  (map percent). Facts only; unverified."""
import os, sys
here = os.path.dirname(os.path.abspath(__file__))
zones = {"Zephras Isle": "zephras_isle", "Riverglades": "riverglades", "Shen'dralas": "shendralas", "Mount Hyjal": "mount_hyjal"}
esc = lambda s: '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'
out = ['-- QUESTrightZones.lua: giver positions for the Forever-only zones, compiled by hand from public community',
       '-- guides (wowforeveraddon.com, bindonforever.com). Unverified; coordinates may be off by a little.',
       '-- QUESTRIGHT_ZONEQ[zone] = { {name, level, faction ("A"/"H"/""), giver, x10, y10}, ... } (x, y in tenths of a percent)',
       'QUESTRIGHT_ZONEQ = {']
for zone, fn in zones.items():
    seen, rows = set(), []
    for line in open(os.path.join(here, "zone_quests", fn + ".txt"), encoding="utf-8"):
        p = [x.strip() for x in line.rstrip("\n").split("|")]
        if len(p) < 5 or "?" == p[4] or "," not in p[4]: continue
        name, lvl, fac, giver, xy = p[:5]
        x, y = [float(v) for v in xy.split(",")]
        key = (name, giver)
        if key in seen: continue
        seen.add(key)
        rows.append("{%s,%d,%s,%s,%d,%d}" % (esc(name), int(lvl), esc("" if fac == "B" else fac), esc(giver), round(x * 10), round(y * 10)))
    out.append("[%s]={\n%s\n}," % (esc(zone), ",\n".join(rows)))
    print(zone, len(rows))
out.append("}")
open(sys.argv[1], "w", encoding="utf-8").write("\n".join(out) + "\n")
