#!/usr/bin/env python3
"""ForeverCoach companion: reads the addon's SavedVariables, asks Claude for coaching,
and writes Advice.lua back into the addon folder (picked up on the next /reload).

The WoW addon sandbox has no network access, so this is the bridge.
Only stdlib is used. Free by default: it uses a local Ollama model unless ANTHROPIC_API_KEY is set.
"""
import argparse, glob, json, os, re, sys, time, urllib.parse, urllib.request, urllib.error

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


SYSTEM = ("You are a combat and character coach for Forever WoW, a custom Vanilla-based "
          "server (level 60 cap). Class kits and talents are customized and differ from stock "
          "1.12 (for example Druids have Wild Growth, Lacerate and Primal Bite, and spells have "
          "extra ranks). Do not assume stock 1.12 abilities, numbers or talent trees: trust only "
          "the spellbook, talents and fight data you are given, and never name an ability that is "
          "not in them. Item stats are hidden on this server until discovered, so judge gear by "
          "name, slot, quality, enchants and what you can see, and say when you cannot tell. "
          "Be concrete and short. The player also sees a built-in guide for their spec (given as 'guide'); "
          "build on it, do not contradict it, and do not repeat it word for word. Prefer advice backed by "
          "numbers in the fight data (damage taken by source, idle time, deaths, cast counts versus how often "
          "a spell could be used). Reply with JSON only.")

# Backends: "ollama" is free and runs on your own PC (no key, no account).
# "openai" talks to any OpenAI-compatible server (LM Studio locally, or a hosted service with a free tier).
# "anthropic" is Claude (paid API key).
DEFAULT_URLS = {"ollama": "http://localhost:11434", "openai": "http://localhost:1234/v1"}
DEFAULT_MODELS = {"ollama": "llama3.1", "openai": "local-model", "anthropic": MODEL}


def http_json(url, body, headers, timeout):
    req = urllib.request.Request(url, json.dumps(body).encode(), dict(headers, **{"content-type": "application/json"}))
    host = urllib.parse.urlparse(url).hostname or ""
    # Never send local-server traffic through a system proxy.
    opener = urllib.request.build_opener(urllib.request.ProxyHandler({})) if host in ("localhost", "127.0.0.1", "::1") else urllib.request.build_opener()
    try:
        with opener.open(req, timeout=timeout) as r:
            return json.load(r)
    except urllib.error.HTTPError as e:
        sys.exit("API error %s: %s" % (e.code, e.read().decode()[:300]))
    except urllib.error.URLError as e:
        sys.exit("Could not reach %s (%s). Is the server running?" % (url, e.reason))


def call_llm(prompt, backend, model=None, base_url=None):
    model = model or DEFAULT_MODELS[backend]
    if backend == "anthropic":
        key = os.environ.get("ANTHROPIC_API_KEY")
        if not key:
            sys.exit("Set ANTHROPIC_API_KEY, or use the free local backend: --backend ollama")
        data = http_json(API, {"model": model, "max_tokens": 1800, "system": SYSTEM,
                               "messages": [{"role": "user", "content": prompt}]},
                         {"x-api-key": key, "anthropic-version": "2023-06-01"}, 90)
        return "".join(b.get("text", "") for b in data["content"] if b["type"] == "text")
    base = (base_url or DEFAULT_URLS[backend]).rstrip("/")
    if backend == "ollama":
        # num_ctx: Ollama's default context is small and silently cuts long prompts.
        data = http_json(base + "/api/chat", {
            "model": model, "stream": False, "format": "json",
            "options": {"num_ctx": 8192, "temperature": 0.3},
            "messages": [{"role": "system", "content": SYSTEM}, {"role": "user", "content": prompt}]},
            {}, 600)
        return data.get("message", {}).get("content", "")
    key = os.environ.get("FC_API_KEY", "")
    hdr = {"authorization": "Bearer " + key} if key else {}
    data = http_json(base + "/chat/completions", {
        "model": model, "temperature": 0.3, "max_tokens": 1800,
        "messages": [{"role": "system", "content": SYSTEM}, {"role": "user", "content": prompt}]}, hdr, 300)
    return data["choices"][0]["message"]["content"]


def pick_backend(arg):
    if arg:
        return arg
    env = os.environ.get("FC_BACKEND")
    if env:
        return env
    return "anthropic" if os.environ.get("ANTHROPIC_API_KEY") else "ollama"


def compact_char(char):
    """Smaller snapshot for local models with short context: skip talents with no points spent."""
    c = dict(char)
    c["talents"] = [t for t in c.get("talents", []) if t.get("r", 0) > 0]
    c["bags"] = c.get("bags", [])[:12]
    return c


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


def build_prompt(fights, baselines, state, char=None, questions=None, compact=False):
    prev = state.get("last")
    if compact:
        fights = fights[-4:]
        char = compact_char(char) if char else char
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


def run_once(sv, addon_dir, state_path, force, model=None, dry=False, backend="anthropic", base_url=None):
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
    prompt = build_prompt(fights, baselines, state, char, pending, compact=(backend != "anthropic"))
    if dry:
        print(prompt)
        print("\n(dry run: nothing was sent. %d characters, %d fight(s), %d question(s))" % (len(prompt), len(fights), len(pending)))
        return
    raw = call_llm(prompt, backend, model, base_url)
    try:
        advice = parse_advice(raw)
    except ValueError:
        raw = call_llm(prompt + "\nYour last reply was not valid JSON. Reply with the JSON object only.", backend, model, base_url)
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
    ap.add_argument("--backend", choices=["ollama", "openai", "anthropic"],
                    help="ollama = free, runs on your PC (default if no Anthropic key); openai = any OpenAI-compatible server; anthropic = Claude (paid)")
    ap.add_argument("--model", help="model name (ollama default: llama3.1; anthropic default: FC_MODEL or %s)" % MODEL)
    ap.add_argument("--base-url", help="server address (ollama default http://localhost:11434)")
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
            run_once(sv, addon_dir, state_path, a.force, a.model, a.dry_run, pick_backend(a.backend), a.base_url)
        elif not sv and not a.watch:
            sys.exit("No ForeverCoach SavedVariables yet: log in with the addon, then /reload.")
        if not a.watch:
            break
        time.sleep(5)


if __name__ == "__main__":
    main()
