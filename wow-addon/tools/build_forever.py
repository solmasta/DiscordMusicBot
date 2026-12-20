"""Build QUESTright/QUESTrightForever.lua from bof.json (made by tools/fetch_forever.py).
Facts only (numbers and names), with credit to bindonforever.com."""
import json, sys
src, dst = sys.argv[1], sys.argv[2]
d = json.load(open(src))
def esc(s): return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'
rows = []
for k in sorted(d, key=int):
    q = d[k]
    if not q.get("name"): continue
    pre = ",".join(str(p) for p in q.get("pre") or [] if str(p) != k)
    if pre and (q.get("pretext") or "").startswith("Complete one"): pre = "|" + pre   # any one of them
    q["name"] = q["name"].replace("New in Forever", "").strip()
    giver = (q.get("giver") or [""])[0]
    rows.append("[%s]={%s,%s,%s,%s,%s,%s}" % (k, esc(q["name"]), q.get("level") or 0, q.get("minlevel") or 0,
                esc(q.get("faction") or ""), esc(pre), esc(giver)))
with open(dst, "w") as f:
    f.write("-- QUESTrightForever.lua: WoW Forever's own quests. Facts (quest number, name, level, minimum level,\n")
    f.write("-- faction, quests to complete first, quest giver) from bindonforever.com, with thanks.\n")
    f.write("-- Built by tools/build_forever.py. QUESTRIGHT_FOREVER[questID] = {name, level, minLevel, faction, \"prereq ids\" (all of them; \"|a,b\" = any one), giver}\n")
    f.write("QUESTRIGHT_FOREVER = {\n" + ",\n".join(rows) + "\n}\n")
print(len(rows), "quests")
