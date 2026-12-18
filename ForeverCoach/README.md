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


## 0.3.0: gear advice and stat weights

- **Gear tab** / `/fc gear` (out of combat only): scans your bags and compares each equippable item to what you wear in that slot, scored by stat weights. Upgrades of 8% or more are listed. Items above your level, or the wrong armor type, are listed separately. Items whose stats Forever hasn't revealed yet are listed but never guessed at.
- **Stat weights**: `/fc weights` shows the weights for your spec. `/fc weight <stat> <value>` changes one, and `/fc weight reset` restores the defaults. Stats are `str agi sta int spi ap sp heal hit crit mp5 armor def block avoid`. Defaults are generic starting points, not simulated for Forever. If you run the companion, the AI can supply weights too. Yours override the AI's.
- Trinkets and weapons are not scored.
- **Better coaching**: the local coach now checks how many times you could have used each cooldown last fight and flags ones you missed twice or more. It also flags when most of your damage taken came from one source.
- Ctrl-click the minimap button to open the Gear tab.

## 0.3.1: no more "blocked" messages, cleaner window

- The window, hint banner and buttons are now plain frames and textures. No Blizzard UI templates are used, so nothing touches Blizzard's protected UI.
- On clients that provide `C_DamageMeter`, the addon no longer registers for the combat log (the client restricts it to Blizzard's UI). Damage, healing and damage taken come from the built-in damage meter, and casts are counted from your own cast events.
- New look: dark flat theme, tab underline, slim scrollbar, coloured headings and bullets, a one-line description under each tab.

## 0.3.2: easier-to-read gear tab

Each upgrade now shows its slot, a size label (Small, Solid or Big upgrade), the item it replaces, and the stat changes in green and red. Sections are labelled: Your gear, Upgrades, Save for later, and Can't score yet.

## 0.3.3: Coach tab for new players

The Coach tab now reads as a short walkthrough: who you are and your role, what to do before a pull, what to do during the fight, emergency buttons, the detailed spec guide, and how your last fight went in plain language. Only spells you actually know are named. `/fc advice` in chat is unchanged.

## 0.3.5: leveling help

Below level 60, the Coach tab adds a "Leveling help" section for Feral Druid (from the Forever leveling guide): the next talent points to take for the guide's 0/34/17 build, abilities to train at your next trainer visit, abilities you can skip to save gold, and leveling tips. Other specs don't have leveling data yet.

## 0.3.6: Feral Druid stats

Cat Form stat weights and the Build tab's stat priority now follow the Forever Feral DPS stat guide (crit, then hit to the 8% cap, then Agility = Strength, Attack Power, Intellect, Spirit, Stamina). Haste and weapon DPS can't be scored by the Gear tab. The Cat guide notes gain the stat priority and a note on Shifting Power and mana regeneration.

## 0.4.0: more meaningful live advice

- Hints now say what is wrong, why it matters and what to press, e.g. "Rake is not on your target. Apply it (bleed damage)."
- Priority: red Urgent (survival), orange Keep up (bleeds, stacks, buffs, mana), blue Coach (ready cooldowns, info). A lower-priority hint never covers an urgent one.
- The banner shows the spell icon when one is known.
- If you stop attacking, the hint names a spell that is ready to cast.
- The Coach tab lists the live hints you saw recently.

## 0.4.1: talents and builds

The Build tab now starts with your talents: points per tree, the guide build that fits your level and role, and a comparison with it (missing talents, talents outside the build, next points to take). Only Feral Druid has builds so far. Its leveling build has a full talent list; the level 60 builds are point splits only, because the guide gave no list.

## 0.5.0: better item parsing and weapon scoring

- Items are now read two ways and merged: the game's item stats plus the item tooltip. The tooltip catches "Equip:" effects the item API misses (attack power, crit %, hit %, mana per 5 sec, spell power, healing, dodge/parry, defense, block value) and weapon DPS.
- Weapons are scored with a Weapon DPS weight (`/fc weight dps <n>` to tune). One-hand and two-hand weapons are not compared. A weapon type your class could not use in Vanilla gets a "check your class can use this weapon type" warning, because Forever's rules may differ.
- `/fc score` followed by a shift-clicked item shows exactly which stats were read, what each is worth, and the score against what you wear. Use it to check the parsing.
- Tooltip parsing reads English text only. The Weapon DPS weights are my estimates.

## 0.6.0: live combat log

A small movable window that shows what is happening during a fight, with timestamps from the start of the fight.

- Open it with `/fc log`, Alt-click the minimap button, or the Log button in the main window. Settings has an option to open it automatically when a fight starts.
- It shows your casts, damage you and your pet deal (with crits and misses), damage you take and who from, healing, your buffs and debuffs on targets, debuffs applied to you, your death, and the coach's hints. A header line shows live DPS, HPS and damage taken per second.
- Filter buttons turn each type on or off. Clear empties it. The last fight stays visible until the next one starts. Mouse wheel scrolls (Shift for faster).
- On clients that restrict the combat log to Blizzard's UI (where the addon uses the damage meter instead), the log can show your casts and hints, but not individual hits, and the header totals may be hidden during combat.

## 0.6.1: new minimap button and on-screen button

- The minimap button is redrawn from plain textures: a dark disc with a cyan "FC" and the standard ring, so it always shows. It turns orange during a fight, and it follows square minimaps too.
- Left-click opens the window, Ctrl-click Gear, Shift-click Stats, Alt-click the combat log, right-click toggles hints. Drag it around the minimap edge.
- New optional on-screen button (Settings, or `/fc button`) that you can drag anywhere, for when the minimap button is hidden by another addon or a custom minimap.

## 0.7.0: better AI feature (optional companion)

- `/fc ask <question>` saves a question for the AI coach. After the companion runs and you `/reload`, the answer shows on the Coach tab.
- The Coach tab says how old the AI notes are and how many fights happened since.
- Fights now also record who hurt you most, and how many live hints fired. The AI sees both, plus the built-in guide for your spec so it builds on it instead of repeating it.
- The companion filters invented spells, can show exactly what it would send (`--dry-run`), retries once on bad JSON, and has a README with setup steps.
- 0.7.1 (companion only): free by default. It now uses a local Ollama model when no Anthropic key is set, and also supports any OpenAI-compatible server.

## 0.8.0: built-in assistant (free, nothing to install)

Everything runs inside the game. No program, no account, no key.

- Ask the coach a question in the box at the bottom of the Coach tab, or with `/fc ask <question>`. It answers at once from your own fights, gear, talents and the built-in guides.
- It understands questions about: why you died (who hit you hardest, your emergency buttons), your damage, what to press, gear upgrades, talents, stats, mana/rage/energy, leveling, and any spell you name ("is Rake good?").
- The last two questions and answers stay on the Coach tab.
- It matches keywords and builds the answer from your data. It is not a chat AI, so off-topic questions get a list of what it can answer.
- The companion app is still optional for anyone who wants extra AI-written notes; the addon never needs it.

## 0.9.0: embedded coach agent
A coach that lives inside the addon. It is free, works offline and needs nothing installed.
- **Agent tab** (opens first): a chat with your coach. Type in the box at the bottom. It remembers the conversation:
  - "why?", "more" and "what about Rake?" follow on from what you just asked.
  - Long answers are split; say "more" for the rest.
  - Shift-click an item into the box and ask "is this good?"
- **Goals**: "my goal is more damage" (or die less, tank better, level faster, gear up). It tracks your progress and reports every 5 fights. "how is my goal" checks it any time.
- **It speaks up on its own**, only out of combat and never repeating itself:
  - after you die: what killed you and what to do
  - cooldowns you didn't use
  - too much idle time
  - new personal bests
  - level-ups: talents and training
  - new upgrades in your bags
  - gear below 20% durability
  - Turn this off in Settings, or say "be quiet" (and "speak up" to turn it back on).
- It understands more questions, for example "what should I do", "how do I handle multiple mobs", and "is X good" for a spell you haven't learned yet.
- `/fc ask` goes through the same agent.

The agent can't press buttons or play for you. The game blocks addons from casting or moving, and automation is against the rules. It watches, explains and suggests.

## 0.10.0: every spec covered
- **All 27 specs now have a guide.**
  - The 8 Forever guides you pasted are unchanged: Feral Bear and Cat, Balance, the three Hunter specs, Protection Paladin and Protection Warrior.
  - The other 19 specs use **general Classic-era advice**, and the coach always says so. Forever changes some spells and talents, so a pasted Forever guide for a spec will replace its general one.
  - Characters with no talents yet (levels 1-9) get a class starter guide.
- Every spec now gets the full set of help: live hints (cooldowns ready, damage-over-time spells missing, buffs missing, low health or mana) plus the "what to press", "before you pull", AoE and emergency answers. Hints only ever name spells you know.
- **Ask about any spec**, not just your own:
  - "how do I play frost mage"
  - "tell me about ret paladin"
  - "explain resto shaman"
  - "what about fire"
  - "what spec should I play"
  - "which spec is best for a warlock"
  - It also understands short names like bm, mm, sv, ret, prot, disc, ele, enh, resto, aff, demo, destro, sub and boomkin. If a name fits two classes (for example "holy"), it asks which one.
- Consumable and profession advice is now available for every class.

## 0.11.0: smarter gear advice
- **Item tooltips** get a ForeverCoach line when you hover any gear: Upgrade +X% for your slot, About the same, Not an upgrade, Can't use, or Can't score (hidden stats). Turn it off in Settings.
- **Loot rolls**: the coach tells you Need or Greed for each roll.
- **Quest rewards**: when you hand in a quest with a choice, the coach says which reward to take. If none are upgrades, it names the one that sells for the most.
- **Smarter scoring**:
  - Hit cap aware: Hit past the 8% cap isn't counted for melee and ranged (except when dual wielding).
  - A two-hander is compared with your main hand and off-hand combined.
  - Dual wielders compare a new one-hander with their weaker weapon.
  - Off-hands, shields, held items, ranged weapons, wands and trinkets are now scored. Ranged weapon DPS matters most for Hunters, and wands matter while leveling casters.
  - Lighter armor than you can wear is still suggested if it's clearly better. Heavier armor than you can wear is marked "Can't use".
- **Gear tab** additions: your hit vs the cap, your weakest slots, items worth a look, and items that are probably safe to sell.
- **Ask the coach**: "what can I sell", "what should I upgrade first", "need or greed", "which quest reward". Shift-click an item and ask "is this good?" to get a verdict.
- It never rolls, picks or equips for you. It only gives advice.

## 0.12.0: better combat log
- **Three views** (buttons at the top of the log):
  - **Live**: what's happening as it happens.
  - **Breakdown**: damage by ability as bars, with % of total, crit % and casts, plus healing and what hurt you. It updates live during a fight.
  - **Death**: the last ~12 seconds before you died, what hit you last, and coach advice (for example "you didn't use Barkskin", "3 big hits in a row").
- **< and > buttons** step back through your last 5 fights.
- **Live view improvements**:
  - spell icons next to each line
  - timestamps to a tenth of a second
  - crits highlighted
  - **BIG HIT** on anything over 20% of your health
  - health warnings at 75/50/25/10%
  - "Idle for 4.2s" markers when you stopped casting
  - a "Top damage" line and the coach's main note at the end of each fight
- **Works on clients that hide the full combat log**: it now shows the damage you take, your dodges, parries and misses, heals on you, and damage on your target when you're solo. Deaths are now counted on these clients too.
- **Easier to use**:
  - resize the log by dragging its bottom-right corner (size and position are saved)
  - a "Jump to end" button appears when you've scrolled up
  - `/fc log death` and `/fc log breakdown` open those views directly
- The coach agent tells you what killed you after a death, and "why did I die" uses the recap.

## 0.13.0: smarter live hints
- **One hint at a time.** Each second the most important hint wins. Tips are spaced out (about 4s apart, 2s for keep-up hints) and urgent warnings always get through, so the banner no longer floods.
- **New situations it spots:**
  - **Interrupts**: the target is casting, and you're told which interrupt or stun to use (Kick, Pummel, Shield Bash, Earth Shock, Counterspell, Bash, Hammer of Justice...).
  - **Health dropping fast** (30%+ in 3 seconds): it names your best defensive.
  - **Execute range**: under 20%, finish with Execute, Hammer of Wrath, Shadowburn, or Ferocious Bite/Eviscerate at 3+ combo points.
  - **Reactive abilities**: Overpower, Revenge, Riposte, Counterattack, Mongoose Bite.
  - **Clearcasting** procs.
  - **Threat** in groups: damage dealers and healers are warned at 90% threat (with Feign Death, Fade, Vanish or Cower if you have them), and tanks are told to taunt when the target attacks a party member.
- **Smarter about when to stay quiet:**
  - no "apply your damage over time" nag on a target that's about to die
  - no hint for a spell you pressed a moment ago
  - hints you keep ignoring come back three times less often
- On clients that hide cooldowns during combat, safety hints still fire and say "(if it's ready)".
- **Banner**:
  - a timer bar along the bottom
  - urgent hints stay 4s, keep-up 5s, tips 6s, then fade out
  - `/fc hints move` lets you drag it anywhere (right-click to lock)
- **Control**:
  - `/fc hints all | important | urgent` (or the button in Settings) sets how much you see
  - `/fc hints mute` silences the last hint, and `/fc hints unmute` brings all hints back
  - `/fc hints sound on` plays a warning sound for urgent hints
  - `/fc hints stats` shows which hints you act on
- **Ask the coach**: "mute that", "stop telling me about Lacerate", "too many hints", "how am I doing with hints", "unmute hints".
