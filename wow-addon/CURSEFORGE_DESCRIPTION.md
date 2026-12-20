# QUESTright (beta)

A Zygor-style questing helper for **WoW Forever**. A rotating arrow and plain-language steps tell you where to go, what to do, when to turn in and what comes next, with your quests ordered from your quest log and where you are standing.

**Features**
- Arrow + step-by-step guide, minimap button, full settings panel; the guide window can be resized (0.4x-2x, plus width) and made see-through
- Quest order built from your quest log and location; nearby pickups first
- **Choose area:** pick a zone and the route starts there (hub, then quest pickups for your level). Your quest log joins in once you are in the area
- Knows which quests you have already finished and leaves them out of suggestions and guides
- Built-in quest data (givers, turn-ins, locations), so no other addon is needed
- **Pickup routes:** 133 built-in guides for every zone, the six cities and the dungeons, listed under Guides with faction filter and paging
- Leveling paths for Alliance and Horde (1-60); importable quest guides
- No suggestions for quests more than 1 level above you
- Share quests with your party: a Share quest button on the guide window shares the quest you're on in one click (Shift-click to pick any quest from your log)
- **Team up:** your party is your team: everyone in it with QUESTright follows the party leader's area and guide automatically. followers see the leader's exact route and step, whoever shares their guide leads the team, level ranges are shown, **Share my guide** posts it in party chat so friends can Join with one click, and **Test connection** checks who can be reached
- **Team progress:** the guide shows how far each party member is with the current quest, and the team leader sees who the team is waiting for. The leader's accepted quests are shared with the party automatically
- **Quest item button** for the step's quest item, **auto accept / turn in** (optional; Shift skips; never picks a reward for you), **key bindings** (next / previous step, show the guide, use quest item), and trainer / repair / full-bag reminders
- **Objective spots:** on "do" steps the arrow leads to the nearest place to find the mobs, objects or drops you still need, then on to the next spot
- **Click a quest in your quest log** to go to it; **/fq summary** shows what you got done this session
- Flight plans from the flight paths you've discovered
- Dungeons window: Forever's new dungeons and the classic dungeons, with levels, quest lists (marked Unverified where not confirmed), info and entrance waypoints
- Route pins on the world map; arrow learns ground you have travelled to go round mountains and water
- Questie is optional; if installed, its data is also used

**Beta notes:** this is an early test version and has had little in-game testing. Please report Lua errors (first line of the message) and anything that points the wrong way, with your zone, level and what the arrow showed.

**Install:** extract the `QUESTright` folder into your AddOns folder and `/reload`. Type `/fq`.

**License:** GPL-3.0 (free and open source).

**Credits:** quest data derived from QuestieDB/Questie (GPL-3). Quest facts for Forever-only content (givers, levels, prerequisites) from wowforeveraddon.com and bindonforever.com. Routes are QUESTright's own ordering.
