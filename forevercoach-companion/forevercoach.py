#!/usr/bin/env python3
"""ForeverCoach companion: reads the addon's SavedVariables, asks Claude for coaching,
and writes Advice.lua back into the addon folder (picked up on the next /reload).

The WoW addon sandbox has no network access, so this is the bridge.
Only stdlib is used. Set ANTHROPIC_API_KEY (and optionally FC_MODEL).
"""
import argparse, glob, json, os, re, sys, time, urllib.request, urllib.error

API = "https://api.anthropic.com/v1/messages"
MODEL = os.environ.get("FC_MODEL", "claude-sonnet-5-5")
STATE_NAME = "state.json"

STR = re.compile(r'"((?:[^"\\]|\\.)*)"')


def read_list(lua_text, field):
    """Extract a list of JSON strings stored as ["field"] = { "...", "..." }."""
    m = re.search(r'\["%s"\]\s*=\s*\{(.*?)\n\t\}' % field, lua_text, re.S)
    if not m:
        return []
    out = []
    for s in STR.findall(m.group(1)):
        try:
            out.append(json.loads(json.loads('"' + s + '"')))
        except Exception:
            pass
    return out


def find_sv(wow):
    # Modern clients keep each game flavor in its own subfolder (for example _classic_era_), so search below the root.
    hits = glob.glob(os.path.join(wow, "**", "WTF", "Account", "*", "SavedVariables", "ForeverCoach.lua"), recursive=True)
    hits += glob.glob(os.path.join(wow, "WTF", "Account", "*", "SavedVariables", "ForeverCoach.lua"))
    return sorted(hits, key=os.path.getmtime)[-1] if hits else None


def find_addon_dir(wow):
    hits = glob.glob(os.path.join(wow, "**", "Interface", "AddOns", "ForeverCoach"), recursive=True)
    hits += glob.glob(os.path.join(wow, "Interface", "AddOns", "ForeverCoach"))
    return hits[0] if hits else None


def call_claude(prompt):
    key = os.environ.get("ANTHROPIC_API_KEY")
    if not key:
        sys.exit("Set ANTHROPIC_API_KEY first.")
    body = json.dumps({
        "model": MODEL, "max_tokens": 1200,
        "system": ("You are a combat and character coach for Forever WoW, a custom Vanilla-based "
                   "server (level 60 cap). Class kits and talents are customized and differ from stock "
                   "1.12 (for example Druids have Wild Growth, Lacerate and Primal Bite, and spells have "
                   "extra ranks). Do not assume stock 1.12 abilities, numbers or talent trees: trust only "
                   "the spellbook, talents and fight data you are given, and never name an ability that is "
                   "not in them. Item stats are hidden on this server until discovered, so judge gear by "
                   "name, slot, quality, enchants and what you can see, and say when you cannot tell. "
                   "Be concrete and short. Reply with JSON only."),
        "messages": [{"role": "user", "content": prompt}],
    }).encode()
    req = urllib.request.Request(API, body, {
        "x-api-key": key, "anthropic-version": "2023-06-01", "content-type": "application/json"})
    try:
        with urllib.request.urlopen(req, timeout=90) as r:
            data = json.load(r)
    except urllib.error.HTTPError as e:
        sys.exit("API error %s: %s" % (e.code, e.read().decode()[:300]))
    return "".join(b.get("text", "") for b in data["content"] if b["type"] == "text")


def lua_str(s):
    return '"' + str(s).replace("\\", "\\\\").replace('"', '\\"').replace("\n", " ") + '"'


def write_advice(path, advice):
    tips = ",\n    ".join(lua_str(t) for t in advice.get("tips", [])[:6])
    watch = ", ".join(lua_str(w) for w in advice.get("watch", [])[:8])
    build = ",\n    ".join(lua_str(t) for t in advice.get("build", [])[:6])
    wts = advice.get("weights") or {}
    allowed = {"str", "agi", "sta", "int", "spi", "ap", "sp", "heal", "hit", "crit", "mp5", "armor", "def", "block", "avoid"}
    weights = ", ".join("%s = %s" % (k, float(v)) for k, v in wts.items()
                        if k in allowed and isinstance(v, (int, float)) and 0 <= v <= 20)
    with open(path, "w") as f:
        f.write("-- Written by forevercoach-companion. /reload in game to load.\n")
        f.write("ForeverCoachAdvice = {\n  generated = %s,\n  focus = %s,\n  tips = {\n    %s\n  },\n  watch = { %s },\n  build = {\n    %s\n  },\n  statpriority = %s,\n  weights = { %s },\n}\n"
                % (lua_str(time.strftime("%Y-%m-%d %H:%M")), lua_str(advice.get("focus", "")), tips, watch,
                   build, lua_str(advice.get("statpriority", "")), weights))


def build_prompt(fights, baselines, state, char=None):
    prev = state.get("last")
    parts = [
        "Recent fights (newest last), per-fight spell cast counts / damage / healing:",
        json.dumps(fights[-8:]),
        "Learned per-spec baselines (EMA of this player's own history; spell share = % of casts, iv = avg seconds between casts):",
        json.dumps(baselines),
    ]
    if char:
        parts += ["Character snapshot (spellbook with highest ranks, full talent tree with ranks spent/max, gear with enchant ids, stats, free talent points):", json.dumps(char)]
    if prev:
        parts += ["Previous advice you gave: " + json.dumps(prev["advice"]),
                  "Player metrics then: " + json.dumps(prev["metrics"]) +
                  ". Judge whether they improved and adapt: drop tips that worked, sharpen ones that did not."]
    parts.append(
        'Return JSON: {"focus": "<=6 words, the single biggest lever", "tips": [up to 5 short, actionable tips], '
        '"watch": [up to 5 exact spell names from the data that the addon should nag about when ready but unused], '
        '"build": [up to 6 character optimization tips: talent changes (exact talent names and ranks), gear upgrades or enchants by slot, '
        'and stat priority for this spec at this level; reference only slots/items/talents in the character snapshot, '
        'or say the snapshot is missing], "statpriority": "e.g. Str > Agi > Sta", '
        '"weights": {"<stat>": number}}. For weights use only these stat keys: str agi sta int spi ap sp heal hit crit mp5 armor def block avoid, '
        'tuned for this class/spec and what the guides for it say matters; they replace the addon\'s generic weights. '
        'The character snapshot also lists bag items ("bags": stats mapped to those keys, known=false means the item\'s stats are undiscovered) '
        'and the addon\'s current "weights": name concrete bag upgrades by item name and slot in "build", and say when stats are undiscovered. '
        "Only name spells that appear in the fight data or the snapshot spellbook.")
    return "\n".join(parts)


def metrics(fights):
    last = fights[-5:]
    n = max(1, len(last))
    return {"dps": round(sum(f["dps"] for f in last) / n, 1),
            "idle": round(sum(f["idle"] for f in last) / n, 1),
            "deaths": sum(f["deaths"] for f in last)}


def run_once(sv, addon_dir, state_path, force):
    text = open(sv, encoding="utf-8", errors="replace").read()
    fights = read_list(text, "export")
    baselines = read_list(text, "exportBaselines")
    chars = read_list(text, "exportCharacter")
    char = chars[0] if chars else None
    state = json.load(open(state_path)) if os.path.exists(state_path) else {}
    if not fights:
        print("No fights exported yet. Fight for 15s+, then /reload and run again.")
        return
    newest = fights[-1]["id"]
    if not force and state.get("seen") == newest:
        print("Nothing new since last run.")
        return
    raw = call_claude(build_prompt(fights, baselines, state, char))
    try:
        advice = json.loads(raw[raw.index("{"): raw.rindex("}") + 1])
    except ValueError:
        sys.exit("Model did not return JSON:\n" + raw[:400])
    write_advice(os.path.join(addon_dir, "Advice.lua"), advice)
    json.dump({"seen": newest, "last": {"advice": advice, "metrics": metrics(fights)}}, open(state_path, "w"))
    print("Focus:", advice.get("focus"))
    for t in advice.get("tips", []):
        print(" -", t)
    print("Build (%s):" % advice.get("statpriority", ""))
    for t in advice.get("build", []):
        print(" -", t)
    print("Wrote Advice.lua. Type /reload in game.")


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--wow", required=True, help="Forever WoW install folder (contains WTF and Interface)")
    ap.add_argument("--watch", action="store_true", help="keep running; re-coach whenever the addon saves new fights")
    ap.add_argument("--force", action="store_true")
    a = ap.parse_args()
    addon_dir = find_addon_dir(a.wow)
    state_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), STATE_NAME)
    if not addon_dir:
        sys.exit("ForeverCoach addon folder not found under " + a.wow)
    last_m = 0
    while True:
        sv = find_sv(a.wow)
        if sv and os.path.getmtime(sv) != last_m:
            last_m = os.path.getmtime(sv)
            run_once(sv, addon_dir, state_path, a.force)
        elif not sv and not a.watch:
            sys.exit("No ForeverCoach SavedVariables yet: log in with the addon, then /reload.")
        if not a.watch:
            break
        time.sleep(5)


if __name__ == "__main__":
    main()
