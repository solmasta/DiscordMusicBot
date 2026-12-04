# ForeverCoach (Forever WoW, Interface 16001, Lua 5.1)

A learning combat coach.

**In game (the addon):**
- Reads the combat log (exact casts, damage, healing, pets) and tracks every fight (DPS/HPS, damage taken, idle time, per-spell casts).
- Learns a baseline per class + spec from *your own* history (moving average).
- Live hints: idle too long, a spell you normally use is ready but unused, low health.
- After each fight, flags drift from your baseline (DPS drop, idle time, dropped spells).
- `/fc advice` shows the AI coaching; `/fc build` runs a gear/talent check plus AI build advice; a draggable minimap button gives click shortcuts (left: advice, ctrl: build, shift: stats, right: hints toggle); `/fc stats`, `/fc hints on|off`, `/fc reset`.

**AI (optional; the addon already works without a key via a built-in local coach. Companion, `../forevercoach-companion/forevercoach.py`):**
WoW addons can't make network calls, so the companion bridges it. It reads the addon's
SavedVariables (written on `/reload` or logout), sends your fights and baselines to Claude, and writes
`Advice.lua` (tips, a focus, and a `watch` list of spells the addon should nag about). It remembers its
previous advice and your metrics from then, so it adapts to whether you improved.

Because of the sandbox, AI advice lands on `/reload`, not mid-pull. The live hints during a fight come from the local learner.

## Window
`/fc` (or left-click the minimap button) opens the ForeverCoach window with Coach, Stats, Build and Settings tabs. Drag to move, Escape to close.

## No API key needed
The addon includes a local coach (`Coach.lua`): `/fc advice` and `/fc build` give tips from your own fight history
(idle time, DPS drops, unused abilities, mana, deaths, damage taken, trends) plus a general stat priority for your spec.
The companion + API key only adds Claude's deeper, talent/gear-aware advice.

## Install
1. Copy the `ForeverCoach` folder to `<Forever WoW>/Interface/AddOns/`.
2. Play, fight things for 15s+ (the learner needs ~3 fights per spec before hints kick in), `/reload`.
3. `export ANTHROPIC_API_KEY=...` then `python3 forevercoach-companion/forevercoach.py --wow "<Forever WoW>"`
   (add `--watch` to keep it running), then `/reload` in game and `/fc advice`.

Notes: combat log parsing assumes an English client. Untested in-game; if a message pattern misses,
check the strings in `ParseOutgoing`/`ParseHeal`/`ParseIncoming` in `Core.lua`.

## Forever-specific notes
Forever is a customized Vanilla server (new abilities such as Wild Growth, Lacerate, Primal Bite; extra ranks;
changed values), so the addon sends your actual spellbook and full talent tree to the AI and the AI is told
not to assume stock 1.12. Item stats stay hidden until discovered, so gear advice is based on slot, quality,
enchants and item names rather than stat totals.

## Technical notes
Rewritten for the modern client (Interface 16001): uses `CombatLogGetCurrentEventInfo`, reads real debuffs and stacks off your target (Rake, Rip, Lacerate, Sunder Armor, Hunter's Mark...), and has fallbacks for both the `C_SpellBook`/`C_Spell` APIs and the older spellbook functions. Totems (not your own GUID) are not counted in damage.
