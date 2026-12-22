#!/usr/bin/env python3
"""Reads the facts from a bindonforever.com quest page (cached by fetch_forever.py): what the
quest log says, where each objective is (place, coordinates, what), who takes it and where,
and nearby elites. Facts only; used with credit to bindonforever.com."""
import html, re

LOC = re.compile(r"^(.*?) · (.*?) · ([\d.]+), ([\d.]+)$")

def lines_of(page):
    t = re.sub(r"<script.*?</script>|<style.*?</style>", "", page, flags=re.S)
    t = html.unescape(re.sub(r"<[^>]+>", "\n", t))
    return [l.strip() for l in t.split("\n") if l.strip()]

def parse(page):
    L = lines_of(page)
    try: i = L.index("How to complete the quest")
    except ValueError: return None
    end = len(L)
    for k in range(i, len(L)):
        if L[k].startswith("Quest and spawn locations") or L[k] == "Before and after": end = k; break
    L = L[i + 1:end]
    out = {"text": None, "pick": None, "obj": [], "hand": None}
    k = 0
    def loc(s):
        m = LOC.match(s)
        return (m.group(1), m.group(2), float(m.group(3)), float(m.group(4))) if m else None
    while k < len(L):
        s = L[k]
        if s == "Quest log" and k + 1 < len(L):
            out["text"] = L[k + 1]; k += 2; continue
        if s in ("Pick up", "Hand in") and k + 1 < len(L):
            npc = L[k + 1]; where = loc(L[k + 2]) if k + 2 < len(L) else None
            out["pick" if s == "Pick up" else "hand"] = (npc, where)
            k += 3 if where else 2; continue
        if s == "Objective" and k + 1 < len(L):
            where = loc(L[k + 1]); o = {"where": where, "count": None, "what": None, "item": None, "level": None, "elites": []}
            k += 2 if where else 1
            if k < len(L) and L[k].isdigit(): o["count"] = int(L[k]); k += 1
            if k < len(L) and L[k] not in ("Objective", "Hand in") and not L[k].startswith("Nearby elites") and not L[k].isdigit():
                o["what"] = L[k]; k += 1
            if k < len(L) and L[k].startswith("· "):
                v = L[k][2:]; k += 1
                if v.startswith("Level "): o["level"] = v[6:]
                else: o["item"] = v
            if o["what"] and " · " in o["what"]:
                o["what"], rest = o["what"].split(" · ", 1)
                if rest.startswith("Level "): o["level"] = rest[6:]
            if o["what"]: o["what"] = re.sub(r" slain$", "", o["what"])
            if k < len(L) and L[k].startswith("Nearby elites"):
                k += 1
                while k < len(L) and not L[k].isdigit() and L[k] not in ("Objective", "Hand in"):
                    if L[k].startswith("(") and o["elites"]: o["elites"][-1] += " " + L[k].rstrip(",")
                    elif L[k] not in (",",): o["elites"].append(L[k].rstrip(","))
                    k += 1
            out["obj"].append(o); continue
        k += 1
    return out
