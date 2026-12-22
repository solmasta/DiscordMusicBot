# QUESTright (beta)

A Zygor-style questing helper for **WoW Forever**. A rotating arrow and plain-language steps tell you where to go, what to do, when to turn in and what comes next, with your quests ordered from your quest log and where you are standing.

**Two ways to quest: you choose**
- **Solo questing:** your own route at your own pace. Your party's guides are ignored (you can still group up).
- **Co-op questing:** quest together with your party. One team leader shares their guide and everyone with QUESTright follows the same steps. The leader's quests are shared, and you see each other's progress.

QUESTright asks once per character ("How will you quest?"). The guide's **Solo / Co-op** button shows which you're in. Switch any time there, in the area picker, in Settings or with `/fq mode solo|coop`.

**Only quests you can pick up**
- Routes only list quests that are offered to you right now. A quest that needs another one done first, a higher level or the other faction stays out of your route until it unlocks, then joins it ("Now offered to you: ...")
- Includes the minimum levels, factions and quest chains for WoW Forever's own zones (Riverglades, Zephras Isle, Shen'dralas, Mount Hyjal)
- Knows which quests you have already finished and leaves them out
- What a quest giver actually offers always wins: if an NPC doesn't have a quest the data expected, the guide simply moves on
- **Group and dungeon quests are your choice:** Settings > Include group quests (elite) and Include dungeon quests (or /fq group, /fq dungeons). Off by default; when on, the guide marks them "bring help". Picking a dungeon in Guides > Dungeons always plans its quests. Raid quests are never suggested

**Guide and arrow**
- Arrow + step-by-step guide with Coming up; the guide window can be resized (0.4x-2x, plus width) and made see-through
- At the quest giver the arrow stops spinning and says "You're here: talk to <NPC>"; it uses the exact spot where you really talked to an NPC once you've been there
- Text under the arrow: Off, Short (what's left to do, who to talk to) or Full; adjustable text size, name and distance
- **Objective spots:** on "do" steps the arrow leads to the nearest place to find the mobs, objects or drops you still need, then on to the next spot
- **Click a quest in your quest log** to go to it
- Flight plans from the flight paths you've discovered, including flights to and from Forever's own areas
- Route pins on the world map; the arrow can learn ground you have travelled to go round mountains and water

**Routes and guides**
- **Choose area:** pick a zone and the route starts there (hub, then quest pickups for your level). Your quest log joins in once you are in the area
- **Zone guides:** 133 built-in guides for every zone, the six cities and the dungeons, listed under Guides with faction filter and paging. Each one takes you through the questing like a player would: at every quest giver you pick up everything you can take there (follow-ups included, right after the turn-in that unlocks them), then the nearest objective or turn-in next, so you don't walk back for quests you could have taken the first time. Each step tells you what to do and where: the quest's own task and who to hand it in to, and for WoW Forever's new quests the place names, coordinates and elites nearby. Quests for other classes, or for professions you don't have, are left out. Where the exact spot isn't known, the arrow follows the game's own quest marker
- Leveling paths for Alliance and Horde (1-60); importable quest guides
- No suggestions for quests more than 1 level above you (or 2-4, with a warning, if you want)
- Dungeons window: Forever's new dungeons and the classic dungeons, with levels, quest lists (marked Unverified where not confirmed), info and entrance waypoints

**Co-op details**
- Your party is your team. Whoever shares their guide leads; followers see the leader's exact route and step
- **Share my guide** posts it in party chat so friends can Join with one click; **Test connection** checks who can be reached; level ranges are shown
- Team progress in the guide, and the leader sees who the team is waiting for
- Share quests in one click from the guide window (Shift-click to pick any quest)

**Handy extras**
- **Clean up log:** when your log holds quests you don't need (gray quests that give little or no XP, failed quests, and in solo questing group quests), the guide shows a Clean up log button. Tick what to drop and abandon them in one go. Show all my quests + Select all lets you abandon your whole log. Also in Settings, or /fq cleanup [all]
- **Quest item button** for the step's quest item
- **Auto accept / turn in** (optional; hold Shift to do it yourself; never picks a reward for you)
- **Key bindings:** next / previous step, show the guide, use quest item
- Trainer, repair and full-bag reminders; **/fq summary** shows what you got done this session
- Built-in quest data (givers, turn-ins, locations), so no other addon is needed. Questie is optional; if installed, its data is also used

**Beta notes:** this is an early test version and has had little in-game testing. Please report Lua errors (first line of the message) and anything that points the wrong way, with your zone, level and what the arrow showed.

**Install:** extract the `QUESTright` folder into your AddOns folder and restart the game (or `/reload` if you're updating). Type `/fq`.

**License:** GPL-3.0 (free and open source).

**Credits:** quest data derived from QuestieDB/Questie (GPL-3). Quest facts for Forever-only content (givers, levels, minimum levels, quest chains, objective places) from bindonforever.com and wowforeveraddon.com, with thanks. Routes are QUESTright's own ordering.
