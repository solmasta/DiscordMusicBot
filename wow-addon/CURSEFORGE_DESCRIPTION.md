# QUESTright (beta)

A Zygor-style questing helper for **WoW Forever**. A rotating arrow and plain-language steps tell you where to go, what to do, who to talk to and what comes next, ordered from your quest log and where you're standing. It works on its own: no other addon needed.

**Two ways to quest: you choose**
- **Solo questing:** your own route at your own pace. Your party's guides are ignored (you can still group up).
- **Co-op questing:** quest together with your party. One team leader shares their guide and everyone with QUESTright follows the same steps, with the leader's quests shared and everyone's progress shown.

QUESTright asks once per character ("How will you quest?"). The guide's **Solo / Co-op** button shows which you're in. Switch any time there, in the area picker, in Settings or with `/fq mode solo|coop`.

**Built-in guides**
- **133 guides:** Alliance and Horde zones, WoW Forever's own zones (Riverglades, Zephras Isle, Shen'dralas, Mount Hyjal), the six cities and 26 dungeons. Find them under Guides, with a faction filter
- **They cover the questing, not just the pick-ups.** Each guide is planned as one walk: pick up everything you can at a quest giver, do the nearest objectives, and hand in several quests at once, with as little walking back as possible
- **Each step says what to do and where:** what the quest asks, who to talk to and who to hand it in to. For WoW Forever's own quests you also get place names, coordinates and elites nearby, where known
- **Your place is saved.** Log out or `/reload` and the guide carries on at the step you were on, for each character. If an update corrects your guide, it restarts with the fixes and leaves out what you've done or skipped
- **Quest chains stay in order,** including chains where every part has the same name
- **Full quest log?** The guide does your next hand-in before sending you to another pick-up
- Leveling paths for Alliance and Horde (1-60), and you can import your own quest guides
- **Choose area:** pick a zone and the route starts there (hub, then quests for your level)
- **Dungeons window:** Forever's new dungeons and the classic ones, with levels, quest lists (marked Unverified where not confirmed), info and entrance waypoints where known

**Only quests you can pick up**
- A quest that needs another one done first or a higher level stays out of your route until it unlocks, then joins it ("Now offered to you: ...")
- Quests for the other faction, another class or a profession you don't have are left out, and so are quests you've finished or ruled out by choosing a different one
- What a quest giver actually offers always wins: if an NPC doesn't have a quest the data expected, the guide simply moves on
- **Group and dungeon quests are your choice:** turn on "Include group quests (elite)" and "Include dungeon quests" in Settings, or use `/fq group` and `/fq dungeons`. Both are off by default. Picking a dungeon in Guides > Dungeons always plans its quests. Raid quests are never suggested
- No suggestions for quests more than 1 level above you (or 2-4, with a warning, if you want)

**Arrow and guide window**
- **Objective spots:** the arrow leads to the nearest place to find the mobs, objects or drops you still need, then on to the next spot. Where the exact spot isn't known, it follows the game's own quest marker; if there isn't one, it points to the quest giver and the step says so
- At the quest giver the arrow stops spinning and tells you who to talk to. Once you've been there, it uses the exact spot where you really talked to them
- Text under the arrow: Off, Short (what's left to do, who to talk to) or Full, with adjustable size, step name and distance
- **Click a quest in your quest log** to go to it
- The guide window shows what's Coming up. Resize it (0.4x-2x, plus width) or make it see-through
- Flight plans from the flight paths you've discovered, including flights to and from Forever's own areas
- Route pins on the world map, and `/way x y` waypoints. The arrow can learn ground you have travelled, to go round mountains and water

**Co-op details**
- Your party is your team. Whoever shares their guide leads; followers see the leader's whole route and exact step
- **Share my guide** posts it in party chat so friends can Join with one click. **Test connection** checks who can be reached. Level ranges are shown
- See everyone's progress in the guide; the leader sees who the team is waiting for
- Share quests in one click from the guide window (Shift-click to pick any quest)
- For the best results, everyone in the party should have the latest version

**Handy extras**
- **Clean up log:** when your log holds quests you don't need (gray quests that give little or no XP, failed quests, and in solo questing group and dungeon quests), the guide shows a Clean up log button. Tick what to drop and abandon them in one go. Show all my quests + Select all lets you abandon your whole log. Also in Settings, or `/fq cleanup`
- **Quest item button** for the step's quest item
- **Auto accept / turn in** (optional, off by default). Hold Shift to do it yourself. It only hands in quests from your log and never picks a reward for you
- **Key bindings:** next / previous step, show the guide, use quest item
- Trainer, repair and full-bag reminders
- **Session summary:** what you got done, with `/fq summary`

**Useful commands**
- `/fq`: open the guide
- `/fq guides`: built-in guides, leveling paths and imported guides
- `/fq pick`: choose a zone
- `/fq team`: co-op window
- `/fq options`: settings
- `/fq why`: where the current step's location came from (handy for bug reports)

**Beta notes:** QUESTright is still in beta. Most testing so far has been in a simulated game, so expect some rough edges. Some positions come from community data and may be a little off. Guides also start on game clients that aren't in English, with quest and zone names shown in English; this has had the least testing. Please report Lua errors (first line of the message) and anything that points the wrong way, with your zone, level and what the arrow showed.

**Install:** extract the `QUESTright` folder into your AddOns folder and restart the game (or `/reload` if you're updating). Type `/fq` or click the minimap button. Questie is optional; if it's installed, its data is also used.

**License:** GPL-3.0 (free and open source).

**Credits:** quest data derived from QuestieDB/Questie (GPL-3). Quest facts for Forever-only content (givers, levels, minimum levels, quest chains, objective places) from bindonforever.com and wowforeveraddon.com, with thanks. Routes are QUESTright's own ordering.
