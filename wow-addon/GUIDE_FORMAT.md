# Quest guide format

Import in game: Guides window > "Import a guide...", paste the text, name it, Import, then Start.

One step per line. Lines starting with `#` are comments.

```
accept Quest Name | Zone 45.3 62.1 | NPC Name
do     Quest Name | Zone 47.0 60.5
turnin Quest Name | Zone 45.3 62.1 | NPC Name
goto   Zone 30 40 | Note shown as the step name
```

- Coordinates are map percentages (0-100) as shown on the world map.
- Leave the zone out to reuse the previous step's zone: `do Quest Name | 47 60`.
- `accept` finishes when the quest is in your log, `do` when its objectives are
  complete, `turnin` when it leaves your log. `goto` finishes when you arrive.
- The NPC name (optional) shows as a hint on accept and turn-in steps.

This repo ships no quest data. Leveling paths (which zone at which level) are built in.
