# QUESTright (beta)

A questing helper for **WoW Forever** (Interface 16001; also lists Classic-era/TBC/WotLK TOC numbers).
Install: copy the `QUESTright` folder into `World of Warcraft/_classic_*/Interface/AddOns/` and `/reload`.
Open it with the minimap button or `/fq`.

## What it does
- **Arrow + step-by-step guide.** A rotating arrow and plain-language steps: where to go, what to do, when to turn in, what's next. One guide panel.
- **Quest order from your log and your location.** Pickups next to you first, then objectives and turn-ins in the shortest order. Quests more than 1 level above you are not suggested (and flagged in your log).
- **Choose an area (optional).** Pick a zone for your level to get its quest-hub waypoint. QUESTright only plans quests you have picked up; suggesting new pickups is an optional setting (off by default). Zones only change when you pick them; leveling-path guides suggest the next zone instead of switching (optional auto-switch in Settings).
- **Learns as you play.** Remembers quest givers, turn-ins and objective spots from your quest log, per objective.
- **Go to anywhere.** `/way x y`, map pins, tracked quests, saved waypoints and flight paths.
- **Flight plans.** Uses flight paths you have discovered and the connections you've seen at flight masters (open each master once).
- **Leveling paths** for Alliance and Horde 1-60 (order from community Forever guides); **importable quest guides** (see `GUIDE_FORMAT.md`).
- **Optional dungeons.** Forever's nine new dungeons with levels, directions, entrance waypoint where guides publish one, and their quests (needs Questie data or quests you've learned).
- **Map pins** for your route on the world map.
- **Objective spots.** On "do" steps the arrow points at the nearest spot (from the quest data) for an objective you haven't finished, and moves on once you've been there. Click a quest in the quest log (or `/fq point <quest>`) to go to it. `/fq summary` sums up the session. `tools/stress/guide_extras_test.py` tests these, and `tools/stress/forever_zone_test.py` checks that the Forever-only zones' routes start with their real map numbers, and `tools/stress/flight_cross_test.py` checks flights from Forever areas the game puts on their own continent.
- **Questing helpers.** Team progress and "waiting for" in the guide, auto-share of the team leader's quests, a quest item button, optional auto accept / turn in (Shift skips), key bindings, and trainer / repair / full-bag reminders.
- **Arrow steers round obstacles** along ground you have travelled before (the game gives addons no terrain data).
- **Questie integration (optional).** If Questie + QuestieDB are installed, their data is read at runtime. Nothing from Questie is bundled.

## Known limits (beta)
- Written without access to a game client: expect bugs. Please report any Lua error (the first line) with your client version.
- Dungeon entrance coordinates come from community guides and may be a little off; four dungeons have no published entrance yet.
- Level ranges, hubs and route order are approximations from community guides; zones above 30 were barely tested at the time.
- Flight times are straight-line estimates.

## Slash commands
`/fq` guide - `/fq options` settings - `/fq area` choose area - `/fq flight` flight paths known - `/fq questie` data status - `/way x y` waypoint.

## License

QUESTright is free software, licensed under the GNU General Public License v3 (see `QUESTright/LICENSE.md`).

## Quest data and credits

QUESTright includes its own quest data for WoW Forever (`QUESTrightData.lua`), so Questie is not required. It is derived from [QuestieDB](https://github.com/Questie/QuestieDB) and [Questie](https://github.com/Questie/Questie) and their many contributors, used under the GPL v3. `tools/build_data.py` regenerates it, including which quests must be turned in before another is offered. Quests that are new in Forever and not in that data are not included; QUESTright still learns them from your quest log as you play.

Quest givers for the Forever-only zones (Zephras Isle, Riverglades, Shen'dralas, Mount Hyjal) were compiled by hand from public community guides ([wowforeveraddon.com](https://www.wowforeveraddon.com/), [bindonforever.com](https://bindonforever.com/)) as facts only (quest name, level, giver, position). They are unverified and may be off by a little. `tools/build_zones.py` regenerates `QUESTrightZones.lua`.

Which of those quests you can pick up (minimum level, faction, and the quests to complete first) comes from [bindonforever.com](https://bindonforever.com/)'s quest pages, with thanks: facts only (quest number, name, level, minimum level, faction, prerequisite quest numbers, quest giver). `tools/fetch_forever.py` reads them (one page a second, as its robots.txt allows) and `tools/build_forever.py` writes `QUESTrightForever.lua`. Routes only show pickups you can take now; the rest join the route when they unlock.

**Pickup routes:** for the Forever-only zones, QUESTright ships its own pickup routes (Guides window, marked "pickups"). They are our own ordering, built by `tools/build_routes.py` from the giver positions above: givers grouped by level, then nearest-first. No guide's own route or text is copied. Credit for the underlying giver facts goes to wowforeveraddon.com and bindonforever.com (and wow-pro.com, polestar.guide and wowhandbook.com, whose pages were checked for hub names).

**Routes for every zone:** the Guides window now has a pickup route for each zone and faction (74 in total), built by `tools/build_routes.py` from the quest data above (QuestieDB-derived data for the standard zones). They list where to pick up each quest, in level order and nearest-first. City routes (Stormwind, Orgrimmar, Ironforge, Thunder Bluff, Darnassus, Undercity) and dungeon routes (givers for each dungeon's quests, where a giver position is known) are included too.

**Team up:** your party is your team. Invite people the normal way; everyone in the party with QUESTright automatically follows the party leader's area and guide, and switches when the leader does (no addon invites, no pop-ups). Picking your own area or guide only stops you following (you stay in the party); Team up > Follow leader puts you back in step. It uses hidden addon messages to the party (and hidden whispers to party members, for servers that don't pass party messages on), and only the leader's messages are followed. **Share my guide** posts a normal party-chat line that always gets through; party members with QUESTright get a Join pop-up (or follow straight away if it came from the leader). **Test connection** shows which route reaches each member, and **Log** (`/fq team log`) lists every Team up message sent and received, to copy. `tools/stress/team_test.py` tests it with three simulated players, and `tools/stress/team_return_test.py` tests logging out and back in at different times. The window lists the whole party with the leader marked; the leader can hand the lead to anyone with QUESTright (Make leader, or `/fq team lead <name>`), tested by `tools/stress/team_lead_test.py`. `tools/stress/team_share_test.py` simulates servers that block hidden messages, `tools/stress/team_mirror_test.py` checks that followers see the leader's exact route and step, `tools/stress/char_test.py` checks that each character keeps its own progress, `tools/stress/arrow_test.py` checks the arrow's direction and distance, and `tools/stress/surname_test.py` checks WoW Forever's "First Surname" names.

**Questing helpers:** the guide shows each party member's progress on the current quest and, for the team leader, who the team is waiting for; the team leader's accepted quests are auto-shared; a quest item button (bag scan for usable quest items matching the step's objectives); optional auto accept / turn in (route quests and the team leader's shares only; Shift skips; never chooses a reward); key bindings in `Bindings.xml`; and trainer / repair / full-bag reminders. `tools/stress/helpers_test.py` tests them.

**Stress test:** `python3 tools/stress/stress.py` (needs `pip install lupa`) runs the addon in a fake WoW client: six characters (both factions, levels 1-60, old and new quest-log APIs, fresh, old and damaged saved data) go through login, every slash command with odd arguments, every button, hundreds of quest accept/progress/turn-in cycles, zone changes and level-ups. It reports Lua errors and slow updates. It catches crashes in the addon's own logic; it is not the real game, so in-game testing is still needed.
