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


def call_claude(prompt, model=None):
    key = os.environ.get("ANTHROPIC_API_KEY")
    if not key:
        sys.exit("Set ANTHROPIC_API_KEY first.")
    body = json.dumps({
        "model": model or MODEL, "max_tokens": 1800,
        "system": ("You are a combat and character coach for Forever WoW, a custom Vanilla-based "
                   "server (level 60 cap). Class kits and talents are customized and differ from stock "
                   "1.12 (for example Druids have Wild Growth, Lacerate and Primal Bite, and spells have "
                   "extra ranks). Do not assume stock 1.12 abilities, numbers or talent trees: trust only "
                   "the spellbook, talents and fight data you are given, and never name an ability that is "
                   "not in them. Item stats are hidden on this server until discovered, so judge gear by "
                   "name, slot, quality, enchants and what you can see, and say when you cannot tell. "
                   "Be concrete and short. The player also sees a built-in guide for their spec (given as 'guide'); "
                   "build on it, do not contradict it, and do not repeat it word for word. Prefer advice backed by "
                   "numbers in the fight data (damage taken by source, idle time, deaths, cast counts versus how often "
                   "a spell could be used). Reply with JSON only."),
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


ALLOWED_STATS = {"str", "agi", "sta", "int", "spi", "ap", "sp", "heal", "hit", "crit", "mp5", "armor", "def", "block", "avoid", "dps"}


def write_advice(path, advice, answers=None):
    tips = ",\n    ".join(lua_str(t) for t in advice.get("tips", [])[:6])
    watch = ", ".join(lua_str(w) for w in advice.get("watch", [])[:8])
    build = ",\n    ".join(lua_str(t) for t in advice.get("build", [])[:6])
    wts = advice.get("weights") or {}
    allowed = ALLOWED_STATS
    weights = ", ".join("%s = %s" % (k, float(v)) for k, v in wts.items()
                        if k in allowed and isinstance(v, (int, float)) and 0 <= v <= 20)
    ans = ",\n    ".join('{ id = %d, q = %s, a = %s }' % (int(a["id"]), lua_str(a.get("q", "")), lua_str(a.get("a", "")))
                       for a in (answers or [])[-8:])
    with open(path, "w") as f:
        f.write("-- Written by forevercoach-companion. /reload in game to load.\n")
        f.write("ForeverCoachAdvice = {\n  generated = %s,\n  generatedAt = %d,\n  focus = %s,\n  tips = {\n    %s\n  },\n  watch = { %s },\n  build = {\n    %s\n  },\n  statpriority = %s,\n  weights = { %s },\n  answers = {\n    %s\n  },\n}\n"
                % (lua_str(time.strftime("%Y-%m-%d %H:%M")), int(time.time()), lua_str(advice.get("focus", "")), tips, watch,
                   build, lua_str(advice.get("statpriority", "")), weights, ans))


def build_prompt(fights, baselines, state, char=None, questions=None):
    prev = state.get("last")
    parts = [
        "Recent fights (newest last). Each has per-spell cast counts / damage / healing, deaths, idle %, "
        "number of live hints shown, and takenBy = the top damage sources that hit the player (name or 'mob: spell'):",
        json.dumps(fights[-8:]),
        "Learned per-spec baselines (EMA of this player's own history; spell share = % of casts, iv = avg seconds between casts):",
        json.dumps(baselines),
    ]
    if char:
        guide = char.get("guide")
        parts += ["Character snapshot (spellbook with highest ranks, full talent tree with ranks spent/max, gear with enchant ids, stats, free talent points):",
                  json.dumps({k: v for k, v in char.items() if k != "guide"})]
        if guide:
            parts += ["Built-in guide the player already sees for this spec ('guide'). Build on it, do not repeat it:", json.dumps(guide)]
    if prev:
        parts += ["Previous advice you gave: " + json.dumps(prev["advice"]),
                  "Player metrics then: " + json.dumps(prev["metrics"]) +
                  ". Judge whether they improved and adapt: drop tips that worked, sharpen ones that did not."]
    if questions:
        parts += ["The player asked these questions in game. Answer each briefly (1-3 sentences), using their data when relevant, "
                  "and say so if you cannot know (for example hidden item stats). Questions:", json.dumps(questions)]
    parts.append(
        'Return JSON: {"focus": "<=6 words, the single biggest lever", "tips": [up to 5 short, actionable tips], '
        '"watch": [up to 5 exact spell names from the data that the addon should nag about when ready but unused], '
        '"build": [up to 6 character optimization tips: talent changes (exact talent names and ranks), gear upgrades or enchants by slot, '
        'and stat priority for this spec at this level; reference only slots/items/talents in the character snapshot, '
        'or say the snapshot is missing], "statpriority": "e.g. Str > Agi > Sta", '
        '"weights": {"<stat>": number}, "answers": [{"id": <question id>, "a": "<answer>"}]}. '
        'For weights use only these stat keys: str agi sta int spi ap sp heal hit crit mp5 armor def block avoid dps (dps = weapon DPS), '
        'tuned for this class/spec and what the guides for it say matters; they replace the addon\'s generic weights. '
        'The character snapshot also lists bag items ("bags": stats mapped to those keys, known=false means the item\'s stats are undiscovered) '
        'and the addon\'s current "weights": name concrete bag upgrades by item name and slot in "build", and say when stats are undiscovered. '
        "Only name spells that appear in the fight data or the snapshot spellbook. Leave answers empty when there are no questions.")
    return "\n".join(parts)


def metrics(fights):
    last = fights[-5:]
    n = max(1, len(last))
    return {"dps": round(sum(f["dps"] for f in last) / n, 1),
            "idle": round(sum(f["idle"] for f in last) / n, 1),
            "deaths": sum(f["deaths"] for f in last)}


def parse_advice(raw):
    return json.loads(raw[raw.index("{"): raw.rindex("}") + 1])


def clean_advice(advice, char, questions):
    """Drop anything the addon could not use: unknown spells in 'watch', non-string tips, answers to unknown questions."""
    known = set()
    if char:
        for sp in char.get("spells", []):
            if isinstance(sp, dict) and sp.get("n"):
                known.add(sp["n"])
    out = dict(advice)
    for k in ("tips", "build"):
        out[k] = [t for t in advice.get(k, []) if isinstance(t, str) and t.strip()]
    watch = [w for w in advice.get("watch", []) if isinstance(w, str)]
    out["watch"] = [w for w in watch if w in known] if known else watch
    ids = {q["id"]: q["q"] for q in (questions or [])}
    ans = []
    for a in advice.get("answers", []) or []:
        try:
            qid = int(a["id"])
        except (KeyError, TypeError, ValueError):
            continue
        if qid in ids and isinstance(a.get("a"), str) and a["a"].strip():
            ans.append({"id": qid, "q": ids[qid], "a": a["a"].strip()})
    out["answers"] = ans
    return out


def run_once(sv, addon_dir, state_path, force, model=None, dry=False):
    text = open(sv, encoding="utf-8", errors="replace").read()
    fights = read_list(text, "export")
    baselines = read_list(text, "exportBaselines")
    chars = read_list(text, "exportCharacter")
    char = chars[0] if chars else None
    all_q = read_list(text, "exportQuestions")
    state = json.load(open(state_path)) if os.path.exists(state_path) else {}
    answered = {a["id"]: a for a in state.get("answers", [])}
    pending = [q for q in all_q if q.get("id") not in answered]
    if not fights and not pending:
        print("No fights exported yet. Fight for 15s+, then /reload and run again.")
        return
    newest = fights[-1]["id"] if fights else 0
    if not force and state.get("seen") == newest and not pending:
        print("Nothing new since last run.")
        return
    prompt = build_prompt(fights, baselines, state, char, pending)
    if dry:
        print(prompt)
        print("\n(dry run: nothing was sent. %d characters, %d fight(s), %d question(s))" % (len(prompt), len(fights), len(pending)))
        return
    raw = call_claude(prompt, model)
    try:
        advice = parse_advice(raw)
    except ValueError:
        raw = call_claude(prompt + "\nYour last reply was not valid JSON. Reply with the JSON object only.", model)
        try:
            advice = parse_advice(raw)
        except ValueError:
            sys.exit("Model did not return JSON:\n" + raw[:400])
    advice = clean_advice(advice, char, pending)
    for a in advice["answers"]:
        answered[a["id"]] = a
    # keep answers only for questions still in the game's list
    keep = [answered[q["id"]] for q in all_q if q.get("id") in answered]
    write_advice(os.path.join(addon_dir, "Advice.lua"), advice, keep)
    json.dump({"seen": newest, "answers": keep,
               "last": {"advice": advice, "metrics": metrics(fights) if fights else {}}}, open(state_path, "w"))
    print("Focus:", advice.get("focus"))
    for t in advice.get("tips", []):
        print(" -", t)
    print("Build (%s):" % advice.get("statpriority", ""))
    for t in advice.get("build", []):
        print(" -", t)
    for a in advice["answers"]:
        print("Q:", a["q"], "\nA:", a["a"])
    print("Wrote Advice.lua. Type /reload in game.")


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--wow", required=True, help="Forever WoW install folder (contains WTF and Interface)")
    ap.add_argument("--watch", action="store_true", help="keep running; re-coach whenever the addon saves new fights")
    ap.add_argument("--force", action="store_true")
    ap.add_argument("--model", help="Claude model to use (default: FC_MODEL or %s)" % MODEL)
    ap.add_argument("--dry-run", action="store_true", help="print exactly what would be sent to the API, send nothing (no key needed)")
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
            run_once(sv, addon_dir, state_path, a.force, a.model, a.dry_run)
        elif not sv and not a.watch:
            sys.exit("No ForeverCoach SavedVariables yet: log in with the addon, then /reload.")
        if not a.watch:
            break
        time.sleep(5)


if __name__ == "__main__":
    main()
