# Forever Questing

Waypoint addon for questing on Classic-style WoW clients. Copy `ForeverQuesting/`
into `World of Warcraft/_<client>_/Interface/AddOns/` and `/reload`.

Draggable on-screen arrow (turns to point at the target) and a compass bar with a target mark (`/fq style`) with distance, quest stops (pickup, objective, turn-in) with an optimizer (`/fq plan`) that orders them for the shortest trip, honouring quest order, (removed when
the quest is completed or abandoned), and ordered custom routes that auto-advance
on arrival. Type `/fq` in game for commands.

The addon learns from your quest log and quest dialogs (giver, turn-in, objective hotspots) and `/fq plan` uses it. Untested in-game: please report API errors for your client version.

## Questie integration

If [Questie](https://github.com/Questie/Questie) and its QuestieDB addon are installed, Forever Questing reads
Questie's quest database at runtime for pickup NPCs and spots, objective locations, turn-in NPCs and
objective text. No Questie data is copied into this addon. Check with `/fq questie`; toggle in Settings.
