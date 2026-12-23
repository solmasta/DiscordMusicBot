# Changelog

## 0.9.82-beta

**Dead ends**
- **All guides are rebuilt from corrected quest data.** The old guides held about 750 quests that aren't in the game (or not yet) and 175 holiday quests. Those are gone.
- **Steps that were missing are in.** Around 1,000 quests went straight from pick-up to hand-in without saying what to do. They now have their "do" step, with the place.
- **Fixed: "go and talk to X" quests got stuck.** The game never marks them complete, so the guide waited forever. They now count as ready to hand in.
- **Dungeon entrances corrected.** The Stockade and Ruins of Lordaeron pointed to the wrong place, and nine dungeons had no entrance at all.
- Steps say when something is inside a dungeon, who drops it, or who sells it.
- More of WoW Forever's own quests with elite targets are marked as group quests. Quests for one race only show for that race. Battleground quests stay out of the guides.
- Zone guides are planned for solo play first, with less walking back and forth. Group, class and dungeon quests are fitted in where they cost the least extra walking.

**Arrow**
- **The arrow stays with you while you work a camp.** It used to jump to another spot the moment you arrived. It now moves on when you've left, or after a minute and a half without progress.
- On the way it keeps to one spot instead of switching between two.
- Fixed: it could keep pointing at a mob you'd finished when its name was part of another one (Plaguehound and Plaguehound Runt).
- The places listed in the text are now the same spots the arrow uses.

**Co-op**
- **The guide waits for your party.** A step moves on when everyone who is with you and can do it has done it. Before, it moved on as soon as the leader was done. Nobody is waited for when they're offline, far away, on their own route or stuck, and Skip always goes on. You can switch it off: Settings > Wait for my party.
- **Everyone's arrow is useful to them.** Done before your partner? It leads you to them and shows what they still need. Missing the quest? It takes you to the quest giver first, if that's close.
- Fixed: with different versions in one party, followers lost the leader's route every 30 seconds.
- Fixed: a leader who updated in the middle of a guide could send followers the wrong steps.
- Everyone in the party should update.

If you're in the middle of a guide, it restarts with the corrections. Quests you've done or skipped stay out.

## 0.9.81-beta

- **Fixed: the guide text and the arrow could give different directions.** The text measured to a different place than the arrow. The arrow, the distance line, the text and your route now all use the same spot and show the same number.
- **Fixed: quests that share a name, in routes made from your quest log.** On part 3 of a chain like Study of the Elements: Rock, spots you learned on part 1 were still used, which gave wrong directions and a wrong route order. Spots are now kept for each part.
- **Party: everyone goes to the same place.** While you follow the leader, your arrow leads to the leader's spot and says so. Before, each player's arrow went to the spot nearest to them, or even to another part's enemies.
- **Party: the team line is about the same quest.** Someone who had handed in part 1 could show as "turned in" for part 3. It now goes by the exact quest, and says when a teammate is on an earlier or later part.
- The guide shows the level warning and the quest text once instead of twice.
- Everyone in the party should update: players on an older version can't say which part of a chain they're on.

## 0.9.80-beta

A full check of the addon for the public release. Everything below was found and fixed in that check.

- **Your guide carries on after you log out or /reload**, on the step you were on. Before, you lost your place. When an update changes the guides, the one you're on restarts with the corrections; quests you've done or skipped stay out.
- **Fixed: quest chains where every part has the same name** (The People's Militia, Bloodmaster's Ring and over 400 more names). Handing in the first part counted as finishing them all, so the later parts dropped out of your guide. Each part now counts by itself, with its own text and objective spots.
- **Fixed: loading screens could skip steps.** Your quest log is empty for a moment then, and the guide took that as quests handed in.
- **Fixed: a quest log with closed-up headings** hid those quests from the guide.
- **Full quest log:** when your log is full, the guide does your next hand-in first instead of sending you to a quest you can't take. Guides also keep a slot free where they can.
- Quests ruled out by another one you chose, and the other faction's version of a quest, no longer show up as pick-ups. When your last hand-in gives you a level, the guide carries on with quests that needed it.
- Quest text and enemies for Classic quests now show before you pick the quest up, as intended in 0.9.79.
- Auto turn-in only hands in quests from your log, so it no longer gives away cloth or marks on repeatable hand-ins.
- The arrow text size setting works again, and a leveling path shows where you are in it.
- **Other game languages:** guides now start on clients that aren't in English. Quest and zone names are shown in English.
- **Party:** a broken or hostile message can no longer freeze the game or cause errors. Members on an older version get the leader's steps, up to the length their version accepts. Everyone in the party should update.
- Damaged saved settings are repaired at login instead of causing errors.

## 0.9.79-beta

- **Guide steps say what to do and where.** A do step now shows what the quest asks. For WoW Forever's own quests it also shows, where known, the place and coordinates of each objective, elites nearby, and who to hand it in to and where. The arrow's short text shows the place too.
- **Fixed: the arrow could lead to empty ground.** Since 0.9.78, a quest with no known objective spot sent you to the middle of the zone. WoW Forever's own quests now use their real objective and hand-in spots where known. For the rest, the arrow follows the game's own quest marker; if there isn't one it points to the quest giver, and the step says the exact spot isn't known.
- **Less walking back.** Hand-ins at an NPC you'll return to anyway are saved for that visit, and pick-ups move to your first visit when you can already take them.
- Quests for another class, or for a profession you don't have, are left out of your guide.
- Party: followers got only the first 80 steps of the leader's guide. They now get all of it, and much faster. Everyone in the party should update.

## 0.9.78-beta

- **More efficient zone guides.** The guides are now planned as one walk through the zone: at every quest giver you pick up everything you can take there, and at every turn-in you also pick up what that NPC offers next (follow-ups in a chain included), so you no longer walk back to a hub for quests you could have taken the first time. After that it's always the nearest objective, pick-up or turn-in, and turn-ins wait a little while there's still something to do nearby, so you go back once with several quests instead of once per quest.
- Quest chains are in the guides in the right order (each part right after the turn-in that unlocks it). Before, a follow-up was listed with the first pick-ups and only came back later, out of order.
- Fixed: following a guide, a pick-up you couldn't take yet was set aside as soon as the guide started and came back with its do and turn-in squeezed in at once, which sent you from A to B and back to A for one quest. Now a pick-up stays where the guide put it when it will unlock before you get there (its earlier quest is turned in a few steps before, or it's at most 3 levels above you).
- The guides cover more quests: chain parts that share a name (such as The People's Militia, parts 1 to 3) are all in.

## 0.9.77-beta

- **The built-in guides now cover the questing, not just the pickups.** Every zone and dungeon guide goes a few levels at a time: pick up a batch of quests, do them (nearest objective first), then turn them in, then the next batch. Quests that only need delivering get no "do" step, and turn-ins in another zone are left to the end of the guide, so it doesn't send you out of the zone halfway through. Dungeon guides: pick up, go to the entrance, do the quests, turn them in.
- Where the exact objective or turn-in spot isn't known (WoW Forever's own zones, and inside dungeons), the step follows the game's quest marker: the objective area while you're doing it, then where to hand it in once it's done.
- A quest the guide holds back until you can take it (it needs another quest done first, or a higher level) keeps its do and turn-in steps; they come back with it.
- The guides are now named "<Zone> <levels> quests (<faction>)" instead of "... pickups ...". A guide you had already started keeps working under its new name.

## 0.9.76-beta

- Clean up log: new **Show all my quests** tick box lists every quest in your log, not just the ones you don't need, and a **Select all** button ticks them all (click again for Select none). With both you can abandon your whole quest log in one go; Abandon still needs a second click to confirm.
- The clean up window is also in Settings > Maintenance ("Clean up quest log...", opens with all your quests shown), so you can reach it even when the guide has no Clean up log button. /fq cleanup all does the same.

## 0.9.75-beta

- New: choose whether your route includes **group quests (elite)** and **dungeon quests**: Settings > "Include group quests (elite)" and "Include dungeon quests", or /fq group on|off and /fq dungeons on|off. Both are off by default and saved per character. When they're on, the guide marks those steps ("Group quest (elite): bring help", "Dungeon quest: bring a group", with the dungeon's name when known). Picking a dungeon in Guides > Dungeons still plans that dungeon's quests either way. Raid quests are never suggested.
- QUESTright now knows which quests are group, dungeon or raid quests without Questie (built from QuestieDB's Forever data and Questie's quest tags, and checked with the game). Before, without Questie, these could end up on a solo route.
- Clean up log: in solo questing it also lists dungeon quests (not ticked), and leaves group or dungeon quests alone when you've chosen to include them.

## 0.9.74-beta

- New: **Clean up log.** When your quest log holds quests you don't need, the guide shows a "Clean up log (N)" button: gray quests that give little or no XP and failed quests (both ticked for you), and in solo questing group quests (not ticked). Tick what to drop and click Abandon twice (the second click confirms). Quests ready to turn in are never listed. Also /fq cleanup.
- Fixed: on the classic quest log a failed quest (a timed or escort quest that failed) was read as ready to turn in.

## 0.9.73-beta

- Fixed: on "do" steps for quests the addon has no objective data for (e.g. WoW Forever's A Boar's Delight), the arrow used the game's travel hint and could point the wrong way. It now aims at the quest's marker on your zone map (the area the game shades), and follows it if it moves. Routes you already had are corrected within a few seconds.

## 0.9.72-beta
- Two clear ways to quest: **Solo questing** (your own route at your own pace; your party's guides are ignored) or **Co-op questing** (one team leader's guide for the whole party: shared steps, shared quests, everyone's progress). QUESTright asks once per character ("How will you quest?"), and the guide's button shows which you're in (Solo / Co-op). Change it any time from that button, the area picker, Settings > How I quest, or /fq mode solo|coop. Sharing your guide switches you to Co-op.
- Routes only show quests you can pick up now. A pickup that needs another quest done first, a higher level or the other faction isn't in your route, Coming up or chat at all; it joins your route the moment it unlocks ("Now offered to you: ..."). For WoW Forever's own zones (Riverglades, Zephras Isle, Shen'dralas, Mount Hyjal) this uses new quest facts from bindonforever.com: minimum level, faction and the quests to complete first (e.g. Gobam's A Treat for a Friend comes after A Boar's Delight, Our Ogre Friend and Bloodmaster's Ring).
- If a quest giver doesn't offer a quest the data expected, the guide quietly moves on to what they do offer. Removed the Not offered button and the "Skipped" / "doesn't offer" messages.
- What a quest giver offers you always counts, even if the data disagrees.
- Settings no longer has the Questing area section: Clear area is in the area picker (next to Set quest hub here), and Shift-click Stop guiding in the guide clears your route. Share quests is the guide's Share quest button.

## 0.9.71-beta
- New "Not offered" button: when you're standing at the quest giver of a pickup step, the guide's Skip button becomes "Not offered >". If the NPC has no yellow ! (they offer nothing, so talking to them opens no window and QUESTright can't ask), click it: all of that NPC's pickups in your route are set aside, and the guide moves on. They come back when the NPC offers them, after you turn a quest in to that NPC, or when you level up. Shift-click skips just the one step, as before. The guide's text at the quest giver mentions it too.

## 0.9.70-beta
- Fixed: the guide said "Accept I Know a Guy" at Friz Frazzlespark while he only offered Smuggler's Paradise. When you talk to a quest giver, QUESTright now checks which quests they really offer. The route's pickups from that NPC that aren't offered are skipped, with one line in chat saying which, and the guide moves straight on to the one that is. Skipped quests are tried again when that NPC offers them, after you turn a quest in to that NPC (follow-ups often unlock then), or when you level up. Works for every zone, including WoW Forever's own zones, whose quest data doesn't list what must be done first.
- On the arrow, once you're at the quest giver, the short text no longer repeats the NPC's name under "You're here: talk to ...".

## 0.9.69-beta
- Less text on the waypoint arrow. New Settings > Text under the arrow: Off, Short (the new default) or Full. Short shows only what's still to do ("Captain's Documents: 0/1"), who to talk to ("From Stinky Ignatz", "Turn in to Morgan Stern"), and a one-line level warning ("Level 44 quest (+4)"). Full is the whole hint, as before: tips, quest text, nearby stops. If you had tips switched off, they stay off.
- New Settings > Arrow text size (0.6x to 1.5x), separate from the arrow's size.
- New Settings > Arrow shows the step name / Arrow shows distance: hide either for just the arrow.
- The hint no longer says "Spot not learned yet" when the quest data already knows the objective spots.

## 0.9.68-beta
- Waypoint arrow, up close: when you reach the quest giver (or turn-in NPC) the arrow stops spinning around and says "You're here: talk to <NPC>" until the quest is in your log. It doesn't flicker at the edge.
- Waypoint arrow, exact NPC spots: the quest data has one rounded spot per NPC, sometimes a few yards off. Once you (or another of your characters) have picked up or turned in a quest, the arrow and the guide use the place you really stood, if it's close to the data's spot.
- Waypoint arrow, smoother: when it switches target within a step (next objective spot, flight leg) it turns over a moment instead of jumping. Your own turning still moves it at once.
- Fixed: the hint showed "Quest giver: ..." twice.
- Settings window: labels no longer run past the window's edge (with ElvUI or other larger fonts). Long options are shorter, the details are in their tooltips, and any label that's still too long is cut with "..." (hover for the full text).

## 0.9.67-beta
- Fixed: routes told you to pick up quests that aren't offered yet, e.g. "Accept The Atal'ai Exile" from Fel'zerul while he only offers Pool of Tears. The quest data now knows which quests must be turned in first (for about 2,200 quests). The route skips those for now with a note in chat, and puts them back as soon as they unlock: as your next step if you're standing at the quest giver. Zone suggestions leave them out too. Quests that share a name (part 1 and part 2) are handled.

## 0.9.66-beta
- Fixed: the guide kept falling back to "How it works / Choose where to quest", with the arrow on an old "Map pin", when you finished an objective. The game repeats "map pin changed" and "tracked quest changed" for many reasons (finishing objectives, other addons, loading screens), and QUESTright took each one as a new destination and dropped your route. Now only a pin you newly place is followed, a change of tracked quest never replaces a running route, and when you do place a pin your route waits: the guide says "Heading to your map pin. Your route is waiting." with a Back to my route button. Arriving at the pin, or removing it, puts you back on your route.

## 0.9.65-beta
- Flights between WoW Forever's own areas and the old continents: some Forever areas count as a separate continent for the game even though a flight path links them (e.g. flying to Swamp of Sorrows). The arrow used to stop with "Different continent: use a boat, zeppelin or portal". Now, once you've opened a flight master's map there, QUESTright learns where it can fly, sends you to that flight master, plans the flight and points at your destination after you land.
- The travel tip for these areas no longer says flying is impossible.

## 0.9.64-beta
- Fixed: the pickup routes for Shen'dralas, Riverglades and Zephras Isle wouldn't start ("Line 4: I don't know a zone called 'Shen'dralas'"). WoW Forever numbers its own zones higher than QUESTright was looking; it now finds them, and knows their map numbers even if the game names them differently. Zone names also match with a curly apostrophe.
- A guide that can't be read now says so once, instead of filling the chat.

## 0.9.63-beta
- Objective spots: on "do" steps the arrow now points at the nearest place to find what you still need (the mobs to kill, the objects to use, or the mobs that drop the item), and says which ("Kul Tiras Sailor (nearest spot)"). Objectives you've finished are skipped. Once you reach a spot it moves on to the next nearest one, so you sweep the camp. The guide shows the distance and how many spots are known. Works for about 1,400 quests with known objective locations. (Settings > Arrow to objective spots)
- Click a quest in the game's quest log to go to it: the guide jumps to that quest's step in your route, or, if it isn't in your route, the arrow points at its turn-in (when complete) or nearest objective spot, with a "Back to my route" button in the guide. Shift, Ctrl and Alt-clicks work as usual. Followers stay on the leader's step. Also /fq point <quest>. (Settings > Quest log click points)
- Session summary: /fq summary shows what you got done this session: quests turned in (and which), quests accepted, levels gained, guide steps done, and XP and money from quests. When you log back in, one chat line sums up your last session on that character. (Settings > Show last session at login)

## 0.9.62-beta
- The guide window can be made much smaller: Settings > Guide window size now goes down to 0.4x (was 0.7x), in finer steps.
- New Settings > Guide background opacity (0-100%): make the guide's background see-through while the text stays fully readable.
- New Settings > Guide window opacity (30-100%): fades the whole guide window, text and buttons included.
- The Settings window shrinks to fit on smaller screens or large UI scales.

## 0.9.61-beta
- Team progress in the guide window: under the step you see how far each party member with QUESTright is with that quest ("Team: Circe 3/8, Bob ready").
- Waiting-for check: the team leader's guide says who the team is still waiting for before moving on (who hasn't picked up the quest, finished the objectives or turned it in, depending on the step).
- Auto-share: when you're the team leader, a quest you accept is shared with the party automatically (Settings > Share quests I accept).
- Quest item button: a button beside the guide for the quest item the current step needs. Click it, or bind a key to it. It only changes out of combat (a game rule).
- Auto accept / turn in (Settings, off by default): accepts quests in your route, and quests the team leader shares, and turns in finished ones. It never picks a reward for you when there's a choice. Hold Shift when talking to the NPC to do it yourself.
- Key bindings (Esc > Key Bindings > AddOns > QUESTright): Next step, Previous step, Show / hide the guide, Use quest item.
- Reminders in the guide window: new spells at your class trainer (every 2 levels, cleared when you visit a trainer), gear durability under 25%, and bags nearly full. Turn them off in Settings.
- Fixed: a follower could jump back to an earlier step when the leader's route arrived slowly.

## 0.9.60-beta
- Team up: whoever shares their guide leads the team. Press Share my guide and you're the team leader: you don't have to be the party leader, get promoted, or join your own share. Party members who are following switch to you automatically and get your area, guide and exact route; anyone leading or on their own route gets the Join pop-up. The Team window marks you [Team lead].
- Follow leader goes back to following the party leader. If the team leader leaves the party, everyone goes back to the party leader.

## 0.9.59-beta
- Fixed: chat filling with "No player named '<First Last>' is currently playing." while in a party. WoW Forever shows names with a surname ("Circe Cerredwin"), but whispers only work with the first name. QUESTright now whispers the first name only, never whispers someone again after the server says it can't find them (until they come back online), and hides those error lines.
- Fixed: Team up didn't recognise party members on WoW Forever because of the surname, so members showed as not having QUESTright, and followers could ignore the leader. Names are now matched on the first name, so following, the member list, Make leader and the leader's route all work with surnames.

## 0.9.58-beta
- Each character has its own progress: area, guide, route, finished quests and team log are saved per character, so logging into another character no longer shows the first one's guide. Settings, window positions and learned quest spots are still shared. The first character you log in with after updating keeps the existing progress.
- Team up: followers now see exactly the party leader's route and step (same steps, same order, same step number), even when their own quest history differs. The leader's QUESTright sends its route to the party and moves everyone along when it moves on. The guide window says "<leader>'s route". Pressing Rebuild plans your own route instead (and stops following until you press Follow leader).
- Team up: level ranges are shown when teaming. Following a leader, the Join pop-up and the shared chat line show the area's levels (e.g. "Stranglethorn Vale (levels 30-45)"), you're warned when your level doesn't fit, and the leader is told which party members are too low or too high.
- Team up: fixed the Team window saying a party member doesn't have QUESTright (or is offline) right after Test connection said they're OK. Any message from a party member now counts, and "offline" is only shown when the game says they're offline.
- Team up: new "Tell others about QUESTright" button (or /fq team tell) whispers party members who don't have QUESTright where to get it on CurseForge (once per session each). /fq team link <url> changes the link.
- Team up messages are paced to stay inside the game's addon-message limit, and the route is only re-sent to the players who ask for it.
- Waypoint arrow reviewed: direction and distance were checked against the game's coordinate rules for targets all around you at different facings (no errors found).

## 0.9.57-beta
- Team log: a Log button on the Team up window (or /fq team log) opens a log of every Team up message QUESTright sent and received: hidden party and whisper messages (with the game's answer), the party-chat share lines, party changes, who you followed, and connection test results. Select all, then Ctrl+C to copy it. It keeps the last 400 lines, even over a /reload. /fq team log clear empties it.

## 0.9.56-beta
- Team up: new **Share my guide** button (or /fq team share). It posts your guide and area as a normal party-chat line, which always gets through. Party members with QUESTright get a pop-up with **Join**; if it's the party leader sharing, they just follow. When they join, their QUESTright says so in chat, so you see they have it.
- Team up: new **Test connection** button (or /fq team test). It checks each party member and says whether QUESTright reaches them, and how. If it can't, it tells you to use Share my guide.
- Party members now also get hidden whispers when hidden party messages don't arrive (some servers don't pass those on), so following the leader and the "has QUESTright" list work there too. Messages are paced so the game's limit never drops them.
- /fq team debug shows every QUESTright team message sent and received, to help track down problems.
- Everyone in the party needs 0.9.56 or newer for these to work.

## 0.9.55-beta
- Fixed: the Team up window could say party members don't have QUESTright when they do (after the leader reloaded, logged in again or went through a loading screen, then started a guide).
- Opening the Team up window now asks the party who has QUESTright ("checking..." for a few seconds), and party members answer every time the leader sends its area and guide, so the list stays right.
- The list shows each member's QUESTright version (orange if it differs from yours, "older version" for 0.9.54 and earlier).

## 0.9.54-beta
- Team up window now lists everyone in your party, with the party leader marked [Leader], and shows who has QUESTright (level and area) and who doesn't.
- The party leader can give the lead to anyone in the party who uses QUESTright: a Make leader button next to their name (or /fq team lead <name>). Everyone then follows the new leader's area and guide.

## 0.9.53-beta
- Team up: coming back now puts you in step. If you log in after the party leader (next day, after a disconnect or a reload), or your first messages got lost, QUESTright keeps asking the leader every few seconds until you're on the same area and guide.
- The leader also re-sends its area and guide every 30 seconds, and again as soon as a party member who isn't in step comes online.

## 0.9.52-beta
- Team up made simple: your party is your team. Invite people the normal way; everyone in the party with QUESTright automatically follows the party leader's area and guide, and switches whenever the leader changes them. No addon invites, no pop-ups, no re-inviting.
- If you pick your own area or guide you just stop following (you stay in the party); Team up > Follow leader puts you back in step with one click. Players who join later or reload are caught up automatically. If leadership passes to someone else, everyone follows the new leader.
- Only the party leader's messages are followed, and only through the party. Settings has a checkbox to switch following off.
- Removed the 0.9.51 invite-by-name, invite pop-ups and guild search.

## 0.9.51-beta
- Team up: a new Team up button on the guide window (or /fq team).
  - Find players: looks in your party and guild for others using QUESTright and lists them with their level and area.
  - Invite: by name or from the list. They get a pop-up showing your area and guide; if they accept, you send them a party invite and their guide switches to yours. No answer after 8 seconds means they're offline or don't use QUESTright.
  - Share guide with party: party members with QUESTright get a pop-up to follow your area and guide.
  - Nothing happens without the other player clicking Accept. /fq team block on (or the Settings checkbox) declines invites automatically. Uses hidden addon messages, so players without QUESTright see nothing.
- Guide window buttons rearranged to make room: Rebuild / Share quest, then Team up / Stop guiding.

## 0.9.50-beta
- The guide window can be made wider or narrower: drag the grip in its bottom-right corner (280 to 640 wide; double-click the grip to reset). Text and buttons stretch to fit, the height still follows the content, and the width is remembered. Settings > Guide window size still scales the whole window.

## 0.9.49-beta
Fixes found by a new stress test (the addon run in a simulated client: six characters, every command and button, hundreds of quest cycles):
- Fixed: starting any built-in pickup route or imported guide gave a Lua error (since 0.9.40).
- Fixed: the guide window's Share quest button gave a Lua error (since 0.9.43).
- Route planning is about 15x faster with a full quest log (about 55 ms down to under 5 ms per rebuild in the test), with exactly the same routes.
- A damaged saved hint no longer breaks the hint box.

## 0.9.48-beta
- Area start point fixed: when you choose an area (or a leveling guide does), the first stop is now that zone's main quest hub, worked out from the built-in quest data (the spot where most quests for your faction and the zone's level start: e.g. Stonard, the Crossroads, Brill, Grom'gol, Goldshire, Auberdine). Before, it could use a quest you had learned elsewhere and send you to the wrong zone.
- Zone checks now compare map IDs, not names, and an old saved route that points outside the area is rebuilt automatically.

## 0.9.47-beta
- /fq why now also shows which map the target is inside and where an area hub came from (saved or learned), to help track down wrong-zone stops.

## 0.9.46-beta
- Pickups learned from your own play are only suggested for an area if their location is actually in that area (a quest learned in the wrong zone could appear under, and send you away from, the area the leveling guide picked).

## 0.9.45-beta
- Fixed the travel advice between continents: it now says which way to go (e.g. from Undercity to Kalimdor: take the zeppelin to Orgrimmar) instead of the same Horde/Alliance line every time.
- The area step no longer silently points somewhere outside the chosen area: a learned hub in the wrong zone is ignored, and if a saved hub is in another zone the step says so ("Swamp of Sorrows (stop is in Thousand Needles)").

## 0.9.44-beta
- Guide window tidied up: the action (GO / DO / TURN IN) sits on a colour band, a % done next to the step count, thin dividers above Coming up and the buttons, and all buttons in a neat grid. Fixed the Share quest button, which sat outside the window's edge and was hard to find.

## 0.9.43-beta
- The Share quest button on the guide window now shares the quest your current step is for with one click. Shift-click it to pick any quest from your log.

## 0.9.41-beta
- Share window: a Share button on the guide window (and /fq share, and Settings) opens your quest log with a Share button on every quest, plus Share all. Needs you to be in a party. /fq share <quest> and /fq share all still send directly. Also works on clients that use the newer quest-sharing call.

## 0.9.40-beta
- Finished quests are no longer suggested. QUESTright reads the list of quests your character has completed from the game at login and when you turn one in, and leaves those out of pickup suggestions, area routes and the pickup guides (guides say how many steps they skipped). /fq done re-reads the list; /fq done <quest> and /fq undone <quest> adjust it by hand. Forever-only quests the game's list can't identify are remembered when you turn them in.

## 0.9.39-beta
- Share quest: `/fq share` shares the quest you're on with your party; `/fq share <quest>` shares a named one; `/fq share all` shares your whole log, one every 1.5 seconds. Also a Share quest button in Settings. Uses the game's own quest sharing, so unshareable quests are skipped.

## 0.9.38-beta
- Choose area now starts you at that area: the route is the area's hub and quest pickups, and your quest log is left out until you are standing in the area. Choosing an area also switches pickup suggestions on.

## 0.9.37-beta
- Removed the dungeon map feature: the map window, its player arrow, boss and quest pins, boss lists, route lines, background outlines, the Map button in the Dungeons window and the /fq dmap command. Saved map data is deleted. Dungeon quest lists, routes and everything else are unchanged.

## 0.9.36-beta
- Dungeon routes now also cover Hall of Thanes, Ruins of Lordaeron, Blackmaw Hold, Razorfen Downs, Blackrock Depths and Dire Maul. Routes start at the dungeon entrance where one is known; quests whose giver position is unknown are listed at the end. Krol'dok Stronghold and Alcaz Prison still have none (no giver or entrance data).

## 0.9.35-beta
- Pickup routes for the capital cities (Stormwind, Orgrimmar, Ironforge, Thunder Bluff, Darnassus, Undercity) and for dungeons: where to pick up each dungeon's quests, ordered by zone and level. Quests whose giver position is unknown are listed at the end of the route.

## 0.9.34-beta
- Pickup routes for every zone, both factions (74 routes, about 4,000 quest pickups) in the Guides window, built from the built-in quest data in level order. The Guides window now has pages (Prev / Next). City and dungeon quests are not part of the zone routes.

## 0.9.33-beta
- Built-in pickup routes for Zephras Isle, Riverglades, Shen'dralas and Mount Hyjal (both factions), in the Guides window. Our own ordering, built from quest giver positions compiled from public community guides (wowforeveraddon.com, bindonforever.com). They guide pickups only; do and turn in quests as usual.
- The Guides window is taller to fit the extra routes.

## 0.9.32-beta
- Quest givers for the Forever-only zones: Zephras Isle, Riverglades, Shen'dralas and Mount Hyjal (about 410 quests with level, faction and giver position). Compiled from public community guides, so treat positions as approximate. Used for pickup suggestions when you turn them on.

## 0.9.31-beta
- Added 19 Forever-only dungeon quests that Questie's data lacks (Excavation Site, City of Dalaran, Drowned City, Blackmaw Hold, Shaper's Terrace), placed at their quest giver. Plan these can now point to their givers.

## 0.9.30-beta
- Built-in quest data for WoW Forever (4,000+ quests: givers, turn-ins and objective spots), so Questie is no longer needed. It is derived from QuestieDB/Questie under the GPL v3. Questie is still used if you have it.

## 0.9.29-beta
- QUESTright is now licensed under the GNU GPL v3 (license file included).

## 0.9.28-beta
- Boss-order route on the dungeon map: lines join the bosses you have marked in the suggested order, and a line under the map says which boss is next. /fq dmap route lists the full order.

## 0.9.27-beta
- Dungeon quest lists that are not fully confirmed now say so at the top ("Unverified" or "Partly verified").

## 0.9.26-beta
- Quest lists for the classic dungeons (Ragefire Chasm to Upper Blackrock Spire). They list quest names only; the Quests button and Plan these work for them like the others.

## 0.9.25-beta
- The Dungeons window now also lists the classic dungeons (Ragefire Chasm to Scholomance), on two extra pages. Use the Switch list button. Levels and zones are listed; entrance spots are approximate and no quest lists are included for them yet.

## 0.9.24-beta
- Rough background outlines for Blackmaw Hold, The Shaper's Terrace and Scholomance, as well as Stratholme. Fit them with /fq dmap shape.

## 0.9.23-beta
- Stratholme now shows a faint rough outline behind the map so it is not blank at first. It is a crude, hand-drawn guide; fit it with /fq dmap shape (scale, rot, flip, off).

## 0.9.22-beta
- Boss lists for Blackmaw Hold, The Shaper's Terrace, Stratholme, Scholomance and all three Dire Maul wings, so Mark boss works there too.

## 0.9.21-beta
- The dungeon map works in classic dungeons too, with boss lists for them (Wailing Caverns through Dire Maul East).
- Mark boss now marks the boss you have targeted; with nothing targeted it takes the next unmarked boss on the list.

## 0.9.20-beta
- Boss lists for the Krol'dok Stronghold and Alcaz Prison maps (Mark next boss).

## 0.9.19-beta
- Boss list for The Drowned City map (Mark next boss).

## 0.9.18-beta
- Boss lists for the Excavation Site and City of Dalaran maps (Mark next boss).

## 0.9.17-beta
- Dungeon map pins: Mark next boss (Ruins of Lordaeron and Hall of Thanes boss lists, orange), quest pins added automatically where you accept or hand in a quest inside the dungeon (purple), plus your own marks (yellow).

## 0.9.16-beta
- QUESTright's own dungeon maps: inside a dungeon it draws the ground you explore (fog-of-war style) and shows you on it as an arrow. Open with the Map button in Dungeons or /fq dmap. The entrance is marked automatically; mark your own spots with the Mark this spot button or /fq pin <name>.
- Maps are saved and can be reopened from the Map button later.

## 0.9.15-beta
- Built-in dungeon quest lists for all nine WoW Forever dungeons (quest, level, faction, who gives it, where). The Quests button opens the list, marking quests in your log or done; Plan these sends them to your route.
- Map button opens Forever Dungeon Atlas's map for that dungeon when that addon is installed.
- Choosing a dungeon to plan no longer depends on the general pickup-suggestion setting.

## 0.9.14-beta
- Dungeons window: rows are laid out by their real text height, so descriptions no longer overlap the next dungeon.

## 0.9.13-beta
- Guide redesign: colour-coded action bar, quest name with NPC and distance right underneath, instructions and hints in their own tidy boxes.
- Big Back / Skip buttons; Area, Go to, Guides and Settings in one row; Rebuild and Stop guiding below.

## 0.9.12-beta
- Windows are now solid (no see-through text from behind).
- Only one side window (area picker, Go to, Guides, Dungeons, Settings) is open at a time, and it opens beside the guide instead of on top of it. Drag a window and it stays where you put it.

## 0.9.11-beta
- Added /fq suggest [on|off] to switch pickup suggestions on or off; turning the Settings checkbox on or off now rebuilds your route.

## 0.9.10-beta
- QUESTright now works only from quests you pick up and what is in your quest log. Suggesting new pickups for a chosen zone or dungeon is off by default (new setting to turn it on).
- Clearer welcome and empty-route text explaining this.

## 0.9.9-beta
- Removed the Outland and Northrend leveling paths and their zones; WoW Forever only needs 1-60 (plus Mount Hyjal).

## 0.9.8-beta
- Guide panel now lays itself out to fit its text: nothing is cut off or overlaps, and the panel grows or shrinks to match.
- Shorter flight plan lines (the last line used to be clipped).
- Hint box no longer says "Turn in here" / "Pick up here" when you are far away.
- Fixed a contradicting double "Turn in to:" line.

## 0.9.7-beta
- No more flight-path advice for nearby stops (e.g. Thunder Bluff to Mulgore): it tells you to walk instead.
- Trimmed the step text further so it fits the guide panel.

## 0.9.6-beta
- Shorter travel text so it fits the guide panel; removed a duplicated quest-hub line.

## 0.9.5-beta
- Travel advice now knows about continents: if the stop is on another continent it says flights can't get you there and suggests a boat, zeppelin or portal.
- Shorter quest-hub text when travel advice is already shown.

## 0.9.4-beta
- Removed the compact view (the guide panel is the only panel). Its button, settings and /fq hud options are gone.
- The addon version now shows next to "QUESTright" at the top left of the guide panel.

## 0.9.3-beta
- Trips into another zone now get a fair look for a flight (the straight-line distance is treated as optimistic across zones).
- Alterac Mountains now names Tarren Mill / Southshore as the town to head for.
- Travel advice no longer repeats "as the crow flies".

## 0.9.2-beta
- Shorter travel advice so it no longer gets cut off in the guide panel.
- New /fq why: shows where the current step's location came from (your progress, the game's quest marker, Questie or a guess), the target and your map, and the straight-line distance. Use it when an arrow points somewhere that looks wrong.

## 0.9.1-beta
- Fixed a start-up error (saved data not loading after the rename).
- Steps in another zone, or when you are inside a city, now say so plainly: where you are, where the stop is, the nearest town to head for, and that distance/direction is as the crow flies.

## 0.9.0-beta
First public beta.
- Arrow, step-by-step guide panel and compact view; settings panel; minimap button.
- Quest order from your quest log and position; nearby pickups first; level cautions.
- Per-objective learning; waypoints no longer point at finished objectives.
- Flight planning from discovered flight paths and seen connections.
- Alliance/Horde 1-60 leveling paths, Outland, Northrend; importable quest guides.
- Optional dungeons: levels, directions, entrance waypoints, dungeon quests, live position.
- World map route pins; ground-trail steering around obstacles.
- Optional Questie data integration.
