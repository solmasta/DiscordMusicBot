"""Fetch facts about WoW Forever's own quests from bindonforever.com (allowed by its robots.txt),
one page per second: quest number, name, level, minimum level, faction, "Complete first" quests
and quest giver. Writes bof.json (and a page cache) in the current folder (or $FV_OUT).
Usage: python3 tools/fetch_forever.py riverglades zephras-isle shendralas mount-hyjal
Then: python3 tools/build_forever.py bof.json QUESTright/QUESTrightForever.lua"""
import re, json, os, sys, time, subprocess, html
OUT = os.environ.get("FV_OUT") or os.getcwd(); CACHE = os.path.join(OUT, "cache"); os.makedirs(CACHE, exist_ok=True)
UA = "QUESTright-data-builder (one request per second)"
def get(path):
    fn = os.path.join(CACHE, path.strip("/").replace("/", "_") + ".html")
    if os.path.exists(fn) and os.path.getsize(fn) > 1000: return open(fn, errors="ignore").read()
    for attempt in range(3):
        r = subprocess.run(["curl", "-s", "-m", "30", "-A", UA, "-o", fn, "-w", "%{http_code}", "https://bindonforever.com" + path], capture_output=True, text=True)
        time.sleep(1.0)
        if r.stdout == "200": return open(fn, errors="ignore").read()
        time.sleep(3)
    return ""
def txt(s): return html.unescape(re.sub(r"<[^>]+>", "", s)).strip()
zones = sys.argv[1:]
res = {}
for z in zones:
    zs = get("/zones/" + z)
    ids = sorted(set(int(x) for x in re.findall(r'href="/quest/(\d+)"', zs)))
    print(z, len(ids), flush=True)
    for qid in ids:
        s = get("/quest/%d" % qid)
        if not s: print("fail", qid, flush=True); continue
        h1 = re.search(r"<h1[^>]*>(.*?)</h1>", s, re.S)
        facts = re.search(r'<ul class="facts"[^>]*>(.*?)</ul>', s, re.S)
        f = facts.group(1) if facts else ""
        lvl = re.search(r"Level <b[^>]*>(\d+)", f); mn = re.search(r"Minimum level <b[^>]*>(\d+)", f)
        fac = "A" if re.search(r'class="alliance"', f) else "H" if re.search(r'class="horde"', f) else ""
        zone = re.search(r'href="/zones/([a-z0-9-]+)"', f)
        pre = re.search(r'<div class="prereqs"[^>]*>(.*?)</div>', s, re.S)
        prez = pre.group(1) if pre else ""
        pre_ids = [int(x) for x in re.findall(r'href="/quest/(\d+)"', prezz)] if (prezz := prez) else []
        steps = re.search(r'<ol class="steps"[^>]*>(.*?)</ol>', s, re.S)
        giver = None
        if steps:
            m = re.search(r'Pick up</h3>.*?<strong[^>]*>(.*?)</strong>(?:<span class="spot"[^>]*>(.*?)</span>)?', steps.group(1), re.S)
            if m: giver = [txt(m.group(1)), txt(m.group(2) or "")]
        res[qid] = dict(name=txt(h1.group(1)) if h1 else "", level=int(lvl.group(1)) if lvl else None,
                        minlevel=int(mn.group(1)) if mn else None, faction=fac, zone=zone.group(1) if zone else z,
                        pre=pre_ids, pretext=txt(prez), giver=giver, listed_in=z)
    json.dump(res, open(os.path.join(OUT, "bof.json"), "w"), indent=0)
print("done", len(res), flush=True)
