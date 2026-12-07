# Forever Questing

Waypoint addon for questing on Classic-style WoW clients. Copy `ForeverQuesting/`
into `World of Warcraft/_<client>_/Interface/AddOns/` and `/reload`.

Draggable on-screen arrow (turns to point at the target) with distance, quest stops (pickup, objective, turn-in) with an optimizer (`/fq plan`) that orders them for the shortest trip, honouring quest order, (removed when
the quest is completed or abandoned), and ordered custom routes that auto-advance
on arrival. Type `/fq` in game for commands.

The addon learns from your quest log and quest dialogs (giver, turn-in, objective hotspots) and `/fq plan` uses it. Untested in-game: please report API errors for your client version.

## Flight paths

On long trips the HUD shows a numbered flight plan from the flight paths your character has discovered (remembered whenever the game lets the addon read them, e.g. when you open a flight master map): walk to the flight master, fly to the landing point, then walk to the destination. The arrow and compass bar point at each leg in turn. Turn off in Settings. `/fq flight` shows how many flight paths are known.

## Questie integration

If [Questie](https://github.com/Questie/Questie) and its QuestieDB addon are installed, Forever Questing reads
Questie's quest database at runtime for pickup NPCs and spots, objective locations, turn-in NPCs and
objective text. No Questie data is copied into this addon. Check with `/fq questie`; toggle in Settings.

## Optional dungeons

Guides window > "Dungeons...": Forever's new dungeons (Hall of Thanes, Ruins of Lordaeron, Excavation Site, City of Dalaran, The Drowned City, Krol'dok Stronghold, Alcaz Prison, Blackmaw Hold, Shaper's Terrace) with level ranges and where to find them. Entrance coordinates are not bundled; "Info" prints the details; "Quests" plans that dungeon's quests (Questie or quests you learned there); "Map" opens the game's own map of it. The panel also shows your live position.

## Map markers and going round obstacles

- Open the world map (or a dungeon map) and your route steps on that map show as numbered pins (yellow pickup, blue objective, green turn-in; the current step is larger).
- The game gives addons no terrain data, so the arrow cannot know where mountains or water are. Instead the addon remembers the ground you have actually travelled (account-wide). When the straight line is a big detour compared with a trail you've walked, the arrow follows the trail. Where you have not been, it points straight. Toggle in Settings.

Dungeon maps: the game has no maps for Forever's new dungeons. The free community addon "Forever Dungeon Atlas" (CurseForge, GPL-3) has maps for Hall of Thanes, Ruins of Lordaeron, City of Dalaran, Excavation Site and The Drowned City, but not yet Krol'dok Stronghold, Alcaz Prison, Blackmaw Hold or Shaper's Terrace. ForeverQuesting does not bundle its maps; the Map button points you to it.

Dungeon entrances: "Go" in the Dungeons list puts the arrow on the entrance where guides publish coordinates (Hall of Thanes, Ruins of Lordaeron, City of Dalaran, The Drowned City). Excavation Site has only a description; Krol'dok Stronghold, Alcaz Prison, Blackmaw Hold and Shaper's Terrace have no published entrance yet. Coordinates come from community guides and may be a little off.
