# ForeverCoach companion (optional AI coach)

The addon works without this. The companion adds AI-written advice on top.
WoW addons cannot use the internet, so this small program is the bridge: it reads the addon's saved data, asks Claude, and writes `Advice.lua` into the addon folder. In game, type `/reload` and open the Coach tab.

## Setup
1. Install Python 3 (no extra packages needed).
2. Get an Anthropic API key and set it: `ANTHROPIC_API_KEY=your-key` (Windows: `setx ANTHROPIC_API_KEY "your-key"`, then open a new terminal).
3. In game: fight a few enemies, then `/reload` so the addon saves its data.
4. Run it, pointing at your game folder (the one that contains `Interface` and `WTF`):

```
python forevercoach.py --wow "C:\Games\ForeverWoW"
```

Add `--watch` to keep it running and re-coach whenever you `/reload` after new fights.

## Ask the AI a question
In game: `/fc ask Should I use Rip on adds?` then `/reload`, run the companion, `/reload` again. The answer appears on the Coach tab under "Your questions to the AI coach". Up to 5 questions are kept.

## What it sends
Your class, spec, level, spellbook, talents, equipped gear and bag items with stats, your recent fight summaries (casts, damage, healing, deaths, top damage sources), the addon's built-in guide for your spec, and any questions you asked. It does not send your character name, account or chat. To see exactly what would be sent, run with `--dry-run`: it prints the request and sends nothing (no key needed).

## Options
- `--force` run even if nothing changed
- `--model NAME` pick a Claude model (or set `FC_MODEL`)
- `--dry-run` print the request, send nothing

## What it checks
It drops spell names the AI invented (anything not in your spellbook), ignores stat weights for unknown stats, and only keeps answers to questions you actually asked. It retries once if the reply is not valid JSON.
