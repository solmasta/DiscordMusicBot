# ForeverCoach companion (optional AI coach) - free

The addon already coaches you for free with no setup (the Coach, Gear and Build tabs). This companion adds AI-written advice and lets you ask questions with `/fc ask`.
WoW addons cannot use the internet, so this small program is the bridge: it reads the addon's saved data, asks an AI, and writes `Advice.lua` into the addon folder. In game, type `/reload` and open the Coach tab.

## Free setup (runs on your own PC, no account, no key)
1. Install Python 3 (nothing else to install for the companion).
2. Install Ollama from ollama.com and download a model once, for example:
   `ollama pull llama3.1` (about 5 GB, needs roughly 8 GB of RAM). On a weaker PC try a smaller one, such as `ollama pull llama3.2:3b`, and add `--model llama3.2:3b` below.
3. In game: fight a few enemies, then `/reload` so the addon saves its data.
4. Run the companion, pointing at your game folder (the one that contains `Interface` and `WTF`):

```
python forevercoach.py --wow "C:\Games\ForeverWoW"
```

Add `--watch` to keep it running and re-coach whenever you `/reload` after new fights. Nothing leaves your PC.

Small local models are less sharp than big paid ones. The companion throws away anything it can't verify (spells not in your spellbook, unknown stats, answers to questions you didn't ask), but treat the advice as a second opinion, not gospel.

## Other free options
- **LM Studio** (free, local): start its local server, then `--backend openai` (default address `http://localhost:1234/v1`).
- **Hosted services with a free tier** (for example Groq, OpenRouter or Google AI Studio's OpenAI-compatible endpoint): create a free key on their site, set `FC_API_KEY=your-key`, and run with `--backend openai --base-url <their OpenAI-compatible URL> --model <model name>`. Check their documentation for the current address, model names and free limits, because these change. Your fight data is sent to that service.
- **Claude (paid)**: set `ANTHROPIC_API_KEY` and it is used automatically, or pass `--backend anthropic`.

With no key set, the companion uses the free local Ollama backend.

## Ask the AI a question
In game: `/fc ask Should I use Rip on adds?` then `/reload`, run the companion, `/reload` again. The answer appears on the Coach tab under "Your questions to the AI coach". Up to 5 questions are kept.

## What it sends
Your class, spec, level, spellbook, talents, equipped gear and bag items with stats, your recent fight summaries (casts, damage, healing, deaths, top damage sources), the addon's built-in guide for your spec, and any questions you asked. It does not send your character name, account or chat. To see exactly what would be sent, run with `--dry-run`: it prints the request and sends nothing.

## Options
- `--backend ollama|openai|anthropic`
- `--model NAME` and `--base-url URL`
- `--watch` keep running
- `--force` run even if nothing changed
- `--dry-run` print the request, send nothing
