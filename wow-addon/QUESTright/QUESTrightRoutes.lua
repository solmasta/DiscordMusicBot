-- QUESTrightRoutes.lua: zone and dungeon guides (pick up, do, turn in), built by tools/build_routes.py
-- from QUESTrightData.lua (derived from QuestieDB, GNU GPL v3). Our own ordering.
QUESTRIGHT_ROUTES = {
{ name = "Durotar 2-12 quests (Horde)", faction = "H", text = [==[
# Zone guide for Durotar (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Your Place in the World | Durotar 43.3 68.5 | Kaltunk
accept Cutting Teeth | Durotar 42.1 68.3 | Gornek
accept Wayward Weapons | Durotar 42.1 68.3 | Gornek
turnin Your Place in the World | Durotar 42.1 68.3 | Gornek
do Wayward Weapons | Durotar 44.3 66.2
do Cutting Teeth | Durotar 45.2 65.2
accept Sarkoth #790 | Durotar 40.6 62.6 | Hana'zua
turnin Wayward Weapons | Durotar 40.5 68.0 | Kzan Thornslash
do Sarkoth #790 | Durotar 40.5 66.8
turnin Cutting Teeth | Durotar 42.1 68.3 | Gornek
accept Glyphic Parchment | Durotar 42.1 68.3 | Gornek
accept Tainted Tablet | Durotar 42.1 68.3 | Gornek
accept Tainted Parchment | Durotar 42.1 68.3 | Gornek
accept Rune-Inscribed Parchment | Durotar 42.1 68.3 | Gornek
accept Encrypted Parchment | Durotar 42.1 68.3 | Gornek
accept Etched Parchment | Durotar 42.1 68.3 | Gornek
accept Glyphic Tablet | Durotar 42.1 68.3 | Gornek
accept Hallowed Tablet | Durotar 42.1 68.3 | Gornek
accept Rune-Inscribed Tablet | Durotar 42.1 68.3 | Gornek
accept Encrypted Tablet | Durotar 42.1 68.3 | Gornek
accept Etched Tablet | Durotar 42.1 68.3 | Gornek
accept Simple Tablet | Durotar 42.1 68.3 | Gornek
accept Simple Parchment | Durotar 42.1 68.3 | Gornek
accept Galgar's Cactus Apple Surprise | Durotar 42.7 67.2 | Galgar
accept Sting of the Scorpid | Durotar 42.1 68.3 | Gornek
turnin Encrypted Parchment | Durotar 41.3 68.0 | Rwag
turnin Encrypted Tablet | Durotar 41.3 68.0 | Rwag
do Sting of the Scorpid | Durotar 40.7 66.8
turnin Tainted Tablet | Durotar 40.6 68.5 | Nartok
turnin Tainted Parchment | Durotar 40.6 68.5 | Nartok
do Galgar's Cactus Apple Surprise | Durotar 40.0 68.4
turnin Sarkoth #790 | Durotar 40.6 62.6 | Hana'zua
accept Sarkoth #804 | Durotar 40.6 62.6 | Hana'zua
turnin Sting of the Scorpid | Durotar 42.1 68.3 | Gornek
turnin Galgar's Cactus Apple Surprise | Durotar 42.7 67.2 | Galgar
turnin Sarkoth #804 | Durotar 42.1 68.3 | Gornek
turnin Hallowed Tablet | Durotar 42.4 68.8 | Ken'jai
turnin Rune-Inscribed Parchment | Durotar 42.4 69.0 | Shikrik
turnin Rune-Inscribed Tablet | Durotar 42.4 69.0 | Shikrik
turnin Glyphic Parchment | Durotar 42.5 69.0 | Mai'ah
turnin Glyphic Tablet | Durotar 42.5 69.0 | Mai'ah
accept Call of Earth #1516 | Durotar 42.4 69.2 | Canaga Earthcaller
accept Vile Familiars #792 | Durotar 42.8 69.2 | Zureetha Fargaze
turnin Etched Parchment | Durotar 42.8 69.3 | Jen'shan
turnin Etched Tablet | Durotar 42.8 69.3 | Jen'shan
turnin Simple Tablet | Durotar 42.9 69.4 | Frang
turnin Simple Parchment | Durotar 42.9 69.4 | Frang
accept A Peon's Burden | Durotar 52.1 68.3 | Ukor
accept Legging It | Durotar 56.0 73.9 | Vel'rin Fang
do Legging It | Durotar 52.3 67.0
turnin A Peon's Burden | Durotar 51.5 41.6 | Innkeeper Grosk
accept The Admiral's Orders #831 | Durotar 52.0 43.5 | Gar'Thok
turnin Legging It | Durotar 52.0 43.5 | Gar'Thok
accept This Fruit Could Bite Back | Durotar 51.1 42.4 | Cook Torka
accept Vanquish the Betrayers | Durotar 52.0 43.5 | Gar'Thok
accept For Honor | Durotar 54.0 42.6 | Turroc
accept Garments of Spirituality | Durotar 54.3 42.9 | Tai'jin
do Garments of Spirituality | Durotar 53.1 46.5
do For Honor | Durotar 56.5 53.0
do Vanquish the Betrayers | Durotar 59.6 58.2
accept Lazy Peons | Durotar 44.6 68.6 | Foreman Thazz'ril
do Lazy Peons | Durotar 45.0 69.1
turnin Lazy Peons | Durotar 44.6 68.6 | Foreman Thazz'ril
accept Thazz'ril's Pick | Durotar 44.6 68.6 | Foreman Thazz'ril
do Vile Familiars #792 | Durotar 43.8 58.3
do Thazz'ril's Pick | Durotar 43.7 53.8
do Call of Earth #1516 | Durotar 42.4 54.2
turnin Thazz'ril's Pick | Durotar 44.6 68.6 | Foreman Thazz'ril
do This Fruit Could Bite Back | Durotar 48.9 48.9
turnin This Fruit Could Bite Back | Durotar 51.1 42.4 | Cook Torka
turnin Vanquish the Betrayers | Durotar 52.0 43.5 | Gar'Thok
accept From The Wreckage.... | Durotar 52.0 43.5 | Gar'Thok
do From The Wreckage.... | Durotar 61.8 45.8
turnin Garments of Spirituality | Durotar 54.3 42.9 | Tai'jin
turnin For Honor | Durotar 54.0 42.6 | Turroc
turnin From The Wreckage.... | Durotar 52.0 43.5 | Gar'Thok
accept Carry Your Weight | Durotar 49.9 40.4 | Furl Scornbrow
turnin Vile Familiars #792 | Durotar 42.8 69.2 | Zureetha Fargaze
accept Burning Blade Medallion | Durotar 42.8 69.2 | Zureetha Fargaze
accept Vile Familiars #1485 | Durotar 42.6 69.0 | Ruzan
accept In Favor of Spirituality | Durotar 42.4 68.8 | Ken'jai
turnin Call of Earth #1516 | Durotar 42.4 69.2 | Canaga Earthcaller
accept Call of Earth #1517 | Durotar 42.4 69.2 | Canaga Earthcaller
turnin Call of Earth #1517 | Durotar 44.0 76.2 | Minor Manifestation of Earth
accept Lost in the Shadows | Durotar 46.3 78.6 | Pal'juh
do Lost in the Shadows | Durotar 51.4 79.3
accept Report to Orgnil | Durotar 56.0 74.7 | Master Gadrin
accept Forgotten Loa Idols | Durotar 55.9 74.4 | Master Vornal
accept Minshina's Skull | Durotar 56.0 74.7 | Master Gadrin
accept Zalazane | Durotar 56.0 74.7 | Master Gadrin
do Forgotten Loa Idols | Durotar 65.1 82.2
do Zalazane | Durotar 67.8 83.5
do Minshina's Skull | Durotar 67.4 87.8
turnin Lost in the Shadows | Durotar 55.9 74.4 | Master Vornal
turnin Forgotten Loa Idols | Durotar 56.0 74.7 | Master Gadrin
turnin Zalazane | Durotar 56.0 74.7 | Master Gadrin
turnin Minshina's Skull | Durotar 56.0 74.7 | Master Gadrin
do Carry Your Weight | Durotar 56.7 52.8
accept The Great Outdoors #96604 | Durotar 52.0 47.3 | Brakk
do The Great Outdoors #96604 | Durotar 52.1 47.4
turnin The Great Outdoors #96604 | Durotar 52.0 47.3 | Brakk
accept Camping 101: Skinning #97908 | Durotar 52.0 47.3 | Brakk
accept Camping 101: Mining #97907 | Durotar 52.0 47.3 | Brakk
accept Camping 101: Leatherworking #97906 | Durotar 52.0 47.3 | Brakk
accept Camping 101: Herbalism #97905 | Durotar 52.0 47.3 | Brakk
accept Camping 101: Fishing #97904 | Durotar 52.0 47.3 | Brakk
accept Camping 101: First Aid #97903 | Durotar 52.0 47.3 | Brakk
accept Camping 101: Engineering #97902 | Durotar 52.0 47.3 | Brakk
accept Camping 101: Enchanting #97901 | Durotar 52.0 47.3 | Brakk
accept Camping 101: Blacksmithing #97900 | Durotar 52.0 47.3 | Brakk
accept Camping 101: Alchemy #97899 | Durotar 52.0 47.3 | Brakk
accept Camping 101: Tailoring #96102 | Durotar 52.0 47.3 | Brakk
accept Camping 101: Cooking #96655 | Durotar 52.0 47.3 | Brakk
do Camping 101: Cooking #96655 | Durotar 51.1 42.4
turnin Camping 101: Cooking #96655 | Durotar 51.1 42.4 | Cook Torka
turnin Carry Your Weight | Durotar 49.9 40.4 | Furl Scornbrow
do Burning Blade Medallion | Durotar 42.7 53.0
do Vile Familiars #1485 | Durotar 43.8 58.3
turnin Vile Familiars #1485 | Durotar 42.6 69.0 | Ruzan
accept Vile Familiars #1499 | Durotar 42.6 69.0 | Ruzan
turnin Burning Blade Medallion | Durotar 42.8 69.2 | Zureetha Fargaze
accept Report to Sen'jin Village | Durotar 42.8 69.2 | Zureetha Fargaze
turnin Vile Familiars #1499 | Durotar 42.8 69.2 | Zureetha Fargaze
accept The Adventurer #96652 | Durotar 42.8 69.1 | Lost Journal
accept Thwarting Kolkar Aggression | Durotar 54.4 74.4 | Lar Prowltusk
accept Bloodtalon Matriarch | Durotar 55.3 75.5 | Xar'Ti
accept A Solvent Spirit | Durotar 55.9 74.4 | Master Vornal
accept Practical Prey | Durotar 56.0 73.9 | Vel'rin Fang
turnin Report to Sen'jin Village | Durotar 56.0 74.7 | Master Gadrin
accept Ju-Ju Heaps | Durotar 56.3 75.1 | Un'Thuwa
do A Solvent Spirit | Durotar 56.5 79.1
do Bloodtalon Matriarch | Durotar 68.8 71.8
do Practical Prey | Durotar 69.0 72.6
do Ju-Ju Heaps | Durotar 67.8 83.4
do Camping 101: Fishing #97904 | Durotar 53.2 81.6
turnin Camping 101: Fishing #97904 | Durotar 53.2 81.6 | Lau'Tiki
do Thwarting Kolkar Aggression | Durotar 49.8 81.3
turnin Bloodtalon Matriarch | Durotar 55.3 75.5 | Xar'Ti
turnin Thwarting Kolkar Aggression | Durotar 54.4 74.4 | Lar Prowltusk
turnin Ju-Ju Heaps | Durotar 56.3 75.1 | Un'Thuwa
turnin A Solvent Spirit | Durotar 55.9 74.4 | Master Vornal
turnin Practical Prey | Durotar 56.0 73.9 | Vel'rin Fang
turnin The Adventurer #96652 | Durotar 52.0 47.3 | Brakk
accept Therzok | Durotar 52.0 43.7 | Kaplak
turnin Report to Orgnil | Durotar 52.2 43.2 | Orgnil Soulscar
accept Break a Few Eggs | Durotar 51.1 42.4 | Cook Torka
accept The Hunter's Path #6067 | Durotar 51.8 43.5 | Thotar
accept Taming the Beast #6062 | Durotar 51.8 43.5 | Thotar
accept Encroachment | Durotar 52.0 43.5 | Gar'Thok
accept Dark Storms | Durotar 52.2 43.2 | Orgnil Soulscar
do Break a Few Eggs | Durotar 64.6 73.3
do Encroachment | Durotar 49.2 48.4
do Dark Storms | Durotar 42.1 26.7
turnin Encroachment | Durotar 52.0 43.5 | Gar'Thok
turnin Dark Storms | Durotar 52.2 43.2 | Orgnil Soulscar
accept Margoz | Durotar 52.2 43.2 | Orgnil Soulscar
turnin Break a Few Eggs | Durotar 51.1 42.4 | Cook Torka
do Camping 101: Mining #97907 | Durotar 51.8 40.9
turnin Camping 101: Mining #97907 | Durotar 51.8 40.9 | Krunn
do Camping 101: Blacksmithing #97900 | Durotar 52.0 40.7
turnin Camping 101: Blacksmithing #97900 | Durotar 52.0 40.7 | Dwukk
do Camping 101: Engineering #97902 | Durotar 52.2 40.8
turnin Camping 101: Engineering #97902 | Durotar 52.2 40.8 | Mukdrak
turnin Margoz | Durotar 56.4 20.0 | Margoz
accept Skull Rock | Durotar 56.4 20.0 | Margoz
do Skull Rock | Durotar 51.9 25.1
turnin Skull Rock | Durotar 56.4 20.0 | Margoz
accept Neeru Fireblade | Durotar 56.4 20.0 | Margoz
accept Stormy Potential | Durotar 46.4 22.9 | Rezlak
accept Winds in the Desert | Durotar 46.4 22.9 | Rezlak
do Winds in the Desert | Durotar 49.1 22.6
turnin Winds in the Desert | Durotar 46.4 22.9 | Rezlak
accept Securing the Lines | Durotar 46.4 22.9 | Rezlak
do Securing the Lines | Durotar 51.4 23.1
turnin Securing the Lines | Durotar 46.4 22.9 | Rezlak
accept Need for a Cure | Durotar 41.5 18.6 | Rhinag
do Stormy Potential | Durotar 42.9 23.7
turnin Stormy Potential | Durotar 46.4 22.9 | Rezlak
accept Lost But Not Forgotten | Durotar 43.1 30.2 | Misha Tor'kren
do Lost But Not Forgotten | Durotar 35.2 30.1
turnin Lost But Not Forgotten | Durotar 43.1 30.2 | Misha Tor'kren
accept A Missing Hand | Durotar 52.2 43.2 | Orgnil Soulscar
do Camping 101: First Aid #97903 | Durotar 54.2 41.9
turnin Camping 101: First Aid #97903 | Durotar 54.2 41.9 | Rawrk
accept Gan'rul's Summons | Durotar 54.4 41.3 | Ophek
turnin A Missing Hand | Durotar 58.6 45.6 | Heglan Shadeeye
accept Threat from Below #99049 | Durotar 58.6 45.6 | Heglan Shadeeye
do Threat from Below #99049 | Durotar 58.8 44.4
accept Call of Fire #2983 | Durotar 54.4 42.6 | Swart
accept Touch of Weakness #5660 | Durotar 54.3 42.9 | Tai'jin
accept Hex of Weakness #5654 | Durotar 54.3 42.9 | Tai'jin
turnin In Favor of Spirituality | Durotar 54.3 42.9 | Tai'jin
turnin Threat from Below #99049 | Durotar 52.2 43.2 | Orgnil Soulscar
accept Threat from Below #99051 | Durotar 52.2 43.2 | Orgnil Soulscar
do Taming the Beast #6062 | Durotar 55.4 39.6
do Threat from Below #99051 | Durotar 56.8 30.5
turnin Threat from Below #99051 | Durotar 52.2 43.2 | Orgnil Soulscar
accept Threat from Below #99052 | Durotar 52.2 43.2 | Orgnil Soulscar
turnin Taming the Beast #6062 | Durotar 51.8 43.5 | Thotar
accept Taming the Beast #6083 | Durotar 51.8 43.5 | Thotar
accept Conscript of the Horde | Durotar 50.8 43.6 | Takrin Pathseeker
turnin Hex of Weakness #5654 | Orgrimmar 35.6 87.8 | Ur'kyo
turnin The Admiral's Orders #831 | Orgrimmar 32.3 35.8 | Nazgrel
turnin Therzok | Orgrimmar 42.7 53.6 | Therzok
do Need for a Cure | Orgrimmar 47.2 53.6
turnin Neeru Fireblade | Orgrimmar 49.5 50.6 | Neeru Fireblade
turnin Gan'rul's Summons | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
do Camping 101: Enchanting #97901 | Orgrimmar 53.5 38.6
turnin Camping 101: Enchanting #97901 | Orgrimmar 53.5 38.6 | Jhag
do Camping 101: Alchemy #97899 | Orgrimmar 55.8 32.9
turnin Camping 101: Alchemy #97899 | Orgrimmar 55.8 32.9 | Whuut
do Camping 101: Herbalism #97905 | Orgrimmar 55.6 39.5
turnin Camping 101: Herbalism #97905 | Orgrimmar 55.6 39.5 | Jandi
do Camping 101: Leatherworking #97906 | Orgrimmar 62.8 44.2
turnin Camping 101: Leatherworking #97906 | Orgrimmar 62.8 44.2 | Karolek
do Camping 101: Skinning #97908 | Orgrimmar 63.4 45.4
turnin Camping 101: Skinning #97908 | Orgrimmar 63.4 45.4 | Thuwd
do Camping 101: Tailoring #96102 | Orgrimmar 62.9 49.2
turnin Camping 101: Tailoring #96102 | Orgrimmar 62.9 49.2 | Snang
turnin Need for a Cure | Durotar 41.5 18.6 | Rhinag
turnin The Hunter's Path #6067 | Mulgore 46.9 59.6 | Yaw Sharpmane
accept The Hunter's Path #6069 | Durotar 56.1 74.2 | Kali Remik
turnin The Hunter's Path #6069 | Durotar 51.8 43.5 | Thotar
do Threat from Below #99052 | Durotar 59.2 17.6
do Taming the Beast #6083 | Durotar 60.3 24.7
turnin Threat from Below #99052 | Durotar 52.2 43.2 | Orgnil Soulscar
turnin Taming the Beast #6083 | Durotar 51.8 43.5 | Thotar
accept Taming the Beast #6082 | Durotar 51.8 43.5 | Thotar
do Taming the Beast #6082 | Durotar 47.6 35.6
turnin Taming the Beast #6082 | Durotar 51.8 43.5 | Thotar
accept Training the Beast #6081 | Durotar 51.8 43.5 | Thotar
turnin Training the Beast #6081 | Orgrimmar 66.0 18.5 | Ormak Grimshot
turnin Call of Fire #2983 | The Barrens 56.0 19.9 | Kranal Fiss
turnin Conscript of the Horde | The Barrens 62.3 19.4 | Kargal Battlescar
accept Call of Fire #98517 | Durotar 54.4 42.6 | Swart
turnin Call of Fire #98517 | Zephras Isle 58.3 78.5 | Sessaria Skystride
accept Call of Fire #1525 | Durotar 38.6 59.0 | Telf Joolam
do Call of Fire #1525 | Durotar 52.7 25.4
turnin Call of Fire #1525 | Durotar 38.6 59.0 | Telf Joolam
accept Call of Fire #1526 | Durotar 38.6 59.0 | Telf Joolam
do Call of Fire #1526 | Durotar 38.7 58.3
turnin Call of Fire #1526 | Durotar 39.0 58.2 | Brazier of the Dormant Flame
accept Call of Fire #1527 | Durotar 39.0 58.2 | Brazier of the Dormant Flame
turnin Call of Fire #1527 | The Barrens 56.0 19.9 | Kranal Fiss
turnin Touch of Weakness #5660 | Undercity 49.0 18.3 | Aelthalyste
accept To Orgrimmar! | Durotar 52.0 43.7 | Kaplak
turnin To Orgrimmar! | Orgrimmar 43.0 53.7 | Shenthul
accept Call of Water #2985 | Durotar 54.4 42.6 | Swart
turnin Call of Water #2985 | The Barrens 65.8 43.8 | Islen Waterseer
accept Satyr Hooves | Durotar 56.3 74.3 | Ula'elek
do Satyr Hooves | Ashenvale 81.3 49.3
turnin Satyr Hooves | Durotar 56.3 74.3 | Ula'elek
accept Brutal Gauntlets | Durotar 56.3 74.3 | Ula'elek
turnin Brutal Gauntlets | Durotar 56.3 74.3 | Ula'elek
accept Your First Riding Raptor | Durotar 55.2 75.6 | Zjolnir
do Your First Riding Raptor | Durotar 55.2 75.6
turnin Your First Riding Raptor | Durotar 55.2 75.6 | Zjolnir
accept Learning to Ride #97200 | Durotar 55.3 75.5 | Xar'Ti
do Learning to Ride #97200 | Durotar 55.3 75.5
turnin Learning to Ride #97200 | Durotar 55.2 75.6 | Zjolnir
accept Swift as the Wind #99201 | Durotar 55.3 75.5 | Xar'Ti
do Swift as the Wind #99201 | Durotar 55.3 75.5
turnin Swift as the Wind #99201 | Durotar 55.2 75.6 | Zjolnir
accept An Epic Ride #99218 | Durotar 55.2 75.6 | Zjolnir
do An Epic Ride #99218 | Durotar 55.2 75.5
turnin An Epic Ride #99218 | Durotar 55.2 75.6 | Zjolnir
accept The Spider God | Durotar 56.0 74.7 | Master Gadrin
do The Spider God | Tanaris 38.7 20.1
turnin The Spider God | Durotar 56.0 74.7 | Master Gadrin
]==] },
{ name = "Mulgore 3-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Mulgore (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept A Humble Task #752 | Mulgore 43.9 76.7 | Chief Hawkwind
accept The Hunt Begins | Mulgore 44.5 77.5 | Grull Hawkwind
do The Hunt Begins | Mulgore 42.8 77.0
turnin The Hunt Begins | Mulgore 44.5 77.5 | Grull Hawkwind
accept Verdant Note | Mulgore 44.5 77.5 | Grull Hawkwind
accept Rune-Inscribed Note | Mulgore 44.5 77.5 | Grull Hawkwind
accept Etched Note | Mulgore 44.5 77.5 | Grull Hawkwind
accept Simple Note | Mulgore 44.5 77.5 | Grull Hawkwind
accept The Hunt Continues | Mulgore 44.5 77.5 | Grull Hawkwind
do The Hunt Continues | Mulgore 42.2 84.1
turnin The Hunt Continues | Mulgore 44.5 77.5 | Grull Hawkwind
accept The Battleboars | Mulgore 44.5 77.5 | Grull Hawkwind
do The Battleboars | Mulgore 50.7 75.8
turnin A Humble Task #752 | Mulgore 48.8 80.9 | Greatmother Hawkwind
accept A Humble Task #753 | Mulgore 48.8 80.9 | Greatmother Hawkwind
do A Humble Task #753 | Mulgore 49.0 81.3
turnin The Battleboars | Mulgore 44.5 77.5 | Grull Hawkwind
turnin A Humble Task #753 | Mulgore 43.9 76.7 | Chief Hawkwind
accept Rites of the Earthmother #755 | Mulgore 43.9 76.7 | Chief Hawkwind
turnin Simple Note | Mulgore 43.8 76.7 | Harutt Thunderhorn
accept A Task Unfinished | Mulgore 39.2 81.2 | Antur Fallow
turnin Rites of the Earthmother #755 | Mulgore 42.5 90.1 | Seer Graytongue
accept Grace of An'she and Mu'sha | Mulgore 42.5 90.1 | Seer Graytongue
accept Rite of Strength | Mulgore 42.5 90.1 | Seer Graytongue
turnin Grace of An'she and Mu'sha | Mulgore 56.6 88.7 | Ritual Fire
do Rite of Strength | Mulgore 56.5 78.7
turnin Verdant Note | Mulgore 44.6 76.6 | Gart Mistrunner
turnin Rune-Inscribed Note | Mulgore 44.6 76.6 | Meela Dawnstrider
turnin Rite of Strength | Mulgore 43.9 76.7 | Chief Hawkwind
accept Rites of the Earthmother #763 | Mulgore 43.9 76.7 | Chief Hawkwind
turnin Etched Note | Mulgore 44.0 76.4 | Lanka Farshot
turnin A Task Unfinished | Mulgore 45.9 64.2 | Innkeeper Kauth
turnin Rites of the Earthmother #763 | Mulgore 46.7 63.4 | Baine Bloodhoof
accept Rite of Vision #767 | Mulgore 46.7 63.4 | Baine Bloodhoof
accept Sharing the Land | Mulgore 46.7 63.4 | Baine Bloodhoof
accept Break Sharptusk! | Mulgore 44.2 77.0 | Brave Windfeather
do Sharing the Land | Mulgore 47.4 73.1
do Break Sharptusk! | Mulgore 61.0 78.0
turnin Break Sharptusk! | Mulgore 44.2 77.0 | Brave Windfeather
turnin Rite of Vision #767 | Mulgore 46.9 61.2 | Zarlman Two-Moons
turnin Sharing the Land | Mulgore 46.7 63.4 | Baine Bloodhoof
accept Rite of Vision #771 | Mulgore 46.9 61.2 | Zarlman Two-Moons
accept Poison Water | Mulgore 47.5 63.6 | Mull Thunderhorn
do Rite of Vision #771 | Mulgore 48.7 68.6
turnin Rite of Vision #771 | Mulgore 46.9 61.2 | Zarlman Two-Moons
accept Rite of Vision #772 | Mulgore 46.9 61.2 | Zarlman Two-Moons
turnin Rite of Vision #772 | Mulgore 34.3 43.3 | Seer Wiserunner
accept Rite of Wisdom | Mulgore 34.3 43.3 | Seer Wiserunner
turnin Rite of Wisdom | Mulgore 58.3 30.7 | Ancestral Spirit
accept Journey into Thunder Bluff | Mulgore 58.3 30.7 | Ancestral Spirit
accept Chakuyak | Mulgore 46.9 59.6 | Yaw Sharpmane
accept Sparring Match | Mulgore 48.4 63.7 | Krang Stonehoof
accept Swoop Hunting | Mulgore 47.7 62.7 | Harken Windtotem
do Sparring Match | Mulgore 48.5 64.0
accept The Great Outdoors #96605 | Mulgore 46.1 67.4 | Kaga Wildhoof
do The Great Outdoors #96605 | Mulgore 46.2 67.3
do Swoop Hunting | Mulgore 44.3 72.0
accept Call of Earth #1519 | Mulgore 44.4 76.8 | Seer Ravenfeather
accept The Adventurer #96659 | Mulgore 43.9 76.7 | Chief Hawkwind
do Chakuyak | Mulgore 39.5 66.2
turnin The Great Outdoors #96605 | Mulgore 46.1 67.4 | Kaga Wildhoof
accept Camping 101: Tailoring #97937 | Mulgore 46.1 67.4 | Kaga Wildhoof
accept Camping 101: Skinning #97936 | Mulgore 46.1 67.4 | Kaga Wildhoof
accept Camping 101: Mining #97935 | Mulgore 46.1 67.4 | Kaga Wildhoof
accept Camping 101: Leatherworking #97934 | Mulgore 46.1 67.4 | Kaga Wildhoof
accept Camping 101: Herbalism #97933 | Mulgore 46.1 67.4 | Kaga Wildhoof
accept Camping 101: Fishing #97932 | Mulgore 46.1 67.4 | Kaga Wildhoof
accept Camping 101: First Aid #97931 | Mulgore 46.1 67.4 | Kaga Wildhoof
accept Camping 101: Engineering #97930 | Mulgore 46.1 67.4 | Kaga Wildhoof
accept Camping 101: Enchanting #97929 | Mulgore 46.1 67.4 | Kaga Wildhoof
accept Camping 101: Blacksmithing #97928 | Mulgore 46.1 67.4 | Kaga Wildhoof
accept Camping 101: Alchemy #97927 | Mulgore 46.1 67.4 | Kaga Wildhoof
turnin The Adventurer #96659 | Mulgore 46.1 67.4 | Kaga Wildhoof
accept Camping 101: Cooking #96661 | Mulgore 46.1 67.4 | Kaga Wildhoof
do Camping 101: First Aid #97931 | Mulgore 46.1 64.0
turnin Camping 101: First Aid #97931 | Mulgore 46.1 64.0 | Vira Younghoof
do Camping 101: Cooking #96661 | Mulgore 44.9 61.7
turnin Camping 101: Cooking #96661 | Mulgore 44.9 61.7 | Pyall Silentstride
do Camping 101: Leatherworking #97934 | Mulgore 44.9 61.5
turnin Camping 101: Leatherworking #97934 | Mulgore 44.9 61.5 | Chaw Stronghide
do Camping 101: Skinning #97936 | Mulgore 45.0 61.4
turnin Camping 101: Skinning #97936 | Mulgore 45.0 61.4 | Yonn Deepcut
turnin Chakuyak | Mulgore 46.9 59.6 | Yaw Sharpmane
turnin Sparring Match | Mulgore 48.4 63.7 | Krang Stonehoof
turnin Swoop Hunting | Mulgore 47.7 62.7 | Harken Windtotem
accept Longwalker Malah | Mulgore 46.7 63.8 | Brave Wildrunner
accept Dangers of the Windfury | Mulgore 46.5 64.9 | Ruul Eagletalon
accept The Ravaged Caravan #749 | Mulgore 54.8 64.3 | Morin Cloudstalker
turnin Longwalker Malah | Mulgore 57.6 63.2 | Malah Longwind
accept Grim Tidings | Mulgore 57.6 63.2 | Malah Longwind
turnin The Ravaged Caravan #749 | Mulgore 51.9 53.4 | Sealed Supply Crate
accept The Ravaged Caravan #751 | Mulgore 51.9 53.4 | Sealed Supply Crate
accept Kyle's Gone Missing! | Mulgore 47.3 57.6 | Ahab Wheathoof
accept Mazzranache | Mulgore 46.2 60.8 | Maur Raincaller
do Kyle's Gone Missing! | Mulgore 46.3 62.3
do Camping 101: Fishing #97932 | Mulgore 44.2 63.8
turnin Camping 101: Fishing #97932 | Mulgore 44.2 63.8 | Uthan Stillwater
do Mazzranache | Mulgore 40.8 65.4
do Dangers of the Windfury | Mulgore 35.7 49.9
turnin Mazzranache | Mulgore 46.2 60.8 | Maur Raincaller
turnin Dangers of the Windfury | Mulgore 46.5 64.9 | Ruul Eagletalon
turnin Grim Tidings | Mulgore 46.7 63.8 | Brave Wildrunner
accept Dwarven Digging | Mulgore 46.7 63.4 | Baine Bloodhoof
accept Our Ancient Enemy | Mulgore 46.7 63.8 | Brave Wildrunner
turnin Our Ancient Enemy | Mulgore 46.7 63.4 | Baine Bloodhoof
accept Drive Them Out | Mulgore 46.7 63.4 | Baine Bloodhoof
do Dwarven Digging | Mulgore 33.1 54.8
accept The Longwalkers | Mulgore 33.1 65.9 | Perith Stormhoof
do The Longwalkers | Mulgore 37.2 64.6
do Poison Water | Mulgore 41.7 67.9
accept Ceasing Operations | Mulgore 54.8 64.3 | Morin Cloudstalker
turnin The Ravaged Caravan #751 | Mulgore 54.8 64.3 | Morin Cloudstalker
accept The Venture Co. | Mulgore 54.8 64.3 | Morin Cloudstalker
accept Supervisor Fizsprocket | Mulgore 54.8 64.3 | Morin Cloudstalker
do The Venture Co. | Mulgore 57.3 53.8
do Supervisor Fizsprocket | Mulgore 61.2 49.3
do Drive Them Out | Mulgore 60.3 60.5
do Call of Earth #1519 | Mulgore 57.2 76.6
turnin The Venture Co. | Mulgore 54.8 64.3 | Morin Cloudstalker
turnin Supervisor Fizsprocket | Mulgore 54.8 64.3 | Morin Cloudstalker
turnin Poison Water | Mulgore 47.5 63.6 | Mull Thunderhorn
accept Winterhoof Cleansing | Mulgore 47.5 63.6 | Mull Thunderhorn
turnin Dwarven Digging | Mulgore 46.7 63.4 | Baine Bloodhoof
turnin Drive Them Out | Mulgore 46.7 63.4 | Baine Bloodhoof
accept The High Chieftain | Mulgore 46.7 63.4 | Baine Bloodhoof
accept Heeding the Call #5928 | Mulgore 47.5 63.0 | Gennia Runetotem
accept Call of Water #2986 | Mulgore 47.4 62.5 | Narm Skychaser
accept Call of Fire #2984 | Mulgore 47.4 62.5 | Narm Skychaser
accept Your First Riding Kodo #96982 | Mulgore 46.6 62.1 | Harb Clawhoof
accept Learning to Ride #97204 | Mulgore 46.8 62.0 | Kar Stormsinger
do Learning to Ride #97204 | Mulgore 46.8 62.0
do Your First Riding Kodo #96982 | Mulgore 46.8 62.0
turnin Learning to Ride #97204 | Mulgore 46.6 62.1 | Harb Clawhoof
turnin Your First Riding Kodo #96982 | Mulgore 46.6 62.1 | Harb Clawhoof
accept Taming the Beast #6061 | Mulgore 46.9 59.6 | Yaw Sharpmane
turnin Kyle's Gone Missing! | Mulgore 47.3 57.6 | Ahab Wheathoof
do Ceasing Operations | Mulgore 56.8 42.8
do Camping 101: Engineering #97930 | Mulgore 58.6 39.4
turnin Camping 101: Engineering #97930 | Mulgore 58.6 39.4 | Twizwick Sprocketgrind
accept A Sacred Burial | Mulgore 57.0 34.6 | Lorekeeper Raintotem
do A Sacred Burial | Mulgore 58.2 30.5
turnin A Sacred Burial | Mulgore 57.0 34.6 | Lorekeeper Raintotem
do Camping 101: Mining #97935 | Thunder Bluff 34.4 57.9
turnin Camping 101: Mining #97935 | Thunder Bluff 34.4 57.9 | Brek Stonehoof
do Camping 101: Blacksmithing #97928 | Thunder Bluff 39.4 56.7
turnin Camping 101: Blacksmithing #97928 | Thunder Bluff 39.4 56.7 | Thrag Stonehoof
do Camping 101: Tailoring #97937 | Thunder Bluff 44.3 44.3
turnin Camping 101: Tailoring #97937 | Thunder Bluff 44.3 44.3 | Vhan
do Camping 101: Enchanting #97929 | Thunder Bluff 44.6 38.5
turnin Camping 101: Enchanting #97929 | Thunder Bluff 44.6 38.5 | Mot Dawnstrider
do Camping 101: Alchemy #97927 | Thunder Bluff 46.7 34.4
turnin Camping 101: Alchemy #97927 | Thunder Bluff 46.7 34.4 | Kray
do Camping 101: Herbalism #97933 | Thunder Bluff 50.0 40.4
turnin Camping 101: Herbalism #97933 | Thunder Bluff 50.0 40.4 | Komin Winterhoof
turnin The Longwalkers | Thunder Bluff 60.3 51.7 | Cairne Bloodhoof
turnin Journey into Thunder Bluff | Thunder Bluff 60.3 51.7 | Cairne Bloodhoof
turnin The High Chieftain | Thunder Bluff 60.3 51.7 | Cairne Bloodhoof
turnin Heeding the Call #5928 | Thunder Bluff 76.5 27.2 | Turak Runetotem
turnin Call of Earth #1519 | Mulgore 44.4 76.8 | Seer Ravenfeather
accept Call of Earth #1520 | Mulgore 44.4 76.8 | Seer Ravenfeather
turnin Call of Earth #1520 | Mulgore 52.0 80.4 | Minor Manifestation of Earth
do Winterhoof Cleansing | Mulgore 51.8 68.4
turnin Winterhoof Cleansing | Mulgore 47.5 63.6 | Mull Thunderhorn
accept Thunderhorn Totem | Mulgore 47.5 63.6 | Mull Thunderhorn
accept The Hunter's Way | Mulgore 46.0 63.4 | Skorn Whitecloud
do Thunderhorn Totem | Mulgore 54.5 62.1
turnin Thunderhorn Totem | Mulgore 47.5 63.6 | Mull Thunderhorn
accept Thunderhorn Cleansing | Mulgore 47.5 63.6 | Mull Thunderhorn
accept Touch of Weakness #5661 | Mulgore 46.2 62.3 | Var'jun
accept Hex of Weakness #5655 | Mulgore 46.2 62.3 | Var'jun
do Thunderhorn Cleansing | Mulgore 44.2 51.1
turnin Thunderhorn Cleansing | Mulgore 47.5 63.6 | Mull Thunderhorn
accept Wildmane Totem | Mulgore 47.5 63.6 | Mull Thunderhorn
turnin Ceasing Operations | Mulgore 54.8 64.3 | Morin Cloudstalker
do Wildmane Totem | Mulgore 59.0 61.9
turnin Wildmane Totem | Mulgore 47.5 63.6 | Mull Thunderhorn
accept Wildmane Cleansing | Mulgore 47.5 63.6 | Mull Thunderhorn
do The Hunter's Way | Mulgore 53.2 41.7
turnin The Hunter's Way | Thunder Bluff 61.5 80.9 | Melor Stonehoof
accept Stronger than Steel | Mulgore 32.5 20.0 | Yorn Grimtotem
accept Zum'rah's Head | Mulgore 32.5 20.7 | Mazu'kon
accept Talkin' bout Toxins, Mon | Mulgore 32.5 20.7 | Mazu'kon
accept An'she's Radiance | Mulgore 32.6 24.2 | Olana Brighthoof
accept Blackmaw Magic #97198 | Mulgore 33.4 22.6 | Muln Earthfury
accept Call of Air #96136 | Mulgore 33.4 22.5 | Alaana Stormwalker
accept Welcome to Azeroth #95350 | Mulgore 33.4 22.5 | Alaana Stormwalker
accept Child of Nature #94911 | Mulgore 33.4 22.6 | Muln Earthfury
accept Defending the Dead | Mulgore 33.4 22.6 | Muln Earthfury
do Stronger than Steel | Mulgore 33.1 13.5
do Talkin' bout Toxins, Mon | Mulgore 33.1 13.4
do Defending the Dead | Mulgore 33.1 13.3
turnin Stronger than Steel | Mulgore 32.5 20.0 | Yorn Grimtotem
turnin Talkin' bout Toxins, Mon | Mulgore 32.5 20.7 | Mazu'kon
turnin Defending the Dead | Mulgore 33.4 22.6 | Muln Earthfury
accept The Broodmother | Mulgore 33.4 22.6 | Muln Earthfury
accept A Donation of Mageweave #99198 | Mulgore 34.2 22.4 | Oura Stormspinner
accept A Donation of Silk #99197 | Mulgore 34.2 22.4 | Oura Stormspinner
accept A Donation of Wool #99196 | Mulgore 34.2 22.4 | Oura Stormspinner
accept The Coldbringer's Eye #97196 | Mulgore 34.6 23.0 | Sutara Plainstalker
accept Crystalline Elements | Mulgore 35.0 22.1 | Mayena Earthseeker
do Wildmane Cleansing | Mulgore 42.7 25.0
turnin Wildmane Cleansing | Mulgore 47.5 63.6 | Mull Thunderhorn
accept Thunderhorn's Report | Mulgore 47.5 63.6 | Mull Thunderhorn
do Taming the Beast #6061 | Mulgore 40.8 65.4
turnin Taming the Beast #6061 | Mulgore 46.9 59.6 | Yaw Sharpmane
accept Taming the Beast #6087 | Mulgore 46.9 59.6 | Yaw Sharpmane
do Taming the Beast #6087 | Mulgore 46.0 52.4
turnin Taming the Beast #6087 | Mulgore 46.9 59.6 | Yaw Sharpmane
accept Taming the Beast #6088 | Mulgore 46.9 59.6 | Yaw Sharpmane
do Taming the Beast #6088 | Mulgore 48.6 50.2
turnin Taming the Beast #6088 | Mulgore 46.9 59.6 | Yaw Sharpmane
accept Training the Beast #6089 | Mulgore 46.9 59.6 | Yaw Sharpmane
turnin Thunderhorn's Report | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
turnin Child of Nature #94911 | Thunder Bluff 76.5 27.2 | Turak Runetotem
turnin Training the Beast #6089 | Thunder Bluff 57.3 89.8 | Holt Thunderhorn
do Crystalline Elements | Un'Goro Crater 48.0 6.0
do Blackmaw Magic #97198 | Azshara 38.6 33.2
do An'she's Radiance | Desolace 29.1 62.5
do Zum'rah's Head | Tanaris 38.7 20.1
turnin Call of Air #96136 | Thousand Needles 53.5 42.6 | Prate Cloudseer
turnin Welcome to Azeroth #95350 | Orgrimmar 31.7 37.8 | Thrall
turnin Hex of Weakness #5655 | Orgrimmar 35.6 87.8 | Ur'kyo
do The Coldbringer's Eye #97196 | The Barrens 49.0 93.9
turnin Call of Water #2986 | The Barrens 65.8 43.8 | Islen Waterseer
turnin Call of Fire #2984 | The Barrens 56.0 19.9 | Kranal Fiss
do A Donation of Wool #99196 | Stonetalon Mountains 73.1 60.0
do A Donation of Silk #99197 | Stonetalon Mountains 73.1 60.0
do A Donation of Mageweave #99198 | Dustwallow Marsh 55.5 62.6
do The Broodmother | Mulgore 33.7 6.8
turnin Zum'rah's Head | Mulgore 32.5 20.7 | Mazu'kon
turnin Crystalline Elements | Mulgore 35.0 22.1 | Mayena Earthseeker
turnin The Coldbringer's Eye #97196 | Mulgore 34.6 23.0 | Sutara Plainstalker
turnin A Donation of Wool #99196 | Mulgore 34.2 22.4 | Oura Stormspinner
turnin A Donation of Silk #99197 | Mulgore 34.2 22.4 | Oura Stormspinner
turnin A Donation of Mageweave #99198 | Mulgore 34.2 22.4 | Oura Stormspinner
turnin Blackmaw Magic #97198 | Mulgore 33.4 22.6 | Muln Earthfury
turnin The Broodmother | Mulgore 33.4 22.6 | Muln Earthfury
turnin An'she's Radiance | Mulgore 32.6 24.2 | Olana Brighthoof
turnin Touch of Weakness #5661 | Undercity 49.0 18.3 | Aelthalyste
accept Swift as the Wind #99202 | Mulgore 46.8 62.0 | Kar Stormsinger
do Swift as the Wind #99202 | Mulgore 46.8 62.0
turnin Swift as the Wind #99202 | Mulgore 46.6 62.1 | Harb Clawhoof
accept An Epic Ride #99217 | Mulgore 46.6 62.1 | Harb Clawhoof
do An Epic Ride #99217 | Mulgore 46.6 62.1
turnin An Epic Ride #99217 | Mulgore 46.6 62.1 | Harb Clawhoof
]==] },
{ name = "The Barrens 14-54 quests (Alliance)", faction = "A", text = [==[
# Zone guide for The Barrens (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Samophlange #894 | The Barrens 63.0 37.2 | Sputtervalve
accept Southsea Freebooters | The Barrens 62.7 36.2 | Gazlowe
accept Parts and Pieces | The Barrens 63.1 36.3 | Wrenix the Wretched
accept WANTED: Baron Longshore | The Barrens 62.6 37.5 | WANTED
accept Root Samples | The Barrens 62.4 37.6 | Mebok Mizzyrix
do Parts and Pieces | The Barrens 62.0 44.2
do WANTED: Baron Longshore | The Barrens 64.2 47.1
do Southsea Freebooters | The Barrens 62.9 44.0
turnin Parts and Pieces | The Barrens 63.1 36.3 | Wrenix the Wretched
turnin WANTED: Baron Longshore | The Barrens 62.7 36.2 | Gazlowe
turnin Southsea Freebooters | The Barrens 62.7 36.2 | Gazlowe
accept The Missing Shipment #890 | The Barrens 62.7 36.2 | Gazlowe
turnin The Missing Shipment #890 | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
accept The Missing Shipment #892 | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
accept Miner's Fortune | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
accept Raptor Horns | The Barrens 62.4 37.6 | Mebok Mizzyrix
do Raptor Horns | The Barrens 60.2 32.2
do Miner's Fortune | The Barrens 60.2 3.5
accept Ignition | The Barrens 56.5 7.4 | Wizzlecrank's Shredder
do Ignition | The Barrens 56.3 8.6
turnin Ignition | The Barrens 56.5 7.4 | Wizzlecrank's Shredder
accept The Escape #863 | The Barrens 56.5 7.4 | Wizzlecrank's Shredder
do The Escape #863 | The Barrens 55.4 7.7
turnin Samophlange #894 | The Barrens 52.4 11.6 | Control Console
accept Samophlange #900 | The Barrens 52.4 11.6 | Control Console
do Samophlange #900 | The Barrens 52.3 11.6
turnin Samophlange #900 | The Barrens 52.4 11.6 | Control Console
accept Samophlange #901 | The Barrens 52.4 11.6 | Control Console
do Samophlange #901 | The Barrens 52.8 10.4
turnin Samophlange #901 | The Barrens 52.4 11.6 | Control Console
accept Samophlange #902 | The Barrens 52.4 11.6 | Control Console
turnin The Missing Shipment #892 | The Barrens 62.7 36.2 | Gazlowe
turnin Raptor Horns | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Smart Drinks | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Stolen Booty | The Barrens 62.7 36.2 | Gazlowe
accept Trouble at the Docks | The Barrens 63.1 37.6 | Crane Operator Bigglefuzz
do Stolen Booty | The Barrens 63.6 49.2
do Root Samples | The Barrens 62.3 49.8
turnin Root Samples | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin Stolen Booty | The Barrens 62.7 36.2 | Gazlowe
turnin Miner's Fortune | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
turnin The Escape #863 | The Barrens 63.0 37.2 | Sputtervalve
turnin Samophlange #902 | The Barrens 63.0 37.2 | Sputtervalve
accept WANTED: Bruuz | The Barrens 62.6 37.5 | WANTED
accept Deepmoss Spider Eggs | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Ziz Fizziks | The Barrens 63.0 37.2 | Sputtervalve
accept Further Instructions #1095 | The Barrens 63.0 37.2 | Sputtervalve
do Smart Drinks | The Barrens 49.3 33.8
do Trouble at the Docks | The Barrens 46.5 35.5
accept Deviate Eradication | The Barrens 46.0 35.7 | Ebru
accept Deviate Hides | The Barrens 46.0 35.7 | Nalpak
do Deviate Hides | The Barrens 46.2 34.6
turnin Deviate Hides | The Barrens 46.0 35.7 | Nalpak
do Deviate Eradication | The Barrens 46.0 36.5
turnin Deviate Eradication | The Barrens 46.0 35.7 | Ebru
accept Stepping Stones | The Barrens 46.4 73.8 | Nailed Plank
turnin Stepping Stones | Stonetalon Mountains 40.8 52.6 | Pocket Litter
do Deepmoss Spider Eggs | Stonetalon Mountains 53.2 74.7
turnin Ziz Fizziks | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
turnin Further Instructions #1095 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
accept Blueleaf Tubers | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin Smart Drinks | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin Deepmoss Spider Eggs | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Passage to Booty Bay | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
turnin Passage to Booty Bay | Stranglethorn Vale 27.4 74.1 | Caravaneer Ruzzgot
accept Parts for Kravel | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
turnin Trouble at the Docks | The Barrens 63.1 37.6 | Crane Operator Bigglefuzz
accept Gnome Engineering #3634 | The Barrens 62.7 36.3 | Tinkerwiz
accept Goblin Engineering #3633 | The Barrens 62.7 36.3 | Tinkerwiz
accept Goblin Sponsorship #1180 | The Barrens 62.7 36.2 | Gazlowe
accept Summon Felsteed #4490 | The Barrens 62.6 35.5 | Strahad Farsan
turnin Summon Felsteed #4490 | The Barrens 62.6 35.5 | Strahad Farsan
accept The Completed Orb of Noh'Orahil | The Barrens 62.5 35.4 | Menara Voidrender
do The Completed Orb of Noh'Orahil | The Barrens 62.5 35.4
turnin The Completed Orb of Noh'Orahil | The Barrens 62.5 35.4 | Menara Voidrender
accept The Completed Orb of Dar'Orahil | The Barrens 62.5 35.4 | Menara Voidrender
do The Completed Orb of Dar'Orahil | The Barrens 62.5 35.4
turnin The Completed Orb of Dar'Orahil | The Barrens 62.5 35.4 | Menara Voidrender
accept Shard of a Felhound | The Barrens 62.6 35.3 | Acolyte Wytula
accept Shard of an Infernal | The Barrens 62.6 35.2 | Acolyte Magaz
turnin Goblin Engineering #3633 | Tanaris 52.5 27.3 | Nixx Sprocketspring
turnin Parts for Kravel | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Goblin Sponsorship #1180 | Stranglethorn Vale 26.4 73.6 | Wharfmaster Lozgil
accept The Affray | The Barrens 68.6 49.2 | Klannoc Macleod
do The Affray | The Barrens 68.6 48.7
turnin The Affray | The Barrens 68.6 49.2 | Klannoc Macleod
accept The Windwatcher | The Barrens 68.6 49.2 | Klannoc Macleod
accept Cleansed Water Returns to Felwood | The Barrens 65.8 43.8 | Islen Waterseer
do WANTED: Bruuz | The Barrens 65.3 39.2
accept Volcanic Activity | The Barrens 62.4 38.7 | Liv Rizzlefix
accept Chol'aruk the Ravener #97005 | The Barrens 61.9 39.4 | Bainham
accept What Is Love? | The Barrens 49.3 57.1 | Takar the Seer
accept Heartswood | The Barrens 49.3 57.1 | Takar the Seer
accept Willix the Importer | The Barrens 42.9 90.2 | Willix the Importer
accept Mortality Wanes | The Barrens 42.9 90.2 | Heralath Fallowbrook
do Blueleaf Tubers | The Barrens 42.9 90.2
do Mortality Wanes | The Barrens 42.9 90.2
do Willix the Importer | The Barrens 42.9 90.2
turnin Willix the Importer | The Barrens 42.9 90.2 | Willix the Importer
accept Scourge of the Downs | The Barrens 49.0 93.9 | Belnistrasz
turnin Scourge of the Downs | The Barrens 49.0 93.9 | Belnistrasz
accept Extinguishing the Idol | The Barrens 49.0 93.9 | Belnistrasz
accept A Host of Evil | The Barrens 49.0 94.9 | Myriam Moonsinger
do A Host of Evil | The Barrens 48.6 95.2
turnin A Host of Evil | The Barrens 49.0 94.9 | Myriam Moonsinger
do Extinguishing the Idol | The Barrens 50.9 92.9
turnin Extinguishing the Idol | The Barrens 49.0 93.9 | Belnistrasz's Brazier
do What Is Love? | Ashenvale 26.6 22.0
do Heartswood | Ashenvale 31.6 31.6
do Volcanic Activity | Un'Goro Crater 49.4 47.8
turnin Cleansed Water Returns to Felwood | Felwood 51.2 82.1 | Greta Mosshoof
accept In Nightmares #3370 | The Barrens 48.2 32.8 | Falla Sagewind
do Chol'aruk the Ravener #97005 | The Barrens 57.5 27.1
accept Fragments of the Orb of Orahil | The Barrens 62.5 35.4 | Menara Voidrender
accept The Completed Robe | The Barrens 62.5 35.4 | Menara Voidrender
do The Completed Robe | The Barrens 62.5 35.4
turnin The Completed Robe | The Barrens 62.5 35.4 | Menara Voidrender
accept Components for the Enchanted Gold Bloodrobe #4781 | The Barrens 62.5 35.4 | Menara Voidrender
accept The Binding #1795 | The Barrens 62.6 35.5 | Strahad Farsan
do The Binding #1795 | The Barrens 62.6 35.3
turnin The Binding #1795 | The Barrens 62.6 35.5 | Strahad Farsan
accept Tome of the Cabal #1758 | The Barrens 62.6 35.5 | Strahad Farsan
turnin WANTED: Bruuz | The Barrens 62.7 36.2 | Gazlowe
turnin Blueleaf Tubers | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin Volcanic Activity | The Barrens 62.4 38.7 | Liv Rizzlefix
turnin Chol'aruk the Ravener #97005 | The Barrens 61.9 39.4 | Bainham
do Components for the Enchanted Gold Bloodrobe #4781 | The Barrens 45.3 54.3
turnin Mortality Wanes | Darnassus 69.5 67.8 | Treshala Fallowbrook
turnin In Nightmares #3370 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
turnin Components for the Enchanted Gold Bloodrobe #4781 | Stranglethorn Vale 28.7 76.9 | Xizk Goodstitch
turnin The Windwatcher | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin Gnome Engineering #3634 | Ironforge 69.6 50.3 | Tinkmaster Overspark
turnin Tome of the Cabal #1758 | Ironforge 74.2 9.4 | Krom Stoutarm
turnin What Is Love? | Stormwind City 39.2 85.2 | Gakin the Darkbinder
turnin Heartswood | Stormwind City 39.2 85.2 | Gakin the Darkbinder
accept Components for the Enchanted Gold Bloodrobe #4783 | The Barrens 62.5 35.4 | Menara Voidrender
do Components for the Enchanted Gold Bloodrobe #4783 | Desolace 75.3 23.7
do Shard of a Felhound | Desolace 51.4 68.0
do Shard of an Infernal | Desolace 54.2 80.9
do Fragments of the Orb of Orahil | Desolace 80.3 77.0
turnin Fragments of the Orb of Orahil | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Shard of an Infernal | The Barrens 62.5 35.4 | Menara Voidrender
turnin Shard of a Felhound | The Barrens 62.5 35.4 | Menara Voidrender
turnin Components for the Enchanted Gold Bloodrobe #4783 | The Barrens 62.5 35.4 | Menara Voidrender
]==] },
{ name = "The Barrens 13-33 quests (Horde)", faction = "H", text = [==[
# Zone guide for The Barrens (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Crossroads Conscription | The Barrens 62.3 19.4 | Kargal Battlescar
accept The Demon Seed | The Barrens 62.3 20.1 | Ak'Zeloth
accept Path of Defense | The Barrens 61.4 21.1 | Uzzek
accept Samophlange #894 | The Barrens 63.0 37.2 | Sputtervalve
accept Southsea Freebooters | The Barrens 62.7 36.2 | Gazlowe
accept Parts and Pieces | The Barrens 63.1 36.3 | Wrenix the Wretched
accept WANTED: Baron Longshore | The Barrens 62.6 37.5 | WANTED
accept Root Samples | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Chen's Empty Keg #821 | The Barrens 62.3 38.4 | Brewmaster Drohn
turnin Crossroads Conscription | The Barrens 52.2 31.0 | Sergra Darkthorn
accept Wharfmaster Dizzywig #1492 | The Barrens 51.4 30.2 | Apothecary Helbrim
accept Disrupt the Attacks | The Barrens 51.5 30.9 | Thork
accept Plainstrider Menace | The Barrens 52.2 31.0 | Sergra Darkthorn
accept Raptor Thieves | The Barrens 51.9 30.3 | Gazrog
accept The Forgotten Pools | The Barrens 52.3 31.9 | Tonga Runetotem
accept Supplies for the Crossroads | The Barrens 51.5 30.9 | Thork
accept Fungal Spores | The Barrens 51.4 30.2 | Apothecary Helbrim
accept Harpy Raiders | The Barrens 51.6 30.9 | Darsok Swiftdagger
do Plainstrider Menace | The Barrens 53.0 33.0
accept Meats to Orgrimmar | The Barrens 52.6 29.8 | Zargh
do Disrupt the Attacks | The Barrens 54.7 27.1
do Supplies for the Crossroads | The Barrens 58.5 27.3
do Raptor Thieves | The Barrens 59.9 17.4
accept Call of Fire #1524 | The Barrens 56.0 19.9 | Kranal Fiss
do The Demon Seed | The Barrens 48.0 19.1
do Fungal Spores | The Barrens 45.3 22.1
do The Forgotten Pools | The Barrens 45.1 22.5
accept Centaur Bracers | The Barrens 45.3 28.4 | Regthar Deathgate
accept Kolkar Leaders | The Barrens 45.3 28.4 | Regthar Deathgate
do Centaur Bracers | The Barrens 42.3 26.6
do Kolkar Leaders | The Barrens 42.8 23.5
do Harpy Raiders | The Barrens 41.5 19.1
turnin Centaur Bracers | The Barrens 45.3 28.4 | Regthar Deathgate
turnin Kolkar Leaders | The Barrens 45.3 28.4 | Regthar Deathgate
accept Verog the Dervish | The Barrens 45.3 28.4 | Regthar Deathgate
accept A Bundle of Hides | The Barrens 51.2 29.0 | Jahan Hawkwing
turnin Meats to Orgrimmar | The Barrens 51.5 30.3 | Devrak
accept Ride to Orgrimmar | The Barrens 51.5 30.3 | Devrak
turnin A Bundle of Hides | The Barrens 51.5 30.3 | Devrak
accept Ride to Thunder Bluff | The Barrens 51.5 30.3 | Devrak
turnin Plainstrider Menace | The Barrens 52.2 31.0 | Sergra Darkthorn
turnin Disrupt the Attacks | The Barrens 51.5 30.9 | Thork
turnin Supplies for the Crossroads | The Barrens 51.5 30.9 | Thork
turnin Raptor Thieves | The Barrens 51.9 30.3 | Gazrog
turnin Fungal Spores | The Barrens 51.4 30.2 | Apothecary Helbrim
accept Gathering the Cure #6128 | The Barrens 52.3 31.9 | Tonga Runetotem
turnin The Forgotten Pools | The Barrens 52.3 31.9 | Tonga Runetotem
turnin Harpy Raiders | The Barrens 51.6 30.9 | Darsok Swiftdagger
accept The Zhevra | The Barrens 52.2 31.0 | Sergra Darkthorn
accept Apothecary Zamah | The Barrens 51.4 30.2 | Apothecary Helbrim
accept The Disruption Ends | The Barrens 51.5 30.9 | Thork
accept Harpy Lieutenants | The Barrens 51.6 30.9 | Darsok Swiftdagger
accept The Stagnant Oasis | The Barrens 52.3 31.9 | Tonga Runetotem
accept Stolen Silver | The Barrens 51.9 30.3 | Gazrog
accept Consumed by Hatred | The Barrens 52.0 31.6 | Mankrik
accept Lost in Battle | The Barrens 52.0 31.6 | Mankrik
do The Zhevra | The Barrens 49.7 36.4
do Verog the Dervish | The Barrens 53.1 41.7
do The Stagnant Oasis | The Barrens 55.6 42.8
do Lost in Battle | The Barrens 49.3 50.3
do Consumed by Hatred | The Barrens 53.4 53.6
do Stolen Silver | The Barrens 58.0 53.9
do Root Samples | The Barrens 62.3 49.8
do Parts and Pieces | The Barrens 62.0 44.2
do WANTED: Baron Longshore | The Barrens 64.2 47.1
do Southsea Freebooters | The Barrens 62.9 44.0
accept Trouble at the Docks | The Barrens 63.1 37.6 | Crane Operator Bigglefuzz
turnin Parts and Pieces | The Barrens 63.1 36.3 | Wrenix the Wretched
turnin WANTED: Baron Longshore | The Barrens 62.7 36.2 | Gazlowe
turnin Southsea Freebooters | The Barrens 62.7 36.2 | Gazlowe
turnin Wharfmaster Dizzywig #1492 | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
accept The Missing Shipment #890 | The Barrens 62.7 36.2 | Gazlowe
accept Miner's Fortune | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
turnin Root Samples | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Raptor Horns | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept The Guns of Northwatch | The Barrens 62.3 39.0 | Captain Thalo'thas Brightsun
turnin The Missing Shipment #890 | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
accept The Missing Shipment #892 | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
do Raptor Horns | The Barrens 60.2 32.2
do The Disruption Ends | The Barrens 58.9 27.4
turnin The Demon Seed | The Barrens 62.3 20.1 | Ak'Zeloth
do Miner's Fortune | The Barrens 61.9 5.6
accept Ignition | The Barrens 56.5 7.4 | Wizzlecrank's Shredder
do Ignition | The Barrens 56.3 8.6
turnin Ignition | The Barrens 56.5 7.4 | Wizzlecrank's Shredder
accept The Escape #863 | The Barrens 56.5 7.4 | Wizzlecrank's Shredder
do The Escape #863 | The Barrens 55.4 7.7
turnin Samophlange #894 | The Barrens 52.4 11.6 | Control Console
accept Samophlange #900 | The Barrens 52.4 11.6 | Control Console
do Samophlange #900 | The Barrens 52.3 11.6
turnin Samophlange #900 | The Barrens 52.4 11.6 | Control Console
accept Samophlange #901 | The Barrens 52.4 11.6 | Control Console
do Samophlange #901 | The Barrens 52.8 10.4
turnin Samophlange #901 | The Barrens 52.4 11.6 | Control Console
accept Samophlange #902 | The Barrens 52.4 11.6 | Control Console
accept Bruised Pride and Lion Hides | The Barrens 43.8 12.2 | Vrang Wildgore
accept Vrang's Game | The Barrens 43.8 12.2 | Vrang Wildgore
do Bruised Pride and Lion Hides | The Barrens 44.5 14.1
do Vrang's Game | The Barrens 44.7 13.5
turnin Bruised Pride and Lion Hides | The Barrens 43.8 12.2 | Vrang Wildgore
turnin Vrang's Game | The Barrens 43.8 12.2 | Vrang Wildgore
accept The Hermit Tanner | The Barrens 43.8 12.2 | Vrang Wildgore
turnin The Hermit Tanner | The Barrens 42.0 11.4 | Walton
accept Trouble in the Valley | The Barrens 42.0 11.4 | Walton
do Harpy Lieutenants | The Barrens 39.6 11.7
do Trouble in the Valley | The Barrens 41.8 15.8
turnin Verog the Dervish | The Barrens 45.3 28.4 | Regthar Deathgate
accept Hezrul Bloodmark | The Barrens 45.3 28.4 | Regthar Deathgate
turnin The Zhevra | The Barrens 52.2 31.0 | Sergra Darkthorn
turnin The Stagnant Oasis | The Barrens 52.3 31.9 | Tonga Runetotem
turnin Consumed by Hatred | The Barrens 52.0 31.6 | Mankrik
turnin Stolen Silver | The Barrens 51.9 30.3 | Gazrog
turnin Lost in Battle | The Barrens 52.0 31.6 | Mankrik
turnin The Disruption Ends | The Barrens 51.5 30.9 | Thork
turnin Harpy Lieutenants | The Barrens 51.6 30.9 | Darsok Swiftdagger
accept Prowlers of the Barrens | The Barrens 52.2 31.0 | Sergra Darkthorn
accept Altered Beings | The Barrens 52.3 31.9 | Tonga Runetotem
accept Report to Kadrak #6541 | The Barrens 51.5 30.9 | Thork
accept Her Name Is Olgra | The Barrens 52.0 31.6 | Mankrik
accept Serena Bloodfeather | The Barrens 51.6 30.9 | Darsok Swiftdagger
accept Egg Hunt | The Barrens 51.1 29.6 | Korran
do Altered Beings | The Barrens 48.0 40.0
do Hezrul Bloodmark | The Barrens 46.0 41.1
do Prowlers of the Barrens | The Barrens 43.4 35.3
accept Deviate Eradication | The Barrens 46.0 35.7 | Ebru
accept Deviate Hides | The Barrens 46.0 35.7 | Nalpak
do Deviate Hides | The Barrens 46.2 34.6
turnin Deviate Hides | The Barrens 46.0 35.7 | Nalpak
do Deviate Eradication | The Barrens 46.0 36.5
turnin Deviate Eradication | The Barrens 46.0 35.7 | Ebru
do Trouble at the Docks | The Barrens 46.5 35.5
turnin Altered Beings | The Barrens 52.3 31.9 | Tonga Runetotem
turnin Prowlers of the Barrens | The Barrens 52.2 31.0 | Sergra Darkthorn
accept Mura Runetotem | The Barrens 52.3 31.9 | Tonga Runetotem
accept Echeyakee | The Barrens 52.2 31.0 | Sergra Darkthorn
accept Hamuul Runetotem | The Barrens 52.3 31.9 | Tonga Runetotem
accept Chol'aruk the Ravener #97003 | The Barrens 52.6 29.1 | Gur'ak
do Echeyakee | The Barrens 55.9 17.2
turnin Report to Kadrak #6541 | The Barrens 48.1 5.4 | Kadrak
accept The Warsong Reports | The Barrens 48.1 5.4 | Kadrak
turnin Trouble in the Valley | The Barrens 42.0 11.4 | Walton
accept Unwelcome Guests | The Barrens 42.0 11.4 | Walton
do Unwelcome Guests | The Barrens 41.9 11.4
turnin Unwelcome Guests | The Barrens 42.0 11.4 | Walton
do Serena Bloodfeather | The Barrens 39.2 12.2
accept Avenge My Village | The Barrens 35.2 27.8 | Makaba Flathoof
accept Kaya's Alive | The Barrens 35.2 27.8 | Makaba Flathoof
accept Goblin Invaders | The Barrens 35.3 27.9 | Seereth Stonebreak
turnin Hezrul Bloodmark | The Barrens 45.3 28.4 | Regthar Deathgate
accept Counterattack! | The Barrens 45.3 28.4 | Regthar Deathgate
do Counterattack! | The Barrens 44.5 28.2
turnin Counterattack! | The Barrens 45.3 28.4 | Regthar Deathgate
turnin Echeyakee | The Barrens 52.2 31.0 | Sergra Darkthorn
turnin Serena Bloodfeather | The Barrens 51.6 30.9 | Darsok Swiftdagger
accept The Angry Scytheclaws | The Barrens 52.2 31.0 | Sergra Darkthorn
accept Letter to Jin'Zil | The Barrens 51.6 30.9 | Darsok Swiftdagger
do The Angry Scytheclaws | The Barrens 52.6 46.1
do Her Name Is Olgra | The Barrens 50.3 47.9
turnin The Angry Scytheclaws | The Barrens 52.2 31.0 | Sergra Darkthorn
accept News of Dogran #1510 | The Barrens 51.9 30.3 | Gazrog
turnin Her Name Is Olgra | The Barrens 52.0 31.6 | Mankrik
accept Jorn Skyseer | The Barrens 52.2 31.0 | Sergra Darkthorn
accept Dig Rat Stew | The Barrens 55.3 31.8 | Grub
turnin The Missing Shipment #892 | The Barrens 62.7 36.2 | Gazlowe
turnin Raptor Horns | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Smart Drinks | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept WANTED: Bruuz | The Barrens 62.6 37.5 | WANTED
turnin The Escape #863 | The Barrens 63.0 37.2 | Sputtervalve
turnin Samophlange #902 | The Barrens 63.0 37.2 | Sputtervalve
accept Wenikee Boltbucket | The Barrens 63.0 37.2 | Sputtervalve
accept Plundering the Plunderers | The Barrens 63.1 36.3 | Wrenix the Wretched
accept Stolen Booty | The Barrens 62.7 36.2 | Gazlowe
accept Deepmoss Spider Eggs | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Ziz Fizziks | The Barrens 63.0 37.2 | Sputtervalve
turnin Trouble at the Docks | The Barrens 63.1 37.6 | Crane Operator Bigglefuzz
turnin Miner's Fortune | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
do WANTED: Bruuz | The Barrens 65.3 39.2
accept Call of Water #1530 | The Barrens 65.8 43.8 | Islen Waterseer
do Plundering the Plunderers | The Barrens 64.8 45.5
do Stolen Booty | The Barrens 63.6 49.2
accept Free From the Hold | The Barrens 62.0 55.0 | Gilthares Firebough
do The Guns of Northwatch | The Barrens 61.4 53.1
do Free From the Hold | The Barrens 62.3 39.1
turnin The Guns of Northwatch | The Barrens 62.3 39.0 | Captain Thalo'thas Brightsun
accept Further Instructions #1095 | The Barrens 63.0 37.2 | Sputtervalve
turnin Free From the Hold | The Barrens 62.3 39.0 | Captain Thalo'thas Brightsun
accept Blueleaf Tubers | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin Plundering the Plunderers | The Barrens 63.1 36.3 | Wrenix the Wretched
turnin WANTED: Bruuz | The Barrens 62.7 36.2 | Gazlowe
turnin Stolen Booty | The Barrens 62.7 36.2 | Gazlowe
do Chen's Empty Keg #821 | The Barrens 61.6 32.7
turnin Jorn Skyseer | The Barrens 44.9 59.1 | Jorn Skyseer
accept Ishamuhale | The Barrens 44.9 59.1 | Jorn Skyseer
accept Trial at the Field of Giants | The Barrens 44.7 59.4 | Ruga Ragetotem
accept Wrongly Blamed, Justly Corrected | The Barrens 44.6 59.3 | Grunt Logmar
accept Dogran's Captivity | The Barrens 44.6 59.3 | Grunt Logmar
accept Tribes at War | The Barrens 44.6 59.3 | Mangletooth
accept Journey to the Crossroads #854 | The Barrens 44.9 58.6 | Kirge Sternhorn
accept Weapons of Choice | The Barrens 45.1 57.7 | Tatternack Steelforge
do Tribes at War | The Barrens 43.5 55.2
turnin Dogran's Captivity | The Barrens 43.3 47.9 | Grunt Dogran
accept Love's Gift | The Barrens 43.3 47.9 | Grunt Dogran
turnin Tribes at War | The Barrens 44.6 59.3 | Mangletooth
accept Blood Shards of Agamaggan | The Barrens 44.6 59.3 | Mangletooth
do Blood Shards of Agamaggan | The Barrens 45.3 54.2
turnin Blood Shards of Agamaggan | The Barrens 44.6 59.3 | Mangletooth
accept Betrayal from Within #879 | The Barrens 44.6 59.3 | Mangletooth
do Egg Hunt | The Barrens 44.9 69.4
accept ... and that note you found #79007 | The Barrens 46.4 73.9 | Burned-Out Remains
accept Gann's Reclamation | The Barrens 45.9 77.0 | Gann Stonespire
do Gann's Reclamation | The Barrens 47.0 84.1
turnin Gann's Reclamation | The Barrens 45.9 77.0 | Gann Stonespire
accept Revenge of Gann #846 | The Barrens 45.9 77.0 | Gann Stonespire
do Dig Rat Stew | The Barrens 49.4 83.9
do Revenge of Gann #846 | The Barrens 49.2 84.1
turnin Revenge of Gann #846 | The Barrens 45.9 77.0 | Gann Stonespire
accept Revenge of Gann #849 | The Barrens 45.9 77.0 | Gann Stonespire
do Weapons of Choice | The Barrens 45.4 79.9
do Betrayal from Within #879 | The Barrens 40.2 80.5
do Revenge of Gann #849 | The Barrens 47.0 85.6
turnin Revenge of Gann #849 | The Barrens 45.9 77.0 | Gann Stonespire
accept Field to Clear | The Barrens 47.9 77.6 | Sulhasa
do Field to Clear | The Barrens 48.7 76.5
do Wrongly Blamed, Justly Corrected | The Barrens 49.1 77.0
turnin Field to Clear | The Barrens 47.9 77.6 | Sulhasa
accept The Tear of the Moons | The Barrens 49.0 86.3 | Feegly the Exiled
do The Tear of the Moons | The Barrens 49.1 84.2
turnin The Tear of the Moons | The Barrens 49.0 86.3 | Feegly the Exiled
turnin Call of Water #1530 | The Barrens 43.4 77.4 | Brine
accept Call of Water #1535 | The Barrens 43.4 77.4 | Brine
do Call of Water #1535 | The Barrens 44.3 76.8
turnin Call of Water #1535 | The Barrens 43.4 77.4 | Brine
accept Call of Water #1534 | The Barrens 43.4 77.4 | Brine
do Trial at the Field of Giants | The Barrens 43.5 69.4
turnin Trial at the Field of Giants | The Barrens 44.7 59.4 | Ruga Ragetotem
accept Speak with Thun'grim | The Barrens 44.7 59.4 | Ruga Ragetotem
turnin Weapons of Choice | The Barrens 45.1 57.7 | Tatternack Steelforge
turnin Wrongly Blamed, Justly Corrected | The Barrens 44.6 59.3 | Grunt Logmar
turnin Betrayal from Within #879 | The Barrens 44.6 59.3 | Mangletooth
accept Betrayal from Within #906 | The Barrens 44.6 59.3 | Mangletooth
turnin Dig Rat Stew | The Barrens 55.3 31.8 | Grub
do Ishamuhale | The Barrens 59.8 30.6
accept Brutal Hauberk | The Barrens 57.2 30.3 | Thun'grim Firegaze
turnin Brutal Hauberk | The Barrens 57.2 30.3 | Thun'grim Firegaze
accept Velora Nitely and the Brutal Legguards | The Barrens 57.2 30.3 | Thun'grim Firegaze
accept Orm Stonehoof and the Brutal Helm | The Barrens 57.2 30.3 | Thun'grim Firegaze
accept Ula'elek and the Brutal Gauntlets | The Barrens 57.2 30.3 | Thun'grim Firegaze
turnin Speak with Thun'grim | The Barrens 57.2 30.3 | Thun'grim Firegaze
do Chol'aruk the Ravener #97003 | The Barrens 57.5 27.1
turnin Wenikee Boltbucket | The Barrens 49.0 11.2 | Wenikee Boltbucket
accept Nugget Slugs | The Barrens 49.0 11.2 | Wenikee Boltbucket
accept Mission: Possible But Not Probable | The Barrens 55.4 5.6 | Taskmaster Fizzule
do Mission: Possible But Not Probable | The Barrens 54.8 5.6
do Nugget Slugs | The Barrens 56.4 8.7
turnin Nugget Slugs | The Barrens 49.0 11.2 | Wenikee Boltbucket
accept Rilli Greasygob | The Barrens 49.0 11.2 | Wenikee Boltbucket
turnin Egg Hunt | The Barrens 51.1 29.6 | Korran
turnin Journey to the Crossroads #854 | The Barrens 51.5 30.9 | Thork
turnin Betrayal from Within #906 | The Barrens 51.5 30.9 | Thork
accept Nether-lace Garment | The Barrens 52.2 31.7 | Kil'hala
turnin Nether-lace Garment | The Barrens 52.2 31.7 | Kil'hala
do Smart Drinks | The Barrens 49.3 33.8
turnin Ishamuhale | The Barrens 44.9 59.1 | Jorn Skyseer
accept Enraged Thunder Lizards | The Barrens 44.9 59.1 | Jorn Skyseer
accept The Ashenvale Hunt #6382 | The Barrens 44.9 59.1 | Jorn Skyseer
do Enraged Thunder Lizards | The Barrens 43.0 60.5
turnin Enraged Thunder Lizards | The Barrens 44.9 59.1 | Jorn Skyseer
accept Cry of the Thunderhawk | The Barrens 44.9 59.1 | Jorn Skyseer
do Cry of the Thunderhawk | The Barrens 48.5 56.7
turnin Cry of the Thunderhawk | The Barrens 44.9 59.1 | Jorn Skyseer
accept Mahren Skyseer | The Barrens 44.9 59.1 | Jorn Skyseer
accept Melor Sends Word | The Barrens 44.9 59.1 | Jorn Skyseer
do Gathering the Cure #6128 | The Barrens 54.1 41.5
turnin Mahren Skyseer | The Barrens 65.8 43.9 | Mahren Skyseer
accept Isha Awak | The Barrens 65.8 43.9 | Mahren Skyseer
accept The Affray | The Barrens 68.6 49.2 | Klannoc Macleod
do The Affray | The Barrens 68.6 48.7
turnin The Affray | The Barrens 68.6 49.2 | Klannoc Macleod
accept The Windwatcher | The Barrens 68.6 49.2 | Klannoc Macleod
do Isha Awak | The Barrens 65.5 47.2
turnin Isha Awak | The Barrens 65.8 43.9 | Mahren Skyseer
accept A New Ore Sample | The Barrens 45.1 57.7 | Tatternack Steelforge
turnin Apothecary Zamah | Thunder Bluff 22.8 20.9 | Apothecary Zamah
turnin Orm Stonehoof and the Brutal Helm | Thunder Bluff 39.0 56.0 | Orm Stonehoof
turnin Ride to Thunder Bluff | Thunder Bluff 45.8 55.8 | Ahanu
turnin Melor Sends Word | Thunder Bluff 61.5 80.9 | Melor Stonehoof
turnin Hamuul Runetotem | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
turnin News of Dogran #1510 | Stonetalon Mountains 73.2 95.1 | Ken'zigla
turnin Letter to Jin'Zil | Stonetalon Mountains 74.5 97.9 | Witch Doctor Jin'Zil
do Avenge My Village | Stonetalon Mountains 80.5 89.5
do Deepmoss Spider Eggs | Stonetalon Mountains 70.5 45.8
do Goblin Invaders | Stonetalon Mountains 66.3 51.1
turnin Ziz Fizziks | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
turnin Further Instructions #1095 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
turnin Kaya's Alive | Stonetalon Mountains 47.5 58.4 | Tammra Windfield
do A New Ore Sample | Thousand Needles 11.8 21.3
turnin The Ashenvale Hunt #6382 | Ashenvale 73.8 61.5 | Senani Thunderheart
do The Warsong Reports | Ashenvale 71.0 68.4
do Call of Water #1534 | Ashenvale 33.6 67.5
turnin Ula'elek and the Brutal Gauntlets | Durotar 56.3 74.3 | Ula'elek
turnin Call of Fire #1524 | Durotar 38.6 59.0 | Telf Joolam
do Path of Defense | Durotar 40.5 29.0
turnin Rilli Greasygob | Orgrimmar 76.5 24.4 | Rilli Greasygob
turnin A New Ore Sample | The Barrens 45.1 57.7 | Tatternack Steelforge
turnin Goblin Invaders | The Barrens 35.3 27.9 | Seereth Stonebreak
turnin Avenge My Village | The Barrens 35.2 27.8 | Makaba Flathoof
accept Kill Grundig Darkcloud | The Barrens 35.2 27.8 | Makaba Flathoof
accept The Elder Crone | The Barrens 35.3 27.9 | Seereth Stonebreak
accept Shredding Machines | The Barrens 35.3 27.9 | Seereth Stonebreak
accept Horde Presence | The Barrens 48.1 5.4 | Kadrak
turnin The Warsong Reports | The Barrens 48.1 5.4 | Kadrak
turnin Path of Defense | The Barrens 61.4 21.1 | Uzzek
accept Thun'grim Firegaze | The Barrens 61.4 21.1 | Uzzek
accept Shard of an Infernal | The Barrens 62.6 35.2 | Acolyte Magaz
accept Shard of a Felhound | The Barrens 62.6 35.3 | Acolyte Wytula
accept The Completed Orb of Noh'Orahil | The Barrens 62.5 35.4 | Menara Voidrender
do The Completed Orb of Noh'Orahil | The Barrens 62.5 35.4
turnin The Completed Orb of Noh'Orahil | The Barrens 62.5 35.4 | Menara Voidrender
accept The Completed Orb of Dar'Orahil | The Barrens 62.5 35.4 | Menara Voidrender
do The Completed Orb of Dar'Orahil | The Barrens 62.5 35.4
turnin The Completed Orb of Dar'Orahil | The Barrens 62.5 35.4 | Menara Voidrender
accept Fragments of the Orb of Orahil | The Barrens 62.5 35.4 | Menara Voidrender
accept The Completed Robe | The Barrens 62.5 35.4 | Menara Voidrender
do The Completed Robe | The Barrens 62.5 35.4
turnin The Completed Robe | The Barrens 62.5 35.4 | Menara Voidrender
accept Components for the Enchanted Gold Bloodrobe #4781 | The Barrens 62.5 35.4 | Menara Voidrender
accept Summon Felsteed #4490 | The Barrens 62.6 35.5 | Strahad Farsan
turnin Summon Felsteed #4490 | The Barrens 62.6 35.5 | Strahad Farsan
accept Tome of the Cabal #1801 | The Barrens 62.6 35.5 | Strahad Farsan
accept The Binding #1795 | The Barrens 62.6 35.5 | Strahad Farsan
do The Binding #1795 | The Barrens 62.6 35.3
turnin The Binding #1795 | The Barrens 62.6 35.5 | Strahad Farsan
accept Gnome Engineering #3637 | The Barrens 62.7 36.3 | Tinkerwiz
accept Goblin Engineering #3633 | The Barrens 62.7 36.3 | Tinkerwiz
turnin Smart Drinks | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin Deepmoss Spider Eggs | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Parts for Kravel | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
accept Goblin Sponsorship #1180 | The Barrens 62.7 36.2 | Gazlowe
turnin Thun'grim Firegaze | The Barrens 57.2 30.3 | Thun'grim Firegaze
accept Forged Steel | The Barrens 57.2 30.3 | Thun'grim Firegaze
do Forged Steel | The Barrens 55.0 26.6
turnin Chol'aruk the Ravener #97003 | The Barrens 52.6 29.1 | Gur'ak
accept Parts of the Swarm #1184 | The Barrens 51.1 29.6 | Korran
accept The Swarm Grows #1145 | The Barrens 51.1 29.6 | Korran
accept The Kolkar of Desolace | The Barrens 45.3 28.4 | Regthar Deathgate
turnin Goblin Engineering #3633 | Tanaris 52.5 27.3 | Nixx Sprocketspring
turnin The Elder Crone | Thunder Bluff 69.8 30.9 | Magatha Grimtotem
turnin Parts for Kravel | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Velora Nitely and the Brutal Legguards | Undercity 62.1 39.1 | Velora Nitely
turnin Tome of the Cabal #1801 | Undercity 75.9 37.9 | Jorah Annison
turnin The Windwatcher | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin Goblin Sponsorship #1180 | Stranglethorn Vale 26.4 73.6 | Wharfmaster Lozgil
turnin Mura Runetotem | Silverpine Forest 42.9 42.0 | Mura Runetotem
turnin ... and that note you found #79007 | Westfall 37.4 50.7 | Burned-Out Remains
accept A Host of Evil | The Barrens 49.0 94.9 | Myriam Moonsinger
do A Host of Evil | The Barrens 48.6 95.2
turnin A Host of Evil | The Barrens 49.0 94.9 | Myriam Moonsinger
accept Scourge of the Downs | The Barrens 49.0 93.9 | Belnistrasz
turnin Scourge of the Downs | The Barrens 49.0 93.9 | Belnistrasz
accept Extinguishing the Idol | The Barrens 49.0 93.9 | Belnistrasz
do Extinguishing the Idol | The Barrens 50.9 92.9
turnin Extinguishing the Idol | The Barrens 49.0 93.9 | Belnistrasz's Brazier
accept Willix the Importer | The Barrens 42.9 90.2 | Willix the Importer
do Blueleaf Tubers | The Barrens 42.9 90.2
do Willix the Importer | The Barrens 42.9 90.2
turnin Willix the Importer | The Barrens 42.9 90.2 | Willix the Importer
turnin Call of Water #1534 | The Barrens 43.4 77.4 | Brine
accept Call of Water #220 | The Barrens 43.4 77.4 | Brine
accept Stepping Stones | The Barrens 46.4 73.8 | Nailed Plank
do Components for the Enchanted Gold Bloodrobe #4781 | The Barrens 45.3 54.3
do Kill Grundig Darkcloud | Stonetalon Mountains 73.6 86.1
do Shredding Machines | Stonetalon Mountains 64.1 56.6
turnin Stepping Stones | Stonetalon Mountains 40.8 52.6 | Pocket Litter
do Horde Presence | Stonetalon Mountains 29.7 16.9
turnin Ride to Orgrimmar | Orgrimmar 54.1 68.4 | Innkeeper Gryshka
turnin Mission: Possible But Not Probable | Orgrimmar 43.0 53.7 | Shenthul
turnin Love's Gift | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
turnin Parts of the Swarm #1184 | Orgrimmar 75.2 34.2 | Belgrom Rockmaul
turnin The Swarm Grows #1145 | Orgrimmar 75.2 34.2 | Belgrom Rockmaul
turnin The Kolkar of Desolace | Desolace 56.2 59.6 | Felgur Twocuts
turnin Horde Presence | The Barrens 48.1 5.4 | Kadrak
turnin Kill Grundig Darkcloud | The Barrens 35.2 27.8 | Makaba Flathoof
turnin Shredding Machines | The Barrens 35.3 27.9 | Seereth Stonebreak
accept In Nightmares #3369 | The Barrens 48.2 32.8 | Falla Sagewind
turnin Gathering the Cure #6128 | The Barrens 52.3 31.9 | Tonga Runetotem
accept Curing the Sick #6129 | The Barrens 52.3 31.9 | Tonga Runetotem
do Curing the Sick #6129 | The Barrens 50.0 31.2
turnin Forged Steel | The Barrens 57.2 30.3 | Thun'grim Firegaze
turnin Blueleaf Tubers | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin Chen's Empty Keg #821 | The Barrens 62.3 38.4 | Brewmaster Drohn
accept Volcanic Activity | The Barrens 62.4 38.7 | Liv Rizzlefix
turnin Call of Water #220 | The Barrens 65.8 43.8 | Islen Waterseer
accept Cleansed Water Returns to Felwood | The Barrens 65.8 43.8 | Islen Waterseer
turnin In Nightmares #3369 | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
turnin Curing the Sick #6129 | Moonglade 56.2 30.6 | Dendrite Starblaze
do Volcanic Activity | Un'Goro Crater 49.4 47.8
turnin Cleansed Water Returns to Felwood | Felwood 51.2 82.1 | Greta Mosshoof
turnin Volcanic Activity | The Barrens 62.4 38.7 | Liv Rizzlefix
turnin Gnome Engineering #3637 | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin Components for the Enchanted Gold Bloodrobe #4781 | Stranglethorn Vale 28.7 76.9 | Xizk Goodstitch
accept Components for the Enchanted Gold Bloodrobe #4783 | The Barrens 62.5 35.4 | Menara Voidrender
do Components for the Enchanted Gold Bloodrobe #4783 | Desolace 75.3 23.7
do Shard of a Felhound | Desolace 51.4 68.0
do Shard of an Infernal | Desolace 54.2 80.9
do Fragments of the Orb of Orahil | Desolace 80.3 77.0
turnin Fragments of the Orb of Orahil | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Shard of an Infernal | The Barrens 62.5 35.4 | Menara Voidrender
turnin Shard of a Felhound | The Barrens 62.5 35.4 | Menara Voidrender
turnin Components for the Enchanted Gold Bloodrobe #4783 | The Barrens 62.5 35.4 | Menara Voidrender
accept Karolek | The Barrens 49.9 29.4 | Jornah
turnin Karolek | Orgrimmar 62.8 44.2 | Karolek
accept You're Hired! #100361 | The Barrens 50.1 29.4 | Dokimi
do You're Hired! #100361 | The Barrens 50.1 29.4
turnin You're Hired! #100361 | The Barrens 50.1 29.4 | Dokimi
accept Special Deliveries #100363 | The Barrens 50.1 29.4 | Dokimi
do Special Deliveries #100363 | The Barrens 50.1 29.4
turnin Special Deliveries #100363 | The Barrens 50.1 29.4 | Dokimi
]==] },
{ name = "Alterac Mountains 13-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Alterac Mountains (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept A Way In | Alterac Mountains 84.9 80.4 | Myrokos Silentform
accept What's the Big Idea? | Alterac Mountains 84.9 80.4 | Myrokos Silentform
accept Syndicate Sabotage | Alterac Mountains 84.9 80.4 | Myrokos Silentform
accept Encrypted Letter #511 | Alterac Mountains 58.3 67.9 | Syndicate Documents
accept Foreboding Plans | Alterac Mountains 58.3 67.9 | Syndicate Documents
accept Child of Nature #94912 | Alterac Mountains 14.2 59.7 | Archmage Ansirem Runeweaver
accept Ansirem's Key | Alterac Mountains 14.2 59.7 | Archmage Ansirem Runeweaver
turnin A Way In | Arathi Highlands 32.3 26.6 | Syndicate Footlocker
turnin Child of Nature #94912 | Stormwind City 35.8 67.4 | Sheldras Moontree
turnin Foreboding Plans | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
turnin Encrypted Letter #511 | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
do Syndicate Sabotage | Hillsbrad Foothills 79.4 46.7
turnin Ansirem's Key | Stranglethorn Vale 27.3 77.5 | Catelyn the Blade
accept Past Due | Alterac Mountains 9.5 62.2 | Magus Olvek
accept A Donation of Mageweave #99193 | Alterac Mountains 11.7 57.8 | Belanaa Windveil
accept A Donation of Silk #99192 | Alterac Mountains 11.7 57.8 | Belanaa Windveil
accept A Donation of Wool #99191 | Alterac Mountains 11.7 57.8 | Belanaa Windveil
accept Welcome to Azeroth #94947 | Alterac Mountains 12.3 56.3 | Denaaris Stargale
do Welcome to Azeroth #94947 | Alterac Mountains 12.0 56.2
do A Donation of Silk #99192 | Alterac Mountains 21.6 59.5
do A Donation of Mageweave #99193 | Alterac Mountains 21.6 59.5
accept Vengeance of the Highborne | Alterac Mountains 17.8 66.0 | Ranath Nightstride
accept Ancient Gurubashi Secrets | Alterac Mountains 15.4 74.1 | Archmage Timear
accept The Orphan | Alterac Mountains 21.6 73.2 | Orphan Matron Aria
do What's the Big Idea? | Alterac Mountains 61.5 44.7
accept Cyclonian | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept Junkboxes Needed #98529 | Alterac Mountains 84.4 80.3 | Fahrad
turnin Junkboxes Needed #98529 | Alterac Mountains 84.4 80.3 | Fahrad
accept Fool Me Twice | Alterac Mountains 84.4 80.3 | Fahrad
turnin Fool Me Twice | Alterac Mountains 84.4 80.3 | Fahrad
accept Best Laid Plans | Alterac Mountains 84.4 80.3 | Fahrad
turnin What's the Big Idea? | Alterac Mountains 84.9 80.4 | Myrokos Silentform
accept Covert Extraction | Alterac Mountains 84.9 80.4 | Myrokos Silentform
turnin Syndicate Sabotage | Alterac Mountains 84.9 80.4 | Myrokos Silentform
turnin Best Laid Plans | Alterac Mountains 86.0 80.0 | Zan Shivsproket
accept One Last Drop | Alterac Mountains 86.0 80.0 | Zan Shivsproket
do Cyclonian | Alterac Mountains 81.6 57.2
do Vengeance of the Highborne | Riverglades 37.4 37.3
do Ancient Gurubashi Secrets | Stranglethorn Vale 21.2 27.8
do Past Due | Tirisfal Glades 82.6 33.8
turnin One Last Drop | Silverpine Forest 47.1 71.0 | Dead Drop
turnin Welcome to Azeroth #94947 | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
turnin The Orphan | Blasted Lands 66.1 19.4 | Lieutenant Connar
do A Donation of Wool #99191 | Westfall 29.6 47.3
turnin Ancient Gurubashi Secrets | Alterac Mountains 15.4 74.1 | Archmage Timear
turnin Past Due | Alterac Mountains 9.5 62.2 | Magus Olvek
turnin A Donation of Silk #99192 | Alterac Mountains 11.7 57.8 | Belanaa Windveil
turnin A Donation of Mageweave #99193 | Alterac Mountains 11.7 57.8 | Belanaa Windveil
turnin A Donation of Wool #99191 | Alterac Mountains 11.7 57.8 | Belanaa Windveil
accept Unstable Magic #96603 | Alterac Mountains 14.2 60.0 | Archmage Celindra
do Unstable Magic #96603 | Alterac Mountains 8.5 59.2
turnin Unstable Magic #96603 | Alterac Mountains 14.2 60.0 | Archmage Celindra
turnin Vengeance of the Highborne | Alterac Mountains 17.8 66.0 | Ranath Nightstride
do Covert Extraction | Alterac Mountains 38.5 58.0
turnin Cyclonian | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept The Summoning | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
do The Summoning | Alterac Mountains 80.3 62.1
turnin The Summoning | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept Whirlwind Weapon | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin Whirlwind Weapon | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin Covert Extraction | Alterac Mountains 84.9 80.4 | Myrokos Silentform
]==] },
{ name = "Alterac Mountains 29-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Alterac Mountains (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept A Way In | Alterac Mountains 84.9 80.4 | Myrokos Silentform
accept What's the Big Idea? | Alterac Mountains 84.9 80.4 | Myrokos Silentform
accept Syndicate Sabotage | Alterac Mountains 84.9 80.4 | Myrokos Silentform
accept Valik | Alterac Mountains 57.2 69.5 | Henchman Valik
do Valik | Alterac Mountains 59.3 69.8
turnin Valik | Alterac Mountains 57.2 69.5 | Henchman Valik
do What's the Big Idea? | Alterac Mountains 61.5 44.7
accept Blackmoore's Legacy | Alterac Mountains 60.0 43.7 | Gol'dir
accept Taretha's Gift | Alterac Mountains 39.3 14.3 | Elysa
accept Opportunistic Education | Alterac Mountains 8.5 59.2 | Rexxie Copperclutch
do Opportunistic Education | Alterac Mountains 8.5 59.2
turnin Opportunistic Education | Alterac Mountains 8.5 59.2 | Rexxie Copperclutch
turnin A Way In | Arathi Highlands 32.3 26.6 | Syndicate Footlocker
do Syndicate Sabotage | Hillsbrad Foothills 79.4 46.7
turnin Blackmoore's Legacy | Hillsbrad Foothills 63.2 20.7 | Krusk
turnin Taretha's Gift | Hillsbrad Foothills 63.2 20.7 | Krusk
turnin What's the Big Idea? | Alterac Mountains 84.9 80.4 | Myrokos Silentform
accept Covert Extraction | Alterac Mountains 84.9 80.4 | Myrokos Silentform
turnin Syndicate Sabotage | Alterac Mountains 84.9 80.4 | Myrokos Silentform
do Covert Extraction | Alterac Mountains 38.5 58.0
accept With Wind Beneath Your Wings | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept Cyclonian | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin Covert Extraction | Alterac Mountains 84.9 80.4 | Myrokos Silentform
do Cyclonian | Alterac Mountains 81.6 57.2
turnin Cyclonian | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept The Summoning | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
do The Summoning | Alterac Mountains 80.3 62.1
turnin The Summoning | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept Whirlwind Weapon | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin Whirlwind Weapon | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin With Wind Beneath Your Wings | Thousand Needles 46.1 51.7 | Rau Cliffrunner
accept Best Laid Plans | Alterac Mountains 84.4 80.3 | Fahrad
turnin Best Laid Plans | Alterac Mountains 86.0 80.0 | Zan Shivsproket
accept One Last Drop | Alterac Mountains 86.0 80.0 | Zan Shivsproket
turnin One Last Drop | Silverpine Forest 47.1 71.0 | Dead Drop
accept Fool Me Twice | Alterac Mountains 84.4 80.3 | Fahrad
turnin Fool Me Twice | Alterac Mountains 84.4 80.3 | Fahrad
accept Spirit Totem | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
do Spirit Totem | Western Plaguelands 32.1 63.5
turnin Spirit Totem | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept Junkboxes Needed #98529 | Alterac Mountains 84.4 80.3 | Fahrad
turnin Junkboxes Needed #98529 | Alterac Mountains 84.4 80.3 | Fahrad
accept Da Voodoo | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
do Da Voodoo | Swamp of Sorrows 69.9 53.5
turnin Da Voodoo | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
]==] },
{ name = "Arathi Highlands 31-40 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Arathi Highlands (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Northfold Manor | Arathi Highlands 45.8 47.6 | Captain Nials
accept Worth Its Weight in Gold | Arathi Highlands 46.2 47.8 | Apprentice Kryten
accept The Princess Trapped | Arathi Highlands 62.5 33.7 | Shards of Myzrael
do The Princess Trapped | Arathi Highlands 76.0 44.4
turnin The Princess Trapped | Arathi Highlands 84.3 31.0 | Iridescent Shards
accept Stones of Binding | Arathi Highlands 84.3 31.0 | Iridescent Shards
do Stones of Binding | Arathi Highlands 66.7 29.7
accept This Must Be The Place | Arathi Highlands 22.5 24.1 | Messenger Bag
turnin This Must Be The Place | Arathi Highlands 22.5 24.2 | Hastily Rolled-Up Satchel
do Northfold Manor | Arathi Highlands 33.5 31.5
do Worth Its Weight in Gold | Arathi Highlands 31.5 45.8
accept Hints of a New Plague? #658 | Arathi Highlands 60.2 53.8 | Quae
turnin Northfold Manor | Arathi Highlands 45.8 47.6 | Captain Nials
accept Stromgarde Badges | Arathi Highlands 45.8 47.6 | Captain Nials
turnin Worth Its Weight in Gold | Arathi Highlands 46.2 47.8 | Apprentice Kryten
accept Wand over Fist | Arathi Highlands 46.6 47.0 | Skuerto
do Wand over Fist | Arathi Highlands 54.8 81.9
turnin Wand over Fist | Arathi Highlands 46.6 47.0 | Skuerto
turnin Stones of Binding | Arathi Highlands 36.2 57.4 | Stone of Inner Binding
accept Dutiful Steps | Arathi Highlands 29.0 59.7 | Caretaker Alaric
accept Ground to Keep | Arathi Highlands 27.0 57.2 | Groundskeeper Lomar
do Dutiful Steps | Arathi Highlands 15.0 67.7
turnin Dutiful Steps | Arathi Highlands 29.0 59.7 | Caretaker Alaric
do Stromgarde Badges | Arathi Highlands 29.5 64.4
accept Land Ho! | Arathi Highlands 31.8 82.7 | Lolo the Lookout
turnin Land Ho! | Arathi Highlands 32.3 81.4 | Shakes O'Breen
accept Deep Sea Salvage | Arathi Highlands 32.8 81.5 | First Mate Nilzlix
accept Drowned Sorrows | Arathi Highlands 34.0 80.8 | Captain Steelgut
accept Sunken Treasure #665 | Arathi Highlands 33.9 80.6 | Professor Phizzlethorpe
do Sunken Treasure #665 | Arathi Highlands 33.9 80.6
turnin Sunken Treasure #665 | Arathi Highlands 33.9 80.4 | Doctor Draxlegauge
accept Sunken Treasure #666 | Arathi Highlands 33.9 80.4 | Doctor Draxlegauge
do Sunken Treasure #666 | Arathi Highlands 24.0 87.0
do Drowned Sorrows | Arathi Highlands 23.4 86.4
do Deep Sea Salvage | Arathi Highlands 20.6 85.1
turnin Sunken Treasure #666 | Arathi Highlands 33.9 80.4 | Doctor Draxlegauge
turnin Drowned Sorrows | Arathi Highlands 34.0 80.8 | Captain Steelgut
turnin Deep Sea Salvage | Arathi Highlands 32.8 81.5 | First Mate Nilzlix
accept Sunken Treasure #668 | Arathi Highlands 33.9 80.4 | Doctor Draxlegauge
turnin Sunken Treasure #668 | Arathi Highlands 32.3 81.4 | Shakes O'Breen
accept Sunken Treasure #669 | Arathi Highlands 32.3 81.4 | Shakes O'Breen
accept Death From Below | Arathi Highlands 32.3 81.4 | Shakes O'Breen
do Death From Below | Arathi Highlands 31.9 81.8
turnin Death From Below | Arathi Highlands 32.3 81.4 | Shakes O'Breen
accept MacKreel's Moonshine | Arathi Highlands 43.2 92.6 | Foggy MacKreel
accept A Quick Grocery Run | Arathi Highlands 57.7 74.6 | Skonk
accept WANTED: Otto and Falconcrest | Arathi Highlands 46.0 47.8 | Wanted Board
accept WANTED: Marez Cowl | Arathi Highlands 46.0 47.8 | Wanted Board
turnin Stromgarde Badges | Arathi Highlands 45.8 47.6 | Captain Nials
accept The Riverglades Report | Arathi Highlands 45.8 47.6 | Captain Nials
accept Master of Disguise | Arathi Highlands 32.3 26.6 | Syndicate Footlocker
do WANTED: Marez Cowl | Arathi Highlands 29.6 63.0
turnin Master of Disguise | Arathi Highlands 26.8 64.4 | Anastasia Miller
accept Ain't No Telling | Arathi Highlands 26.8 64.4 | Anastasia Miller
do Ain't No Telling | Arathi Highlands 29.5 65.0
turnin Ain't No Telling | Arathi Highlands 26.8 64.4 | Anastasia Miller
accept The Syndicate Sting | Arathi Highlands 26.8 64.4 | Anastasia Miller
do The Syndicate Sting | Arathi Highlands 15.5 42.9
do A Quick Grocery Run | Arathi Highlands 21.4 84.0
turnin The Syndicate Sting | Alterac Mountains 84.9 80.4 | Myrokos Silentform
do Hints of a New Plague? #658 | Hillsbrad Foothills 43.8 31.4
turnin Sunken Treasure #669 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
turnin The Riverglades Report | Riverglades 66.7 81.0 | Demar Brant
turnin WANTED: Marez Cowl | Arathi Highlands 45.8 47.6 | Captain Nials
accept Trelane's Defenses | Arathi Highlands 46.6 47.0 | Skuerto
turnin Hints of a New Plague? #658 | Arathi Highlands 60.2 53.8 | Quae
accept Hints of a New Plague? #657 | Arathi Highlands 60.2 53.8 | Quae
turnin Hints of a New Plague? #657 | Arathi Highlands 60.2 53.9 | Kinelory
accept Hints of a New Plague? #660 | Arathi Highlands 60.2 53.9 | Kinelory
do Hints of a New Plague? #660 | Arathi Highlands 60.1 53.8
turnin Hints of a New Plague? #660 | Arathi Highlands 60.2 53.8 | Quae
accept Hints of a New Plague? #661 | Arathi Highlands 60.2 53.8 | Quae
turnin A Quick Grocery Run | Arathi Highlands 57.7 74.6 | Skonk
accept Taste Testing | Arathi Highlands 57.7 74.6 | Skonk
turnin Taste Testing | Arathi Highlands 57.7 74.6 | Skonk
do WANTED: Otto and Falconcrest | Arathi Highlands 26.2 65.6
do Trelane's Defenses | Arathi Highlands 20.9 67.4
accept Breaking the Keystone | Arathi Highlands 36.2 57.4 | Stone of Inner Binding
turnin Trelane's Defenses | Arathi Highlands 46.2 47.8 | Apprentice Kryten
accept An Apprentice's Enchantment | Arathi Highlands 46.2 47.8 | Apprentice Kryten
turnin An Apprentice's Enchantment | Arathi Highlands 46.6 47.0 | Skuerto
accept Attack on the Tower | Arathi Highlands 46.6 47.0 | Skuerto
turnin WANTED: Otto and Falconcrest | Arathi Highlands 45.8 47.6 | Captain Nials
do Ground to Keep | Arathi Highlands 26.8 62.2
do Attack on the Tower | Arathi Highlands 18.2 68.1
turnin Ground to Keep | Arathi Highlands 27.0 57.2 | Groundskeeper Lomar
turnin Attack on the Tower | Arathi Highlands 46.6 47.0 | Skuerto
accept Malin's Request #697 | Arathi Highlands 46.6 47.0 | Skuerto
accept The Tempest's Weapons #96016 | Arathi Highlands 59.8 27.6 | Veyric Thunderhame
do Breaking the Keystone | Arathi Highlands 63.9 30.0
turnin Breaking the Keystone | Arathi Highlands 36.1 58.1 | Keystone
accept Myzrael's Allies #653 | Arathi Highlands 36.1 58.1 | Keystone
# From here on it's outside Arathi Highlands: do these on your way out.
turnin Myzrael's Allies #653 | Ironforge 50.8 5.6 | Gerrig Bonegrip
turnin The Tempest's Weapons #96016 | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin Malin's Request #697 | Stormwind City 50.5 87.5 | Archmage Malin
turnin MacKreel's Moonshine | Hillsbrad Foothills 52.1 58.7 | Brewmeister Bilger
turnin Hints of a New Plague? #661 | Hillsbrad Foothills 50.4 59.0 | Phin Odelic
]==] },
{ name = "Arathi Highlands 32-40 quests (Horde)", faction = "H", text = [==[
# Zone guide for Arathi Highlands (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Hammerfall | Arathi Highlands 72.6 33.9 | Gor'mul
accept Call to Arms #677 | Arathi Highlands 74.2 33.9 | Drum Fel
accept Dragonmaw Rumors | Arathi Highlands 74.5 35.6 | Zaruk
turnin Hammerfall | Arathi Highlands 74.7 36.3 | Tor'gan
accept Foul Magics #671 | Arathi Highlands 74.7 36.3 | Tor'gan
accept Raising Spirits #672 | Arathi Highlands 74.7 36.3 | Tor'gan
accept Silky Sutures | Arathi Highlands 73.4 36.9 | Doctor Gregory Victor
do Raising Spirits #672 | Arathi Highlands 69.0 36.6
do Silky Sutures | Arathi Highlands 70.0 48.3
do Call to Arms #677 | Arathi Highlands 71.6 60.6
turnin Raising Spirits #672 | Arathi Highlands 74.7 36.3 | Tor'gan
turnin Silky Sutures | Arathi Highlands 73.4 36.9 | Doctor Gregory Victor
accept Raising Spirits #674 | Arathi Highlands 74.7 36.3 | Tor'gan
accept Ward Restocking | Arathi Highlands 73.4 36.9 | Doctor Gregory Victor
turnin Call to Arms #677 | Arathi Highlands 74.2 33.9 | Drum Fel
accept Call to Arms #678 | Arathi Highlands 74.2 33.9 | Drum Fel
turnin Raising Spirits #674 | Arathi Highlands 72.6 33.9 | Gor'mul
accept Raising Spirits #675 | Arathi Highlands 72.6 33.9 | Gor'mul
turnin Raising Spirits #675 | Arathi Highlands 74.7 36.3 | Tor'gan
accept Guile of the Raptor #701 | Arathi Highlands 74.7 36.3 | Tor'gan
do Ward Restocking | Arathi Highlands 60.1 59.3
do Guile of the Raptor #701 | Arathi Highlands 55.1 67.5
do Call to Arms #678 | Arathi Highlands 54.0 71.8
do Foul Magics #671 | Arathi Highlands 33.5 30.8
accept Master of Disguise | Arathi Highlands 32.3 26.6 | Syndicate Footlocker
accept The Princess Trapped | Arathi Highlands 62.5 33.7 | Shards of Myzrael
turnin Ward Restocking | Arathi Highlands 73.4 36.9 | Doctor Gregory Victor
turnin Guile of the Raptor #701 | Arathi Highlands 74.7 36.3 | Tor'gan
turnin Foul Magics #671 | Arathi Highlands 74.7 36.3 | Tor'gan
accept Guile of the Raptor #702 | Arathi Highlands 74.7 36.3 | Tor'gan
turnin Call to Arms #678 | Arathi Highlands 74.2 33.9 | Drum Fel
accept Sigil of Strom | Arathi Highlands 73.8 34.0 | Zengu
turnin Guile of the Raptor #702 | Arathi Highlands 72.6 33.9 | Gor'mul
accept Guile of the Raptor #847 | Arathi Highlands 72.6 33.9 | Gor'mul
turnin Guile of the Raptor #847 | Arathi Highlands 74.7 36.3 | Tor'gan
do The Princess Trapped | Arathi Highlands 76.0 44.4
turnin The Princess Trapped | Arathi Highlands 84.3 31.0 | Iridescent Shards
accept Stones of Binding | Arathi Highlands 84.3 31.0 | Iridescent Shards
do Stones of Binding | Arathi Highlands 66.7 29.7
accept This Must Be The Place | Arathi Highlands 22.5 24.1 | Messenger Bag
turnin This Must Be The Place | Arathi Highlands 22.5 24.2 | Hastily Rolled-Up Satchel
turnin Stones of Binding | Arathi Highlands 36.2 57.4 | Stone of Inner Binding
do Sigil of Strom | Arathi Highlands 29.5 64.4
turnin Master of Disguise | Arathi Highlands 26.8 64.4 | Anastasia Miller
accept Ain't No Telling | Arathi Highlands 26.8 64.4 | Anastasia Miller
do Ain't No Telling | Arathi Highlands 29.5 65.0
turnin Ain't No Telling | Arathi Highlands 26.8 64.4 | Anastasia Miller
accept The Syndicate Sting | Arathi Highlands 26.8 64.4 | Anastasia Miller
do The Syndicate Sting | Arathi Highlands 15.5 42.9
accept Land Ho! | Arathi Highlands 31.8 82.7 | Lolo the Lookout
turnin Land Ho! | Arathi Highlands 32.3 81.4 | Shakes O'Breen
accept Deep Sea Salvage | Arathi Highlands 32.8 81.5 | First Mate Nilzlix
accept Drowned Sorrows | Arathi Highlands 34.0 80.8 | Captain Steelgut
accept Sunken Treasure #665 | Arathi Highlands 33.9 80.6 | Professor Phizzlethorpe
do Sunken Treasure #665 | Arathi Highlands 33.9 80.6
turnin Sunken Treasure #665 | Arathi Highlands 33.9 80.4 | Doctor Draxlegauge
accept Sunken Treasure #666 | Arathi Highlands 33.9 80.4 | Doctor Draxlegauge
do Sunken Treasure #666 | Arathi Highlands 24.0 87.0
do Drowned Sorrows | Arathi Highlands 23.4 86.4
do Deep Sea Salvage | Arathi Highlands 20.6 85.1
turnin Sunken Treasure #666 | Arathi Highlands 33.9 80.4 | Doctor Draxlegauge
turnin Drowned Sorrows | Arathi Highlands 34.0 80.8 | Captain Steelgut
turnin Deep Sea Salvage | Arathi Highlands 32.8 81.5 | First Mate Nilzlix
accept Sunken Treasure #668 | Arathi Highlands 33.9 80.4 | Doctor Draxlegauge
turnin Sunken Treasure #668 | Arathi Highlands 32.3 81.4 | Shakes O'Breen
accept Sunken Treasure #669 | Arathi Highlands 32.3 81.4 | Shakes O'Breen
accept Death From Below | Arathi Highlands 32.3 81.4 | Shakes O'Breen
do Death From Below | Arathi Highlands 31.9 81.8
turnin Death From Below | Arathi Highlands 32.3 81.4 | Shakes O'Breen
accept A Quick Grocery Run | Arathi Highlands 57.7 74.6 | Skonk
accept Foul Magics #673 | Arathi Highlands 74.7 36.3 | Tor'gan
accept Finding Tan'jani | Arathi Highlands 74.7 36.3 | Tor'gan
accept Call to Arms #679 | Arathi Highlands 74.2 33.9 | Drum Fel
accept The Real Threat | Arathi Highlands 74.0 33.1 | Korin Fel
turnin Sigil of Strom | Arathi Highlands 73.8 34.0 | Zengu
accept The Broken Sigil | Arathi Highlands 73.8 34.0 | Zengu
do The Broken Sigil | Arathi Highlands 27.9 59.0
do Call to Arms #679 | Arathi Highlands 20.9 67.4
do The Real Threat | Arathi Highlands 18.6 66.2
do Foul Magics #673 | Arathi Highlands 29.6 63.0
accept Breaking the Keystone | Arathi Highlands 36.2 57.4 | Stone of Inner Binding
turnin Foul Magics #673 | Arathi Highlands 74.7 36.3 | Tor'gan
turnin The Broken Sigil | Arathi Highlands 74.7 36.3 | Tor'gan
accept Sigil of Thoradin | Arathi Highlands 74.7 36.3 | Tor'gan
turnin Call to Arms #679 | Arathi Highlands 74.2 33.9 | Drum Fel
turnin Sigil of Thoradin | Arathi Highlands 73.8 34.0 | Zengu
accept Sigil of Arathor | Arathi Highlands 73.8 34.0 | Zengu
turnin The Real Threat | Arathi Highlands 74.0 33.1 | Korin Fel
do Breaking the Keystone | Arathi Highlands 63.9 30.0
do Sigil of Arathor | Arathi Highlands 33.5 52.1
do A Quick Grocery Run | Arathi Highlands 21.4 84.0
turnin Sigil of Arathor | Arathi Highlands 73.8 34.0 | Zengu
accept Sigil of Trollbane | Arathi Highlands 73.8 34.0 | Zengu
turnin A Quick Grocery Run | Arathi Highlands 57.7 74.6 | Skonk
accept Taste Testing | Arathi Highlands 57.7 74.6 | Skonk
turnin Taste Testing | Arathi Highlands 57.7 74.6 | Skonk
do Sigil of Trollbane | Arathi Highlands 28.4 58.1
turnin Sigil of Trollbane | Arathi Highlands 73.8 34.0 | Zengu
accept Trol'kalar #645 | Arathi Highlands 73.8 34.0 | Zengu
turnin Breaking the Keystone | Arathi Highlands 36.1 58.1 | Keystone
accept Myzrael's Allies #688 | Arathi Highlands 36.1 58.1 | Keystone
turnin Trol'kalar #645 | Arathi Highlands 28.9 59.6 | Trollbane's Tomb
accept Trol'kalar #646 | Arathi Highlands 28.9 59.6 | Trollbane's Tomb
turnin Trol'kalar #646 | Arathi Highlands 73.8 34.0 | Zengu
turnin Myzrael's Allies #688 | Arathi Highlands 74.5 35.6 | Zaruk
turnin The Syndicate Sting | Alterac Mountains 84.9 80.4 | Myrokos Silentform
turnin Dragonmaw Rumors | Wetlands 51.5 59.3 | Deathstalker Agent
turnin Sunken Treasure #669 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
turnin Finding Tan'jani | Riverglades 58.1 45.3 | Tan'jani
accept Triage #6622 | Arathi Highlands 73.4 36.9 | Doctor Gregory Victor
do Triage #6622 | Arathi Highlands 73.1 36.9
turnin Triage #6622 | Arathi Highlands 73.4 36.9 | Doctor Gregory Victor
]==] },
{ name = "Badlands 35-43 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Badlands (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Indurium | Badlands 42.2 52.7 | Martek the Exiled
accept Pearl Diving | Badlands 42.4 52.9 | Rigglefuzz
accept Power Stones | Badlands 42.4 52.9 | Rigglefuzz
accept Barbecued Buzzard Wings | Badlands 42.4 52.9 | Rigglefuzz
accept Murdaloc | Badlands 50.9 62.4 | Battered Dwarven Skeleton
do Indurium | Badlands 50.9 67.2
do Barbecued Buzzard Wings | Badlands 61.8 55.6
turnin Indurium | Badlands 42.2 52.7 | Martek the Exiled
turnin Barbecued Buzzard Wings | Badlands 42.4 52.9 | Rigglefuzz
accept News for Fizzle | Badlands 42.2 52.7 | Martek the Exiled
accept A Dwarf and His Tools | Badlands 53.4 43.4 | Prospector Ryedol
accept Mirages | Badlands 53.8 43.3 | Sigrun Ironhew
accept A Sign of Hope #720 | Badlands 53.0 33.9 | Crumpled Map
do A Dwarf and His Tools | Badlands 53.3 32.7
do Mirages | Badlands 66.6 22.0
accept Safety Checks | Badlands 54.6 12.9 | Dorgaron
accept Gyro... What? | Badlands 26.0 44.9 | Lotwil Veriatus
accept Study of the Elements: Rock #710 | Badlands 26.0 44.9 | Lotwil Veriatus
do Study of the Elements: Rock #710 | Badlands 21.2 45.9
turnin Study of the Elements: Rock #710 | Badlands 26.0 44.9 | Lotwil Veriatus
accept Study of the Elements: Rock #711 | Badlands 26.0 44.9 | Lotwil Veriatus
do Study of the Elements: Rock #711 | Badlands 15.0 35.3
turnin Study of the Elements: Rock #711 | Badlands 26.0 44.9 | Lotwil Veriatus
accept Study of the Elements: Rock #712 | Badlands 26.0 44.9 | Lotwil Veriatus
do Study of the Elements: Rock #712 | Badlands 6.6 76.3
turnin Study of the Elements: Rock #712 | Badlands 26.0 44.9 | Lotwil Veriatus
turnin A Sign of Hope #720 | Badlands 53.4 43.4 | Prospector Ryedol
accept A Sign of Hope #721 | Badlands 53.4 43.4 | Prospector Ryedol
turnin A Dwarf and His Tools | Badlands 53.4 43.4 | Prospector Ryedol
turnin Mirages | Badlands 53.8 43.3 | Sigrun Ironhew
accept Scrounging | Badlands 53.8 43.3 | Sigrun Ironhew
do Safety Checks | Badlands 53.3 32.7
do Murdaloc | Badlands 49.6 66.3
accept Solution to Doom | Badlands 51.2 76.8 | Theldurin the Lost
accept The Lost Fragments | Badlands 51.2 76.8 | Theldurin the Lost
do The Lost Fragments | Badlands 53.9 83.9
turnin The Lost Fragments | Badlands 51.2 76.8 | Theldurin the Lost
do Gyro... What? | Ironforge 67.8 42.5
do Pearl Diving | Stranglethorn Vale 25.7 25.3
turnin Murdaloc | Loch Modan 65.9 65.6 | Prospector Ironband
turnin News for Fizzle | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
turnin A Sign of Hope #721 | Badlands 37.9 10.6 | Hammertoe Grez
accept Amulet of Secrets | Badlands 37.9 10.6 | Hammertoe Grez
do Solution to Doom | Badlands 39.3 18.8
do Amulet of Secrets | Badlands 39.0 19.7
turnin Amulet of Secrets | Badlands 37.9 10.6 | Hammertoe Grez
accept Prospect of Faith #723 | Badlands 37.9 10.6 | Hammertoe Grez
accept Find the Gems | Badlands 44.6 12.1 | Remains of a Paladin
accept The Hidden Chamber | Badlands 44.6 12.1 | Baelog
do Power Stones | Badlands 50.6 12.6
turnin Safety Checks | Badlands 54.6 12.9 | Dorgaron
do Scrounging | Badlands 65.7 23.5
turnin Scrounging | Badlands 53.8 43.3 | Sigrun Ironhew
turnin Prospect of Faith #723 | Badlands 53.4 43.4 | Prospector Ryedol
accept Prospect of Faith #724 | Badlands 53.4 43.4 | Prospector Ryedol
accept Tremors of the Earth #732 | Badlands 61.9 54.3 | Garek
turnin Pearl Diving | Badlands 42.4 52.9 | Rigglefuzz
accept Flash Bomb Recipe | Badlands 42.4 52.9 | Rigglefuzz
turnin Flash Bomb Recipe | Badlands 42.4 52.9 | Rigglefuzz
turnin Power Stones | Badlands 42.4 52.9 | Rigglefuzz
turnin Gyro... What? | Badlands 26.0 44.9 | Lotwil Veriatus
accept This Is Going to Be Hard #734 | Badlands 26.0 44.9 | Lotwil Veriatus
turnin This Is Going to Be Hard #734 | Badlands 25.8 44.2 | Lucien Tosselwrench
accept This Is Going to Be Hard #777 | Badlands 25.8 44.2 | Lucien Tosselwrench
accept Liquid Stone | Badlands 25.8 44.2 | Lucien Tosselwrench
turnin This Is Going to Be Hard #777 | Badlands 26.0 44.9 | Lotwil Veriatus
do Tremors of the Earth #732 | Badlands 12.6 75.5
turnin Solution to Doom | Badlands 51.2 76.8 | Theldurin the Lost
accept To Ironforge for Yagyin's Digest | Badlands 51.2 76.8 | Theldurin the Lost
turnin Tremors of the Earth #732 | Badlands 61.9 54.3 | Garek
turnin To Ironforge for Yagyin's Digest | Ironforge 50.8 5.6 | Gerrig Bonegrip
turnin Prospect of Faith #724 | Ironforge 77.5 11.8 | Historian Karnik
do Liquid Stone | Wetlands 15.3 36.7
turnin Liquid Stone | Badlands 25.8 44.2 | Lucien Tosselwrench
accept Fiery Blaze Enchantments | Badlands 53.8 43.3 | Sigrun Ironhew
do Fiery Blaze Enchantments | Badlands 71.1 51.7
turnin Fiery Blaze Enchantments | Badlands 53.8 43.3 | Sigrun Ironhew
accept This Is Going to Be Hard #778 | Badlands 26.0 44.9 | Lotwil Veriatus
do This Is Going to Be Hard #778 | Badlands 26.0 45.8
turnin This Is Going to Be Hard #778 | Badlands 26.0 44.9 | Lotwil Veriatus
accept The Platinum Discs #2279 | Badlands 44.6 12.1 | The Discs of Norgannon
turnin The Platinum Discs #2279 | Ironforge 69.9 18.6 | High Explorer Magellas
accept Summoning the Princess | Badlands 51.2 76.8 | Theldurin the Lost
do Summoning the Princess | Arathi Highlands 62.6 34.1
turnin Summoning the Princess | Arathi Highlands 62.5 33.7 | Shards of Myzrael
accept Tremors of the Earth #717 | Badlands 61.9 54.3 | Garek
do Tremors of the Earth #717 | Badlands 81.9 49.5
turnin Tremors of the Earth #717 | Badlands 61.9 54.3 | Garek
accept The Platinum Discs #2278 | Badlands 44.6 12.1 | The Discs of Norgannon
do The Hidden Chamber | Badlands 44.6 12.1
do Find the Gems | Badlands 44.6 12.1
do The Platinum Discs #2278 | Badlands 44.6 12.1
turnin The Platinum Discs #2278 | Badlands 44.6 12.1 | The Discs of Norgannon
turnin Find the Gems | Badlands 44.6 12.1 | Talvash's Scrying Bowl
accept Restoring the Necklace #2204 | Badlands 44.6 12.1 | Talvash's Scrying Bowl
do Restoring the Necklace #2204 | Badlands 44.6 12.1
# From here on it's outside Badlands: do these on your way out.
turnin Restoring the Necklace #2204 | Ironforge 36.4 3.6 | Talvash del Kissel
turnin The Hidden Chamber | Ironforge 74.6 11.7 | Prospector Stormpike
]==] },
{ name = "Badlands 37-54 quests (Horde)", faction = "H", text = [==[
# Zone guide for Badlands (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Indurium | Badlands 42.2 52.7 | Martek the Exiled
accept Pearl Diving | Badlands 42.4 52.9 | Rigglefuzz
accept Power Stones | Badlands 42.4 52.9 | Rigglefuzz
accept Barbecued Buzzard Wings | Badlands 42.4 52.9 | Rigglefuzz
do Indurium | Badlands 50.9 67.2
accept Solution to Doom | Badlands 51.2 76.8 | Theldurin the Lost
accept The Lost Fragments | Badlands 51.2 76.8 | Theldurin the Lost
do The Lost Fragments | Badlands 53.9 83.9
turnin The Lost Fragments | Badlands 51.2 76.8 | Theldurin the Lost
do Barbecued Buzzard Wings | Badlands 61.8 55.6
turnin Indurium | Badlands 42.2 52.7 | Martek the Exiled
turnin Barbecued Buzzard Wings | Badlands 42.4 52.9 | Rigglefuzz
accept News for Fizzle | Badlands 42.2 52.7 | Martek the Exiled
accept Gyro... What? | Badlands 26.0 44.9 | Lotwil Veriatus
accept Study of the Elements: Rock #710 | Badlands 26.0 44.9 | Lotwil Veriatus
do Study of the Elements: Rock #710 | Badlands 21.2 45.9
turnin Study of the Elements: Rock #710 | Badlands 26.0 44.9 | Lotwil Veriatus
accept Study of the Elements: Rock #711 | Badlands 26.0 44.9 | Lotwil Veriatus
accept Coyote Thieves | Badlands 6.5 47.2 | Neeka Bloodscar
accept Report to Helgrum | Badlands 6.5 47.2 | Neeka Bloodscar
accept Supplies and Studies | Badlands 4.1 46.2 | Mus'hale
accept Badlands Reagent Run #2258 | Badlands 2.4 46.1 | Jarkal Mossmeld
do Study of the Elements: Rock #711 | Badlands 15.0 35.3
do Badlands Reagent Run #2258 | Badlands 15.1 37.6
do Coyote Thieves | Badlands 22.8 58.2
do Supplies and Studies | Badlands 28.4 60.7
turnin Study of the Elements: Rock #711 | Badlands 26.0 44.9 | Lotwil Veriatus
accept Study of the Elements: Rock #712 | Badlands 26.0 44.9 | Lotwil Veriatus
do Solution to Doom | Badlands 39.3 18.8
do Power Stones | Badlands 50.6 12.6
do Gyro... What? | Ironforge 67.8 42.5
do Pearl Diving | Stranglethorn Vale 25.7 25.3
turnin Report to Helgrum | Swamp of Sorrows 47.7 55.2 | Helgrum the Swift
turnin News for Fizzle | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
do Study of the Elements: Rock #712 | Badlands 6.6 76.3
turnin Gyro... What? | Badlands 26.0 44.9 | Lotwil Veriatus
turnin Study of the Elements: Rock #712 | Badlands 26.0 44.9 | Lotwil Veriatus
accept This Is Going to Be Hard #734 | Badlands 26.0 44.9 | Lotwil Veriatus
turnin This Is Going to Be Hard #734 | Badlands 25.8 44.2 | Lucien Tosselwrench
accept This Is Going to Be Hard #777 | Badlands 25.8 44.2 | Lucien Tosselwrench
accept Liquid Stone | Badlands 25.8 44.2 | Lucien Tosselwrench
turnin Coyote Thieves | Badlands 6.5 47.2 | Neeka Bloodscar
turnin Supplies and Studies | Badlands 4.1 46.2 | Mus'hale
turnin Badlands Reagent Run #2258 | Badlands 2.4 46.1 | Jarkal Mossmeld
accept Uldaman Reagent Run #2202 | Badlands 2.4 46.1 | Jarkal Mossmeld
accept Broken Alliances #782 | Badlands 2.9 45.6 | Gorn
accept KILL ON SIGHT: Dark Iron Dwarves | Badlands 3.7 47.4 | WANTED
do Broken Alliances #782 | Badlands 12.6 75.5
accept Disharmony of Fire | Badlands 3.3 48.3 | Thunderheart
accept Lost Thunderbrew Recipe | Badlands 2.9 47.8 | Shadowmage Vivian Lagrave
turnin Broken Alliances #782 | Badlands 2.9 45.6 | Gorn
accept Broken Alliances #793 | Badlands 2.9 45.6 | Gorn
accept Dreadmaul Rock | Badlands 3.4 48.1 | Thal'trak Proudtusk
do Liquid Stone | Wetlands 15.3 36.7
turnin Dreadmaul Rock | Burning Steppes 80.0 45.4 | Sha'ni Proudtusk
accept The Rise of the Machines #4061 | Badlands 3.0 47.8 | Hierophant Theodora Mulvadania
do The Rise of the Machines #4061 | Burning Steppes 67.4 37.6
turnin The Rise of the Machines #4061 | Badlands 3.0 47.8 | Hierophant Theodora Mulvadania
accept The Rise of the Machines #4062 | Badlands 3.0 47.8 | Hierophant Theodora Mulvadania
accept Commander Gor'shak | Badlands 6.0 47.7 | Galamav the Marksman
turnin Liquid Stone | Badlands 25.8 44.2 | Lucien Tosselwrench
turnin This Is Going to Be Hard #777 | Badlands 26.0 44.9 | Lotwil Veriatus
accept This Is Going to Be Hard #778 | Badlands 26.0 44.9 | Lotwil Veriatus
turnin The Rise of the Machines #4062 | Badlands 26.0 44.9 | Lotwil Veriatus
do Uldaman Reagent Run #2202 | Badlands 34.0 24.4
accept The Platinum Discs #2278 | Badlands 44.6 12.1 | The Discs of Norgannon
accept Translating the Journal #2318 | Badlands 44.6 12.1 | Remains of a Paladin
turnin Pearl Diving | Badlands 42.4 52.9 | Rigglefuzz
accept Flash Bomb Recipe | Badlands 42.4 52.9 | Rigglefuzz
turnin Flash Bomb Recipe | Badlands 42.4 52.9 | Rigglefuzz
turnin Power Stones | Badlands 42.4 52.9 | Rigglefuzz
accept Summoning the Princess | Badlands 51.2 76.8 | Theldurin the Lost
turnin Solution to Doom | Badlands 51.2 76.8 | Theldurin the Lost
accept To the Undercity for Yagyin's Digest | Badlands 51.2 76.8 | Theldurin the Lost
turnin Translating the Journal #2318 | Badlands 2.4 46.1 | Jarkal Mossmeld
accept Translating the Journal #2338 | Badlands 2.4 46.1 | Jarkal Mossmeld
turnin Translating the Journal #2338 | Badlands 2.4 46.1 | Jarkal Mossmeld
accept Find the Gems and Power Source | Badlands 2.4 46.1 | Jarkal Mossmeld
turnin Uldaman Reagent Run #2202 | Badlands 2.4 46.1 | Jarkal Mossmeld
accept Badlands Reagent Run II #2203 | Badlands 2.4 46.1 | Jarkal Mossmeld
do This Is Going to Be Hard #778 | Badlands 26.0 45.8
accept Dragonscale Leatherworking #5145 | Badlands 62.7 57.4 | Thorkaf Dragoneye
do Broken Alliances #793 | Badlands 81.9 49.5
do Badlands Reagent Run II #2203 | Badlands 80.3 50.0
turnin This Is Going to Be Hard #778 | Badlands 26.0 44.9 | Lotwil Veriatus
turnin Broken Alliances #793 | Badlands 2.9 45.6 | Gorn
turnin Badlands Reagent Run II #2203 | Badlands 2.4 46.1 | Jarkal Mossmeld
do Dragonscale Leatherworking #5145 | Riverglades 30.2 73.6
turnin Commander Gor'shak | Searing Gorge 34.8 85.3 | Commander Gor'shak
do Summoning the Princess | Arathi Highlands 62.6 34.1
turnin Summoning the Princess | Arathi Highlands 62.5 33.7 | Shards of Myzrael
turnin To the Undercity for Yagyin's Digest | Undercity 53.7 54.5 | Keeper Bel'dugur
accept Deliver the Gems | Badlands 2.4 46.1 | Jarkal Mossmeld
turnin Deliver the Gems | Orgrimmar 59.5 36.6 | Dran Droffers
turnin Dragonscale Leatherworking #5145 | Badlands 62.7 57.4 | Thorkaf Dragoneye
do Find the Gems and Power Source | Badlands 44.6 12.1
do The Platinum Discs #2278 | Badlands 44.6 12.1
turnin The Platinum Discs #2278 | Badlands 44.6 12.1 | The Discs of Norgannon
accept The Platinum Discs #2280 | Badlands 44.6 12.1 | The Discs of Norgannon
turnin The Platinum Discs #2280 | Thunder Bluff 34.4 46.9 | Sage Truthseeker
accept Grark Lorkrub | Badlands 5.9 47.6 | Lexlort
turnin Grark Lorkrub | Burning Steppes 40.2 34.2 | Grark Lorkrub
accept Operative Bijou | Badlands 5.9 47.6 | Lexlort
turnin Operative Bijou | Searing Gorge 34.8 85.3 | Bijou
turnin Find the Gems and Power Source | Badlands 2.4 46.1 | Jarkal Mossmeld
accept Blood and Thunder | Badlands 5.8 47.5 | Warlord Goretooth
do Blood and Thunder | Badlands 5.8 47.5
turnin Blood and Thunder | Badlands 5.8 47.5 | Warlord Goretooth
accept The Rise of the Machines #4063 | Badlands 26.0 44.9 | Lotwil Veriatus
accept Operation: Death to Angerforge | Badlands 5.8 47.5 | Warlord Goretooth
do KILL ON SIGHT: Dark Iron Dwarves | Searing Gorge 34.8 85.3
do Lost Thunderbrew Recipe | Searing Gorge 34.8 85.3
do Disharmony of Fire | Searing Gorge 34.8 85.3
do The Rise of the Machines #4063 | Searing Gorge 34.8 85.3
do Operation: Death to Angerforge | Searing Gorge 34.8 85.3
turnin Lost Thunderbrew Recipe | Badlands 2.9 47.8 | Shadowmage Vivian Lagrave
turnin Disharmony of Fire | Badlands 3.3 48.3 | Thunderheart
turnin Operation: Death to Angerforge | Badlands 5.8 47.5 | Warlord Goretooth
turnin KILL ON SIGHT: Dark Iron Dwarves | Badlands 5.8 47.5 | Warlord Goretooth
accept KILL ON SIGHT: High Ranking Dark Iron Officials | Badlands 3.9 46.7 | KILL ON SIGHT
turnin The Rise of the Machines #4063 | Badlands 26.0 44.9 | Lotwil Veriatus
do KILL ON SIGHT: High Ranking Dark Iron Officials | Searing Gorge 34.8 85.3
turnin KILL ON SIGHT: High Ranking Dark Iron Officials | Badlands 5.8 47.5 | Warlord Goretooth
accept The Pack Mistress | Badlands 6.0 47.7 | Galamav the Marksman
accept Warlord's Command | Badlands 5.8 47.5 | Warlord Goretooth
do The Pack Mistress | Searing Gorge 34.8 85.3
do Warlord's Command | Searing Gorge 34.8 85.3
turnin Warlord's Command | Badlands 5.8 47.5 | Warlord Goretooth
turnin The Pack Mistress | Badlands 6.0 47.7 | Galamav the Marksman
]==] },
{ name = "Blasted Lands 50-57 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Blasted Lands (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept A Boar's Vitality | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept Snickerfang Jowls | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept The Basilisk's Bite | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
accept The Decisive Striker | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept Vulture's Vigor | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
accept Chains That Bind | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
do The Basilisk's Bite | Blasted Lands 50.0 18.6
do A Boar's Vitality | Blasted Lands 50.2 20.7
do Snickerfang Jowls | Blasted Lands 45.4 35.4
do The Decisive Striker | Blasted Lands 50.6 29.4
do Vulture's Vigor | Blasted Lands 55.2 36.6
accept Everything Counts In Large Amounts | Blasted Lands 52.0 35.6 | Kum'isha the Collector
accept To Serve Kum'isha | Blasted Lands 52.0 35.6 | Kum'isha the Collector
do To Serve Kum'isha | Blasted Lands 51.2 50.1
do Chains That Bind | Blasted Lands 63.0 41.3
accept Deflective Surface | Blasted Lands 63.5 17.0 | Bernie Heisten
do Deflective Surface | Blasted Lands 61.8 26.2
accept Into the Darkness | Blasted Lands 66.1 19.4 | Lieutenant Connar
turnin Deflective Surface | Blasted Lands 63.5 17.0 | Bernie Heisten
turnin The Basilisk's Bite | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
turnin A Boar's Vitality | Blasted Lands 50.6 14.2 | Bloodmage Drazial
turnin Snickerfang Jowls | Blasted Lands 50.6 14.2 | Bloodmage Drazial
turnin The Decisive Striker | Blasted Lands 50.6 14.2 | Bloodmage Drazial
turnin Vulture's Vigor | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
turnin Chains That Bind | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
accept Brought to Heel | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
do Everything Counts In Large Amounts | Blasted Lands 47.6 30.0
do Brought to Heel | Blasted Lands 46.8 34.9
turnin Everything Counts In Large Amounts | Blasted Lands 52.0 35.6 | Kum'isha the Collector
turnin To Serve Kum'isha | Blasted Lands 52.0 35.6 | Kum'isha the Collector
accept To Serve The Draenei | Blasted Lands 52.0 35.6 | Kum'isha the Collector
turnin To Serve The Draenei | Blasted Lands 52.0 35.6 | Kum'isha the Collector
turnin Into the Darkness | Blasted Lands 66.7 31.7 | Sergeant Danneth
accept Escaping the Shadows | Blasted Lands 66.7 31.7 | Sergeant Danneth
turnin Escaping the Shadows | Blasted Lands 66.1 19.4 | Lieutenant Connar
accept A Heavy Responsibility | Blasted Lands 66.1 19.4 | Lieutenant Connar
turnin A Heavy Responsibility | Blasted Lands 65.2 15.3 | Sergeant Danneth
accept Thicker Than Water | Blasted Lands 65.2 15.3 | Sergeant Danneth
accept The Divination | Blasted Lands 66.9 19.5 | Thadius Grimshade
do The Divination | Blasted Lands 66.9 19.5
turnin The Divination | Blasted Lands 66.9 19.5 | Thadius Grimshade
accept Return to the Hinterlands | Blasted Lands 66.9 19.5 | Thadius Grimshade
accept Petty Squabbles | Blasted Lands 67.6 19.3 | Ambassador Ardalan
accept Ragnar Thunderbrew | Blasted Lands 63.6 20.6 | Enohar Thunderbrew
turnin Brought to Heel | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
turnin Ragnar Thunderbrew | Dun Morogh 46.8 52.4 | Ragnar Thunderbrew
turnin Return to the Hinterlands | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
turnin Petty Squabbles | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin Thicker Than Water | Alterac Mountains 21.6 73.2 | Orphan Matron Aria
accept The Grand Alliance | Blasted Lands 67.6 19.3 | Ambassador Ardalan
turnin The Grand Alliance | Mount Hyjal 15.7 54.7 | Sefira Everbright
accept The Cover of Darkness | Blasted Lands 68.8 31.1 | Spirit of Kirith
turnin The Cover of Darkness | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept Suppression | Blasted Lands 34.1 50.1 | Daio the Decrepit
do Suppression | Blasted Lands 34.6 63.7
turnin Suppression | Blasted Lands 34.1 50.1 | Daio the Decrepit
]==] },
{ name = "Blasted Lands 50-55 quests (Horde)", faction = "H", text = [==[
# Zone guide for Blasted Lands (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept A Boar's Vitality | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept Snickerfang Jowls | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept The Basilisk's Bite | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
accept The Decisive Striker | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept Vulture's Vigor | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
accept Chains That Bind | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
do The Basilisk's Bite | Blasted Lands 50.0 18.6
do A Boar's Vitality | Blasted Lands 50.2 20.7
do Snickerfang Jowls | Blasted Lands 45.4 35.4
do The Decisive Striker | Blasted Lands 50.6 29.4
do Vulture's Vigor | Blasted Lands 55.2 36.6
accept Everything Counts In Large Amounts | Blasted Lands 52.0 35.6 | Kum'isha the Collector
accept To Serve Kum'isha | Blasted Lands 52.0 35.6 | Kum'isha the Collector
do Everything Counts In Large Amounts | Blasted Lands 47.6 30.0
do To Serve Kum'isha | Blasted Lands 51.2 50.1
do Chains That Bind | Blasted Lands 63.0 41.3
turnin Everything Counts In Large Amounts | Blasted Lands 52.0 35.6 | Kum'isha the Collector
turnin To Serve Kum'isha | Blasted Lands 52.0 35.6 | Kum'isha the Collector
accept To Serve The Draenei | Blasted Lands 52.0 35.6 | Kum'isha the Collector
turnin To Serve The Draenei | Blasted Lands 52.0 35.6 | Kum'isha the Collector
turnin The Basilisk's Bite | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
turnin A Boar's Vitality | Blasted Lands 50.6 14.2 | Bloodmage Drazial
turnin Snickerfang Jowls | Blasted Lands 50.6 14.2 | Bloodmage Drazial
turnin The Decisive Striker | Blasted Lands 50.6 14.2 | Bloodmage Drazial
turnin Vulture's Vigor | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
turnin Chains That Bind | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
accept Brought to Heel | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
do Brought to Heel | Blasted Lands 46.8 34.9
turnin Brought to Heel | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
accept The Cover of Darkness | Blasted Lands 68.8 31.1 | Spirit of Kirith
turnin The Cover of Darkness | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept Suppression | Blasted Lands 34.1 50.1 | Daio the Decrepit
do Suppression | Blasted Lands 34.6 63.7
turnin Suppression | Blasted Lands 34.1 50.1 | Daio the Decrepit
]==] },
{ name = "Tirisfal Glades 3-55 quests (Horde)", faction = "H", text = [==[
# Zone guide for Tirisfal Glades (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Rude Awakening | Tirisfal Glades 30.2 71.6 | Undertaker Mordo
accept Piercing the Veil | Tirisfal Glades 31.0 66.4 | Venya Marthand
turnin Rude Awakening | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
accept The Damned | Tirisfal Glades 30.9 66.0 | Novice Elreth
accept The Mindless Ones | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
do The Damned | Tirisfal Glades 29.4 67.2
do The Mindless Ones | Tirisfal Glades 32.5 63.0
turnin The Damned | Tirisfal Glades 30.9 66.0 | Novice Elreth
turnin The Mindless Ones | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
accept A Difficult Path | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
accept Tainted Scroll | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
accept Glyphic Scroll | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
accept Hallowed Scroll | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
accept Encrypted Scroll | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
accept Simple Scroll | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
accept Rattling the Rattlecages | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
turnin Tainted Scroll | Tirisfal Glades 30.9 66.3 | Maximillion
turnin Glyphic Scroll | Tirisfal Glades 30.9 66.1 | Isabella
turnin Hallowed Scroll | Tirisfal Glades 31.1 66.0 | Dark Cleric Duesten
accept Scavenging Deathknell | Tirisfal Glades 31.6 65.6 | Deathguard Saltain
accept Continue Your Training | Tirisfal Glades 31.1 66.4 | Aramis Hammerhand
accept Rediscovering the Light | Tirisfal Glades 31.1 66.4 | Aramis Hammerhand
turnin A Difficult Path | Tirisfal Glades 31.1 66.4 | Aramis Hammerhand
accept A Light in the Darkness | Tirisfal Glades 31.1 66.4 | Aramis Hammerhand
do Rediscovering the Light | Tirisfal Glades 31.3 67.6
accept Night Web's Hollow | Tirisfal Glades 32.2 66.0 | Executor Arren
turnin Rediscovering the Light | Tirisfal Glades 31.1 66.4 | Aramis Hammerhand
accept Coming to Terms | Tirisfal Glades 31.1 66.4 | Aramis Hammerhand
accept Marla's Last Wish | Tirisfal Glades 30.9 66.0 | Novice Elreth
do Marla's Last Wish | Tirisfal Glades 31.2 65.1
do Scavenging Deathknell | Tirisfal Glades 32.9 64.6
do Rattling the Rattlecages | Tirisfal Glades 32.7 60.5
do Night Web's Hollow | Tirisfal Glades 30.6 56.5
do A Light in the Darkness | Tirisfal Glades 24.3 59.6
do Coming to Terms | Tirisfal Glades 27.7 63.8
turnin Marla's Last Wish | Tirisfal Glades 30.9 66.0 | Novice Elreth
accept In Favor of Darkness | Tirisfal Glades 31.1 66.0 | Dark Cleric Duesten
turnin Scavenging Deathknell | Tirisfal Glades 31.6 65.6 | Deathguard Saltain
turnin Rattling the Rattlecages | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
turnin Night Web's Hollow | Tirisfal Glades 32.2 66.0 | Executor Arren
turnin Coming to Terms | Tirisfal Glades 31.1 66.4 | Aramis Hammerhand
turnin A Light in the Darkness | Tirisfal Glades 31.1 66.4 | Aramis Hammerhand
accept The Scarlet Crusade | Tirisfal Glades 32.2 66.0 | Executor Arren
turnin Encrypted Scroll | Tirisfal Glades 32.5 65.6 | David Trias
turnin Simple Scroll | Tirisfal Glades 32.7 65.6 | Dannal Stern
do The Scarlet Crusade | Tirisfal Glades 37.4 68.0
turnin The Scarlet Crusade | Tirisfal Glades 32.2 66.0 | Executor Arren
accept The Red Messenger | Tirisfal Glades 32.2 66.0 | Executor Arren
do The Red Messenger | Tirisfal Glades 36.6 68.5
turnin The Red Messenger | Tirisfal Glades 32.2 66.0 | Executor Arren
accept Vital Intelligence | Tirisfal Glades 32.2 66.0 | Executor Arren
accept The Adventurer #96656 | Tirisfal Glades 32.2 66.0 | Executor Arren
do Piercing the Veil | Tirisfal Glades 34.6 64.4
turnin Piercing the Veil | Tirisfal Glades 31.0 66.4 | Venya Marthand
accept A Rogue's Deal #8 | Tirisfal Glades 38.2 56.8 | Calvin Montague
accept Fields of Grief #365 | Tirisfal Glades 40.9 54.2 | Deathguard Simmer
do Fields of Grief #365 | Tirisfal Glades 37.3 49.2
accept The Great Outdoors #96607 | Tirisfal Glades 57.3 55.5 | Eleanor Shackleton
do The Great Outdoors #96607 | Tirisfal Glades 57.2 55.6
turnin Fields of Grief #365 | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
accept A Putrid Task | Tirisfal Glades 58.2 51.4 | Deathguard Dillinger
accept Fields of Grief #407 | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
accept Sticks and Bones | Tirisfal Glades 58.5 51.4 | Deathguard Bartholomew
do Sticks and Bones | Tirisfal Glades 58.8 52.2
do Continue Your Training | Tirisfal Glades 60.2 52.7
turnin Continue Your Training | Tirisfal Glades 60.2 52.7 | Shari Stilwell
turnin In Favor of Darkness | Tirisfal Glades 61.6 52.2 | Dark Cleric Beryl
accept Garments of Darkness | Tirisfal Glades 61.6 52.2 | Dark Cleric Beryl
turnin A Rogue's Deal #8 | Tirisfal Glades 61.7 52.0 | Innkeeper Renee
turnin Fields of Grief #407 | Tirisfal Glades 62.0 51.3 | Captured Scarlet Zealot
accept Discipline | Tirisfal Glades 60.6 51.8 | Executor Zygand
accept Patience | Tirisfal Glades 60.6 51.8 | Executor Zygand
accept At War With The Scarlet Crusade #427 | Tirisfal Glades 60.6 51.8 | Executor Zygand
accept Graverobbers | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
do Discipline | Tirisfal Glades 60.9 52.0
do Patience | Tirisfal Glades 58.2 51.4
accept Gordo's Task | Tirisfal Glades 43.1 54.7 | Gordo
do Gordo's Task | Tirisfal Glades 42.1 53.2
do At War With The Scarlet Crusade #427 | Tirisfal Glades 36.9 48.2
accept Seeking Refuge | Tirisfal Glades 32.0 46.3 | Bareth Dawnstone
do Seeking Refuge | Tirisfal Glades 39.0 48.8
do A Putrid Task | Tirisfal Glades 54.6 49.6
do Graverobbers | Tirisfal Glades 56.5 46.1
do Garments of Darkness | Tirisfal Glades 59.2 46.5
turnin A Putrid Task | Tirisfal Glades 58.2 51.4 | Deathguard Dillinger
turnin The Great Outdoors #96607 | Tirisfal Glades 57.3 55.5 | Eleanor Shackleton
accept Camping 101: Tailoring #97961 | Tirisfal Glades 57.3 55.5 | Eleanor Shackleton
accept Camping 101: Skinning #97960 | Tirisfal Glades 57.3 55.5 | Eleanor Shackleton
accept Camping 101: Mining #97959 | Tirisfal Glades 57.3 55.5 | Eleanor Shackleton
accept Camping 101: Leatherworking #97958 | Tirisfal Glades 57.3 55.5 | Eleanor Shackleton
accept Camping 101: Herbalism #97957 | Tirisfal Glades 57.3 55.5 | Eleanor Shackleton
accept Camping 101: Fishing #97956 | Tirisfal Glades 57.3 55.5 | Eleanor Shackleton
accept Camping 101: First Aid #97955 | Tirisfal Glades 57.3 55.5 | Eleanor Shackleton
accept Camping 101: Engineering #97954 | Tirisfal Glades 57.3 55.5 | Eleanor Shackleton
accept Camping 101: Enchanting #97953 | Tirisfal Glades 57.3 55.5 | Eleanor Shackleton
accept Camping 101: Blacksmithing #97952 | Tirisfal Glades 57.3 55.5 | Eleanor Shackleton
accept Camping 101: Alchemy #97951 | Tirisfal Glades 57.3 55.5 | Eleanor Shackleton
turnin Sticks and Bones | Tirisfal Glades 57.3 55.5 | Eleanor Shackleton
turnin The Adventurer #96656 | Tirisfal Glades 57.3 55.5 | Eleanor Shackleton
accept Camping 101: Cooking #96658 | Tirisfal Glades 57.3 55.5 | Eleanor Shackleton
accept A New Plague #367 | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
do Camping 101: Alchemy #97951 | Tirisfal Glades 59.4 52.2
turnin Camping 101: Alchemy #97951 | Tirisfal Glades 59.4 52.2 | Carolai Anise
accept The Mills Overrun | Tirisfal Glades 58.2 51.4 | Deathguard Dillinger
do Camping 101: Herbalism #97957 | Tirisfal Glades 59.8 52.1
turnin Camping 101: Herbalism #97957 | Tirisfal Glades 59.8 52.1 | Faruza
turnin Discipline | Tirisfal Glades 60.6 51.8 | Executor Zygand
turnin Graverobbers | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
turnin Patience | Tirisfal Glades 60.6 51.8 | Executor Zygand
turnin At War With The Scarlet Crusade #427 | Tirisfal Glades 60.6 51.8 | Executor Zygand
accept A Second Home | Tirisfal Glades 60.2 52.7 | Shari Stilwell
turnin Seeking Refuge | Tirisfal Glades 60.2 52.7 | Shari Stilwell
turnin Vital Intelligence | Tirisfal Glades 60.6 51.8 | Executor Zygand
accept Proof of Demise | Tirisfal Glades 60.9 52.0 | Deathguard Burgess
accept That Shadowvale Green Elixir | Tirisfal Glades 59.4 52.2 | Carolai Anise
do Camping 101: First Aid #97955 | Tirisfal Glades 61.8 52.8
turnin Camping 101: First Aid #97955 | Tirisfal Glades 61.8 52.8 | Nurse Neela
accept The Chill of Death | Tirisfal Glades 61.9 52.7 | Gretchen Dedmar
turnin Garments of Darkness | Tirisfal Glades 61.6 52.2 | Dark Cleric Beryl
accept The Prodigal Lich | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
accept At War With The Scarlet Crusade #370 | Tirisfal Glades 60.6 51.8 | Executor Zygand
accept Forsaken Duties | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
accept The Haunted Mills | Tirisfal Glades 61.7 52.3 | Coleman Farthing
accept WANTED: Maggot Eye | Tirisfal Glades 60.7 51.5 | Wanted!
accept Deaths in the Family | Tirisfal Glades 61.7 52.3 | Coleman Farthing
do Camping 101: Enchanting #97953 | Tirisfal Glades 61.8 51.6
turnin Camping 101: Enchanting #97953 | Tirisfal Glades 61.8 51.6 | Vance Undergloom
do Camping 101: Cooking #96658 | Tirisfal Glades 61.8 51.4
turnin Camping 101: Cooking #96658 | Tirisfal Glades 61.8 51.4 | William Pickman
accept Mennet Carkad | Tirisfal Glades 61.8 52.0 | Marion Call
accept Speak with Anastasia | Tirisfal Glades 62.0 52.5 | Cain Firesong
accept Speak with Dillinger | Tirisfal Glades 61.8 52.5 | Austil de Mon
accept Halgar's Summons | Tirisfal Glades 61.6 52.7 | Ageron Kargal
do The Chill of Death | Tirisfal Glades 61.0 52.4
do Camping 101: Leatherworking #97958 | Tirisfal Glades 65.4 60.1
turnin Camping 101: Leatherworking #97958 | Tirisfal Glades 65.4 60.1 | Shelene Rhobart
turnin Forsaken Duties | Tirisfal Glades 65.5 60.2 | Deathguard Linnea
accept Return to the Magistrate | Tirisfal Glades 65.5 60.2 | Deathguard Linnea
accept Hides for the Forsaken | Tirisfal Glades 65.4 60.1 | Shelene Rhobart
accept Rear Guard Patrol #356 | Tirisfal Glades 65.5 60.2 | Deathguard Linnea
do Camping 101: Skinning #97960 | Tirisfal Glades 65.6 60.0
turnin Camping 101: Skinning #97960 | Tirisfal Glades 65.6 60.0 | Rand Rhobart
do Hides for the Forsaken | Tirisfal Glades 66.3 54.5
do A New Plague #367 | Tirisfal Glades 68.3 30.7
do WANTED: Maggot Eye | Tirisfal Glades 58.7 30.8
do The Mills Overrun | Tirisfal Glades 48.9 33.7
do Deaths in the Family | Tirisfal Glades 49.7 36.3
do The Haunted Mills | Tirisfal Glades 47.2 40.0
do Proof of Demise | Tirisfal Glades 33.6 49.2
accept A Rogue's Deal #590 | Tirisfal Glades 38.2 56.8 | Calvin Montague
do A Rogue's Deal #590 | Tirisfal Glades 38.2 56.8
turnin A Rogue's Deal #590 | Tirisfal Glades 38.2 56.8 | Calvin Montague
do At War With The Scarlet Crusade #370 | Tirisfal Glades 43.2 65.2
do Camping 101: Tailoring #97961 | Tirisfal Glades 52.6 55.5
turnin Camping 101: Tailoring #97961 | Tirisfal Glades 52.6 55.5 | Bowen Brisboise
turnin A New Plague #367 | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
accept Ulag the Cleaver | Tirisfal Glades 58.2 51.4 | Deathguard Dillinger
turnin Speak with Dillinger | Tirisfal Glades 58.2 51.4 | Deathguard Dillinger
turnin The Mills Overrun | Tirisfal Glades 58.2 51.4 | Deathguard Dillinger
accept A New Plague #368 | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
do Ulag the Cleaver | Tirisfal Glades 59.5 48.3
turnin Gordo's Task | Tirisfal Glades 57.4 48.8 | Junior Apothecary Holland
accept Doom Weed | Tirisfal Glades 57.4 48.8 | Junior Apothecary Holland
do Doom Weed | Tirisfal Glades 58.3 42.9
do A New Plague #368 | Tirisfal Glades 59.4 28.4
accept Proving Allegiance | Tirisfal Glades 68.2 41.9 | Gunther Arcanus
do Proving Allegiance | Tirisfal Glades 66.7 45.0
turnin Proving Allegiance | Tirisfal Glades 68.2 41.9 | Gunther Arcanus
accept The Prodigal Lich Returns | Tirisfal Glades 68.2 41.9 | Gunther Arcanus
do Rear Guard Patrol #356 | Tirisfal Glades 75.8 60.5
turnin Hides for the Forsaken | Tirisfal Glades 65.4 60.1 | Shelene Rhobart
turnin Rear Guard Patrol #356 | Tirisfal Glades 65.5 60.2 | Deathguard Linnea
accept Rear Guard Patrol #99156 | Tirisfal Glades 65.5 60.2 | Deathguard Linnea
turnin The Chill of Death | Tirisfal Glades 61.9 52.7 | Gretchen Dedmar
turnin Return to the Magistrate | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
turnin WANTED: Maggot Eye | Tirisfal Glades 60.6 51.8 | Executor Zygand
turnin Deaths in the Family | Tirisfal Glades 61.7 52.3 | Coleman Farthing
turnin The Haunted Mills | Tirisfal Glades 61.7 52.3 | Coleman Farthing
turnin Proof of Demise | Tirisfal Glades 60.9 52.0 | Deathguard Burgess
turnin At War With The Scarlet Crusade #370 | Tirisfal Glades 60.6 51.8 | Executor Zygand
accept At War With The Scarlet Crusade #371 | Tirisfal Glades 60.6 51.8 | Executor Zygand
accept Speak with Sevren | Tirisfal Glades 61.7 52.3 | Coleman Farthing
turnin Speak with Sevren | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
accept Report to Anastasia | Tirisfal Glades 62.0 52.5 | Cain Firesong
accept The Argent Emissary | Tirisfal Glades 61.5 53.5 | Deathguard Terrence
accept The Family Crypt | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
accept Raleigh and the Undercity | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
accept Learning to Ride #97203 | Tirisfal Glades 60.1 52.6 | Velma Warnam
do Learning to Ride #97203 | Tirisfal Glades 60.1 52.6
turnin Learning to Ride #97203 | Tirisfal Glades 59.9 52.7 | Zachariah Post
accept A Steed in Death as They Were in Life | Tirisfal Glades 59.9 52.7 | Zachariah Post
do A Steed in Death as They Were in Life | Tirisfal Glades 59.9 52.8
turnin A Steed in Death as They Were in Life | Tirisfal Glades 59.9 52.7 | Zachariah Post
turnin A New Plague #368 | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
accept Delivery to Silverpine Forest | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
accept A New Plague #369 | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
turnin Ulag the Cleaver | Tirisfal Glades 58.2 51.4 | Deathguard Dillinger
accept Speak with Coleman | Tirisfal Glades 58.2 51.4 | Deathguard Dillinger
turnin Doom Weed | Tirisfal Glades 57.4 48.8 | Junior Apothecary Holland
accept Tomb Weed | Tirisfal Glades 57.4 48.8 | Junior Apothecary Holland
do The Family Crypt | Tirisfal Glades 55.2 30.0
do Camping 101: Fishing #97956 | Tirisfal Glades 67.2 51.0
turnin Camping 101: Fishing #97956 | Tirisfal Glades 67.2 51.0 | Clyde Kellen
do At War With The Scarlet Crusade #371 | Tirisfal Glades 78.8 56.1
do A New Plague #369 | Tirisfal Glades 83.4 55.6
do Tomb Weed | Tirisfal Glades 75.2 61.0
turnin The Argent Emissary | Tirisfal Glades 65.9 61.1 | Hadric Harlson
accept Remnants of War | Tirisfal Glades 65.9 61.1 | Hadric Harlson
accept The Cult of the Damned | Tirisfal Glades 65.9 61.1 | Hadric Harlson
do The Cult of the Damned | Tirisfal Glades 66.0 61.6
do Remnants of War | Tirisfal Glades 65.7 62.8
turnin The Cult of the Damned | Tirisfal Glades 65.9 61.1 | Hadric Harlson
turnin Remnants of War | Tirisfal Glades 65.9 61.1 | Hadric Harlson
accept Bandarion Keep | Tirisfal Glades 65.9 61.1 | Hadric Harlson
accept Agamand Heirlooms | Tirisfal Glades 61.7 52.3 | Coleman Farthing
turnin Speak with Coleman | Tirisfal Glades 61.7 52.3 | Coleman Farthing
turnin The Family Crypt | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
turnin At War With The Scarlet Crusade #371 | Tirisfal Glades 60.6 51.8 | Executor Zygand
turnin A New Plague #369 | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
accept A New Plague #492 | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
accept At War With The Scarlet Crusade #372 | Tirisfal Glades 60.6 51.8 | Executor Zygand
turnin Tomb Weed | Tirisfal Glades 57.4 48.8 | Junior Apothecary Holland
do Agamand Heirlooms | Tirisfal Glades 52.7 27.0
accept A Paladin's Steed | Tirisfal Glades 22.1 44.7 | Danitha Morr
turnin A Paladin's Steed | Tirisfal Glades 22.1 44.7 | Danitha Morr
accept Diplomatic Incident | Tirisfal Glades 22.1 44.7 | Danitha Morr
accept A Lesson in Divinity #94427 | Tirisfal Glades 22.1 44.7 | Danitha Morr
turnin Bandarion Keep | Tirisfal Glades 22.0 44.7 | Leonid Barthalomew the Revered
accept A Righteous Cause | Tirisfal Glades 22.0 44.7 | Leonid Barthalomew the Revered
turnin A Righteous Cause | Tirisfal Glades 22.0 44.7 | Leonid Barthalomew the Revered
accept Leonid's Letter | Tirisfal Glades 22.0 44.7 | Leonid Barthalomew the Revered
accept Murlocs at the Gates | Tirisfal Glades 21.8 45.2 | Breton Samuels
turnin A Second Home | Tirisfal Glades 21.8 45.2 | Breton Samuels
accept As Above, So Below | Tirisfal Glades 22.0 47.2 | Hilda the Breaker
accept The One That Got Away | Tirisfal Glades 20.2 46.5 | Ephram Barbaro
do That Shadowvale Green Elixir | Tirisfal Glades 9.6 60.6
do As Above, So Below | Tirisfal Glades 9.3 61.0
do The One That Got Away | Tirisfal Glades 9.7 69.4
accept The Knight of Mourning | Tirisfal Glades 17.6 67.6 | Knight of Mourning
do The Knight of Mourning | Tirisfal Glades 17.6 67.6
turnin The Knight of Mourning | Tirisfal Glades 17.6 67.6 | Knight of Mourning
turnin The One That Got Away | Tirisfal Glades 20.2 46.5 | Ephram Barbaro
turnin As Above, So Below | Tirisfal Glades 22.0 47.2 | Hilda the Breaker
do Murlocs at the Gates | Tirisfal Glades 26.1 46.0
turnin Murlocs at the Gates | Tirisfal Glades 21.8 45.2 | Breton Samuels
accept Touring the Grounds | Tirisfal Glades 21.8 45.2 | Breton Samuels
do Touring the Grounds | Tirisfal Glades 22.1 44.7
turnin Touring the Grounds | Tirisfal Glades 22.1 44.7 | Danitha Morr
accept The Tarnished | Tirisfal Glades 22.1 44.7 | Danitha Morr
accept Making Repairs | Tirisfal Glades 22.7 44.7 | Jorin Croge
do The Tarnished | Tirisfal Glades 13.8 59.1
do Making Repairs | Tirisfal Glades 12.4 66.2
turnin The Tarnished | Tirisfal Glades 22.1 44.7 | Danitha Morr
accept A Token of Good Faith | Tirisfal Glades 22.1 44.7 | Danitha Morr
turnin Making Repairs | Tirisfal Glades 22.7 44.7 | Jorin Croge
turnin Report to Anastasia | Undercity 85.1 10.0 | Anastasia Hartwell
turnin Speak with Anastasia | Undercity 85.1 10.0 | Anastasia Hartwell
turnin The Prodigal Lich | Undercity 84.1 17.4 | Bethor Iceshard
turnin The Prodigal Lich Returns | Undercity 84.1 17.4 | Bethor Iceshard
turnin Halgar's Summons | Undercity 85.1 26.0 | Carendin Halgar
turnin Mennet Carkad | Undercity 83.5 69.1 | Mennet Carkad
do Camping 101: Engineering #97954 | Undercity 75.3 73.1
turnin Camping 101: Engineering #97954 | Undercity 75.3 73.1 | Graham Van Talen
turnin A Token of Good Faith | Undercity 58.0 91.8 | Lady Sylvanas Windrunner
turnin Leonid's Letter | Undercity 70.0 47.3 | Glix Xizzix
turnin A Lesson in Divinity #94427 | Undercity 65.5 37.5 | Tanis Alderwood
turnin Raleigh and the Undercity | Undercity 62.0 42.8 | Raleigh Andrean
do Camping 101: Mining #97959 | Undercity 56.0 37.4
turnin Camping 101: Mining #97959 | Undercity 56.0 37.4 | Brom Killian
do Camping 101: Blacksmithing #97952 | Undercity 60.2 29.1
turnin Camping 101: Blacksmithing #97952 | Undercity 60.2 29.1 | Basil Frye
turnin Diplomatic Incident | Silverpine Forest 43.4 41.1 | Trevan Rol
turnin Delivery to Silverpine Forest | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
accept A Lesson in Divinity #94436 | Tirisfal Glades 22.1 44.7 | Danitha Morr
turnin A Lesson in Divinity #94436 | Tirisfal Glades 21.9 44.5 | Deathguard Billmuth
accept A Lesson in Divinity #94438 | Tirisfal Glades 21.9 44.5 | Deathguard Billmuth
do At War With The Scarlet Crusade #372 | Tirisfal Glades 79.4 25.1
accept Vorrel's Revenge | Tirisfal Glades 82.6 33.8 | Vorrel Sengutz
turnin A New Plague #492 | Tirisfal Glades 61.9 51.4 | Captured Mountaineer
turnin At War With The Scarlet Crusade #372 | Tirisfal Glades 60.6 51.8 | Executor Zygand
turnin That Shadowvale Green Elixir | Tirisfal Glades 59.4 52.2 | Carolai Anise
turnin Agamand Heirlooms | Tirisfal Glades 61.7 52.3 | Coleman Farthing
accept Heirloom Weapon | Tirisfal Glades 61.7 52.3 | Coleman Farthing
turnin Heirloom Weapon | Tirisfal Glades 61.7 52.3 | Coleman Farthing
accept Scarlet Diversions | Tirisfal Glades 83.1 68.9 | High Executor Derrington
accept Argent Dawn Commission #5405 | Tirisfal Glades 83.2 68.4 | Argent Officer Garush
turnin Argent Dawn Commission #5405 | Tirisfal Glades 83.2 68.4 | Argent Officer Garush
accept A Plague Upon Thee #5901 | Tirisfal Glades 83.3 72.3 | Mickey Levine
accept Target: Dalson's Tears #5231 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
accept Target: Writhing Haunt #5233 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
do Vorrel's Revenge | Alterac Mountains 32.3 32.8
turnin Vorrel's Revenge | Hillsbrad Foothills 62.7 18.9 | Monika Sengutz
do Scarlet Diversions | Western Plaguelands 40.7 52.7
do Target: Dalson's Tears #5231 | Western Plaguelands 46.1 52.6
turnin Target: Dalson's Tears #5231 | Western Plaguelands 46.2 51.9 | Scourge Cauldron
do Target: Writhing Haunt #5233 | Western Plaguelands 52.9 66.1
turnin Target: Writhing Haunt #5233 | Western Plaguelands 53.0 65.6 | Scourge Cauldron
do A Plague Upon Thee #5901 | Eastern Plaguelands 21.5 28.8
turnin Scarlet Diversions | Tirisfal Glades 83.1 68.9 | High Executor Derrington
accept All Along the Watchtowers #5098 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
accept The Scourge Cauldrons #5228 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
turnin A Plague Upon Thee #5901 | Tirisfal Glades 83.3 72.3 | Mickey Levine
turnin The Scourge Cauldrons #5228 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
accept Target: Felstone Field #5229 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
accept A Plague Upon Thee #5902 | Tirisfal Glades 83.3 72.3 | Mickey Levine
accept Target: Gahrron's Withering #5235 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
do All Along the Watchtowers #5098 | Western Plaguelands 40.0 71.6
do Target: Felstone Field #5229 | Western Plaguelands 36.9 57.4
turnin Target: Felstone Field #5229 | Western Plaguelands 37.2 56.8 | Scourge Cauldron
turnin A Plague Upon Thee #5902 | Western Plaguelands 48.3 32.0 | Termite Barrel
do Target: Gahrron's Withering #5235 | Western Plaguelands 62.2 59.1
turnin Target: Gahrron's Withering #5235 | Western Plaguelands 62.5 58.5 | Scourge Cauldron
turnin All Along the Watchtowers #5098 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
accept Scholomance #838 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
accept Mission Accomplished! #5238 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
turnin Mission Accomplished! #5238 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
turnin Scholomance #838 | Tirisfal Glades 83.3 69.2 | Apothecary Dithers
accept Skeletal Fragments #964 | Tirisfal Glades 83.3 69.2 | Apothecary Dithers
accept A Cousin Abroad #97319 | Tirisfal Glades 83.2 68.4 | Argent Officer Garush
turnin A Lesson in Divinity #94438 | Tirisfal Glades 86.7 47.7 | Deathguard Falgan
accept A Lesson in Divinity #94440 | Tirisfal Glades 86.7 47.7 | Deathguard Falgan
do A Lesson in Divinity #94440 | Tirisfal Glades 87.1 43.2
do Rear Guard Patrol #99156 | Tirisfal Glades 80.3 47.2
turnin Rear Guard Patrol #99156 | Tirisfal Glades 65.5 60.2 | Deathguard Linnea
accept The Wrath of Rath'mael | Tirisfal Glades 65.2 60.2 | Deathguard Kristof
turnin A Lesson in Divinity #94440 | Tirisfal Glades 21.9 44.5 | Deathguard Billmuth
accept A Lesson in Divinity #94441 | Tirisfal Glades 21.9 44.5 | Deathguard Billmuth
turnin A Lesson in Divinity #94441 | Tirisfal Glades 22.1 44.7 | Danitha Morr
do Skeletal Fragments #964 | Western Plaguelands 54.5 80.9
turnin Skeletal Fragments #964 | Tirisfal Glades 83.3 69.2 | Apothecary Dithers
accept Mold Rhymes With... #5514 | Tirisfal Glades 83.3 69.2 | Apothecary Dithers
turnin Mold Rhymes With... #5514 | Tanaris 51.5 28.8 | Krinkle Goodsteel
turnin A Cousin Abroad #97319 | Mount Hyjal 79.9 70.7 | Thark Gorax
accept Alas, Andorhal #105 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
do Alas, Andorhal #105 | Western Plaguelands 45.3 69.2
turnin Alas, Andorhal #105 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
accept The Last Barov #5342 | Tirisfal Glades 83.1 71.6 | Alexi Barov
do The Last Barov #5342 | Western Plaguelands 43.4 83.7
turnin The Last Barov #5342 | Tirisfal Glades 83.1 71.6 | Alexi Barov
accept Araj's Scarab #5804 | Tirisfal Glades 83.3 69.2 | Apothecary Dithers
do Araj's Scarab #5804 | Western Plaguelands 45.3 69.2
turnin Araj's Scarab #5804 | Tirisfal Glades 83.3 69.2 | Apothecary Dithers
accept The Key to Scholomance #5511 | Tirisfal Glades 83.3 69.2 | Apothecary Dithers
turnin The Key to Scholomance #5511 | Tirisfal Glades 83.3 69.2 | Apothecary Dithers
do The Wrath of Rath'mael | Undercity 72.4 11.4
accept Due Sacrifice | Tirisfal Glades 22.1 44.7 | Danitha Morr
turnin Due Sacrifice | Orgrimmar 35.7 86.9 | Zayus
accept Exorcising Terrordale #97176 | Tirisfal Glades 22.1 44.7 | Danitha Morr
do Exorcising Terrordale #97176 | Eastern Plaguelands 11.8 21.3
turnin Exorcising Terrordale #97176 | Tirisfal Glades 22.1 44.7 | Danitha Morr
accept Ott of Tarren Mill | Tirisfal Glades 22.1 44.7 | Danitha Morr
turnin Ott of Tarren Mill | Hillsbrad Foothills 60.4 26.2 | Ott
turnin The Wrath of Rath'mael | Tirisfal Glades 65.2 60.2 | Deathguard Kristof
accept Swift as the Wind #99208 | Tirisfal Glades 60.1 52.6 | Velma Warnam
do Swift as the Wind #99208 | Tirisfal Glades 60.1 52.6
turnin Swift as the Wind #99208 | Tirisfal Glades 59.9 52.7 | Zachariah Post
accept An Epic Ride #99211 | Tirisfal Glades 59.9 52.7 | Zachariah Post
do An Epic Ride #99211 | Tirisfal Glades 59.9 52.7
turnin An Epic Ride #99211 | Tirisfal Glades 59.9 52.7 | Zachariah Post
accept Again Into the Great Ossuary #100282 | Tirisfal Glades 22.1 44.7 | Danitha Morr
turnin Again Into the Great Ossuary #100282 | Tirisfal Glades 22.1 44.7 | Danitha Morr
accept Barov Family Fortune #5341 | Tirisfal Glades 83.1 71.6 | Alexi Barov
do Barov Family Fortune #5341 | Western Plaguelands 69.7 73.2
turnin Barov Family Fortune #5341 | Tirisfal Glades 83.1 71.6 | Alexi Barov
]==] },
{ name = "Silverpine Forest 11-21 quests (Horde)", faction = "H", text = [==[
# Zone guide for Silverpine Forest (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Prove Your Worth | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
do Prove Your Worth | Silverpine Forest 49.1 39.6
turnin Prove Your Worth | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
accept Arugal's Folly #422 | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
do Arugal's Folly #422 | Silverpine Forest 52.8 28.6
turnin Arugal's Folly #422 | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
accept Arugal's Folly #423 | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
do Arugal's Folly #423 | Silverpine Forest 43.2 32.0
turnin Arugal's Folly #423 | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
accept Arugal's Folly #424 | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
do Arugal's Folly #424 | Silverpine Forest 58.6 44.9
turnin Arugal's Folly #424 | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
accept Lost Deathstalkers | Silverpine Forest 43.4 40.9 | High Executor Hadrec
accept Border Crossings | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
accept The Dead Fields | Silverpine Forest 43.4 40.9 | High Executor Hadrec
do The Dead Fields | Silverpine Forest 45.3 21.2
turnin Lost Deathstalkers | Silverpine Forest 53.5 13.4 | Rane Yorick
accept Wild Hearts | Silverpine Forest 53.5 13.4 | Rane Yorick
do Wild Hearts | Silverpine Forest 55.3 12.6
accept Escorting Erland | Silverpine Forest 56.2 9.2 | Deathstalker Erland
do Escorting Erland | Silverpine Forest 54.4 13.4
turnin Escorting Erland | Silverpine Forest 53.5 13.4 | Rane Yorick
accept The Deathstalkers' Report | Silverpine Forest 53.5 13.4 | Rane Yorick
turnin Border Crossings | Silverpine Forest 49.9 60.3 | Dalaran Crate
accept Maps and Runes | Silverpine Forest 49.9 60.3 | Dalaran Crate
accept Supplying the Sepulcher | Silverpine Forest 43.4 41.7 | Deathguard Podrig
accept A Recipe For Death #447 | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
turnin The Dead Fields | Silverpine Forest 43.4 40.9 | High Executor Hadrec
turnin Wild Hearts | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
turnin The Deathstalkers' Report | Silverpine Forest 43.4 40.9 | High Executor Hadrec
accept Return to Quinn | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
accept Speak with Renferrel | Silverpine Forest 43.4 40.9 | High Executor Hadrec
accept Report to Hadrec | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
accept The Decrepit Ferry | Silverpine Forest 43.4 40.9 | High Executor Hadrec
turnin Speak with Renferrel | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
turnin Report to Hadrec | Silverpine Forest 43.4 40.9 | High Executor Hadrec
accept Zinge's Delivery | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
turnin Maps and Runes | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
accept Dalar's Analysis | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
accept Arugal's Folly #99 | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
turnin Dalar's Analysis | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
accept Dalaran's Intentions | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
turnin Dalaran's Intentions | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
accept Ambermill Investigations | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
turnin Supplying the Sepulcher | Silverpine Forest 45.6 42.6 | Karos Razok
accept Ride to the Undercity | Silverpine Forest 45.6 42.6 | Karos Razok
do Ambermill Investigations | Silverpine Forest 59.1 61.9
turnin The Decrepit Ferry | Silverpine Forest 58.4 34.9 | Corpse Laden Boat
accept Rot Hide Clues | Silverpine Forest 58.4 34.9 | Corpse Laden Boat
turnin Ambermill Investigations | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
turnin Rot Hide Clues | Silverpine Forest 43.4 40.9 | High Executor Hadrec
accept The Engraved Ring | Silverpine Forest 43.4 40.9 | High Executor Hadrec
accept Rot Hide Ichor | Silverpine Forest 43.4 40.9 | High Executor Hadrec
turnin Return to Quinn | Silverpine Forest 53.4 12.6 | Quinn Yorick
accept Wild Eyes | Silverpine Forest 53.4 12.6 | Quinn Yorick
do Wild Eyes | Silverpine Forest 59.4 17.5
do Rot Hide Ichor | Silverpine Forest 65.7 23.8
turnin Rot Hide Ichor | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
turnin Wild Eyes | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
accept Return to Quinn (Again) | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
accept Rot Hide Origins | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
accept Watching the Roads | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
do Watching the Roads | Silverpine Forest 65.8 50.7
turnin Watching the Roads | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
accept The Weaver | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
do A Recipe For Death #447 | Silverpine Forest 50.8 44.9
turnin Return to Quinn (Again) | Silverpine Forest 53.4 12.6 | Quinn Yorick
accept Ivar the Foul | Silverpine Forest 53.5 13.4 | Rane Yorick
do Ivar the Foul | Silverpine Forest 51.5 13.9
turnin Ivar the Foul | Silverpine Forest 53.5 13.4 | Rane Yorick
turnin The Engraved Ring | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
turnin Rot Hide Origins | Undercity 84.1 17.4 | Bethor Iceshard
turnin Ride to the Undercity | Undercity 61.5 41.8 | Gordon Wendham
turnin Zinge's Delivery | Undercity 50.1 68.0 | Apothecary Zinge
turnin A Recipe For Death #447 | Undercity 48.8 69.3 | Master Apothecary Faranell
do The Weaver | Silverpine Forest 63.4 64.3
turnin The Weaver | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
accept Beren's Peril | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
accept A Frightened Request | Silverpine Forest 44.5 43.0 | Tabitha Heartweaver
do Beren's Peril | Silverpine Forest 57.4 70.8
accept Pyrewood Ambush | Silverpine Forest 46.5 74.4 | Deathstalker Faerleia
do Pyrewood Ambush | Silverpine Forest 46.5 74.1
turnin Pyrewood Ambush | Silverpine Forest 46.5 74.4 | Deathstalker Faerleia
do Arugal's Folly #99 | Silverpine Forest 45.4 73.1
turnin Beren's Peril | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
turnin Arugal's Folly #99 | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
accept Stop the Spread | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
accept Arugal's Folly #98298 | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
accept A Recipe For Death #451 | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
accept Journey to Hillsbrad Foothills | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
accept A Curious Pair | Silverpine Forest 43.4 41.1 | Trevan Rol
turnin A Curious Pair | Silverpine Forest 45.8 41.9 | Deathguard Baldren
accept A Grim Fate | Silverpine Forest 45.8 41.9 | Deathguard Baldren
do Arugal's Folly #98298 | Silverpine Forest 58.7 42.3
turnin Arugal's Folly #98298 | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
do A Recipe For Death #451 | Silverpine Forest 56.1 27.7
accept The Hidden Niche | Silverpine Forest 67.9 24.8 | Shallow Grave
turnin The Hidden Niche | Silverpine Forest 65.4 24.8 | Dusty Shelf
accept Wand to Bethor | Silverpine Forest 65.4 24.8 | Dusty Shelf
do A Grim Fate | Silverpine Forest 65.0 34.1
turnin A Grim Fate | Silverpine Forest 65.0 34.1 | Charred Remains
accept Into Fenris Keep | Silverpine Forest 65.0 34.1 | Charred Remains
turnin Into Fenris Keep | Silverpine Forest 65.6 23.3 | Lumina Windsinger
accept Lumina Windsinger | Silverpine Forest 65.6 23.3 | Lumina Windsinger
do Lumina Windsinger | Silverpine Forest 65.6 24.0
turnin Lumina Windsinger | Silverpine Forest 65.6 23.3 | Lumina Windsinger
accept The Windshaper's Wrath | Silverpine Forest 65.6 23.3 | Lumina Windsinger
do The Windshaper's Wrath | Silverpine Forest 65.6 23.3
do Stop the Spread | Silverpine Forest 46.1 85.6
accept The Horn of Xelthos #78307 | Silverpine Forest 47.1 71.0 | Dead Drop
turnin The Horn of Xelthos #78307 | Silverpine Forest 47.1 71.0 | Dead Drop
turnin The Windshaper's Wrath | Silverpine Forest 43.4 41.0 | Lumina Windsinger
turnin Stop the Spread | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
turnin Wand to Bethor | Undercity 84.1 17.4 | Bethor Iceshard
do A Frightened Request | Undercity 72.4 11.4
turnin A Recipe For Death #451 | Undercity 48.8 69.3 | Master Apothecary Faranell
turnin Journey to Hillsbrad Foothills | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Call of Water #100 | Silverpine Forest 38.3 44.6 | Brazier of Everfount
turnin Call of Water #100 | Silverpine Forest 38.6 44.6 | Minor Manifestation of Water
accept Call of Water #96 | Silverpine Forest 38.6 44.6 | Minor Manifestation of Water
turnin Call of Water #96 | The Barrens 65.8 43.8 | Islen Waterseer
accept The Tortured Soul | Silverpine Forest 58.1 69.8 | Offering Stone
do The Tortured Soul | Silverpine Forest 57.6 71.5
turnin The Tortured Soul | Silverpine Forest 58.1 69.8 | Offering Stone
accept The Offering of Blood | Silverpine Forest 58.1 69.8 | Offering Stone
do The Offering of Blood | Silverpine Forest 58.1 69.8
turnin The Offering of Blood | Silverpine Forest 58.1 69.8 | Offering Stone
turnin A Frightened Request | Silverpine Forest 44.5 43.0 | Tabitha Heartweaver
accept Assault on Fenris Isle | Silverpine Forest 43.4 40.9 | High Executor Hadrec
do Assault on Fenris Isle | Silverpine Forest 65.7 23.7
turnin Assault on Fenris Isle | Silverpine Forest 43.4 40.9 | High Executor Hadrec
accept The Debt | Silverpine Forest 43.4 41.0 | Lumina Windsinger
do The Debt | Silverpine Forest 43.4 41.0
turnin The Debt | Silverpine Forest 43.4 41.0 | Lumina Windsinger
accept Deathstalkers in Shadowfang | Silverpine Forest 43.4 40.9 | High Executor Hadrec
turnin Deathstalkers in Shadowfang | Silverpine Forest 44.8 67.8 | Deathstalker Vincent
accept An Underrated Talent | Silverpine Forest 43.4 41.1 | Trevan Rol
turnin An Underrated Talent | Hillsbrad Foothills 60.4 26.2 | Ott
accept Old Fire-Eye | Silverpine Forest 43.4 41.0 | Lumina Windsinger
do Old Fire-Eye | Silverpine Forest 49.1 85.7
turnin Old Fire-Eye | Silverpine Forest 43.4 41.0 | Lumina Windsinger
accept The Eye of Bhossca #78699 | Silverpine Forest 47.1 71.0 | Dead Drop
turnin The Eye of Bhossca #78699 | Silverpine Forest 47.1 71.0 | Dead Drop
accept Biding Our Time | Silverpine Forest 47.1 71.0 | Dead Drop
turnin Biding Our Time | Alterac Mountains 84.4 80.3 | Fahrad
accept A Moon-Kissed Blade | Silverpine Forest 43.4 41.0 | Lumina Windsinger
accept Arugal Must Die | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
do A Moon-Kissed Blade | Westfall 42.5 71.7
do Arugal Must Die | Westfall 42.5 71.7
turnin Arugal Must Die | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
turnin A Moon-Kissed Blade | Silverpine Forest 43.4 41.1 | Trevan Rol
accept Heart of Disruption #96984 | Silverpine Forest 68.6 45.1 | Image of Archmage Modera
do Heart of Disruption #96984 | Alterac Mountains 8.5 59.2
turnin Heart of Disruption #96984 | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
accept The Eye of Bhossca #78676 | Silverpine Forest 47.1 71.0 | Dead Drop
do The Eye of Bhossca #78676 | Tirisfal Glades 82.6 33.8
turnin The Eye of Bhossca #78676 | Silverpine Forest 47.1 71.0 | Dead Drop
]==] },
{ name = "Western Plaguelands 52-58 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Western Plaguelands (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Dispelling Evil | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept Clear the Way | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept A Plague Upon Thee #5903 | Western Plaguelands 43.4 84.8 | Nathaniel Dumah
accept Argent Dawn Commission #5401 | Western Plaguelands 43.0 83.6 | Argent Officer Pureheart
turnin Argent Dawn Commission #5401 | Western Plaguelands 43.0 83.6 | Argent Officer Pureheart
do Clear the Way | Western Plaguelands 48.1 80.7
accept A Strange Historian | Western Plaguelands 49.2 78.6 | Marlene Redpath
accept Little Pamela | Western Plaguelands 49.2 78.6 | Marlene Redpath
turnin Clear the Way | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept The Scourge Cauldrons #5215 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept All Along the Watchtowers #5097 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin The Scourge Cauldrons #5215 | Western Plaguelands 43.0 84.5 | High Priestess MacDonnell
accept Target: Felstone Field #5216 | Western Plaguelands 43.0 84.5 | High Priestess MacDonnell
do Dispelling Evil | Western Plaguelands 41.9 71.3
do Target: Felstone Field #5216 | Western Plaguelands 36.9 57.4
accept Better Late Than Never #5021 | Western Plaguelands 38.4 54.0 | Janice Felstone
accept Two Halves Become One | Western Plaguelands 38.4 54.0 | Janice Felstone
turnin Better Late Than Never #5021 | Western Plaguelands 38.7 55.2 | Janice's Parcel
accept Better Late Than Never #5022 | Western Plaguelands 38.7 55.2 | Janice's Parcel
turnin Target: Felstone Field #5216 | Western Plaguelands 37.2 56.8 | Scourge Cauldron
accept Return to Chillwind Camp #5217 | Western Plaguelands 37.2 56.8 | Scourge Cauldron
do Two Halves Become One | Western Plaguelands 38.0 56.4
accept Locked Away #5060 | Western Plaguelands 47.4 49.6 | Locked Cabinet
accept Mrs. Dalson's Diary | Western Plaguelands 47.8 50.7 | Mrs. Dalson's Diary
turnin Mrs. Dalson's Diary | Western Plaguelands 47.8 50.7 | Mrs. Dalson's Diary
do Locked Away #5060 | Western Plaguelands 48.2 49.7
turnin Locked Away #5060 | Western Plaguelands 47.4 49.6 | Locked Cabinet
accept Unfinished Business #6004 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
do Unfinished Business #6004 | Western Plaguelands 49.6 33.2
turnin Unfinished Business #6004 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
accept Unfinished Business #6023 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
do Unfinished Business #6023 | Western Plaguelands 55.2 23.6
turnin Unfinished Business #6023 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
turnin Two Halves Become One | Western Plaguelands 38.4 54.0 | Janice Felstone
accept A Matter of Time | Western Plaguelands 39.5 66.8 | Chromie
do A Matter of Time | Western Plaguelands 45.2 62.3
turnin A Matter of Time | Western Plaguelands 39.5 66.8 | Chromie
accept Counting Out Time #4972 | Western Plaguelands 39.5 66.8 | Chromie
do Counting Out Time #4972 | Western Plaguelands 40.8 67.1
turnin Counting Out Time #4972 | Western Plaguelands 39.5 66.8 | Chromie
do All Along the Watchtowers #5097 | Western Plaguelands 40.0 71.6
turnin All Along the Watchtowers #5097 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin Return to Chillwind Camp #5217 | Western Plaguelands 43.0 84.5 | High Priestess MacDonnell
accept Target: Dalson's Tears #5219 | Western Plaguelands 43.0 84.5 | High Priestess MacDonnell
do Target: Dalson's Tears #5219 | Western Plaguelands 46.1 52.6
turnin Target: Dalson's Tears #5219 | Western Plaguelands 46.2 51.9 | Scourge Cauldron
accept Return to Chillwind Camp #5220 | Western Plaguelands 46.2 51.9 | Scourge Cauldron
accept The Wildlife Suffers Too #4984 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
do The Wildlife Suffers Too #4984 | Western Plaguelands 51.1 64.4
turnin The Wildlife Suffers Too #4984 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
accept The Wildlife Suffers Too #4985 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
do The Wildlife Suffers Too #4985 | Western Plaguelands 54.2 61.2
accept River Ends | Western Plaguelands 70.1 44.1 | Fallen Skyborne
turnin River Ends | Western Plaguelands 70.1 44.1 | Argent Wayfinder
do A Plague Upon Thee #5903 | Eastern Plaguelands 21.5 28.8
turnin Little Pamela | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
turnin Better Late Than Never #5022 | Stormwind City 57.2 48.1 | Royal Factor Bathrilor
turnin Return to Chillwind Camp #5220 | Western Plaguelands 43.0 84.5 | High Priestess MacDonnell
accept Target: Writhing Haunt #5222 | Western Plaguelands 43.0 84.5 | High Priestess MacDonnell
do Target: Writhing Haunt #5222 | Western Plaguelands 52.9 66.1
turnin The Wildlife Suffers Too #4985 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
accept Glyphed Oaken Branch #4986 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
turnin Target: Writhing Haunt #5222 | Western Plaguelands 53.0 65.6 | Scourge Cauldron
accept Return to Chillwind Camp #5223 | Western Plaguelands 53.0 65.6 | Scourge Cauldron
turnin Return to Chillwind Camp #5223 | Western Plaguelands 43.0 84.5 | High Priestess MacDonnell
accept Target: Gahrron's Withering #5225 | Western Plaguelands 43.0 84.5 | High Priestess MacDonnell
turnin Dispelling Evil | Western Plaguelands 52.0 83.3 | High Priest Thel'danis
accept Inert Scourgestones | Western Plaguelands 52.0 83.3 | High Priest Thel'danis
do Target: Gahrron's Withering #5225 | Western Plaguelands 62.2 59.1
turnin Target: Gahrron's Withering #5225 | Western Plaguelands 62.5 58.5 | Scourge Cauldron
accept Return to Chillwind Camp #5226 | Western Plaguelands 62.5 58.5 | Scourge Cauldron
accept Scarlet Subterfuge | Western Plaguelands 50.8 77.8 | Myranda the Hag
do Scarlet Subterfuge | Western Plaguelands 50.8 77.8
do A Strange Historian | Western Plaguelands 49.7 76.8
accept Barov Family Fortune #5343 | Western Plaguelands 43.4 83.7 | Weldon Barov
turnin Return to Chillwind Camp #5226 | Western Plaguelands 43.0 84.5 | High Priestess MacDonnell
accept A Cousin Abroad #92842 | Western Plaguelands 43.0 83.6 | Argent Officer Pureheart
accept Araj's Scarab #5803 | Western Plaguelands 42.7 83.8 | Alchemist Arbington
accept Alas, Andorhal #211 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin Inert Scourgestones | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept Forging the Mightstone | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept Scholomance #5533 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept Mission Accomplished! #5237 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin Scholomance #5533 | Western Plaguelands 42.7 83.8 | Alchemist Arbington
turnin Mission Accomplished! #5237 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept Skeletal Fragments #5537 | Western Plaguelands 42.7 83.8 | Alchemist Arbington
do Skeletal Fragments #5537 | Western Plaguelands 49.6 76.6
turnin Skeletal Fragments #5537 | Western Plaguelands 42.7 83.8 | Alchemist Arbington
accept Mold Rhymes With... #5538 | Western Plaguelands 42.7 83.8 | Alchemist Arbington
turnin A Plague Upon Thee #5903 | Western Plaguelands 43.4 84.8 | Nathaniel Dumah
accept A Plague Upon Thee #5904 | Western Plaguelands 43.4 84.8 | Nathaniel Dumah
accept The Eastern Plagues | Western Plaguelands 43.6 84.5 | Flint Shadowmore
turnin A Strange Historian | Western Plaguelands 39.5 66.8 | Chromie
accept The Annals of Darrowshire | Western Plaguelands 39.5 66.8 | Chromie
do A Plague Upon Thee #5904 | Western Plaguelands 48.4 32.0
turnin A Plague Upon Thee #5904 | Western Plaguelands 48.3 32.0 | Termite Barrel
accept A Plague Upon Thee #6389 | Western Plaguelands 48.3 32.0 | Termite Barrel
accept Unfinished Business #6025 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
turnin Scarlet Subterfuge | Western Plaguelands 42.0 14.8 | Highlord Taelan Fordring
accept In Dreams | Western Plaguelands 42.0 14.8 | Highlord Taelan Fordring
do Unfinished Business #6025 | Western Plaguelands 45.8 18.2
do In Dreams | Western Plaguelands 53.9 24.3
turnin In Dreams | Western Plaguelands 54.0 24.4 | Tirion Fordring
turnin Unfinished Business #6025 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
do Araj's Scarab #5803 | Western Plaguelands 45.3 69.2
do Alas, Andorhal #211 | Western Plaguelands 45.3 69.2
do The Annals of Darrowshire | Western Plaguelands 43.6 70.0
turnin The Annals of Darrowshire | Western Plaguelands 39.5 66.8 | Chromie
accept Brother Carlin | Western Plaguelands 39.5 66.8 | Chromie
accept Catalogue of the Wayward | Western Plaguelands 39.4 66.8 | Jeziba
turnin Catalogue of the Wayward | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
accept Legplates of the Chromatic Defier | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
accept Breastplate of the Chromatic Flight | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
turnin Araj's Scarab #5803 | Western Plaguelands 42.7 83.8 | Alchemist Arbington
accept The Key to Scholomance #5505 | Western Plaguelands 42.7 83.8 | Alchemist Arbington
turnin The Key to Scholomance #5505 | Western Plaguelands 42.7 83.8 | Alchemist Arbington
turnin Alas, Andorhal #211 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin A Plague Upon Thee #6389 | Western Plaguelands 43.4 84.8 | Nathaniel Dumah
do Forging the Mightstone | Swamp of Sorrows 69.9 53.5
turnin Brother Carlin | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
do The Eastern Plagues | Eastern Plaguelands 24.3 68.1
turnin Glyphed Oaken Branch #4986 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
turnin Mold Rhymes With... #5538 | Tanaris 51.5 28.8 | Krinkle Goodsteel
turnin A Cousin Abroad #92842 | Mount Hyjal 79.8 70.7 | Quintus Wainworth
turnin Forging the Mightstone | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept The Last Barov #5344 | Western Plaguelands 43.4 83.7 | Weldon Barov
do The Last Barov #5344 | Tirisfal Glades 83.1 71.6
turnin The Last Barov #5344 | Western Plaguelands 43.4 83.7 | Weldon Barov
turnin The Eastern Plagues | Western Plaguelands 43.6 84.5 | Flint Shadowmore
accept The Blightcaller Cometh | Western Plaguelands 43.6 84.5 | Flint Shadowmore
accept Of Love and Family #5848 | Western Plaguelands 65.8 75.4 | Artist Renfray
accept Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept The Lich, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept The Human, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
do Breastplate of the Chromatic Flight | Searing Gorge 34.8 85.3
do Of Love and Family #5848 | Searing Gorge 34.8 85.3
turnin The Blightcaller Cometh | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
do The Human, Ras Frostwhisper | Arathi Highlands 18.5 66.2
turnin Breastplate of the Chromatic Flight | Western Plaguelands 39.4 66.8 | Jeziba
turnin The Human, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept The Dying, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
turnin Of Love and Family #5848 | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin The Dying, Ras Frostwhisper | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
do Legplates of the Chromatic Defier | Searing Gorge 34.8 85.3
do Barov Family Fortune #5343 | Searing Gorge 34.8 85.3
do Doctor Theolen Krastinov, the Butcher | Searing Gorge 34.8 85.3
do The Lich, Ras Frostwhisper | Searing Gorge 34.8 85.3
do Kirtonos the Herald | Searing Gorge 34.8 85.3
turnin The Lich, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
turnin Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
turnin Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Krastinov's Bag of Horrors | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
do Krastinov's Bag of Horrors | Western Plaguelands 69.7 73.2
turnin Krastinov's Bag of Horrors | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
turnin Barov Family Fortune #5343 | Western Plaguelands 43.4 83.7 | Weldon Barov
turnin Legplates of the Chromatic Defier | Western Plaguelands 39.4 66.8 | Jeziba
]==] },
{ name = "Western Plaguelands 52-57 quests (Horde)", faction = "H", text = [==[
# Zone guide for Western Plaguelands (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept A Strange Historian | Western Plaguelands 49.2 78.6 | Marlene Redpath
accept Little Pamela | Western Plaguelands 49.2 78.6 | Marlene Redpath
do A Strange Historian | Western Plaguelands 49.7 76.8
accept The Wildlife Suffers Too #4984 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
accept Return to the Bulwark #5234 | Western Plaguelands 53.0 65.6 | Scourge Cauldron
do The Wildlife Suffers Too #4984 | Western Plaguelands 51.1 64.4
turnin The Wildlife Suffers Too #4984 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
accept The Wildlife Suffers Too #4985 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
do The Wildlife Suffers Too #4985 | Western Plaguelands 54.2 61.2
turnin The Wildlife Suffers Too #4985 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
accept Glyphed Oaken Branch #4987 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
accept Better Late Than Never #5021 | Western Plaguelands 38.4 54.0 | Janice Felstone
accept Two Halves Become One | Western Plaguelands 38.4 54.0 | Janice Felstone
turnin Better Late Than Never #5021 | Western Plaguelands 38.7 55.2 | Janice's Parcel
accept Better Late Than Never #5023 | Western Plaguelands 38.7 55.2 | Janice's Parcel
do Two Halves Become One | Western Plaguelands 38.0 56.4
turnin Two Halves Become One | Western Plaguelands 38.4 54.0 | Janice Felstone
accept Locked Away #5060 | Western Plaguelands 47.4 49.6 | Locked Cabinet
accept Mrs. Dalson's Diary | Western Plaguelands 47.8 50.7 | Mrs. Dalson's Diary
turnin Mrs. Dalson's Diary | Western Plaguelands 47.8 50.7 | Mrs. Dalson's Diary
do Locked Away #5060 | Western Plaguelands 48.2 49.7
turnin Locked Away #5060 | Western Plaguelands 47.4 49.6 | Locked Cabinet
accept A Plague Upon Thee #6390 | Western Plaguelands 48.3 32.0 | Termite Barrel
accept Unfinished Business #6004 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
do Unfinished Business #6004 | Western Plaguelands 49.6 33.2
turnin Unfinished Business #6004 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
accept Unfinished Business #6023 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
do Unfinished Business #6023 | Western Plaguelands 55.2 23.6
turnin Unfinished Business #6023 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
turnin Return to the Bulwark #5234 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
turnin A Plague Upon Thee #6390 | Tirisfal Glades 83.3 72.3 | Mickey Levine
turnin Little Pamela | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
accept Return to the Bulwark #5230 | Western Plaguelands 37.2 56.8 | Scourge Cauldron
turnin A Strange Historian | Western Plaguelands 39.5 66.8 | Chromie
accept The Annals of Darrowshire | Western Plaguelands 39.5 66.8 | Chromie
accept A Matter of Time | Western Plaguelands 39.5 66.8 | Chromie
do A Matter of Time | Western Plaguelands 45.2 62.3
turnin A Matter of Time | Western Plaguelands 39.5 66.8 | Chromie
accept Counting Out Time #4972 | Western Plaguelands 39.5 66.8 | Chromie
do Counting Out Time #4972 | Western Plaguelands 40.8 67.1
turnin Counting Out Time #4972 | Western Plaguelands 39.5 66.8 | Chromie
do The Annals of Darrowshire | Western Plaguelands 43.6 70.0
turnin The Annals of Darrowshire | Western Plaguelands 39.5 66.8 | Chromie
accept Brother Carlin | Western Plaguelands 39.5 66.8 | Chromie
accept Argent Dawn Commission #5401 | Western Plaguelands 43.0 83.6 | Argent Officer Pureheart
turnin Argent Dawn Commission #5401 | Western Plaguelands 43.0 83.6 | Argent Officer Pureheart
accept A Cousin Abroad #92842 | Western Plaguelands 43.0 83.6 | Argent Officer Pureheart
turnin Brother Carlin | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
turnin Better Late Than Never #5023 | Undercity 69.8 43.2 | Royal Overseer Bauhaus
turnin Return to the Bulwark #5230 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
accept Unfinished Business #6025 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
do Unfinished Business #6025 | Western Plaguelands 45.8 18.2
turnin Unfinished Business #6025 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
accept Return to the Bulwark #5232 | Western Plaguelands 46.2 51.9 | Scourge Cauldron
turnin Return to the Bulwark #5232 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
accept River Ends | Western Plaguelands 70.1 44.1 | Fallen Skyborne
turnin River Ends | Western Plaguelands 70.1 44.1 | Argent Wayfinder
accept Return to the Bulwark #5236 | Western Plaguelands 62.5 58.5 | Scourge Cauldron
turnin Return to the Bulwark #5236 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
turnin Glyphed Oaken Branch #4987 | Thunder Bluff 75.6 31.6 | Nara Wildmane
turnin A Cousin Abroad #92842 | Mount Hyjal 79.8 70.7 | Quintus Wainworth
accept Catalogue of the Wayward | Western Plaguelands 39.4 66.8 | Jeziba
turnin Catalogue of the Wayward | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
accept Emberstrife | Western Plaguelands 50.8 77.8 | Myranda the Hag
accept Scarlet Subterfuge | Western Plaguelands 50.8 77.8 | Myranda the Hag
do Scarlet Subterfuge | Western Plaguelands 50.8 77.8
accept Of Love and Family #5848 | Western Plaguelands 65.8 75.4 | Artist Renfray
accept The Human, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
turnin Scarlet Subterfuge | Western Plaguelands 42.0 14.8 | Highlord Taelan Fordring
accept In Dreams | Western Plaguelands 42.0 14.8 | Highlord Taelan Fordring
do In Dreams | Western Plaguelands 53.9 24.3
turnin In Dreams | Western Plaguelands 54.0 24.4 | Tirion Fordring
do The Human, Ras Frostwhisper | Arathi Highlands 18.5 66.2
turnin The Human, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept The Dying, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
turnin The Dying, Ras Frostwhisper | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin Emberstrife | Dustwallow Marsh 56.7 87.7 | Emberstrife
accept Breastplate of the Chromatic Flight | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
do Breastplate of the Chromatic Flight | Searing Gorge 34.8 85.3
do Of Love and Family #5848 | Searing Gorge 34.8 85.3
turnin Of Love and Family #5848 | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Breastplate of the Chromatic Flight | Western Plaguelands 39.4 66.8 | Jeziba
accept Legplates of the Chromatic Defier | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
accept The Lich, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
do Legplates of the Chromatic Defier | Searing Gorge 34.8 85.3
do Doctor Theolen Krastinov, the Butcher | Searing Gorge 34.8 85.3
do The Lich, Ras Frostwhisper | Searing Gorge 34.8 85.3
do Kirtonos the Herald | Searing Gorge 34.8 85.3
turnin The Lich, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
turnin Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
turnin Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Krastinov's Bag of Horrors | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
do Krastinov's Bag of Horrors | Western Plaguelands 69.7 73.2
turnin Krastinov's Bag of Horrors | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
turnin Legplates of the Chromatic Defier | Western Plaguelands 39.4 66.8 | Jeziba
]==] },
{ name = "Eastern Plaguelands 55-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Eastern Plaguelands (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Blood Tinged Skies | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Carrion Grubbage | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Demon Dogs | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Augustus' Receipt Book | Eastern Plaguelands 11.4 26.4 | Augustus the Touched
do Augustus' Receipt Book | Eastern Plaguelands 14.0 24.2
do Demon Dogs | Eastern Plaguelands 16.6 18.4
do Carrion Grubbage | Eastern Plaguelands 41.2 51.6
do Blood Tinged Skies | Eastern Plaguelands 40.1 59.3
accept Pamela's Doll | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
do Pamela's Doll | Eastern Plaguelands 32.6 79.6
turnin Pamela's Doll | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
accept Auntie Marlene | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
accept Uncle Carlin | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
accept Zaeldarr the Outcast | Eastern Plaguelands 69.9 53.7 | Caretaker Alen
accept Heroes of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
turnin Uncle Carlin | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Argent Dawn Commission #5503 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept Defenders of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Villains of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
turnin Argent Dawn Commission #5503 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
do Defenders of Darrowshire | Eastern Plaguelands 53.4 56.5
do Villains of Darrowshire | Eastern Plaguelands 46.9 55.4
turnin Demon Dogs | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Carrion Grubbage | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Blood Tinged Skies | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Redemption | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
do Redemption | Eastern Plaguelands 5.2 35.6
turnin Redemption | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Of Forgotten Memories | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
do Of Forgotten Memories | Eastern Plaguelands 23.8 74.2
accept Hameya's Plea | Eastern Plaguelands 22.9 73.0 | Torn Scroll
do Zaeldarr the Outcast | Eastern Plaguelands 23.1 72.6
turnin Of Forgotten Memories | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Of Lost Honor | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Augustus' Receipt Book | Eastern Plaguelands 11.4 26.4 | Augustus the Touched
accept Tormented By the Past | Eastern Plaguelands 46.5 16.0 | Aurora Skycaller
accept Stormwind's High Order | Eastern Plaguelands 50.9 11.5 | Adon
do Hameya's Plea | Eastern Plaguelands 62.0 11.1
do Of Lost Honor | Eastern Plaguelands 62.5 26.8
accept When Smokey Sings, I Get Violent | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
turnin Defenders of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Plagued Hatchlings | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Villains of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
turnin Zaeldarr the Outcast | Eastern Plaguelands 69.9 53.7 | Caretaker Alen
accept Oi! | Eastern Plaguelands 53.4 58.5 | Orthas
do Oi! | Eastern Plaguelands 53.5 58.6
turnin Oi! | Eastern Plaguelands 53.4 58.5 | Orthas
accept Oh No Ye Don't! | Eastern Plaguelands 53.4 58.5 | Orthas
do Oh No Ye Don't! | Eastern Plaguelands 35.8 27.2
do When Smokey Sings, I Get Violent | Eastern Plaguelands 35.0 31.0
turnin Hameya's Plea | Eastern Plaguelands 23.6 73.8 | Mound of Dirt
accept Find Myranda | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Of Lost Honor | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Of Love and Family #5846 | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Aurius' Reckoning | Eastern Plaguelands 26.5 10.4 | Aurius
turnin Aurius' Reckoning | Eastern Plaguelands 26.5 10.4 | Aurius
turnin Stormwind's High Order | Stormwind City 78.6 48.1 | Saera Wirraway
do Heroes of Darrowshire | Western Plaguelands 42.5 19.0
turnin Auntie Marlene | Western Plaguelands 49.2 78.6 | Marlene Redpath
turnin Find Myranda | Western Plaguelands 50.8 77.8 | Myranda the Hag
turnin Of Love and Family #5846 | Western Plaguelands 65.8 75.4 | Artist Renfray
turnin Oh No Ye Don't! | Eastern Plaguelands 53.4 58.5 | Orthas
accept A Wee Bit O' Necromancy | Eastern Plaguelands 53.4 58.5 | Orthas
accept The Great Ezra Grimm | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
turnin When Smokey Sings, I Get Violent | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
accept The Flesh Does Not Lie | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Heroes of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Marauders of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Above and Beyond | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept The Archivist | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
do Marauders of Darrowshire | Eastern Plaguelands 66.6 43.1
turnin Marauders of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Return to Chromie | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
turnin Tormented By the Past | Winterspring 56.1 44.4 | Remorseful Highborne
accept Send Me On Me Way | Eastern Plaguelands 23.0 73.5 | Rotting Dwarf Corpse
do Send Me On Me Way | Eastern Plaguelands 23.0 73.5
turnin Send Me On Me Way | Eastern Plaguelands 23.1 73.5 | Mysterious Chest
accept A Thane's Gratitude | Eastern Plaguelands 23.1 73.5 | Mysterious Chest
turnin A Thane's Gratitude | Eastern Plaguelands 23.1 73.5 | Mysterious Chest
accept Hidden Treasures | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
turnin Hidden Treasures | Eastern Plaguelands 30.9 77.8 | Joseph's Chest
accept The Restless Souls #5281 | Eastern Plaguelands 69.9 53.7 | Caretaker Alen
accept Lord Maxwell Tyrosus | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin Lord Maxwell Tyrosus | Eastern Plaguelands 71.9 48.4 | Lord Maxwell Tyrosus
accept The Argent Hold | Eastern Plaguelands 71.9 48.4 | Lord Maxwell Tyrosus
turnin The Argent Hold | Eastern Plaguelands 72.0 48.4 | The Argent Hold
accept Houses of the Holy | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin The Restless Souls #5281 | Eastern Plaguelands 11.4 26.6 | Egan
accept The Restless Souls #5282 | Eastern Plaguelands 11.4 26.6 | Egan
accept Menethil's Gift #5463 | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin Menethil's Gift #5463 | Eastern Plaguelands 26.5 10.4 | Menethil's Gift
accept Menethil's Gift #5464 | Eastern Plaguelands 26.5 10.4 | Menethil's Gift
turnin Menethil's Gift #5464 | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept Soulbound Keepsake | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin Return to Chromie | Western Plaguelands 39.5 66.8 | Chromie
turnin Soulbound Keepsake | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept Betina Bigglezink | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin Betina Bigglezink | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept Proof of Life | Eastern Plaguelands 26.5 10.4 | Ysida Harmon
turnin Proof of Life | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Strange Request | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Strange Request | Elwynn Forest 41.2 69.9
turnin Anthion's Strange Request | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Old Friend | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
turnin Anthion's Old Friend | Feralas 62.5 24.9 | Falrin Treeshaper
accept Dawn's Gambit | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept Anthion's Parting Words #84185 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Plagued Hatchlings | Western Plaguelands 69.7 73.2
do Dawn's Gambit | Western Plaguelands 69.7 73.2
do Anthion's Parting Words #84185 | Western Plaguelands 69.7 73.2
turnin Anthion's Parting Words #84185 | Ironforge 43.6 52.6 | Deliana
turnin Dawn's Gambit | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Plagued Hatchlings | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept Dead Man's Plea | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #84181 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #84184 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do A Wee Bit O' Necromancy | Eastern Plaguelands 26.5 10.4
do The Flesh Does Not Lie | Eastern Plaguelands 26.5 10.4
do The Great Ezra Grimm | Eastern Plaguelands 26.5 10.4
do Houses of the Holy | Eastern Plaguelands 26.5 10.4
do The Archivist | Eastern Plaguelands 26.5 10.4
do Above and Beyond | Eastern Plaguelands 26.5 10.4
do The Restless Souls #5282 | Eastern Plaguelands 26.5 10.4
do Dead Man's Plea | Eastern Plaguelands 26.5 10.4
do Anthion's Parting Words #84181 | Eastern Plaguelands 26.5 10.4
do Anthion's Parting Words #84184 | Eastern Plaguelands 26.5 10.4
turnin Dead Man's Plea | Eastern Plaguelands 26.5 10.4 | Ysida Harmon
turnin The Restless Souls #5282 | Eastern Plaguelands 11.4 26.6 | Egan
turnin A Wee Bit O' Necromancy | Eastern Plaguelands 23.0 73.5 | Rotting Dwarf Corpse
turnin The Great Ezra Grimm | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
turnin Houses of the Holy | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin The Flesh Does Not Lie | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept The Active Agent | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Above and Beyond | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin The Archivist | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
do The Active Agent | Eastern Plaguelands 26.5 10.4
turnin The Active Agent | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Anthion's Parting Words #84184 | Ironforge 43.6 52.6 | Deliana
turnin Anthion's Parting Words #84181 | Ironforge 43.6 52.6 | Deliana
accept Anthion's Parting Words #84179 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #84180 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #84182 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #84183 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #84186 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #97449 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
# From here on it's outside Eastern Plaguelands: do these on your way out.
do Anthion's Parting Words #84179 | Searing Gorge 34.8 85.3
do Anthion's Parting Words #84180 | Searing Gorge 34.8 85.3
do Anthion's Parting Words #84182 | Searing Gorge 34.8 85.3
do Anthion's Parting Words #84183 | Searing Gorge 34.8 85.3
do Anthion's Parting Words #84186 | Searing Gorge 34.8 85.3
do Anthion's Parting Words #97449 | Searing Gorge 34.8 85.3
turnin Anthion's Parting Words #97449 | Ironforge 43.6 52.6 | Deliana
turnin Anthion's Parting Words #84186 | Ironforge 43.6 52.6 | Deliana
turnin Anthion's Parting Words #84183 | Ironforge 43.6 52.6 | Deliana
turnin Anthion's Parting Words #84182 | Ironforge 43.6 52.6 | Deliana
turnin Anthion's Parting Words #84180 | Ironforge 43.6 52.6 | Deliana
turnin Anthion's Parting Words #84179 | Ironforge 43.6 52.6 | Deliana
]==] },
{ name = "Eastern Plaguelands 55-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Eastern Plaguelands (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Blood Tinged Skies | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Carrion Grubbage | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Demon Dogs | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Augustus' Receipt Book | Eastern Plaguelands 11.4 26.4 | Augustus the Touched
do Augustus' Receipt Book | Eastern Plaguelands 14.0 24.2
do Demon Dogs | Eastern Plaguelands 16.6 18.4
do Carrion Grubbage | Eastern Plaguelands 41.2 51.6
do Blood Tinged Skies | Eastern Plaguelands 40.1 59.3
accept Pamela's Doll | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
do Pamela's Doll | Eastern Plaguelands 32.6 79.6
turnin Pamela's Doll | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
accept Auntie Marlene | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
accept Uncle Carlin | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
accept Zaeldarr the Outcast | Eastern Plaguelands 69.9 53.7 | Caretaker Alen
accept Heroes of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
turnin Uncle Carlin | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Argent Dawn Commission #5503 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept Defenders of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Villains of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
turnin Argent Dawn Commission #5503 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
do Defenders of Darrowshire | Eastern Plaguelands 53.4 56.5
do Villains of Darrowshire | Eastern Plaguelands 46.9 55.4
turnin Demon Dogs | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Carrion Grubbage | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Blood Tinged Skies | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Redemption | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
do Redemption | Eastern Plaguelands 5.2 35.6
turnin Redemption | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Of Forgotten Memories | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept To Kill With Purpose | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept Un-Life's Little Annoyances | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept The Ranger Lord's Behest | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept Hameya's Plea | Eastern Plaguelands 22.9 73.0 | Torn Scroll
do Zaeldarr the Outcast | Eastern Plaguelands 23.1 72.6
do Of Forgotten Memories | Eastern Plaguelands 23.8 74.2
turnin Of Forgotten Memories | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Of Lost Honor | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Augustus' Receipt Book | Eastern Plaguelands 11.4 26.4 | Augustus the Touched
do To Kill With Purpose | Eastern Plaguelands 32.1 14.7
do The Ranger Lord's Behest | Eastern Plaguelands 44.9 15.7
accept Orgrimmar's Windshapers | Eastern Plaguelands 50.9 11.5 | Adon
do Hameya's Plea | Eastern Plaguelands 62.0 11.1
do Of Lost Honor | Eastern Plaguelands 62.5 26.8
accept When Smokey Sings, I Get Violent | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
turnin Defenders of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Plagued Hatchlings | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Villains of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
turnin Zaeldarr the Outcast | Eastern Plaguelands 69.9 53.7 | Caretaker Alen
accept Oi! | Eastern Plaguelands 53.4 58.5 | Orthas
do Oi! | Eastern Plaguelands 53.5 58.6
turnin Oi! | Eastern Plaguelands 53.4 58.5 | Orthas
accept Oh No Ye Don't! | Eastern Plaguelands 53.4 58.5 | Orthas
do Un-Life's Little Annoyances | Eastern Plaguelands 39.9 55.4
do Oh No Ye Don't! | Eastern Plaguelands 35.8 27.2
do When Smokey Sings, I Get Violent | Eastern Plaguelands 35.0 31.0
turnin Hameya's Plea | Eastern Plaguelands 23.6 73.8 | Mound of Dirt
turnin Un-Life's Little Annoyances | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin The Ranger Lord's Behest | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin To Kill With Purpose | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept The Corpulent One | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept Duskwing, Oh How I Hate Thee... | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
do Duskwing, Oh How I Hate Thee... | Eastern Plaguelands 26.1 59.0
turnin Duskwing, Oh How I Hate Thee... | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept Find Myranda | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Of Lost Honor | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Of Love and Family #5846 | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Aurius' Reckoning | Eastern Plaguelands 26.5 10.4 | Aurius
turnin Aurius' Reckoning | Eastern Plaguelands 26.5 10.4 | Aurius
do Heroes of Darrowshire | Western Plaguelands 42.5 19.0
turnin Auntie Marlene | Western Plaguelands 49.2 78.6 | Marlene Redpath
turnin Find Myranda | Western Plaguelands 50.8 77.8 | Myranda the Hag
turnin Of Love and Family #5846 | Western Plaguelands 65.8 75.4 | Artist Renfray
turnin Oh No Ye Don't! | Eastern Plaguelands 53.4 58.5 | Orthas
accept A Wee Bit O' Necromancy | Eastern Plaguelands 53.4 58.5 | Orthas
accept The Great Ezra Grimm | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
turnin When Smokey Sings, I Get Violent | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
accept The Flesh Does Not Lie | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Heroes of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Marauders of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Above and Beyond | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept The Archivist | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
do Marauders of Darrowshire | Eastern Plaguelands 66.6 43.1
turnin Marauders of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Return to Chromie | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Return to Nathanos | Eastern Plaguelands 75.2 71.2 | Crusader Lord Valdelmar
turnin Orgrimmar's Windshapers | Orgrimmar 38.1 39.0 | Corswyn Aseril
accept Send Me On Me Way | Eastern Plaguelands 23.0 73.5 | Rotting Dwarf Corpse
do Send Me On Me Way | Eastern Plaguelands 23.0 73.5
turnin Send Me On Me Way | Eastern Plaguelands 23.1 73.5 | Mysterious Chest
accept A Thane's Gratitude | Eastern Plaguelands 23.1 73.5 | Mysterious Chest
turnin A Thane's Gratitude | Eastern Plaguelands 23.1 73.5 | Mysterious Chest
accept Hidden Treasures | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
turnin Hidden Treasures | Eastern Plaguelands 30.9 77.8 | Joseph's Chest
accept The Restless Souls #5281 | Eastern Plaguelands 69.9 53.7 | Caretaker Alen
accept Lord Maxwell Tyrosus | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin Lord Maxwell Tyrosus | Eastern Plaguelands 71.9 48.4 | Lord Maxwell Tyrosus
accept The Argent Hold | Eastern Plaguelands 71.9 48.4 | Lord Maxwell Tyrosus
turnin The Argent Hold | Eastern Plaguelands 72.0 48.4 | The Argent Hold
accept Houses of the Holy | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin The Restless Souls #5281 | Eastern Plaguelands 11.4 26.6 | Egan
accept The Restless Souls #5282 | Eastern Plaguelands 11.4 26.6 | Egan
accept Menethil's Gift #5463 | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
do The Corpulent One | Eastern Plaguelands 47.7 24.9
turnin Menethil's Gift #5463 | Eastern Plaguelands 26.5 10.4 | Menethil's Gift
accept Menethil's Gift #5464 | Eastern Plaguelands 26.5 10.4 | Menethil's Gift
turnin Return to Nathanos | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept The Scarlet Oracle, Demetria | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin The Corpulent One | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept Ramstein | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept The Call to Command | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
do The Scarlet Oracle, Demetria | Eastern Plaguelands 63.3 67.2
turnin Menethil's Gift #5464 | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept Soulbound Keepsake | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin The Call to Command | Undercity 56.2 92.2 | Varimathras
turnin Return to Chromie | Western Plaguelands 39.5 66.8 | Chromie
turnin Soulbound Keepsake | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept Betina Bigglezink | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin Betina Bigglezink | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin The Scarlet Oracle, Demetria | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept Proof of Life | Eastern Plaguelands 26.5 10.4 | Ysida Harmon
turnin Proof of Life | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Strange Request | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Strange Request | Elwynn Forest 41.2 69.9
turnin Anthion's Strange Request | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Old Friend | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
turnin Anthion's Old Friend | Feralas 62.5 24.9 | Falrin Treeshaper
accept Manna-Enriched Horse Feed #97186 | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
do Manna-Enriched Horse Feed #97186 | Eastern Plaguelands 71.8 50.2
turnin Manna-Enriched Horse Feed #97186 | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept Dawn's Gambit | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept Anthion's Parting Words #84193 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Plagued Hatchlings | Western Plaguelands 69.7 73.2
do Dawn's Gambit | Western Plaguelands 69.7 73.2
do Anthion's Parting Words #84193 | Western Plaguelands 69.7 73.2
turnin Dawn's Gambit | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Plagued Hatchlings | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Anthion's Parting Words #84193 | Orgrimmar 35.0 38.3 | Mokvar
accept Dead Man's Plea | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #84189 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #84191 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do A Wee Bit O' Necromancy | Eastern Plaguelands 26.5 10.4
do The Flesh Does Not Lie | Eastern Plaguelands 26.5 10.4
do The Great Ezra Grimm | Eastern Plaguelands 26.5 10.4
do Houses of the Holy | Eastern Plaguelands 26.5 10.4
do The Archivist | Eastern Plaguelands 26.5 10.4
do Above and Beyond | Eastern Plaguelands 26.5 10.4
do The Restless Souls #5282 | Eastern Plaguelands 26.5 10.4
do Ramstein | Eastern Plaguelands 26.5 10.4
do Dead Man's Plea | Eastern Plaguelands 26.5 10.4
do Anthion's Parting Words #84189 | Eastern Plaguelands 26.5 10.4
do Anthion's Parting Words #84191 | Eastern Plaguelands 26.5 10.4
turnin Dead Man's Plea | Eastern Plaguelands 26.5 10.4 | Ysida Harmon
turnin The Restless Souls #5282 | Eastern Plaguelands 11.4 26.6 | Egan
turnin Ramstein | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin A Wee Bit O' Necromancy | Eastern Plaguelands 23.0 73.5 | Rotting Dwarf Corpse
turnin The Great Ezra Grimm | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
turnin Houses of the Holy | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin The Flesh Does Not Lie | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept The Active Agent | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Above and Beyond | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin The Archivist | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
do The Active Agent | Eastern Plaguelands 26.5 10.4
turnin The Active Agent | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Anthion's Parting Words #84191 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #84189 | Orgrimmar 35.0 38.3 | Mokvar
accept Anthion's Parting Words #84187 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #84188 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #84190 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #84192 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #84194 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #97413 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
# From here on it's outside Eastern Plaguelands: do these on your way out.
do Anthion's Parting Words #84187 | Searing Gorge 34.8 85.3
do Anthion's Parting Words #84188 | Searing Gorge 34.8 85.3
do Anthion's Parting Words #84190 | Searing Gorge 34.8 85.3
do Anthion's Parting Words #84192 | Searing Gorge 34.8 85.3
do Anthion's Parting Words #84194 | Searing Gorge 34.8 85.3
do Anthion's Parting Words #97413 | Searing Gorge 34.8 85.3
turnin Anthion's Parting Words #97413 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #84194 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #84192 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #84190 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #84188 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #84187 | Orgrimmar 35.0 38.3 | Mokvar
]==] },
{ name = "Hillsbrad Foothills 27-40 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Hillsbrad Foothills (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Hillsbrad's Hoard | Hillsbrad Foothills 46.4 50.2 | Captain McManus
do Hillsbrad's Hoard | Hillsbrad Foothills 29.6 42.6
turnin Hillsbrad's Hoard | Hillsbrad Foothills 46.4 50.2 | Captain McManus
accept Brewer's Trade | Hillsbrad Foothills 52.1 58.7 | Brewmeister Bilger
accept Down the Coast | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
accept A Lack of Virtue | Hillsbrad Foothills 51.2 66.4 | Tom "Half-fish" Wilson
do Down the Coast | Hillsbrad Foothills 47.4 64.7
turnin Down the Coast | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
accept Farren's Proof #559 | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
do Farren's Proof #559 | Hillsbrad Foothills 47.4 64.7
turnin Farren's Proof #559 | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
accept Farren's Proof #560 | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
turnin Farren's Proof #560 | Hillsbrad Foothills 49.5 58.7 | Marshal Redpath
accept Farren's Proof #561 | Hillsbrad Foothills 49.5 58.7 | Marshal Redpath
turnin Farren's Proof #561 | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
accept Stormwind Ho! | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
do Stormwind Ho! | Hillsbrad Foothills 54.4 62.0
do Brewer's Trade | Hillsbrad Foothills 71.7 79.8
turnin Stormwind Ho! | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
accept Reassignment | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
turnin Brewer's Trade | Hillsbrad Foothills 52.1 58.7 | Brewmeister Bilger
accept Soothing Turtle Bisque #555 | Hillsbrad Foothills 51.9 58.7 | Chef Jessen
accept Talk of the Town | Hillsbrad Foothills 51.6 58.6 | Barkeep Kelly
do Soothing Turtle Bisque #555 | Hillsbrad Foothills 48.9 55.0
turnin Soothing Turtle Bisque #555 | Hillsbrad Foothills 51.9 58.7 | Chef Jessen
accept Bartolo's Yeti Fur Cloak | Hillsbrad Foothills 49.4 55.5 | Bartolo Ginsetti
do Bartolo's Yeti Fur Cloak | Hillsbrad Foothills 48.9 55.0
turnin Bartolo's Yeti Fur Cloak | Hillsbrad Foothills 49.4 55.5 | Bartolo Ginsetti
accept Syndicate Assassins | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
accept An Alarming Request | Hillsbrad Foothills 48.3 60.0 | Emissary Jacques
accept Crushridge Bounty | Hillsbrad Foothills 49.5 58.7 | Marshal Redpath
accept Noble Deaths | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
accept Dark Council | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
accept Hints of a New Plague? #659 | Hillsbrad Foothills 50.4 59.0 | Phin Odelic
accept Letter to Stormpike | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
accept Costly Menace | Hillsbrad Foothills 52.4 56.0 | Darren Malvew
do Costly Menace | Hillsbrad Foothills 38.8 24.6
do Noble Deaths | Alterac Mountains 57.6 29.4
do Crushridge Bounty | Alterac Mountains 51.1 40.3
do Syndicate Assassins | Alterac Mountains 57.7 67.6
do Dark Council | Alterac Mountains 60.3 44.0
turnin Letter to Stormpike | Ironforge 74.6 11.7 | Prospector Stormpike
turnin Reassignment | Stormwind City 75.8 36.7 | Major Samuelson
turnin Hints of a New Plague? #659 | Arathi Highlands 60.2 53.8 | Quae
turnin An Alarming Request | Silverpine Forest 68.6 45.1 | Image of Archmage Modera
turnin A Lack of Virtue | Wetlands 8.7 58.1 | Bart Tidewater
turnin Talk of the Town | Stranglethorn Vale 27.0 77.2 | Nixxrax Fillamug
turnin Costly Menace | Hillsbrad Foothills 52.4 56.0 | Darren Malvew
turnin Noble Deaths | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
turnin Crushridge Bounty | Hillsbrad Foothills 49.5 58.7 | Marshal Redpath
turnin Syndicate Assassins | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
accept Baron's Demise | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
turnin Dark Council | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
accept Crushridge Warmongers | Hillsbrad Foothills 49.5 58.7 | Marshal Redpath
accept Magics of the Drowned City | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
accept Take Two With Water | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
accept Stormpike's Deciphering | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
accept Preserving Knowledge | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
accept In the Name of the Light | Hillsbrad Foothills 51.5 58.4 | Raleigh the Devout
do Take Two With Water | Stranglethorn Vale 21.2 27.8
do Magics of the Drowned City | Stranglethorn Vale 21.2 27.8
turnin Stormpike's Deciphering | Ironforge 74.6 11.7 | Prospector Stormpike
do Crushridge Warmongers | Alterac Mountains 35.6 53.2
do Preserving Knowledge | Alterac Mountains 36.3 53.8
do Baron's Demise | Alterac Mountains 47.8 17.1
turnin Baron's Demise | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
turnin Crushridge Warmongers | Hillsbrad Foothills 49.5 58.7 | Marshal Redpath
turnin Magics of the Drowned City | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
turnin Take Two With Water | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
turnin Preserving Knowledge | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
accept Return to Milton | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
turnin Return to Milton | Stormwind City 77.1 30.2 | Milton Sheaf
accept The Web of Magic | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
turnin The Web of Magic | Alterac Mountains 12.0 70.4 | Abra Cadabra
accept Findings for the Explorer's League | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
turnin Findings for the Explorer's League | Ironforge 77.5 11.8 | Historian Karnik
accept Your First Horse #99326 | Hillsbrad Foothills 52.2 55.5 | Merideth Carlson
do Your First Horse #99326 | Hillsbrad Foothills 52.3 55.5
turnin Your First Horse #99326 | Hillsbrad Foothills 52.2 55.5 | Merideth Carlson
accept A Newly Discovered Purpose... | Hillsbrad Foothills 67.5 14.8 | Brave Stonetorch
turnin A Newly Discovered Purpose... | Hillsbrad Foothills 67.5 14.8 | Brave Stonetorch
accept Manna-Enriched Horse Feed #7645 | Hillsbrad Foothills 52.2 55.5 | Merideth Carlson
do In the Name of the Light | Tirisfal Glades 82.6 33.8
do Manna-Enriched Horse Feed #7645 | Tirisfal Glades 83.3 68.1
turnin In the Name of the Light | Hillsbrad Foothills 51.5 58.4 | Raleigh the Devout
turnin Manna-Enriched Horse Feed #7645 | Hillsbrad Foothills 52.2 55.5 | Merideth Carlson
accept An Epic Ride #99367 | Hillsbrad Foothills 52.2 55.5 | Merideth Carlson
do An Epic Ride #99367 | Hillsbrad Foothills 52.3 55.3
turnin An Epic Ride #99367 | Hillsbrad Foothills 52.2 55.5 | Merideth Carlson
]==] },
{ name = "Hillsbrad Foothills 22-42 quests (Horde)", faction = "H", text = [==[
# Zone guide for Hillsbrad Foothills (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Time To Strike | Hillsbrad Foothills 20.8 47.4 | Deathstalker Lesh
turnin Time To Strike | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept Hinott's Assistance #2480 | Hillsbrad Foothills 61.6 19.2 | Serge Hinott
do Hinott's Assistance #2480 | Hillsbrad Foothills 61.6 19.2
turnin Hinott's Assistance #2480 | Hillsbrad Foothills 61.6 19.2 | Serge Hinott
accept Elixir of Suffering #496 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Blood of Innocents | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Battle of Hillsbrad #527 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept The Rescue | Hillsbrad Foothills 63.2 20.7 | Krusk
accept WANTED: Syndicate Personnel | Hillsbrad Foothills 62.6 20.8 | WANTED
accept Ott's Masterwork | Hillsbrad Foothills 60.4 26.2 | Ott
do Ott's Masterwork | Hillsbrad Foothills 60.4 26.2
turnin Ott's Masterwork | Hillsbrad Foothills 60.4 26.2 | Ott
accept The Moonsilver Blade | Hillsbrad Foothills 60.4 26.2 | Ott
do Elixir of Suffering #496 | Hillsbrad Foothills 56.9 28.1
do Blood of Innocents | Hillsbrad Foothills 65.4 48.7
do WANTED: Syndicate Personnel | Hillsbrad Foothills 65.4 46.6
do The Rescue | Hillsbrad Foothills 75.3 41.5
turnin WANTED: Syndicate Personnel | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
turnin The Rescue | Hillsbrad Foothills 63.2 20.7 | Krusk
turnin Elixir of Suffering #496 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
turnin Blood of Innocents | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Elixir of Suffering #499 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Return to Thunder Bluff #1067 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Elixir of Pain #501 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
turnin Elixir of Suffering #499 | Hillsbrad Foothills 61.6 19.1 | Umpi
do Elixir of Pain #501 | Hillsbrad Foothills 54.7 31.2
turnin Elixir of Pain #501 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Elixir of Pain #502 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Dangerous! | Hillsbrad Foothills 62.6 19.7 | Dangerous!
do Battle of Hillsbrad #527 | Hillsbrad Foothills 35.0 38.6
turnin Elixir of Pain #502 | Hillsbrad Foothills 32.7 35.3 | Stanley
do Dangerous! | Hillsbrad Foothills 32.6 39.8
turnin Battle of Hillsbrad #527 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
turnin Dangerous! | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept Battle of Hillsbrad #528 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept Souvenirs of Death | Hillsbrad Foothills 62.1 19.7 | Deathguard Samsa
do Souvenirs of Death | Hillsbrad Foothills 66.0 48.1
do Battle of Hillsbrad #528 | Hillsbrad Foothills 34.8 46.1
turnin Souvenirs of Death | Hillsbrad Foothills 62.1 19.7 | Deathguard Samsa
turnin Battle of Hillsbrad #528 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept Scout Support | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept Battle of Hillsbrad #529 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
turnin Scout Support | Hillsbrad Foothills 64.0 53.8 | Deathstalker Masoj
accept Valuable Vantages | Hillsbrad Foothills 64.0 53.8 | Deathstalker Masoj
do Valuable Vantages | Hillsbrad Foothills 74.2 73.4
do Battle of Hillsbrad #529 | Hillsbrad Foothills 32.1 44.4
turnin Battle of Hillsbrad #529 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept Battle of Hillsbrad #532 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept Elixir of Agony #509 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
do Battle of Hillsbrad #532 | Hillsbrad Foothills 30.2 41.1
do Elixir of Agony #509 | Hillsbrad Foothills 64.6 61.2
turnin Valuable Vantages | Hillsbrad Foothills 64.0 53.8 | Deathstalker Masoj
turnin Elixir of Agony #509 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Elixir of Agony #513 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
turnin Battle of Hillsbrad #532 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept Battle of Hillsbrad #539 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
do Battle of Hillsbrad #539 | Hillsbrad Foothills 32.0 53.2
turnin Elixir of Agony #513 | Undercity 48.8 69.3 | Master Apothecary Faranell
turnin Return to Thunder Bluff #1067 | Thunder Bluff 22.8 20.9 | Apothecary Zamah
turnin Battle of Hillsbrad #539 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept Battle of Hillsbrad #541 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept Humbert's Sword | Hillsbrad Foothills 62.8 20.2 | Deathguard Humbert
accept Helcular's Revenge #552 | Hillsbrad Foothills 63.9 19.7 | Novice Thaivand
accept Infiltration | Hillsbrad Foothills 63.2 20.7 | Krusk
do Helcular's Revenge #552 | Hillsbrad Foothills 46.4 34.0
accept Shrewd Negotiations | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
accept The Grave Knight | Hillsbrad Foothills 62.6 20.6 | Melisara
turnin Helcular's Revenge #552 | Hillsbrad Foothills 63.9 19.7 | Novice Thaivand
accept Helcular's Revenge #553 | Hillsbrad Foothills 63.9 19.7 | Novice Thaivand
accept Soothing Turtle Bisque #7321 | Hillsbrad Foothills 62.3 19.0 | Christoph Jeffcoat
accept Elixir of Agony #517 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
do Helcular's Revenge #553 | Hillsbrad Foothills 44.0 26.6
do Infiltration | Alterac Mountains 47.7 81.9
accept The Hammer May Fall | Hillsbrad Foothills 61.9 19.6 | Tallow
accept Key to the City | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
accept Prison Break In | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
accept Stone Tokens | Hillsbrad Foothills 61.5 20.9 | Keeper Bel'varil
turnin Infiltration | Hillsbrad Foothills 63.2 20.7 | Krusk
accept Regthar Deathgate | Hillsbrad Foothills 63.2 20.7 | Krusk
accept Gol'dir | Hillsbrad Foothills 63.2 20.7 | Krusk
turnin Helcular's Revenge #553 | Hillsbrad Foothills 52.8 53.4 | Helcular's Grave
do Stone Tokens | Hillsbrad Foothills 24.7 61.7
turnin Stone Tokens | Hillsbrad Foothills 61.5 20.9 | Keeper Bel'varil
accept Bracers of Binding | Hillsbrad Foothills 61.5 20.9 | Keeper Bel'varil
do Humbert's Sword | Hillsbrad Foothills 69.3 76.6
do Battle of Hillsbrad #541 | Hillsbrad Foothills 70.7 75.8
do Elixir of Agony #517 | Hillsbrad Foothills 72.4 79.8
do Bracers of Binding | Alterac Mountains 22.4 56.1
do The Grave Knight | Alterac Mountains 8.5 59.2
do Prison Break In | Alterac Mountains 17.8 83.2
do Key to the City | Alterac Mountains 16.3 89.3
do The Hammer May Fall | Arathi Highlands 36.2 46.7
turnin The Hammer May Fall | Arathi Highlands 74.2 33.9 | Drum Fel
turnin Bracers of Binding | Hillsbrad Foothills 61.5 20.9 | Keeper Bel'varil
turnin Prison Break In | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
turnin Key to the City | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
accept Dalaran Patrols | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
do Gol'dir | Alterac Mountains 60.0 43.7
turnin Gol'dir | Alterac Mountains 60.0 43.7 | Gol'dir
do Dalaran Patrols | Alterac Mountains 23.8 57.2
turnin Dalaran Patrols | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
accept Blood in the Streets | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
turnin The Moonsilver Blade | Silverpine Forest 43.4 41.1 | Trevan Rol
turnin Shrewd Negotiations | Silverpine Forest 68.6 45.1 | Image of Archmage Modera
do Blood in the Streets | Silverpine Forest 68.6 45.1
turnin Blood in the Streets | Silverpine Forest 68.6 45.1 | Image of Archmage Modera
turnin Regthar Deathgate | The Barrens 45.3 28.4 | Regthar Deathgate
accept WANTED: Baron Vardus | Hillsbrad Foothills 62.6 20.8 | WANTED
turnin The Grave Knight | Hillsbrad Foothills 62.6 20.6 | Melisara
accept The Crown of Will #518 | Hillsbrad Foothills 62.6 20.6 | Melisara
turnin Humbert's Sword | Hillsbrad Foothills 62.8 20.2 | Deathguard Humbert
accept Lord Aliden Perenolde | Hillsbrad Foothills 63.2 20.7 | Krusk
do The Crown of Will #518 | Alterac Mountains 43.9 49.0
do WANTED: Baron Vardus | Alterac Mountains 47.8 17.1
do Lord Aliden Perenolde | Alterac Mountains 39.3 14.6
turnin Lord Aliden Perenolde | Alterac Mountains 39.3 14.3 | Elysa
turnin The Crown of Will #518 | Hillsbrad Foothills 62.6 20.6 | Melisara
accept The Crown of Will #519 | Hillsbrad Foothills 62.6 20.6 | Melisara
turnin Battle of Hillsbrad #541 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept Battle of Hillsbrad #550 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
turnin WANTED: Baron Vardus | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
turnin Elixir of Agony #517 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Elixir of Agony #524 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Undamaged Venom Sac | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
turnin Elixir of Agony #524 | Hillsbrad Foothills 62.8 18.7 | Dusty Rug
do Soothing Turtle Bisque #7321 | Hillsbrad Foothills 62.3 19.0
do The Crown of Will #519 | Alterac Mountains 39.6 52.9
turnin Battle of Hillsbrad #550 | Undercity 56.2 92.2 | Varimathras
do Undamaged Venom Sac | The Hinterlands 31.0 72.5
turnin The Crown of Will #519 | Hillsbrad Foothills 62.6 20.6 | Melisara
accept The Crown of Will #520 | Hillsbrad Foothills 62.6 20.6 | Melisara
turnin Soothing Turtle Bisque #7321 | Hillsbrad Foothills 62.3 19.0 | Christoph Jeffcoat
turnin Undamaged Venom Sac | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Consult Master Gadrin | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
do The Crown of Will #520 | Alterac Mountains 35.7 54.2
turnin The Crown of Will #520 | Hillsbrad Foothills 62.6 20.6 | Melisara
accept The Crown of Will #521 | Hillsbrad Foothills 62.6 20.6 | Melisara
turnin The Crown of Will #521 | Undercity 57.6 93.8 | Sharlindra
turnin Consult Master Gadrin | Durotar 56.0 74.7 | Master Gadrin
accept Venom to the Undercity | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
turnin Venom to the Undercity | Undercity 48.8 69.3 | Master Apothecary Faranell
accept Ott's Finest Work | Hillsbrad Foothills 60.4 26.2 | Ott
turnin Ott's Finest Work | Tirisfal Glades 22.1 44.7 | Danitha Morr
accept Collection of Goods #97179 | Hillsbrad Foothills 60.4 26.2 | Ott
do Collection of Goods #97179 | Eastern Plaguelands 26.5 10.4
turnin Collection of Goods #97179 | Hillsbrad Foothills 60.4 26.2 | Ott
]==] },
{ name = "The Hinterlands 43-51 quests (Alliance)", faction = "A", text = [==[
# Zone guide for The Hinterlands (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Gryphon Master Talonaxe | The Hinterlands 11.8 46.8 | Falstad Wildhammer
accept Treaty Obligations | The Hinterlands 11.8 46.7 | Tove Redstone
turnin Gryphon Master Talonaxe | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
accept Rhapsody Shindigger | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
accept Witherbark Cages | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
accept Troll Necklace Bounty #2880 | The Hinterlands 14.8 44.6 | Fraggar Thundermantle
accept Food for Baby | The Hinterlands 14.2 43.6 | Agnar Beastamer
accept Skulk Rock Clean-up | The Hinterlands 14.8 44.6 | Fraggar Thundermantle
do Troll Necklace Bounty #2880 | The Hinterlands 23.7 57.3
do Witherbark Cages | The Hinterlands 23.3 58.8
accept Rhapsody's Tale | The Hinterlands 26.9 48.6 | Rhapsody Shindigger
turnin Rhapsody Shindigger | The Hinterlands 26.9 48.6 | Rhapsody Shindigger
turnin Witherbark Cages | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
accept The Altar of Zul | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
do Skulk Rock Clean-up | The Hinterlands 45.5 40.4
do Food for Baby | The Hinterlands 54.2 42.8
do The Altar of Zul | The Hinterlands 49.0 68.7
turnin Troll Necklace Bounty #2880 | The Hinterlands 14.8 44.6 | Fraggar Thundermantle
turnin Skulk Rock Clean-up | The Hinterlands 14.8 44.6 | Fraggar Thundermantle
turnin Food for Baby | The Hinterlands 14.2 43.6 | Agnar Beastamer
accept Becoming a Parent | The Hinterlands 14.2 43.6 | Agnar Beastamer
turnin Becoming a Parent | The Hinterlands 14.2 43.6 | Agnar Beastamer
turnin The Altar of Zul | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
accept Thadius Grimshade | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
accept Fledgling Rescue | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
turnin Rhapsody's Tale | Stormwind City 69.4 40.4 | Brohann Caskbelly
turnin Thadius Grimshade | Blasted Lands 66.9 19.5 | Thadius Grimshade
accept Repurposed Totems | The Hinterlands 14.4 42.6 | Farseer Maret Firetend
do Fledgling Rescue | The Hinterlands 15.0 50.4
do Repurposed Totems | The Hinterlands 46.8 66.3
accept Rescue OOX-09/HL! | The Hinterlands 49.4 37.7 | Homing Robot OOX-09/HL
do Rescue OOX-09/HL! | The Hinterlands 79.1 61.4
turnin Repurposed Totems | The Hinterlands 14.4 42.6 | Farseer Maret Firetend
do Treaty Obligations | The Hinterlands 13.5 42.6
turnin Treaty Obligations | The Hinterlands 11.8 46.7 | Tove Redstone
accept Saving Sharpbeak | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
turnin Fledgling Rescue | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
do Saving Sharpbeak | The Hinterlands 53.4 67.1
turnin Saving Sharpbeak | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
turnin Rescue OOX-09/HL! | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
accept Jammal'an the Prophet | The Hinterlands 33.8 75.2 | Atal'ai Exile
do Jammal'an the Prophet | Swamp of Sorrows 69.9 53.5
turnin Jammal'an the Prophet | The Hinterlands 33.8 75.2 | Atal'ai Exile
]==] },
{ name = "The Hinterlands 43-50 quests (Horde)", faction = "H", text = [==[
# Zone guide for The Hinterlands (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept A Sticky Situation | The Hinterlands 26.7 48.6 | Gilveradin Sunchaser
do A Sticky Situation | The Hinterlands 45.6 41.1
accept Rin'ji is Trapped! | The Hinterlands 30.7 46.9 | Rin'ji
turnin A Sticky Situation | The Hinterlands 26.7 48.6 | Gilveradin Sunchaser
accept Ripple Delivery | The Hinterlands 26.7 48.6 | Gilveradin Sunchaser
do Rin'ji is Trapped! | The Hinterlands 34.6 56.3
turnin Rin'ji is Trapped! | The Hinterlands 86.3 59.0 | Rin'ji's Secret
accept Rin'ji's Secret | The Hinterlands 86.3 59.0 | Rin'ji's Secret
accept Vilebranch Hooligans | The Hinterlands 77.2 80.1 | Smith Slagtree
accept Lard Lost His Lunch | The Hinterlands 78.1 81.4 | Lard
accept Avenging the Fallen | The Hinterlands 79.2 79.5 | Huntsman Markhor
accept Cannibalistic Cousins | The Hinterlands 78.8 78.2 | Mystic Yayo'jin
accept Hunt the Savages | The Hinterlands 79.2 79.5 | Huntsman Markhor
accept Message to the Wildhammer | The Hinterlands 79.4 79.1 | Otho Moji'ko
accept Stalking the Stalkers | The Hinterlands 79.2 79.5 | Huntsman Markhor
accept Gammerita, Mon! | The Hinterlands 80.3 81.5 | Katoom the Angler
accept Snapjaws, Mon! | The Hinterlands 80.3 81.5 | Katoom the Angler
do Snapjaws, Mon! | The Hinterlands 79.9 73.6
do Stalking the Stalkers | The Hinterlands 71.3 61.5
do Hunt the Savages | The Hinterlands 52.4 55.8
do Avenging the Fallen | The Hinterlands 53.0 53.6
do Cannibalistic Cousins | The Hinterlands 49.6 62.9
do Message to the Wildhammer | The Hinterlands 33.9 43.2
accept Rescue OOX-09/HL! | The Hinterlands 49.4 37.7 | Homing Robot OOX-09/HL
do Vilebranch Hooligans | The Hinterlands 57.4 42.6
do Lard Lost His Lunch | The Hinterlands 84.6 41.2
do Gammerita, Mon! | The Hinterlands 80.4 58.2
do Rescue OOX-09/HL! | The Hinterlands 79.1 61.4
turnin Stalking the Stalkers | The Hinterlands 79.2 79.5 | Huntsman Markhor
turnin Hunt the Savages | The Hinterlands 79.2 79.5 | Huntsman Markhor
turnin Avenging the Fallen | The Hinterlands 79.2 79.5 | Huntsman Markhor
turnin Cannibalistic Cousins | The Hinterlands 78.8 78.2 | Mystic Yayo'jin
turnin Message to the Wildhammer | The Hinterlands 79.4 79.1 | Otho Moji'ko
accept Another Message to the Wildhammer | The Hinterlands 79.4 79.1 | Otho Moji'ko
turnin Vilebranch Hooligans | The Hinterlands 77.2 80.1 | Smith Slagtree
turnin Lard Lost His Lunch | The Hinterlands 78.1 81.4 | Lard
accept Witch Doctor Ti'ik | The Hinterlands 78.0 77.8 | Qujo
do Another Message to the Wildhammer | The Hinterlands 61.2 55.0
turnin Another Message to the Wildhammer | The Hinterlands 79.4 79.1 | Otho Moji'ko
accept The Final Message to the Wildhammer | The Hinterlands 79.4 79.1 | Otho Moji'ko
accept Return to Fel'Zerul | The Hinterlands 33.8 75.2 | Atal'ai Exile
do Witch Doctor Ti'ik | The Hinterlands 24.5 65.3
accept Venom Bottles | The Hinterlands 23.5 58.8 | Venom Bottle
do The Final Message to the Wildhammer | The Hinterlands 14.3 48.1
turnin Witch Doctor Ti'ik | The Hinterlands 78.0 77.8 | Qujo
turnin The Final Message to the Wildhammer | The Hinterlands 79.4 79.1 | Otho Moji'ko
turnin Gammerita, Mon! | The Hinterlands 80.3 81.5 | Katoom the Angler
turnin Snapjaws, Mon! | The Hinterlands 80.3 81.5 | Katoom the Angler
accept Separation Anxiety | The Hinterlands 79.2 79.5 | Huntsman Markhor
accept Dark Vessels | The Hinterlands 78.2 81.2 | Primal Torntusk
do Dark Vessels | The Hinterlands 67.9 75.8
do Separation Anxiety | The Hinterlands 62.1 75.4
turnin Dark Vessels | The Hinterlands 78.2 81.2 | Primal Torntusk
turnin Separation Anxiety | The Hinterlands 79.2 79.5 | Huntsman Markhor
turnin Rescue OOX-09/HL! | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
accept Job Opening: Guard Captain of Revantusk Village | The Hinterlands 79.1 79.0 | Call to Arms!
accept WANTED: Vile Priestess Hexx and Her Minions | The Hinterlands 79.1 79.0 | Call to Arms!
accept Kidnapped Elder Torntusk! | The Hinterlands 78.2 81.2 | Primal Torntusk
do Job Opening: Guard Captain of Revantusk Village | The Hinterlands 67.8 77.5
do WANTED: Vile Priestess Hexx and Her Minions | The Hinterlands 61.8 81.5
turnin Kidnapped Elder Torntusk! | The Hinterlands 59.7 77.8 | Elder Torntusk
accept Recover the Key! | The Hinterlands 59.7 77.8 | Elder Torntusk
do Recover the Key! | The Hinterlands 57.3 86.6
turnin Recover the Key! | The Hinterlands 59.7 77.8 | Elder Torntusk
accept Return to Primal Torntusk | The Hinterlands 59.7 77.8 | Elder Torntusk
turnin Job Opening: Guard Captain of Revantusk Village | The Hinterlands 78.2 81.2 | Primal Torntusk
turnin WANTED: Vile Priestess Hexx and Her Minions | The Hinterlands 78.2 81.2 | Primal Torntusk
turnin Return to Primal Torntusk | The Hinterlands 78.2 81.2 | Primal Torntusk
turnin Return to Fel'Zerul | Swamp of Sorrows 47.9 54.8 | Fel'zerul
turnin Rin'ji's Secret | Undercity 73.1 32.8 | Oran Snakewrithe
turnin Venom Bottles | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
turnin Ripple Delivery | Orgrimmar 59.5 36.6 | Dran Droffers
accept Jammal'an the Prophet | The Hinterlands 33.8 75.2 | Atal'ai Exile
do Jammal'an the Prophet | Swamp of Sorrows 69.9 53.5
turnin Jammal'an the Prophet | The Hinterlands 33.8 75.2 | Atal'ai Exile
]==] },
{ name = "Dun Morogh 3-13 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Dun Morogh (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Boar Hunter | Dun Morogh 22.6 71.4 | Talin Keeneye
do The Boar Hunter | Dun Morogh 21.9 70.1
turnin The Boar Hunter | Dun Morogh 22.6 71.4 | Talin Keeneye
accept The Troll Cave | Dun Morogh 25.1 75.7 | Grelin Whitebeard
do The Troll Cave | Dun Morogh 26.8 79.0
turnin The Troll Cave | Dun Morogh 25.1 75.7 | Grelin Whitebeard
accept The Stolen Journal | Dun Morogh 25.1 75.7 | Grelin Whitebeard
do The Stolen Journal | Dun Morogh 30.5 80.2
accept Supplies to Tannok | Dun Morogh 33.8 72.2 | Hands Springsprocket
accept Dwarven Outfitters | Dun Morogh 29.9 71.2 | Sten Stoutarm
do Dwarven Outfitters | Dun Morogh 28.3 71.8
turnin Dwarven Outfitters | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Archaic Rune | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Hallowed Memorandum | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Tainted Memorandum | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Glyphic Memorandum | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Encrypted Memorandum | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Simple Memorandum | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Hallowed Rune | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Encrypted Rune | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Etched Rune | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Consecrated Rune | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Simple Rune | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept A New Threat | Dun Morogh 29.7 71.2 | Balir Frosthammer
accept Coldridge Valley Mail Delivery #233 | Dun Morogh 29.9 71.2 | Sten Stoutarm
do A New Threat | Dun Morogh 30.7 75.7
turnin A New Threat | Dun Morogh 29.7 71.2 | Balir Frosthammer
turnin Consecrated Rune | Dun Morogh 28.8 68.3 | Bromos Grummner
accept A Refugee's Quandary | Dun Morogh 28.6 67.6 | Felix Whindlebolt
turnin Encrypted Memorandum | Dun Morogh 28.4 67.5 | Solm Hargrin
turnin Encrypted Rune | Dun Morogh 28.4 67.5 | Solm Hargrin
do A Refugee's Quandary | Dun Morogh 26.3 79.3
turnin Coldridge Valley Mail Delivery #233 | Dun Morogh 22.6 71.4 | Talin Keeneye
accept Coldridge Valley Mail Delivery #234 | Dun Morogh 22.6 71.4 | Talin Keeneye
turnin The Stolen Journal | Dun Morogh 25.1 75.7 | Grelin Whitebeard
turnin Coldridge Valley Mail Delivery #234 | Dun Morogh 25.1 75.7 | Grelin Whitebeard
accept Senir's Observations #282 | Dun Morogh 25.1 75.7 | Grelin Whitebeard
turnin A Refugee's Quandary | Dun Morogh 28.6 67.6 | Felix Whindlebolt
turnin Simple Memorandum | Dun Morogh 28.8 67.2 | Thran Khorman
turnin Simple Rune | Dun Morogh 28.8 67.2 | Thran Khorman
turnin Etched Rune | Dun Morogh 29.2 67.4 | Thorgas Grimson
accept Call of Earth #94373 | Dun Morogh 28.8 66.2 | Teo Hammerstorm
turnin Archaic Rune | Dun Morogh 28.8 66.2 | Teo Hammerstorm
turnin Glyphic Memorandum | Dun Morogh 28.7 66.4 | Marryk Nurribit
accept In Favor of the Light #5626 | Dun Morogh 28.6 66.4 | Branstock Khalder
turnin Hallowed Memorandum | Dun Morogh 28.6 66.4 | Branstock Khalder
turnin Hallowed Rune | Dun Morogh 28.6 66.4 | Branstock Khalder
accept Beginnings | Dun Morogh 28.6 66.1 | Alamar Grimm
turnin Tainted Memorandum | Dun Morogh 28.6 66.1 | Alamar Grimm
accept Bitter Rivals | Dun Morogh 30.2 45.5 | Marleth Barleybrew
turnin In Favor of the Light #5626 | Dun Morogh 47.3 52.2 | Maxan Anvol
accept Garments of the Light #5625 | Dun Morogh 47.3 52.2 | Maxan Anvol
turnin Supplies to Tannok | Dun Morogh 47.2 52.2 | Tannok Frosthammer
accept Tools for Steelgrill | Dun Morogh 46.0 51.7 | Tharek Blackstone
turnin Tools for Steelgrill | Dun Morogh 50.4 49.1 | Beldin Steelgrill
accept Stocking Jetsteam | Dun Morogh 49.4 48.4 | Pilot Bellowfiz
accept The Grizzled Den | Dun Morogh 49.6 48.6 | Pilot Stonegear
do Stocking Jetsteam | Dun Morogh 48.1 49.9
do The Grizzled Den | Dun Morogh 41.9 46.0
accept Flintfire's Shipment | Dun Morogh 45.3 51.9 | Tognus Flintfire
do Flintfire's Shipment | Dun Morogh 42.0 49.4
turnin Flintfire's Shipment | Dun Morogh 45.3 51.9 | Tognus Flintfire
turnin Bitter Rivals | Dun Morogh 47.7 52.7 | Unguarded Thunder Ale Barrel
accept The Great Outdoors #96608 | Dun Morogh 46.7 53.9 | Eric Brighthammer
accept Return to Marleth | Dun Morogh 47.7 52.7 | Unguarded Thunder Ale Barrel
accept Secure the Mountain #98322 | Dun Morogh 46.7 53.8 | Senir Whitebeard
do The Great Outdoors #96608 | Dun Morogh 46.7 53.8
turnin The Great Outdoors #96608 | Dun Morogh 46.7 53.9 | Eric Brighthammer
accept Camping 101: Engineering #96058 | Dun Morogh 46.7 53.9 | Eric Brighthammer
accept Camping 101: Tailoring #96057 | Dun Morogh 46.7 53.9 | Eric Brighthammer
accept Camping 101: Skinning #96056 | Dun Morogh 46.7 53.9 | Eric Brighthammer
accept Camping 101: Herbalism #96055 | Dun Morogh 46.7 53.9 | Eric Brighthammer
accept Camping 101: Fishing #96050 | Dun Morogh 46.7 53.9 | Eric Brighthammer
accept Camping 101: First Aid #96047 | Dun Morogh 46.7 53.9 | Eric Brighthammer
accept Camping 101: Mining #96046 | Dun Morogh 46.7 53.9 | Eric Brighthammer
accept Camping 101: Blacksmithing #96044 | Dun Morogh 46.7 53.9 | Eric Brighthammer
accept Camping 101: Leatherworking #96031 | Dun Morogh 46.7 53.9 | Eric Brighthammer
accept Camping 101: Cooking #96629 | Dun Morogh 46.7 53.9 | Eric Brighthammer
do Camping 101: First Aid #96047 | Dun Morogh 47.2 52.6
turnin Camping 101: First Aid #96047 | Dun Morogh 47.2 52.6 | Thamner Pol
do Camping 101: Cooking #96629 | Dun Morogh 47.7 52.3
turnin Camping 101: Cooking #96629 | Dun Morogh 47.7 52.3 | Gremlock Pilsnor
turnin Stocking Jetsteam | Dun Morogh 49.4 48.4 | Pilot Bellowfiz
turnin The Grizzled Den | Dun Morogh 49.6 48.6 | Pilot Stonegear
accept Ammo for Rumbleshot | Dun Morogh 50.1 49.4 | Loslor Rudge
accept Evershine | Dun Morogh 49.4 48.4 | Pilot Bellowfiz
accept Beer Basted Boar Ribs | Dun Morogh 46.8 52.4 | Ragnar Thunderbrew
accept Dawn in the Mountains | Dun Morogh 47.3 52.2 | Maxan Anvol
do Beer Basted Boar Ribs | Dun Morogh 47.4 52.5
do Garments of the Light #5625 | Dun Morogh 45.8 54.6
turnin Secure the Mountain #98322 | Dun Morogh 44.1 57.1 | Mountaineer Gretchen
accept Secure the Mountain #98319 | Dun Morogh 44.1 57.1 | Mountaineer Gretchen
do Ammo for Rumbleshot | Dun Morogh 44.1 57.0
do Secure the Mountain #98319 | Dun Morogh 43.0 49.6
do Camping 101: Fishing #96050 | Dun Morogh 35.5 40.2
turnin Camping 101: Fishing #96050 | Dun Morogh 35.5 40.2 | Paxton Ganter
turnin Return to Marleth | Dun Morogh 30.2 45.5 | Marleth Barleybrew
turnin Evershine | Dun Morogh 30.2 45.7 | Rejold Barleybrew
accept A Favor for Evershine | Dun Morogh 30.2 45.7 | Rejold Barleybrew
accept Frosthowl | Dun Morogh 31.5 44.6 | Gretta Ganter
accept The Perfect Stout | Dun Morogh 30.2 45.7 | Rejold Barleybrew
do A Favor for Evershine | Dun Morogh 29.1 42.7
do Frosthowl | Dun Morogh 39.3 48.8
do The Perfect Stout | Dun Morogh 41.7 44.2
turnin Dawn in the Mountains | Dun Morogh 57.7 44.9 | Father Gavin
accept Finding Warmth | Dun Morogh 57.7 44.9 | Father Gavin
do Finding Warmth | Dun Morogh 53.8 46.9
turnin Finding Warmth | Dun Morogh 57.7 44.9 | Father Gavin
accept Rime's Wrath #99160 | Dun Morogh 57.7 44.9 | Father Gavin
accept Treacherous Cold | Dun Morogh 57.7 44.9 | Father Gavin
do Rime's Wrath #99160 | Dun Morogh 57.1 45.4
do Treacherous Cold | Dun Morogh 59.9 50.1
accept Those Blasted Troggs! | Dun Morogh 69.1 56.3 | Foreman Stonebrow
accept The Public Servant | Dun Morogh 68.7 56.0 | Senator Mehr Stonehallow
accept The Quarry's Smith | Dun Morogh 69.0 55.9 | Frast Dokner
do The Public Servant | Dun Morogh 70.7 56.6
do Those Blasted Troggs! | Dun Morogh 71.0 56.0
do The Quarry's Smith | Dun Morogh 71.2 54.0
turnin The Quarry's Smith | Dun Morogh 69.0 55.9 | Frast Dokner
turnin The Public Servant | Dun Morogh 68.7 56.0 | Senator Mehr Stonehallow
turnin Those Blasted Troggs! | Dun Morogh 69.1 56.3 | Foreman Stonebrow
accept Stolen Blasting Powder #95214 | Dun Morogh 69.2 54.8 | Quarrymaster Thesten
accept Protecting the Herd | Dun Morogh 63.1 49.8 | Rudra Amberstill
do Protecting the Herd | Dun Morogh 62.6 46.0
turnin Rime's Wrath #99160 | Dun Morogh 57.7 44.9 | Father Gavin
turnin Treacherous Cold | Dun Morogh 57.7 44.9 | Father Gavin
accept Rime's Wrath #99161 | Dun Morogh 57.7 44.9 | Father Gavin
do Rime's Wrath #99161 | Dun Morogh 58.3 42.1
turnin Rime's Wrath #99161 | Dun Morogh 57.7 44.9 | Father Gavin
do Camping 101: Engineering #96058 | Dun Morogh 50.2 50.4
turnin Camping 101: Engineering #96058 | Dun Morogh 50.2 50.4 | Bronk Guzzlegear
do Camping 101: Mining #96046 | Dun Morogh 50.0 50.3
turnin Camping 101: Mining #96046 | Dun Morogh 50.0 50.3 | Yarr Hammerstone
turnin Garments of the Light #5625 | Dun Morogh 47.3 52.2 | Maxan Anvol
turnin Beer Basted Boar Ribs | Dun Morogh 46.8 52.4 | Ragnar Thunderbrew
accept Frostmane Hold | Dun Morogh 46.7 53.8 | Senir Whitebeard
do Camping 101: Blacksmithing #96044 | Dun Morogh 45.3 51.9
turnin Camping 101: Blacksmithing #96044 | Dun Morogh 45.3 51.9 | Tognus Flintfire
accept Operation Recombobulation | Dun Morogh 45.8 49.4 | Razzle Sprysprocket
do Frostmane Hold | Dun Morogh 40.9 43.8
accept Scalding Mornbrew Delivery | Dun Morogh 25.0 76.0 | Nori Pridedrift
accept Grund and Gozwin | Dun Morogh 28.7 67.5 | Grund Drokda
do Grund and Gozwin | Dun Morogh 27.4 62.9
turnin Grund and Gozwin | Dun Morogh 28.7 67.5 | Grund Drokda
turnin Scalding Mornbrew Delivery | Dun Morogh 28.8 66.4 | Durnan Furcutter
accept Bring Back the Mug | Dun Morogh 28.8 66.4 | Durnan Furcutter
turnin Bring Back the Mug | Dun Morogh 25.0 76.0 | Nori Pridedrift
do Beginnings | Dun Morogh 29.4 81.1
do Call of Earth #94373 | Dun Morogh 29.5 80.0
turnin Beginnings | Dun Morogh 28.6 66.1 | Alamar Grimm
turnin Call of Earth #94373 | Dun Morogh 28.8 66.2 | Teo Hammerstorm
accept Call of Earth #94374 | Dun Morogh 28.8 66.2 | Teo Hammerstorm
turnin Call of Earth #94374 | Dun Morogh 24.8 61.9 | Minor Manifestation of Earth
accept Call of Earth #94375 | Dun Morogh 24.8 61.9 | Minor Manifestation of Earth
turnin Call of Earth #94375 | Dun Morogh 28.8 66.2 | Teo Hammerstorm
turnin Senir's Observations #282 | Dun Morogh 33.5 71.8 | Mountaineer Thalos
accept Senir's Observations #420 | Dun Morogh 33.5 71.8 | Mountaineer Thalos
accept The Adventurer #96628 | Dun Morogh 33.5 71.8 | Mountaineer Thalos
turnin Ammo for Rumbleshot | Dun Morogh 40.7 65.1 | Hegnar Rumbleshot
turnin A Favor for Evershine | Dun Morogh 30.2 45.7 | Rejold Barleybrew
accept The Hunter's Path #6075 | Dun Morogh 31.4 44.4 | Tristane Shadowstone
turnin Frosthowl | Dun Morogh 31.5 44.6 | Gretta Ganter
turnin The Perfect Stout | Dun Morogh 30.2 45.7 | Rejold Barleybrew
accept Return to Bellowfiz | Dun Morogh 30.2 45.7 | Rejold Barleybrew
accept Shimmer Stout | Dun Morogh 30.2 45.7 | Rejold Barleybrew
accept Tundra MacGrann's Stolen Stash | Dun Morogh 34.6 51.6 | Tundra MacGrann
do Tundra MacGrann's Stolen Stash | Dun Morogh 38.5 53.9
turnin Secure the Mountain #98319 | Dun Morogh 44.1 57.1 | Mountaineer Gretchen
accept Secure the Mountain #98323 | Dun Morogh 44.1 57.1 | Mountaineer Gretchen
turnin The Hunter's Path #6075 | Dun Morogh 45.8 53.0 | Grif Wildheart
accept The Hunter's Path #6722 | Dun Morogh 45.8 53.0 | Grif Wildheart
accept Taming the Beast #6064 | Dun Morogh 45.8 53.0 | Grif Wildheart
turnin Frostmane Hold | Dun Morogh 46.7 53.8 | Senir Whitebeard
turnin Senir's Observations #420 | Dun Morogh 46.7 53.8 | Senir Whitebeard
turnin The Adventurer #96628 | Dun Morogh 46.7 53.9 | Eric Brighthammer
turnin Secure the Mountain #98323 | Dun Morogh 46.7 53.8 | Senir Whitebeard
accept The Reports | Dun Morogh 46.7 53.8 | Senir Whitebeard
do Taming the Beast #6064 | Dun Morogh 48.0 56.7
turnin Taming the Beast #6064 | Dun Morogh 45.8 53.0 | Grif Wildheart
accept Taming the Beast #6084 | Dun Morogh 45.8 53.0 | Grif Wildheart
accept Muren Stormpike | Dun Morogh 47.4 52.6 | Granis Swiftaxe
accept To Hulfdan! | Dun Morogh 47.6 52.6 | Hogral Bakkan
accept Road to Salvation | Dun Morogh 47.6 52.6 | Hogral Bakkan
accept Divine Grace #94776 | Dun Morogh 47.3 52.2 | Maxan Anvol
accept Desperate Prayer #5637 | Dun Morogh 47.3 52.2 | Maxan Anvol
accept Returning Home #5630 | Dun Morogh 47.3 52.2 | Maxan Anvol
accept Speak with Bink | Dun Morogh 47.5 52.1 | Magis Sparkmantle
accept Tome of Divinity #2997 | Dun Morogh 47.6 52.1 | Azar Stronghammer
turnin Return to Bellowfiz | Dun Morogh 49.4 48.4 | Pilot Bellowfiz
accept Rejold's New Brew | Dun Morogh 49.4 48.4 | Pilot Bellowfiz
accept A Visitor to Dun Morogh | Dun Morogh 50.4 49.1 | Beldin Steelgrill
turnin Protecting the Herd | Dun Morogh 63.1 49.8 | Rudra Amberstill
accept Never Saddle on Quality | Dun Morogh 63.1 49.8 | Rudra Amberstill
accept Old Ironforge Incursion | Dun Morogh 64.9 58.5 | Earthseer Farsen
turnin A Visitor to Dun Morogh | Dun Morogh 64.9 58.5 | Earthseer Farsen
accept Farsen's Watch | Dun Morogh 64.9 58.5 | Earthseer Farsen
do Farsen's Watch | Dun Morogh 64.9 58.5
turnin Farsen's Watch | Dun Morogh 64.9 58.5 | Earthseer Farsen
accept Nip 'Em in the Bud | Dun Morogh 64.9 58.5 | Earthseer Farsen
do Stolen Blasting Powder #95214 | Dun Morogh 70.8 53.1
do Never Saddle on Quality | Dun Morogh 70.9 53.1
accept The Lost Pilot | Dun Morogh 83.9 39.2 | Pilot Hammerfoot
turnin The Lost Pilot | Dun Morogh 79.7 36.2 | A Dwarven Corpse
accept A Pilot's Revenge | Dun Morogh 79.7 36.2 | A Dwarven Corpse
do A Pilot's Revenge | Dun Morogh 78.3 37.8
turnin A Pilot's Revenge | Dun Morogh 83.9 39.2 | Pilot Hammerfoot
accept Call of Fire #94465 | Dun Morogh 87.9 44.8 | Bruegs Kindleborn
turnin Shimmer Stout | Dun Morogh 86.3 48.8 | Mountaineer Barleybrew
accept Stout to Kadrell | Dun Morogh 86.3 48.8 | Mountaineer Barleybrew
accept The Tome of Divinity #1784 | Dun Morogh 78.3 58.1 | Narm Faulk
do The Tome of Divinity #1784 | Dun Morogh 77.4 61.3
do Nip 'Em in the Bud | Dun Morogh 77.4 61.3
turnin Stolen Blasting Powder #95214 | Dun Morogh 69.2 54.8 | Quarrymaster Thesten
turnin Nip 'Em in the Bud | Dun Morogh 64.9 58.5 | Earthseer Farsen
turnin Never Saddle on Quality | Dun Morogh 63.1 49.8 | Rudra Amberstill
accept Contingency Plan #94818 | Dun Morogh 55.0 22.4 | High Priestess Mims
turnin Contingency Plan #94818 | Dun Morogh 55.0 22.4 | High Priestess Mims
accept Confounding Flash #94817 | Dun Morogh 55.0 22.4 | High Priestess Mims
turnin Confounding Flash #94817 | Dun Morogh 55.0 22.4 | High Priestess Mims
turnin The Tome of Divinity #1784 | Ironforge 23.5 8.3 | Muiredon Battleforge
turnin Speak with Bink | Ironforge 27.2 8.3 | Bink
turnin Tome of Divinity #2997 | Ironforge 27.6 12.2 | Tiza Battleforge
turnin To Hulfdan! | Ironforge 52.0 14.8 | Hulfdan Blackbeard
turnin Road to Salvation | Ironforge 52.0 14.8 | Hulfdan Blackbeard
do Camping 101: Tailoring #96057 | Ironforge 43.8 27.9
turnin Camping 101: Tailoring #96057 | Ironforge 43.8 27.9 | Uthrar Threx
do Camping 101: Skinning #96056 | Ironforge 39.9 32.5
turnin Camping 101: Skinning #96056 | Ironforge 39.9 32.5 | Balthus Stoneflayer
do Camping 101: Leatherworking #96031 | Ironforge 38.8 32.9
turnin Camping 101: Leatherworking #96031 | Ironforge 38.8 32.9 | Gretta Finespindle
do Old Ironforge Incursion | Ironforge 27.6 47.8
turnin Old Ironforge Incursion | Ironforge 39.1 56.2 | King Magni Bronzebeard
turnin The Reports | Ironforge 39.6 57.5 | Senator Barin Redstone
do Camping 101: Herbalism #96055 | Ironforge 55.9 59.1
turnin Camping 101: Herbalism #96055 | Ironforge 55.9 59.1 | Reyna Stonebranch
turnin Muren Stormpike | Ironforge 70.8 90.3 | Muren Stormpike
turnin Divine Grace #94776 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin Desperate Prayer #5637 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin Call of Fire #94465 | Loch Modan 32.2 66.0 | Braldir Ashmantle
turnin Stout to Kadrell | Loch Modan 32.6 49.7 | Mountaineer Kadrell
accept Onin's Report | Dun Morogh 25.2 44.4 | Onin MacHammar
do Operation Recombobulation | Dun Morogh 25.5 43.7
turnin Rejold's New Brew | Dun Morogh 30.2 45.7 | Rejold Barleybrew
turnin Tundra MacGrann's Stolen Stash | Dun Morogh 34.6 51.6 | Tundra MacGrann
turnin Operation Recombobulation | Dun Morogh 45.8 49.4 | Razzle Sprysprocket
accept Search for Incendicite | Dun Morogh 49.6 48.6 | Pilot Stonegear
do Taming the Beast #6084 | Dun Morogh 49.3 60.6
turnin Onin's Report | Ironforge 52.0 14.8 | Hulfdan Blackbeard
do Search for Incendicite | Wetlands 50.3 60.2
turnin Taming the Beast #6084 | Dun Morogh 45.8 53.0 | Grif Wildheart
accept Taming the Beast #6085 | Dun Morogh 45.8 53.0 | Grif Wildheart
accept Confounding Flash #94824 | Dun Morogh 47.3 52.2 | Maxan Anvol
turnin Search for Incendicite | Dun Morogh 49.6 48.6 | Pilot Stonegear
do Taming the Beast #6085 | Dun Morogh 46.4 63.4
turnin Taming the Beast #6085 | Dun Morogh 45.8 53.0 | Grif Wildheart
accept Training the Beast #6086 | Dun Morogh 45.8 53.0 | Grif Wildheart
accept The Test of Righteousness #1806 | Dun Morogh 52.5 36.9 | Jordan Stilwell
turnin The Test of Righteousness #1806 | Dun Morogh 52.5 36.9 | Jordan Stilwell
turnin Confounding Flash #94824 | Dun Morogh 55.0 22.4 | High Priestess Mims
turnin Training the Beast #6086 | Ironforge 70.9 85.8 | Belia Thundergranite
turnin The Hunter's Path #6722 | Teldrassil 56.7 59.5 | Dazalar
turnin Returning Home #5630 | Darnassus 39.5 81.2 | Priestess Alathea
accept Gnogaine | Dun Morogh 45.9 49.4 | Ozzie Togglevolt
do Gnogaine | Dun Morogh 20.9 36.0
turnin Gnogaine | Dun Morogh 45.9 49.4 | Ozzie Togglevolt
accept The Sparklematic 5200! #2951 | Dun Morogh 24.3 39.8 | The Sparklematic 5200
do The Sparklematic 5200! #2951 | Dun Morogh 20.6 37.0
turnin The Sparklematic 5200! #2951 | Dun Morogh 24.3 39.8 | The Sparklematic 5200
accept The Sparklematic 5200! #2952 | Dun Morogh 24.3 39.8 | The Sparklematic 5200
turnin The Sparklematic 5200! #2952 | Dun Morogh 24.3 39.8 | The Sparklematic 5200
accept Return of the Ring #2947 | Dun Morogh 24.3 39.8 | The Sparklematic 5200
turnin Return of the Ring #2947 | Ironforge 36.4 3.6 | Talvash del Kissel
accept Your First Riding Ram | Dun Morogh 63.5 50.6 | Veron Amberstill
do Your First Riding Ram | Dun Morogh 64.0 50.4
turnin Your First Riding Ram | Dun Morogh 63.5 50.6 | Veron Amberstill
accept Learning to Ride #97018 | Dun Morogh 63.9 50.1 | Ultham Ironhorn
do Learning to Ride #97018 | Dun Morogh 63.9 50.1
turnin Learning to Ride #97018 | Dun Morogh 63.5 50.6 | Veron Amberstill
accept Your First Mechanostrider | Dun Morogh 49.1 48.0 | Milli Featherwhistle
do Your First Mechanostrider | Dun Morogh 49.1 48.1
turnin Your First Mechanostrider | Dun Morogh 49.1 48.0 | Milli Featherwhistle
accept Learning to Ride #97188 | Dun Morogh 49.2 48.1 | Binjy Featherwhistle
do Learning to Ride #97188 | Dun Morogh 49.2 48.1
turnin Learning to Ride #97188 | Dun Morogh 49.1 48.0 | Milli Featherwhistle
accept Swift as the Wind #99207 | Dun Morogh 49.2 48.1 | Binjy Featherwhistle
do Swift as the Wind #99207 | Dun Morogh 49.2 48.1
turnin Swift as the Wind #99207 | Dun Morogh 49.1 48.0 | Milli Featherwhistle
accept Swift as the Wind #99209 | Dun Morogh 63.9 50.1 | Ultham Ironhorn
do Swift as the Wind #99209 | Dun Morogh 63.9 50.1
turnin Swift as the Wind #99209 | Dun Morogh 63.5 50.6 | Veron Amberstill
accept An Epic Ride #99210 | Dun Morogh 63.5 50.6 | Veron Amberstill
do An Epic Ride #99210 | Dun Morogh 63.7 50.6
turnin An Epic Ride #99210 | Dun Morogh 63.5 50.6 | Veron Amberstill
accept An Epic Ride #99212 | Dun Morogh 49.1 48.0 | Milli Featherwhistle
do An Epic Ride #99212 | Dun Morogh 49.1 48.0
turnin An Epic Ride #99212 | Dun Morogh 49.1 48.0 | Milli Featherwhistle
accept A Fine Mess | Dun Morogh 24.3 39.8 | Kernobee
accept The Only Cure is More Green Glow | Dun Morogh 45.9 49.4 | Ozzie Togglevolt
do A Fine Mess | Dun Morogh 24.3 39.8
do The Only Cure is More Green Glow | Dun Morogh 24.3 39.8
turnin The Only Cure is More Green Glow | Dun Morogh 45.9 49.4 | Ozzie Togglevolt
turnin A Fine Mess | Stranglethorn Vale 27.6 77.5 | Scooty
accept Hurley Blackbreath | Dun Morogh 46.8 52.4 | Ragnar Thunderbrew
do Hurley Blackbreath | Searing Gorge 34.8 85.3
turnin Hurley Blackbreath | Dun Morogh 46.8 52.4 | Ragnar Thunderbrew
]==] },
{ name = "Searing Gorge 45-56 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Searing Gorge (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Suntara Stones #3367 | Searing Gorge 63.9 61.0 | Dorius Stonetender
accept Caught! | Searing Gorge 65.6 62.2 | Wooden Outhouse
do Caught! | Searing Gorge 62.8 62.3
accept Divine Retribution | Searing Gorge 39.1 39.0 | Velarok Windblade
do Divine Retribution | Searing Gorge 39.1 39.0
accept Curse These Fat Fingers | Searing Gorge 38.6 27.8 | Hansel Heavyhands
accept Fiery Menace! | Searing Gorge 38.6 27.8 | Hansel Heavyhands
accept Incendosaurs? Whateverosaur is More Like It | Searing Gorge 38.6 27.8 | Hansel Heavyhands
accept What the Flux? | Searing Gorge 38.8 28.5 | Master Smith Burninate
accept WANTED: Overseer Maltorius | Searing Gorge 37.6 26.5 | Wanted/Missing/Lost & Found
accept JOB OPPORTUNITY: Culling the Competition | Searing Gorge 37.6 26.5 | Wanted/Missing/Lost & Found
accept STOLEN: Smithing Tuyere and Lookout's Spyglass | Searing Gorge 37.6 26.5 | Wanted/Missing/Lost & Found
do Fiery Menace! | Searing Gorge 38.0 33.3
do What the Flux? | Searing Gorge 40.4 35.7
turnin Divine Retribution | Searing Gorge 39.1 39.0 | Velarok Windblade
accept The Flawless Flame | Searing Gorge 39.1 39.0 | Velarok Windblade
do JOB OPPORTUNITY: Culling the Competition | Searing Gorge 38.4 38.0
do Incendosaurs? Whateverosaur is More Like It | Searing Gorge 43.4 28.3
do WANTED: Overseer Maltorius | Searing Gorge 40.8 35.9
do The Flawless Flame | Searing Gorge 40.7 36.7
do Curse These Fat Fingers | Searing Gorge 46.4 38.0
do STOLEN: Smithing Tuyere and Lookout's Spyglass | Searing Gorge 43.0 51.7
turnin The Flawless Flame | Searing Gorge 39.1 39.0 | Velarok Windblade
accept Forging the Shaft | Searing Gorge 39.1 39.0 | Velarok Windblade
do Forging the Shaft | Searing Gorge 38.9 39.6
turnin Forging the Shaft | Searing Gorge 39.1 39.0 | Velarok Windblade
accept The Flame's Casing | Searing Gorge 39.1 39.0 | Velarok Windblade
accept The Burning Beast | Searing Gorge 14.6 36.4 | Weathered Etching
accept Prayer to Elune #3377 | Searing Gorge 29.6 26.3 | Zamael Lunthistle
do Prayer to Elune #3377 | Searing Gorge 29.6 26.3
turnin Prayer to Elune #3377 | Searing Gorge 29.6 26.3 | Zamael Lunthistle
accept Prayer to Elune #3378 | Searing Gorge 29.6 26.3 | Zamael Lunthistle
do The Flame's Casing | Searing Gorge 28.7 25.1
do Prayer to Elune #3378 | Searing Gorge 28.7 25.1
turnin WANTED: Overseer Maltorius | Searing Gorge 37.7 26.6 | Lookout Captain Lolo Longstriker
turnin Fiery Menace! | Searing Gorge 38.6 27.8 | Hansel Heavyhands
turnin What the Flux? | Searing Gorge 38.8 28.5 | Master Smith Burninate
turnin JOB OPPORTUNITY: Culling the Competition | Searing Gorge 39.0 27.5 | Taskmaster Scrange
turnin Incendosaurs? Whateverosaur is More Like It | Searing Gorge 38.6 27.8 | Hansel Heavyhands
turnin Curse These Fat Fingers | Searing Gorge 38.6 27.8 | Hansel Heavyhands
turnin STOLEN: Smithing Tuyere and Lookout's Spyglass | Searing Gorge 39.0 27.5 | Taskmaster Scrange
accept Release Them | Searing Gorge 41.1 25.6 | Dying Archaeologist
do Suntara Stones #3367 | Searing Gorge 74.5 19.4
turnin Suntara Stones #3367 | Searing Gorge 74.4 19.3 | Singed Letter
accept Suntara Stones #3368 | Searing Gorge 74.4 19.3 | Singed Letter
turnin Caught! | Searing Gorge 65.6 62.2 | Wooden Outhouse
accept Shadoweaver | Searing Gorge 41.0 75.0 | Nilith Lokrav
accept Abandoned Hope | Searing Gorge 34.8 85.3 | Marshal Windsor
accept Ever After | Searing Gorge 34.8 85.3 | Rugged Traveler
turnin Ever After | Searing Gorge 34.8 85.3 | Rugged Traveler
accept The Spectral Chalice | Searing Gorge 34.8 85.3 | Spectral Chalice
turnin The Flame's Casing | Searing Gorge 39.1 39.0 | Velarok Windblade
accept The Torch of Retribution #3453 | Searing Gorge 39.1 39.0 | Velarok Windblade
do The Torch of Retribution #3453 | Searing Gorge 39.1 39.0
turnin The Torch of Retribution #3453 | Searing Gorge 39.1 39.0 | Velarok Windblade
accept The Torch of Retribution #3454 | Searing Gorge 39.1 39.0 | Velarok Windblade
turnin The Torch of Retribution #3454 | Searing Gorge 39.1 39.1 | Torch of Retribution
accept Squire Maltrake | Searing Gorge 39.1 39.0 | Velarok Windblade
turnin Squire Maltrake | Searing Gorge 39.2 39.0 | Squire Maltrake
accept Set Them Ablaze! | Searing Gorge 39.2 39.0 | Squire Maltrake
do Release Them | Searing Gorge 29.1 25.9
turnin Release Them | Searing Gorge 41.2 25.4 | Altar of Suntara
accept Rise, Obsidion! | Searing Gorge 41.1 25.6 | Dying Archaeologist
do Rise, Obsidion! | Searing Gorge 41.3 25.5
do Shadoweaver | Searing Gorge 59.6 25.3
turnin Shadoweaver | Searing Gorge 41.0 75.0 | Nilith Lokrav
accept The Undermarket #3385 | Searing Gorge 41.0 75.0 | Nilith Lokrav
do The Undermarket #3385 | Searing Gorge 34.7 52.0
do Set Them Ablaze! | Searing Gorge 33.3 54.5
turnin Set Them Ablaze! | Searing Gorge 39.2 39.0 | Squire Maltrake
accept Trinkets... | Searing Gorge 38.8 39.0 | Hoard of the Black Dragonflight
turnin Trinkets... | Searing Gorge 38.8 39.0 | Hoard of the Black Dragonflight
turnin The Undermarket #3385 | Searing Gorge 41.0 75.0 | Nilith Lokrav
accept The Undermarket #3402 | Searing Gorge 41.0 75.0 | Nilith Lokrav
do The Spectral Chalice | Searing Gorge 35.9 58.8
turnin Abandoned Hope | Burning Steppes 84.7 69.0 | Marshal Maxwell
turnin The Spectral Chalice | Searing Gorge 34.8 85.3 | Spectral Chalice
turnin Rise, Obsidion! | Ironforge 71.5 15.7 | Curator Thorius
turnin Suntara Stones #3368 | Ironforge 71.5 15.7 | Curator Thorius
turnin The Burning Beast | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
turnin The Undermarket #3402 | Tanaris 51.0 27.4 | Vizzklick
turnin Prayer to Elune #3378 | Darnassus 38.3 81.0 | Astarii Starseeker
accept The Bearer of Bad News | Searing Gorge 34.8 85.3 | Kharan Mighthammer
turnin The Bearer of Bad News | Ironforge 39.1 56.2 | King Magni Bronzebeard
accept The Princess's Surprise | Searing Gorge 34.8 85.3 | Princess Moira Bronzebeard
turnin The Princess's Surprise | Ironforge 39.1 56.2 | King Magni Bronzebeard
accept Message to Maxwell | Searing Gorge 34.8 85.3 | Bijou
turnin Message to Maxwell | Burning Steppes 84.7 69.0 | Marshal Maxwell
accept Pip Quickwit, At Your Service! | Searing Gorge 34.8 85.3 | Pip Quickwit
turnin Pip Quickwit, At Your Service! | Winterspring 61.0 38.8 | Malyfous Darkhammer
accept Hot Fiery Death | Searing Gorge 34.8 85.3 | Human Remains
turnin Hot Fiery Death | Winterspring 61.0 38.8 | Malyfous Darkhammer
accept The Matron Protectorate | Searing Gorge 34.8 85.3 | Awbee
turnin The Matron Protectorate | Winterspring 54.6 51.2 | Haleh
accept A Shred of Hope | Searing Gorge 34.8 85.3 | Marshal Windsor
accept Kharan's Tale | Searing Gorge 34.8 85.3 | Kharan Mighthammer
do A Shred of Hope | Searing Gorge 34.8 85.3
do Kharan's Tale | Searing Gorge 34.8 85.3
turnin Kharan's Tale | Searing Gorge 34.8 85.3 | Kharan Mighthammer
turnin A Shred of Hope | Searing Gorge 34.8 85.3 | Marshal Windsor
accept Jail Break! | Searing Gorge 34.8 85.3 | Marshal Windsor
do Jail Break! | Searing Gorge 34.8 85.3
turnin Jail Break! | Burning Steppes 84.7 69.0 | Marshal Maxwell
accept Bijou's Belongings #5001 | Searing Gorge 34.8 85.3 | Bijou
accept Seal of Ascension #4742 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
accept Urok Doomhowl | Searing Gorge 34.8 85.3 | Warosh
do Bijou's Belongings #5001 | Searing Gorge 34.8 85.3
do Seal of Ascension #4742 | Searing Gorge 34.8 85.3
do Urok Doomhowl | Searing Gorge 34.8 85.3
turnin Urok Doomhowl | Searing Gorge 34.8 85.3 | Warosh
turnin Seal of Ascension #4742 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
turnin Bijou's Belongings #5001 | Searing Gorge 34.8 85.3 | Bijou
]==] },
{ name = "Searing Gorge 45-56 quests (Horde)", faction = "H", text = [==[
# Zone guide for Searing Gorge (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Burning Beast | Searing Gorge 14.6 36.4 | Weathered Etching
accept Curse These Fat Fingers | Searing Gorge 38.6 27.8 | Hansel Heavyhands
accept Fiery Menace! | Searing Gorge 38.6 27.8 | Hansel Heavyhands
accept Incendosaurs? Whateverosaur is More Like It | Searing Gorge 38.6 27.8 | Hansel Heavyhands
accept What the Flux? | Searing Gorge 38.8 28.5 | Master Smith Burninate
accept WANTED: Overseer Maltorius | Searing Gorge 37.6 26.5 | Wanted/Missing/Lost & Found
accept JOB OPPORTUNITY: Culling the Competition | Searing Gorge 37.6 26.5 | Wanted/Missing/Lost & Found
accept STOLEN: Smithing Tuyere and Lookout's Spyglass | Searing Gorge 37.6 26.5 | Wanted/Missing/Lost & Found
do Fiery Menace! | Searing Gorge 38.0 33.3
do What the Flux? | Searing Gorge 40.4 35.7
do WANTED: Overseer Maltorius | Searing Gorge 40.8 35.9
accept Divine Retribution | Searing Gorge 39.1 39.0 | Velarok Windblade
do Divine Retribution | Searing Gorge 39.1 39.0
turnin Divine Retribution | Searing Gorge 39.1 39.0 | Velarok Windblade
accept The Flawless Flame | Searing Gorge 39.1 39.0 | Velarok Windblade
do The Flawless Flame | Searing Gorge 40.7 36.7
do Curse These Fat Fingers | Searing Gorge 46.4 38.0
do STOLEN: Smithing Tuyere and Lookout's Spyglass | Searing Gorge 43.0 51.7
turnin The Flawless Flame | Searing Gorge 39.1 39.0 | Velarok Windblade
accept Forging the Shaft | Searing Gorge 39.1 39.0 | Velarok Windblade
do Forging the Shaft | Searing Gorge 38.9 39.6
turnin Forging the Shaft | Searing Gorge 39.1 39.0 | Velarok Windblade
accept The Flame's Casing | Searing Gorge 39.1 39.0 | Velarok Windblade
do JOB OPPORTUNITY: Culling the Competition | Searing Gorge 38.4 38.0
do Incendosaurs? Whateverosaur is More Like It | Searing Gorge 43.4 28.3
turnin Fiery Menace! | Searing Gorge 38.6 27.8 | Hansel Heavyhands
turnin What the Flux? | Searing Gorge 38.8 28.5 | Master Smith Burninate
turnin JOB OPPORTUNITY: Culling the Competition | Searing Gorge 39.0 27.5 | Taskmaster Scrange
turnin Incendosaurs? Whateverosaur is More Like It | Searing Gorge 38.6 27.8 | Hansel Heavyhands
turnin Curse These Fat Fingers | Searing Gorge 38.6 27.8 | Hansel Heavyhands
turnin STOLEN: Smithing Tuyere and Lookout's Spyglass | Searing Gorge 39.0 27.5 | Taskmaster Scrange
turnin WANTED: Overseer Maltorius | Searing Gorge 37.7 26.6 | Lookout Captain Lolo Longstriker
do The Flame's Casing | Searing Gorge 28.7 25.1
turnin The Flame's Casing | Searing Gorge 39.1 39.0 | Velarok Windblade
accept The Torch of Retribution #3453 | Searing Gorge 39.1 39.0 | Velarok Windblade
do The Torch of Retribution #3453 | Searing Gorge 39.1 39.0
turnin The Torch of Retribution #3453 | Searing Gorge 39.1 39.0 | Velarok Windblade
accept The Torch of Retribution #3454 | Searing Gorge 39.1 39.0 | Velarok Windblade
turnin The Torch of Retribution #3454 | Searing Gorge 39.1 39.1 | Torch of Retribution
accept Squire Maltrake | Searing Gorge 39.1 39.0 | Velarok Windblade
turnin Squire Maltrake | Searing Gorge 39.2 39.0 | Squire Maltrake
accept Set Them Ablaze! | Searing Gorge 39.2 39.0 | Squire Maltrake
accept Caught! | Searing Gorge 65.6 62.2 | Wooden Outhouse
do Caught! | Searing Gorge 62.8 62.3
turnin Caught! | Searing Gorge 65.6 62.2 | Wooden Outhouse
accept Shadoweaver | Searing Gorge 41.0 75.0 | Nilith Lokrav
accept What Is Going On? #3982 | Searing Gorge 34.8 85.3 | Commander Gor'shak
do What Is Going On? #3982 | Searing Gorge 34.8 85.3
turnin What Is Going On? #3982 | Searing Gorge 34.8 85.3 | Commander Gor'shak
accept What Is Going On? #4001 | Searing Gorge 34.8 85.3 | Commander Gor'shak
do What Is Going On? #4001 | Searing Gorge 34.8 85.3
accept The Spectral Chalice | Searing Gorge 34.8 85.3 | Spectral Chalice
accept Ever After | Searing Gorge 34.8 85.3 | Rugged Traveler
turnin Ever After | Searing Gorge 34.8 85.3 | Rugged Traveler
do Set Them Ablaze! | Searing Gorge 33.3 54.5
do Shadoweaver | Searing Gorge 59.6 25.3
turnin Set Them Ablaze! | Searing Gorge 39.2 39.0 | Squire Maltrake
accept Trinkets... | Searing Gorge 38.8 39.0 | Hoard of the Black Dragonflight
turnin Trinkets... | Searing Gorge 38.8 39.0 | Hoard of the Black Dragonflight
turnin Shadoweaver | Searing Gorge 41.0 75.0 | Nilith Lokrav
accept The Undermarket #3385 | Searing Gorge 41.0 75.0 | Nilith Lokrav
do The Undermarket #3385 | Searing Gorge 34.7 52.0
turnin The Undermarket #3385 | Searing Gorge 41.0 75.0 | Nilith Lokrav
accept The Undermarket #3402 | Searing Gorge 41.0 75.0 | Nilith Lokrav
do The Spectral Chalice | Searing Gorge 35.9 58.8
turnin The Spectral Chalice | Searing Gorge 34.8 85.3 | Spectral Chalice
turnin The Burning Beast | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
turnin The Undermarket #3402 | Tanaris 51.0 27.4 | Vizzklick
accept Bijou's Reconnaissance Report | Searing Gorge 34.8 85.3 | Bijou
turnin Bijou's Reconnaissance Report | Badlands 5.9 47.6 | Lexlort
accept The Princess Saved? | Searing Gorge 34.8 85.3 | Princess Moira Bronzebeard
turnin What Is Going On? #4001 | Orgrimmar 31.7 37.8 | Thrall
turnin The Princess Saved? | Orgrimmar 31.7 37.8 | Thrall
accept Pip Quickwit, At Your Service! | Searing Gorge 34.8 85.3 | Pip Quickwit
turnin Pip Quickwit, At Your Service! | Winterspring 61.0 38.8 | Malyfous Darkhammer
accept Hot Fiery Death | Searing Gorge 34.8 85.3 | Human Remains
turnin Hot Fiery Death | Winterspring 61.0 38.8 | Malyfous Darkhammer
accept The Matron Protectorate | Searing Gorge 34.8 85.3 | Awbee
turnin The Matron Protectorate | Winterspring 54.6 51.2 | Haleh
accept Bijou's Belongings #4982 | Searing Gorge 34.8 85.3 | Bijou
accept Seal of Ascension #4742 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
accept Urok Doomhowl | Searing Gorge 34.8 85.3 | Warosh
do Bijou's Belongings #4982 | Searing Gorge 34.8 85.3
do Seal of Ascension #4742 | Searing Gorge 34.8 85.3
do Urok Doomhowl | Searing Gorge 34.8 85.3
turnin Urok Doomhowl | Searing Gorge 34.8 85.3 | Warosh
turnin Seal of Ascension #4742 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
turnin Bijou's Belongings #4982 | Searing Gorge 34.8 85.3 | Bijou
]==] },
{ name = "Burning Steppes 50-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Burning Steppes (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Dragonkin Menace | Burning Steppes 85.8 69.0 | Helendis Riverhorn
accept Extinguish the Firegut | Burning Steppes 84.6 68.7 | Oralius
accept The True Masters #4224 | Burning Steppes 84.7 69.0 | Marshal Maxwell
accept FIFTY! YEP! | Burning Steppes 84.6 68.7 | Oralius
do Extinguish the Firegut | Burning Steppes 82.3 53.5
accept The Heart of the Mountain | Burning Steppes 65.2 23.9 | Maxwort Uberglint
accept Tablet of the Seven | Burning Steppes 65.2 23.9 | Maxwort Uberglint
accept Broodling Essence | Burning Steppes 65.2 24.0 | Tinkee Steamboil
do The True Masters #4224 | Burning Steppes 65.0 23.8
accept Ribbly Screwspigot | Burning Steppes 66.1 22.0 | Yuka Screwspigot
do Broodling Essence | Burning Steppes 73.2 27.1
do Tablet of the Seven | Burning Steppes 54.1 40.8
do FIFTY! YEP! | Burning Steppes 51.0 53.4
turnin Broodling Essence | Burning Steppes 65.2 24.0 | Tinkee Steamboil
accept Felnok Steelspring | Burning Steppes 65.2 24.0 | Tinkee Steamboil
turnin Tablet of the Seven | Burning Steppes 65.2 23.9 | Maxwort Uberglint
turnin Extinguish the Firegut | Burning Steppes 84.6 68.7 | Oralius
turnin The True Masters #4224 | Burning Steppes 84.7 69.0 | Marshal Maxwell
accept Marshal Windsor | Burning Steppes 84.7 69.0 | Marshal Maxwell
turnin FIFTY! YEP! | Burning Steppes 84.6 68.7 | Oralius
accept Gor'tesh the Brute Lord | Burning Steppes 84.6 68.7 | Oralius
turnin Felnok Steelspring | Winterspring 61.6 38.6 | Felnok Steelspring
accept Dark Iron Legacy #3801 | Burning Steppes 29.0 28.9 | Franclorn Forgewright
turnin Dark Iron Legacy #3801 | Burning Steppes 29.0 28.9 | Franclorn Forgewright
accept Dark Iron Legacy #3802 | Burning Steppes 29.0 28.9 | Franclorn Forgewright
turnin Marshal Windsor | Burning Steppes 29.4 38.3 | Marshal Windsor
do Gor'tesh the Brute Lord | Burning Steppes 39.3 55.3
accept The Good Stuff | Burning Steppes 84.6 68.7 | Oralius
turnin Gor'tesh the Brute Lord | Burning Steppes 84.6 68.7 | Oralius
accept Ogre Head On A Stick = Party | Burning Steppes 84.6 68.7 | Oralius
accept Maxwell's Mission | Burning Steppes 84.7 69.0 | Marshal Maxwell
accept Delivery to Ridgewell | Burning Steppes 84.8 69.1 | Mayara Brightwing
accept Incendius! | Burning Steppes 85.4 70.1 | Jalinda Sprig
do Ogre Head On A Stick = Party | Burning Steppes 81.0 46.8
turnin Ogre Head On A Stick = Party | Burning Steppes 84.6 68.7 | Oralius
do Dragonkin Menace | Burning Steppes 84.6 62.1
accept Put Her Down | Burning Steppes 85.8 69.0 | Helendis Riverhorn
turnin Dragonkin Menace | Burning Steppes 85.8 69.0 | Helendis Riverhorn
accept The True Masters #4183 | Burning Steppes 85.8 69.0 | Helendis Riverhorn
accept A Taste of Flame #4022 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
do A Taste of Flame #4022 | Burning Steppes 95.1 31.6
turnin A Taste of Flame #4022 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
accept A Taste of Flame #4024 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
accept A Taste of Flame #4023 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
do A Taste of Flame #4023 | Burning Steppes 94.4 31.8
turnin A Taste of Flame #4023 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
accept Leonid Barthalomew | Burning Steppes 65.2 24.0 | Tinkee Steamboil
accept Mother's Milk | Burning Steppes 65.0 23.8 | Ragged John
do Mother's Milk | Burning Steppes 65.0 23.8
turnin Mother's Milk | Burning Steppes 65.0 23.8 | Ragged John
accept Poacher's Den | Burning Steppes 53.0 24.4 | Red Bag
do Poacher's Den | Burning Steppes 52.4 25.1
do Dark Iron Legacy #3802 | Searing Gorge 34.8 85.3
do Ribbly Screwspigot | Searing Gorge 34.8 85.3
do The Heart of the Mountain | Searing Gorge 34.8 85.3
do Incendius! | Searing Gorge 34.8 85.3
do The Good Stuff | Searing Gorge 34.8 85.3
do A Taste of Flame #4024 | Searing Gorge 34.8 85.3
turnin Leonid Barthalomew | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin Delivery to Ridgewell | Stormwind City 76.9 47.8 | Count Remington Ridgewell
turnin The True Masters #4183 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
turnin Poacher's Den | Winterspring 61.3 36.9 | Nami
turnin Incendius! | Burning Steppes 85.4 70.1 | Jalinda Sprig
turnin The Good Stuff | Burning Steppes 84.6 68.7 | Oralius
turnin A Taste of Flame #4024 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
turnin Ribbly Screwspigot | Burning Steppes 66.1 22.0 | Yuka Screwspigot
accept En-Ay-Es-Tee-Why | Burning Steppes 65.9 21.9 | Kibler
accept Kibler's Exotic Pets | Burning Steppes 65.9 21.9 | Kibler
turnin The Heart of the Mountain | Burning Steppes 65.2 23.9 | Maxwort Uberglint
accept Wildeyes | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
turnin Wildeyes | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
accept Lord Banehollow | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
do Put Her Down | Searing Gorge 34.8 85.3
do Kibler's Exotic Pets | Searing Gorge 34.8 85.3
do En-Ay-Es-Tee-Why | Searing Gorge 34.8 85.3
do Maxwell's Mission | Searing Gorge 34.8 85.3
turnin Lord Banehollow | Felwood 35.9 44.4 | Lord Banehollow
turnin Put Her Down | Burning Steppes 85.8 69.0 | Helendis Riverhorn
turnin Maxwell's Mission | Burning Steppes 84.7 69.0 | Marshal Maxwell
turnin En-Ay-Es-Tee-Why | Burning Steppes 65.9 21.9 | Kibler
turnin Kibler's Exotic Pets | Burning Steppes 65.9 21.9 | Kibler
accept Wheel of the Black March | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
turnin Dark Iron Legacy #3802 | Burning Steppes 29.4 38.3 | Monument of Franclorn Forgewright
do Wheel of the Black March | Burning Steppes 35.1 67.5
turnin Wheel of the Black March | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
accept Doomsday Candle | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
do Doomsday Candle | Burning Steppes 21.6 47.4
turnin Doomsday Candle | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
accept Imp Delivery | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
do Imp Delivery | Western Plaguelands 69.7 73.2
turnin Imp Delivery | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
]==] },
{ name = "Burning Steppes 52-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Burning Steppes (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Tablet of the Seven | Burning Steppes 65.2 23.9 | Maxwort Uberglint
accept Broodling Essence | Burning Steppes 65.2 24.0 | Tinkee Steamboil
accept Ribbly Screwspigot | Burning Steppes 66.1 22.0 | Yuka Screwspigot
do Broodling Essence | Burning Steppes 73.2 27.1
accept Krom'Grul | Burning Steppes 80.0 45.4 | Sha'ni Proudtusk
do Krom'Grul | Burning Steppes 79.7 47.4
do Tablet of the Seven | Burning Steppes 54.1 40.8
turnin Broodling Essence | Burning Steppes 65.2 24.0 | Tinkee Steamboil
accept Felnok Steelspring | Burning Steppes 65.2 24.0 | Tinkee Steamboil
turnin Tablet of the Seven | Burning Steppes 65.2 23.9 | Maxwort Uberglint
turnin Krom'Grul | Badlands 3.4 48.1 | Thal'trak Proudtusk
turnin Felnok Steelspring | Winterspring 61.6 38.6 | Felnok Steelspring
accept A Taste of Flame #4022 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
do A Taste of Flame #4022 | Burning Steppes 95.1 31.6
turnin A Taste of Flame #4022 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
accept A Taste of Flame #4024 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
accept A Taste of Flame #4023 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
do A Taste of Flame #4023 | Burning Steppes 94.4 31.8
turnin A Taste of Flame #4023 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
accept Leonid Barthalomew | Burning Steppes 65.2 24.0 | Tinkee Steamboil
accept The Heart of the Mountain | Burning Steppes 65.2 23.9 | Maxwort Uberglint
accept Mother's Milk | Burning Steppes 65.0 23.8 | Ragged John
do Mother's Milk | Burning Steppes 65.0 23.8
turnin Mother's Milk | Burning Steppes 65.0 23.8 | Ragged John
accept Poacher's Den | Burning Steppes 53.0 24.4 | Red Bag
do Poacher's Den | Burning Steppes 52.4 25.1
accept Precarious Predicament | Burning Steppes 40.2 34.2 | Grark Lorkrub
accept Dark Iron Legacy #3801 | Burning Steppes 29.0 28.9 | Franclorn Forgewright
turnin Dark Iron Legacy #3801 | Burning Steppes 29.0 28.9 | Franclorn Forgewright
accept Dark Iron Legacy #3802 | Burning Steppes 29.0 28.9 | Franclorn Forgewright
do Precarious Predicament | Burning Steppes 25.7 27.1
do Dark Iron Legacy #3802 | Searing Gorge 34.8 85.3
do Ribbly Screwspigot | Searing Gorge 34.8 85.3
do The Heart of the Mountain | Searing Gorge 34.8 85.3
do A Taste of Flame #4024 | Searing Gorge 34.8 85.3
turnin Leonid Barthalomew | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin Precarious Predicament | Badlands 5.9 47.6 | Lexlort
turnin Poacher's Den | Winterspring 61.3 36.9 | Nami
turnin A Taste of Flame #4024 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
turnin Ribbly Screwspigot | Burning Steppes 66.1 22.0 | Yuka Screwspigot
accept En-Ay-Es-Tee-Why | Burning Steppes 65.9 21.9 | Kibler
accept Kibler's Exotic Pets | Burning Steppes 65.9 21.9 | Kibler
turnin The Heart of the Mountain | Burning Steppes 65.2 23.9 | Maxwort Uberglint
accept Wildeyes | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
turnin Wildeyes | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
accept Lord Banehollow | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
do Kibler's Exotic Pets | Searing Gorge 34.8 85.3
do En-Ay-Es-Tee-Why | Searing Gorge 34.8 85.3
turnin Lord Banehollow | Felwood 35.9 44.4 | Lord Banehollow
turnin En-Ay-Es-Tee-Why | Burning Steppes 65.9 21.9 | Kibler
turnin Kibler's Exotic Pets | Burning Steppes 65.9 21.9 | Kibler
accept Wheel of the Black March | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
turnin Dark Iron Legacy #3802 | Burning Steppes 29.4 38.3 | Monument of Franclorn Forgewright
do Wheel of the Black March | Burning Steppes 35.1 67.5
turnin Wheel of the Black March | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
accept Doomsday Candle | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
do Doomsday Candle | Burning Steppes 21.6 47.4
turnin Doomsday Candle | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
accept Imp Delivery | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
do Imp Delivery | Western Plaguelands 69.7 73.2
turnin Imp Delivery | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
]==] },
{ name = "Elwynn Forest 2-24 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Elwynn Forest (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Wolves Across the Border | Elwynn Forest 48.9 40.2 | Eagan Peltskinner
accept A Threat Within | Elwynn Forest 48.2 42.9 | Deputy Willem
turnin A Threat Within | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Eagan Peltskinner | Elwynn Forest 48.2 42.9 | Deputy Willem
accept Kobold Camp Cleanup | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Brotherhood of Thieves | Elwynn Forest 48.2 42.9 | Deputy Willem
accept The Stolen Tome | Elwynn Forest 49.9 42.6 | Drusilla La Salle
do Brotherhood of Thieves | Elwynn Forest 53.6 48.3
do Kobold Camp Cleanup | Elwynn Forest 51.6 35.7
do Wolves Across the Border | Elwynn Forest 49.4 37.8
turnin Wolves Across the Border | Elwynn Forest 48.9 40.2 | Eagan Peltskinner
turnin Eagan Peltskinner | Elwynn Forest 48.9 40.2 | Eagan Peltskinner
turnin Kobold Camp Cleanup | Elwynn Forest 48.9 41.6 | Marshal McBride
accept A Scribbled Letter | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Tainted Letter | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Glyphic Letter | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Hallowed Letter | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Encrypted Letter #3102 | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Consecrated Letter | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Simple Letter | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Investigate Echo Ridge | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Book Inventory | Elwynn Forest 49.6 40.4 | Brother Paxton
turnin Hallowed Letter | Elwynn Forest 49.8 39.5 | Priestess Anetta
do Investigate Echo Ridge | Elwynn Forest 51.0 35.6
turnin Glyphic Letter | Elwynn Forest 49.7 39.4 | Khelden Bremen
turnin Book Inventory | Elwynn Forest 49.5 40.7 | Daniel
turnin Brotherhood of Thieves | Elwynn Forest 48.2 42.9 | Deputy Willem
turnin Investigate Echo Ridge | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Milly Osworth | Elwynn Forest 48.2 42.9 | Deputy Willem
accept Bounty on Garrick Padfoot | Elwynn Forest 48.2 42.9 | Deputy Willem
accept Skirmish at Echo Ridge | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Rascally Rodents | Elwynn Forest 49.6 40.4 | Brother Paxton
turnin Encrypted Letter #3102 | Elwynn Forest 50.3 39.9 | Jorik Kerridan
turnin Milly Osworth | Elwynn Forest 50.7 39.4 | Milly Osworth
accept Milly's Harvest | Elwynn Forest 50.7 39.4 | Milly Osworth
turnin A Scribbled Letter | Elwynn Forest 51.2 40.8 | Tordrin Sternblade
turnin Consecrated Letter | Elwynn Forest 50.4 42.1 | Brother Sammuel
turnin Simple Letter | Elwynn Forest 50.2 42.3 | Llane Beshere
turnin Tainted Letter | Elwynn Forest 49.9 42.6 | Drusilla La Salle
do Milly's Harvest | Elwynn Forest 53.9 48.8
do Bounty on Garrick Padfoot | Elwynn Forest 57.5 48.2
do The Stolen Tome | Elwynn Forest 56.7 44.0
do Rascally Rodents | Elwynn Forest 51.8 36.9
do Skirmish at Echo Ridge | Elwynn Forest 49.3 28.3
turnin Milly's Harvest | Elwynn Forest 50.7 39.4 | Milly Osworth
accept Grape Manifest | Elwynn Forest 50.7 39.4 | Milly Osworth
accept In Favor of the Light #5623 | Elwynn Forest 49.8 39.5 | Priestess Anetta
turnin Rascally Rodents | Elwynn Forest 49.6 40.4 | Brother Paxton
accept Mining Consultant | Elwynn Forest 49.6 40.4 | Brother Paxton
turnin Skirmish at Echo Ridge | Elwynn Forest 48.9 41.6 | Marshal McBride
turnin The Stolen Tome | Elwynn Forest 49.9 42.6 | Drusilla La Salle
turnin Grape Manifest | Elwynn Forest 49.5 41.6 | Brother Neals
accept Report to Goldshire | Elwynn Forest 48.9 41.6 | Marshal McBride
accept The Adventurer #96627 | Elwynn Forest 48.9 41.6 | Marshal McBride
turnin Bounty on Garrick Padfoot | Elwynn Forest 48.2 42.9 | Deputy Willem
accept Rest and Relaxation | Elwynn Forest 45.6 47.7 | Falkhaan Isenstrider
accept A Net Disaster | Elwynn Forest 47.5 62.2 | Jason Mathers
accept Bottles and Baubles | Elwynn Forest 47.6 62.3 | Lee Brown
do A Net Disaster | Elwynn Forest 48.3 60.9
accept Rough Wolf Pelts | Elwynn Forest 46.2 62.2 | Helene Peltskinner
turnin The Adventurer #96627 | Elwynn Forest 44.9 63.4 | Sam Sarsaparilla
accept The Great Outdoors #95998 | Elwynn Forest 44.9 63.4 | Sam Sarsaparilla
do The Great Outdoors #95998 | Elwynn Forest 44.9 63.2
turnin Report to Goldshire | Elwynn Forest 42.1 65.9 | Marshal Dughan
accept Garments of the Light #5624 | Elwynn Forest 43.3 65.7 | Priestess Josetta
turnin In Favor of the Light #5623 | Elwynn Forest 43.3 65.7 | Priestess Josetta
accept Kobold Candles | Elwynn Forest 43.3 65.7 | William Pestle
accept The Fargodeep Mine | Elwynn Forest 42.1 65.9 | Marshal Dughan
accept Gold Dust Exchange | Elwynn Forest 42.1 67.3 | Remy "Two Times"
do Gold Dust Exchange | Elwynn Forest 40.4 80.3
do Kobold Candles | Elwynn Forest 40.4 80.3
do The Fargodeep Mine | Elwynn Forest 40.6 82.3
do Bottles and Baubles | Elwynn Forest 55.4 67.0
turnin A Net Disaster | Elwynn Forest 47.5 62.2 | Jason Mathers
turnin Bottles and Baubles | Elwynn Forest 47.6 62.3 | Lee Brown
accept Slimy Menace | Elwynn Forest 47.5 62.2 | Jason Mathers
do Slimy Menace | Elwynn Forest 50.4 62.3
turnin Slimy Menace | Elwynn Forest 47.5 62.2 | Jason Mathers
accept A Man About a Murloc | Elwynn Forest 47.5 62.2 | Jason Mathers
turnin The Great Outdoors #95998 | Elwynn Forest 44.9 63.4 | Sam Sarsaparilla
accept Camping 101: Tailoring #97925 | Elwynn Forest 44.9 63.4 | Sam Sarsaparilla
accept Camping 101: Skinning #97924 | Elwynn Forest 44.9 63.4 | Sam Sarsaparilla
accept Camping 101: Mining #97923 | Elwynn Forest 44.9 63.4 | Sam Sarsaparilla
accept Camping 101: Leatherworking #97922 | Elwynn Forest 44.9 63.4 | Sam Sarsaparilla
accept Camping 101: Herbalism #97921 | Elwynn Forest 44.9 63.4 | Sam Sarsaparilla
accept Camping 101: Fishing #97920 | Elwynn Forest 44.9 63.4 | Sam Sarsaparilla
accept Camping 101: First Aid #97919 | Elwynn Forest 44.9 63.4 | Sam Sarsaparilla
accept Camping 101: Engineering #97918 | Elwynn Forest 44.9 63.4 | Sam Sarsaparilla
accept Camping 101: Enchanting #97917 | Elwynn Forest 44.9 63.4 | Sam Sarsaparilla
accept Camping 101: Blacksmithing #97916 | Elwynn Forest 44.9 63.4 | Sam Sarsaparilla
accept Camping 101: Alchemy #97915 | Elwynn Forest 44.9 63.4 | Sam Sarsaparilla
accept Camping 101: Cooking #96626 | Elwynn Forest 44.9 63.4 | Sam Sarsaparilla
turnin Rest and Relaxation | Elwynn Forest 43.8 65.8 | Innkeeper Farley
do Camping 101: First Aid #97919 | Elwynn Forest 43.4 65.6
turnin Camping 101: First Aid #97919 | Elwynn Forest 43.4 65.6 | Michelle Belle
turnin Kobold Candles | Elwynn Forest 43.3 65.7 | William Pestle
accept Shipment to Stormwind | Elwynn Forest 43.3 65.7 | William Pestle
do Camping 101: Cooking #96626 | Elwynn Forest 44.4 66.0
turnin Camping 101: Cooking #96626 | Elwynn Forest 44.4 66.0 | Tomas
turnin Gold Dust Exchange | Elwynn Forest 42.1 67.3 | Remy "Two Times"
do Camping 101: Blacksmithing #97916 | Elwynn Forest 41.7 65.5
turnin Camping 101: Blacksmithing #97916 | Elwynn Forest 41.7 65.5 | Smith Argus
accept Manhunt | Elwynn Forest 42.1 65.9 | Marshal Dughan
turnin The Fargodeep Mine | Elwynn Forest 42.1 65.9 | Marshal Dughan
turnin A Man About a Murloc | Elwynn Forest 42.1 67.3 | Remy "Two Times"
accept An Enticing Offer | Elwynn Forest 42.1 67.3 | Remy "Two Times"
accept The Jasperlode Mine | Elwynn Forest 42.1 65.9 | Marshal Dughan
do An Enticing Offer | Elwynn Forest 41.8 86.5
accept Young Lovers | Elwynn Forest 43.2 89.6 | Maybell Maclure
turnin Young Lovers | Elwynn Forest 29.8 86.0 | Tommy Joe Stonefield
accept Speak with Gramma | Elwynn Forest 29.8 86.0 | Tommy Joe Stonefield
accept Lost Necklace | Elwynn Forest 34.5 84.2 | "Auntie" Bernice Stonefield
accept Princess Must Die! | Elwynn Forest 34.7 84.5 | Ma Stonefield
turnin Speak with Gramma | Elwynn Forest 34.9 83.9 | Gramma Stonefield
accept Note to William | Elwynn Forest 34.9 83.9 | Gramma Stonefield
turnin Lost Necklace | Elwynn Forest 43.1 85.7 | Billy Maclure
accept Pie for Billy | Elwynn Forest 43.1 85.7 | Billy Maclure
do Pie for Billy | Elwynn Forest 41.8 86.5
turnin An Enticing Offer | Elwynn Forest 42.1 67.3 | Remy "Two Times"
accept Baited for Success | Elwynn Forest 42.1 67.3 | Remy "Two Times"
accept A Fishy Peril | Elwynn Forest 42.1 67.3 | Remy "Two Times"
turnin A Fishy Peril | Elwynn Forest 42.1 65.9 | Marshal Dughan
turnin Note to William | Elwynn Forest 43.3 65.7 | William Pestle
accept Collecting Kelp | Elwynn Forest 43.3 65.7 | William Pestle
accept Further Concerns | Elwynn Forest 42.1 65.9 | Marshal Dughan
do Garments of the Light #5624 | Elwynn Forest 48.2 68.0
do Collecting Kelp | Elwynn Forest 51.2 67.1
do Rough Wolf Pelts | Elwynn Forest 60.1 65.8
accept Stolen Enchanting Supplies | Elwynn Forest 63.2 72.6 | Blixie Fitzwink
accept An Enchanting Lesson | Elwynn Forest 64.9 70.7 | Kitta Firewind
accept Delicate Instruments #91723 | Elwynn Forest 65.1 69.8 | Hamish Bergwort
do Princess Must Die! | Elwynn Forest 69.7 79.2
do Manhunt | Elwynn Forest 71.1 80.6
turnin Further Concerns | Elwynn Forest 74.0 72.2 | Guard Thomas
accept Find the Lost Guards | Elwynn Forest 74.0 72.2 | Guard Thomas
accept Protect the Frontier | Elwynn Forest 74.0 72.2 | Guard Thomas
accept Downstream | Elwynn Forest 76.5 71.9 | Ormin Pelford
do Protect the Frontier | Elwynn Forest 76.2 76.0
turnin Find the Lost Guards | Elwynn Forest 72.7 60.3 | A half-eaten body
accept Discover Rolf's Fate | Elwynn Forest 72.7 60.3 | A half-eaten body
turnin Discover Rolf's Fate | Elwynn Forest 79.8 55.5 | Rolf's corpse
accept Report to Thomas | Elwynn Forest 79.8 55.5 | Rolf's corpse
turnin Protect the Frontier | Elwynn Forest 74.0 72.2 | Guard Thomas
turnin Report to Thomas | Elwynn Forest 74.0 72.2 | Guard Thomas
accept Deliver Thomas' Report | Elwynn Forest 74.0 72.2 | Guard Thomas
do Camping 101: Tailoring #97925 | Elwynn Forest 79.2 69.0
turnin Camping 101: Tailoring #97925 | Elwynn Forest 79.2 69.0 | Eldrin
accept Red Linen Goods | Elwynn Forest 79.5 68.8 | Sara Timberlain
accept A Bundle of Trouble | Elwynn Forest 81.4 66.1 | Supervisor Raelen
accept Good Steel | Elwynn Forest 82.5 63.8 | Hagar Lowe
do A Bundle of Trouble | Elwynn Forest 83.8 60.5
do Red Linen Goods | Elwynn Forest 73.6 51.2
do Stolen Enchanting Supplies | Elwynn Forest 68.7 51.0
do An Enchanting Lesson | Elwynn Forest 64.8 56.9
do Delicate Instruments #91723 | Elwynn Forest 64.8 56.9
do The Jasperlode Mine | Elwynn Forest 61.9 53.2
do Good Steel | Elwynn Forest 61.5 51.4
do Camping 101: Fishing #97920 | Elwynn Forest 47.6 62.3
turnin Camping 101: Fishing #97920 | Elwynn Forest 47.6 62.3 | Lee Brown
turnin Baited for Success | Elwynn Forest 47.5 62.2 | Jason Mathers
do Camping 101: Leatherworking #97922 | Elwynn Forest 46.4 62.0
turnin Camping 101: Leatherworking #97922 | Elwynn Forest 46.4 62.0 | Adele Fielder
turnin Rough Wolf Pelts | Elwynn Forest 46.2 62.2 | Helene Peltskinner
do Camping 101: Skinning #97924 | Elwynn Forest 46.2 62.2
turnin Camping 101: Skinning #97924 | Elwynn Forest 46.2 62.2 | Helene Peltskinner
accept Gakin's Summons #1685 | Elwynn Forest 44.5 66.3 | Remen Marcot
accept Seek out SI: 7 | Elwynn Forest 43.9 65.9 | Keryn Sylvius
accept Confounding Flash #94822 | Elwynn Forest 43.3 65.7 | Priestess Josetta
accept Divine Grace #94774 | Elwynn Forest 43.3 65.7 | Priestess Josetta
accept Desperate Prayer #5635 | Elwynn Forest 43.3 65.7 | Priestess Josetta
accept Returning Home #5628 | Elwynn Forest 43.3 65.7 | Priestess Josetta
turnin Garments of the Light #5624 | Elwynn Forest 43.3 65.7 | Priestess Josetta
turnin Collecting Kelp | Elwynn Forest 43.3 65.7 | William Pestle
accept Speak with Jennea | Elwynn Forest 43.2 66.2 | Zaldimar Wefhellt
turnin Manhunt | Elwynn Forest 42.1 65.9 | Marshal Dughan
turnin The Jasperlode Mine | Elwynn Forest 42.1 65.9 | Marshal Dughan
turnin Deliver Thomas' Report | Elwynn Forest 42.1 65.9 | Marshal Dughan
accept Report to Jennea | Elwynn Forest 43.2 66.2 | Zaldimar Wefhellt
accept The Escape #114 | Elwynn Forest 43.3 65.7 | William Pestle
accept Cloth and Leather Armor | Elwynn Forest 42.1 65.9 | Marshal Dughan
accept Westbrook Garrison Needs Help! | Elwynn Forest 42.1 65.9 | Marshal Dughan
accept A Warrior's Training | Elwynn Forest 41.1 65.8 | Lyria Du Lac
accept Tome of Divinity #2998 | Elwynn Forest 41.1 66.0 | Brother Wilhelm
accept Taming the Beast #94792 | Elwynn Forest 41.2 66.2 | Josephine Carson
turnin Pie for Billy | Elwynn Forest 34.5 84.2 | "Auntie" Bernice Stonefield
accept Back to Billy | Elwynn Forest 34.5 84.2 | "Auntie" Bernice Stonefield
turnin Princess Must Die! | Elwynn Forest 34.7 84.5 | Ma Stonefield
turnin The Escape #114 | Elwynn Forest 43.2 89.6 | Maybell Maclure
turnin Back to Billy | Elwynn Forest 43.1 85.7 | Billy Maclure
accept Goldtooth | Elwynn Forest 43.1 85.7 | Billy Maclure
do Taming the Beast #94792 | Elwynn Forest 44.0 81.0
do Goldtooth | Elwynn Forest 41.7 78.0
turnin Goldtooth | Elwynn Forest 34.5 84.2 | "Auntie" Bernice Stonefield
accept WANTED: "Hogger" | Elwynn Forest 24.6 74.7 | Wanted Poster
turnin Westbrook Garrison Needs Help! | Elwynn Forest 24.2 74.4 | Deputy Rainer
accept Riverpaw Gnoll Bounty | Elwynn Forest 24.2 74.4 | Deputy Rainer
do WANTED: "Hogger" | Elwynn Forest 25.0 92.9
do Riverpaw Gnoll Bounty | Elwynn Forest 27.7 86.6
turnin Riverpaw Gnoll Bounty | Elwynn Forest 24.2 74.4 | Deputy Rainer
turnin Report to Jennea | Stormwind City 49.6 85.8 | Jennea Cannon
turnin Speak with Jennea | Stormwind City 49.6 85.8 | Jennea Cannon
do Camping 101: Enchanting #97917 | Stormwind City 53.0 73.7
turnin Camping 101: Enchanting #97917 | Stormwind City 53.0 73.7 | Betty Quin
turnin Shipment to Stormwind | Stormwind City 63.2 74.4 | Morgan Pestle
turnin Seek out SI: 7 | Stormwind City 78.3 70.7 | Master Mathias Shaw
turnin A Warrior's Training | Stormwind City 77.1 53.3 | Harry Burlguard
turnin Delicate Instruments #91723 | Elwynn Forest 65.1 69.8 | Hamish Bergwort
accept Delicate Instruments #91724 | Elwynn Forest 65.1 69.8 | Hamish Bergwort
accept Morganth | Elwynn Forest 65.2 69.7 | Theocritus
accept Bounty on Murlocs | Elwynn Forest 74.0 72.2 | Guard Thomas
do Downstream | Elwynn Forest 74.2 76.3
do Bounty on Murlocs | Elwynn Forest 77.6 81.0
turnin Downstream | Elwynn Forest 76.5 71.9 | Ormin Pelford
turnin Bounty on Murlocs | Elwynn Forest 74.0 72.2 | Guard Thomas
turnin Red Linen Goods | Elwynn Forest 79.5 68.8 | Sara Timberlain
turnin Cloth and Leather Armor | Elwynn Forest 79.5 68.8 | Sara Timberlain
turnin A Bundle of Trouble | Elwynn Forest 81.4 66.1 | Supervisor Raelen
turnin Good Steel | Elwynn Forest 82.5 63.8 | Hagar Lowe
do Delicate Instruments #91724 | Elwynn Forest 74.0 55.6
accept The Tome of Divinity #1787 | Elwynn Forest 72.6 51.4 | Henze Faulk
do The Tome of Divinity #1787 | Elwynn Forest 73.6 51.2
turnin Delicate Instruments #91724 | Elwynn Forest 65.1 69.8 | Hamish Bergwort
turnin An Enchanting Lesson | Elwynn Forest 64.9 70.7 | Kitta Firewind
turnin Stolen Enchanting Supplies | Elwynn Forest 63.2 72.6 | Blixie Fitzwink
accept SI:7 | Elwynn Forest 43.9 65.9 | Keryn Sylvius
turnin WANTED: "Hogger" | Elwynn Forest 42.1 65.9 | Marshal Dughan
accept Return to Verner | Elwynn Forest 41.7 65.5 | Smith Argus
turnin Taming the Beast #94792 | Elwynn Forest 41.2 66.2 | Josephine Carson
accept Taming the Beast #94863 | Elwynn Forest 41.2 66.2 | Josephine Carson
turnin Confounding Flash #94822 | Dun Morogh 55.0 22.4 | High Priestess Mims
turnin Return to Verner | Redridge Mountains 25.9 47.3 | Verner Osgood
accept A Watchful Eye | Elwynn Forest 65.2 69.7 | Theocritus
do Taming the Beast #94863 | Elwynn Forest 60.1 65.8
accept Ink Supplies | Elwynn Forest 49.6 40.4 | Brother Paxton
accept Return to Kristoff | Elwynn Forest 49.6 40.4 | Brother Paxton
turnin Mining Consultant | Elwynn Forest 47.2 32.2 | Kelsey Fargo
accept The Big Picture | Elwynn Forest 47.2 32.2 | Kelsey Fargo
do The Big Picture | Elwynn Forest 49.2 28.0
turnin The Big Picture | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Follow That Kobold! | Elwynn Forest 48.9 41.6 | Marshal McBride
turnin Follow That Kobold! | Elwynn Forest 51.2 40.8 | Tordrin Sternblade
accept Shhh! We're Hunting Kobolds | Elwynn Forest 51.2 40.8 | Tordrin Sternblade
do Shhh! We're Hunting Kobolds | Elwynn Forest 47.7 45.9
do Camping 101: Herbalism #97921 | Elwynn Forest 40.0 48.4
turnin Camping 101: Herbalism #97921 | Elwynn Forest 40.0 48.4 | Herbalist Pomeroy
do Camping 101: Alchemy #97915 | Elwynn Forest 39.8 48.2
turnin Camping 101: Alchemy #97915 | Elwynn Forest 39.8 48.2 | Alchemist Mallory
do Camping 101: Engineering #97918 | Stormwind City 61.9 30.6
turnin Camping 101: Engineering #97918 | Stormwind City 61.9 30.6 | Sprite Jumpsprocket
do Camping 101: Mining #97923 | Stormwind City 59.2 37.8
turnin Camping 101: Mining #97923 | Stormwind City 59.2 37.8 | Gelman Stonehand
turnin Divine Grace #94774 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin Desperate Prayer #5635 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin The Tome of Divinity #1787 | Stormwind City 49.5 45.0 | Gazin Tenorm
turnin Tome of Divinity #2998 | Stormwind City 50.5 47.5 | Duthorian Rall
turnin Return to Kristoff | Stormwind City 55.0 54.2 | Brother Kristoff
turnin SI:7 | Stormwind City 78.3 71.1 | Renzik "The Shiv"
turnin A Watchful Eye | Redridge Mountains 79.4 46.8 | Old Lion Statue
do Morganth | Redridge Mountains 75.0 49.5
turnin Ink Supplies | Redridge Mountains 27.0 48.6 | Foreman Oslow
turnin Shhh! We're Hunting Kobolds | Elwynn Forest 42.1 65.9 | Marshal Dughan
accept Book Return | Elwynn Forest 42.1 65.9 | Marshal Dughan
accept The Legend of Stalvan #70 | Elwynn Forest 43.8 65.8 | Innkeeper Farley
do The Legend of Stalvan #70 | Elwynn Forest 44.3 65.8
do Book Return | Elwynn Forest 41.6 79.9
turnin Taming the Beast #94863 | Elwynn Forest 41.2 66.2 | Josephine Carson
accept Taming the Beast #94864 | Elwynn Forest 41.2 66.2 | Josephine Carson
turnin Book Return | Elwynn Forest 42.1 65.9 | Marshal Dughan
accept Rare Books | Elwynn Forest 42.1 65.9 | Marshal Dughan
do Taming the Beast #94864 | Elwynn Forest 44.2 77.0
turnin Taming the Beast #94864 | Elwynn Forest 41.2 66.2 | Josephine Carson
accept Training the Beast #94793 | Elwynn Forest 41.2 66.2 | Josephine Carson
turnin Training the Beast #94793 | Elwynn Forest 41.8 66.4 | Isaac Chan
turnin Morganth | Elwynn Forest 65.2 69.7 | Theocritus
do Rare Books | Elwynn Forest 61.4 48.9
turnin Rare Books | Elwynn Forest 49.6 40.4 | Brother Paxton
turnin Gakin's Summons #1685 | Stormwind City 39.2 85.2 | Gakin the Darkbinder
turnin The Legend of Stalvan #70 | Stormwind City 42.5 72.4 | Caretaker Folsom
accept Dead-tooth Jack | Elwynn Forest 84.6 69.4 | Marshal Haggard
accept The Legend of Stalvan #75 | Elwynn Forest 84.6 69.4 | Marshal Haggard
do The Legend of Stalvan #75 | Elwynn Forest 85.7 69.5
turnin The Legend of Stalvan #75 | Elwynn Forest 84.6 69.4 | Marshal Haggard
accept The Legend of Stalvan #78 | Elwynn Forest 84.6 69.4 | Marshal Haggard
do Dead-tooth Jack | Elwynn Forest 89.3 78.9
turnin Dead-tooth Jack | Elwynn Forest 84.6 69.4 | Marshal Haggard
turnin The Legend of Stalvan #78 | Duskwood 73.8 44.5 | Tavernkeep Smitts
turnin Returning Home #5628 | Darnassus 39.5 81.2 | Priestess Alathea
accept Your First Horse #97045 | Elwynn Forest 84.2 65.5 | Katie Hunter
do Your First Horse #97045 | Elwynn Forest 84.0 64.9
turnin Your First Horse #97045 | Elwynn Forest 84.2 65.5 | Katie Hunter
accept Learning to Ride #97170 | Elwynn Forest 84.3 64.9 | Randal Hunter
do Learning to Ride #97170 | Elwynn Forest 84.3 64.9
turnin Learning to Ride #97170 | Elwynn Forest 84.2 65.5 | Katie Hunter
accept Swift as the Wind #99206 | Elwynn Forest 84.3 64.9 | Randal Hunter
do Swift as the Wind #99206 | Elwynn Forest 84.3 64.9
turnin Swift as the Wind #99206 | Elwynn Forest 84.2 65.5 | Katie Hunter
accept An Epic Ride #99213 | Elwynn Forest 84.2 65.5 | Katie Hunter
do An Epic Ride #99213 | Elwynn Forest 84.2 65.4
turnin An Epic Ride #99213 | Elwynn Forest 84.2 65.5 | Katie Hunter
]==] },
{ name = "Duskwood 20-35 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Duskwood (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Jitters' Growling Gut | Duskwood 18.4 56.4 | Jitters
accept Eight-Legged Menaces | Duskwood 45.1 67.0 | Watcher Dodds
accept Messenger to Darkshire #146 | Duskwood 71.9 46.4 | Lord Ello Ebonlocke
accept The Valor Family | Duskwood 72.6 47.6 | Sirra Von'Indi
accept The Night Watch #56 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
turnin Jitters' Growling Gut | Duskwood 73.8 43.5 | Chef Grual
accept Dusky Crab Cakes | Duskwood 73.8 43.5 | Chef Grual
do Eight-Legged Menaces | Duskwood 74.8 17.5
do Dusky Crab Cakes | Duskwood 86.3 50.3
do The Night Watch #56 | Duskwood 82.1 68.7
turnin The Night Watch #56 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
accept The Night Watch #57 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
accept Raven Hill | Duskwood 75.3 48.8 | Elaine Carevin
accept Deliveries to Sven | Duskwood 75.3 48.8 | Elaine Carevin
accept The Hermit | Duskwood 75.3 48.8 | Elaine Carevin
do The Night Watch #57 | Duskwood 80.6 59.4
do The Valor Family | Duskwood 21.1 55.6
accept Wolves at Our Heels | Duskwood 7.7 33.2 | Lars
do Wolves at Our Heels | Duskwood 11.6 33.6
turnin Wolves at Our Heels | Duskwood 7.7 33.2 | Lars
turnin Deliveries to Sven | Duskwood 7.8 34.1 | Sven Yorgen
accept Sven's Revenge | Duskwood 7.8 34.1 | Sven Yorgen
accept An Unfortunate End | Duskwood 20.9 34.4 | Night Watch Guard
turnin An Unfortunate End | Duskwood 20.9 34.4 | Night Watch Guard
turnin The Hermit | Duskwood 28.1 31.5 | Abercrombie
accept Supplies from Darkshire | Duskwood 28.1 31.5 | Abercrombie
turnin Eight-Legged Menaces | Duskwood 45.1 67.0 | Watcher Dodds
turnin Sven's Revenge | Duskwood 49.8 77.7 | Mound of loose dirt
accept Sven's Camp | Duskwood 49.8 77.7 | Mound of loose dirt
turnin The Night Watch #57 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
turnin The Valor Family | Duskwood 72.6 47.6 | Sirra Von'Indi
accept Seasoned Wolf Kabobs | Duskwood 73.8 43.5 | Chef Grual
turnin Dusky Crab Cakes | Duskwood 73.8 43.5 | Chef Grual
accept Return to Jitters | Duskwood 73.8 43.5 | Chef Grual
turnin Supplies from Darkshire | Duskwood 75.8 45.3 | Madame Eva
accept Ghost Hair Thread | Duskwood 75.8 45.3 | Madame Eva
accept The Totem of Infliction | Duskwood 75.8 45.3 | Madame Eva
accept Look to the Stars #174 | Duskwood 79.8 48.0 | Viktori Prism'Antras
turnin Ghost Hair Thread | Duskwood 82.0 59.1 | Blind Mary
accept Return the Comb | Duskwood 82.0 59.1 | Blind Mary
do The Totem of Infliction | Duskwood 86.3 50.3
turnin The Totem of Infliction | Duskwood 75.8 45.3 | Madame Eva
turnin Return the Comb | Duskwood 75.8 45.3 | Madame Eva
accept Deliver the Thread | Duskwood 75.8 45.3 | Madame Eva
accept The Legend of Stalvan #66 | Duskwood 75.8 45.3 | Madame Eva
turnin The Legend of Stalvan #66 | Duskwood 72.5 46.9 | Clerk Daltry
accept The Legend of Stalvan #67 | Duskwood 72.5 46.9 | Clerk Daltry
accept Crime and Punishment | Duskwood 71.9 47.8 | Councilman Millstipe
turnin Deliver the Thread | Duskwood 28.1 31.5 | Abercrombie
accept Zombie Juice | Duskwood 28.1 31.5 | Abercrombie
turnin Sven's Camp | Duskwood 7.8 34.1 | Sven Yorgen
accept The Shadowy Figure | Duskwood 7.8 34.1 | Sven Yorgen
accept A Taste of Darkness | Duskwood 4.4 28.3 | Ada Gelhardt
turnin A Taste of Darkness | Duskwood 4.4 28.3 | Ada Gelhardt
do Look to the Stars #174 | Westfall 30.6 27.3
turnin The Legend of Stalvan #67 | Westfall 41.5 66.7 | Old Footlocker
turnin Messenger to Darkshire #146 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
accept Worgen in the Woods #173 | Duskwood 75.8 47.6 | Calor
turnin The Shadowy Figure | Duskwood 75.8 45.3 | Madame Eva
accept The Shadowy Search Continues | Duskwood 75.8 45.3 | Madame Eva
turnin Zombie Juice | Duskwood 73.8 44.5 | Tavernkeep Smitts
accept Gather Rot Blossoms | Duskwood 73.8 44.5 | Tavernkeep Smitts
do Worgen in the Woods #173 | Duskwood 63.4 44.2
turnin The Shadowy Search Continues | Duskwood 72.5 46.9 | Clerk Daltry
accept Inquire at the Inn | Duskwood 72.5 46.9 | Clerk Daltry
accept The Night Watch #58 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
do Gather Rot Blossoms | Duskwood 80.6 59.4
turnin Worgen in the Woods #173 | Duskwood 75.8 47.6 | Calor
accept Worgen in the Woods #221 | Duskwood 75.8 47.6 | Calor
do Worgen in the Woods #221 | Duskwood 66.3 44.8
turnin Inquire at the Inn | Duskwood 73.8 44.5 | Tavernkeep Smitts
turnin Gather Rot Blossoms | Duskwood 73.8 44.5 | Tavernkeep Smitts
accept Juice Delivery | Duskwood 73.8 44.5 | Tavernkeep Smitts
accept Finding the Shadowy Figure | Duskwood 73.8 44.5 | Tavernkeep Smitts
turnin Worgen in the Woods #221 | Duskwood 75.8 47.6 | Calor
accept Worgen in the Woods #222 | Duskwood 75.8 47.6 | Calor
turnin Look to the Stars #174 | Duskwood 79.8 48.0 | Viktori Prism'Antras
accept Look to the Stars #175 | Duskwood 79.8 48.0 | Viktori Prism'Antras
turnin Look to the Stars #175 | Duskwood 82.0 59.1 | Blind Mary
accept Look to the Stars #177 | Duskwood 82.0 59.1 | Blind Mary
do Look to the Stars #177 | Duskwood 80.9 72.0
do Worgen in the Woods #222 | Duskwood 72.3 70.2
turnin Juice Delivery | Duskwood 28.1 31.5 | Abercrombie
accept Ghoulish Effigy | Duskwood 28.1 31.5 | Abercrombie
do Ghoulish Effigy | Duskwood 24.8 34.7
turnin Ghoulish Effigy | Duskwood 28.1 31.5 | Abercrombie
accept Ogre Thieves | Duskwood 28.1 31.5 | Abercrombie
turnin Raven Hill | Duskwood 18.4 56.4 | Jitters
turnin Return to Jitters | Duskwood 18.4 56.4 | Jitters
turnin Finding the Shadowy Figure | Duskwood 18.4 56.4 | Jitters
accept Return to Sven | Duskwood 18.4 56.4 | Jitters
do Ogre Thieves | Duskwood 33.4 76.4
turnin Ogre Thieves | Duskwood 28.1 31.5 | Abercrombie
accept Note to the Mayor | Duskwood 28.1 31.5 | Abercrombie
turnin Note to the Mayor | Duskwood 71.9 46.4 | Lord Ello Ebonlocke
accept The Carevin Family | Duskwood 72.5 46.9 | Clerk Daltry
accept Translate Abercrombie's Note | Duskwood 71.9 46.4 | Lord Ello Ebonlocke
turnin Translate Abercrombie's Note | Duskwood 72.6 47.6 | Sirra Von'Indi
accept Wait for Sirra to Finish | Duskwood 72.6 47.6 | Sirra Von'Indi
turnin Wait for Sirra to Finish | Duskwood 72.6 47.6 | Sirra Von'Indi
accept Translation to Ello | Duskwood 72.6 47.6 | Sirra Von'Indi
turnin Translation to Ello | Duskwood 71.9 46.4 | Lord Ello Ebonlocke
accept Bride of the Embalmer | Duskwood 71.9 46.4 | Lord Ello Ebonlocke
turnin Worgen in the Woods #222 | Duskwood 75.8 47.6 | Calor
accept Worgen in the Woods #223 | Duskwood 75.8 47.6 | Calor
turnin Worgen in the Woods #223 | Duskwood 75.3 49.0 | Jonathan Carevin
turnin The Carevin Family | Duskwood 75.3 49.0 | Jonathan Carevin
accept The Scythe of Elune | Duskwood 75.3 49.0 | Jonathan Carevin
accept The Missing Diplomat #1244 | Duskwood 74.8 44.2 | Watcher Backus
do Bride of the Embalmer | Duskwood 28.8 30.9
do The Night Watch #58 | Duskwood 24.4 34.8
accept The Weathered Grave | Duskwood 17.7 29.1 | A Weathered Grave
accept Morbent Fel | Duskwood 7.8 34.1 | Sven Yorgen
turnin Return to Sven | Duskwood 7.8 34.1 | Sven Yorgen
accept Proving Your Worth | Duskwood 7.8 34.1 | Sven Yorgen
do Proving Your Worth | Duskwood 13.5 33.4
do Morbent Fel | Duskwood 16.9 33.4
turnin Morbent Fel | Duskwood 7.8 34.1 | Sven Yorgen
turnin Proving Your Worth | Duskwood 7.8 34.1 | Sven Yorgen
accept Seeking Wisdom | Duskwood 7.8 34.1 | Sven Yorgen
do The Missing Diplomat #1244 | Duskwood 23.9 72.1
turnin Bride of the Embalmer | Duskwood 71.9 46.4 | Lord Ello Ebonlocke
turnin The Night Watch #58 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
accept The Legend of Stalvan #69 | Duskwood 72.5 46.9 | Clerk Daltry
turnin The Weathered Grave | Duskwood 72.6 47.6 | Sirra Von'Indi
accept Morgan Ladimore | Duskwood 72.6 47.6 | Sirra Von'Indi
turnin Morgan Ladimore | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
accept Mor'Ladim | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
turnin The Missing Diplomat #1244 | Duskwood 74.8 44.2 | Watcher Backus
accept The Missing Diplomat #1245 | Duskwood 74.8 44.2 | Watcher Backus
turnin Look to the Stars #177 | Duskwood 79.8 48.0 | Viktori Prism'Antras
accept Look to the Stars #181 | Duskwood 79.8 48.0 | Viktori Prism'Antras
do Seasoned Wolf Kabobs | Duskwood 66.0 32.8
turnin The Legend of Stalvan #69 | Elwynn Forest 43.8 65.8 | Innkeeper Farley
turnin Seeking Wisdom | Stormwind City 49.9 46.0 | Bishop Farthing
do Crime and Punishment | Stormwind City 52.4 70.0
turnin The Missing Diplomat #1245 | Stormwind City 66.0 74.1 | Elling Trias
do Mor'Ladim | Duskwood 16.7 37.4
do Look to the Stars #181 | Duskwood 35.0 80.0
do The Scythe of Elune | Duskwood 73.5 79.1
turnin The Scythe of Elune | Duskwood 75.3 49.0 | Jonathan Carevin
accept Answered Questions | Duskwood 75.3 49.0 | Jonathan Carevin
turnin Look to the Stars #181 | Duskwood 79.8 48.0 | Viktori Prism'Antras
accept The Legend of Stalvan #79 | Duskwood 73.8 44.5 | Tavernkeep Smitts
turnin Mor'Ladim | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
accept The Daughter Who Lived | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
turnin The Legend of Stalvan #79 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
accept The Legend of Stalvan #80 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
turnin The Daughter Who Lived | Duskwood 74.0 47.8 | Watcher Ladimore
accept A Daughter's Love | Duskwood 74.0 47.8 | Watcher Ladimore
turnin The Legend of Stalvan #80 | Duskwood 72.5 46.9 | Clerk Daltry
accept The Legend of Stalvan #97 | Duskwood 72.5 46.9 | Clerk Daltry
turnin The Legend of Stalvan #97 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
accept The Legend of Stalvan #98 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
turnin Seasoned Wolf Kabobs | Duskwood 73.8 43.5 | Chef Grual
do The Legend of Stalvan #98 | Duskwood 77.4 36.2
turnin The Legend of Stalvan #98 | Duskwood 75.8 45.3 | Madame Eva
accept Supplies for Nethergarde | Duskwood 75.8 46.2 | Watchmaster Sorigal
turnin Crime and Punishment | Duskwood 71.9 47.8 | Councilman Millstipe
turnin A Daughter's Love | Duskwood 17.7 29.1 | A Weathered Grave
# From here on it's outside Duskwood: do these on your way out.
turnin Supplies for Nethergarde | Blasted Lands 66.5 21.4 | Quartermaster Lungertz
turnin Answered Questions | Darnassus 61.8 39.2 | Thyn'tel Bladeweaver
]==] },
{ name = "Loch Modan 11-38 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Loch Modan (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Rat Catching | Loch Modan 32.6 49.7 | Mountaineer Kadrell
accept Mountaineer Stormpike's Task | Loch Modan 32.6 49.7 | Mountaineer Kadrell
accept Thelsamar Blood Sausages | Loch Modan 34.8 49.3 | Vidra Hearthstove
do Thelsamar Blood Sausages | Loch Modan 29.6 46.8
turnin Mountaineer Stormpike's Task | Loch Modan 24.8 18.4 | Mountaineer Stormpike
accept Stormpike's Order | Loch Modan 24.8 18.4 | Mountaineer Stormpike
accept Filthy Paws | Loch Modan 24.8 18.4 | Mountaineer Stormpike
do Rat Catching | Loch Modan 35.6 24.7
do Filthy Paws | Loch Modan 35.3 24.4
turnin Filthy Paws | Loch Modan 24.8 18.4 | Mountaineer Stormpike
turnin Rat Catching | Loch Modan 32.6 49.7 | Mountaineer Kadrell
turnin Thelsamar Blood Sausages | Loch Modan 34.8 49.3 | Vidra Hearthstove
accept Honor Students | Loch Modan 37.0 47.8 | Brock Stoneseeker
accept Resupplying the Excavation | Loch Modan 37.2 47.4 | Jern Hornhelm
do Resupplying the Excavation | Loch Modan 52.2 69.4
turnin Resupplying the Excavation | Loch Modan 52.2 69.3 | Huldar
accept After the Ambush | Loch Modan 52.2 69.3 | Huldar
turnin After the Ambush | Loch Modan 52.2 69.4 | Miran
accept Protecting the Shipment | Loch Modan 52.2 69.4 | Miran
do Protecting the Shipment | Loch Modan 65.1 65.8
accept Excavation Progress Report | Loch Modan 65.9 65.6 | Prospector Ironband
turnin Protecting the Shipment | Loch Modan 65.9 65.6 | Prospector Ironband
accept Crocolisk Hunting | Loch Modan 81.8 61.7 | Marek Ironheart
accept A Hunter's Boast | Loch Modan 83.5 65.5 | Daryl the Youngling
do A Hunter's Boast | Loch Modan 77.1 58.3
turnin A Hunter's Boast | Loch Modan 83.5 65.5 | Daryl the Youngling
accept A Hunter's Challenge | Loch Modan 83.5 65.5 | Daryl the Youngling
do A Hunter's Challenge | Loch Modan 77.3 47.1
do Crocolisk Hunting | Loch Modan 62.4 51.5
turnin A Hunter's Challenge | Loch Modan 83.5 65.5 | Daryl the Youngling
turnin Crocolisk Hunting | Loch Modan 81.8 61.7 | Marek Ironheart
accept Twisting the Knife | Loch Modan 81.8 61.7 | Marek Ironheart
accept Bingles' Missing Supplies | Loch Modan 63.6 47.9 | Bingles Blastenheimer
do Twisting the Knife | Loch Modan 64.0 49.2
do Bingles' Missing Supplies | Loch Modan 54.2 26.6
turnin Honor Students | Loch Modan 33.9 51.0 | Thorgrum Borrelson
accept Ride to Ironforge | Loch Modan 33.9 51.0 | Thorgrum Borrelson
accept In Defense of the King's Lands #224 | Loch Modan 22.1 73.1 | Mountaineer Cobbleflint
accept The Trogg Threat | Loch Modan 23.2 73.7 | Captain Rugelfuss
do In Defense of the King's Lands #224 | Loch Modan 29.6 72.9
do The Trogg Threat | Loch Modan 33.7 71.8
turnin In Defense of the King's Lands #224 | Loch Modan 22.1 73.1 | Mountaineer Cobbleflint
turnin The Trogg Threat | Loch Modan 23.2 73.7 | Captain Rugelfuss
accept In Defense of the King's Lands #237 | Loch Modan 23.5 76.4 | Mountaineer Gravelgaw
do In Defense of the King's Lands #237 | Loch Modan 28.5 83.7
turnin In Defense of the King's Lands #237 | Loch Modan 23.5 76.4 | Mountaineer Gravelgaw
accept In Defense of the King's Lands #263 | Loch Modan 23.5 74.5 | Mountaineer Wallbang
do In Defense of the King's Lands #263 | Loch Modan 35.8 92.1
turnin In Defense of the King's Lands #263 | Loch Modan 23.5 74.5 | Mountaineer Wallbang
accept In Defense of the King's Lands #217 | Loch Modan 23.2 73.7 | Captain Rugelfuss
do In Defense of the King's Lands #217 | Loch Modan 34.6 90.6
accept Banner of the Fallen | Loch Modan 31.8 86.3 | Mountaineer Ylva
do Banner of the Fallen | Loch Modan 30.2 84.4
turnin Banner of the Fallen | Loch Modan 23.2 73.7 | Captain Rugelfuss
turnin In Defense of the King's Lands #217 | Loch Modan 23.2 73.7 | Captain Rugelfuss
accept Call of Fire #94467 | Loch Modan 32.2 66.0 | Braldir Ashmantle
do Call of Fire #94467 | Loch Modan 32.0 64.4
turnin Call of Fire #94467 | Loch Modan 31.8 64.5 | Brazier of the Dormant Flame
turnin Excavation Progress Report | Loch Modan 37.2 47.4 | Jern Hornhelm
accept Report to Ironforge | Loch Modan 37.2 47.4 | Jern Hornhelm
accept Ironband's Excavation | Loch Modan 37.2 47.4 | Jern Hornhelm
accept Gathering Idols | Loch Modan 64.9 66.7 | Magmar Fellhew
turnin Twisting the Knife | Loch Modan 81.8 61.7 | Marek Ironheart
do Gathering Idols | Loch Modan 70.9 66.0
turnin Gathering Idols | Loch Modan 64.9 66.7 | Magmar Fellhew
turnin Ironband's Excavation | Loch Modan 64.9 66.7 | Magmar Fellhew
turnin Bingles' Missing Supplies | Loch Modan 63.6 47.9 | Bingles Blastenheimer
accept Silver of the Waves | Loch Modan 45.7 43.3 | Discarded Fishing Toolbox
turnin Silver of the Waves | Loch Modan 40.3 39.3 | Khara Deepwater
accept A Dark Threat Looms #250 | Loch Modan 46.0 13.6 | Chief Engineer Hinderweir VII
accept Eagle's Fist | Loch Modan 49.4 12.9 | Carved Figurine
turnin A Dark Threat Looms #250 | Loch Modan 56.0 13.2 | Suspicious Barrel
accept A Dark Threat Looms #199 | Loch Modan 56.0 13.2 | Suspicious Barrel
turnin A Dark Threat Looms #199 | Loch Modan 46.0 13.6 | Chief Engineer Hinderweir VII
accept A Dark Threat Looms #161 | Loch Modan 46.0 13.6 | Chief Engineer Hinderweir VII
turnin A Dark Threat Looms #161 | Wetlands 50.0 18.2 | Ashlan Stonesmirk
turnin Ride to Ironforge | Ironforge 51.5 26.3 | Golnir Bouldertoe
turnin Report to Ironforge | Ironforge 74.6 11.7 | Prospector Stormpike
turnin Stormpike's Order | Stormwind City 64.6 37.2 | Furen Longbeard
accept Report to Mountaineer Rockgar | Loch Modan 32.6 49.7 | Mountaineer Kadrell
accept Mercenaries | Loch Modan 34.6 44.5 | Magistrate Bluntnose
accept Call of Water #94495 | Loch Modan 41.8 19.0 | Norric Lochthane
accept A Dark Threat Looms #278 | Loch Modan 46.0 13.6 | Chief Engineer Hinderweir VII
accept The Algaz Gauntlet | Loch Modan 25.4 10.4 | Mountaineer Rockgar
turnin Report to Mountaineer Rockgar | Loch Modan 25.4 10.4 | Mountaineer Rockgar
accept Stonegear's Search | Loch Modan 32.6 49.7 | Mountaineer Kadrell
turnin Call of Water #94495 | Wetlands 65.8 76.5 | Hervdana Saegrund
do The Algaz Gauntlet | Wetlands 47.9 75.9
turnin The Algaz Gauntlet | Wetlands 10.1 56.9 | Valstag Ironjaw
turnin Stonegear's Search | Dun Morogh 49.6 48.6 | Pilot Stonegear
turnin Eagle's Fist | Arathi Highlands 22.5 24.1 | Messenger Bag
accept Vyrin's Revenge #271 | Loch Modan 81.7 64.1 | Vyrin Swiftwind
accept Agmond's Fate | Loch Modan 65.9 65.6 | Prospector Ironband
accept Find Agmond | Loch Modan 65.9 65.6 | Prospector Ironband
turnin Find Agmond | Badlands 50.9 62.4 | Battered Dwarven Skeleton
do Vyrin's Revenge #271 | Loch Modan 37.9 63.4
accept Badlands Reagent Run #2500 | Loch Modan 37.1 49.4 | Ghak Healtouch
accept WANTED: Chok'sul | Loch Modan 37.3 46.5 | WANTED
do A Dark Threat Looms #278 | Loch Modan 36.6 30.8
do Mercenaries | Loch Modan 63.6 21.4
accept Call of Water #94502 | Loch Modan 41.8 19.0 | Norric Lochthane
turnin A Dark Threat Looms #278 | Loch Modan 46.0 13.6 | Chief Engineer Hinderweir VII
accept A Dark Threat Looms #280 | Loch Modan 46.0 13.6 | Chief Engineer Hinderweir VII
turnin A Dark Threat Looms #280 | Loch Modan 50.6 14.3 | Explosive Charge
accept A Dark Threat Looms #283 | Loch Modan 50.6 14.3 | Explosive Charge
turnin A Dark Threat Looms #283 | Loch Modan 46.0 13.6 | Chief Engineer Hinderweir VII
do WANTED: Chok'sul | Loch Modan 79.6 14.7
turnin Vyrin's Revenge #271 | Loch Modan 83.5 65.5 | Daryl the Youngling
accept Vyrin's Revenge #531 | Loch Modan 83.5 65.5 | Daryl the Youngling
turnin Vyrin's Revenge #531 | Loch Modan 81.7 64.1 | Vyrin Swiftwind
do Call of Water #94502 | Silverpine Forest 38.8 44.3
turnin Call of Water #94502 | Westfall 45.6 59.9 | Forgotten Shrine
do Badlands Reagent Run #2500 | Badlands 16.0 58.7
do Agmond's Fate | Badlands 34.1 21.5
turnin WANTED: Chok'sul | Loch Modan 34.6 44.5 | Magistrate Bluntnose
turnin Mercenaries | Loch Modan 34.6 44.5 | Magistrate Bluntnose
turnin Badlands Reagent Run #2500 | Loch Modan 37.1 49.4 | Ghak Healtouch
turnin Agmond's Fate | Loch Modan 65.9 65.6 | Prospector Ironband
accept Uldaman Reagent Run #17 | Loch Modan 37.1 49.4 | Ghak Healtouch
do Uldaman Reagent Run #17 | Loch Modan 37.2 85.6
turnin Uldaman Reagent Run #17 | Loch Modan 37.1 49.4 | Ghak Healtouch
accept Badlands Reagent Run II #2501 | Loch Modan 37.1 49.4 | Ghak Healtouch
do Badlands Reagent Run II #2501 | Badlands 80.3 50.0
turnin Badlands Reagent Run II #2501 | Loch Modan 37.1 49.4 | Ghak Healtouch
accept Proof of Deed | Loch Modan 18.2 84.0 | Mountaineer Pebblebitty
# From here on it's outside Loch Modan: do these on your way out.
turnin Proof of Deed | Ironforge 71.5 15.7 | Curator Thorius
]==] },
{ name = "Redridge Mountains 14-54 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Redridge Mountains (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept A Free Lunch | Redridge Mountains 21.5 44.3 | Darcy
accept Dry Times | Redridge Mountains 21.4 44.0 | Barkeep Daniels
turnin A Free Lunch | Redridge Mountains 10.4 71.3 | Guard Parker
accept Visit the Herbalist | Redridge Mountains 10.4 71.3 | Guard Parker
accept Encroaching Gnolls | Redridge Mountains 10.4 71.3 | Guard Parker
turnin Encroaching Gnolls | Redridge Mountains 25.6 60.0 | Deputy Feldon
accept Assessing the Threat | Redridge Mountains 25.6 60.0 | Deputy Feldon
accept Show of Force | Redridge Mountains 25.6 60.0 | Deputy Feldon
do Show of Force | Redridge Mountains 23.8 81.2
do Assessing the Threat | Redridge Mountains 26.0 84.0
turnin Show of Force | Redridge Mountains 25.6 60.0 | Deputy Feldon
turnin Assessing the Threat | Redridge Mountains 25.6 60.0 | Deputy Feldon
accept Elmore's Task | Redridge Mountains 25.9 47.3 | Verner Osgood
accept The Price of Shoes | Redridge Mountains 25.9 47.3 | Verner Osgood
accept Underbelly Scales | Redridge Mountains 25.9 47.3 | Verner Osgood
accept The Defias Brotherhood #132 | Redridge Mountains 21.4 45.4 | Wiley the Black
turnin Visit the Herbalist | Redridge Mountains 16.8 46.3 | Martie Jainrose
accept Delivering Daffodils | Redridge Mountains 16.8 46.3 | Martie Jainrose
turnin Delivering Daffodils | Redridge Mountains 21.5 44.3 | Darcy
accept Hilary's Necklace | Redridge Mountains 24.2 53.6 | Shawn
do Hilary's Necklace | Redridge Mountains 25.7 54.3
turnin Hilary's Necklace | Redridge Mountains 24.2 53.6 | Hilary
do Underbelly Scales | Redridge Mountains 29.4 66.2
turnin Underbelly Scales | Redridge Mountains 25.9 47.3 | Verner Osgood
accept The Lost Tools | Redridge Mountains 27.0 48.6 | Foreman Oslow
accept A Baying of Gnolls | Redridge Mountains 25.9 47.3 | Verner Osgood
accept Redridge Goulash | Redridge Mountains 17.6 43.8 | Chef Breanna
do A Baying of Gnolls | Redridge Mountains 16.1 36.4
do Redridge Goulash | Redridge Mountains 13.4 43.6
do The Lost Tools | Redridge Mountains 36.4 54.7
turnin A Baying of Gnolls | Redridge Mountains 25.9 47.3 | Verner Osgood
turnin The Lost Tools | Redridge Mountains 27.0 48.6 | Foreman Oslow
accept The Everstill Bridge | Redridge Mountains 27.0 48.6 | Foreman Oslow
do The Everstill Bridge | Redridge Mountains 16.1 36.4
turnin Redridge Goulash | Redridge Mountains 17.6 43.8 | Chef Breanna
turnin The Everstill Bridge | Redridge Mountains 27.0 48.6 | Foreman Oslow
accept Alther's Mill #98386 | Redridge Mountains 27.0 48.6 | Foreman Oslow
do Alther's Mill #98386 | Redridge Mountains 47.8 41.4
turnin Alther's Mill #98386 | Redridge Mountains 27.0 48.6 | Foreman Oslow
accept Selling Fish | Redridge Mountains 22.6 47.4 | Dockmaster Baren
accept Alther's Mill #2282 | Redridge Mountains 23.0 52.0 | Lucius
do Selling Fish | Redridge Mountains 33.6 56.3
turnin Selling Fish | Redridge Mountains 22.6 47.4 | Dockmaster Baren
accept Messenger to Stormwind #120 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
accept Messenger to Westfall #143 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
accept Messenger to Darkshire #145 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
accept Solomon's Law | Redridge Mountains 24.6 44.3 | Bailiff Conacher
accept Blackrock Blockade | Redridge Mountains 28.4 49.0 | Marshal Marris
accept Blackrock Menace | Redridge Mountains 28.4 49.0 | Marshal Marris
do Blackrock Menace | Redridge Mountains 24.2 12.0
do Solomon's Law | Redridge Mountains 67.9 58.4
do Blackrock Blockade | Redridge Mountains 73.4 68.6
turnin Blackrock Menace | Redridge Mountains 28.4 49.0 | Marshal Marris
turnin Blackrock Blockade | Redridge Mountains 28.4 49.0 | Marshal Marris
turnin Solomon's Law | Redridge Mountains 24.6 44.3 | Bailiff Conacher
accept An Unwelcome Guest | Redridge Mountains 16.8 46.3 | Martie Jainrose
do An Unwelcome Guest | Redridge Mountains 10.6 49.3
turnin An Unwelcome Guest | Redridge Mountains 16.8 46.3 | Martie Jainrose
accept Murloc Poachers | Redridge Mountains 22.6 47.4 | Dockmaster Baren
accept WANTED: Lieutenant Fangore | Redridge Mountains 21.7 46.4 | Wanted: Lieutenant Fangore
accept Rethban Ore | Redridge Mountains 27.0 48.6 | Foreman Oslow
accept Howling in the Hills | Redridge Mountains 25.9 47.3 | Verner Osgood
accept Blackrock Bounty | Redridge Mountains 26.4 57.8 | Guard Howe
do Murloc Poachers | Redridge Mountains 35.0 48.2
accept Missing In Action | Redridge Mountains 23.3 12.6 | Corporal Keeshan
do Blackrock Bounty | Redridge Mountains 24.2 12.0
do Howling in the Hills | Redridge Mountains 22.6 21.4
do Rethban Ore | Redridge Mountains 16.8 20.2
accept The Rethban Gauntlet | Redridge Mountains 21.5 44.7 | Yorus Barleybrew
turnin Murloc Poachers | Redridge Mountains 22.6 47.4 | Dockmaster Baren
turnin Howling in the Hills | Redridge Mountains 25.9 47.3 | Verner Osgood
do Missing In Action | Redridge Mountains 28.3 48.7
accept Tharil'zun | Redridge Mountains 28.4 49.0 | Marshal Marris
accept Shadow Magic | Redridge Mountains 28.4 49.0 | Marshal Marris
turnin Missing In Action | Redridge Mountains 28.4 49.0 | Marshal Marris
turnin Blackrock Bounty | Redridge Mountains 26.4 57.8 | Guard Howe
do Alther's Mill #2282 | Redridge Mountains 47.0 44.7
do WANTED: Lieutenant Fangore | Redridge Mountains 75.1 37.1
accept Looking Further | Redridge Mountains 79.4 46.8 | Old Lion Statue
do Tharil'zun | Redridge Mountains 64.4 59.4
do Shadow Magic | Redridge Mountains 63.5 56.4
turnin Looking Further | Redridge Mountains 58.2 49.8 | An Empty Jar
turnin The Price of Shoes | Elwynn Forest 41.7 65.5 | Smith Argus
turnin Rethban Ore | Elwynn Forest 49.6 40.4 | Brother Paxton
turnin Messenger to Stormwind #120 | Stormwind City 69.2 82.7 | General Marcus Jonathan
turnin Elmore's Task | Stormwind City 59.7 33.8 | Grimand Elmore
turnin Messenger to Westfall #143 | Westfall 56.3 47.5 | Gryan Stoutmantle
turnin The Defias Brotherhood #132 | Westfall 56.3 47.5 | Gryan Stoutmantle
do Dry Times | Westfall 44.6 80.2
turnin Messenger to Darkshire #145 | Duskwood 71.9 46.4 | Lord Ello Ebonlocke
do The Rethban Gauntlet | Redridge Mountains 14.0 24.7
turnin Dry Times | Redridge Mountains 21.4 44.0 | Barkeep Daniels
turnin The Rethban Gauntlet | Redridge Mountains 21.5 44.7 | Yorus Barleybrew
accept The Shieldsmith | Redridge Mountains 21.5 44.7 | Yorus Barleybrew
accept What Comes Around... | Redridge Mountains 21.2 46.6 | Guard Berton
turnin WANTED: Lieutenant Fangore | Redridge Mountains 24.9 44.4 | Magistrate Solomon
accept The True Masters #4184 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
accept WANTED: Gath'Ilzogg | Redridge Mountains 24.5 46.2 | Wanted: Gath'Ilzogg
accept WANTED: Incinerator Gar'im | Redridge Mountains 24.3 46.2 | Wanted: Incinerator Gar'im
turnin Alther's Mill #2282 | Redridge Mountains 23.0 52.0 | Lucius
do What Comes Around... | Stormwind City 52.4 70.0
turnin The Shieldsmith | Stormwind City 64.6 37.2 | Furen Longbeard
turnin The True Masters #4184 | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
do WANTED: Incinerator Gar'im | Redridge Mountains 72.8 86.3
do WANTED: Gath'Ilzogg | Redridge Mountains 64.5 55.8
turnin Tharil'zun | Redridge Mountains 28.4 49.0 | Marshal Marris
turnin Shadow Magic | Redridge Mountains 28.4 49.0 | Marshal Marris
accept Songblade Search | Redridge Mountains 25.8 46.4 | Dorin Songblade
turnin WANTED: Gath'Ilzogg | Redridge Mountains 24.9 44.4 | Magistrate Solomon
turnin WANTED: Incinerator Gar'im | Redridge Mountains 24.9 44.4 | Magistrate Solomon
accept The True Masters #4223 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
turnin What Comes Around... | Redridge Mountains 21.2 46.6 | Guard Berton
turnin Songblade Search | Wetlands 47.8 56.2 | Daewyn Songblade
turnin The True Masters #4223 | Burning Steppes 84.7 69.0 | Marshal Maxwell
accept Rotgath Stonebeard | Redridge Mountains 10.3 71.0 | Elaine Compton
turnin Rotgath Stonebeard | Ironforge 52.4 42.6 | Rotgath Stonebeard
accept You're Hired! #100360 | Redridge Mountains 9.7 70.9 | Marcy Baker
do You're Hired! #100360 | Redridge Mountains 9.7 70.9
turnin You're Hired! #100360 | Redridge Mountains 9.7 70.9 | Marcy Baker
accept Special Deliveries #100362 | Redridge Mountains 9.7 70.9 | Marcy Baker
do Special Deliveries #100362 | Redridge Mountains 9.7 70.9
turnin Special Deliveries #100362 | Redridge Mountains 9.7 70.9 | Marcy Baker
]==] },
{ name = "Stranglethorn Vale 31-50 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Stranglethorn Vale (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Caravan Road | Stranglethorn Vale 27.4 74.1 | Caravaneer Ruzzgot
accept Goblin Sponsorship #1181 | Stranglethorn Vale 26.4 73.6 | Wharfmaster Lozgil
accept Components for the Enchanted Gold Bloodrobe #4782 | Stranglethorn Vale 28.7 76.9 | Xizk Goodstitch
accept Supply and Demand | Stranglethorn Vale 28.3 77.6 | Drizzlik
accept Investigate the Camp | Stranglethorn Vale 27.0 77.2 | Krazek
accept Supplies to Private Thorsen | Stranglethorn Vale 27.0 77.2 | Krazek
accept Bloodscalp Ears | Stranglethorn Vale 27.0 77.1 | Kebok
accept Singing Blue Shards | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
accept Dream Dust in the Swamp | Stranglethorn Vale 27.0 77.2 | Krazek
accept Hostile Takeover | Stranglethorn Vale 27.0 77.1 | Kebok
turnin Goblin Sponsorship #1181 | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
accept Goblin Sponsorship #1182 | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
do Singing Blue Shards | Stranglethorn Vale 39.1 50.4
accept Reduce, Reuse, Reconcile | Stranglethorn Vale 51.0 35.2 | Gnaz Blunderflame
do Hostile Takeover | Stranglethorn Vale 45.1 23.7
do Goblin Sponsorship #1182 | Stranglethorn Vale 43.3 20.3
do Reduce, Reuse, Reconcile | Stranglethorn Vale 42.2 18.3
do Supply and Demand | Stranglethorn Vale 41.2 14.1
turnin Supplies to Private Thorsen | Stranglethorn Vale 40.3 8.4 | Private Thorsen
accept Jungle Secrets | Stranglethorn Vale 40.3 8.4 | Private Thorsen
turnin Jungle Secrets | Stranglethorn Vale 38.0 3.0 | Lieutenant Doren
accept The Second Rebellion | Stranglethorn Vale 38.0 3.3 | Sergeant Yohwa
accept Bad Medicine | Stranglethorn Vale 38.0 3.3 | Sergeant Yohwa
accept Bookie Herod | Stranglethorn Vale 38.0 3.0 | Lieutenant Doren
accept Krazek's Cookery | Stranglethorn Vale 37.7 3.3 | Corporal Kaleb
accept Welcome to the Jungle | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
turnin Welcome to the Jungle | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Panther Mastery #190 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept Tiger Mastery #185 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
accept Raptor Mastery #194 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
do Investigate the Camp | Stranglethorn Vale 35.6 10.6
do Tiger Mastery #185 | Stranglethorn Vale 35.4 12.4
turnin Tiger Mastery #185 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
accept Tiger Mastery #186 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
do Tiger Mastery #186 | Stranglethorn Vale 36.2 13.2
do Panther Mastery #190 | Stranglethorn Vale 35.1 15.1
turnin Tiger Mastery #186 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
turnin Panther Mastery #190 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept Panther Mastery #191 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept Tiger Mastery #187 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
accept Anything of Value | Stranglethorn Vale 31.5 12.9 | Thoroughly Scavenged Supplies
do Panther Mastery #191 | Stranglethorn Vale 30.4 12.8
do Raptor Mastery #194 | Stranglethorn Vale 27.8 14.3
do Tiger Mastery #187 | Stranglethorn Vale 31.3 16.6
turnin Panther Mastery #191 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
turnin Raptor Mastery #194 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin Tiger Mastery #187 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
accept Raptor Mastery #195 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Tiger Mastery #188 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
accept Panther Mastery #192 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
turnin Bookie Herod | Stranglethorn Vale 43.7 9.4 | Bookie Herod's Records
accept The Hidden Key | Stranglethorn Vale 43.7 9.4 | Bookie Herod's Records
accept The Cook in the Cage | Stranglethorn Vale 44.3 7.9 | Wendel Mathers
do The Second Rebellion | Stranglethorn Vale 43.9 9.7
do Bad Medicine | Stranglethorn Vale 44.1 9.5
do The Cook in the Cage | Stranglethorn Vale 47.4 6.6
turnin The Hidden Key | Stranglethorn Vale 49.6 7.6 | Bookie Herod's Strongbox
accept The Spy Revealed! | Stranglethorn Vale 49.6 7.6 | Bookie Herod's Strongbox
turnin The Cook in the Cage | Stranglethorn Vale 44.3 7.9 | Wendel Mathers
accept Returning to Port | Stranglethorn Vale 44.3 7.9 | Wendel Mathers
turnin The Second Rebellion | Stranglethorn Vale 38.0 3.3 | Sergeant Yohwa
turnin Bad Medicine | Stranglethorn Vale 38.0 3.3 | Sergeant Yohwa
turnin The Spy Revealed! | Stranglethorn Vale 38.0 3.0 | Lieutenant Doren
accept Patrol Schedules | Stranglethorn Vale 38.0 3.0 | Lieutenant Doren
accept Kurzen's Mystery | Stranglethorn Vale 37.8 3.6 | Brother Nimetz
accept Special Forces | Stranglethorn Vale 38.0 3.3 | Sergeant Yohwa
turnin Patrol Schedules | Stranglethorn Vale 37.7 3.4 | Corporal Sethman
accept Report to Doren | Stranglethorn Vale 37.7 3.4 | Corporal Sethman
turnin Report to Doren | Stranglethorn Vale 38.0 3.0 | Lieutenant Doren
do Special Forces | Stranglethorn Vale 44.2 7.9
do Panther Mastery #192 | Stranglethorn Vale 48.7 20.8
do Bloodscalp Ears | Stranglethorn Vale 33.9 15.9
do Tiger Mastery #188 | Stranglethorn Vale 32.2 17.4
do Raptor Mastery #195 | Stranglethorn Vale 32.5 21.4
do Kurzen's Mystery | Stranglethorn Vale 29.5 19.1
accept Where's the Key? | Stranglethorn Vale 23.5 12.8 | Zimmix Sputterspark
do Where's the Key? | Stranglethorn Vale 23.3 12.0
turnin Where's the Key? | Stranglethorn Vale 23.5 12.8 | Zimmix Sputterspark
accept Zimmix's Great Escape | Stranglethorn Vale 23.5 12.8 | Zimmix Sputterspark
do Anything of Value | Stranglethorn Vale 25.8 9.4
do Zimmix's Great Escape | Stranglethorn Vale 26.8 11.4
turnin Tiger Mastery #188 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
turnin Raptor Mastery #195 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin Panther Mastery #192 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept Chapter I | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
accept Chapter II | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
accept Chapter III | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
turnin Special Forces | Stranglethorn Vale 38.0 3.0 | Lieutenant Doren
turnin Kurzen's Mystery | Stranglethorn Vale 37.8 3.6 | Brother Nimetz
accept Troll Witchery | Stranglethorn Vale 37.8 3.6 | Brother Nimetz
do Chapter I | Stranglethorn Vale 38.1 3.9
do Chapter III | Stranglethorn Vale 34.0 23.3
do Troll Witchery | Stranglethorn Vale 44.1 40.1
turnin Reduce, Reuse, Reconcile | Stranglethorn Vale 51.0 35.2 | Gnaz Blunderflame
do Chapter II | Stranglethorn Vale 37.2 30.8
turnin Singing Blue Shards | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
accept The Saltseer Captain | Stranglethorn Vale 27.0 77.2 | Krazek
accept Shady Saltseers | Stranglethorn Vale 27.0 77.2 | Krazek
turnin Hostile Takeover | Stranglethorn Vale 27.0 77.1 | Kebok
turnin Goblin Sponsorship #1182 | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
turnin Supply and Demand | Stranglethorn Vale 28.3 77.6 | Drizzlik
turnin Krazek's Cookery | Stranglethorn Vale 27.0 77.2 | Krazek
turnin Investigate the Camp | Stranglethorn Vale 27.0 77.2 | Krazek
turnin Bloodscalp Ears | Stranglethorn Vale 27.0 77.1 | Kebok
turnin Returning to Port | Stranglethorn Vale 27.7 76.7 | Captain Aransas
accept Some Assembly Required | Stranglethorn Vale 28.3 77.6 | Drizzlik
accept Favor for Krazek | Stranglethorn Vale 27.0 77.2 | Krazek
accept Goblin Sponsorship #1183 | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
accept The Haunted Isle | Stranglethorn Vale 27.0 77.2 | Krazek
accept "Pretty Boy" Duncan | Stranglethorn Vale 27.3 77.5 | Catelyn the Blade
accept Cherry for Your Thoughts? | Stranglethorn Vale 27.0 77.3 | Tokal
accept Sunken Treasure #670 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
accept Scaring Shaky | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept Venture Company Mining | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin The Haunted Isle | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
accept The Stone of the Tides | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
accept The Bloodsail Buccaneers #595 | Stranglethorn Vale 28.1 76.2 | First Mate Crazz
do Cherry for Your Thoughts? | Stranglethorn Vale 27.0 77.2
turnin Anything of Value | Stranglethorn Vale 26.4 73.6 | Wharfmaster Lozgil
turnin Zimmix's Great Escape | Stranglethorn Vale 26.4 73.6 | Wharfmaster Lozgil
accept Get the Goods | Stranglethorn Vale 27.4 74.1 | Caravaneer Ruzzgot
accept Twice Misplaced Trust | Stranglethorn Vale 26.4 73.6 | Wharfmaster Lozgil
do "Pretty Boy" Duncan | Stranglethorn Vale 27.4 69.4
turnin The Bloodsail Buccaneers #595 | Stranglethorn Vale 27.3 69.5 | Bloodsail Correspondence
accept The Bloodsail Buccaneers #597 | Stranglethorn Vale 27.3 69.5 | Bloodsail Correspondence
do Scaring Shaky | Stranglethorn Vale 31.2 67.9
do Get the Goods | Stranglethorn Vale 29.8 71.0
turnin Get the Goods | Stranglethorn Vale 27.4 74.1 | Caravaneer Ruzzgot
accept We've Been Robbed! | Stranglethorn Vale 27.4 74.1 | Caravaneer Ruzzgot
turnin Scaring Shaky | Stranglethorn Vale 26.9 73.6 | "Shaky" Phillipe
accept Return to MacKinley | Stranglethorn Vale 26.9 73.6 | "Shaky" Phillipe
turnin "Pretty Boy" Duncan | Stranglethorn Vale 27.3 77.5 | Catelyn the Blade
accept The Curse of the Tides | Stranglethorn Vale 27.3 77.5 | Catelyn the Blade
turnin The Bloodsail Buccaneers #597 | Stranglethorn Vale 28.1 76.2 | First Mate Crazz
turnin Return to MacKinley | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept The Bloodsail Buccaneers #599 | Stranglethorn Vale 28.1 76.2 | First Mate Crazz
accept Up to Snuff | Stranglethorn Vale 26.9 77.4 | Deeg
turnin The Bloodsail Buccaneers #599 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
accept Keep An Eye Out | Stranglethorn Vale 28.6 75.9 | Dizzy One-Eye
do Keep An Eye Out | Stranglethorn Vale 29.9 81.2
do Up to Snuff | Stranglethorn Vale 29.9 81.2
turnin Keep An Eye Out | Stranglethorn Vale 28.6 75.9 | Dizzy One-Eye
accept Voodoo Dues | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
turnin Cherry for Your Thoughts? | Stranglethorn Vale 27.0 77.3 | Tokal
accept No Honor Among Thieves | Stranglethorn Vale 27.0 77.3 | Tokal
turnin Up to Snuff | Stranglethorn Vale 26.9 77.4 | Deeg
accept Skullsplitter Tusks | Stranglethorn Vale 27.0 77.1 | Kebok
do Voodoo Dues | Stranglethorn Vale 40.0 58.2
do Venture Company Mining | Stranglethorn Vale 42.2 46.2
do Skullsplitter Tusks | Stranglethorn Vale 44.2 44.8
do Some Assembly Required | Stranglethorn Vale 39.2 31.9
turnin We've Been Robbed! | Stranglethorn Vale 42.8 18.5 | Venture Co. Ledger
accept The Big Payback | Stranglethorn Vale 42.8 18.5 | Venture Co. Ledger
do The Big Payback | Stranglethorn Vale 43.4 20.4
turnin Troll Witchery | Stranglethorn Vale 37.8 3.6 | Brother Nimetz
accept Colonel Kurzen | Stranglethorn Vale 38.0 3.0 | Lieutenant Doren
accept Lost Shipping Crate #93443 | Stranglethorn Vale 38.0 3.0 | Lost Shipping Crate
accept An Acquaintance in Southshore | Stranglethorn Vale 37.8 3.6 | Brother Nimetz
turnin Chapter I | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
turnin Chapter III | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
turnin Chapter II | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
accept Chapter IV | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
accept Panther Mastery #193 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept Terror of the Desert Skies #78830 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Raptor Mastery #196 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
do The Curse of the Tides | Stranglethorn Vale 25.0 23.6
do The Stone of the Tides | Stranglethorn Vale 20.8 23.2
do Raptor Mastery #196 | Stranglethorn Vale 33.0 36.5
do Chapter IV | Stranglethorn Vale 37.4 31.2
turnin Voodoo Dues | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept Cracking Maury's Foot | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
turnin Venture Company Mining | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin Skullsplitter Tusks | Stranglethorn Vale 27.0 77.1 | Kebok
turnin Some Assembly Required | Stranglethorn Vale 28.3 77.6 | Drizzlik
accept Excelsior | Stranglethorn Vale 28.3 77.6 | Drizzlik
turnin The Curse of the Tides | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
turnin The Stone of the Tides | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
accept Water Elementals | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
accept The Bloodsail Buccaneers #604 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
accept Tran'rek | Stranglethorn Vale 27.0 77.2 | Krazek
accept Zanzil's Secret | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
accept Stoley's Debt | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept Stranglethorn Fever #348 | Stranglethorn Vale 27.6 76.7 | Fin Fizracket
do The Bloodsail Buccaneers #604 | Stranglethorn Vale 29.6 80.8
turnin The Bloodsail Buccaneers #604 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
accept Akiris by the Bundle #617 | Stranglethorn Vale 26.8 76.4 | Privateer Bloads
turnin The Big Payback | Stranglethorn Vale 27.4 74.1 | Caravaneer Ruzzgot
accept All's Well That Ends Well | Stranglethorn Vale 27.4 74.1 | Caravaneer Ruzzgot
do Akiris by the Bundle #617 | Stranglethorn Vale 28.0 63.4
do Shady Saltseers | Stranglethorn Vale 21.2 27.8
do The Saltseer Captain | Stranglethorn Vale 21.2 27.8
do Water Elementals | Stranglethorn Vale 19.8 23.8
turnin Raptor Mastery #196 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Raptor Mastery #197 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin Chapter IV | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
do Excelsior | Stranglethorn Vale 33.4 32.5
do Raptor Mastery #197 | Stranglethorn Vale 31.5 41.2
do Zanzil's Secret | Stranglethorn Vale 39.6 58.3
do Stranglethorn Fever #348 | Stranglethorn Vale 35.0 60.9
accept The Mithril Order | Stranglethorn Vale 28.9 75.4 | McGavan
turnin Akiris by the Bundle #617 | Stranglethorn Vale 26.8 76.4 | Privateer Bloads
turnin Stranglethorn Fever #348 | Stranglethorn Vale 27.6 76.7 | Fin Fizracket
turnin Zanzil's Secret | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin The Saltseer Captain | Stranglethorn Vale 27.0 77.2 | Krazek
turnin Shady Saltseers | Stranglethorn Vale 27.0 77.2 | Krazek
accept Akiris by the Bundle #623 | Stranglethorn Vale 26.8 76.4 | Privateer Bloads
accept Zanzil's Mixture and a Fool's Stout | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
accept The Bloodsail Buccaneers #608 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
do The Bloodsail Buccaneers #608 | Stranglethorn Vale 29.3 88.3
turnin Excelsior | Stranglethorn Vale 28.3 77.6 | Drizzlik
turnin The Bloodsail Buccaneers #608 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
turnin Water Elementals | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
accept Magical Analysis | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
accept The Captain's Chest | Stranglethorn Vale 26.7 73.6 | Captain Hecklebury Smotts
do Terror of the Desert Skies #78830 | Badlands 21.7 68.2
do Favor for Krazek | Arathi Highlands 84.6 30.9
do No Honor Among Thieves | Arathi Highlands 93.8 71.4
turnin No Honor Among Thieves | Arathi Highlands 94.1 69.4 | Illari's Loot Cache
turnin Sunken Treasure #670 | Arathi Highlands 32.3 81.4 | Shakes O'Breen
do Dream Dust in the Swamp | Swamp of Sorrows 62.2 41.7
turnin Magical Analysis | Alterac Mountains 14.2 59.7 | Archmage Ansirem Runeweaver
turnin The Caravan Road | Duskwood 72.5 46.9 | Clerk Daltry
turnin Lost Shipping Crate #93443 | Riverglades 77.1 52.9 | Friz Frazzlespark
turnin All's Well That Ends Well | Riverglades 77.1 52.9 | Friz Frazzlespark
turnin Twice Misplaced Trust | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
turnin An Acquaintance in Southshore | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
turnin Favor for Krazek | Stranglethorn Vale 27.0 77.2 | Krazek
turnin Dream Dust in the Swamp | Stranglethorn Vale 27.0 77.2 | Krazek
accept Rumors for Kravel | Stranglethorn Vale 27.0 77.2 | Krazek
accept Return to Corporal Kaleb | Stranglethorn Vale 27.0 77.2 | Krazek
accept Whiskey Slim's Lost Grog | Stranglethorn Vale 27.1 77.4 | Whiskey Slim
accept An OOX of Your Own | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin An OOX of Your Own | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
do The Captain's Chest | Stranglethorn Vale 37.0 69.7
accept Noise Complaints | Stranglethorn Vale 51.0 35.2 | Knaz Blunderflame
do Cracking Maury's Foot | Stranglethorn Vale 50.6 31.3
do Noise Complaints | Stranglethorn Vale 50.3 30.4
turnin Noise Complaints | Stranglethorn Vale 51.0 35.2 | Knaz Blunderflame
accept Galvan's Finest Pupil | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
turnin The Mithril Order | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept The Art of the Imbue | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept The Great Silver Deceiver | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept Enchanted Azsharite Fel Weaponry | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
do Enchanted Azsharite Fel Weaponry | Stranglethorn Vale 50.6 20.5
turnin Enchanted Azsharite Fel Weaponry | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept Return to the Blasted Lands | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
do The Art of the Imbue | Stranglethorn Vale 50.8 27.8
do The Great Silver Deceiver | Stranglethorn Vale 51.5 28.6
turnin The Art of the Imbue | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
turnin The Great Silver Deceiver | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept Expert Blacksmith! | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
do Expert Blacksmith! | Stranglethorn Vale 50.6 20.5
turnin Expert Blacksmith! | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
do Panther Mastery #193 | Stranglethorn Vale 48.4 20.2
do Colonel Kurzen | Stranglethorn Vale 47.4 6.6
turnin Raptor Mastery #197 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin Terror of the Desert Skies #78830 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin Panther Mastery #193 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept Big Game Hunter | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin Return to Corporal Kaleb | Stranglethorn Vale 37.7 3.3 | Corporal Kaleb
turnin Colonel Kurzen | Stranglethorn Vale 38.0 3.0 | Lieutenant Doren
accept Mai'Zoth | Stranglethorn Vale 37.8 3.6 | Brother Nimetz
do Mai'Zoth | Stranglethorn Vale 52.9 27.6
do Big Game Hunter | Stranglethorn Vale 38.2 35.6
turnin Big Game Hunter | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin Mai'Zoth | Stranglethorn Vale 37.8 3.6 | Brother Nimetz
turnin Components for the Enchanted Gold Bloodrobe #4782 | The Barrens 62.5 35.4 | Menara Voidrender
turnin Akiris by the Bundle #623 | Dustwallow Marsh 68.8 53.2 | Privateer Groy
turnin Zanzil's Mixture and a Fool's Stout | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Rumors for Kravel | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Goblin Sponsorship #1183 | Thousand Needles 80.2 75.9 | Pozzik
turnin Galvan's Finest Pupil | Tanaris 51.4 28.8 | Trenton Lighthammer
turnin Tran'rek | Tanaris 51.6 26.8 | Tran'rek
turnin Stoley's Debt | Tanaris 67.1 24.0 | Stoley
turnin Return to the Blasted Lands | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do Whiskey Slim's Lost Grog | The Hinterlands 78.5 75.8
accept The Captain's Cutlass | Stranglethorn Vale 26.7 73.6 | Captain Hecklebury Smotts
turnin The Captain's Cutlass | Stranglethorn Vale 26.7 73.6 | Sprogger
accept Facing Negolash | Stranglethorn Vale 26.7 73.6 | Sprogger
turnin The Captain's Chest | Stranglethorn Vale 26.7 73.6 | Captain Hecklebury Smotts
turnin Whiskey Slim's Lost Grog | Stranglethorn Vale 27.1 77.4 | Whiskey Slim
accept Dressing the Part | Stranglethorn Vale 30.6 90.6 | Fleet Master Firallon
turnin Dressing the Part | Stranglethorn Vale 30.6 90.6 | Fleet Master Firallon
accept Avast Ye, Admiral! | Stranglethorn Vale 30.6 90.6 | Fleet Master Firallon
do Avast Ye, Admiral! | Stranglethorn Vale 27.2 77.0
turnin Cracking Maury's Foot | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
do Facing Negolash | Stranglethorn Vale 32.4 81.6
accept Message in a Bottle #630 | Stranglethorn Vale 38.5 80.6 | Princess Poobah
do Message in a Bottle #630 | Stranglethorn Vale 41.0 83.9
turnin Message in a Bottle #630 | Stranglethorn Vale 38.5 80.6 | Princess Poobah
turnin Avast Ye, Admiral! | Stranglethorn Vale 30.6 90.6 | Fleet Master Firallon
accept State Secrets #96379 | Stranglethorn Vale 28.5 75.8 | Rix Xizzix
turnin State Secrets #96379 | Stranglethorn Vale 28.5 75.8 | Rix Xizzix
turnin Facing Negolash | Stranglethorn Vale 26.7 73.6 | Captain Hecklebury Smotts
]==] },
{ name = "Stranglethorn Vale 32-55 quests (Horde)", faction = "H", text = [==[
# Zone guide for Stranglethorn Vale (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Goblin Sponsorship #1181 | Stranglethorn Vale 26.4 73.6 | Wharfmaster Lozgil
accept Components for the Enchanted Gold Bloodrobe #4782 | Stranglethorn Vale 28.7 76.9 | Xizk Goodstitch
accept Supply and Demand | Stranglethorn Vale 28.3 77.6 | Drizzlik
accept Gnomer-gooooone! | Stranglethorn Vale 27.6 77.5 | Scooty
do Gnomer-gooooone! | Stranglethorn Vale 27.6 77.5
turnin Gnomer-gooooone! | Stranglethorn Vale 27.6 77.5 | Scooty
accept Investigate the Camp | Stranglethorn Vale 27.0 77.2 | Krazek
accept Bloodscalp Ears | Stranglethorn Vale 27.0 77.1 | Kebok
accept Singing Blue Shards | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
accept Dream Dust in the Swamp | Stranglethorn Vale 27.0 77.2 | Krazek
accept Hostile Takeover | Stranglethorn Vale 27.0 77.1 | Kebok
turnin Goblin Sponsorship #1181 | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
accept Goblin Sponsorship #1182 | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
do Singing Blue Shards | Stranglethorn Vale 39.1 50.4
accept Hunt for Yenniku | Stranglethorn Vale 32.2 27.7 | Nimboya
accept The Vile Reef | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept Bloody Bone Necklaces | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept Trollbane | Stranglethorn Vale 32.2 27.7 | Nimboya
do Bloodscalp Ears | Stranglethorn Vale 29.3 20.0
do Hunt for Yenniku | Stranglethorn Vale 29.3 20.0
do Bloody Bone Necklaces | Stranglethorn Vale 29.3 20.0
accept Anything of Value | Stranglethorn Vale 31.5 12.9 | Thoroughly Scavenged Supplies
do Supply and Demand | Stranglethorn Vale 32.5 8.9
accept Welcome to the Jungle | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
turnin Welcome to the Jungle | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
do Investigate the Camp | Stranglethorn Vale 35.6 10.6
accept Panther Mastery #190 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept Tiger Mastery #185 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
accept Raptor Mastery #194 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
do Tiger Mastery #185 | Stranglethorn Vale 35.4 12.4
do Panther Mastery #190 | Stranglethorn Vale 35.1 15.1
do Hostile Takeover | Stranglethorn Vale 28.9 6.9
do Anything of Value | Stranglethorn Vale 25.8 9.4
accept Where's the Key? | Stranglethorn Vale 23.5 12.8 | Zimmix Sputterspark
do Where's the Key? | Stranglethorn Vale 23.3 12.0
do Raptor Mastery #194 | Stranglethorn Vale 24.2 16.2
turnin Where's the Key? | Stranglethorn Vale 23.5 12.8 | Zimmix Sputterspark
accept Zimmix's Great Escape | Stranglethorn Vale 23.5 12.8 | Zimmix Sputterspark
do Zimmix's Great Escape | Stranglethorn Vale 26.8 11.4
turnin Tiger Mastery #185 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
turnin Panther Mastery #190 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
turnin Raptor Mastery #194 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Panther Mastery #191 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept Tiger Mastery #186 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
accept Raptor Mastery #195 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
do Tiger Mastery #186 | Stranglethorn Vale 36.2 13.2
accept The Cook in the Cage | Stranglethorn Vale 44.3 7.9 | Wendel Mathers
do The Cook in the Cage | Stranglethorn Vale 47.4 6.6
turnin The Cook in the Cage | Stranglethorn Vale 44.3 7.9 | Wendel Mathers
accept Returning to Port | Stranglethorn Vale 44.3 7.9 | Wendel Mathers
do Goblin Sponsorship #1182 | Stranglethorn Vale 43.3 20.3
do Raptor Mastery #195 | Stranglethorn Vale 38.6 19.8
turnin Hunt for Yenniku | Stranglethorn Vale 32.2 27.7 | Nimboya
turnin Bloody Bone Necklaces | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept The Defense of Grom'gol #568 | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
accept Headhunting | Stranglethorn Vale 32.2 27.7 | Nimboya
accept Mok'thardin's Enchantment #570 | Stranglethorn Vale 32.1 29.2 | Far Seer Mok'thardin
accept Weed Whacked | Stranglethorn Vale 32.8 28.4 | Gemmil
do The Defense of Grom'gol #568 | Stranglethorn Vale 33.0 23.9
turnin The Defense of Grom'gol #568 | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
accept The Defense of Grom'gol #569 | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
do Weed Whacked | Stranglethorn Vale 32.3 30.6
do The Defense of Grom'gol #569 | Stranglethorn Vale 35.6 30.9
do Mok'thardin's Enchantment #570 | Stranglethorn Vale 39.2 34.8
turnin Weed Whacked | Stranglethorn Vale 32.7 29.2 | Nerrist
turnin The Defense of Grom'gol #569 | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
turnin Mok'thardin's Enchantment #570 | Stranglethorn Vale 32.1 29.2 | Far Seer Mok'thardin
do Panther Mastery #191 | Stranglethorn Vale 30.4 15.2
do Headhunting | Stranglethorn Vale 24.7 10.5
turnin Tiger Mastery #186 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
turnin Raptor Mastery #195 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin Panther Mastery #191 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept Tiger Mastery #187 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
accept Panther Mastery #192 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept Chapter I | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
accept Chapter II | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
accept Chapter III | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
do Tiger Mastery #187 | Stranglethorn Vale 35.5 18.5
turnin Tiger Mastery #187 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
accept Tiger Mastery #188 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
do Tiger Mastery #188 | Stranglethorn Vale 32.2 17.4
turnin Tiger Mastery #188 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
accept Terror of the Desert Skies #78830 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Chapter IV | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
do Chapter I | Stranglethorn Vale 38.1 3.9
do Chapter III | Stranglethorn Vale 34.0 23.3
do Panther Mastery #192 | Stranglethorn Vale 40.7 40.2
do Chapter IV | Stranglethorn Vale 37.4 31.2
turnin Singing Blue Shards | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin Bloodscalp Ears | Stranglethorn Vale 27.0 77.1 | Kebok
turnin Supply and Demand | Stranglethorn Vale 28.3 77.6 | Drizzlik
accept The Saltseer Captain | Stranglethorn Vale 27.0 77.2 | Krazek
accept Shady Saltseers | Stranglethorn Vale 27.0 77.2 | Krazek
turnin Investigate the Camp | Stranglethorn Vale 27.0 77.2 | Krazek
turnin Hostile Takeover | Stranglethorn Vale 27.0 77.1 | Kebok
turnin Goblin Sponsorship #1182 | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
turnin Returning to Port | Stranglethorn Vale 27.7 76.7 | Captain Aransas
accept Some Assembly Required | Stranglethorn Vale 28.3 77.6 | Drizzlik
accept Goblin Sponsorship #1183 | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
accept Cherry for Your Thoughts? | Stranglethorn Vale 27.0 77.3 | Tokal
accept Sunken Treasure #670 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
accept Scaring Shaky | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept Venture Company Mining | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
do Cherry for Your Thoughts? | Stranglethorn Vale 27.0 77.2
turnin Cherry for Your Thoughts? | Stranglethorn Vale 27.0 77.3 | Tokal
accept No Honor Among Thieves | Stranglethorn Vale 27.0 77.3 | Tokal
turnin Anything of Value | Stranglethorn Vale 26.4 73.6 | Wharfmaster Lozgil
turnin Zimmix's Great Escape | Stranglethorn Vale 26.4 73.6 | Wharfmaster Lozgil
accept Get the Goods | Stranglethorn Vale 27.4 74.1 | Caravaneer Ruzzgot
accept Twice Misplaced Trust | Stranglethorn Vale 26.4 73.6 | Wharfmaster Lozgil
accept The Bloodsail Buccaneers #595 | Stranglethorn Vale 28.1 76.2 | First Mate Crazz
do Get the Goods | Stranglethorn Vale 29.8 71.0
do Scaring Shaky | Stranglethorn Vale 31.2 67.9
turnin The Bloodsail Buccaneers #595 | Stranglethorn Vale 27.3 69.5 | Bloodsail Correspondence
accept The Bloodsail Buccaneers #597 | Stranglethorn Vale 27.3 69.5 | Bloodsail Correspondence
turnin Get the Goods | Stranglethorn Vale 27.4 74.1 | Caravaneer Ruzzgot
turnin Scaring Shaky | Stranglethorn Vale 26.9 73.6 | "Shaky" Phillipe
accept We've Been Robbed! | Stranglethorn Vale 27.4 74.1 | Caravaneer Ruzzgot
accept Return to MacKinley | Stranglethorn Vale 26.9 73.6 | "Shaky" Phillipe
turnin The Bloodsail Buccaneers #597 | Stranglethorn Vale 28.1 76.2 | First Mate Crazz
turnin Return to MacKinley | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept The Bloodsail Buccaneers #599 | Stranglethorn Vale 28.1 76.2 | First Mate Crazz
accept Up to Snuff | Stranglethorn Vale 26.9 77.4 | Deeg
turnin The Bloodsail Buccaneers #599 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
accept Keep An Eye Out | Stranglethorn Vale 28.6 75.9 | Dizzy One-Eye
accept Voodoo Dues | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept Skullsplitter Tusks | Stranglethorn Vale 27.0 77.1 | Kebok
do Keep An Eye Out | Stranglethorn Vale 29.9 81.2
do Up to Snuff | Stranglethorn Vale 29.9 81.2
do Chapter II | Stranglethorn Vale 32.4 81.6
turnin Chapter I | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
turnin Chapter III | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
turnin Panther Mastery #192 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept Panther Mastery #193 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
turnin Chapter IV | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
turnin Chapter II | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
accept Raptor Mastery #196 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
do Some Assembly Required | Stranglethorn Vale 41.9 15.9
turnin We've Been Robbed! | Stranglethorn Vale 42.8 18.5 | Venture Co. Ledger
accept The Big Payback | Stranglethorn Vale 42.8 18.5 | Venture Co. Ledger
do The Big Payback | Stranglethorn Vale 43.4 20.4
do Skullsplitter Tusks | Stranglethorn Vale 46.5 31.5
do Venture Company Mining | Stranglethorn Vale 41.6 41.4
do Voodoo Dues | Stranglethorn Vale 35.3 51.3
turnin The Big Payback | Stranglethorn Vale 27.4 74.1 | Caravaneer Ruzzgot
accept All's Well That Ends Well | Stranglethorn Vale 27.4 74.1 | Caravaneer Ruzzgot
turnin Up to Snuff | Stranglethorn Vale 26.9 77.4 | Deeg
turnin Skullsplitter Tusks | Stranglethorn Vale 27.0 77.1 | Kebok
turnin Venture Company Mining | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin Voodoo Dues | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept Cracking Maury's Foot | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept Akiris by the Bundle #617 | Stranglethorn Vale 26.8 76.4 | Privateer Bloads
accept The Bloodsail Buccaneers #604 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
accept Zanzil's Secret | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
do The Bloodsail Buccaneers #604 | Stranglethorn Vale 29.6 80.8
turnin The Bloodsail Buccaneers #604 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
accept The Bloodsail Buccaneers #608 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
do The Bloodsail Buccaneers #608 | Stranglethorn Vale 29.3 88.3
do Zanzil's Secret | Stranglethorn Vale 34.8 51.4
accept The Offense of Grom'gol | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
turnin Headhunting | Stranglethorn Vale 32.2 27.7 | Nimboya
accept Bloodscalp Clan Heads | Stranglethorn Vale 32.2 27.7 | Nimboya
accept Report to Rog'mar | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
accept Mok'thardin's Enchantment #572 | Stranglethorn Vale 32.1 29.2 | Far Seer Mok'thardin
do Mok'thardin's Enchantment #572 | Stranglethorn Vale 33.0 36.5
turnin Mok'thardin's Enchantment #572 | Stranglethorn Vale 32.1 29.2 | Far Seer Mok'thardin
accept Mok'thardin's Enchantment #571 | Stranglethorn Vale 32.1 29.2 | Far Seer Mok'thardin
do Raptor Mastery #196 | Stranglethorn Vale 33.0 36.5
do Mok'thardin's Enchantment #571 | Stranglethorn Vale 32.4 59.1
turnin Mok'thardin's Enchantment #571 | Stranglethorn Vale 32.1 29.2 | Far Seer Mok'thardin
accept Mok'thardin's Enchantment #573 | Stranglethorn Vale 32.1 29.2 | Far Seer Mok'thardin
do The Vile Reef | Stranglethorn Vale 24.8 23.0
do Bloodscalp Clan Heads | Stranglethorn Vale 23.5 9.5
turnin Raptor Mastery #196 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Raptor Mastery #197 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin The Vile Reef | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept Split Bone Necklace | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept The Gurubashi Legends of Old | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept Grim Message | Stranglethorn Vale 32.2 27.7 | Nimboya
turnin Bloodscalp Clan Heads | Stranglethorn Vale 32.2 27.6 | Bubbling Cauldron
accept Speaking with Nezzliok | Stranglethorn Vale 32.2 27.6 | Bubbling Cauldron
accept Speaking with Gan'zulah | Stranglethorn Vale 32.2 27.6 | Bubbling Cauldron
do Split Bone Necklace | Stranglethorn Vale 42.2 35.8
do Speaking with Nezzliok | Stranglethorn Vale 42.2 36.1
do Speaking with Gan'zulah | Stranglethorn Vale 47.4 39.0
do Mok'thardin's Enchantment #573 | Stranglethorn Vale 29.0 61.9
do Akiris by the Bundle #617 | Stranglethorn Vale 28.0 63.4
turnin The Bloodsail Buccaneers #608 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
turnin Akiris by the Bundle #617 | Stranglethorn Vale 26.8 76.4 | Privateer Bloads
accept Tran'rek | Stranglethorn Vale 27.0 77.2 | Krazek
turnin Zanzil's Secret | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
accept Zanzil's Mixture and a Fool's Stout | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
accept Stoley's Debt | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept Stranglethorn Fever #348 | Stranglethorn Vale 27.6 76.7 | Fin Fizracket
do Terror of the Desert Skies #78830 | Badlands 21.7 68.2
do Dream Dust in the Swamp | Swamp of Sorrows 62.2 41.7
do Grim Message | The Hinterlands 23.4 58.1
do No Honor Among Thieves | Arathi Highlands 93.8 71.4
turnin No Honor Among Thieves | Arathi Highlands 94.1 69.4 | Illari's Loot Cache
turnin Trollbane | Arathi Highlands 73.8 34.0 | Zengu
turnin Sunken Treasure #670 | Arathi Highlands 32.3 81.4 | Shakes O'Breen
turnin Report to Rog'mar | Riverglades 59.4 45.6 | Krom'rosh
turnin All's Well That Ends Well | Riverglades 77.1 52.9 | Friz Frazzlespark
turnin Twice Misplaced Trust | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
turnin Speaking with Nezzliok | Stranglethorn Vale 32.2 27.6 | Bubbling Cauldron
turnin Speaking with Gan'zulah | Stranglethorn Vale 32.2 27.6 | Bubbling Cauldron
turnin Mok'thardin's Enchantment #573 | Stranglethorn Vale 32.1 29.2 | Far Seer Mok'thardin
accept The Fate of Yenniku | Stranglethorn Vale 32.2 27.6 | Bubbling Cauldron
turnin Split Bone Necklace | Stranglethorn Vale 32.3 27.7 | Kin'weelay
turnin The Fate of Yenniku | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept The Singing Crystals | Stranglethorn Vale 32.3 27.7 | Kin'weelay
do The Singing Crystals | Stranglethorn Vale 41.9 47.0
turnin The Singing Crystals | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept The Mind's Eye | Stranglethorn Vale 32.3 27.7 | Kin'weelay
turnin Grim Message | Stranglethorn Vale 32.2 27.7 | Nimboya
do Stranglethorn Fever #348 | Stranglethorn Vale 35.0 60.9
accept The Mithril Order | Stranglethorn Vale 28.9 75.4 | McGavan
turnin Dream Dust in the Swamp | Stranglethorn Vale 27.0 77.2 | Krazek
accept Rumors for Kravel | Stranglethorn Vale 27.0 77.2 | Krazek
accept Whiskey Slim's Lost Grog | Stranglethorn Vale 27.1 77.4 | Whiskey Slim
turnin Keep An Eye Out | Stranglethorn Vale 28.6 75.9 | Dizzy One-Eye
turnin Some Assembly Required | Stranglethorn Vale 28.3 77.6 | Drizzlik
accept Excelsior | Stranglethorn Vale 28.3 77.6 | Drizzlik
turnin Stranglethorn Fever #348 | Stranglethorn Vale 27.6 76.7 | Fin Fizracket
accept An OOX of Your Own | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin An OOX of Your Own | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
accept The Captain's Cutlass | Stranglethorn Vale 26.7 73.6 | Captain Hecklebury Smotts
turnin The Captain's Cutlass | Stranglethorn Vale 26.7 73.6 | Sprogger
accept Facing Negolash | Stranglethorn Vale 26.7 73.6 | Sprogger
accept The Captain's Chest | Stranglethorn Vale 26.7 73.6 | Captain Hecklebury Smotts
do Raptor Mastery #197 | Stranglethorn Vale 31.5 41.2
do Excelsior | Stranglethorn Vale 33.4 32.5
do The Offense of Grom'gol | Stranglethorn Vale 47.1 24.8
do Cracking Maury's Foot | Stranglethorn Vale 50.6 31.3
do Panther Mastery #193 | Stranglethorn Vale 48.4 20.2
accept Galvan's Finest Pupil | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
turnin The Mithril Order | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept The Art of the Imbue | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept The Great Silver Deceiver | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept Enchanted Azsharite Fel Weaponry | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
do Enchanted Azsharite Fel Weaponry | Stranglethorn Vale 50.6 20.5
turnin Enchanted Azsharite Fel Weaponry | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept Return to the Blasted Lands | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
do The Art of the Imbue | Stranglethorn Vale 50.8 27.8
do The Great Silver Deceiver | Stranglethorn Vale 51.5 28.6
do The Mind's Eye | Stranglethorn Vale 52.9 27.6
turnin The Art of the Imbue | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
turnin The Great Silver Deceiver | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept Expert Blacksmith! | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
do Expert Blacksmith! | Stranglethorn Vale 50.6 20.5
turnin Expert Blacksmith! | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
turnin Raptor Mastery #197 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin Terror of the Desert Skies #78830 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin Panther Mastery #193 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept Big Game Hunter | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
do The Gurubashi Legends of Old | Stranglethorn Vale 23.0 12.0
turnin The Mind's Eye | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept Saving Yenniku | Stranglethorn Vale 32.3 27.7 | Kin'weelay
turnin The Gurubashi Legends of Old | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept Locating the Lost City | Stranglethorn Vale 32.3 27.7 | Kin'weelay
turnin The Offense of Grom'gol | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
accept Enemies in the Water | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
do Locating the Lost City | Stranglethorn Vale 22.1 27.5
do Enemies in the Water | Stranglethorn Vale 26.4 27.9
turnin Enemies in the Water | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
turnin Locating the Lost City | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept The Drowned City | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept The Only Good Brinescale... | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
do The Only Good Brinescale... | Stranglethorn Vale 21.2 27.8
do The Drowned City | Stranglethorn Vale 21.2 27.8
do Shady Saltseers | Stranglethorn Vale 21.2 27.8
do The Saltseer Captain | Stranglethorn Vale 21.2 27.8
turnin Components for the Enchanted Gold Bloodrobe #4782 | The Barrens 62.5 35.4 | Menara Voidrender
turnin Zanzil's Mixture and a Fool's Stout | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Rumors for Kravel | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Goblin Sponsorship #1183 | Thousand Needles 80.2 75.9 | Pozzik
turnin Galvan's Finest Pupil | Tanaris 51.4 28.8 | Trenton Lighthammer
turnin Tran'rek | Tanaris 51.6 26.8 | Tran'rek
turnin Stoley's Debt | Tanaris 67.1 24.0 | Stoley
turnin Return to the Blasted Lands | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do Whiskey Slim's Lost Grog | The Hinterlands 78.5 75.8
turnin The Saltseer Captain | Stranglethorn Vale 27.0 77.2 | Krazek
turnin Shady Saltseers | Stranglethorn Vale 27.0 77.2 | Krazek
turnin Whiskey Slim's Lost Grog | Stranglethorn Vale 27.1 77.4 | Whiskey Slim
accept Dressing the Part | Stranglethorn Vale 30.6 90.6 | Fleet Master Firallon
turnin Dressing the Part | Stranglethorn Vale 30.6 90.6 | Fleet Master Firallon
accept Avast Ye, Admiral! | Stranglethorn Vale 30.6 90.6 | Fleet Master Firallon
do Avast Ye, Admiral! | Stranglethorn Vale 27.2 77.0
turnin Cracking Maury's Foot | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
turnin Excelsior | Stranglethorn Vale 28.3 77.6 | Drizzlik
turnin Avast Ye, Admiral! | Stranglethorn Vale 30.6 90.6 | Fleet Master Firallon
do Facing Negolash | Stranglethorn Vale 32.4 81.6
accept Message in a Bottle #630 | Stranglethorn Vale 38.5 80.6 | Princess Poobah
do Message in a Bottle #630 | Stranglethorn Vale 41.0 83.9
turnin Message in a Bottle #630 | Stranglethorn Vale 38.5 80.6 | Princess Poobah
do The Captain's Chest | Stranglethorn Vale 37.0 69.7
accept State Secrets #96379 | Stranglethorn Vale 28.5 75.8 | Rix Xizzix
turnin State Secrets #96379 | Stranglethorn Vale 28.5 75.8 | Rix Xizzix
turnin Facing Negolash | Stranglethorn Vale 26.7 73.6 | Captain Hecklebury Smotts
turnin The Captain's Chest | Stranglethorn Vale 26.7 73.6 | Captain Hecklebury Smotts
do Saving Yenniku | Stranglethorn Vale 39.0 58.4
do Big Game Hunter | Stranglethorn Vale 38.2 35.6
turnin The Only Good Brinescale... | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
turnin The Drowned City | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept A Tale Spun Around the Fire | Stranglethorn Vale 32.3 27.7 | Kin'weelay
turnin Saving Yenniku | Stranglethorn Vale 32.2 27.7 | Nimboya
turnin Big Game Hunter | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
# From here on it's outside Stranglethorn Vale: do these on your way out.
turnin A Tale Spun Around the Fire | Durotar 56.0 74.7 | Master Gadrin
]==] },
{ name = "Swamp of Sorrows 34-57 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Swamp of Sorrows (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Encroaching Wildlife | Swamp of Sorrows 26.7 59.8 | Watcher Biggs
do Encroaching Wildlife | Swamp of Sorrows 26.1 62.0
turnin Encroaching Wildlife | Swamp of Sorrows 26.7 59.8 | Watcher Biggs
accept The Lost Caravan | Swamp of Sorrows 26.7 59.8 | Watcher Biggs
accept This Light of Mine | Swamp of Sorrows 22.3 50.4 | Father Tuttle
accept Blood of My Blood | Swamp of Sorrows 24.7 32.6 | Karana
do This Light of Mine | Swamp of Sorrows 26.0 31.5
accept Draenethyst Crystals | Swamp of Sorrows 26.0 31.4 | Magtoor
accept Taking the Bait Back | Swamp of Sorrows 26.5 30.4 | Pelluk
turnin This Light of Mine | Swamp of Sorrows 26.0 31.4 | Magtoor
do Taking the Bait Back | Swamp of Sorrows 44.0 31.3
do Draenethyst Crystals | Swamp of Sorrows 55.7 28.9
do Blood of My Blood | Swamp of Sorrows 58.1 26.8
accept Galen's Escape | Swamp of Sorrows 65.5 18.2 | Galen Goodward
do The Lost Caravan | Swamp of Sorrows 64.5 18.3
do Galen's Escape | Swamp of Sorrows 53.1 29.6
turnin Galen's Escape | Swamp of Sorrows 47.8 39.8 | Galen's Strongbox
turnin Taking the Bait Back | Swamp of Sorrows 26.5 30.4 | Pelluk
turnin Draenethyst Crystals | Swamp of Sorrows 26.0 31.4 | Magtoor
accept The Visiting Mage | Swamp of Sorrows 26.0 31.4 | Magtoor
turnin Blood of My Blood | Swamp of Sorrows 24.7 32.6 | Karana
turnin The Lost Caravan | Swamp of Sorrows 26.7 59.8 | Watcher Biggs
accept Driftwood | Swamp of Sorrows 26.7 59.8 | Watcher Biggs
do Driftwood | Swamp of Sorrows 86.2 85.0
turnin Driftwood | Swamp of Sorrows 26.7 59.8 | Watcher Biggs
accept Deliver the Second Shipment | Swamp of Sorrows 26.7 59.8 | Watcher Biggs
accept Deliver the First Shipment | Swamp of Sorrows 26.7 59.8 | Watcher Biggs
turnin The Visiting Mage | Desolace 38.9 27.2 | Azore Aldamort
turnin Deliver the First Shipment | Blasted Lands 66.5 21.4 | Quartermaster Lungertz
turnin Deliver the Second Shipment | Riverglades 66.7 81.0 | Demar Brant
accept Visions of Another | Swamp of Sorrows 26.0 31.4 | Magtoor
do Visions of Another | Swamp of Sorrows 24.7 31.5
turnin Visions of Another | Swamp of Sorrows 26.0 31.4 | Magtoor
accept The Found One | Swamp of Sorrows 26.0 31.4 | Magtoor
accept Cortello's Riddle #625 | Swamp of Sorrows 22.9 48.2 | A Soggy Scroll
accept Warrior Kinship | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept A Tale of Sorrow | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do A Tale of Sorrow | Swamp of Sorrows 34.3 66.1
turnin A Tale of Sorrow | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept The Stones That Bind Us | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do The Stones That Bind Us | Blasted Lands 63.1 55.7
do Warrior Kinship | Blasted Lands 52.2 37.4
turnin The Found One | Blasted Lands 52.0 35.6 | Kum'isha the Collector
turnin Warrior Kinship | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept War on the Shadowsworn | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin The Stones That Bind Us | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept Heroes of Old #2702 | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin Heroes of Old #2702 | Swamp of Sorrows 33.5 66.0 | Corporal Thund Splithoof
accept Heroes of Old #2701 | Swamp of Sorrows 33.5 66.0 | Corporal Thund Splithoof
turnin Heroes of Old #2701 | Swamp of Sorrows 33.3 66.2 | Spectral Lockbox
accept In Eranikus' Own Words | Swamp of Sorrows 13.7 71.7 | Itharius
do War on the Shadowsworn | Blasted Lands 67.1 31.4
turnin War on the Shadowsworn | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept Voodoo Feathers | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do Voodoo Feathers | Swamp of Sorrows 69.9 53.5
turnin In Eranikus' Own Words | Winterspring 67.8 27.4 | Umbranse the Spiritspeaker
turnin Cortello's Riddle #625 | Dustwallow Marsh 31.1 66.1 | Musty Scroll
turnin Voodoo Feathers | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept Kirith | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin Kirith | Blasted Lands 68.8 31.1 | Spirit of Kirith
accept Uniting the Shattered Amulet | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do Uniting the Shattered Amulet | Blasted Lands 66.7 29.2
turnin Uniting the Shattered Amulet | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept You Are Rakh'likh, Demon | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do You Are Rakh'likh, Demon | Blasted Lands 47.6 29.8
turnin You Are Rakh'likh, Demon | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
]==] },
{ name = "Swamp of Sorrows 35-57 quests (Horde)", faction = "H", text = [==[
# Zone guide for Swamp of Sorrows (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Blood of My Blood | Swamp of Sorrows 24.7 32.6 | Karana
accept Draenethyst Crystals | Swamp of Sorrows 26.0 31.4 | Magtoor
accept Taking the Bait Back | Swamp of Sorrows 26.5 30.4 | Pelluk
do Taking the Bait Back | Swamp of Sorrows 43.4 38.5
do Draenethyst Crystals | Swamp of Sorrows 55.7 28.9
do Blood of My Blood | Swamp of Sorrows 58.1 26.8
accept Galen's Escape | Swamp of Sorrows 65.5 18.2 | Galen Goodward
do Galen's Escape | Swamp of Sorrows 53.1 29.6
turnin Galen's Escape | Swamp of Sorrows 47.8 39.8 | Galen's Strongbox
accept Neeka Bloodscar | Swamp of Sorrows 47.7 55.2 | Helgrum the Swift
accept Lost in Transit | Swamp of Sorrows 44.7 57.2 | Dar
do Lost in Transit | Swamp of Sorrows 30.0 54.3
turnin Taking the Bait Back | Swamp of Sorrows 26.5 30.4 | Pelluk
turnin Lost in Transit | Swamp of Sorrows 26.0 31.4 | Magtoor
turnin Draenethyst Crystals | Swamp of Sorrows 26.0 31.4 | Magtoor
accept The Visiting Mage | Swamp of Sorrows 26.0 31.4 | Magtoor
turnin Blood of My Blood | Swamp of Sorrows 24.7 32.6 | Karana
accept Lack of Surplus #698 | Swamp of Sorrows 44.7 57.2 | Dar
accept Fresh Meat | Swamp of Sorrows 44.7 57.2 | Dar
do Lack of Surplus #698 | Swamp of Sorrows 53.6 56.0
turnin Lack of Surplus #698 | Swamp of Sorrows 81.3 81.0 | Tok'Kar
accept Lack of Surplus #699 | Swamp of Sorrows 81.3 81.0 | Tok'Kar
do Lack of Surplus #699 | Swamp of Sorrows 83.8 95.4
do Fresh Meat | Swamp of Sorrows 90.4 91.8
turnin Lack of Surplus #699 | Swamp of Sorrows 81.3 81.0 | Tok'Kar
accept Threat From the Sea #1422 | Swamp of Sorrows 81.3 81.0 | Tok'Kar
turnin Threat From the Sea #1422 | Swamp of Sorrows 83.8 80.4 | Katar
accept Threat From the Sea #1426 | Swamp of Sorrows 83.8 80.4 | Katar
do Threat From the Sea #1426 | Swamp of Sorrows 86.5 84.5
turnin Threat From the Sea #1426 | Swamp of Sorrows 83.8 80.4 | Katar
accept Threat From the Sea #1427 | Swamp of Sorrows 83.8 80.4 | Katar
turnin Threat From the Sea #1427 | Swamp of Sorrows 81.3 81.0 | Tok'Kar
accept Continued Threat | Swamp of Sorrows 83.8 80.4 | Katar
do Continued Threat | Swamp of Sorrows 88.1 78.2
turnin Continued Threat | Swamp of Sorrows 83.8 80.4 | Katar
turnin Neeka Bloodscar | Badlands 6.5 47.2 | Neeka Bloodscar
turnin The Visiting Mage | Desolace 38.9 27.2 | Azore Aldamort
turnin Fresh Meat | Swamp of Sorrows 44.7 57.2 | Dar
accept Fall From Grace | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do Fall From Grace | Swamp of Sorrows 34.3 66.1
turnin Fall From Grace | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept The Disgraced One | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept The Temple of Atal'Hakkar | Swamp of Sorrows 47.9 54.8 | Fel'zerul
accept Pool of Tears | Swamp of Sorrows 47.9 54.8 | Fel'zerul
turnin The Disgraced One | Swamp of Sorrows 47.8 54.9 | Dispatch Commander Ruag
accept The Missing Orders | Swamp of Sorrows 47.8 54.9 | Dispatch Commander Ruag
turnin The Missing Orders | Swamp of Sorrows 45.0 57.4 | Bengor
accept The Swamp Talker | Swamp of Sorrows 45.0 57.4 | Bengor
do Pool of Tears | Swamp of Sorrows 66.1 53.9
do The Temple of Atal'Hakkar | Swamp of Sorrows 80.6 47.5
do The Swamp Talker | Swamp of Sorrows 62.4 81.0
turnin The Temple of Atal'Hakkar | Swamp of Sorrows 47.9 54.8 | Fel'zerul
turnin Pool of Tears | Swamp of Sorrows 47.9 54.8 | Fel'zerul
accept The Atal'ai Exile | Swamp of Sorrows 47.9 54.8 | Fel'zerul
accept Warrior Kinship | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin The Swamp Talker | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept A Tale of Sorrow | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do A Tale of Sorrow | Swamp of Sorrows 34.3 66.1
turnin A Tale of Sorrow | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept The Stones That Bind Us | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept Cortello's Riddle #625 | Swamp of Sorrows 22.9 48.2 | A Soggy Scroll
accept Visions of Another | Swamp of Sorrows 26.0 31.4 | Magtoor
do Visions of Another | Swamp of Sorrows 24.7 31.5
turnin Visions of Another | Swamp of Sorrows 26.0 31.4 | Magtoor
accept The Found One | Swamp of Sorrows 26.0 31.4 | Magtoor
turnin The Atal'ai Exile | The Hinterlands 33.8 75.2 | Atal'ai Exile
do The Stones That Bind Us | Blasted Lands 63.1 55.7
do Warrior Kinship | Blasted Lands 52.2 37.4
turnin The Found One | Blasted Lands 52.0 35.6 | Kum'isha the Collector
turnin Warrior Kinship | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept War on the Shadowsworn | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin The Stones That Bind Us | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept Heroes of Old #2702 | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin Heroes of Old #2702 | Swamp of Sorrows 33.5 66.0 | Corporal Thund Splithoof
accept Heroes of Old #2701 | Swamp of Sorrows 33.5 66.0 | Corporal Thund Splithoof
turnin Heroes of Old #2701 | Swamp of Sorrows 33.3 66.2 | Spectral Lockbox
accept In Eranikus' Own Words | Swamp of Sorrows 13.7 71.7 | Itharius
do War on the Shadowsworn | Blasted Lands 67.1 31.4
turnin War on the Shadowsworn | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept Voodoo Feathers | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do Voodoo Feathers | Swamp of Sorrows 69.9 53.5
turnin In Eranikus' Own Words | Winterspring 67.8 27.4 | Umbranse the Spiritspeaker
turnin Cortello's Riddle #625 | Dustwallow Marsh 31.1 66.1 | Musty Scroll
turnin Voodoo Feathers | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept Kirith | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin Kirith | Blasted Lands 68.8 31.1 | Spirit of Kirith
accept Uniting the Shattered Amulet | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do Uniting the Shattered Amulet | Blasted Lands 66.7 29.2
turnin Uniting the Shattered Amulet | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept You Are Rakh'likh, Demon | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do You Are Rakh'likh, Demon | Blasted Lands 47.6 29.8
turnin You Are Rakh'likh, Demon | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
]==] },
{ name = "Westfall 10-28 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Westfall (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Report to Gryan Stoutmantle | Westfall 56.0 31.2 | Farmer Saldean
accept Goretusk Liver Pie | Westfall 56.4 30.5 | Salma Saldean
accept The Killing Fields | Westfall 56.0 31.2 | Farmer Saldean
do The Killing Fields | Westfall 54.4 32.2
accept Harvesting the Harvesters #92909 | Westfall 51.5 32.3 | Ozwin Ironsprocket
do Harvesting the Harvesters #92909 | Westfall 49.0 33.8
do Goretusk Liver Pie | Westfall 53.9 40.9
accept A Swift Message | Westfall 57.0 47.2 | Quartermaster Lewis
turnin Report to Gryan Stoutmantle | Westfall 56.3 47.5 | Gryan Stoutmantle
accept The People's Militia #12 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept Patrolling Westfall | Westfall 56.4 47.6 | Captain Danuvin
accept Red Leather Bandanas | Westfall 54.0 53.0 | Scout Galiaan
accept Murloc Gills | Westfall 52.5 53.0 | Alba Fairmoon
accept Testing the Wells | Westfall 52.5 53.0 | Alba Fairmoon
do The People's Militia #12 | Westfall 51.4 46.8
do Red Leather Bandanas | Westfall 48.2 47.0
do Testing the Wells | Westfall 46.1 38.1
accept Westfall Stew #36 | Westfall 59.9 19.4 | Verna Furlbrow
accept The Forgotten Heirloom | Westfall 60.0 19.4 | Farmer Furlbrow
accept Poor Old Blanchy | Westfall 59.9 19.4 | Verna Furlbrow
do Poor Old Blanchy | Westfall 56.8 19.3
do The Forgotten Heirloom | Westfall 49.3 19.3
turnin Harvesting the Harvesters #92909 | Westfall 51.5 32.3 | Ozwin Ironsprocket
accept Harvesting the Harvesters #92911 | Westfall 51.5 32.3 | Ozwin Ironsprocket
turnin The Killing Fields | Westfall 56.0 31.2 | Farmer Saldean
turnin Goretusk Liver Pie | Westfall 56.4 30.5 | Salma Saldean
turnin Westfall Stew #36 | Westfall 56.4 30.5 | Salma Saldean
accept Westfall Stew #38 | Westfall 56.4 30.5 | Salma Saldean
do Westfall Stew #38 | Westfall 56.5 35.1
do Murloc Gills | Westfall 55.3 9.5
do Patrolling Westfall | Westfall 56.6 13.0
turnin Poor Old Blanchy | Westfall 59.9 19.4 | Verna Furlbrow
turnin The Forgotten Heirloom | Westfall 60.0 19.4 | Farmer Furlbrow
turnin Westfall Stew #38 | Westfall 56.4 30.5 | Salma Saldean
turnin The People's Militia #12 | Westfall 56.3 47.5 | Gryan Stoutmantle
turnin Patrolling Westfall | Westfall 56.4 47.6 | Captain Danuvin
accept The People's Militia #13 | Westfall 56.3 47.5 | Gryan Stoutmantle
turnin Red Leather Bandanas | Westfall 54.0 53.0 | Scout Galiaan
turnin Testing the Wells | Westfall 52.5 53.0 | Alba Fairmoon
turnin Murloc Gills | Westfall 52.5 53.0 | Alba Fairmoon
accept The State of the Mines | Westfall 52.5 53.0 | Alba Fairmoon
do The People's Militia #13 | Westfall 44.4 67.7
accept Keeper of the Flame | Westfall 30.0 86.0 | Captain Grayson
accept The Coast Isn't Clear | Westfall 30.0 86.0 | Captain Grayson
do The Coast Isn't Clear | Westfall 33.9 84.8
do The State of the Mines | Westfall 45.3 18.5
accept Captain Sander's Hidden Treasure #138 | Westfall 25.9 47.8 | Captain's Footlocker
do Keeper of the Flame | Westfall 38.1 50.8
turnin The State of the Mines | Westfall 52.5 53.0 | Alba Fairmoon
accept Moonbrook Espionage | Westfall 52.5 53.0 | Alba Fairmoon
turnin The People's Militia #13 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept The People's Militia #14 | Westfall 56.3 47.5 | Gryan Stoutmantle
turnin A Swift Message | Westfall 56.6 52.6 | Thor
accept Continue to Stormwind | Westfall 56.6 52.6 | Thor
do The People's Militia #14 | Westfall 60.8 58.2
turnin The Coast Isn't Clear | Westfall 30.0 86.0 | Captain Grayson
turnin Keeper of the Flame | Westfall 30.0 86.0 | Captain Grayson
accept My First Alchemy Set | Westfall 42.8 72.8 | Odd Child
do Moonbrook Espionage | Westfall 45.4 70.2
turnin Moonbrook Espionage | Westfall 52.5 53.0 | Alba Fairmoon
accept Destruction in Deadmines #92753 | Westfall 52.5 53.0 | Alba Fairmoon
accept Explosive Consultation #92748 | Westfall 52.5 53.0 | Alba Fairmoon
turnin The People's Militia #14 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept Messenger to Westfall #144 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept The Defias Brotherhood #65 | Westfall 56.3 47.5 | Gryan Stoutmantle
do Harvesting the Harvesters #92911 | Westfall 49.0 33.8
turnin The Defias Brotherhood #65 | Redridge Mountains 21.4 45.4 | Wiley the Black
turnin Messenger to Westfall #144 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
turnin Harvesting the Harvesters #92911 | Westfall 51.5 32.3 | Ozwin Ironsprocket
accept The Defias Brotherhood #142 | Westfall 56.3 47.5 | Gryan Stoutmantle
do The Defias Brotherhood #142 | Westfall 45.1 69.3
turnin The Defias Brotherhood #142 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept The Defias Brotherhood #155 | Westfall 55.7 47.5 | The Defias Traitor
turnin Captain Sander's Hidden Treasure #138 | Westfall 40.5 47.8 | Broken Barrel
accept Captain Sander's Hidden Treasure #139 | Westfall 40.5 47.8 | Broken Barrel
accept ... and that note you found #79008 | Westfall 37.4 50.7 | Burned-Out Remains
do The Defias Brotherhood #155 | Westfall 42.6 71.5
do My First Alchemy Set | Westfall 44.0 68.4
turnin The Defias Brotherhood #155 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept The Defias Brotherhood #166 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept The Defias Brotherhood #135 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept Red Silk Bandanas | Westfall 56.7 47.4 | Scout Riell
turnin Captain Sander's Hidden Treasure #139 | Westfall 40.6 17.0 | Old Jug
accept Captain Sander's Hidden Treasure #140 | Westfall 40.6 17.0 | Old Jug
turnin Captain Sander's Hidden Treasure #140 | Westfall 26.0 16.9 | Locked Chest
turnin Explosive Consultation #92748 | Stormwind City 61.9 30.6 | Sprite Jumpsprocket
turnin Continue to Stormwind | Stormwind City 77.2 61.0 | Osric Strang
turnin The Defias Brotherhood #135 | Stormwind City 78.3 70.7 | Master Mathias Shaw
turnin ... and that note you found #79008 | The Barrens 46.4 73.9 | Burned-Out Remains
accept The Coastal Menace | Westfall 30.0 86.0 | Captain Grayson
do The Coastal Menace | Westfall 29.3 76.0
turnin The Coastal Menace | Westfall 30.0 86.0 | Captain Grayson
turnin My First Alchemy Set | Westfall 42.8 72.8 | Odd Child
accept My First Real Potion | Westfall 42.8 72.8 | Odd Child
do Destruction in Deadmines #92753 | Westfall 42.5 71.7
do The Defias Brotherhood #166 | Westfall 42.5 71.7
accept The Legend of Stalvan #68 | Westfall 41.5 66.7 | Old Footlocker
turnin The Legend of Stalvan #68 | Duskwood 72.5 46.9 | Clerk Daltry
do My First Real Potion | Westfall 34.6 84.3
accept The Tome of Valor #1651 | Westfall 41.7 89.2 | Daphne Stilwell
do The Tome of Valor #1651 | Westfall 42.2 88.4
turnin The Tome of Valor #1651 | Westfall 41.7 89.2 | Daphne Stilwell
accept The Tome of Valor #1652 | Westfall 41.7 89.2 | Daphne Stilwell
accept Sweet Amber #48 | Westfall 44.6 80.2 | Grimbooze Thunderbrew
do Red Silk Bandanas | Westfall 43.0 73.7
turnin My First Real Potion | Westfall 42.8 72.8 | Odd Child
accept Call of Water #94503 | Westfall 45.6 59.9 | Forgotten Shrine
turnin The Defias Brotherhood #166 | Westfall 56.3 47.5 | Gryan Stoutmantle
turnin Red Silk Bandanas | Westfall 56.7 47.4 | Scout Riell
accept Klaven's Tower | Westfall 68.5 70.1 | Agent Kearnen
do Klaven's Tower | Westfall 69.5 74.0
turnin The Tome of Valor #1652 | Stormwind City 50.5 47.5 | Duthorian Rall
turnin Klaven's Tower | Stormwind City 78.3 70.7 | Master Mathias Shaw
turnin Call of Water #94503 | Silverpine Forest 38.6 44.6 | Minor Manifestation of Water
do Sweet Amber #48 | Stranglethorn Vale 29.0 61.9
turnin Sweet Amber #48 | Westfall 44.6 80.2 | Grimbooze Thunderbrew
accept Sweet Amber #50 | Westfall 44.6 80.2 | Grimbooze Thunderbrew
turnin Destruction in Deadmines #92753 | Westfall 38.7 83.7 | Alba Fairmoon
accept Destruction in Deadmines #92819 | Westfall 38.7 83.7 | Alba Fairmoon
do Destruction in Deadmines #92819 | Westfall 38.7 83.6
turnin Destruction in Deadmines #92819 | Westfall 38.7 83.7 | Alba Fairmoon
do Sweet Amber #50 | Swamp of Sorrows 94.9 50.8
turnin Sweet Amber #50 | Westfall 44.6 80.2 | Grimbooze Thunderbrew
accept Sweet Amber #53 | Westfall 44.6 80.2 | Grimbooze Thunderbrew
do Sweet Amber #53 | Searing Gorge 54.5 50.5
turnin Sweet Amber #53 | Westfall 44.6 80.2 | Grimbooze Thunderbrew
]==] },
{ name = "Wetlands 21-33 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Wetlands (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Tramping Paws | Wetlands 56.4 40.4 | Rethiel the Greenwarden
do Tramping Paws | Wetlands 61.3 57.9
accept Call of Water #94501 | Wetlands 65.8 76.5 | Hervdana Saegrund
turnin Tramping Paws | Wetlands 56.4 40.4 | Rethiel the Greenwarden
accept Fire Taboo | Wetlands 56.4 40.4 | Rethiel the Greenwarden
do Fire Taboo | Wetlands 51.2 30.8
turnin Fire Taboo | Wetlands 56.4 40.4 | Rethiel the Greenwarden
accept Blisters on the Land | Wetlands 56.4 40.4 | Rethiel the Greenwarden
do Blisters on the Land | Wetlands 54.0 41.4
turnin Blisters on the Land | Wetlands 56.4 40.4 | Rethiel the Greenwarden
accept Daily Delivery | Wetlands 49.9 39.4 | Einar Stonegrip
accept In Search of the Excavation Team #305 | Wetlands 11.5 52.2 | Tarrel Rockweaver
accept Spoils of War | Wetlands 10.1 56.9 | Valstag Ironjaw
turnin Daily Delivery | Wetlands 8.6 55.7 | James Halloran
accept Young Crocolisk Skins | Wetlands 8.6 55.7 | James Halloran
accept Claws from the Deep | Wetlands 8.3 58.6 | Karl Boran
accept The Greenwarden | Wetlands 10.9 59.6 | First Mate Fitzsimmons
accept The Absent Minded Prospector #943 | Wetlands 10.8 60.4 | Archaeologist Flagongut
accept Alchemical Hazards | Wetlands 11.9 58.8 | Caitlin Grassman
accept Digging Through the Ooze | Wetlands 11.8 58.0 | Sida
do Young Crocolisk Skins | Wetlands 14.6 53.2
do The Absent Minded Prospector #943 | Wetlands 23.4 51.2
turnin In Search of the Excavation Team #305 | Wetlands 38.9 52.3 | Merrin Rockweaver
accept In Search of the Excavation Team #306 | Wetlands 38.9 52.3 | Merrin Rockweaver
do Alchemical Hazards | Wetlands 46.5 62.0
do Digging Through the Ooze | Wetlands 43.9 25.5
do Claws from the Deep | Wetlands 15.2 41.4
turnin In Search of the Excavation Team #306 | Wetlands 11.5 52.2 | Tarrel Rockweaver
turnin Young Crocolisk Skins | Wetlands 8.6 55.7 | James Halloran
accept Apprentice's Duties | Wetlands 8.6 55.7 | James Halloran
do Apprentice's Duties | Wetlands 17.7 60.7
turnin Alchemical Hazards | Wetlands 11.9 58.8 | Caitlin Grassman
turnin Digging Through the Ooze | Wetlands 11.8 58.0 | Sida
accept The Third Fleet | Wetlands 10.9 59.6 | First Mate Fitzsimmons
turnin The Absent Minded Prospector #943 | Wetlands 10.8 60.4 | Archaeologist Flagongut
accept Lightforge Iron | Wetlands 10.6 60.6 | Glorin Steelbrow
do The Third Fleet | Wetlands 10.7 61.0
turnin The Third Fleet | Wetlands 10.9 59.6 | First Mate Fitzsimmons
accept The Cursed Crew | Wetlands 10.9 59.6 | First Mate Fitzsimmons
turnin Claws from the Deep | Wetlands 8.3 58.6 | Karl Boran
accept Reclaiming Goods | Wetlands 8.3 58.6 | Karl Boran
turnin Apprentice's Duties | Wetlands 8.6 55.7 | James Halloran
accept Crocs of the Sky | Wetlands 8.6 55.7 | James Halloran
accept Bloom of the Heavens #98208 | Wetlands 7.9 55.8 | Sylessa Duskwhisper
do Spoils of War | Wetlands 6.0 58.1
turnin Lightforge Iron | Wetlands 12.1 64.2 | Waterlogged Chest
accept The Lost Ingots | Wetlands 12.1 64.2 | Waterlogged Chest
do Bloom of the Heavens #98208 | Wetlands 12.2 63.8
do The Lost Ingots | Wetlands 12.4 65.2
turnin The Lost Ingots | Wetlands 10.6 60.6 | Glorin Steelbrow
accept Blessed Arm | Wetlands 10.6 60.6 | Glorin Steelbrow
accept Lightforge Ingots | Wetlands 10.6 60.6 | Glorin Steelbrow
turnin Spoils of War | Wetlands 10.1 56.9 | Valstag Ironjaw
accept From the Ashes | Wetlands 9.9 57.5 | Captain Stoutfist
accept Report to Captain Stoutfist | Wetlands 10.1 56.9 | Valstag Ironjaw
accept War Banners | Wetlands 9.9 57.5 | Captain Stoutfist
turnin From the Ashes | Wetlands 9.9 57.5 | Captain Stoutfist
turnin Report to Captain Stoutfist | Wetlands 9.9 57.5 | Captain Stoutfist
turnin Reclaiming Goods | Wetlands 13.5 41.4 | Damaged Crate
accept The Search Continues | Wetlands 13.5 41.4 | Damaged Crate
turnin The Search Continues | Wetlands 13.6 38.2 | Sealed Barrel
accept Search More Hovels | Wetlands 13.6 38.2 | Sealed Barrel
turnin Search More Hovels | Wetlands 13.9 34.8 | Half-buried Barrel
accept Return the Statuette #286 | Wetlands 13.9 34.8 | Half-buried Barrel
do The Cursed Crew | Wetlands 14.1 30.6
accept Ormer's Revenge #294 | Wetlands 38.2 50.9 | Ormer Ironbraid
accept Uncovering the Past | Wetlands 38.8 52.4 | Prospector Whelgar
do Uncovering the Past | Wetlands 34.2 50.8
do Ormer's Revenge #294 | Wetlands 29.7 46.2
do War Banners | Wetlands 41.0 45.5
accept Razormaw Needling | Wetlands 49.4 42.1 | Howin Kindfeather
accept Trying Times | Wetlands 49.4 42.1 | Howin Kindfeather
do Crocs of the Sky | Wetlands 59.6 44.1
do Trying Times | Wetlands 66.7 37.8
do Razormaw Needling | Wetlands 67.3 36.3
turnin The Greenwarden | Wetlands 56.4 40.4 | Rethiel the Greenwarden
accept Old Habits | Wetlands 53.5 54.5 | Tattered Spellbook
turnin Uncovering the Past | Wetlands 38.8 52.4 | Prospector Whelgar
turnin Ormer's Revenge #294 | Wetlands 38.2 50.9 | Ormer Ironbraid
accept Ormer's Revenge #295 | Wetlands 38.2 50.9 | Ormer Ironbraid
do Ormer's Revenge #295 | Wetlands 35.1 50.8
turnin Ormer's Revenge #295 | Wetlands 38.2 50.9 | Ormer Ironbraid
accept Ormer's Revenge #296 | Wetlands 38.2 50.9 | Ormer Ironbraid
do Ormer's Revenge #296 | Wetlands 33.3 51.5
accept Highland Hides | Wetlands 8.6 55.7 | James Halloran
turnin Bloom of the Heavens #98208 | Wetlands 7.9 55.8 | Sylessa Duskwhisper
accept Bloom of the Heavens #98209 | Wetlands 7.9 55.8 | Sylessa Duskwhisper
turnin Crocs of the Sky | Wetlands 8.6 55.7 | James Halloran
accept Crimson Crate Delivery | Wetlands 8.6 55.7 | James Halloran
turnin Return the Statuette #286 | Wetlands 8.3 58.6 | Karl Boran
accept Return the Statuette #98189 | Wetlands 8.3 58.6 | Karl Boran
turnin War Banners | Wetlands 9.9 57.5 | Captain Stoutfist
accept Fall of Dun Modr | Wetlands 10.8 55.9 | Harlo Barnaby
accept Nek'rosh's Gambit | Wetlands 9.9 57.5 | Captain Stoutfist
turnin Return the Statuette #98189 | Wetlands 9.9 57.5 | Captain Stoutfist
accept A Friend of the Family #98190 | Wetlands 9.9 57.5 | Captain Stoutfist
turnin Old Habits | Wetlands 9.9 57.5 | Captain Stoutfist
turnin The Cursed Crew | Wetlands 10.9 59.6 | First Mate Fitzsimmons
accept Lifting the Curse | Wetlands 10.9 59.6 | First Mate Fitzsimmons
do Lightforge Ingots | Wetlands 12.4 65.2
turnin Ormer's Revenge #296 | Wetlands 38.2 50.9 | Ormer Ironbraid
turnin Nek'rosh's Gambit | Wetlands 47.5 47.0 | Dragonmaw Catapult
turnin Trying Times | Wetlands 49.4 42.1 | Howin Kindfeather
turnin Razormaw Needling | Wetlands 49.4 42.1 | Howin Kindfeather
accept Death to the Dragonmaw | Wetlands 49.4 42.1 | Howin Kindfeather
turnin Crimson Crate Delivery | Wetlands 49.4 42.1 | Howin Kindfeather
accept Horrors in the Highland | Wetlands 56.4 40.4 | Rethiel the Greenwarden
accept Carnage | Wetlands 56.4 40.4 | Rethiel the Greenwarden
do Death to the Dragonmaw | Wetlands 57.3 43.7
accept Forced Disarmament | Wetlands 58.8 45.2 | Dragonmaw Armaments
do Forced Disarmament | Wetlands 59.2 45.0
do Carnage | Wetlands 56.8 43.0
turnin Carnage | Wetlands 56.4 40.4 | Rethiel the Greenwarden
do Horrors in the Highland | Wetlands 50.5 58.1
accept Fallen in the Fen | Wetlands 47.8 56.2 | Daewyn Songblade
turnin Death to the Dragonmaw | Wetlands 49.4 42.1 | Howin Kindfeather
turnin Horrors in the Highland | Wetlands 56.4 40.4 | Rethiel the Greenwarden
accept Bring Back a Bang | Wetlands 50.0 18.2 | Ashlan Stonesmirk
accept A Dark Threat Looms #274 | Wetlands 50.0 18.2 | Ashlan Stonesmirk
accept The Thandol Span #631 | Wetlands 49.9 18.2 | Rhag Garmason
turnin Fall of Dun Modr | Wetlands 49.8 18.3 | Longbraid the Grim
accept The Dark Iron War | Wetlands 49.7 18.2 | Motley Garmason
do The Dark Iron War | Wetlands 48.0 16.6
turnin The Dark Iron War | Wetlands 49.7 18.2 | Motley Garmason
accept The Fury Runs Deep | Wetlands 49.7 18.2 | Motley Garmason
accept Spark of Freedom | Wetlands 45.7 16.7 | Renegade Fire Elemental
turnin Spark of Freedom | Wetlands 49.8 18.1 | Roggo Harlbarrow
turnin The Thandol Span #631 | Wetlands 51.3 8.0 | Ebenezer Rustlocke's Corpse
accept The Thandol Span #632 | Wetlands 51.3 8.0 | Ebenezer Rustlocke's Corpse
turnin The Thandol Span #632 | Wetlands 49.9 18.2 | Rhag Garmason
accept The Thandol Span #633 | Wetlands 49.9 18.2 | Rhag Garmason
accept A Grim Task | Wetlands 49.8 18.3 | Longbraid the Grim
do A Grim Task | Wetlands 47.0 17.0
do Lifting the Curse | Wetlands 15.4 23.6
turnin Lifting the Curse | Wetlands 14.4 24.0 | Intrepid's Locked Strongbox
accept The Eye of Paleth | Wetlands 14.4 24.0 | Intrepid's Locked Strongbox
turnin Forced Disarmament | Wetlands 9.9 57.5 | Captain Stoutfist
turnin Lightforge Ingots | Wetlands 10.6 60.6 | Glorin Steelbrow
turnin The Eye of Paleth | Wetlands 10.6 60.6 | Glorin Steelbrow
accept Cleansing the Eye | Wetlands 10.6 60.6 | Glorin Steelbrow
accept The Missing Diplomat #1249 | Wetlands 10.6 60.8 | Mikhail
do The Missing Diplomat #1249 | Wetlands 10.5 60.3
turnin The Missing Diplomat #1249 | Wetlands 10.6 60.8 | Mikhail
accept The Missing Diplomat #1250 | Wetlands 10.5 60.3 | Tapoke "Slim" Jahn
turnin The Missing Diplomat #1250 | Wetlands 10.6 60.8 | Mikhail
accept The Missing Diplomat #1264 | Wetlands 10.6 60.8 | Mikhail
accept James Hyal #1302 | Wetlands 10.8 60.4 | Vincent Hyal
accept Fiora Longears | Wetlands 10.0 58.0 | Red Jack Flint
turnin Fallen in the Fen | Redridge Mountains 25.8 46.4 | Dorin Songblade
do The Thandol Span #633 | Arathi Highlands 48.8 88.0
do Bring Back a Bang | Wetlands 59.8 24.7
turnin Bring Back a Bang | Wetlands 50.0 18.2 | Ashlan Stonesmirk
turnin The Thandol Span #633 | Wetlands 49.9 18.2 | Rhag Garmason
accept Plea to the Alliance | Wetlands 49.9 18.2 | Rhag Garmason
turnin A Grim Task | Wetlands 49.8 18.3 | Longbraid the Grim
turnin Plea to the Alliance | Arathi Highlands 45.8 47.6 | Captain Nials
turnin Call of Water #94501 | Loch Modan 41.8 19.0 | Norric Lochthane
turnin A Dark Threat Looms #274 | Loch Modan 46.0 13.6 | Chief Engineer Hinderweir VII
do The Fury Runs Deep | Stormwind City 52.4 70.0
turnin Cleansing the Eye | Stormwind City 50.3 45.5 | Archbishop Benedictus
turnin Blessed Arm | Stormwind City 59.7 33.8 | Grimand Elmore
turnin A Friend of the Family #98190 | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
turnin Fiora Longears | Dustwallow Marsh 66.5 45.2 | Fiora Longears
turnin The Missing Diplomat #1264 | Dustwallow Marsh 68.0 48.7 | Commander Samaul
turnin James Hyal #1302 | Dustwallow Marsh 67.9 48.2 | Clerk Lendry
turnin Bloom of the Heavens #98209 | Darkshore 37.4 40.1 | Thundris Windweaver
accept Defeat Nek'rosh | Wetlands 47.5 47.0 | Dragonmaw Catapult
do Defeat Nek'rosh | Wetlands 53.5 54.7
accept Heartwoven | Wetlands 47.8 56.2 | Ardin Grassman
accept Prehistoric Prism | Wetlands 38.8 52.4 | Prospector Whelgar
accept Understanding Our Present | Wetlands 38.8 52.4 | Prospector Whelgar
do Understanding Our Present | Wetlands 34.5 50.8
turnin Understanding Our Present | Wetlands 38.8 52.4 | Prospector Whelgar
accept Gleaning Our Future | Wetlands 38.8 52.4 | Prospector Whelgar
accept Lost in the Thicket Things | Wetlands 11.9 58.8 | Caitlin Grassman
turnin Heartwoven | Wetlands 11.9 58.8 | Caitlin Grassman
turnin Defeat Nek'rosh | Wetlands 9.9 57.5 | Captain Stoutfist
accept This Land Was Their Land | Wetlands 9.9 57.5 | Captain Stoutfist
accept Stopping the Cycle | Wetlands 49.4 42.1 | Howin Kindfeather
turnin This Land Was Their Land | Wetlands 49.4 42.1 | Howin Kindfeather
turnin The Fury Runs Deep | Wetlands 49.7 18.2 | Motley Garmason
do Gleaning Our Future | Wetlands 50.7 21.1
do Stopping the Cycle | Wetlands 76.1 46.9
turnin Stopping the Cycle | Wetlands 49.4 42.1 | Howin Kindfeather
accept Word to Ironforge | Wetlands 49.4 42.1 | Howin Kindfeather
do Highland Hides | Wetlands 47.8 56.2
do Lost in the Thicket Things | Wetlands 47.8 56.2
do Prehistoric Prism | Wetlands 47.8 56.2
turnin Lost in the Thicket Things | Wetlands 47.8 56.2 | Ardin Grassman
turnin Gleaning Our Future | Wetlands 38.8 52.4 | Prospector Whelgar
accept For Further Study | Wetlands 38.8 52.4 | Prospector Whelgar
turnin Word to Ironforge | Ironforge 39.1 56.2 | King Magni Bronzebeard
turnin Prehistoric Prism | Ironforge 69.9 18.6 | High Explorer Magellas
turnin For Further Study | Ironforge 77.5 11.8 | Historian Karnik
accept Aeonas's Secret Refuge | Wetlands 8.1 58.6 | Harold Riggs
do Aeonas's Secret Refuge | Wetlands 9.6 62.2
turnin Aeonas's Secret Refuge | Dun Morogh 11.4 75.7 | Slain Scarlet Crusader
turnin Highland Hides | Wetlands 8.6 55.7 | James Halloran
accept Your First Horse #97171 | Wetlands 8.6 54.3 | Unger Statforth
do Your First Horse #97171 | Wetlands 8.2 54.4
turnin Your First Horse #97171 | Wetlands 8.6 54.3 | Unger Statforth
]==] },
{ name = "Teldrassil 3-48 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Teldrassil (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Balance of Nature #456 | Teldrassil 58.7 44.3 | Conservator Ilthalaine
do The Balance of Nature #456 | Teldrassil 59.0 44.4
accept The Woodland Protector #458 | Teldrassil 59.9 42.5 | Melithar Staghelm
accept A Good Friend | Teldrassil 60.9 42.0 | Dirania Silvershine
accept Dolanaar Delivery | Teldrassil 61.2 47.6 | Porthannius
accept The Emerald Dreamcatcher | Teldrassil 55.6 57.0 | Tallonkai Swiftroot
turnin Dolanaar Delivery | Teldrassil 55.6 59.8 | Innkeeper Keldamyr
accept Recipe of the Kaldorei | Teldrassil 57.1 61.3 | Zarrin
do Recipe of the Kaldorei | Teldrassil 60.2 59.5
do The Emerald Dreamcatcher | Teldrassil 68.0 59.6
turnin Recipe of the Kaldorei | Teldrassil 57.1 61.3 | Zarrin
turnin The Emerald Dreamcatcher | Teldrassil 55.6 57.0 | Tallonkai Swiftroot
accept Ferocitas the Dream Eater | Teldrassil 55.6 57.0 | Tallonkai Swiftroot
do Ferocitas the Dream Eater | Teldrassil 68.8 52.4
turnin The Balance of Nature #456 | Teldrassil 58.7 44.3 | Conservator Ilthalaine
accept Verdant Sigil | Teldrassil 58.7 44.3 | Conservator Ilthalaine
accept Hallowed Sigil | Teldrassil 58.7 44.3 | Conservator Ilthalaine
accept Encrypted Sigil | Teldrassil 58.7 44.3 | Conservator Ilthalaine
accept Etched Sigil | Teldrassil 58.7 44.3 | Conservator Ilthalaine
accept Simple Sigil | Teldrassil 58.7 44.3 | Conservator Ilthalaine
turnin The Woodland Protector #458 | Teldrassil 57.8 45.2 | Tarindrella
accept Nature's Call | Teldrassil 57.8 45.2 | Tarindrella
accept The Balance of Nature #457 | Teldrassil 58.7 44.3 | Conservator Ilthalaine
accept The Woodland Protector #459 | Teldrassil 57.8 45.2 | Tarindrella
accept Webwood Venom | Teldrassil 57.8 41.6 | Gilshalan Windwalker
do The Balance of Nature #457 | Teldrassil 56.4 36.9
do Webwood Venom | Teldrassil 57.2 32.3
turnin A Good Friend | Teldrassil 54.6 33.0 | Iverron
accept A Friend in Need | Teldrassil 54.6 33.0 | Iverron
turnin Webwood Venom | Teldrassil 57.8 41.6 | Gilshalan Windwalker
accept Webwood Egg | Teldrassil 57.8 41.6 | Gilshalan Windwalker
do Webwood Egg | Teldrassil 57.0 26.5
turnin Webwood Egg | Teldrassil 57.8 41.6 | Gilshalan Windwalker
accept Tenaron's Summons | Teldrassil 57.8 41.6 | Gilshalan Windwalker
turnin Verdant Sigil | Teldrassil 58.6 40.3 | Mardant Strongoak
turnin Etched Sigil | Teldrassil 58.7 40.4 | Ayanna Everstride
turnin Tenaron's Summons | Teldrassil 59.1 39.4 | Tenaron Stormgrip
accept Crown of the Earth #921 | Teldrassil 59.1 39.4 | Tenaron Stormgrip
turnin Encrypted Sigil | Teldrassil 59.6 38.7 | Frahun Shadewhisper
turnin Simple Sigil | Teldrassil 59.6 38.4 | Alyissia
do Crown of the Earth #921 | Teldrassil 60.0 33.0
turnin A Friend in Need | Teldrassil 60.9 42.0 | Dirania Silvershine
accept Iverron's Antidote #3521 | Teldrassil 60.9 42.0 | Dirania Silvershine
turnin Hallowed Sigil | Teldrassil 59.2 40.4 | Shanda
turnin Crown of the Earth #921 | Teldrassil 59.1 39.4 | Tenaron Stormgrip
accept Crown of the Earth #928 | Teldrassil 59.1 39.4 | Tenaron Stormgrip
accept The Adventurer #96630 | Teldrassil 59.1 39.6 | Lost Journal
do Iverron's Antidote #3521 | Teldrassil 57.7 37.5
do The Woodland Protector #459 | Teldrassil 55.9 45.2
do Nature's Call | Teldrassil 55.0 44.2
turnin Ferocitas the Dream Eater | Teldrassil 55.6 57.0 | Tallonkai Swiftroot
accept Garments of the Moon | Teldrassil 55.6 56.8 | Laurna Morninglight
accept Denalan's Earth | Teldrassil 56.1 57.7 | Syral Bladeleaf
accept A Troubling Breeze | Teldrassil 56.0 57.3 | Athridas Bearmantle
accept Soft Saber Pelts | Teldrassil 55.5 57.2 | Aldia
accept Twisted Hatred #932 | Teldrassil 55.6 57.0 | Tallonkai Swiftroot
turnin Crown of the Earth #928 | Teldrassil 56.1 61.7 | Corithras Moonrage
accept Crown of the Earth #929 | Teldrassil 56.1 61.7 | Corithras Moonrage
accept The Lost Runner | Teldrassil 56.0 59.5 | Sentinel Kyra Starsong
turnin The Adventurer #96630 | Teldrassil 57.6 56.6 | Lyreena Duskblade
accept The Great Outdoors #96606 | Teldrassil 57.6 56.6 | Lyreena Duskblade
do The Great Outdoors #96606 | Teldrassil 57.7 56.7
turnin The Great Outdoors #96606 | Teldrassil 57.6 56.6 | Lyreena Duskblade
accept Camping 101: Tailoring #97950 | Teldrassil 57.6 56.6 | Lyreena Duskblade
accept Camping 101: Skinning #97949 | Teldrassil 57.6 56.6 | Lyreena Duskblade
accept Camping 101: Mining #97948 | Teldrassil 57.6 56.6 | Lyreena Duskblade
accept Camping 101: Leatherworking #97946 | Teldrassil 57.6 56.6 | Lyreena Duskblade
accept Camping 101: Herbalism #97944 | Teldrassil 57.6 56.6 | Lyreena Duskblade
accept Camping 101: Fishing #97943 | Teldrassil 57.6 56.6 | Lyreena Duskblade
accept Camping 101: First Aid #97942 | Teldrassil 57.6 56.6 | Lyreena Duskblade
accept Camping 101: Engineering #97941 | Teldrassil 57.6 56.6 | Lyreena Duskblade
accept Camping 101: Enchanting #97940 | Teldrassil 57.6 56.6 | Lyreena Duskblade
accept Camping 101: Blacksmithing #97939 | Teldrassil 57.6 56.6 | Lyreena Duskblade
accept Camping 101: Alchemy #97938 | Teldrassil 57.6 56.6 | Lyreena Duskblade
accept Camping 101: Cooking #96634 | Teldrassil 57.6 56.6 | Lyreena Duskblade
accept Zenn's Bidding | Teldrassil 60.4 56.2 | Zenn Foulhoof
do Zenn's Bidding | Teldrassil 60.9 54.5
accept Oakenscowl | Teldrassil 60.9 68.5 | Denalan
turnin Denalan's Earth | Teldrassil 60.9 68.5 | Denalan
accept Timberling Seeds | Teldrassil 60.9 68.5 | Denalan
accept Timberling Sprouts | Teldrassil 60.9 68.5 | Denalan
do Timberling Sprouts | Teldrassil 62.2 68.4
do Timberling Seeds | Teldrassil 60.7 71.3
turnin Timberling Sprouts | Teldrassil 60.9 68.5 | Denalan
turnin Timberling Seeds | Teldrassil 60.9 68.5 | Denalan
accept Rellian Greenspyre | Teldrassil 60.9 68.5 | Denalan
do Soft Saber Pelts | Teldrassil 62.1 60.1
do Crown of the Earth #929 | Teldrassil 63.4 58.1
turnin A Troubling Breeze | Teldrassil 66.3 58.5 | Gaerolas Talvethren
accept Gnarlpine Corruption | Teldrassil 66.3 58.5 | Gaerolas Talvethren
turnin Zenn's Bidding | Teldrassil 60.4 56.2 | Zenn Foulhoof
do Twisted Hatred #932 | Teldrassil 51.2 50.8
accept The Sleeping Druid | Teldrassil 44.9 61.6 | Oben Rageclaw
accept Escaping Ban'ethil | Teldrassil 44.7 58.9 | Sentinel Lynessa Duskblossom
do The Sleeping Druid | Teldrassil 43.7 60.5
do Escaping Ban'ethil | Teldrassil 43.1 51.6
do Camping 101: Skinning #97949 | Teldrassil 42.1 50.0
turnin Camping 101: Skinning #97949 | Teldrassil 42.1 50.0 | Radnaal Maneweaver
do Camping 101: Leatherworking #97946 | Teldrassil 41.9 49.4
turnin Camping 101: Leatherworking #97946 | Teldrassil 41.9 49.4 | Nadyia Maneweaver
turnin The Lost Runner | Teldrassil 37.5 36.8 | Sentinel Eralya Leafshadow
accept Not Dead Yet | Teldrassil 37.5 36.8 | Sentinel Eralya Leafshadow
accept Bounty: Gnarlpine Furbolg | Teldrassil 40.5 50.7 | Sentinel Shayla Nightbreeze
do Bounty: Gnarlpine Furbolg | Teldrassil 45.2 57.8
accept The Road to Darnassus | Teldrassil 52.9 57.2 | Moon Priestess Amara
turnin Soft Saber Pelts | Teldrassil 55.5 57.2 | Aldia
turnin Gnarlpine Corruption | Teldrassil 56.0 57.3 | Athridas Bearmantle
turnin Twisted Hatred #932 | Teldrassil 55.6 57.0 | Tallonkai Swiftroot
accept Twisted Hatred #98403 | Teldrassil 55.6 57.0 | Tallonkai Swiftroot
do Camping 101: First Aid #97942 | Teldrassil 55.3 56.8
turnin Camping 101: First Aid #97942 | Teldrassil 55.3 56.8 | Byancie
turnin Not Dead Yet | Teldrassil 55.3 56.8 | Byancie
accept The Relics of Wakening | Teldrassil 56.0 57.3 | Athridas Bearmantle
accept The Great Tree Provides | Teldrassil 55.3 56.8 | Byancie
accept The Sisterhood of Elune | Teldrassil 55.6 56.8 | Laurna Morninglight
do The Great Tree Provides | Teldrassil 55.3 57.2
do Garments of the Moon | Teldrassil 57.2 63.5
do The Road to Darnassus | Teldrassil 48.5 54.1
do The Relics of Wakening | Teldrassil 45.6 57.4
turnin The Sleeping Druid | Teldrassil 44.9 61.6 | Oben Rageclaw
accept Druid of the Claw | Teldrassil 44.9 61.6 | Oben Rageclaw
do Druid of the Claw | Teldrassil 45.5 58.6
turnin Druid of the Claw | Teldrassil 44.9 61.6 | Oben Rageclaw
turnin The Road to Darnassus | Teldrassil 52.9 57.2 | Moon Priestess Amara
turnin The Great Tree Provides | Teldrassil 55.3 56.8 | Byancie
turnin Garments of the Moon | Teldrassil 55.6 56.8 | Laurna Morninglight
turnin The Relics of Wakening | Teldrassil 56.0 57.3 | Athridas Bearmantle
accept Easing Suffering | Teldrassil 55.3 56.8 | Byancie
accept Ursal the Mauler | Teldrassil 56.0 57.3 | Athridas Bearmantle
accept Seek Redemption! | Teldrassil 56.0 59.5 | Sentinel Kyra Starsong
turnin Crown of the Earth #929 | Teldrassil 56.1 61.7 | Corithras Moonrage
turnin Escaping Ban'ethil | Teldrassil 56.0 59.5 | Sentinel Kyra Starsong
accept Crown of the Earth #933 | Teldrassil 56.1 61.7 | Corithras Moonrage
do Seek Redemption! | Teldrassil 56.9 63.8
do Oakenscowl | Teldrassil 53.8 75.1
accept The Glowing Fruit | Teldrassil 42.6 76.2 | Strange Fruited Plant
do Ursal the Mauler | Teldrassil 38.8 79.8
do Crown of the Earth #933 | Teldrassil 42.4 67.1
turnin Bounty: Gnarlpine Furbolg | Teldrassil 40.5 50.7 | Sentinel Shayla Nightbreeze
accept The Enchanted Glade | Teldrassil 38.3 34.4 | Sentinel Arynia Cloudsbreak
do The Enchanted Glade | Teldrassil 36.0 37.8
accept Mist | Teldrassil 31.5 31.6 | Mist
do Camping 101: Enchanting #97940 | Teldrassil 36.7 34.2
turnin Camping 101: Enchanting #97940 | Teldrassil 36.7 34.2 | Alanna Raveneye
turnin The Enchanted Glade | Teldrassil 38.3 34.4 | Sentinel Arynia Cloudsbreak
accept Darkness in the Glade | Teldrassil 38.3 34.4 | Sentinel Arynia Cloudsbreak
do Mist | Teldrassil 38.3 34.4
do Darkness in the Glade | Teldrassil 35.0 39.3
accept The Shimmering Frond | Teldrassil 34.6 28.8 | Strange Fronded Plant
turnin Mist | Teldrassil 38.3 34.4 | Sentinel Arynia Cloudsbreak
turnin Darkness in the Glade | Teldrassil 38.3 34.4 | Sentinel Arynia Cloudsbreak
accept The Oracle Tree | Teldrassil 38.3 34.4 | Sentinel Arynia Cloudsbreak
turnin The Oracle Tree | Teldrassil 37.0 34.0 | Oracle Tree Bark
accept Teldrassil | Teldrassil 37.0 34.0 | Oracle Tree Bark
turnin Easing Suffering | Teldrassil 37.5 36.8 | Sentinel Eralya Leafshadow
accept Elanaria | Teldrassil 52.9 57.2 | Moon Priestess Amara
accept Confounding Flash #94823 | Teldrassil 55.6 56.8 | Laurna Morninglight
accept Divine Grace #94775 | Teldrassil 55.6 56.8 | Laurna Morninglight
accept Desperate Prayer #5636 | Teldrassil 55.6 56.8 | Laurna Morninglight
accept Returning Home #5629 | Teldrassil 55.6 56.8 | Laurna Morninglight
turnin Ursal the Mauler | Teldrassil 56.0 57.3 | Athridas Bearmantle
accept Taming the Beast #6063 | Teldrassil 56.7 59.5 | Dazalar
accept The Apple Falls | Teldrassil 56.4 60.1 | Jannok Breezesong
do Camping 101: Cooking #96634 | Teldrassil 57.1 61.3
turnin Camping 101: Cooking #96634 | Teldrassil 57.1 61.3 | Zarrin
accept Heeding the Call #5925 | Teldrassil 56.0 61.6 | Kal
turnin Crown of the Earth #933 | Teldrassil 56.1 61.7 | Corithras Moonrage
accept Crown of the Earth #7383 | Teldrassil 56.1 61.7 | Corithras Moonrage
do Camping 101: Alchemy #97938 | Teldrassil 57.6 60.8
turnin Camping 101: Alchemy #97938 | Teldrassil 57.6 60.8 | Cyndra Kindwhisper
do Camping 101: Herbalism #97944 | Teldrassil 57.7 60.6
turnin Camping 101: Herbalism #97944 | Teldrassil 57.7 60.6 | Malorne Bladeleaf
do Taming the Beast #6063 | Teldrassil 60.2 59.5
turnin Seek Redemption! | Teldrassil 60.4 56.2 | Zenn Foulhoof
turnin The Woodland Protector #459 | Teldrassil 57.8 45.2 | Tarindrella
turnin Nature's Call | Teldrassil 57.8 45.2 | Tarindrella
turnin The Balance of Nature #457 | Teldrassil 58.7 44.3 | Conservator Ilthalaine
turnin Iverron's Antidote #3521 | Teldrassil 60.9 42.0 | Dirania Silvershine
accept Iverron's Antidote #3522 | Teldrassil 60.9 42.0 | Dirania Silvershine
accept In Favor of Elune | Teldrassil 59.2 40.4 | Shanda
turnin Iverron's Antidote #3522 | Teldrassil 54.6 33.0 | Iverron
do Crown of the Earth #7383 | Teldrassil 38.4 34.1
do Twisted Hatred #98403 | Teldrassil 50.2 54.0
turnin In Favor of Elune | Teldrassil 55.6 56.8 | Laurna Morninglight
turnin Twisted Hatred #98403 | Teldrassil 55.6 57.0 | Tallonkai Swiftroot
turnin Taming the Beast #6063 | Teldrassil 56.7 59.5 | Dazalar
accept Taming the Beast #6101 | Teldrassil 56.7 59.5 | Dazalar
accept Erion Shadewhisper | Teldrassil 56.4 60.1 | Jannok Breezesong
turnin Crown of the Earth #7383 | Teldrassil 56.1 61.7 | Corithras Moonrage
accept Crown of the Earth #935 | Teldrassil 56.1 61.7 | Corithras Moonrage
accept Planting the Heart | Teldrassil 60.9 68.5 | Denalan
turnin Oakenscowl | Teldrassil 60.9 68.5 | Denalan
turnin The Glowing Fruit | Teldrassil 60.9 68.5 | Denalan
turnin The Shimmering Frond | Teldrassil 60.9 68.5 | Denalan
turnin Planting the Heart | Teldrassil 60.8 68.6 | Denalan's Planter
accept The Sprouted Fronds | Teldrassil 60.8 68.6 | Sprouted Frond
turnin The Sprouted Fronds | Teldrassil 60.8 68.6 | Sprouted Frond
do Taming the Beast #6101 | Teldrassil 53.9 72.5
turnin Taming the Beast #6101 | Teldrassil 56.7 59.5 | Dazalar
accept Taming the Beast #6102 | Teldrassil 56.7 59.5 | Dazalar
do Taming the Beast #6102 | Teldrassil 64.2 69.2
turnin Taming the Beast #6102 | Teldrassil 56.7 59.5 | Dazalar
accept Training the Beast #6103 | Teldrassil 56.7 59.5 | Dazalar
turnin Training the Beast #6103 | Darnassus 40.4 8.6 | Jocaste
turnin Heeding the Call #5925 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
turnin Teldrassil | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
turnin Crown of the Earth #935 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
turnin Rellian Greenspyre | Darnassus 38.2 21.6 | Rellian Greenspyre
turnin The Apple Falls | Darnassus 37.0 21.9 | Syurna
turnin Erion Shadewhisper | Darnassus 34.5 25.9 | Erion Shadewhisper
turnin The Sisterhood of Elune | Darnassus 28.9 45.8 | Sister Aquinne
turnin Returning Home #5629 | Darnassus 39.5 81.2 | Priestess Alathea
do Camping 101: Fishing #97943 | Darnassus 47.9 56.6
turnin Camping 101: Fishing #97943 | Darnassus 47.9 56.6 | Astaia
turnin Elanaria | Darnassus 57.3 34.6 | Elanaria
do Camping 101: Tailoring #97950 | Darnassus 63.6 21.2
turnin Camping 101: Tailoring #97950 | Darnassus 63.6 21.2 | Trianna
accept Feralas: A History | Teldrassil 55.2 91.5 | Feralas: A History
accept Moontouched Wildkin | Teldrassil 55.5 92.0 | Erelas Ambersky
accept Return to Troyas | Teldrassil 55.4 92.2 | Daryn Lightwind
turnin Feralas: A History | Teldrassil 55.4 92.2 | Daryn Lightwind
accept The Borrower | Teldrassil 55.4 92.2 | Daryn Lightwind
accept The Bounty of Teldrassil | Teldrassil 56.3 92.4 | Nessa Shadowsong
turnin The Bounty of Teldrassil | Teldrassil 58.4 94.0 | Vesprystus
accept Flight to Auberdine | Teldrassil 58.4 94.0 | Vesprystus
turnin Return to Troyas | Feralas 31.8 45.5 | Troyas Moonbreeze
turnin Flight to Auberdine | Darkshore 36.8 44.3 | Laird
do Camping 101: Engineering #97941 | Darkshore 38.3 41.1
turnin Camping 101: Engineering #97941 | Darkshore 38.3 41.1 | Jenna Lemkenilli
do Camping 101: Mining #97948 | Darkshore 38.2 41.0
turnin Camping 101: Mining #97948 | Darkshore 38.2 41.0 | Kurdram Stonehammer
do Camping 101: Blacksmithing #97939 | Darkshore 38.1 41.1
turnin Camping 101: Blacksmithing #97939 | Darkshore 38.1 41.1 | Elisa Steelhand
turnin The Borrower | Tanaris 52.4 26.9 | Curgle Cranklehop
accept Wildkin of Elune | Teldrassil 55.5 92.0 | Erelas Ambersky
accept Starfall | Teldrassil 55.4 92.2 | Daryn Lightwind
turnin Wildkin of Elune | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
do Moontouched Wildkin | Winterspring 45.2 44.2
turnin Starfall | Winterspring 52.0 30.4 | Wynd Nightchaser
turnin Moontouched Wildkin | Teldrassil 55.5 92.0 | Erelas Ambersky
accept Find Ranshalla | Teldrassil 55.5 92.0 | Erelas Ambersky
# From here on it's outside Teldrassil: do these on your way out.
turnin Find Ranshalla | Winterspring 63.1 59.5 | Ranshalla
turnin Confounding Flash #94823 | Dun Morogh 55.0 22.4 | High Priestess Mims
turnin Divine Grace #94775 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin Desperate Prayer #5636 | Stormwind City 49.5 44.6 | High Priestess Laurena
]==] },
{ name = "Darkshore 12-21 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Darkshore (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept How Big a Threat? #984 | Darkshore 39.4 43.5 | Terenthis
accept Plagued Lands | Darkshore 38.8 43.4 | Tharnariun Treetender
accept Easy Strider Living | Darkshore 37.7 40.7 | Alanndarian Nightsong
accept Bashal'Aran #954 | Darkshore 37.4 40.1 | Thundris Windweaver
accept Tools of the Highborne | Darkshore 37.4 40.1 | Thundris Windweaver
accept Gaffer Jacks | Darkshore 37.0 44.1 | Wizbang Cranktoggle
accept Buzzbox 827 | Darkshore 37.0 44.1 | Wizbang Cranktoggle
accept WANTED: Jai'vhanel | Darkshore 37.2 44.2 | WANTED: Murkdeep!
accept Return to Nessa | Darkshore 36.8 44.3 | Laird
accept Washed Ashore #3524 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
accept The Family and the Fishing Pole | Darkshore 36.1 44.9 | Gubber Blump
accept For Love Eternal | Darkshore 35.7 43.7 | Cerellean Whiteclaw
do Gaffer Jacks | Darkshore 35.7 44.7
do The Family and the Fishing Pole | Darkshore 35.7 44.7
do Buzzbox 827 | Darkshore 35.9 48.3
do Washed Ashore #3524 | Darkshore 36.4 50.9
do How Big a Threat? #984 | Darkshore 39.9 53.9
do Plagued Lands | Darkshore 38.7 58.9
accept The Fall of Ameth'Aran | Darkshore 40.3 59.7 | Sentinel Tysha Moonblade
do The Fall of Ameth'Aran | Darkshore 43.3 58.7
do Tools of the Highborne | Darkshore 41.7 60.8
do For Love Eternal | Darkshore 41.8 60.7
do WANTED: Jai'vhanel | Darkshore 44.6 58.6
do Bashal'Aran #954 | Darkshore 44.3 36.4
turnin Bashal'Aran #954 | Darkshore 44.2 36.3 | Asterion
accept Bashal'Aran #955 | Darkshore 44.2 36.3 | Asterion
do Bashal'Aran #955 | Darkshore 44.8 36.2
turnin Bashal'Aran #955 | Darkshore 44.2 36.3 | Asterion
accept Bashal'Aran #956 | Darkshore 44.2 36.3 | Asterion
do Bashal'Aran #956 | Darkshore 45.5 36.5
turnin Bashal'Aran #956 | Darkshore 44.2 36.3 | Asterion
accept Bashal'Aran #957 | Darkshore 44.2 36.3 | Asterion
turnin Plagued Lands | Darkshore 38.8 43.4 | Tharnariun Treetender
turnin WANTED: Jai'vhanel | Darkshore 37.7 43.4 | Sentinel Glynda Nal'Shea
accept The Red Crystal | Darkshore 37.7 43.4 | Sentinel Glynda Nal'Shea
accept Cleansing of the Infected | Darkshore 38.8 43.4 | Tharnariun Treetender
accept Cave Mushrooms | Darkshore 37.3 43.6 | Barithras Moonshade
turnin Gaffer Jacks | Darkshore 37.0 44.1 | Wizbang Cranktoggle
accept Electropellers | Darkshore 37.0 44.1 | Wizbang Cranktoggle
turnin The Family and the Fishing Pole | Darkshore 36.1 44.9 | Gubber Blump
turnin Buzzbox 827 | Darkshore 36.6 46.3 | Buzzbox 827
turnin Washed Ashore #3524 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
accept Buzzbox 411 | Darkshore 36.6 46.3 | Buzzbox 827
accept Washed Ashore #4681 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
do Buzzbox 411 | Darkshore 34.9 52.7
do Washed Ashore #4681 | Darkshore 31.8 46.3
turnin For Love Eternal | Darkshore 35.7 43.7 | Cerellean Whiteclaw
turnin Tools of the Highborne | Darkshore 37.4 40.1 | Thundris Windweaver
accept Deep Ocean, Vast Sea | Darkshore 38.1 41.2 | Gorbold Steelhand
accept Expanding Horizons | Darkshore 37.4 40.1 | Thundris Windweaver
do Deep Ocean, Vast Sea | Darkshore 38.2 28.8
turnin Buzzbox 411 | Darkshore 42.0 28.6 | Buzzbox 411
accept Buzzbox 323 | Darkshore 42.0 28.6 | Buzzbox 411
do Buzzbox 323 | Darkshore 44.6 24.8
turnin Buzzbox 323 | Darkshore 51.3 24.6 | Buzzbox 323
accept Buzzbox 525 | Darkshore 51.3 24.6 | Buzzbox 323
do Cleansing of the Infected | Darkshore 48.6 35.2
do Electropellers | Darkshore 53.3 32.4
do Cave Mushrooms | Darkshore 55.1 34.6
do Buzzbox 525 | Darkshore 51.5 38.3
do The Red Crystal | Darkshore 47.2 48.7
turnin The Red Crystal | Darkshore 37.7 43.4 | Sentinel Glynda Nal'Shea
turnin Cleansing of the Infected | Darkshore 38.8 43.4 | Tharnariun Treetender
accept As Water Cascades | Darkshore 37.7 43.4 | Sentinel Glynda Nal'Shea
turnin Cave Mushrooms | Darkshore 37.3 43.6 | Barithras Moonshade
accept Onu | Darkshore 37.3 43.6 | Barithras Moonshade
turnin How Big a Threat? #984 | Darkshore 39.4 43.5 | Terenthis
accept How Big a Threat? #985 | Darkshore 39.4 43.5 | Terenthis
accept Thundris Windweaver | Darkshore 39.4 43.5 | Terenthis
accept Tharnariun's Hope | Darkshore 38.8 43.4 | Tharnariun Treetender
accept The Tower of Althalaxx #965 | Darkshore 39.0 43.6 | Sentinel Elissa Starbreeze
do As Water Cascades | Darkshore 37.8 44.0
do How Big a Threat? #985 | Darkshore 39.6 53.1
turnin The Fall of Ameth'Aran | Darkshore 40.3 59.7 | Sentinel Tysha Moonblade
do Bashal'Aran #957 | Darkshore 42.4 61.8
turnin As Water Cascades | Darkshore 47.3 48.7 | Mysterious Red Crystal
accept The Fragments Within | Darkshore 47.3 48.7 | Mysterious Red Crystal
do Tharnariun's Hope | Darkshore 51.5 38.3
turnin Bashal'Aran #957 | Darkshore 44.2 36.3 | Asterion
turnin How Big a Threat? #985 | Darkshore 39.4 43.5 | Terenthis
turnin Tharnariun's Hope | Darkshore 38.8 43.4 | Tharnariun Treetender
accept A Lost Master #986 | Darkshore 39.4 43.5 | Terenthis
turnin Deep Ocean, Vast Sea | Darkshore 38.1 41.2 | Gorbold Steelhand
accept Gathering the Cure #6123 | Darkshore 37.7 40.7 | Alanndarian Nightsong
turnin Thundris Windweaver | Darkshore 37.4 40.1 | Thundris Windweaver
accept The Cliffspring River | Darkshore 37.4 40.1 | Thundris Windweaver
accept The Absent Minded Prospector #729 | Darkshore 37.4 41.8 | Archaeologist Hollee
turnin Electropellers | Darkshore 37.0 44.1 | Wizbang Cranktoggle
turnin Washed Ashore #4681 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
accept Fruit of the Sea | Darkshore 36.1 44.9 | Gubber Blump
accept WANTED: Murkdeep! | Darkshore 37.2 44.2 | WANTED: Murkdeep!
accept Beached Sea Creature #4723 | Darkshore 41.9 31.5 | Beached Sea Creature
do Easy Strider Living | Darkshore 43.9 29.3
do The Cliffspring River | Darkshore 50.8 25.6
turnin The Tower of Althalaxx #965 | Darkshore 55.0 24.9 | Balthule Shadowstrike
accept The Tower of Althalaxx #966 | Darkshore 55.0 24.9 | Balthule Shadowstrike
do The Tower of Althalaxx #966 | Darkshore 55.0 27.7
turnin The Tower of Althalaxx #966 | Darkshore 55.0 24.9 | Balthule Shadowstrike
accept The Tower of Althalaxx #967 | Darkshore 55.0 24.9 | Balthule Shadowstrike
accept Gyromast's Retrieval | Darkshore 56.7 13.5 | Gelkak Gyromast
do Gyromast's Retrieval | Darkshore 56.4 12.5
do A Lost Master #986 | Darkshore 61.0 11.9
turnin Gyromast's Retrieval | Darkshore 56.7 13.5 | Gelkak Gyromast
accept Gyromast's Revenge | Darkshore 56.7 13.5 | Gelkak Gyromast
accept Beached Sea Turtle #4725 | Darkshore 44.2 20.6 | Beached Sea Turtle
do Fruit of the Sea | Darkshore 44.8 21.8
do Gathering the Cure #6123 | Darkshore 41.4 39.5
turnin A Lost Master #986 | Darkshore 39.4 43.5 | Terenthis
accept A Lost Master #993 | Darkshore 39.4 43.5 | Terenthis
turnin The Fragments Within | Darkshore 37.7 43.4 | Sentinel Glynda Nal'Shea
turnin Beached Sea Creature #4723 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
turnin Beached Sea Turtle #4725 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
turnin Fruit of the Sea | Darkshore 36.1 44.9 | Gubber Blump
accept Beached Sea Turtle #4722 | Darkshore 37.1 62.2 | Beached Sea Turtle
accept Beached Sea Creature #4728 | Darkshore 36.0 70.9 | Beached Sea Creature
do WANTED: Murkdeep! | Darkshore 36.4 76.5
turnin Buzzbox 525 | Darkshore 41.4 80.6 | Buzzbox 525
turnin Onu | Darkshore 43.6 76.3 | Onu
accept The Master's Glaive | Darkshore 43.6 76.3 | Onu
accept The Sleeper Has Awakened | Darkshore 44.4 76.4 | Kerlonian Evershade
turnin The Absent Minded Prospector #729 | Darkshore 35.7 83.7 | Prospector Remtravel
accept The Absent Minded Prospector #731 | Darkshore 35.7 83.7 | Prospector Remtravel
do The Absent Minded Prospector #731 | Darkshore 35.7 84.0
do The Master's Glaive | Darkshore 38.5 86.4
turnin The Master's Glaive | Darkshore 38.6 86.2 | Scrying Bowl
accept The Twilight Camp | Darkshore 38.6 86.2 | Scrying Bowl
turnin The Twilight Camp | Darkshore 38.5 86.0 | Twilight Tome
accept It's All Fun and Games Until... | Darkshore 38.5 86.0 | Twilight Tome
accept Return to Onu | Darkshore 38.5 86.0 | Twilight Tome
do It's All Fun and Games Until... | Darkshore 38.6 86.3
accept Therylune's Escape | Darkshore 38.6 87.3 | Therylune
do Therylune's Escape | Darkshore 40.5 87.1
do The Sleeper Has Awakened | Darkshore 42.0 90.5
accept One Shot.  One Kill. | Darkshore 45.9 90.3 | Sentinel Aynasha
do One Shot.  One Kill. | Darkshore 45.9 90.4
turnin A Lost Master #993 | Darkshore 45.0 85.3 | Volcor
accept Escape Through Stealth | Darkshore 45.0 85.3 | Volcor
accept Escape Through Force | Darkshore 45.0 85.3 | Volcor
do Escape Through Stealth | Darkshore 44.6 85.0
do Escape Through Force | Darkshore 41.9 81.8
turnin Return to Onu | Darkshore 43.6 76.3 | Onu
accept Mathystra Relics | Darkshore 43.6 76.3 | Onu
accept Swelling Forces | Darkshore 43.8 76.5 | Arbal
turnin Beached Sea Turtle #4722 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
turnin Beached Sea Creature #4728 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
turnin WANTED: Murkdeep! | Darkshore 37.7 43.4 | Sentinel Glynda Nal'Shea
turnin Gathering the Cure #6123 | Darkshore 37.7 40.7 | Alanndarian Nightsong
accept Curing the Sick #6124 | Darkshore 37.7 40.7 | Alanndarian Nightsong
turnin Easy Strider Living | Darkshore 37.7 40.7 | Alanndarian Nightsong
turnin The Cliffspring River | Darkshore 37.4 40.1 | Thundris Windweaver
turnin It's All Fun and Games Until... | Darkshore 37.4 40.1 | Thundris Windweaver
turnin The Absent Minded Prospector #731 | Darkshore 37.4 41.8 | Archaeologist Hollee
accept The Blackwood Corrupted | Darkshore 37.4 40.1 | Thundris Windweaver
accept The Absent Minded Prospector #741 | Darkshore 37.4 41.8 | Archaeologist Hollee
accept Unrequited Love | Darkshore 37.4 41.8 | Archaeologist Hollee
accept Researching the Corruption | Darkshore 38.3 43.0 | Gershala Nightwhisper
turnin Escape Through Stealth | Darkshore 39.4 43.5 | Terenthis
turnin Escape Through Force | Darkshore 39.4 43.5 | Terenthis
accept Trek to Ashenvale | Darkshore 39.3 43.5 | Sentinel Selarin
do Curing the Sick #6124 | Darkshore 43.8 41.4
do The Blackwood Corrupted | Darkshore 52.5 33.4
do Mathystra Relics | Darkshore 56.7 22.5
do Swelling Forces | Darkshore 57.3 21.8
do Gyromast's Revenge | Darkshore 55.8 18.3
turnin Gyromast's Revenge | Darkshore 56.7 13.5 | Gelkak Gyromast
accept Beached Sea Turtle #4727 | Darkshore 53.1 18.1 | Beached Sea Turtle
turnin The Blackwood Corrupted | Darkshore 37.4 40.1 | Thundris Windweaver
turnin Beached Sea Turtle #4727 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
accept Beached Sea Creature #4730 | Darkshore 32.7 80.8 | Beached Sea Creature
accept Beached Sea Turtle #4731 | Darkshore 31.7 83.7 | Beached Sea Turtle
turnin Mathystra Relics | Darkshore 43.6 76.3 | Onu
turnin Swelling Forces | Darkshore 43.8 76.5 | Arbal
turnin Beached Sea Creature #4730 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
turnin Beached Sea Turtle #4731 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
turnin Curing the Sick #6124 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Return to Nessa | Teldrassil 56.3 92.4 | Nessa Shadowsong
turnin The Absent Minded Prospector #741 | Darnassus 31.2 84.5 | Chief Archaeologist Greywhisker
turnin Therylune's Escape | Ashenvale 22.6 51.9 | Therysil
turnin One Shot.  One Kill. | Ashenvale 26.6 36.7 | Sentinel Onaeya
turnin The Tower of Althalaxx #967 | Ashenvale 26.2 38.7 | Delgren the Purifier
turnin The Sleeper Has Awakened | Ashenvale 27.3 35.6 | Liladris Moonriver
do Researching the Corruption | Darkshore 31.2 92.6
accept Beached Sea Creature #4733 | Darkshore 31.3 87.4 | Beached Sea Creature
accept Beached Sea Turtle #4732 | Darkshore 31.2 85.6 | Beached Sea Turtle
turnin Beached Sea Creature #4733 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
turnin Beached Sea Turtle #4732 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
accept Holy Diver | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
turnin Researching the Corruption | Darkshore 38.3 43.0 | Gershala Nightwhisper
accept The Tower of Althalaxx #1143 | Darkshore 55.0 24.9 | Balthule Shadowstrike
accept A Strange Artifact | Darkshore 56.2 26.4 | Strange Orb
do The Tower of Althalaxx #1143 | Darkshore 56.0 26.3
turnin The Tower of Althalaxx #1143 | Darkshore 55.0 24.9 | Balthule Shadowstrike
accept The Tower of Althalaxx #981 | Darkshore 55.0 24.9 | Balthule Shadowstrike
do Holy Diver | Darkshore 48.9 15.2
turnin Holy Diver | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
# From here on it's outside Darkshore: do these on your way out.
turnin A Strange Artifact | Ashenvale 26.2 38.7 | Delgren the Purifier
turnin The Tower of Althalaxx #981 | Ashenvale 26.2 38.7 | Delgren the Purifier
turnin Trek to Ashenvale | Ashenvale 36.6 49.6 | Raene Wolfrunner
turnin Expanding Horizons | Stormwind City 57.7 47.9 | Baros Alexston
turnin Unrequited Love | Wetlands 11.5 52.2 | Tarrel Rockweaver
]==] },
{ name = "Ashenvale 19-32 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Ashenvale (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Tower of Althalaxx #970 | Ashenvale 26.2 38.7 | Delgren the Purifier
do The Tower of Althalaxx #970 | Ashenvale 31.0 30.9
turnin The Tower of Althalaxx #970 | Ashenvale 26.2 38.7 | Delgren the Purifier
accept The Tower of Althalaxx #973 | Ashenvale 26.2 38.7 | Delgren the Purifier
accept Journey to Stonetalon Peak | Ashenvale 35.8 49.1 | Faldreas Goeth'Shael
accept The Zoram Strand | Ashenvale 34.7 48.8 | Shindrell Swiftfire
accept On Guard in Stonetalon #1070 | Ashenvale 34.9 49.8 | Sentinel Thenysil
accept Raene's Cleansing #991 | Ashenvale 36.6 49.6 | Raene Wolfrunner
accept Culling the Threat | Ashenvale 36.6 49.6 | Raene Wolfrunner
do Culling the Threat | Ashenvale 39.6 36.3
turnin Culling the Threat | Ashenvale 36.6 49.6 | Raene Wolfrunner
do The Tower of Althalaxx #973 | Ashenvale 25.3 60.7
turnin The Tower of Althalaxx #973 | Ashenvale 26.2 38.7 | Delgren the Purifier
accept Supplies to Auberdine | Ashenvale 26.2 38.9 | Feero Ironhand
turnin Raene's Cleansing #991 | Ashenvale 20.3 42.3 | Teronis' Corpse
accept Raene's Cleansing #1023 | Ashenvale 20.3 42.3 | Teronis' Corpse
do Raene's Cleansing #1023 | Ashenvale 19.4 42.2
accept The Ancient Statuette | Ashenvale 14.8 31.3 | Talen
do The Zoram Strand | Ashenvale 12.9 28.2
do The Ancient Statuette | Ashenvale 14.2 20.6
do Supplies to Auberdine | Ashenvale 29.5 16.8
turnin The Zoram Strand | Ashenvale 34.7 48.8 | Shindrell Swiftfire
accept Pridewings of Stonetalon | Ashenvale 34.7 48.8 | Shindrell Swiftfire
turnin Raene's Cleansing #1023 | Ashenvale 36.6 49.6 | Raene Wolfrunner
accept Raene's Cleansing #1024 | Ashenvale 36.6 49.6 | Raene Wolfrunner
accept An Aggressive Defense | Ashenvale 36.6 49.6 | Raene Wolfrunner
do An Aggressive Defense | Ashenvale 50.2 60.1
turnin Raene's Cleansing #1024 | Ashenvale 53.5 46.2 | Shael'dryn
accept Raene's Cleansing #1026 | Ashenvale 53.5 46.2 | Shael'dryn
do Raene's Cleansing #1026 | Ashenvale 54.4 35.4
turnin Raene's Cleansing #1026 | Ashenvale 53.5 46.2 | Shael'dryn
accept Raene's Cleansing #1027 | Ashenvale 53.5 46.2 | Shael'dryn
turnin An Aggressive Defense | Ashenvale 36.6 49.6 | Raene Wolfrunner
turnin Supplies to Auberdine | Ashenvale 26.2 38.7 | Delgren the Purifier
accept Bathran's Hair | Ashenvale 26.4 38.6 | Orendil Broadleaf
turnin The Ancient Statuette | Ashenvale 14.8 31.3 | Talen
accept Ruuzel | Ashenvale 14.8 31.3 | Talen
do Ruuzel | Ashenvale 7.2 13.1
turnin Ruuzel | Ashenvale 14.8 31.3 | Talen
do Bathran's Hair | Ashenvale 30.1 24.7
turnin Bathran's Hair | Ashenvale 26.4 38.6 | Orendil Broadleaf
accept Orendil's Cure | Ashenvale 26.4 38.6 | Orendil Broadleaf
accept The Tower of Althalaxx #1140 | Ashenvale 26.2 38.7 | Delgren the Purifier
turnin Orendil's Cure | Ashenvale 37.4 51.8 | Pelturas Whitemoon
accept Elune's Tear | Ashenvale 37.4 51.8 | Pelturas Whitemoon
do Elune's Tear | Ashenvale 46.3 45.9
turnin Elune's Tear | Ashenvale 37.4 51.8 | Pelturas Whitemoon
accept The Ruins of Stardust | Ashenvale 37.4 51.8 | Pelturas Whitemoon
do The Ruins of Stardust | Ashenvale 33.5 67.6
accept Elemental Bracers | Ashenvale 49.8 67.2 | Sentinel Velene Starstrike
do Elemental Bracers | Ashenvale 49.4 69.8
turnin Elemental Bracers | Ashenvale 49.8 67.2 | Sentinel Velene Starstrike
accept Mage Summoner | Ashenvale 49.8 67.2 | Sentinel Velene Starstrike
accept Gleaming Crescent Necklace | Ashenvale 63.0 71.6 | Gleaming Crescent Pendant
do Raene's Cleansing #1027 | Ashenvale 70.8 76.0
turnin Raene's Cleansing #1027 | Ashenvale 53.5 46.2 | Shael'dryn
accept Raene's Cleansing #1028 | Ashenvale 53.5 46.2 | Shael'dryn
turnin Raene's Cleansing #1028 | Ashenvale 56.4 49.2 | Hidden Shrine
accept Raene's Cleansing #1055 | Ashenvale 56.4 49.2 | Hidden Shrine
turnin Raene's Cleansing #1055 | Ashenvale 53.5 46.2 | Shael'dryn
accept Raene's Cleansing #1029 | Ashenvale 53.5 46.2 | Shael'dryn
turnin The Ruins of Stardust | Ashenvale 37.4 51.8 | Pelturas Whitemoon
turnin Gleaming Crescent Necklace | Ashenvale 36.6 50.0 | Maliynn
turnin Raene's Cleansing #1029 | Ashenvale 36.6 49.6 | Raene Wolfrunner
accept Raene's Cleansing #1030 | Ashenvale 36.6 49.6 | Raene Wolfrunner
accept Fallen Sky Lake | Ashenvale 37.4 51.8 | Pelturas Whitemoon
turnin Raene's Cleansing #1030 | Ashenvale 50.8 75.1 | Krolg
accept Raene's Cleansing #1045 | Ashenvale 50.8 75.1 | Krolg
do Raene's Cleansing #1045 | Ashenvale 55.5 75.2
turnin Raene's Cleansing #1045 | Ashenvale 50.8 75.1 | Krolg
do The Tower of Althalaxx #1140 | Ashenvale 66.6 57.0
accept Vengeful Trail | Ashenvale 86.2 45.9 | Maseara Autumnmoon
do Vengeful Trail | Ashenvale 81.1 49.1
turnin Vengeful Trail | Ashenvale 86.2 45.9 | Maseara Autumnmoon
accept Shared Fury | Ashenvale 86.2 45.9 | Maseara Autumnmoon
do Shared Fury | Ashenvale 78.4 47.5
turnin Shared Fury | Ashenvale 86.2 45.9 | Maseara Autumnmoon
accept Forsaken Diseases | Ashenvale 85.2 44.7 | Kayneth Stillwind
do Forsaken Diseases | Ashenvale 75.3 71.9
turnin Forsaken Diseases | Ashenvale 85.2 44.7 | Kayneth Stillwind
accept Insane Druids | Ashenvale 85.2 44.7 | Kayneth Stillwind
accept Reception from Tyrande | Ashenvale 34.9 49.8 | Sentinel Thenysil
accept Kayneth Stillwind | Ashenvale 34.7 48.8 | Shindrell Swiftfire
turnin The Tower of Althalaxx #1140 | Ashenvale 26.2 38.7 | Delgren the Purifier
accept Advice From Stormwind | Ashenvale 26.2 38.7 | Delgren the Purifier
accept The Tower of Althalaxx #1167 | Ashenvale 26.2 38.7 | Delgren the Purifier
accept The Howling Vale | Ashenvale 22.2 53.0 | Sentinel Melyria Frostshadow
do The Howling Vale | Ashenvale 50.5 39.1
accept Slowing the Orc Advance | Ashenvale 49.5 67.1 | Shandrina
do Fallen Sky Lake | Ashenvale 66.7 82.2
do Slowing the Orc Advance | Ashenvale 69.5 83.7
accept Return to Delgren | Ashenvale 89.4 77.0 | Shattered Orb
do Insane Druids | Ashenvale 78.0 72.7
turnin Slowing the Orc Advance | Ashenvale 49.5 67.1 | Shandrina
turnin Fallen Sky Lake | Ashenvale 37.4 51.8 | Pelturas Whitemoon
turnin The Howling Vale | Ashenvale 22.2 53.0 | Sentinel Melyria Frostshadow
accept Velinde Starsong | Ashenvale 22.2 53.0 | Sentinel Melyria Frostshadow
accept Vile Satyr! Dryads in Danger! | Ashenvale 21.7 53.3 | Illiyana
turnin Return to Delgren | Ashenvale 26.2 38.7 | Delgren the Purifier
turnin Vile Satyr! Dryads in Danger! | Ashenvale 78.3 44.8 | Anilia
accept The Branch of Cenarius | Ashenvale 78.3 44.8 | Anilia
do The Branch of Cenarius | Ashenvale 78.0 42.4
turnin Kayneth Stillwind | Ashenvale 85.2 44.7 | Kayneth Stillwind
turnin Insane Druids | Ashenvale 85.2 44.7 | Kayneth Stillwind
do Mage Summoner | The Barrens 48.2 19.2
turnin On Guard in Stonetalon #1070 | Stonetalon Mountains 59.9 66.8 | Kaela Shadowspear
do Pridewings of Stonetalon | Stonetalon Mountains 53.8 36.3
turnin Journey to Stonetalon Peak | Stonetalon Mountains 37.1 8.1 | Keeper Albagorm
turnin Velinde Starsong | Darnassus 61.8 39.2 | Thyn'tel Bladeweaver
turnin Reception from Tyrande | Darnassus 39.1 81.6 | Tyrande Whisperwind
turnin The Tower of Althalaxx #1167 | Darkshore 55.0 24.9 | Balthule Shadowstrike
accept Blackfathom Villainy #1200 | Ashenvale 14.5 14.2 | Argent Guard Thaelrid
do Blackfathom Villainy #1200 | Ashenvale 14.5 14.2
turnin The Branch of Cenarius | Ashenvale 21.7 53.3 | Illiyana
accept Satyr Slaying! | Ashenvale 21.7 53.3 | Illiyana
turnin Mage Summoner | Ashenvale 49.8 67.2 | Sentinel Velene Starstrike
do Satyr Slaying! | Ashenvale 66.3 52.6
accept Seeking Caitlin | Ashenvale 35.0 48.5 | Llana
turnin Pridewings of Stonetalon | Ashenvale 34.7 48.8 | Shindrell Swiftfire
turnin Satyr Slaying! | Ashenvale 21.7 53.3 | Illiyana
# From here on it's outside Ashenvale: do these on your way out.
turnin Blackfathom Villainy #1200 | Darnassus 56.2 24.4 | Dawnwatcher Selgorm
turnin Seeking Caitlin | Wetlands 11.9 58.8 | Caitlin Grassman
turnin Advice From Stormwind | Stormwind City 48.5 49.1 | Katherine the Pure
]==] },
{ name = "Ashenvale 19-30 quests (Horde)", faction = "H", text = [==[
# Zone guide for Ashenvale (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Never Coming Back | Ashenvale 40.5 61.4 | Va'xug Firefure
do Never Coming Back | Ashenvale 39.5 62.2
turnin Never Coming Back | Ashenvale 40.5 61.4 | Va'xug Firefure
accept A Void Path | Ashenvale 40.5 61.4 | Va'xug Firefure
do A Void Path | Ashenvale 44.4 56.5
turnin A Void Path | Ashenvale 44.4 56.5 | Eye of Kilrogg
accept Naga at the Zoram Strand | Ashenvale 11.7 34.9 | Marukai
accept The Essence of Aku'Mai | Ashenvale 11.6 34.3 | Je'neu Sancrea
do Naga at the Zoram Strand | Ashenvale 11.2 29.2
turnin Naga at the Zoram Strand | Ashenvale 11.7 34.9 | Marukai
accept Troll Charm | Ashenvale 11.6 34.8 | Mitsuwa
do The Essence of Aku'Mai | Ashenvale 13.6 13.1
do Troll Charm | Ashenvale 40.4 33.2
accept Freedom to Ruul | Ashenvale 41.5 34.5 | Ruul Snowhoof
do Freedom to Ruul | Ashenvale 38.5 37.3
accept Ashenvale Outrunners | Ashenvale 71.1 68.1 | Kuray'bin
do Ashenvale Outrunners | Ashenvale 72.9 70.2
turnin Ashenvale Outrunners | Ashenvale 71.1 68.1 | Kuray'bin
turnin Freedom to Ruul | Ashenvale 74.1 60.9 | Yama Snowhoof
accept The Ashenvale Hunt #6383 | Ashenvale 73.8 61.5 | Senani Thunderheart
turnin The Ashenvale Hunt #6383 | Ashenvale 73.8 61.5 | Senani Thunderheart
accept Torek's Assault | Ashenvale 68.3 75.3 | Torek
do Torek's Assault | Ashenvale 64.6 75.4
turnin Torek's Assault | Ashenvale 73.0 62.5 | Ertog Ragetusk
turnin Troll Charm | Ashenvale 11.6 34.8 | Mitsuwa
accept Vorsha the Lasher | Ashenvale 12.1 34.6 | Muglash
turnin The Essence of Aku'Mai | Ashenvale 11.6 34.3 | Je'neu Sancrea
do Vorsha the Lasher | Ashenvale 9.6 27.6
turnin Vorsha the Lasher | Ashenvale 12.2 34.2 | Warsong Runner
accept Between a Rock and a Thistlefur | Ashenvale 11.9 34.5 | Karang Amakkar
do Between a Rock and a Thistlefur | Ashenvale 31.6 39.5
turnin Between a Rock and a Thistlefur | Ashenvale 11.9 34.5 | Karang Amakkar
accept King of the Foulweald | Ashenvale 11.9 34.5 | Karang Amakkar
do King of the Foulweald | Ashenvale 56.5 63.5
turnin King of the Foulweald | Ashenvale 11.9 34.5 | Karang Amakkar
accept Satyr Horns | Ashenvale 73.1 61.5 | Pixel
do Satyr Horns | Ashenvale 68.6 53.6
turnin Satyr Horns | Ashenvale 73.1 61.5 | Pixel
accept Je'neu of the Earthen Ring | Ashenvale 73.7 60.0 | Mastok Wrilehiss
accept Stonetalon Standstill | Ashenvale 73.7 60.0 | Mastok Wrilehiss
accept The Hunt Completed | Ashenvale 73.8 61.5 | Senani Thunderheart
turnin The Hunt Completed | Ashenvale 73.8 61.5 | Senani Thunderheart
accept The Lost Pages | Ashenvale 70.0 71.2 | Gurda Ragescar
do Stonetalon Standstill | Ashenvale 51.6 69.5
do The Lost Pages | Ashenvale 21.3 43.6
accept Amongst the Ruins | Ashenvale 11.6 34.3 | Je'neu Sancrea
accept Allegiance to the Old Gods #6565 | Ashenvale 11.6 34.3 | Je'neu Sancrea
turnin Je'neu of the Earthen Ring | Ashenvale 11.6 34.3 | Je'neu Sancrea
accept Blackfathom Villainy #6561 | Ashenvale 14.5 14.2 | Argent Guard Thaelrid
do Allegiance to the Old Gods #6565 | Ashenvale 14.5 14.2
do Blackfathom Villainy #6561 | Ashenvale 14.5 14.2
do Amongst the Ruins | Ashenvale 14.5 14.2
turnin Amongst the Ruins | Ashenvale 11.6 34.3 | Je'neu Sancrea
turnin Allegiance to the Old Gods #6565 | Ashenvale 11.6 34.3 | Je'neu Sancrea
turnin Stonetalon Standstill | Ashenvale 73.7 60.0 | Mastok Wrilehiss
turnin The Lost Pages | Ashenvale 70.0 71.2 | Gurda Ragescar
# From here on it's outside Ashenvale: do these on your way out.
turnin Blackfathom Villainy #6561 | Thunder Bluff 71.1 34.2 | Bashana Runetotem
]==] },
{ name = "Thousand Needles 30-44 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Thousand Needles (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Hardened Shells | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
accept Salt Flat Venom | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
accept Hemet Nesingwary | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept Rocket Car Parts | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept A Bump in the Road | Thousand Needles 81.6 78.0 | Trackmaster Zherin
do Salt Flat Venom | Thousand Needles 83.1 73.3
do Rocket Car Parts | Thousand Needles 87.1 75.4
do Hardened Shells | Thousand Needles 82.7 54.4
do A Bump in the Road | Thousand Needles 83.5 65.2
turnin Salt Flat Venom | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
turnin Rocket Car Parts | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Hardened Shells | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
accept Martek the Exiled | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
turnin A Bump in the Road | Thousand Needles 81.6 78.0 | Trackmaster Zherin
accept Load Lightening | Thousand Needles 80.2 75.9 | Pozzik
do Load Lightening | Thousand Needles 83.0 70.7
turnin Load Lightening | Thousand Needles 80.2 75.9 | Pozzik
accept Goblin Sponsorship #1178 | Thousand Needles 80.2 75.9 | Pozzik
accept The Eighteenth Pilot | Thousand Needles 80.2 75.9 | Pozzik
turnin The Eighteenth Pilot | Thousand Needles 80.3 76.1 | Razzeric
accept Keeping Pace | Thousand Needles 80.2 75.9 | Pozzik
accept Razzeric's Tweaking | Thousand Needles 80.3 76.1 | Razzeric
turnin Martek the Exiled | Badlands 42.2 52.7 | Martek the Exiled
turnin Hemet Nesingwary | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Delivery to the Gnomes | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept Wharfmaster Dizzywig #1111 | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Delivery to the Gnomes | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
accept The Rumormonger | Thousand Needles 77.8 77.3 | Kravel Koalbeard
do Razzeric's Tweaking | Dustwallow Marsh 54.1 56.5
turnin Wharfmaster Dizzywig #1111 | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
turnin Goblin Sponsorship #1178 | The Barrens 62.7 36.2 | Gazlowe
turnin Keeping Pace | Thousand Needles 77.2 77.4 | Rizzle's Unguarded Plans
accept Rizzle's Schematics | Thousand Needles 77.2 77.4 | Rizzle's Unguarded Plans
accept Back to Booty Bay | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept Get the Gnomes Drunk | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept Get the Goblins Drunk | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Get the Gnomes Drunk | Thousand Needles 77.6 76.9 | Gnome Pit Boss
accept Report Back to Fizzlebub | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept Get the Scoop | Thousand Needles 78.3 75.7 | Magus Tirth
do Get the Scoop | Thousand Needles 79.6 75.6
turnin Rizzle's Schematics | Thousand Needles 80.2 75.9 | Pozzik
turnin Razzeric's Tweaking | Thousand Needles 80.3 76.1 | Razzeric
accept Safety First #1188 | Thousand Needles 80.3 76.1 | Razzeric
turnin Get the Goblins Drunk | Thousand Needles 79.9 76.7 | Goblin Pit Boss
turnin Get the Scoop | Thousand Needles 78.3 75.7 | Magus Tirth
turnin Safety First #1188 | Tanaris 51.0 27.2 | Shreev
turnin The Rumormonger | Stranglethorn Vale 27.0 77.2 | Krazek
turnin Back to Booty Bay | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin Report Back to Fizzlebub | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
accept The Newest Member of the Family | Thousand Needles 78.4 74.7 | Quentin
turnin The Newest Member of the Family | The Hinterlands 14.2 43.6 | Agnar Beastamer
accept Praise #92102 | Thousand Needles 31.9 24.5 | Veteran of the Third War
do Praise #92102 | Mount Hyjal 27.5 50.9
turnin Praise #92102 | Mount Hyjal 27.5 50.9 | Veteran of the Third War
accept Gahz'rilla | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
do Gahz'rilla | Tanaris 38.7 20.1
turnin Gahz'rilla | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
]==] },
{ name = "Thousand Needles 25-44 quests (Horde)", faction = "H", text = [==[
# Zone guide for Thousand Needles (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Pacify the Centaur | Thousand Needles 45.7 50.7 | Cliffwatcher Longhorn
accept The Sacred Flame #1197 | Thousand Needles 46.1 51.7 | Rau Cliffrunner
accept Alien Egg | Thousand Needles 44.6 50.3 | Hagar Lightninghoof
do Pacify the Centaur | Thousand Needles 45.5 43.5
do The Sacred Flame #1197 | Thousand Needles 42.0 31.5
accept Message to Freewind Post | Thousand Needles 32.2 22.2 | Brave Moonhorn
do Alien Egg | Thousand Needles 37.6 56.1
turnin Pacify the Centaur | Thousand Needles 45.7 50.7 | Cliffwatcher Longhorn
turnin Message to Freewind Post | Thousand Needles 45.7 50.7 | Cliffwatcher Longhorn
turnin Alien Egg | Thousand Needles 44.6 50.3 | Hagar Lightninghoof
accept Serpent Wild | Thousand Needles 44.6 50.3 | Hagar Lightninghoof
accept Grimtotem Spying | Thousand Needles 45.7 50.7 | Cliffwatcher Longhorn
accept WANTED: Arnak Grimtotem | Thousand Needles 46.0 50.9 | Wanted Poster - Arnak Grimtotem
accept Wind Rider | Thousand Needles 44.9 48.9 | Elu
accept Stolen Freewind Supplies | Thousand Needles 46.2 51.5 | Jandia
accept Stop the Screeching | Thousand Needles 46.2 51.5 | Jandia
do Grimtotem Spying | Thousand Needles 39.3 41.5
accept Free at Last | Thousand Needles 38.0 26.4 | Lakota Windsong
do WANTED: Arnak Grimtotem | Thousand Needles 38.1 26.9
do Free at Last | Thousand Needles 30.9 37.1
do Stolen Freewind Supplies | Thousand Needles 27.5 49.6
do Stop the Screeching | Thousand Needles 28.4 48.7
accept Homeward Bound | Thousand Needles 17.9 40.6 | Pao'ka Swiftmountain
do Wind Rider | Thousand Needles 17.6 42.2
do Homeward Bound | Thousand Needles 15.2 32.6
accept Protect Kanati Greycloud | Thousand Needles 21.2 32.1 | Kanati Greycloud
do Protect Kanati Greycloud | Thousand Needles 21.1 31.7
turnin Protect Kanati Greycloud | Thousand Needles 21.2 32.1 | Kanati Greycloud
turnin Serpent Wild | Thousand Needles 21.5 32.4 | Motega Firemane
turnin Homeward Bound | Thousand Needles 21.5 32.4 | Motega Firemane
accept Sacred Fire | Thousand Needles 21.5 32.4 | Motega Firemane
accept Hypercapacitor Gizmo | Thousand Needles 21.4 32.6 | Wizlo Bearingshiner
do Hypercapacitor Gizmo | Thousand Needles 22.8 24.6
do Sacred Fire | Thousand Needles 33.6 34.0
turnin Grimtotem Spying | Thousand Needles 45.7 50.7 | Cliffwatcher Longhorn
turnin WANTED: Arnak Grimtotem | Thousand Needles 45.7 50.7 | Cliffwatcher Longhorn
turnin Wind Rider | Thousand Needles 44.9 48.9 | Elu
turnin The Sacred Flame #1197 | Thousand Needles 46.1 51.7 | Rau Cliffrunner
turnin Free at Last | Thousand Needles 46.0 51.6 | Thalia Amberhide
turnin Stolen Freewind Supplies | Thousand Needles 46.2 51.5 | Jandia
turnin Stop the Screeching | Thousand Needles 46.2 51.5 | Jandia
accept Hardened Shells | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
accept Salt Flat Venom | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
accept Hemet Nesingwary | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept Rocket Car Parts | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept A Bump in the Road | Thousand Needles 81.6 78.0 | Trackmaster Zherin
do Hardened Shells | Thousand Needles 82.7 54.4
do A Bump in the Road | Thousand Needles 80.0 70.5
do Rocket Car Parts | Thousand Needles 76.8 85.2
do Salt Flat Venom | Thousand Needles 71.3 72.8
turnin Rocket Car Parts | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Salt Flat Venom | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
turnin Hardened Shells | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
accept Martek the Exiled | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
turnin A Bump in the Road | Thousand Needles 81.6 78.0 | Trackmaster Zherin
accept Load Lightening | Thousand Needles 80.2 75.9 | Pozzik
do Load Lightening | Thousand Needles 83.0 70.7
turnin Load Lightening | Thousand Needles 80.2 75.9 | Pozzik
accept Goblin Sponsorship #1178 | Thousand Needles 80.2 75.9 | Pozzik
accept The Eighteenth Pilot | Thousand Needles 80.2 75.9 | Pozzik
turnin The Eighteenth Pilot | Thousand Needles 80.3 76.1 | Razzeric
accept Keeping Pace | Thousand Needles 80.2 75.9 | Pozzik
accept Razzeric's Tweaking | Thousand Needles 80.3 76.1 | Razzeric
accept Get the Scoop | Thousand Needles 78.3 75.7 | Magus Tirth
accept Delivery to the Gnomes | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept Wharfmaster Dizzywig #1111 | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Delivery to the Gnomes | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
accept The Rumormonger | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept The Swarm Grows #1147 | Thousand Needles 67.6 63.9 | Moktar Krin
do The Swarm Grows #1147 | Thousand Needles 68.6 81.4
turnin The Swarm Grows #1147 | Thousand Needles 67.6 63.9 | Moktar Krin
accept Elemental Aid #79360 | Thousand Needles 46.1 51.7 | Rau Cliffrunner
accept Family Tree | Thousand Needles 45.7 50.7 | Cliffwatcher Longhorn
do Elemental Aid #79360 | The Barrens 42.9 90.2
turnin Wharfmaster Dizzywig #1111 | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
turnin Goblin Sponsorship #1178 | The Barrens 62.7 36.2 | Gazlowe
turnin Sacred Fire | Thunder Bluff 69.8 30.9 | Magatha Grimtotem
turnin Family Tree | Desolace 55.4 55.8 | Nataka Longhorn
turnin Martek the Exiled | Badlands 42.2 52.7 | Martek the Exiled
turnin The Rumormonger | Stranglethorn Vale 27.0 77.2 | Krazek
turnin Hemet Nesingwary | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
do Razzeric's Tweaking | Dustwallow Marsh 54.1 56.5
accept Lost Shipping Crate #94930 | Thousand Needles 45.3 49.2 | Lost Shipping Crate
accept Test of Endurance | Thousand Needles 54.0 41.5 | Dorn Plainstalker
do Test of Endurance | Thousand Needles 26.0 55.4
turnin Test of Endurance | Thousand Needles 54.0 41.5 | Dorn Plainstalker
accept Test of Strength | Thousand Needles 54.0 41.5 | Dorn Plainstalker
turnin Keeping Pace | Thousand Needles 77.2 77.4 | Rizzle's Unguarded Plans
accept Rizzle's Schematics | Thousand Needles 77.2 77.4 | Rizzle's Unguarded Plans
accept Back to Booty Bay | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept Get the Gnomes Drunk | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept Get the Goblins Drunk | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Get the Gnomes Drunk | Thousand Needles 77.6 76.9 | Gnome Pit Boss
accept Report Back to Fizzlebub | Thousand Needles 77.8 77.3 | Kravel Koalbeard
do Get the Scoop | Thousand Needles 79.6 75.6
turnin Rizzle's Schematics | Thousand Needles 80.2 75.9 | Pozzik
turnin Razzeric's Tweaking | Thousand Needles 80.3 76.1 | Razzeric
accept Safety First #1188 | Thousand Needles 80.3 76.1 | Razzeric
turnin Get the Goblins Drunk | Thousand Needles 79.9 76.7 | Goblin Pit Boss
turnin Get the Scoop | Thousand Needles 78.3 75.7 | Magus Tirth
do Test of Strength | Thousand Needles 17.1 38.1
turnin Hypercapacitor Gizmo | Thousand Needles 21.4 32.6 | Wizlo Bearingshiner
turnin Test of Strength | Thousand Needles 54.0 41.5 | Dorn Plainstalker
accept Test of Lore #1152 | Thousand Needles 54.0 41.5 | Dorn Plainstalker
turnin Test of Lore #1152 | Stonetalon Mountains 78.8 45.7 | Braug Dimspirit
turnin Safety First #1188 | Tanaris 51.0 27.2 | Shreev
turnin Lost Shipping Crate #94930 | Riverglades 77.1 52.9 | Friz Frazzlespark
turnin Back to Booty Bay | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin Report Back to Fizzlebub | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin Elemental Aid #79360 | Thousand Needles 46.1 51.7 | Rau Cliffrunner
accept Heed My Call #79366 | Thousand Needles 46.1 51.7 | Rau Cliffrunner
accept Eyes on the Sky | Thousand Needles 46.1 51.7 | Rau Cliffrunner
turnin Eyes on the Sky | Thousand Needles 53.5 42.6 | Prate Cloudseer
do Heed My Call #79366 | Thousand Needles 36.1 42.1
turnin Heed My Call #79366 | Thousand Needles 46.1 51.7 | Rau Cliffrunner
accept The Tempest's Weapons #79442 | Thousand Needles 46.1 51.7 | Rau Cliffrunner
turnin The Tempest's Weapons #79442 | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept Praise #92102 | Thousand Needles 31.9 24.5 | Veteran of the Third War
do Praise #92102 | Mount Hyjal 27.5 50.9
turnin Praise #92102 | Mount Hyjal 27.5 50.9 | Veteran of the Third War
accept Gahz'rilla | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
do Gahz'rilla | Tanaris 38.7 20.1
turnin Gahz'rilla | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
]==] },
{ name = "Stonetalon Mountains 21-32 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Stonetalon Mountains (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept On Guard in Stonetalon #1085 | Stonetalon Mountains 59.9 66.8 | Kaela Shadowspear
accept Covert Ops - Alpha | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
accept Covert Ops - Beta | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
turnin On Guard in Stonetalon #1085 | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
accept A Gnome's Respite | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
accept Super Reaper 6000 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
do A Gnome's Respite | Stonetalon Mountains 60.7 54.9
do Super Reaper 6000 | Stonetalon Mountains 62.7 53.5
do Covert Ops - Alpha | Stonetalon Mountains 66.1 51.3
accept Gerenzo's Orders #1090 | Stonetalon Mountains 71.9 60.0 | Piznik
do Gerenzo's Orders #1090 | Stonetalon Mountains 71.9 60.0
do Covert Ops - Beta | Stonetalon Mountains 74.5 59.3
turnin Gerenzo's Orders #1090 | Stonetalon Mountains 71.9 60.0 | Piznik
accept Gerenzo's Orders #1092 | Stonetalon Mountains 71.9 60.0 | Piznik
turnin A Gnome's Respite | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
turnin Covert Ops - Alpha | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
turnin Covert Ops - Beta | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
accept A Scroll from Mauren | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
accept An Old Colleague | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
accept Kaela's Update | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
turnin Kaela's Update | Stonetalon Mountains 59.9 66.8 | Kaela Shadowspear
accept Enraged Spirits | Stonetalon Mountains 59.9 66.8 | Kaela Shadowspear
turnin Super Reaper 6000 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
turnin Gerenzo's Orders #1092 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
accept Further Instructions #1094 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
accept Gerenzo Wrenchwhistle | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
accept Goblin Lockpicks | Stonetalon Mountains 58.2 51.7 | Veenix
do Gerenzo Wrenchwhistle | Stonetalon Mountains 62.7 40.2
accept Reclaiming the Charred Vale #1057 | Stonetalon Mountains 37.1 8.1 | Keeper Albagorm
do Reclaiming the Charred Vale #1057 | Stonetalon Mountains 37.8 44.1
do Enraged Spirits | Stonetalon Mountains 37.3 60.4
accept Scramble | Stonetalon Mountains 40.8 52.6 | Pocket Litter
turnin Scramble | Stonetalon Mountains 39.6 49.8 | Mound of Dirt
accept Wet Job | Stonetalon Mountains 39.6 49.8 | Mound of Dirt
turnin Gerenzo Wrenchwhistle | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
turnin Enraged Spirits | Stonetalon Mountains 59.9 66.8 | Kaela Shadowspear
accept Wounded Ancients | Stonetalon Mountains 59.9 66.8 | Kaela Shadowspear
do Wounded Ancients | Stonetalon Mountains 34.2 67.6
turnin Wounded Ancients | Stonetalon Mountains 59.9 66.8 | Kaela Shadowspear
accept Update for Sentinel Thenysil | Stonetalon Mountains 59.9 66.8 | Kaela Shadowspear
do Goblin Lockpicks | Stonetalon Mountains 61.8 54.3
turnin Goblin Lockpicks | Stonetalon Mountains 58.2 51.7 | Veenix
accept Stonetalon Supply Run | Stonetalon Mountains 48.7 39.9 | Night Elf Courier
do Stonetalon Supply Run | Stonetalon Mountains 48.3 41.4
turnin Reclaiming the Charred Vale #1057 | Stonetalon Mountains 37.1 8.1 | Keeper Albagorm
accept Reclaiming the Charred Vale #1059 | Stonetalon Mountains 37.1 8.1 | Keeper Albagorm
turnin Stonetalon Supply Run | Stonetalon Mountains 35.8 5.7 | Innkeeper Faralia
turnin Reclaiming the Charred Vale #1059 | Feralas 89.6 46.6 | Falfindel Waywarder
turnin Update for Sentinel Thenysil | Ashenvale 34.9 49.8 | Sentinel Thenysil
turnin Further Instructions #1094 | The Barrens 63.0 37.2 | Sputtervalve
turnin An Old Colleague | Ironforge 72.1 51.9 | Lomac Gearstrip
turnin A Scroll from Mauren | Stormwind City 53.0 86.6 | Collin Mauren
turnin Wet Job | Loch Modan 49.4 12.9 | Carved Figurine
accept Castpipe's Task | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
# From here on it's outside Stonetalon Mountains: do these on your way out.
turnin Castpipe's Task | Ironforge 69.8 48.1 | Master Mechanic Castpipe
]==] },
{ name = "Stonetalon Mountains 18-30 quests (Horde)", faction = "H", text = [==[
# Zone guide for Stonetalon Mountains (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Blood Feeders | Stonetalon Mountains 71.2 95.0 | Xen'Zilla
do Blood Feeders | Stonetalon Mountains 67.3 87.7
accept Trouble in the Deeps | Stonetalon Mountains 47.4 64.2 | Tsunaman
accept Boulderslide Ravine | Stonetalon Mountains 47.2 64.0 | Mor'rogal
do Boulderslide Ravine | Stonetalon Mountains 57.4 89.7
turnin Blood Feeders | Stonetalon Mountains 71.2 95.0 | Xen'Zilla
accept Gerenzo's Orders #1090 | Stonetalon Mountains 71.9 60.0 | Piznik
do Gerenzo's Orders #1090 | Stonetalon Mountains 71.9 60.0
turnin Gerenzo's Orders #1090 | Stonetalon Mountains 71.9 60.0 | Piznik
accept Gerenzo's Orders #1092 | Stonetalon Mountains 71.9 60.0 | Piznik
turnin Gerenzo's Orders #1092 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
accept Super Reaper 6000 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
do Super Reaper 6000 | Stonetalon Mountains 62.7 53.5
turnin Super Reaper 6000 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
accept Further Instructions #1094 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
accept Gerenzo Wrenchwhistle | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
turnin Boulderslide Ravine | Stonetalon Mountains 47.2 64.0 | Mor'rogal
accept Earthen Arise | Stonetalon Mountains 47.2 64.0 | Mor'rogal
accept Cycle of Rebirth | Stonetalon Mountains 47.5 58.4 | Tammra Windfield
do Cycle of Rebirth | Stonetalon Mountains 48.9 43.8
turnin Cycle of Rebirth | Stonetalon Mountains 47.5 58.4 | Tammra Windfield
accept New Life | Stonetalon Mountains 47.5 58.4 | Tammra Windfield
accept Scramble | Stonetalon Mountains 40.8 52.6 | Pocket Litter
turnin Scramble | Stonetalon Mountains 39.6 49.8 | Mound of Dirt
accept Wet Job | Stonetalon Mountains 39.6 49.8 | Mound of Dirt
do New Life | Stonetalon Mountains 35.8 66.1
turnin New Life | Stonetalon Mountains 47.5 58.4 | Tammra Windfield
accept Cenarius' Legacy | Stonetalon Mountains 45.9 60.4 | Braelyn Firehand
accept Bloodfury Trinkets | Stonetalon Mountains 47.2 61.2 | Maggran Earthbinder
accept Harpies Threaten | Stonetalon Mountains 47.2 61.2 | Maggran Earthbinder
accept Elemental War | Stonetalon Mountains 47.4 64.2 | Tsunaman
do Earthen Arise | Stonetalon Mountains 57.4 89.4
accept Jin'Zil's Forest Magic | Stonetalon Mountains 74.5 97.9 | Witch Doctor Jin'Zil
accept Ken'zigla's Draught | Stonetalon Mountains 73.2 95.1 | Ken'zigla
accept Report to Kadrak #6542 | Stonetalon Mountains 73.2 94.9 | Darn Talongrip
do Gerenzo Wrenchwhistle | Stonetalon Mountains 62.7 40.2
do Jin'Zil's Forest Magic | Stonetalon Mountains 51.8 35.2
do Cenarius' Legacy | Stonetalon Mountains 36.7 15.6
do Elemental War | Stonetalon Mountains 37.3 60.4
do Bloodfury Trinkets | Stonetalon Mountains 34.5 60.8
do Harpies Threaten | Stonetalon Mountains 34.5 60.8
turnin Earthen Arise | Stonetalon Mountains 47.2 64.0 | Mor'rogal
turnin Gerenzo Wrenchwhistle | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
accept Protect Kaya | Stonetalon Mountains 73.5 85.6 | Kaya Flathoof
do Protect Kaya | Stonetalon Mountains 77.1 90.8
turnin Jin'Zil's Forest Magic | Stonetalon Mountains 74.5 97.9 | Witch Doctor Jin'Zil
accept Arachnophobia | Stonetalon Mountains 59.1 75.7 | Wanted Poster: Besseleth
do Arachnophobia | Stonetalon Mountains 53.6 72.6
turnin Elemental War | Stonetalon Mountains 47.4 64.2 | Tsunaman
turnin Bloodfury Trinkets | Stonetalon Mountains 47.2 64.0 | Mor'rogal
turnin Cenarius' Legacy | Stonetalon Mountains 45.9 60.4 | Braelyn Firehand
turnin Arachnophobia | Stonetalon Mountains 47.2 61.2 | Maggran Earthbinder
turnin Harpies Threaten | Stonetalon Mountains 47.2 61.2 | Maggran Earthbinder
accept Bloodfury Bloodline | Stonetalon Mountains 47.2 61.2 | Maggran Earthbinder
accept Calling in the Reserves | Stonetalon Mountains 47.2 61.2 | Maggran Earthbinder
accept Ordanus | Stonetalon Mountains 45.9 60.4 | Braelyn Firehand
do Bloodfury Bloodline | Stonetalon Mountains 30.8 61.9
turnin Trouble in the Deeps | Ashenvale 11.6 34.3 | Je'neu Sancrea
do Ordanus | Ashenvale 62.0 51.4
turnin Further Instructions #1094 | The Barrens 63.0 37.2 | Sputtervalve
turnin Report to Kadrak #6542 | The Barrens 48.1 5.4 | Kadrak
turnin Protect Kaya | The Barrens 35.2 27.8 | Makaba Flathoof
turnin Ken'zigla's Draught | The Barrens 44.6 59.3 | Grunt Logmar
turnin Calling in the Reserves | Thousand Needles 31.9 21.7 | Grish Longrunner
accept Test of Lore #1154 | Stonetalon Mountains 78.8 45.7 | Braug Dimspirit
accept Goblin Lockpicks | Stonetalon Mountains 58.2 51.7 | Veenix
do Goblin Lockpicks | Stonetalon Mountains 61.8 54.3
turnin Goblin Lockpicks | Stonetalon Mountains 58.2 51.7 | Veenix
turnin Bloodfury Bloodline | Stonetalon Mountains 47.2 61.2 | Maggran Earthbinder
turnin Ordanus | Stonetalon Mountains 45.9 60.4 | Braelyn Firehand
accept The Den | Stonetalon Mountains 45.9 60.4 | Braelyn Firehand
do The Den | Stonetalon Mountains 29.6 15.8
turnin The Den | Stonetalon Mountains 26.6 10.9 | Talon Den Hoard
do Test of Lore #1154 | Ashenvale 75.6 74.4
turnin Test of Lore #1154 | Stonetalon Mountains 78.8 45.7 | Braug Dimspirit
accept Test of Lore #6627 | Stonetalon Mountains 78.8 45.7 | Braug Dimspirit
do Test of Lore #6627 | Stonetalon Mountains 78.8 45.7
turnin Test of Lore #6627 | Stonetalon Mountains 78.8 45.7 | Braug Dimspirit
accept Test of Lore #1159 | Stonetalon Mountains 78.8 45.7 | Braug Dimspirit
turnin Test of Lore #1159 | Undercity 57.8 65.4 | Parqual Fintallas
turnin Wet Job | Loch Modan 49.4 12.9 | Carved Figurine
accept Your First Riding Kodo #97446 | Stonetalon Mountains 46.1 59.9 | Tylana Clawhoof
do Your First Riding Kodo #97446 | Stonetalon Mountains 46.1 59.8
turnin Your First Riding Kodo #97446 | Stonetalon Mountains 46.1 59.9 | Tylana Clawhoof
]==] },
{ name = "Desolace 32-40 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Desolace (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Centaur Bounty #1387 | Desolace 66.7 10.9 | Corporal Melkins
accept Reagents for Reclaimers Inc. #1458 | Desolace 66.2 9.6 | Kreldig Ungor
accept Vahlarriel's Search #1437 | Desolace 66.4 11.8 | Vahlarriel Demonslayer
accept Brutal Politics | Desolace 66.7 10.9 | Captain Pentigast
accept Strange Alliance | Desolace 66.7 10.9 | Captain Pentigast
do Reagents for Reclaimers Inc. #1458 | Desolace 71.1 15.0
accept Bodyguard for Hire | Desolace 66.5 37.5 | Cork Gizelton
do Bodyguard for Hire | Desolace 67.2 56.6
do Strange Alliance | Desolace 68.6 71.1
do Brutal Politics | Desolace 40.2 84.2
turnin Strange Alliance | Desolace 36.2 79.2 | Uthek the Wise
accept Raid on the Kolkar | Desolace 36.2 79.2 | Uthek the Wise
accept Claim Rackmore's Treasure! | Desolace 36.1 30.4 | Rackmore's Log
accept Sceptre of Light | Desolace 38.9 27.2 | Azore Aldamort
do Sceptre of Light | Desolace 55.2 30.2
do Raid on the Kolkar | Desolace 69.3 40.1
do Centaur Bounty #1387 | Desolace 71.4 43.8
turnin Brutal Politics | Desolace 75.0 68.2 | Warug
accept Assault on the Kolkar | Desolace 75.0 68.2 | Warug
do Assault on the Kolkar | Desolace 70.9 50.6
turnin Assault on the Kolkar | Desolace 75.0 68.2 | Warug
accept Broken Tears | Desolace 75.0 68.2 | Warug
turnin Bodyguard for Hire | Desolace 60.9 61.9 | Smeed Scrabblescrew
accept Kodo Roundup | Desolace 60.9 61.9 | Smeed Scrabblescrew
do Kodo Roundup | Desolace 55.0 58.2
do Broken Tears | Desolace 38.6 90.9
turnin Raid on the Kolkar | Desolace 36.2 79.2 | Uthek the Wise
accept Stealing Supplies | Desolace 36.2 79.2 | Uthek the Wise
accept Gizelton Caravan | Desolace 45.4 75.3 | Rigger Gizelton
do Gizelton Caravan | Desolace 55.7 67.8
turnin Kodo Roundup | Desolace 60.9 61.9 | Smeed Scrabblescrew
turnin Gizelton Caravan | Desolace 60.9 61.9 | Smeed Scrabblescrew
do Stealing Supplies | Desolace 65.8 80.5
turnin Broken Tears | Desolace 75.0 68.2 | Warug
turnin Vahlarriel's Search #1437 | Desolace 56.5 17.8 | Malem Chest
accept Vahlarriel's Search #1465 | Desolace 56.5 17.8 | Malem Chest
turnin Reagents for Reclaimers Inc. #1458 | Desolace 66.2 9.6 | Kreldig Ungor
turnin Centaur Bounty #1387 | Desolace 66.7 10.9 | Corporal Melkins
turnin Vahlarriel's Search #1465 | Desolace 66.4 11.8 | Vahlarriel Demonslayer
accept Vahlarriel's Search #1438 | Desolace 66.4 11.8 | Vahlarriel Demonslayer
accept Vahlarriel's Vengeance | Desolace 66.4 11.8 | Vahlarriel Demonslayer
accept Reagents for Reclaimers Inc. #1459 | Desolace 66.2 9.6 | Kreldig Ungor
accept The Karnitol Shipwreck #1454 | Desolace 66.2 9.6 | Kreldig Ungor
do Reagents for Reclaimers Inc. #1459 | Desolace 57.3 11.6
do Vahlarriel's Vengeance | Desolace 52.3 28.2
turnin Vahlarriel's Search #1438 | Desolace 54.9 26.1 | Dalinda Malem
accept Search for Tyranis | Desolace 54.9 26.1 | Dalinda Malem
do Search for Tyranis | Desolace 53.0 29.1
turnin Search for Tyranis | Desolace 54.9 26.1 | Dalinda Malem
accept Return to Vahlarriel | Desolace 54.9 26.1 | Dalinda Malem
do Return to Vahlarriel | Desolace 58.3 30.9
accept Bone Collector | Desolace 62.3 39.0 | Bibbly F'utzbuckle
turnin Reagents for Reclaimers Inc. #1459 | Desolace 66.2 9.6 | Kreldig Ungor
turnin Vahlarriel's Vengeance | Desolace 66.4 11.8 | Vahlarriel Demonslayer
turnin Return to Vahlarriel | Desolace 66.4 11.8 | Vahlarriel Demonslayer
accept Carved Centaur Totems #93224 | Desolace 66.7 10.9 | Captain Pentigast
accept Reagents for Reclaimers Inc. #1466 | Desolace 66.2 9.6 | Kreldig Ungor
turnin Sceptre of Light | Desolace 38.9 27.2 | Azore Aldamort
accept Book of the Ancients | Desolace 38.9 27.2 | Azore Aldamort
accept Notes on Draenethyst | Desolace 38.9 27.2 | Azore Aldamort
do Claim Rackmore's Treasure! | Desolace 36.0 27.1
do Book of the Ancients | Desolace 28.2 6.7
turnin Claim Rackmore's Treasure! | Desolace 30.0 8.7 | Rackmore's Chest
turnin The Karnitol Shipwreck #1454 | Desolace 36.1 30.4 | Karnitol's Chest
accept The Karnitol Shipwreck #1455 | Desolace 36.1 30.4 | Karnitol's Chest
accept Get Me Out of Here! | Desolace 34.0 53.5 | Melizza Brimbuzzle
do Get Me Out of Here! | Desolace 40.2 61.6
turnin Get Me Out of Here! | Desolace 47.8 61.8 | Hornizz Brimbuzzle
accept Ghost-o-plasm Round Up | Desolace 47.8 61.8 | Hornizz Brimbuzzle
turnin Stealing Supplies | Desolace 36.2 79.2 | Uthek the Wise
accept A Cleansing Cry | Desolace 36.2 79.2 | Uthek the Wise
do A Cleansing Cry | Desolace 38.7 95.5
turnin A Cleansing Cry | Desolace 36.2 79.2 | Uthek the Wise
accept Test Your Theory | Desolace 36.2 79.2 | Uthek the Wise
do Test Your Theory | Desolace 42.3 82.2
do Ghost-o-plasm Round Up | Desolace 64.2 91.6
do Notes on Draenethyst | Desolace 80.9 76.5
do Reagents for Reclaimers Inc. #1466 | Desolace 80.1 77.1
turnin Ghost-o-plasm Round Up | Desolace 47.8 61.8 | Hornizz Brimbuzzle
accept Highway Robbery | Desolace 47.5 54.6 | Extinguished Campfire
do Bone Collector | Desolace 54.2 58.9
turnin Bone Collector | Desolace 62.3 39.0 | Bibbly F'utzbuckle
turnin Highway Robbery | Desolace 62.3 39.0 | Bibbly F'utzbuckle
accept On the Lam | Desolace 62.3 39.0 | Bibbly F'utzbuckle
turnin Reagents for Reclaimers Inc. #1466 | Desolace 66.2 9.6 | Kreldig Ungor
turnin The Karnitol Shipwreck #1455 | Desolace 66.2 9.6 | Kreldig Ungor
accept Down the Scarlet Path #261 | Desolace 66.5 7.9 | Brother Anton
accept The Karnitol Shipwreck #1456 | Desolace 66.2 9.6 | Kreldig Ungor
accept Reagents for Reclaimers Inc. #1467 | Desolace 66.2 9.6 | Kreldig Ungor
accept Lost Shipping Crate #94841 | Desolace 64.6 10.4 | Lost Shipping Crate
do The Karnitol Shipwreck #1456 | Desolace 35.0 16.8
turnin Book of the Ancients | Desolace 38.9 27.2 | Azore Aldamort
turnin Notes on Draenethyst | Desolace 38.9 27.2 | Azore Aldamort
accept Abridged Notes on Draenethyst | Desolace 38.9 27.2 | Azore Aldamort
accept The Broken Hammer | Desolace 52.7 84.8 | Broken Warhammer
do Down the Scarlet Path #261 | Desolace 64.3 82.9
accept Outcast Necromancers | Desolace 65.4 84.2 | Orgrul
do Outcast Necromancers | Desolace 63.9 90.5
turnin Outcast Necromancers | Desolace 65.4 84.2 | Orgrul
do Carved Centaur Totems #93224 | Desolace 73.8 47.0
turnin Carved Centaur Totems #93224 | Desolace 66.7 10.9 | Captain Pentigast
turnin The Karnitol Shipwreck #1456 | Desolace 66.2 9.6 | Kreldig Ungor
accept The Karnitol Shipwreck #1457 | Desolace 66.2 9.6 | Kreldig Ungor
turnin Down the Scarlet Path #261 | Desolace 66.5 7.9 | Brother Anton
accept Down the Scarlet Path #1052 | Desolace 66.5 7.9 | Brother Anton
turnin Test Your Theory | Shen'dralas 20.9 22.7 | Nerlokh
turnin The Broken Hammer | Stormwind City 48.5 49.1 | Katherine the Pure
turnin Down the Scarlet Path #1052 | Hillsbrad Foothills 51.5 58.4 | Raleigh the Devout
turnin Reagents for Reclaimers Inc. #1467 | Ironforge 70.0 21.3 | Roetten Stonehammer
turnin The Karnitol Shipwreck #1457 | Ironforge 70.0 21.3 | Roetten Stonehammer
turnin On the Lam | Stranglethorn Vale 27.0 77.3 | Tokal
turnin Abridged Notes on Draenethyst | Swamp of Sorrows 26.0 31.4 | Magtoor
turnin Lost Shipping Crate #94841 | Riverglades 77.1 52.9 | Friz Frazzlespark
accept Khan Hratha | Desolace 43.5 78.9 | Umarak
accept Khan Jehn #93196 | Desolace 65.4 84.2 | Orgrul
accept Mountain of Bones | Desolace 65.4 84.2 | Orgrul
do Khan Hratha | Desolace 29.6 52.0
do Mountain of Bones | Shen'dralas 31.8 29.3
turnin Khan Hratha | Desolace 43.5 78.9 | Umarak
turnin Mountain of Bones | Desolace 65.4 84.2 | Orgrul
accept Corrupting Tears | Desolace 65.4 84.2 | Orgrul
do Khan Jehn #93196 | Desolace 73.8 73.9
turnin Khan Jehn #93196 | Desolace 73.8 73.9 | Khan Jehn
do Corrupting Tears | Desolace 75.0 68.2
turnin Corrupting Tears | Desolace 65.4 84.2 | Orgrul
accept Proof of Concept | Desolace 65.4 84.2 | Orgrul
do Proof of Concept | Desolace 68.4 84.9
turnin Proof of Concept | Desolace 65.4 84.2 | Orgrul
accept No Mercy for the Weak | Desolace 65.4 84.2 | Orgrul
accept Bone Raising | Desolace 65.4 84.2 | Orgrul
do No Mercy for the Weak | Shen'dralas 45.6 30.8
do Bone Raising | Shen'dralas 37.6 29.4
turnin No Mercy for the Weak | Desolace 65.4 84.2 | Orgrul
turnin Bone Raising | Desolace 65.4 84.2 | Orgrul
accept Bristleback Retreat | Desolace 65.4 84.2 | Orgrul
do Bristleback Retreat | Shen'dralas 58.8 17.9
turnin Bristleback Retreat | Shen'dralas 59.3 53.9 | Hagiak
accept Twisted Evils | Desolace 62.2 39.6 | Willow
do Twisted Evils | Desolace 30.4 60.2
turnin Twisted Evils | Desolace 62.2 39.6 | Willow
accept Seed of Life | Desolace 29.1 62.5 | Zaetar's Spirit
turnin Seed of Life | Moonglade 36.2 41.8 | Keeper Remulos
accept Vyletongue Corruption #7041 | Desolace 68.5 8.9 | Talendria
accept The Pariah's Instructions | Desolace 50.4 86.6 | Centaur Pariah
accept Legends of Maraudon | Desolace 31.9 63.8 | Cavindra
accept Corruption of Earth and Seed #7065 | Desolace 63.8 10.7 | Keeper Marandis
do Vyletongue Corruption #7041 | Desolace 29.1 62.5
do The Pariah's Instructions | Desolace 29.1 62.5
do Legends of Maraudon | Desolace 29.1 62.5
do Corruption of Earth and Seed #7065 | Desolace 29.1 62.5
turnin Legends of Maraudon | Desolace 29.1 62.5 | Celebras the Redeemed
turnin The Pariah's Instructions | Desolace 50.4 86.6 | Centaur Pariah
turnin Corruption of Earth and Seed #7065 | Desolace 63.8 10.7 | Keeper Marandis
turnin Vyletongue Corruption #7041 | Desolace 68.5 8.9 | Talendria
accept The Scepter of Celebras | Desolace 29.1 62.5 | Celebras the Redeemed
do The Scepter of Celebras | Desolace 29.1 62.5
turnin The Scepter of Celebras | Desolace 29.1 62.5 | Celebras the Redeemed
]==] },
{ name = "Desolace 31-40 quests (Horde)", faction = "H", text = [==[
# Zone guide for Desolace (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Gelkis Alliance | Desolace 56.3 59.7 | Gurda Wildmane
accept Magram Alliance | Desolace 56.3 59.7 | Gurda Wildmane
accept Khan Dez'hepah | Desolace 56.2 59.6 | Felgur Twocuts
accept Alliance Relations #1433 | Desolace 52.6 54.4 | Takata Steelblade
accept Befouled by Satyr | Desolace 52.6 54.4 | Takata Steelblade
accept The Corrupter #1481 | Desolace 52.2 53.4 | Maurin Bonesplitter
turnin Alliance Relations #1433 | Desolace 52.2 53.4 | Maurin Bonesplitter
accept The Burning of Spirits | Desolace 52.2 53.4 | Maurin Bonesplitter
do The Burning of Spirits | Desolace 52.9 32.3
accept Bodyguard for Hire | Desolace 66.5 37.5 | Cork Gizelton
do Befouled by Satyr | Desolace 75.1 28.0
do The Corrupter #1481 | Desolace 76.7 27.9
do Khan Dez'hepah | Desolace 73.3 41.6
do Bodyguard for Hire | Desolace 67.2 56.6
do Gelkis Alliance | Desolace 70.7 68.0
accept Kodo Roundup | Desolace 60.9 61.9 | Smeed Scrabblescrew
turnin Khan Dez'hepah | Desolace 56.2 59.6 | Felgur Twocuts
accept Centaur Bounty #1366 | Desolace 56.2 59.6 | Felgur Twocuts
accept Carved Centaur Totems #93225 | Desolace 56.3 59.7 | Gurda Wildmane
do Kodo Roundup | Desolace 55.0 58.2
turnin The Corrupter #1481 | Desolace 52.2 53.4 | Maurin Bonesplitter
accept The Corrupter #1482 | Desolace 52.2 53.4 | Maurin Bonesplitter
turnin The Burning of Spirits | Desolace 52.2 53.4 | Maurin Bonesplitter
turnin Befouled by Satyr | Desolace 52.6 54.4 | Takata Steelblade
accept Alliance Relations #1436 | Desolace 52.6 54.4 | Takata Steelblade
accept Catch of the Day | Desolace 55.4 55.8 | Nataka Longhorn
do Magram Alliance | Desolace 40.2 84.2
turnin Gelkis Alliance | Desolace 36.2 79.2 | Uthek the Wise
accept Stealing Supplies | Desolace 36.2 79.2 | Uthek the Wise
accept Hunting in Stranglethorn | Desolace 25.0 72.3 | Roon Wildmane
accept Clam Bait | Desolace 22.6 72.0 | Mai'Lahii
accept Other Fish to Fry | Desolace 23.3 72.9 | Drulzegar Skraghook
do Catch of the Day | Desolace 22.4 73.1
accept Hate the Hatefury | Desolace 25.3 67.0 | Aka'rai
accept Hand of Iruxos | Desolace 25.8 68.2 | Taiga Wisemane
do Clam Bait | Desolace 34.3 35.9
accept Claim Rackmore's Treasure! | Desolace 36.1 30.4 | Rackmore's Log
do Other Fish to Fry | Desolace 35.9 28.8
do The Corrupter #1482 | Desolace 33.0 22.1
do Claim Rackmore's Treasure! | Desolace 32.5 22.5
accept Sceptre of Light | Desolace 38.9 27.2 | Azore Aldamort
do Hand of Iruxos | Desolace 55.0 26.6
do Hate the Hatefury | Desolace 70.1 15.6
do Centaur Bounty #1366 | Desolace 71.4 43.8
turnin Magram Alliance | Desolace 75.0 68.2 | Warug
accept Broken Tears | Desolace 75.0 68.2 | Warug
do Stealing Supplies | Desolace 73.5 73.8
do Carved Centaur Totems #93225 | Desolace 65.6 79.0
do Broken Tears | Desolace 38.6 90.9
turnin Hand of Iruxos | Desolace 25.8 68.2 | Taiga Wisemane
turnin Hate the Hatefury | Desolace 25.3 67.0 | Aka'rai
accept Portals of the Legion | Desolace 25.8 68.2 | Taiga Wisemane
turnin Clam Bait | Desolace 22.6 72.0 | Mai'Lahii
turnin Other Fish to Fry | Desolace 23.3 72.9 | Drulzegar Skraghook
accept Gizelton Caravan | Desolace 45.4 75.3 | Rigger Gizelton
do Portals of the Legion | Desolace 49.6 76.0
do Gizelton Caravan | Desolace 55.7 67.8
turnin Kodo Roundup | Desolace 60.9 61.9 | Smeed Scrabblescrew
turnin Bodyguard for Hire | Desolace 60.9 61.9 | Smeed Scrabblescrew
turnin Gizelton Caravan | Desolace 60.9 61.9 | Smeed Scrabblescrew
accept Bone Collector | Desolace 62.3 39.0 | Bibbly F'utzbuckle
do Sceptre of Light | Desolace 55.2 30.2
turnin Sceptre of Light | Desolace 38.9 27.2 | Azore Aldamort
accept Book of the Ancients | Desolace 38.9 27.2 | Azore Aldamort
accept Notes on Draenethyst | Desolace 38.9 27.2 | Azore Aldamort
do Book of the Ancients | Desolace 28.2 6.7
turnin Claim Rackmore's Treasure! | Desolace 30.0 8.7 | Rackmore's Chest
turnin Book of the Ancients | Desolace 38.9 27.2 | Azore Aldamort
accept Get Me Out of Here! | Desolace 34.0 53.5 | Melizza Brimbuzzle
do Get Me Out of Here! | Desolace 40.2 61.6
turnin Get Me Out of Here! | Desolace 47.8 61.8 | Hornizz Brimbuzzle
accept Ghost-o-plasm Round Up | Desolace 47.8 61.8 | Hornizz Brimbuzzle
do Ghost-o-plasm Round Up | Desolace 64.2 91.6
do Notes on Draenethyst | Desolace 80.9 76.5
turnin Broken Tears | Desolace 75.0 68.2 | Warug
turnin Catch of the Day | Desolace 55.4 55.8 | Nataka Longhorn
turnin The Corrupter #1482 | Desolace 52.2 53.4 | Maurin Bonesplitter
accept The Corrupter #1484 | Desolace 52.2 53.4 | Maurin Bonesplitter
turnin The Corrupter #1484 | Desolace 52.6 54.4 | Takata Steelblade
accept Highway Robbery | Desolace 47.5 54.6 | Extinguished Campfire
turnin Ghost-o-plasm Round Up | Desolace 47.8 61.8 | Hornizz Brimbuzzle
do Bone Collector | Desolace 54.2 58.9
turnin Centaur Bounty #1366 | Desolace 56.2 59.6 | Felgur Twocuts
turnin Carved Centaur Totems #93225 | Desolace 56.3 59.7 | Gurda Wildmane
accept The Corrupter #1488 | Desolace 52.6 54.4 | Takata Steelblade
turnin Bone Collector | Desolace 62.3 39.0 | Bibbly F'utzbuckle
turnin Highway Robbery | Desolace 62.3 39.0 | Bibbly F'utzbuckle
accept On the Lam | Desolace 62.3 39.0 | Bibbly F'utzbuckle
turnin Notes on Draenethyst | Desolace 38.9 27.2 | Azore Aldamort
accept Abridged Notes on Draenethyst | Desolace 38.9 27.2 | Azore Aldamort
turnin Stealing Supplies | Desolace 36.2 79.2 | Uthek the Wise
accept A Cleansing Cry | Desolace 36.2 79.2 | Uthek the Wise
do A Cleansing Cry | Desolace 38.7 95.5
turnin A Cleansing Cry | Desolace 36.2 79.2 | Uthek the Wise
accept Test Your Theory | Desolace 36.2 79.2 | Uthek the Wise
do Test Your Theory | Desolace 42.3 82.2
turnin Portals of the Legion | Desolace 25.8 68.2 | Taiga Wisemane
accept Lost Shipping Crate #94895 | Desolace 23.4 72.6 | Lost Shipping Crate
turnin Alliance Relations #1436 | Orgrimmar 22.6 52.6 | Keldran
turnin Test Your Theory | Shen'dralas 20.9 22.7 | Nerlokh
turnin Hunting in Stranglethorn | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin On the Lam | Stranglethorn Vale 27.0 77.3 | Tokal
turnin Abridged Notes on Draenethyst | Swamp of Sorrows 26.0 31.4 | Magtoor
turnin Lost Shipping Crate #94895 | Riverglades 77.1 52.9 | Friz Frazzlespark
accept Khan Jehn #93196 | Desolace 65.4 84.2 | Orgrul
accept Mountain of Bones | Desolace 65.4 84.2 | Orgrul
accept Outcast Necromancers | Desolace 65.4 84.2 | Orgrul
do Outcast Necromancers | Desolace 63.9 90.5
turnin Outcast Necromancers | Desolace 65.4 84.2 | Orgrul
accept The Testament of Rexxar | Desolace 55.3 68.5 | Rexxar
do The Corrupter #1488 | Desolace 57.0 75.7
accept Khan Hratha | Desolace 43.5 78.9 | Umarak
turnin The Corrupter #1488 | Desolace 52.6 54.4 | Takata Steelblade
accept Twisted Evils | Desolace 62.2 39.6 | Willow
do Khan Hratha | Desolace 29.6 52.0
do Twisted Evils | Desolace 30.4 60.2
accept Legends of Maraudon | Desolace 31.9 63.8 | Cavindra
accept Seed of Life | Desolace 29.1 62.5 | Zaetar's Spirit
accept Vyletongue Corruption #7029 | Desolace 23.2 70.3 | Vark Battlescar
accept Corruption of Earth and Seed #7064 | Desolace 26.9 77.7 | Selendra
turnin Seed of Life | Moonglade 36.2 41.8 | Keeper Remulos
do Mountain of Bones | Shen'dralas 31.8 29.3
turnin Khan Hratha | Desolace 43.5 78.9 | Umarak
accept The Pariah's Instructions | Desolace 50.4 86.6 | Centaur Pariah
turnin Mountain of Bones | Desolace 65.4 84.2 | Orgrul
accept Corrupting Tears | Desolace 65.4 84.2 | Orgrul
do Khan Jehn #93196 | Desolace 73.8 73.9
turnin Khan Jehn #93196 | Desolace 73.8 73.9 | Khan Jehn
do Corrupting Tears | Desolace 75.0 68.2
do Vyletongue Corruption #7029 | Desolace 29.1 62.5
do The Pariah's Instructions | Desolace 29.1 62.5
do Legends of Maraudon | Desolace 29.1 62.5
do Corruption of Earth and Seed #7064 | Desolace 29.1 62.5
turnin Legends of Maraudon | Desolace 29.1 62.5 | Celebras the Redeemed
accept The Scepter of Celebras | Desolace 29.1 62.5 | Celebras the Redeemed
do The Scepter of Celebras | Desolace 29.1 62.5
turnin The Scepter of Celebras | Desolace 29.1 62.5 | Celebras the Redeemed
turnin Vyletongue Corruption #7029 | Desolace 23.2 70.3 | Vark Battlescar
turnin Corruption of Earth and Seed #7064 | Desolace 26.9 77.7 | Selendra
turnin Twisted Evils | Desolace 62.2 39.6 | Willow
turnin Corrupting Tears | Desolace 65.4 84.2 | Orgrul
accept Proof of Concept | Desolace 65.4 84.2 | Orgrul
do Proof of Concept | Desolace 68.4 84.9
turnin Proof of Concept | Desolace 65.4 84.2 | Orgrul
accept No Mercy for the Weak | Desolace 65.4 84.2 | Orgrul
accept Bone Raising | Desolace 65.4 84.2 | Orgrul
turnin The Pariah's Instructions | Desolace 50.4 86.6 | Centaur Pariah
do No Mercy for the Weak | Shen'dralas 45.6 30.8
do Bone Raising | Shen'dralas 37.6 29.4
turnin No Mercy for the Weak | Desolace 65.4 84.2 | Orgrul
turnin Bone Raising | Desolace 65.4 84.2 | Orgrul
accept Bristleback Retreat | Desolace 65.4 84.2 | Orgrul
# From here on it's outside Desolace: do these on your way out.
do Bristleback Retreat | Shen'dralas 58.8 17.9
turnin Bristleback Retreat | Shen'dralas 59.3 53.9 | Hagiak
turnin The Testament of Rexxar | Western Plaguelands 50.8 77.8 | Myranda the Hag
]==] },
{ name = "Feralas 29-50 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Feralas (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Wild Leather Helmet #2850 | Feralas 30.6 42.7 | Pratt McGrubben
accept Wild Leather Vest #2849 | Feralas 30.6 42.7 | Pratt McGrubben
accept The Mark of Quality #2821 | Feralas 30.6 42.7 | Pratt McGrubben
accept WANTED: Ohk'zi | Feralas 31.1 43.8 | WANTED!
accept The Missing Courier #4124 | Feralas 30.4 46.2 | Latronicus Moonspear
accept The High Wilderness | Feralas 31.8 45.6 | Angelas Moonbreeze
accept The Ruins of Solarsal | Feralas 30.3 46.2 | Shandris Feathermoon
do Wild Leather Helmet #2850 | Feralas 25.4 52.0
do Wild Leather Vest #2849 | Feralas 25.4 52.0
turnin The Ruins of Solarsal | Feralas 26.3 52.3 | Solarsal Gazebo
accept Return to Feathermoon Stronghold | Feralas 26.3 52.3 | Solarsal Gazebo
turnin Return to Feathermoon Stronghold | Feralas 30.3 46.2 | Shandris Feathermoon
accept Against the Hatecrest #3130 | Feralas 30.3 46.2 | Shandris Feathermoon
turnin Against the Hatecrest #3130 | Feralas 30.4 46.2 | Latronicus Moonspear
accept Against the Hatecrest #2869 | Feralas 30.4 46.2 | Latronicus Moonspear
turnin The Missing Courier #4124 | Feralas 31.9 45.1 | Ginro Hearthkindle
accept The Missing Courier #4125 | Feralas 31.9 45.1 | Ginro Hearthkindle
accept In Search of Knowledge | Feralas 31.8 45.5 | Troyas Moonbreeze
do Against the Hatecrest #2869 | Feralas 28.7 51.6
turnin Against the Hatecrest #2869 | Feralas 30.4 46.2 | Latronicus Moonspear
accept Against Lord Shalzaru | Feralas 30.4 46.2 | Latronicus Moonspear
do Against Lord Shalzaru | Feralas 28.5 70.5
turnin The Missing Courier #4125 | Feralas 45.4 65.0 | Wrecked Row Boat
accept Boat Wreckage | Feralas 45.4 65.0 | Wrecked Row Boat
do The High Wilderness | Feralas 58.6 64.9
accept Rescue OOX-22/FE! | Feralas 53.4 55.7 | Homing Robot OOX-22/FE
do The Mark of Quality #2821 | Feralas 50.5 59.0
turnin Boat Wreckage | Feralas 31.9 45.1 | Ginro Hearthkindle
accept The Knife Revealed | Feralas 31.9 45.1 | Ginro Hearthkindle
turnin The Knife Revealed | Feralas 32.4 43.8 | Quintis Jonespyre
accept Psychometric Reading | Feralas 32.4 43.8 | Quintis Jonespyre
turnin Psychometric Reading | Feralas 31.9 45.1 | Ginro Hearthkindle
accept The Woodpaw Gnolls | Feralas 31.9 45.1 | Ginro Hearthkindle
turnin Against Lord Shalzaru | Feralas 30.4 46.2 | Latronicus Moonspear
turnin The High Wilderness | Feralas 31.8 45.6 | Angelas Moonbreeze
accept Delivering the Relic | Feralas 30.4 46.2 | Latronicus Moonspear
turnin Delivering the Relic | Feralas 30.1 45.1 | Vestia Moonspear
turnin Wild Leather Helmet #2850 | Feralas 30.6 42.7 | Pratt McGrubben
turnin Wild Leather Vest #2849 | Feralas 30.6 42.7 | Pratt McGrubben
accept Wild Leather Leggings #2852 | Feralas 30.6 42.7 | Pratt McGrubben
accept Wild Leather Boots #2851 | Feralas 30.6 42.7 | Pratt McGrubben
turnin The Mark of Quality #2821 | Feralas 30.6 42.7 | Pratt McGrubben
accept Improved Quality #7733 | Feralas 30.6 42.7 | Pratt McGrubben
do Rescue OOX-22/FE! | Feralas 45.6 43.4
accept Freedom for All Creatures | Feralas 65.9 45.6 | Kindal Moonweaver
do Freedom for All Creatures | Feralas 67.3 46.7
turnin Freedom for All Creatures | Feralas 65.9 45.6 | Kindal Moonweaver
accept Doling Justice #2970 | Feralas 66.0 45.6 | Jer'kai Moonweaver
do Doling Justice #2970 | Feralas 67.0 45.9
turnin Doling Justice #2970 | Feralas 66.0 45.6 | Jer'kai Moonweaver
accept Doling Justice #2972 | Feralas 66.0 45.6 | Jer'kai Moonweaver
turnin The Woodpaw Gnolls | Feralas 73.3 56.3 | Large Leather Backpacks
accept The Writhing Deep | Feralas 73.3 56.3 | Large Leather Backpacks
turnin The Writhing Deep | Feralas 72.1 63.7 | Zukk'ash Pod
accept Freed from the Hive | Feralas 72.1 63.7 | Zukk'ash Pod
do Freed from the Hive | Feralas 72.1 63.8
accept The Crone of the Kraul | Feralas 89.6 46.6 | Falfindel Waywarder
accept Pristine Pesterhide Pelts | Feralas 89.4 46.0 | Kristy Grant
do WANTED: Ohk'zi | Feralas 74.9 25.7
do Improved Quality #7733 | Feralas 52.4 29.7
accept The Giant Guardian | Feralas 42.4 22.0 | Rockbiter
turnin The Giant Guardian | Feralas 38.2 10.3 | Shay Leafrunner
accept Wandering Shay | Feralas 38.2 10.3 | Shay Leafrunner
do Wandering Shay | Feralas 38.2 10.3
turnin Wandering Shay | Feralas 42.4 22.0 | Rockbiter
turnin Improved Quality #7733 | Feralas 30.6 42.7 | Pratt McGrubben
turnin Freed from the Hive | Feralas 31.9 45.1 | Ginro Hearthkindle
accept A Hero's Welcome | Feralas 31.9 45.1 | Ginro Hearthkindle
accept The Stave of Equinex | Feralas 31.8 45.5 | Troyas Moonbreeze
turnin WANTED: Ohk'zi | Feralas 30.4 46.2 | Latronicus Moonspear
turnin A Hero's Welcome | Feralas 30.3 46.2 | Shandris Feathermoon
accept Rise of the Silithid #4267 | Feralas 30.3 46.2 | Shandris Feathermoon
accept Fuel for the Zapping | Feralas 44.8 43.4 | Zorbin Fandazzle
accept Zapped Giants | Feralas 44.8 43.4 | Zorbin Fandazzle
do Fuel for the Zapping | Feralas 44.0 39.2
do Zapped Giants | Feralas 38.2 35.0
do The Stave of Equinex | Feralas 38.8 13.2
turnin The Stave of Equinex | Feralas 38.8 13.2 | Equinex Monolith
turnin Fuel for the Zapping | Feralas 44.8 43.4 | Zorbin Fandazzle
turnin Zapped Giants | Feralas 44.8 43.4 | Zorbin Fandazzle
accept The Sunken Temple #3445 | Feralas 31.8 45.6 | Angelas Moonbreeze
accept Jonespyre's Request #3788 | Feralas 31.0 43.5 | Innkeeper Shyria
accept The Mystery of Morrowgrain | Feralas 32.4 43.8 | Quintis Jonespyre
turnin Jonespyre's Request #3788 | Feralas 32.4 43.8 | Quintis Jonespyre
do The Mystery of Morrowgrain | Feralas 32.4 43.8
do The Crone of the Kraul | The Barrens 42.9 90.2
do Pristine Pesterhide Pelts | Thousand Needles 65.8 49.9
turnin In Search of Knowledge | Teldrassil 55.4 92.2 | Daryn Lightwind
turnin Doling Justice #2972 | Darnassus 39.1 81.6 | Tyrande Whisperwind
turnin Rise of the Silithid #4267 | Darnassus 41.8 85.6 | Gracina Spiritmight
turnin The Sunken Temple #3445 | Tanaris 52.7 45.9 | Marvon Rivetseeker
do Wild Leather Leggings #2852 | Feralas 25.4 52.0
do Wild Leather Boots #2851 | Feralas 25.4 52.0
turnin Wild Leather Leggings #2852 | Feralas 30.6 42.7 | Pratt McGrubben
turnin Wild Leather Boots #2851 | Feralas 30.6 42.7 | Pratt McGrubben
accept Master of the Wild Leather #2853 | Feralas 30.6 42.7 | Pratt McGrubben
turnin The Mystery of Morrowgrain | Feralas 32.4 43.8 | Quintis Jonespyre
accept An Orphan Looking For a Home | Feralas 65.9 45.6 | Kindal Moonweaver
turnin Pristine Pesterhide Pelts | Feralas 89.4 46.0 | Kristy Grant
accept Packaged Pristine Pelts | Feralas 89.4 46.0 | Kristy Grant
turnin The Crone of the Kraul | Feralas 89.6 46.6 | Falfindel Waywarder
turnin Master of the Wild Leather #2853 | Darnassus 64.4 21.5 | Telonis
turnin An Orphan Looking For a Home | Thousand Needles 78.4 74.7 | Quentin
turnin Rescue OOX-22/FE! | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin Packaged Pristine Pelts | Stormwind City 37.8 64.8 | Kimberly Grant
accept The Gordok Taste Test | Feralas 62.5 24.9 | Stomper Kreeg
turnin The Gordok Taste Test | Feralas 62.5 24.9 | Stomper Kreeg
accept Blessed Arcanite Barding #7644 | Feralas 60.3 30.2 | Ancient Equine Spirit
turnin Blessed Arcanite Barding #7644 | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept The Treasure of the Shen'dralar | Feralas 60.3 30.2 | Shen'dralar Ancient
turnin The Treasure of the Shen'dralar | Feralas 62.5 24.9 | Treasure of the Shen'dralar
accept Lethtendris's Web #7488 | Feralas 30.4 46.2 | Latronicus Moonspear
accept Pusillin and the Elder Azj'Tordin | Feralas 76.9 37.4 | Azj'Tordin
accept Free Knot! #5525 | Feralas 62.5 24.9 | Knot Thimblejack
accept The Madness Within | Feralas 60.3 30.2 | Shen'dralar Ancient
accept Arcane Refreshment | Feralas 62.5 24.9 | Lorekeeper Lydros
accept Elven Legends #7482 | Feralas 31.6 43.4 | Scholar Runethorn
accept Unfinished Gordok Business | Feralas 62.5 24.9 | Captain Kromcrush
do Lethtendris's Web #7488 | Feralas 64.8 30.2
do Pusillin and the Elder Azj'Tordin | Feralas 64.8 30.2
do Free Knot! #5525 | Feralas 64.8 30.2
do The Madness Within | Feralas 64.8 30.2
do Arcane Refreshment | Feralas 64.8 30.2
do Elven Legends #7482 | Feralas 64.8 30.2
do Unfinished Gordok Business | Feralas 64.8 30.2
turnin Pusillin and the Elder Azj'Tordin | Feralas 76.9 37.4 | Azj'Tordin
turnin Unfinished Gordok Business | Feralas 62.5 24.9 | Captain Kromcrush
turnin Arcane Refreshment | Feralas 62.5 24.9 | Lorekeeper Lydros
turnin Free Knot! #5525 | Feralas 62.5 24.9 | Knot Thimblejack
turnin The Madness Within | Feralas 60.3 30.2 | Shen'dralar Ancient
turnin Elven Legends #7482 | Feralas 31.6 43.4 | Scholar Runethorn
turnin Lethtendris's Web #7488 | Feralas 30.4 46.2 | Latronicus Moonspear
]==] },
{ name = "Feralas 43-50 quests (Horde)", faction = "H", text = [==[
# Zone guide for Feralas (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept War on the Woodpaw | Feralas 74.9 42.5 | Hadoken Swiftstrider
accept Dark Ceremony | Feralas 75.8 43.6 | Rok Orhan
accept The Ogres of Feralas #2975 | Feralas 75.8 43.6 | Rok Orhan
accept A Strange Request | Feralas 74.4 43.4 | Witch Doctor Uzer'i
accept Wild Leather Helmet #2857 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept Wild Leather Vest #2856 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept The Mark of Quality #2822 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept Lost for Words | Feralas 74.9 44.0 | Blaise Montgomery
accept Gordunni Cobalt | Feralas 75.7 44.3 | Orwin Gizzmick
accept A New Cloak's Sheen | Feralas 75.9 42.7 | Krueg Skullsplitter
do The Ogres of Feralas #2975 | Feralas 75.4 33.8
do Gordunni Cobalt | Feralas 75.1 32.4
do War on the Woodpaw | Feralas 72.8 39.9
do A New Cloak's Sheen | Feralas 69.4 47.1
do The Mark of Quality #2822 | Feralas 56.0 56.5
turnin War on the Woodpaw | Feralas 74.9 42.5 | Hadoken Swiftstrider
turnin The Ogres of Feralas #2975 | Feralas 75.8 43.6 | Rok Orhan
turnin The Mark of Quality #2822 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept Alpha Strike | Feralas 74.9 42.5 | Hadoken Swiftstrider
accept The Ogres of Feralas #2980 | Feralas 75.8 43.6 | Rok Orhan
accept Improved Quality #7734 | Feralas 74.4 42.9 | Jangdor Swiftstrider
do Alpha Strike | Feralas 73.3 56.2
do The Ogres of Feralas #2980 | Feralas 61.5 55.5
accept Rescue OOX-22/FE! | Feralas 53.4 55.7 | Homing Robot OOX-22/FE
do Improved Quality #7734 | Feralas 55.0 32.5
do Wild Leather Helmet #2857 | Feralas 64.4 32.1
do Wild Leather Vest #2856 | Feralas 64.4 32.1
do Lost for Words | Feralas 66.6 38.2
turnin Alpha Strike | Feralas 74.9 42.5 | Hadoken Swiftstrider
turnin The Ogres of Feralas #2980 | Feralas 75.8 43.6 | Rok Orhan
turnin Wild Leather Helmet #2857 | Feralas 74.4 42.9 | Jangdor Swiftstrider
turnin Wild Leather Vest #2856 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept Wild Leather Leggings #2859 | Feralas 74.4 42.9 | Jangdor Swiftstrider
turnin Improved Quality #7734 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept Woodpaw Investigation | Feralas 74.9 42.5 | Hadoken Swiftstrider
turnin Gordunni Cobalt | Feralas 75.7 44.3 | Orwin Gizzmick
turnin A New Cloak's Sheen | Feralas 75.9 42.7 | Krueg Skullsplitter
accept A Grim Discovery #2974 | Feralas 75.9 42.7 | Krueg Skullsplitter
do A Grim Discovery #2974 | Feralas 69.5 39.3
turnin Woodpaw Investigation | Feralas 71.6 55.9 | Woodpaw Battle Map
accept The Battle Plans | Feralas 71.6 55.9 | Woodpaw Battle Map
turnin A Grim Discovery #2974 | Feralas 75.9 42.7 | Krueg Skullsplitter
accept A Grim Discovery #2976 | Feralas 75.9 42.7 | Krueg Skullsplitter
turnin The Battle Plans | Feralas 74.9 42.5 | Hadoken Swiftstrider
accept Zukk'ash Infestation | Feralas 74.9 42.5 | Hadoken Swiftstrider
accept Stinglasher | Feralas 74.9 42.5 | Hadoken Swiftstrider
turnin Lost for Words | Feralas 74.9 44.0 | Blaise Montgomery
do Zukk'ash Infestation | Feralas 75.8 60.0
do Stinglasher | Feralas 75.6 60.8
turnin Zukk'ash Infestation | Feralas 74.9 42.5 | Hadoken Swiftstrider
turnin Stinglasher | Feralas 74.9 42.5 | Hadoken Swiftstrider
accept Zukk'ash Report | Feralas 74.9 42.5 | Hadoken Swiftstrider
accept Hippogryph Muisek | Feralas 74.4 43.4 | Witch Doctor Uzer'i
accept Natural Materials | Feralas 74.4 43.4 | Witch Doctor Uzer'i
accept Wild Leather Boots #2858 | Feralas 74.4 42.9 | Jangdor Swiftstrider
do Natural Materials | Feralas 73.9 38.8
do Hippogryph Muisek | Feralas 56.9 64.0
do Dark Ceremony | Feralas 62.9 69.5
turnin Hippogryph Muisek | Feralas 74.4 43.4 | Witch Doctor Uzer'i
accept Faerie Dragon Muisek | Feralas 74.4 43.4 | Witch Doctor Uzer'i
turnin Natural Materials | Feralas 74.4 43.4 | Witch Doctor Uzer'i
turnin Dark Ceremony | Feralas 75.8 43.6 | Rok Orhan
accept The Gordunni Orb | Feralas 75.8 43.6 | Rok Orhan
accept Dark Heart | Feralas 76.2 43.8 | Talo Thornhoof
accept Vengeance on the Northspring | Feralas 76.2 43.8 | Talo Thornhoof
do Faerie Dragon Muisek | Feralas 69.4 47.1
do Wild Leather Boots #2858 | Feralas 64.4 32.1
do Wild Leather Leggings #2859 | Feralas 64.4 32.1
do Rescue OOX-22/FE! | Feralas 45.6 43.4
accept Fuel for the Zapping | Feralas 44.8 43.4 | Zorbin Fandazzle
accept Zapped Giants | Feralas 44.8 43.4 | Zorbin Fandazzle
do Fuel for the Zapping | Feralas 44.0 39.2
do Zapped Giants | Feralas 38.2 35.0
turnin Fuel for the Zapping | Feralas 44.8 43.4 | Zorbin Fandazzle
turnin Zapped Giants | Feralas 44.8 43.4 | Zorbin Fandazzle
do Vengeance on the Northspring | Feralas 42.1 12.5
do Dark Heart | Feralas 40.6 8.6
turnin A Grim Discovery #2976 | Orgrimmar 75.2 34.2 | Belgrom Rockmaul
turnin Zukk'ash Report | Orgrimmar 56.3 46.7 | Zilzibin Drumlore
turnin A Strange Request | Orgrimmar 49.5 50.6 | Neeru Fireblade
turnin The Gordunni Orb | Orgrimmar 39.2 86.3 | Uthel'nay
turnin Wild Leather Boots #2858 | Feralas 74.4 42.9 | Jangdor Swiftstrider
turnin Wild Leather Leggings #2859 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept Master of the Wild Leather #2860 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept The Sunken Temple #3380 | Feralas 74.4 43.4 | Witch Doctor Uzer'i
turnin Faerie Dragon Muisek | Feralas 74.4 43.4 | Witch Doctor Uzer'i
accept Treant Muisek | Feralas 74.4 43.4 | Witch Doctor Uzer'i
turnin Dark Heart | Feralas 76.2 43.8 | Talo Thornhoof
turnin Vengeance on the Northspring | Feralas 76.2 43.8 | Talo Thornhoof
accept The Strength of Corruption | Feralas 76.2 43.8 | Talo Thornhoof
do Treant Muisek | Feralas 73.9 38.8
turnin The Sunken Temple #3380 | Tanaris 52.7 45.9 | Marvon Rivetseeker
turnin Master of the Wild Leather #2860 | Thunder Bluff 41.5 42.6 | Una
do The Strength of Corruption | Felwood 50.4 12.6
turnin Treant Muisek | Feralas 74.4 43.4 | Witch Doctor Uzer'i
accept Mountain Giant Muisek | Feralas 74.4 43.4 | Witch Doctor Uzer'i
turnin The Strength of Corruption | Feralas 76.2 43.8 | Talo Thornhoof
do Mountain Giant Muisek | Feralas 40.7 24.4
turnin Mountain Giant Muisek | Feralas 74.4 43.4 | Witch Doctor Uzer'i
accept Weapons of Spirit | Feralas 74.4 43.4 | Witch Doctor Uzer'i
turnin Weapons of Spirit | Feralas 74.4 43.4 | Witch Doctor Uzer'i
turnin Rescue OOX-22/FE! | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
accept The Gordok Taste Test | Feralas 62.5 24.9 | Stomper Kreeg
turnin The Gordok Taste Test | Feralas 62.5 24.9 | Stomper Kreeg
accept The Treasure of the Shen'dralar | Feralas 60.3 30.2 | Shen'dralar Ancient
turnin The Treasure of the Shen'dralar | Feralas 62.5 24.9 | Treasure of the Shen'dralar
accept Lethtendris's Web #7489 | Feralas 76.2 43.8 | Talo Thornhoof
accept Pusillin and the Elder Azj'Tordin | Feralas 76.9 37.4 | Azj'Tordin
accept Free Knot! #5525 | Feralas 62.5 24.9 | Knot Thimblejack
accept The Madness Within | Feralas 60.3 30.2 | Shen'dralar Ancient
accept Arcane Refreshment | Feralas 62.5 24.9 | Lorekeeper Lydros
accept Elven Legends #7481 | Feralas 74.4 44.0 | Sage Korolusk
accept Unfinished Gordok Business | Feralas 62.5 24.9 | Captain Kromcrush
do Lethtendris's Web #7489 | Feralas 64.8 30.2
do Pusillin and the Elder Azj'Tordin | Feralas 64.8 30.2
do Free Knot! #5525 | Feralas 64.8 30.2
do The Madness Within | Feralas 64.8 30.2
do Arcane Refreshment | Feralas 64.8 30.2
do Elven Legends #7481 | Feralas 64.8 30.2
do Unfinished Gordok Business | Feralas 64.8 30.2
turnin The Madness Within | Feralas 60.3 30.2 | Shen'dralar Ancient
turnin Unfinished Gordok Business | Feralas 62.5 24.9 | Captain Kromcrush
turnin Arcane Refreshment | Feralas 62.5 24.9 | Lorekeeper Lydros
turnin Free Knot! #5525 | Feralas 62.5 24.9 | Knot Thimblejack
turnin Pusillin and the Elder Azj'Tordin | Feralas 76.9 37.4 | Azj'Tordin
turnin Lethtendris's Web #7489 | Feralas 76.2 43.8 | Talo Thornhoof
turnin Elven Legends #7481 | Feralas 74.4 44.0 | Sage Korolusk
]==] },
{ name = "Dustwallow Marsh 30-44 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Dustwallow Marsh (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Journey to Astranaar | Dustwallow Marsh 66.5 45.2 | Fiora Longears
accept Highperch Venom | Dustwallow Marsh 66.5 45.2 | Fiora Longears
accept They Call Him Smiling Jim | Dustwallow Marsh 66.2 46.1 | Guard Byron
accept Mudrock Soup and Bugs | Dustwallow Marsh 66.3 45.5 | Morgan Stern
turnin They Call Him Smiling Jim | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
accept The Missing Diplomat #1265 | Dustwallow Marsh 68.0 48.7 | Commander Samaul
do Mudrock Soup and Bugs | Dustwallow Marsh 61.4 55.2
do The Missing Diplomat #1265 | Dustwallow Marsh 59.9 40.9
accept Soothing Spices | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
accept The Orc Report | Dustwallow Marsh 55.4 25.9 | Loose Dirt
accept Stinky's Escape #1222 | Dustwallow Marsh 46.9 17.5 | "Stinky" Ignatz
accept Hungry! | Dustwallow Marsh 35.2 38.3 | Mudcrush Durtfeet
accept Suspicious Hoofprints #1284 | Dustwallow Marsh 29.7 47.6 | Hoofprints
accept The Black Shield #1253 | Dustwallow Marsh 29.6 48.6 | Black Shield
accept Lieutenant Paval Reethe #1252 | Dustwallow Marsh 29.8 48.2 | Theramore Guard Badge
do Highperch Venom | Thousand Needles 11.2 34.6
turnin Journey to Astranaar | Ashenvale 34.7 48.8 | Shindrell Swiftfire
turnin The Missing Diplomat #1265 | Dustwallow Marsh 66.4 49.3 | Archmage Tervosh
accept The Missing Diplomat #1266 | Dustwallow Marsh 66.4 49.3 | Archmage Tervosh
do Soothing Spices | Dustwallow Marsh 66.4 51.5
turnin Suspicious Hoofprints #1284 | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
turnin The Black Shield #1253 | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
turnin Lieutenant Paval Reethe #1252 | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
accept The Black Shield #1319 | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
accept Lieutenant Paval Reethe #1259 | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
turnin Lieutenant Paval Reethe #1259 | Dustwallow Marsh 68.0 48.1 | Adjutant Tesoran
accept Daelin's Men | Dustwallow Marsh 68.0 48.1 | Adjutant Tesoran
turnin Daelin's Men | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
accept The Deserters #1286 | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
turnin Soothing Spices | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
accept Jarl Needs Eyes | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
do Hungry! | Dustwallow Marsh 57.0 21.2
do Stinky's Escape #1222 | Dustwallow Marsh 48.9 24.6
turnin The Missing Diplomat #1266 | Dustwallow Marsh 45.2 24.6 | Private Hendel
accept The Missing Diplomat #1324 | Dustwallow Marsh 45.2 24.6 | Private Hendel
do The Missing Diplomat #1324 | Dustwallow Marsh 45.2 24.6
do Jarl Needs Eyes | Dustwallow Marsh 35.0 21.5
turnin Hungry! | Dustwallow Marsh 35.2 38.3 | Mudcrush Durtfeet
turnin The Deserters #1286 | Dustwallow Marsh 36.1 54.3 | Balos Jacken
accept The Deserters #1287 | Dustwallow Marsh 36.1 54.3 | Balos Jacken
turnin Jarl Needs Eyes | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
turnin The Orc Report | Dustwallow Marsh 65.0 47.0 | Theramore Lieutenant
accept Captain Vimes | Dustwallow Marsh 65.0 47.0 | Theramore Lieutenant
turnin The Black Shield #1319 | Dustwallow Marsh 64.8 50.4 | Caz Twosprocket
accept The Black Shield #1320 | Dustwallow Marsh 64.8 50.4 | Caz Twosprocket
turnin The Missing Diplomat #1324 | Dustwallow Marsh 66.4 49.3 | Archmage Tervosh
accept The Missing Diplomat #1267 | Dustwallow Marsh 66.3 49.0 | Lady Jaina Proudmoore
turnin The Missing Diplomat #1267 | Dustwallow Marsh 66.3 49.0 | Lady Jaina Proudmoore
turnin Captain Vimes | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
turnin The Black Shield #1320 | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
turnin The Deserters #1287 | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
turnin Mudrock Soup and Bugs | Dustwallow Marsh 66.3 45.5 | Morgan Stern
turnin Stinky's Escape #1222 | Dustwallow Marsh 66.3 45.5 | Morgan Stern
accept Sword in the Slime | Dustwallow Marsh 65.5 45.4 | Guard Jameson
do Sword in the Slime | Dustwallow Marsh 54.5 54.6
turnin Sword in the Slime | Dustwallow Marsh 65.5 45.4 | Guard Jameson
turnin Highperch Venom | Dustwallow Marsh 66.5 45.2 | Fiora Longears
accept Shadowshard Fragments #7070 | Dustwallow Marsh 66.4 49.3 | Archmage Tervosh
accept Cleansing of the Orb of Orahil | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Mana Surges | Dustwallow Marsh 46.1 57.1 | Tabetha
accept The Infernal Orb | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Mage's Wand | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Mage's Wand | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Hidden Secrets | Dustwallow Marsh 46.1 57.1 | Tabetha
do Mana Surges | Dustwallow Marsh 45.8 56.9
do Cleansing of the Orb of Orahil | Dustwallow Marsh 45.8 57.0
accept Active Ingredient | Dustwallow Marsh 41.0 75.7 | Gizzix Grimegurgle
accept Dragon Scales, Post Burnt Tails | Dustwallow Marsh 41.0 75.7 | Drazzit Dripvalve
accept Whelps are the Worst! | Dustwallow Marsh 41.0 75.7 | Drazzit Dripvalve
do Dragon Scales, Post Burnt Tails | Dustwallow Marsh 41.8 75.4
do Active Ingredient | Dustwallow Marsh 42.3 72.7
do Whelps are the Worst! | Dustwallow Marsh 42.2 76.4
turnin Dragon Scales, Post Burnt Tails | Dustwallow Marsh 41.0 75.7 | Drazzit Dripvalve
turnin Active Ingredient | Dustwallow Marsh 41.0 75.7 | Gizzix Grimegurgle
turnin Whelps are the Worst! | Dustwallow Marsh 41.0 75.7 | Drazzit Dripvalve
accept Cortello's Riddle #626 | Dustwallow Marsh 31.1 66.1 | Musty Scroll
do Shadowshard Fragments #7070 | Desolace 27.5 54.2
do The Infernal Orb | Desolace 80.3 77.0
accept Elrick, Paladin of the Silver Hand | Dustwallow Marsh 66.5 45.4 | Elrick
do Elrick, Paladin of the Silver Hand | Dustwallow Marsh 66.5 45.4
turnin Elrick, Paladin of the Silver Hand | Dustwallow Marsh 66.6 45.2 | Innkeeper Janene
accept Triage #6624 | Dustwallow Marsh 67.8 49.0 | Doctor Gustaf VanHowzen
do Triage #6624 | Dustwallow Marsh 67.8 49.1
turnin Triage #6624 | Dustwallow Marsh 67.8 49.0 | Doctor Gustaf VanHowzen
turnin Shadowshard Fragments #7070 | Dustwallow Marsh 66.4 49.3 | Archmage Tervosh
accept Your First Horse #98166 | Dustwallow Marsh 65.2 51.5 | Gregor MacVince
do Your First Horse #98166 | Dustwallow Marsh 65.2 51.4
turnin Your First Horse #98166 | Dustwallow Marsh 65.2 51.5 | Gregor MacVince
accept Tiara of the Deep | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Cleansing of the Orb of Orahil | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Returning the Cleansed Orb | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Mana Surges | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Celestial Power | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Celestial Power | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin The Infernal Orb | Dustwallow Marsh 46.1 57.1 | Tabetha
accept The Exorcism | Dustwallow Marsh 46.1 57.1 | Tabetha
do The Exorcism | Dustwallow Marsh 45.8 57.0
turnin The Exorcism | Dustwallow Marsh 46.1 57.1 | Tabetha
do Tiara of the Deep | Tanaris 38.7 20.1
turnin Returning the Cleansed Orb | The Barrens 62.5 35.4 | Menara Voidrender
turnin Hidden Secrets | Thousand Needles 78.3 75.7 | Magus Tirth
turnin Cortello's Riddle #626 | The Hinterlands 80.8 46.8 | Cortello's Treasure
accept Watch Yer Back | Dustwallow Marsh 66.2 45.1 | Sully McCleary
do Watch Yer Back | Dustwallow Marsh 63.4 42.3
turnin Watch Yer Back | Dustwallow Marsh 63.4 42.3 | Sully McCleary
accept The Return of the King? | Dustwallow Marsh 63.4 42.3 | Sully McCleary
do The Return of the King? | Dustwallow Marsh 66.3 49.4
turnin The Return of the King? | Dustwallow Marsh 63.4 42.3 | Sully McCleary
accept Somber News | Dustwallow Marsh 75.3 14.1 | Perfumed Note
turnin Somber News | Dustwallow Marsh 63.4 42.3 | Sully McCleary
accept Shaw Needs To Know | Dustwallow Marsh 63.4 42.3 | Sully McCleary
turnin Shaw Needs To Know | Stormwind City 78.3 70.7 | Master Mathias Shaw
accept A Bit of Wet Work | Dustwallow Marsh 63.4 42.3 | Sully McCleary
turnin A Bit of Wet Work | Dustwallow Marsh 63.4 42.3 | Sully McCleary
accept An Epic Ride #99366 | Dustwallow Marsh 65.2 51.5 | Gregor MacVince
do An Epic Ride #99366 | Dustwallow Marsh 65.2 51.8
turnin An Epic Ride #99366 | Dustwallow Marsh 65.2 51.5 | Gregor MacVince
turnin Tiara of the Deep | Dustwallow Marsh 46.1 57.1 | Tabetha
accept The Secret Prison | Dustwallow Marsh 63.4 42.3 | Sully McCleary
accept The Man in the Iron Chains | Dustwallow Marsh 75.3 14.1 | Mason Connery
do The Secret Prison | Dustwallow Marsh 75.3 14.1
do The Man in the Iron Chains | Dustwallow Marsh 75.3 14.1
turnin The Man in the Iron Chains | Dustwallow Marsh 75.3 14.1 | Mason Connery
turnin The Secret Prison | Dustwallow Marsh 75.3 14.1 | Perfumed Note
]==] },
{ name = "Dustwallow Marsh 35-44 quests (Horde)", faction = "H", text = [==[
# Zone guide for Dustwallow Marsh (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Suspicious Hoofprints #1268 | Dustwallow Marsh 29.7 47.6 | Hoofprints
accept The Black Shield #1251 | Dustwallow Marsh 29.6 48.6 | Black Shield
accept Lieutenant Paval Reethe #1269 | Dustwallow Marsh 29.8 48.2 | Theramore Guard Badge
accept Hungry! | Dustwallow Marsh 35.2 38.3 | Mudcrush Durtfeet
accept Theramore Spies | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
do Theramore Spies | Dustwallow Marsh 38.0 33.9
turnin Theramore Spies | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
turnin Suspicious Hoofprints #1268 | Dustwallow Marsh 36.4 31.9 | Krog
turnin The Black Shield #1251 | Dustwallow Marsh 36.4 31.9 | Krog
turnin Lieutenant Paval Reethe #1269 | Dustwallow Marsh 36.4 31.9 | Krog
accept The Black Shield #1321 | Dustwallow Marsh 36.4 31.9 | Krog
accept The Theramore Docks | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
turnin The Black Shield #1321 | Dustwallow Marsh 36.5 30.8 | Do'gol
accept The Black Shield #1322 | Dustwallow Marsh 36.5 30.8 | Do'gol
accept Questioning Reethe | Dustwallow Marsh 41.0 36.7 | Ogron
do Questioning Reethe | Dustwallow Marsh 42.6 38.1
do The Black Shield #1322 | Dustwallow Marsh 49.2 45.2
accept Soothing Spices | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
accept The Lost Report | Dustwallow Marsh 55.4 25.9 | Loose Dirt
do Hungry! | Dustwallow Marsh 57.0 21.2
accept Stinky's Escape #1270 | Dustwallow Marsh 46.9 17.5 | "Stinky" Ignatz
turnin Questioning Reethe | Dustwallow Marsh 36.4 31.9 | Krog
turnin The Black Shield #1322 | Dustwallow Marsh 36.5 30.8 | Do'gol
turnin The Lost Report | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
accept The Black Shield #1323 | Dustwallow Marsh 36.5 30.8 | Do'gol
turnin The Black Shield #1323 | Dustwallow Marsh 36.4 31.9 | Krog
accept The Black Shield #1276 | Dustwallow Marsh 36.4 31.9 | Krog
do Soothing Spices | Dustwallow Marsh 66.4 51.5
do The Theramore Docks | Dustwallow Marsh 71.5 51.2
accept The Severed Head | Dustwallow Marsh 55.4 25.9 | Loose Dirt
turnin Soothing Spices | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
accept Jarl Needs Eyes | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
do Stinky's Escape #1270 | Dustwallow Marsh 48.9 24.6
do Jarl Needs Eyes | Dustwallow Marsh 35.0 21.5
turnin The Severed Head | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
turnin The Theramore Docks | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
accept The Troll Witchdoctor | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
turnin Hungry! | Dustwallow Marsh 35.2 38.3 | Mudcrush Durtfeet
accept Cortello's Riddle #626 | Dustwallow Marsh 31.1 66.1 | Musty Scroll
turnin Stinky's Escape #1270 | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin The Black Shield #1276 | Thunder Bluff 54.0 80.8 | Mosarn
turnin Cortello's Riddle #626 | The Hinterlands 80.8 46.8 | Cortello's Treasure
turnin The Troll Witchdoctor | Stranglethorn Vale 32.3 27.7 | Kin'weelay
turnin Jarl Needs Eyes | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
accept Army of the Black Dragon | Dustwallow Marsh 37.4 31.4 | Tharg
accept Identifying the Brood | Dustwallow Marsh 37.2 33.1 | Draz'Zilb
accept Overlord Mok'Morokk's Concern | Dustwallow Marsh 36.3 31.4 | Overlord Mok'Morokk
accept Skin Careful, Skin Sharp | Dustwallow Marsh 36.4 30.8 | Krak
accept Report to Zor | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
do Army of the Black Dragon | Dustwallow Marsh 39.4 64.4
do Skin Careful, Skin Sharp | Dustwallow Marsh 38.2 69.0
do Identifying the Brood | Dustwallow Marsh 40.0 70.4
do Overlord Mok'Morokk's Concern | Dustwallow Marsh 38.7 65.6
turnin Army of the Black Dragon | Dustwallow Marsh 37.4 31.4 | Tharg
turnin Identifying the Brood | Dustwallow Marsh 37.2 33.1 | Draz'Zilb
accept The Brood of Onyxia #1170 | Dustwallow Marsh 37.2 33.1 | Draz'Zilb
turnin Overlord Mok'Morokk's Concern | Dustwallow Marsh 36.3 31.4 | Overlord Mok'Morokk
turnin The Brood of Onyxia #1170 | Dustwallow Marsh 36.3 31.4 | Overlord Mok'Morokk
turnin Skin Careful, Skin Sharp | Dustwallow Marsh 36.4 30.8 | Krak
accept The Brood of Onyxia #1171 | Dustwallow Marsh 36.3 31.4 | Overlord Mok'Morokk
turnin The Brood of Onyxia #1171 | Dustwallow Marsh 37.2 33.1 | Draz'Zilb
accept Cleansing of the Orb of Orahil | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Mana Surges | Dustwallow Marsh 46.1 57.1 | Tabetha
accept The Infernal Orb | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Mage's Wand | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Mage's Wand | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Tiara of the Deep | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Hidden Secrets | Dustwallow Marsh 46.1 57.1 | Tabetha
do Cleansing of the Orb of Orahil | Dustwallow Marsh 45.8 57.0
accept Active Ingredient | Dustwallow Marsh 41.0 75.7 | Gizzix Grimegurgle
accept Dragon Scales, Post Burnt Tails | Dustwallow Marsh 41.0 75.7 | Drazzit Dripvalve
accept Whelps are the Worst! | Dustwallow Marsh 41.0 75.7 | Drazzit Dripvalve
do Dragon Scales, Post Burnt Tails | Dustwallow Marsh 41.8 75.4
do Active Ingredient | Dustwallow Marsh 42.3 72.7
do Whelps are the Worst! | Dustwallow Marsh 42.2 76.4
turnin Dragon Scales, Post Burnt Tails | Dustwallow Marsh 41.0 75.7 | Drazzit Dripvalve
turnin Active Ingredient | Dustwallow Marsh 41.0 75.7 | Gizzix Grimegurgle
turnin Whelps are the Worst! | Dustwallow Marsh 41.0 75.7 | Drazzit Dripvalve
do Tiara of the Deep | Tanaris 38.7 20.1
do The Infernal Orb | Desolace 80.3 77.0
accept The Brood of Onyxia #1172 | Dustwallow Marsh 37.2 33.1 | Draz'Zilb
turnin Tiara of the Deep | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Cleansing of the Orb of Orahil | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Returning the Cleansed Orb | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin The Infernal Orb | Dustwallow Marsh 46.1 57.1 | Tabetha
accept The Exorcism | Dustwallow Marsh 46.1 57.1 | Tabetha
do Mana Surges | Dustwallow Marsh 45.8 56.9
do The Exorcism | Dustwallow Marsh 45.8 57.0
turnin Mana Surges | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Celestial Power | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Celestial Power | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin The Exorcism | Dustwallow Marsh 46.1 57.1 | Tabetha
do The Brood of Onyxia #1172 | Dustwallow Marsh 48.5 73.6
turnin The Brood of Onyxia #1172 | Dustwallow Marsh 37.2 33.1 | Draz'Zilb
accept Challenge Overlord Mok'Morokk | Dustwallow Marsh 36.3 31.4 | Overlord Mok'Morokk
do Challenge Overlord Mok'Morokk | Dustwallow Marsh 36.3 31.4
turnin Challenge Overlord Mok'Morokk | Dustwallow Marsh 37.2 33.1 | Draz'Zilb
turnin Returning the Cleansed Orb | The Barrens 62.5 35.4 | Menara Voidrender
turnin Report to Zor | Orgrimmar 38.9 38.4 | Zor Lonetree
turnin Hidden Secrets | Thousand Needles 78.3 75.7 | Magus Tirth
accept The Elite of the Elite | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
turnin The Elite of the Elite | Dustwallow Marsh 70.3 18.8 | Sergeant Ulka
accept Right Place, Wrong Time | Dustwallow Marsh 70.3 18.8 | Sergeant Ulka
do Right Place, Wrong Time | Dustwallow Marsh 70.3 18.8
turnin Right Place, Wrong Time | Dustwallow Marsh 70.3 18.8 | Sergeant Ulka
accept Bad News for Folkar | Dustwallow Marsh 75.3 14.1 | Perfumed Note
turnin Bad News for Folkar | Dustwallow Marsh 75.3 14.1 | Commander Folkar
accept Thrall Needs to Know | Dustwallow Marsh 75.3 14.1 | Commander Folkar
turnin Thrall Needs to Know | Orgrimmar 31.7 37.8 | Thrall
accept Ascension... | Dustwallow Marsh 56.7 87.7 | Emberstrife
turnin Ascension... | Desolace 55.3 68.5 | Rexxar
accept No Orc Left Behind | Dustwallow Marsh 70.3 18.8 | Sergeant Ulka
accept A Little Payback | Dustwallow Marsh 70.3 18.8 | Sergeant Ulka
accept Blood Red Bandanas | Dustwallow Marsh 70.3 18.8 | Sergeant Ulka
accept The Man in the Iron Chains | Dustwallow Marsh 75.3 14.1 | Mason Connery
do No Orc Left Behind | Dustwallow Marsh 75.3 14.1
do A Little Payback | Dustwallow Marsh 75.3 14.1
do Blood Red Bandanas | Dustwallow Marsh 75.3 14.1
do The Man in the Iron Chains | Dustwallow Marsh 75.3 14.1
turnin The Man in the Iron Chains | Dustwallow Marsh 75.3 14.1 | Mason Connery
turnin No Orc Left Behind | Dustwallow Marsh 75.3 14.1 | Commander Folkar
turnin A Little Payback | Dustwallow Marsh 70.3 18.8 | Sergeant Ulka
turnin Blood Red Bandanas | Orgrimmar 34.3 39.4 | Eitrigg
accept The Honor of the Kor'kron | Dustwallow Marsh 75.3 14.1 | Commander Folkar
do The Honor of the Kor'kron | Dustwallow Marsh 75.3 14.1
turnin The Honor of the Kor'kron | Dustwallow Marsh 75.3 14.1 | Perfumed Note
]==] },
{ name = "Tanaris 40-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Tanaris (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Shipping and Handling #95383 | Tanaris 67.6 23.2 | Wharfmaster Steamfizzle
turnin Shipping and Handling #95383 | Tanaris 67.4 24.0 | Tazzik
accept Coming to Collect | Tanaris 67.4 24.0 | Tazzik
accept Safety First #1189 | Tanaris 51.0 27.2 | Shreev
turnin Coming to Collect | Tanaris 51.7 27.8 | Fizbuz Mithril
accept Tazzik's Dues | Tanaris 51.7 27.8 | Fizbuz Mithril
do Tazzik's Dues | Tanaris 67.4 24.0
turnin Tazzik's Dues | Tanaris 67.4 24.0 | Tazzik
accept Consolation Prize | Tanaris 67.4 24.0 | Tazzik
accept Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept Pirate Hats Ahoy! | Tanaris 66.6 22.3 | Haughty Modiste
accept Southsea Shakedown | Tanaris 67.1 23.9 | Security Chief Bilgewhizzle
accept Stoley's Shipment | Tanaris 67.1 24.0 | Stoley
accept WANTED: Andre Firebeard | Tanaris 66.8 22.3 | Wanted Poster
accept WANTED: Caliph Scorpidsting | Tanaris 66.8 22.3 | Wanted Poster
do Pirate Hats Ahoy! | Tanaris 71.2 43.5
do Southsea Shakedown | Tanaris 71.0 43.1
do WANTED: Andre Firebeard | Tanaris 73.4 47.1
do Stoley's Shipment | Tanaris 72.2 46.8
do WANTED: Caliph Scorpidsting | Tanaris 61.8 38.2
accept Overseas Delivery | Tanaris 52.5 27.9 | Innkeeper Fizzgrimble
turnin WANTED: Caliph Scorpidsting | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept Wastewander Justice | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept Water Pouch Bounty #1707 | Tanaris 52.5 28.4 | Spigot Operator Luglunket
accept Gnomish Garbage | Tanaris 52.3 26.9 | Jhordy Lapforge
turnin Gnomish Garbage | Tanaris 52.3 26.9 | Jhordy Lapforge
do Water Pouch Bounty #1707 | Tanaris 58.6 36.7
do Wastewander Justice | Tanaris 62.8 33.4
turnin Pirate Hats Ahoy! | Tanaris 66.6 22.3 | Haughty Modiste
turnin Stoley's Shipment | Tanaris 67.1 24.0 | Stoley
turnin Southsea Shakedown | Tanaris 67.1 23.9 | Security Chief Bilgewhizzle
turnin WANTED: Andre Firebeard | Tanaris 67.1 23.9 | Security Chief Bilgewhizzle
accept Deliver to MacKinley | Tanaris 67.1 24.0 | Stoley
accept Dunemaul Dues | Tanaris 67.1 23.9 | Security Chief Bilgewhizzle
turnin Water Pouch Bounty #1707 | Tanaris 52.5 28.4 | Spigot Operator Luglunket
turnin Wastewander Justice | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept More Wastewander Justice | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept Troll Temper | Tanaris 51.4 28.8 | Trenton Lighthammer
accept Gadgetzan Water Survey | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
do Gadgetzan Water Survey | Tanaris 39.0 29.0
turnin Gadgetzan Water Survey | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
accept Noxious Lair Investigation | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
do Noxious Lair Investigation | Tanaris 34.2 39.8
do Dunemaul Dues | Tanaris 40.5 50.6
accept Challenge of the Desert Wolf | Tanaris 43.0 41.3 | Odd Totem
do Challenge of the Desert Wolf | Tanaris 45.8 37.8
turnin Challenge of the Desert Wolf | Tanaris 45.7 37.7 | Odd Totem
turnin Noxious Lair Investigation | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept The Scrimshank Redemption | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
do The Scrimshank Redemption | Tanaris 56.0 71.2
do More Wastewander Justice | Tanaris 58.6 36.7
turnin Dunemaul Dues | Tanaris 67.1 23.9 | Security Chief Bilgewhizzle
accept Scarab Shells | Tanaris 51.6 26.8 | Tran'rek
turnin The Scrimshank Redemption | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
accept Insect Part Analysis #110 | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
turnin Insect Part Analysis #110 | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept Insect Part Analysis #113 | Tanaris 50.9 27.0 | Alchemist Pestlezugg
turnin Insect Part Analysis #113 | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
accept Gahz'ridian | Tanaris 52.7 45.9 | Marvon Rivetseeker
do Gahz'ridian | Tanaris 48.4 44.4
turnin Gahz'ridian | Tanaris 52.7 45.9 | Marvon Rivetseeker
accept Divino-matic Rod | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
turnin More Wastewander Justice | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept Handle With Care | Tanaris 52.4 26.9 | Curgle Cranklehop
accept The Dunemaul Compound | Tanaris 52.8 27.4 | Andi Lynn
accept The Thirsty Goblin | Tanaris 51.8 28.7 | Marin Noggenfogger
do The Dunemaul Compound | Tanaris 40.8 50.7
do The Thirsty Goblin | Tanaris 30.8 64.3
turnin The Dunemaul Compound | Tanaris 52.8 27.4 | Andi Lynn
turnin The Thirsty Goblin | Tanaris 51.8 28.7 | Marin Noggenfogger
accept In Good Taste | Tanaris 51.8 28.7 | Marin Noggenfogger
accept Did You Lose This? | Tanaris 51.4 28.8 | Trenton Lighthammer
do Did You Lose This? | Tanaris 51.4 28.8
turnin Did You Lose This? | Tanaris 51.4 28.8 | Trenton Lighthammer
accept Rise of the Silithid #162 | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
accept Delivery for Marin | Tanaris 51.1 26.9 | Sprinkle
turnin In Good Taste | Tanaris 51.1 26.9 | Sprinkle
accept Thistleshrub Valley | Tanaris 51.6 26.8 | Tran'rek
accept Oasis | Tanaris 29.5 60.5 | Tooga
accept Tooga's Quest | Tanaris 29.5 60.5 | Tooga
turnin Oasis | Tanaris 29.5 60.5 | Tooga
do Thistleshrub Valley | Tanaris 28.9 61.9
accept The Stone Watcher | Tanaris 37.6 81.4 | Stone Watcher of Norgannon
do The Stone Watcher | Tanaris 37.6 81.4
turnin The Stone Watcher | Tanaris 37.6 81.4 | Uldum Pedestal
accept Return to Ironforge | Tanaris 37.6 81.4 | Uldum Pedestal
turnin Thistleshrub Valley | Tanaris 51.6 26.8 | Tran'rek
do Tooga's Quest | Tanaris 66.6 25.7
turnin Tooga's Quest | Tanaris 66.6 25.7 | Torta
accept A Grave Situation | Tanaris 53.9 23.3 | Gaeriyan
turnin A Grave Situation | Tanaris 53.8 29.1 | A Conspicuous Gravestone
accept Linken's Sword | Tanaris 53.8 29.1 | A Conspicuous Gravestone
accept The Stone Circle | Tanaris 52.7 45.9 | Marvon Rivetseeker
do The Stone Circle | The Barrens 62.5 38.5
do Screecher Spirits | Feralas 46.6 47.6
turnin Rise of the Silithid #162 | Darnassus 41.8 85.6 | Gracina Spiritmight
turnin Handle With Care | Teldrassil 55.5 92.0 | Erelas Ambersky
turnin Safety First #1189 | Thousand Needles 80.3 76.1 | Razzeric
turnin Linken's Sword | Un'Goro Crater 44.7 8.1 | Linken
turnin Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
accept Yuka Screwspigot | Tanaris 67.0 24.0 | Yorba Screwspigot
turnin The Stone Circle | Tanaris 52.7 45.9 | Marvon Rivetseeker
accept Secret of the Circle | Tanaris 52.7 45.9 | Marvon Rivetseeker
accept Into the Depths | Tanaris 52.7 45.9 | Marvon Rivetseeker
turnin Delivery for Marin | Tanaris 51.8 28.7 | Marin Noggenfogger
accept Noggenfogger Elixir | Tanaris 51.8 28.7 | Marin Noggenfogger
turnin Noggenfogger Elixir | Tanaris 51.8 28.7 | Marin Noggenfogger
accept Super Sticky | Tanaris 51.6 26.8 | Tran'rek
accept Bungle in the Jungle | Tanaris 50.9 27.0 | Alchemist Pestlezugg
do Scarab Shells | Tanaris 38.7 20.1
do Troll Temper | Tanaris 38.7 20.1
do Divino-matic Rod | Tanaris 38.7 20.1
do The Prophecy of Mosh'aru | Tanaris 38.7 20.1
do Super Sticky | Un'Goro Crater 44.7 19.3
do Bungle in the Jungle | Un'Goro Crater 32.9 22.9
turnin Scarab Shells | Tanaris 51.6 26.8 | Tran'rek
turnin Super Sticky | Tanaris 51.6 26.8 | Tran'rek
turnin Bungle in the Jungle | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept Pawn Captures Queen | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept The Super Egg-O-Matic #2741 | Tanaris 52.4 27.0 | Egg-O-Matic
turnin Divino-matic Rod | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
do Pawn Captures Queen | Un'Goro Crater 43.8 81.4
turnin Pawn Captures Queen | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept Calm Before the Storm #4508 | Tanaris 50.9 27.0 | Alchemist Pestlezugg
turnin Calm Before the Storm #4508 | Darnassus 41.8 85.6 | Gracina Spiritmight
turnin Yuka Screwspigot | Burning Steppes 66.1 22.0 | Yuka Screwspigot
turnin Secret of the Circle | Swamp of Sorrows 69.9 53.5 | Idol of Hakkar
turnin Into the Depths | Swamp of Sorrows 69.9 53.5 | Altar of Hakkar
turnin Return to Ironforge | Ironforge 77.5 11.8 | Historian Karnik
turnin Deliver to MacKinley | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
turnin Overseas Delivery | Riverglades 77.1 52.9 | Friz Frazzlespark
turnin Consolation Prize | Riverglades 77.1 52.9 | Friz Frazzlespark
turnin Troll Temper | Tanaris 51.4 28.8 | Trenton Lighthammer
accept A Blue Light Bargain | Tanaris 51.4 28.7 | Derotain Mudsipper
turnin A Blue Light Bargain | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Fire Plume Forged #5801 | Tanaris 51.5 28.8 | Krinkle Goodsteel
accept Rescue OOX-17/TN! | Tanaris 60.2 64.7 | Homing Robot OOX-17/TN
accept Beach Bot | Tanaris 59.3 91.6 | Half-Buried Mech
turnin Beach Bot | Tanaris 59.3 91.6 | Access Hatch
do The Super Egg-O-Matic #2741 | Feralas 58.5 76.1
do Fire Plume Forged #5801 | Un'Goro Crater 48.9 47.0
turnin Fire Plume Forged #5801 | Western Plaguelands 42.7 83.8 | Alchemist Arbington
turnin The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
do Rescue OOX-17/TN! | Tanaris 67.1 23.2
accept A Shifty Merchant | Tanaris 52.5 27.2 | Mux Manascrambler
turnin The Super Egg-O-Matic #2741 | Tanaris 52.4 27.0 | Egg-O-Matic
accept Field of Honor: Week 1 | Tanaris 51.9 27.2 | Wizzik Dustfizz
turnin Field of Honor: Week 1 | Tanaris 51.9 27.2 | Wizzik Dustfizz
do A Shifty Merchant | Winterspring 58.9 78.4
turnin A Shifty Merchant | Tanaris 52.5 27.2 | Mux Manascrambler
accept Return to Deliana | Tanaris 52.5 27.2 | Mux Manascrambler
# From here on it's outside Tanaris: do these on your way out.
turnin Return to Deliana | Ironforge 43.6 52.6 | Deliana
turnin Rescue OOX-17/TN! | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
]==] },
{ name = "Tanaris 40-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Tanaris (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Shipping and Handling #95383 | Tanaris 67.6 23.2 | Wharfmaster Steamfizzle
turnin Shipping and Handling #95383 | Tanaris 67.4 24.0 | Tazzik
accept Coming to Collect | Tanaris 67.4 24.0 | Tazzik
accept Safety First #1189 | Tanaris 51.0 27.2 | Shreev
turnin Coming to Collect | Tanaris 51.7 27.8 | Fizbuz Mithril
accept Tazzik's Dues | Tanaris 51.7 27.8 | Fizbuz Mithril
do Tazzik's Dues | Tanaris 67.4 24.0
turnin Tazzik's Dues | Tanaris 67.4 24.0 | Tazzik
accept Consolation Prize | Tanaris 67.4 24.0 | Tazzik
accept Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept Pirate Hats Ahoy! | Tanaris 66.6 22.3 | Haughty Modiste
accept Southsea Shakedown | Tanaris 67.1 23.9 | Security Chief Bilgewhizzle
accept Stoley's Shipment | Tanaris 67.1 24.0 | Stoley
accept WANTED: Andre Firebeard | Tanaris 66.8 22.3 | Wanted Poster
accept WANTED: Caliph Scorpidsting | Tanaris 66.8 22.3 | Wanted Poster
do Pirate Hats Ahoy! | Tanaris 71.2 43.5
do Southsea Shakedown | Tanaris 71.0 43.1
do WANTED: Andre Firebeard | Tanaris 73.4 47.1
do Stoley's Shipment | Tanaris 72.2 46.8
do WANTED: Caliph Scorpidsting | Tanaris 61.8 38.2
accept Overseas Delivery | Tanaris 52.5 27.9 | Innkeeper Fizzgrimble
turnin WANTED: Caliph Scorpidsting | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept Wastewander Justice | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept Water Pouch Bounty #1707 | Tanaris 52.5 28.4 | Spigot Operator Luglunket
accept Gritty Business | Tanaris 51.1 27.9 | Quinn
accept Slake That Thirst | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
do Gritty Business | Tanaris 53.3 30.1
do Slake That Thirst | Tanaris 58.6 36.7
do Water Pouch Bounty #1707 | Tanaris 58.6 36.7
do Wastewander Justice | Tanaris 62.8 33.4
turnin Pirate Hats Ahoy! | Tanaris 66.6 22.3 | Haughty Modiste
turnin Stoley's Shipment | Tanaris 67.1 24.0 | Stoley
turnin Southsea Shakedown | Tanaris 67.1 23.9 | Security Chief Bilgewhizzle
turnin WANTED: Andre Firebeard | Tanaris 67.1 23.9 | Security Chief Bilgewhizzle
accept Deliver to MacKinley | Tanaris 67.1 24.0 | Stoley
accept Dunemaul Dues | Tanaris 67.1 23.9 | Security Chief Bilgewhizzle
accept Scarab Shells | Tanaris 51.6 26.8 | Tran'rek
turnin Gritty Business | Tanaris 51.1 27.9 | Quinn
turnin Slake That Thirst | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
turnin Water Pouch Bounty #1707 | Tanaris 52.5 28.4 | Spigot Operator Luglunket
turnin Wastewander Justice | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept More Wastewander Justice | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept Troll Temper | Tanaris 51.4 28.8 | Trenton Lighthammer
accept Gadgetzan Water Survey | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
do Gadgetzan Water Survey | Tanaris 39.0 29.0
turnin Gadgetzan Water Survey | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
accept Noxious Lair Investigation | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
do Noxious Lair Investigation | Tanaris 34.2 39.8
do Dunemaul Dues | Tanaris 40.5 50.6
accept Challenge of the Desert Wolf | Tanaris 43.0 41.3 | Odd Totem
do Challenge of the Desert Wolf | Tanaris 45.8 37.8
turnin Challenge of the Desert Wolf | Tanaris 45.7 37.7 | Odd Totem
turnin Noxious Lair Investigation | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept The Scrimshank Redemption | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
turnin Dunemaul Dues | Tanaris 67.1 23.9 | Security Chief Bilgewhizzle
do More Wastewander Justice | Tanaris 58.6 36.7
do The Scrimshank Redemption | Tanaris 56.0 71.2
turnin The Scrimshank Redemption | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
accept Insect Part Analysis #110 | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
turnin Insect Part Analysis #110 | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept Insect Part Analysis #113 | Tanaris 50.9 27.0 | Alchemist Pestlezugg
turnin Insect Part Analysis #113 | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
accept Rise of the Silithid #32 | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
accept Gahz'ridian | Tanaris 52.7 45.9 | Marvon Rivetseeker
do Gahz'ridian | Tanaris 48.4 44.4
turnin Gahz'ridian | Tanaris 52.7 45.9 | Marvon Rivetseeker
accept Divino-matic Rod | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept Return to Apothecary Zinge | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
turnin More Wastewander Justice | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept The Dunemaul Compound | Tanaris 52.8 27.4 | Andi Lynn
accept The Thirsty Goblin | Tanaris 51.8 28.7 | Marin Noggenfogger
do The Dunemaul Compound | Tanaris 40.8 50.7
do The Thirsty Goblin | Tanaris 30.8 64.3
turnin The Dunemaul Compound | Tanaris 52.8 27.4 | Andi Lynn
turnin The Thirsty Goblin | Tanaris 51.8 28.7 | Marin Noggenfogger
accept In Good Taste | Tanaris 51.8 28.7 | Marin Noggenfogger
accept Delivery for Marin | Tanaris 51.1 26.9 | Sprinkle
turnin In Good Taste | Tanaris 51.1 26.9 | Sprinkle
accept Thistleshrub Valley | Tanaris 51.6 26.8 | Tran'rek
accept Oasis | Tanaris 29.5 60.5 | Tooga
accept Tooga's Quest | Tanaris 29.5 60.5 | Tooga
turnin Oasis | Tanaris 29.5 60.5 | Tooga
do Thistleshrub Valley | Tanaris 28.9 61.9
accept The Stone Watcher | Tanaris 37.6 81.4 | Stone Watcher of Norgannon
do The Stone Watcher | Tanaris 37.6 81.4
turnin The Stone Watcher | Tanaris 37.6 81.4 | Uldum Pedestal
accept Return to Thunder Bluff #2967 | Tanaris 37.6 81.4 | Uldum Pedestal
accept Did You Lose This? | Tanaris 51.4 28.8 | Trenton Lighthammer
do Did You Lose This? | Tanaris 51.4 28.8
turnin Did You Lose This? | Tanaris 51.4 28.8 | Trenton Lighthammer
turnin Thistleshrub Valley | Tanaris 51.6 26.8 | Tran'rek
do Tooga's Quest | Tanaris 66.6 25.7
turnin Tooga's Quest | Tanaris 66.6 25.7 | Torta
accept A Grave Situation | Tanaris 53.9 23.3 | Gaeriyan
turnin A Grave Situation | Tanaris 53.8 29.1 | A Conspicuous Gravestone
accept Linken's Sword | Tanaris 53.8 29.1 | A Conspicuous Gravestone
accept The Stone Circle | Tanaris 52.7 45.9 | Marvon Rivetseeker
turnin Return to Thunder Bluff #2967 | Thunder Bluff 75.6 31.6 | Nara Wildmane
do The Stone Circle | The Barrens 62.5 38.5
do Screecher Spirits | Feralas 46.6 47.6
turnin Rise of the Silithid #32 | Orgrimmar 56.3 46.7 | Zilzibin Drumlore
turnin Safety First #1189 | Thousand Needles 80.3 76.1 | Razzeric
turnin Linken's Sword | Un'Goro Crater 44.7 8.1 | Linken
turnin Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
accept Yuka Screwspigot | Tanaris 67.0 24.0 | Yorba Screwspigot
turnin The Stone Circle | Tanaris 52.7 45.9 | Marvon Rivetseeker
accept Secret of the Circle | Tanaris 52.7 45.9 | Marvon Rivetseeker
accept Into the Depths | Tanaris 52.7 45.9 | Marvon Rivetseeker
turnin Delivery for Marin | Tanaris 51.8 28.7 | Marin Noggenfogger
accept Noggenfogger Elixir | Tanaris 51.8 28.7 | Marin Noggenfogger
turnin Noggenfogger Elixir | Tanaris 51.8 28.7 | Marin Noggenfogger
accept Super Sticky | Tanaris 51.6 26.8 | Tran'rek
accept Bungle in the Jungle | Tanaris 50.9 27.0 | Alchemist Pestlezugg
do Scarab Shells | Tanaris 38.7 20.1
do Troll Temper | Tanaris 38.7 20.1
do Divino-matic Rod | Tanaris 38.7 20.1
do The Prophecy of Mosh'aru | Tanaris 38.7 20.1
do Super Sticky | Un'Goro Crater 44.7 19.3
do Bungle in the Jungle | Un'Goro Crater 32.9 22.9
turnin Scarab Shells | Tanaris 51.6 26.8 | Tran'rek
turnin Super Sticky | Tanaris 51.6 26.8 | Tran'rek
turnin Bungle in the Jungle | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept Pawn Captures Queen | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept The Super Egg-O-Matic #2741 | Tanaris 52.4 27.0 | Egg-O-Matic
turnin Divino-matic Rod | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
do Pawn Captures Queen | Un'Goro Crater 43.8 81.4
turnin Pawn Captures Queen | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept Calm Before the Storm #4509 | Tanaris 50.9 27.0 | Alchemist Pestlezugg
turnin Calm Before the Storm #4509 | Orgrimmar 56.3 46.7 | Zilzibin Drumlore
turnin Yuka Screwspigot | Burning Steppes 66.1 22.0 | Yuka Screwspigot
turnin Secret of the Circle | Swamp of Sorrows 69.9 53.5 | Idol of Hakkar
turnin Into the Depths | Swamp of Sorrows 69.9 53.5 | Altar of Hakkar
turnin Deliver to MacKinley | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
turnin Overseas Delivery | Riverglades 77.1 52.9 | Friz Frazzlespark
turnin Consolation Prize | Riverglades 77.1 52.9 | Friz Frazzlespark
turnin Troll Temper | Tanaris 51.4 28.8 | Trenton Lighthammer
accept A Blue Light Bargain | Tanaris 51.4 28.7 | Derotain Mudsipper
turnin A Blue Light Bargain | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Fire Plume Forged #5802 | Tanaris 51.5 28.8 | Krinkle Goodsteel
accept Rescue OOX-17/TN! | Tanaris 60.2 64.7 | Homing Robot OOX-17/TN
accept Beach Bot | Tanaris 59.3 91.6 | Half-Buried Mech
turnin Beach Bot | Tanaris 59.3 91.6 | Access Hatch
do The Super Egg-O-Matic #2741 | Feralas 58.5 76.1
do Fire Plume Forged #5802 | Un'Goro Crater 48.9 47.0
turnin Return to Apothecary Zinge | Undercity 50.1 68.0 | Apothecary Zinge
turnin Fire Plume Forged #5802 | Tirisfal Glades 83.3 69.2 | Apothecary Dithers
turnin The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
do Rescue OOX-17/TN! | Tanaris 67.1 23.2
accept A Shifty Merchant | Tanaris 52.5 27.2 | Mux Manascrambler
turnin The Super Egg-O-Matic #2741 | Tanaris 52.4 27.0 | Egg-O-Matic
accept Field of Honor: Week 1 | Tanaris 51.9 27.2 | Wizzik Dustfizz
turnin Field of Honor: Week 1 | Tanaris 51.9 27.2 | Wizzik Dustfizz
do A Shifty Merchant | Winterspring 58.9 78.4
turnin A Shifty Merchant | Tanaris 52.5 27.2 | Mux Manascrambler
accept Return to Mokvar | Tanaris 52.5 27.2 | Mux Manascrambler
# From here on it's outside Tanaris: do these on your way out.
turnin Return to Mokvar | Orgrimmar 35.0 38.3 | Mokvar
turnin Rescue OOX-17/TN! | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
]==] },
{ name = "Azshara 47-55 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Azshara (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept A Land Filled with Hatred | Azshara 11.4 78.2 | Loh'atu
accept Spiritual Unrest | Azshara 11.4 78.2 | Loh'atu
accept Home on the Range #89001 | Azshara 12.6 77.4 | Berdun Cliffbrew
accept Slay the Spitelash | Azshara 11.8 78.4 | Commander Truesong
do Spiritual Unrest | Azshara 13.5 73.2
do A Land Filled with Hatred | Azshara 19.1 64.0
accept Saving a Sentinel | Azshara 20.6 61.9 | Sentinel Keldara Sunblade
do Slay the Spitelash | Azshara 23.8 60.0
do Home on the Range #89001 | Azshara 20.7 68.5
turnin Spiritual Unrest | Azshara 11.4 78.2 | Loh'atu
turnin Home on the Range #89001 | Azshara 12.6 77.4 | Berdun Cliffbrew
turnin A Land Filled with Hatred | Azshara 11.4 78.2 | Loh'atu
turnin Saving a Sentinel | Azshara 11.8 78.4 | Commander Truesong
turnin Slay the Spitelash | Azshara 11.8 78.4 | Commander Truesong
accept Gettin' Buzzed #89013 | Azshara 12.6 77.4 | Berdun Cliffbrew
accept Making Contact | Azshara 11.8 78.4 | Commander Truesong
accept Preserving Eldarath | Azshara 11.8 78.4 | Commander Truesong
do Gettin' Buzzed #89013 | Azshara 18.6 57.9
do Preserving Eldarath | Azshara 35.8 57.1
turnin Gettin' Buzzed #89013 | Azshara 12.6 77.4 | Berdun Cliffbrew
turnin Preserving Eldarath | Azshara 11.8 78.4 | Commander Truesong
accept Beneath Nordrassil #92345 | Azshara 11.8 78.4 | Commander Truesong
accept Reclaiming Ravencrest | Azshara 11.8 78.4 | Commander Truesong
turnin Reclaiming Ravencrest | Azshara 11.8 78.4 | Commander Truesong
accept The Head of the Serpent | Azshara 11.8 78.4 | Commander Truesong
do The Head of the Serpent | Azshara 41.0 53.0
turnin Making Contact | Azshara 50.6 42.7 | Saria Fairmoon
accept Slithering Looters | Azshara 50.6 42.7 | Saria Fairmoon
do Slithering Looters | Azshara 41.0 50.6
accept The Legashi Threat | Azshara 42.0 38.9 | Ekkal
accept Encroaching Corruption | Azshara 45.3 22.3 | Furze
accept Kim'jael Indeed! | Azshara 53.4 21.8 | Kim'jael
do The Legashi Threat | Azshara 57.1 21.4
do Kim'jael Indeed! | Azshara 58.2 27.7
turnin Kim'jael Indeed! | Azshara 53.4 21.8 | Kim'jael
accept Kim'jael's "Missing" Equipment | Azshara 53.4 21.8 | Kim'jael
turnin Slithering Looters | Azshara 50.6 42.7 | Saria Fairmoon
accept Highborne Tablets | Azshara 50.6 42.7 | Saria Fairmoon
do Highborne Tablets | Azshara 49.2 49.6
turnin Highborne Tablets | Azshara 50.6 42.7 | Saria Fairmoon
accept Murloc Thieves | Azshara 50.6 42.7 | Saria Fairmoon
do Kim'jael's "Missing" Equipment | Azshara 48.4 44.0
turnin The Legashi Threat | Azshara 42.0 38.9 | Ekkal
accept Report to Rageroar | Azshara 42.0 38.9 | Ekkal
turnin Encroaching Corruption | Azshara 41.7 19.5 | Elder Bramblesnap
turnin Report to Rageroar | Azshara 42.3 20.1 | Gatekeeper Rageroar
accept An Unlikely Source | Azshara 41.7 19.5 | Elder Bramblesnap
accept Missing Blackmaw Scouts | Azshara 42.3 20.1 | Gatekeeper Rageroar
turnin Kim'jael's "Missing" Equipment | Azshara 53.4 21.8 | Kim'jael
turnin An Unlikely Source | Azshara 57.7 21.0 | Legashi Cauldron
accept Toil and Trouble | Azshara 57.7 21.0 | Legashi Cauldron
do Toil and Trouble | Azshara 58.0 21.1
turnin Toil and Trouble | Azshara 57.7 21.0 | Legashi Cauldron
accept Felfire Burn, Cauldron Bubble | Azshara 57.7 21.0 | Legashi Cauldron
do Felfire Burn, Cauldron Bubble | Azshara 56.7 20.7
do Murloc Thieves | Azshara 88.8 32.5
accept Later, Satyr | Azshara 66.6 14.6 | Graal
do Later, Satyr | Azshara 62.7 17.9
turnin Missing Blackmaw Scouts | Azshara 63.0 21.4 | Korsa
turnin Later, Satyr | Azshara 63.0 21.4 | Korsa
accept Master Feardred | Azshara 63.0 21.4 | Korsa
accept Thinning Their Forces | Azshara 63.0 21.4 | Korsa
do Thinning Their Forces | Azshara 63.0 18.4
do Master Feardred | Azshara 61.7 25.4
turnin Thinning Their Forces | Azshara 63.0 21.4 | Korsa
turnin Master Feardred | Azshara 63.0 21.4 | Korsa
accept Return to Rageroar | Azshara 63.0 21.4 | Korsa
turnin Felfire Burn, Cauldron Bubble | Azshara 57.7 21.0 | Legashi Cauldron
accept Running Firewater | Azshara 57.7 21.0 | Legashi Cauldron
turnin Return to Rageroar | Azshara 42.3 20.1 | Gatekeeper Rageroar
turnin Running Firewater | Azshara 41.7 19.5 | Elder Bramblesnap
accept Transmuted Tincture | Azshara 41.7 19.5 | Elder Bramblesnap
accept Timbermaw Reinforcements | Azshara 42.3 20.1 | Gatekeeper Rageroar
do Transmuted Tincture | Azshara 48.1 19.4
turnin Transmuted Tincture | Azshara 41.7 19.5 | Elder Bramblesnap
accept Potential Panacea | Azshara 41.7 19.5 | Elder Bramblesnap
do Potential Panacea | Azshara 45.3 22.3
turnin Potential Panacea | Azshara 41.7 19.5 | Elder Bramblesnap
accept The Twin Bears | Azshara 41.3 20.1 | Lorekeeper Nok
turnin Murloc Thieves | Azshara 50.6 42.7 | Saria Fairmoon
accept A Monumental Task | Azshara 50.6 42.7 | Saria Fairmoon
accept Return to Tymor | Azshara 77.8 91.4 | Pilot Xiggs Fuselighter
do A Monumental Task | Azshara 71.2 89.5
turnin A Monumental Task | Azshara 50.6 42.7 | Saria Fairmoon
accept Your Final Reward | Azshara 50.6 42.7 | Saria Fairmoon
do Your Final Reward | Azshara 50.6 42.7
turnin Your Final Reward | Azshara 49.4 41.8 | Saria's Knapsack
accept Ill Tidings | Azshara 49.4 41.8 | Saria's Knapsack
accept Of Coursers We Know | Azshara 42.4 42.6 | Ogtinc
accept Courser Antlers | Azshara 42.4 42.6 | Ogtinc
do Of Coursers We Know | Azshara 48.7 26.2
do Courser Antlers | Azshara 48.7 26.2
turnin Of Coursers We Know | Azshara 42.4 42.6 | Ogtinc
accept The Ichor of Undeath | Azshara 42.4 42.6 | Ogtinc
turnin Courser Antlers | Azshara 42.4 42.6 | Ogtinc
accept Wavethrashing | Azshara 42.4 42.6 | Ogtinc
accept Magic Dust | Azshara 29.2 40.2 | Archmage Xylem
accept Encoded Fragments | Azshara 29.2 40.2 | Archmage Xylem
accept Dragonscale Leatherworking #5141 | Azshara 37.6 65.4 | Peter Galen
do Encoded Fragments | Azshara 36.2 67.9
do The Ichor of Undeath | Azshara 17.3 68.6
accept Deadliest Catch #89015 | Azshara 12.6 77.4 | Berdun Cliffbrew
turnin The Head of the Serpent | Azshara 11.8 78.4 | Commander Truesong
turnin Ill Tidings | Azshara 11.8 78.4 | Commander Truesong
do Dragonscale Leatherworking #5141 | Dustwallow Marsh 43.0 65.8
turnin Timbermaw Reinforcements | Felwood 65.2 2.7 | Gorn One Eye
turnin Beneath Nordrassil #92345 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
do Wavethrashing | Azshara 58.0 9.9
do Magic Dust | Azshara 55.9 29.4
turnin Magic Dust | Azshara 29.2 40.2 | Archmage Xylem
accept The Siren's Coral | Azshara 29.2 40.2 | Archmage Xylem
turnin Encoded Fragments | Azshara 29.2 40.2 | Archmage Xylem
do The Siren's Coral | Azshara 34.5 53.0
turnin The Siren's Coral | Azshara 29.2 40.2 | Archmage Xylem
accept Claws That Rend, Tusks that Gore | Azshara 42.4 42.6 | Ogtinc
turnin The Ichor of Undeath | Azshara 42.4 42.6 | Ogtinc
turnin Wavethrashing | Azshara 42.4 42.6 | Ogtinc
turnin Dragonscale Leatherworking #5141 | Azshara 37.6 65.4 | Peter Galen
accept Loramus | Azshara 60.8 66.4 | Loramus Thalipedes
do Loramus | Azshara 60.8 66.4
turnin Loramus | Azshara 60.8 66.4 | Loramus Thalipedes
accept Breaking the Ward | Azshara 60.8 66.4 | Loramus Thalipedes
turnin Breaking the Ward | Azshara 60.8 66.4 | Loramus Thalipedes
accept The Name of the Beast #3509 | Azshara 60.8 66.4 | Loramus Thalipedes
accept Demon Hunter's Hunter | Azshara 60.8 66.4 | Loramus Thalipedes
turnin The Name of the Beast #3509 | Azshara 77.1 42.8 | Lord Arkkoroc
accept The Name of the Beast #3510 | Azshara 77.1 42.8 | Lord Arkkoroc
do Deadliest Catch #89015 | Azshara 61.1 52.2
do The Name of the Beast #3510 | Azshara 56.7 44.8
turnin The Name of the Beast #3510 | Azshara 77.1 42.8 | Lord Arkkoroc
accept The Name of the Beast #3511 | Azshara 77.1 42.8 | Lord Arkkoroc
turnin The Name of the Beast #3511 | Azshara 60.8 66.4 | Loramus Thalipedes
accept Azsharite | Azshara 60.8 66.4 | Loramus Thalipedes
do Azsharite | Azshara 55.5 74.8
turnin Azsharite | Azshara 60.8 66.4 | Loramus Thalipedes
accept The Formation of Felbane | Azshara 60.8 66.4 | Loramus Thalipedes
turnin Deadliest Catch #89015 | Azshara 12.6 77.4 | Berdun Cliffbrew
turnin Demon Hunter's Hunter | Mount Hyjal 63.3 25.8 | Maerion Thaelemaches
turnin The Formation of Felbane | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
turnin Return to Tymor | Ironforge 31.0 4.8 | Tymor
accept Warlord Krellian | Azshara 29.2 40.2 | Archmage Xylem
do Warlord Krellian | Azshara 41.0 53.0
turnin Warlord Krellian | Azshara 29.2 40.2 | Archmage Xylem
accept Fragmented Magic | Azshara 29.2 40.2 | Archmage Xylem
do Fragmented Magic | Azshara 29.9 53.5
turnin Fragmented Magic | Azshara 29.2 40.2 | Archmage Xylem
accept Scalebeard | Azshara 29.2 40.2 | Archmage Xylem
do Scalebeard | Azshara 41.0 53.0
turnin Scalebeard | Azshara 29.2 40.2 | Archmage Xylem
accept Blackmaw Pouches #97327 | Azshara 42.0 38.9 | Ekkal
do Blackmaw Pouches #97327 | Azshara 38.8 33.4
turnin Blackmaw Pouches #97327 | Azshara 42.0 38.9 | Ekkal
accept Blackmaw Reclamation | Azshara 42.3 20.1 | Gatekeeper Rageroar
do The Twin Bears | Azshara 38.6 33.2
do Claws That Rend, Tusks that Gore | Azshara 38.6 33.2
do Blackmaw Reclamation | Azshara 38.6 33.2
turnin Claws That Rend, Tusks that Gore | Azshara 42.4 42.6 | Ogtinc
turnin Blackmaw Reclamation | Azshara 42.3 20.1 | Gatekeeper Rageroar
turnin The Twin Bears | Azshara 41.3 20.1 | Lorekeeper Nok
]==] },
{ name = "Azshara 47-55 quests (Horde)", faction = "H", text = [==[
# Zone guide for Azshara (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept A Land Filled with Hatred | Azshara 11.4 78.2 | Loh'atu
accept Spiritual Unrest | Azshara 11.4 78.2 | Loh'atu
do Spiritual Unrest | Azshara 13.5 73.2
do A Land Filled with Hatred | Azshara 19.1 64.0
accept Home on the Range #91488 | Azshara 21.8 52.1 | Kurll
accept Long Walks on the Beach | Azshara 22.5 51.9 | Izvi Gildfizz
accept Stealing Knowledge | Azshara 22.6 51.4 | Jediga
accept Betrayed | Azshara 22.3 51.5 | Ag'tor Bloodfist
accept Blue Gold | Azshara 22.5 51.9 | Izvi Gildfizz
do Home on the Range #91488 | Azshara 18.4 52.8
turnin Home on the Range #91488 | Azshara 21.8 52.1 | Kurll
accept Gettin' Buzzed #91608 | Azshara 21.8 52.1 | Kurll
do Gettin' Buzzed #91608 | Azshara 20.0 50.2
turnin Gettin' Buzzed #91608 | Azshara 21.8 52.1 | Kurll
do Stealing Knowledge | Azshara 34.1 50.5
do Long Walks on the Beach | Azshara 44.8 48.8
do Betrayed | Azshara 55.8 30.8
turnin Betrayed | Azshara 59.5 31.3 | Sin'dorei Tome of Summoning
accept Seals of the Sin'dorei | Azshara 59.5 31.3 | Sin'dorei Tome of Summoning
do Seals of the Sin'dorei | Azshara 56.7 27.2
do Blue Gold | Azshara 67.2 28.2
turnin Seals of the Sin'dorei | Azshara 59.5 31.3 | Sin'dorei Tome of Summoning
accept An Explosive Gambit | Azshara 59.5 31.3 | Sin'dorei Tome of Summoning
accept Sin'dorei Tome of Summoning #91538 | Azshara 59.5 31.3 | Sin'dorei Tome of Summoning
do An Explosive Gambit | Azshara 59.5 31.4
accept The Legashi Threat | Azshara 42.0 38.9 | Ekkal
accept Encroaching Corruption | Azshara 45.3 22.3 | Furze
accept Kim'jael Indeed! | Azshara 53.4 21.8 | Kim'jael
do The Legashi Threat | Azshara 57.1 21.4
do Kim'jael Indeed! | Azshara 58.2 27.7
turnin Kim'jael Indeed! | Azshara 53.4 21.8 | Kim'jael
accept Kim'jael's "Missing" Equipment | Azshara 53.4 21.8 | Kim'jael
do Kim'jael's "Missing" Equipment | Azshara 48.4 44.0
turnin The Legashi Threat | Azshara 42.0 38.9 | Ekkal
accept Report to Rageroar | Azshara 42.0 38.9 | Ekkal
turnin Encroaching Corruption | Azshara 41.7 19.5 | Elder Bramblesnap
turnin Report to Rageroar | Azshara 42.3 20.1 | Gatekeeper Rageroar
accept An Unlikely Source | Azshara 41.7 19.5 | Elder Bramblesnap
accept Missing Blackmaw Scouts | Azshara 42.3 20.1 | Gatekeeper Rageroar
turnin Kim'jael's "Missing" Equipment | Azshara 53.4 21.8 | Kim'jael
turnin An Unlikely Source | Azshara 57.7 21.0 | Legashi Cauldron
accept Toil and Trouble | Azshara 57.7 21.0 | Legashi Cauldron
do Toil and Trouble | Azshara 58.0 21.1
turnin Toil and Trouble | Azshara 57.7 21.0 | Legashi Cauldron
accept Felfire Burn, Cauldron Bubble | Azshara 57.7 21.0 | Legashi Cauldron
do Felfire Burn, Cauldron Bubble | Azshara 56.7 20.7
accept Later, Satyr | Azshara 66.6 14.6 | Graal
do Later, Satyr | Azshara 62.7 17.9
turnin Missing Blackmaw Scouts | Azshara 63.0 21.4 | Korsa
turnin Later, Satyr | Azshara 63.0 21.4 | Korsa
accept Master Feardred | Azshara 63.0 21.4 | Korsa
accept Thinning Their Forces | Azshara 63.0 21.4 | Korsa
do Thinning Their Forces | Azshara 63.0 18.4
do Master Feardred | Azshara 61.7 25.4
turnin Thinning Their Forces | Azshara 63.0 21.4 | Korsa
turnin Master Feardred | Azshara 63.0 21.4 | Korsa
accept Return to Rageroar | Azshara 63.0 21.4 | Korsa
turnin Felfire Burn, Cauldron Bubble | Azshara 57.7 21.0 | Legashi Cauldron
accept Running Firewater | Azshara 57.7 21.0 | Legashi Cauldron
turnin Return to Rageroar | Azshara 42.3 20.1 | Gatekeeper Rageroar
turnin Running Firewater | Azshara 41.7 19.5 | Elder Bramblesnap
accept Transmuted Tincture | Azshara 41.7 19.5 | Elder Bramblesnap
accept Timbermaw Reinforcements | Azshara 42.3 20.1 | Gatekeeper Rageroar
do Transmuted Tincture | Azshara 48.1 19.4
turnin Transmuted Tincture | Azshara 41.7 19.5 | Elder Bramblesnap
accept Potential Panacea | Azshara 41.7 19.5 | Elder Bramblesnap
do Potential Panacea | Azshara 45.3 22.3
turnin Potential Panacea | Azshara 41.7 19.5 | Elder Bramblesnap
turnin Stealing Knowledge | Azshara 22.6 51.4 | Jediga
turnin Long Walks on the Beach | Azshara 22.5 51.9 | Izvi Gildfizz
turnin Blue Gold | Azshara 22.5 51.9 | Izvi Gildfizz
accept Ley of the Land | Azshara 22.5 51.9 | Izvi Gildfizz
accept Delivery to Andron Gant | Azshara 22.6 51.4 | Jediga
accept Delivery to Archmage Xylem | Azshara 22.6 51.4 | Jediga
accept Delivery to Jes'rimon | Azshara 22.6 51.4 | Jediga
accept Delivery to Magatha Grimtotem | Azshara 22.6 51.4 | Jediga
accept Of Coursers We Know | Azshara 42.4 42.6 | Ogtinc
accept Courser Antlers | Azshara 42.4 42.6 | Ogtinc
do Of Coursers We Know | Azshara 48.7 26.2
do Courser Antlers | Azshara 48.7 26.2
turnin Of Coursers We Know | Azshara 42.4 42.6 | Ogtinc
accept The Ichor of Undeath | Azshara 42.4 42.6 | Ogtinc
turnin Courser Antlers | Azshara 42.4 42.6 | Ogtinc
accept Wavethrashing | Azshara 42.4 42.6 | Ogtinc
accept Magic Dust | Azshara 29.2 40.2 | Archmage Xylem
accept Encoded Fragments | Azshara 29.2 40.2 | Archmage Xylem
turnin Delivery to Archmage Xylem | Azshara 29.2 40.2 | Archmage Xylem
accept Xylem's Payment to Jediga | Azshara 29.2 40.2 | Archmage Xylem
turnin Xylem's Payment to Jediga | Azshara 22.6 51.4 | Jediga
turnin Sin'dorei Tome of Summoning #91538 | Azshara 22.6 51.4 | Jediga
turnin An Explosive Gambit | Azshara 22.3 51.5 | Ag'tor Bloodfist
accept Beneath Nordrassil #92346 | Azshara 22.6 51.4 | Jediga
accept Revenge Exacted | Azshara 22.3 51.5 | Ag'tor Bloodfist
accept Sin'dorei Tome of Summoning #91547 | Azshara 22.6 51.4 | Jediga
do The Ichor of Undeath | Azshara 17.3 68.6
turnin Spiritual Unrest | Azshara 11.4 78.2 | Loh'atu
turnin A Land Filled with Hatred | Azshara 11.4 78.2 | Loh'atu
turnin Delivery to Magatha Grimtotem | Thunder Bluff 69.8 30.9 | Magatha Grimtotem
turnin Beneath Nordrassil #92346 | Thunder Bluff 75.6 31.6 | Nara Wildmane
turnin Sin'dorei Tome of Summoning #91547 | Orgrimmar 48.5 45.4 | Zevrost
turnin Delivery to Jes'rimon | Orgrimmar 55.5 34.1 | Jes'rimon
turnin Revenge Exacted | Orgrimmar 75.2 34.2 | Belgrom Rockmaul
turnin Timbermaw Reinforcements | Felwood 65.2 2.7 | Gorn One Eye
turnin Delivery to Andron Gant | Undercity 54.8 76.3 | Andron Gant
do Wavethrashing | Azshara 58.0 9.9
do Magic Dust | Azshara 55.9 29.4
accept Claws That Rend, Tusks that Gore | Azshara 42.4 42.6 | Ogtinc
turnin The Ichor of Undeath | Azshara 42.4 42.6 | Ogtinc
turnin Wavethrashing | Azshara 42.4 42.6 | Ogtinc
do Encoded Fragments | Azshara 36.2 67.9
turnin Magic Dust | Azshara 29.2 40.2 | Archmage Xylem
accept The Siren's Coral | Azshara 29.2 40.2 | Archmage Xylem
turnin Encoded Fragments | Azshara 29.2 40.2 | Archmage Xylem
do The Siren's Coral | Azshara 34.5 53.0
turnin The Siren's Coral | Azshara 29.2 40.2 | Archmage Xylem
do Ley of the Land | Azshara 40.5 79.9
accept Loramus | Azshara 60.8 66.4 | Loramus Thalipedes
do Loramus | Azshara 60.8 66.4
turnin Loramus | Azshara 60.8 66.4 | Loramus Thalipedes
accept Breaking the Ward | Azshara 60.8 66.4 | Loramus Thalipedes
turnin Breaking the Ward | Azshara 60.8 66.4 | Loramus Thalipedes
accept The Name of the Beast #3509 | Azshara 60.8 66.4 | Loramus Thalipedes
accept Demon Hunter's Hunter | Azshara 60.8 66.4 | Loramus Thalipedes
turnin Ley of the Land | Azshara 22.5 51.9 | Izvi Gildfizz
accept Deadliest Catch #91611 | Azshara 21.8 52.1 | Kurll
accept The Twin Bears | Azshara 41.3 20.1 | Lorekeeper Nok
turnin The Name of the Beast #3509 | Azshara 77.1 42.8 | Lord Arkkoroc
accept The Name of the Beast #3510 | Azshara 77.1 42.8 | Lord Arkkoroc
do Deadliest Catch #91611 | Azshara 61.1 52.2
do The Name of the Beast #3510 | Azshara 56.7 44.8
turnin The Name of the Beast #3510 | Azshara 77.1 42.8 | Lord Arkkoroc
accept The Name of the Beast #3511 | Azshara 77.1 42.8 | Lord Arkkoroc
turnin The Name of the Beast #3511 | Azshara 60.8 66.4 | Loramus Thalipedes
accept Azsharite | Azshara 60.8 66.4 | Loramus Thalipedes
do Azsharite | Azshara 55.5 74.8
turnin Azsharite | Azshara 60.8 66.4 | Loramus Thalipedes
accept The Formation of Felbane | Azshara 60.8 66.4 | Loramus Thalipedes
turnin Deadliest Catch #91611 | Azshara 21.8 52.1 | Kurll
turnin Demon Hunter's Hunter | Mount Hyjal 63.3 25.8 | Maerion Thaelemaches
turnin The Formation of Felbane | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept Warlord Krellian | Azshara 29.2 40.2 | Archmage Xylem
do Warlord Krellian | Azshara 41.0 53.0
turnin Warlord Krellian | Azshara 29.2 40.2 | Archmage Xylem
accept Fragmented Magic | Azshara 29.2 40.2 | Archmage Xylem
do Fragmented Magic | Azshara 29.9 53.5
turnin Fragmented Magic | Azshara 29.2 40.2 | Archmage Xylem
accept Scalebeard | Azshara 29.2 40.2 | Archmage Xylem
do Scalebeard | Azshara 41.0 53.0
turnin Scalebeard | Azshara 29.2 40.2 | Archmage Xylem
accept Blackmaw Pouches #97327 | Azshara 42.0 38.9 | Ekkal
do Blackmaw Pouches #97327 | Azshara 38.8 33.4
turnin Blackmaw Pouches #97327 | Azshara 42.0 38.9 | Ekkal
accept Blackmaw Reclamation | Azshara 42.3 20.1 | Gatekeeper Rageroar
do The Twin Bears | Azshara 38.6 33.2
do Claws That Rend, Tusks that Gore | Azshara 38.6 33.2
do Blackmaw Reclamation | Azshara 38.6 33.2
turnin Claws That Rend, Tusks that Gore | Azshara 42.4 42.6 | Ogtinc
turnin Blackmaw Reclamation | Azshara 42.3 20.1 | Gatekeeper Rageroar
turnin The Twin Bears | Azshara 41.3 20.1 | Lorekeeper Nok
]==] },
{ name = "Felwood 51-56 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Felwood (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Verifying the Corruption | Felwood 50.9 81.6 | Taronn Redfeather
accept Forces of Jaedenar | Felwood 51.2 82.1 | Greta Mosshoof
accept Felbound Ancients | Felwood 51.4 81.5 | Eridan Bluewind
accept Silver Heart | Felwood 51.4 81.5 | Eridan Bluewind
accept The Corruption of the Jadefire | Felwood 51.4 81.5 | Eridan Bluewind
accept A Sampling of Putrescence | Felwood 51.1 81.8 | Kelek Skykeeper
accept Dousing the Flames of Protection | Felwood 51.2 82.1 | Greta Mosshoof
do A Sampling of Putrescence | Felwood 52.1 82.9
accept Cleansing Felwood #4101 | Felwood 54.2 86.8 | Arathandris Silversky
accept Timbermaw Ally | Felwood 50.9 85.0 | Grazle
do Timbermaw Ally | Felwood 48.9 89.1
do The Corruption of the Jadefire | Felwood 44.2 86.4
do Forces of Jaedenar | Felwood 35.1 61.2
do Dousing the Flames of Protection | Felwood 36.3 56.3
accept Stag Lord's Bauble #86611 | Felwood 42.0 47.3 | Statue of Malorne
accept Kroshius' Infernal Core | Felwood 41.4 45.0 | Impsy
accept Hot and Itchy | Felwood 41.4 45.0 | Impsy
accept What Niby Commands | Felwood 41.4 44.8 | Niby the Almighty
turnin What Niby Commands | Felwood 41.4 45.0 | Impsy
do Verifying the Corruption | Felwood 40.1 43.4
do Silver Heart | Felwood 37.9 43.9
do Cleansing Felwood #4101 | Felwood 57.2 21.9
accept Deadwood of the North | Felwood 64.8 8.1 | Nafien
accept Chieftain Bloodmaw | Felwood 65.2 2.7 | Gorn One Eye
do Deadwood of the North | Felwood 63.7 6.0
do Chieftain Bloodmaw | Felwood 62.8 7.7
turnin Deadwood of the North | Felwood 64.8 8.1 | Nafien
accept Speak to Salfa | Felwood 64.8 8.1 | Nafien
turnin Chieftain Bloodmaw | Felwood 65.2 2.7 | Gorn One Eye
accept Blackmaw Counter-Offensive | Felwood 65.2 2.7 | Gorn One Eye
turnin Stag Lord's Bauble #86611 | Felwood 61.9 24.5 | Golhine the Hooded
accept The Ritual | Felwood 45.1 52.1 | Aeonas the Vindicated
accept Materials of Significance | Felwood 44.7 52.0 | Gregory
do The Ritual | Felwood 44.7 52.0
turnin The Ritual | Felwood 45.1 52.1 | Aeonas the Vindicated
accept The Price of Hope | Felwood 45.1 52.1 | Aeonas the Vindicated
turnin Verifying the Corruption | Felwood 50.9 81.6 | Taronn Redfeather
turnin A Sampling of Putrescence | Felwood 51.1 81.8 | Kelek Skykeeper
turnin The Corruption of the Jadefire | Felwood 51.4 81.5 | Eridan Bluewind
turnin Forces of Jaedenar | Felwood 51.2 82.1 | Greta Mosshoof
turnin Dousing the Flames of Protection | Felwood 51.2 82.1 | Greta Mosshoof
turnin Silver Heart | Felwood 51.4 81.5 | Eridan Bluewind
accept Collection of the Corrupt Water | Felwood 51.2 82.1 | Greta Mosshoof
accept Aquementas | Felwood 51.4 81.5 | Eridan Bluewind
accept Further Corruption | Felwood 51.4 81.5 | Eridan Bluewind
accept A Final Blow | Felwood 51.2 82.1 | Greta Mosshoof
turnin Timbermaw Ally | Felwood 50.9 85.0 | Grazle
accept Speak to Nafien | Felwood 50.9 85.0 | Grazle
turnin Cleansing Felwood #4101 | Felwood 54.2 86.8 | Arathandris Silversky
accept Salve via Gathering #5884 | Felwood 54.2 86.8 | Arathandris Silversky
accept Salve via Mining #5883 | Felwood 54.2 86.8 | Arathandris Silversky
accept Salve via Hunting #5882 | Felwood 54.2 86.8 | Arathandris Silversky
do Salve via Mining #5883 | Felwood 47.2 95.3
do Salve via Hunting #5882 | Felwood 43.4 87.3
do Salve via Gathering #5884 | Felwood 44.3 82.7
do Collection of the Corrupt Water | Felwood 35.2 59.8
accept Rescue From Jaedenar | Felwood 36.2 55.5 | Captured Arko'narin
do A Final Blow | Felwood 38.8 46.7
do Rescue From Jaedenar | Felwood 35.4 59.1
do Further Corruption | Felwood 36.8 56.5
accept Mystery Goo | Felwood 60.2 5.8 | Deadwood Cauldron
turnin Speak to Nafien | Felwood 64.8 8.1 | Nafien
turnin Salve via Gathering #5884 | Felwood 54.2 86.8 | Arathandris Silversky
turnin Salve via Mining #5883 | Felwood 54.2 86.8 | Arathandris Silversky
turnin Salve via Hunting #5882 | Felwood 54.2 86.8 | Arathandris Silversky
turnin Collection of the Corrupt Water | Felwood 51.2 82.1 | Greta Mosshoof
turnin Rescue From Jaedenar | Felwood 51.4 82.0 | Jessir Moonbow
accept Retribution of the Light | Felwood 51.4 82.0 | Jessir Moonbow
turnin Further Corruption | Felwood 51.4 81.5 | Eridan Bluewind
turnin A Final Blow | Felwood 51.2 82.1 | Greta Mosshoof
accept Seeking Spiritual Aid | Felwood 51.2 82.1 | Greta Mosshoof
accept To Winterspring! | Felwood 51.0 81.6 | Ivy Leafrunner
accept The Source of the Corruption | Felwood 51.2 82.1 | Greta Mosshoof
do Blackmaw Counter-Offensive | Azshara 66.8 18.8
turnin Blackmaw Counter-Offensive | Azshara 42.3 20.1 | Gatekeeper Rageroar
do Felbound Ancients | Darnassus 39.2 85.6
do Aquementas | Tanaris 70.4 49.9
turnin Aquementas | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin Mystery Goo | Winterspring 31.3 45.2 | Donova Snowden
turnin Speak to Salfa | Winterspring 27.7 34.5 | Salfa
turnin To Winterspring! | Winterspring 52.0 30.4 | Wynd Nightchaser
do Hot and Itchy | Winterspring 58.9 78.4
turnin Felbound Ancients | Felwood 51.4 81.5 | Eridan Bluewind
accept Purified! | Felwood 51.4 81.5 | Eridan Bluewind
turnin Purified! | Felwood 51.4 81.5 | Eridan Bluewind
do Retribution of the Light | Felwood 38.3 50.5
turnin Retribution of the Light | Felwood 38.5 50.4 | Remains of Trey Lightforge
accept The Remains of Trey Lightforge | Felwood 38.5 50.4 | Remains of Trey Lightforge
turnin Hot and Itchy | Felwood 41.4 45.0 | Impsy
accept The Wrong Stuff | Felwood 41.4 45.0 | Impsy
do The Wrong Stuff | Felwood 42.2 46.5
accept Ancient Spirit | Felwood 49.6 29.6 | Arei
accept The Root of All Evil | Felwood 65.2 2.7 | Gorn One Eye
do Ancient Spirit | Felwood 49.4 14.5
do Kroshius' Infernal Core | Felwood 45.7 34.8
do Materials of Significance | Felwood 41.5 42.2
turnin Kroshius' Infernal Core | Felwood 41.4 44.8 | Niby the Almighty
turnin The Wrong Stuff | Felwood 41.4 45.0 | Impsy
turnin Materials of Significance | Felwood 44.7 52.0 | Gregory
turnin The Remains of Trey Lightforge | Felwood 51.4 82.0 | Jessir Moonbow
do The Root of All Evil | Winterspring 69.8 38.2
turnin Ancient Spirit | Ashenvale 85.2 44.7 | Kayneth Stillwind
turnin Seeking Spiritual Aid | The Barrens 65.8 43.8 | Islen Waterseer
turnin The Source of the Corruption | Mount Hyjal 73.3 81.9 | Ketharas
turnin The Price of Hope | Stormwind City 48.5 49.1 | Katherine the Pure
accept Ulathek the Traitor | Felwood 35.9 44.4 | Lord Banehollow
do Ulathek the Traitor | Felwood 40.8 48.4
turnin Ulathek the Traitor | Felwood 35.9 44.4 | Lord Banehollow
accept Xorothian Stardust | Felwood 35.9 44.4 | Lord Banehollow
do Xorothian Stardust | Felwood 36.2 44.5
turnin The Root of All Evil | Felwood 65.2 2.7 | Gorn One Eye
# From here on it's outside Felwood: do these on your way out.
turnin Xorothian Stardust | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
]==] },
{ name = "Felwood 51-58 quests (Horde)", faction = "H", text = [==[
# Zone guide for Felwood (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Forces of Jaedenar | Felwood 51.2 82.1 | Greta Mosshoof
accept Silver Heart | Felwood 51.4 81.5 | Eridan Bluewind
accept Verifying the Corruption | Felwood 50.9 81.6 | Taronn Redfeather
accept A Sampling of Putrescence | Felwood 51.1 81.8 | Kelek Skykeeper
accept Dousing the Flames of Protection | Felwood 51.2 82.1 | Greta Mosshoof
do A Sampling of Putrescence | Felwood 52.1 82.9
accept Timbermaw Ally | Felwood 50.9 85.0 | Grazle
do Timbermaw Ally | Felwood 48.9 89.1
do Silver Heart | Felwood 42.0 81.8
accept Stag Lord's Bauble #86612 | Felwood 42.0 47.3 | Statue of Malorne
do Dousing the Flames of Protection | Felwood 37.7 52.7
accept A Husband's Last Battle | Felwood 34.8 52.7 | Dreka'Sur
accept Well of Corruption | Felwood 34.2 52.3 | Winna Hazzard
do Forces of Jaedenar | Felwood 35.0 59.4
do A Husband's Last Battle | Felwood 48.2 94.3
turnin Timbermaw Ally | Felwood 50.9 85.0 | Grazle
accept Speak to Nafien | Felwood 50.9 85.0 | Grazle
turnin A Sampling of Putrescence | Felwood 51.1 81.8 | Kelek Skykeeper
turnin Silver Heart | Felwood 51.4 81.5 | Eridan Bluewind
turnin Dousing the Flames of Protection | Felwood 51.2 82.1 | Greta Mosshoof
turnin Forces of Jaedenar | Felwood 51.2 82.1 | Greta Mosshoof
accept Collection of the Corrupt Water | Felwood 51.2 82.1 | Greta Mosshoof
accept Aquementas | Felwood 51.4 81.5 | Eridan Bluewind
accept Cleansing Felwood #4102 | Felwood 46.8 83.1 | Maybess Riverbreeze
do Well of Corruption | Felwood 32.3 66.6
do Collection of the Corrupt Water | Felwood 35.2 59.8
turnin A Husband's Last Battle | Felwood 34.8 52.7 | Dreka'Sur
turnin Stag Lord's Bauble #86612 | Felwood 34.2 52.3 | Winna Hazzard
turnin Well of Corruption | Felwood 34.2 52.3 | Winna Hazzard
accept Corrupted Sabers | Felwood 34.2 52.3 | Winna Hazzard
do Corrupted Sabers | Felwood 34.3 52.0
turnin Corrupted Sabers | Felwood 34.2 52.3 | Winna Hazzard
accept What Niby Commands | Felwood 41.4 44.8 | Niby the Almighty
accept Kroshius' Infernal Core | Felwood 41.4 45.0 | Impsy
accept Hot and Itchy | Felwood 41.4 45.0 | Impsy
turnin What Niby Commands | Felwood 41.4 45.0 | Impsy
do Verifying the Corruption | Felwood 40.1 43.4
do Kroshius' Infernal Core | Felwood 45.7 34.8
do Cleansing Felwood #4102 | Felwood 57.2 21.9
turnin Speak to Nafien | Felwood 64.8 8.1 | Nafien
accept Deadwood of the North | Felwood 64.8 8.1 | Nafien
accept Chieftain Bloodmaw | Felwood 65.2 2.7 | Gorn One Eye
do Deadwood of the North | Felwood 63.7 6.0
do Chieftain Bloodmaw | Felwood 62.8 7.7
turnin Deadwood of the North | Felwood 64.8 8.1 | Nafien
accept Speak to Salfa | Felwood 64.8 8.1 | Nafien
turnin Chieftain Bloodmaw | Felwood 65.2 2.7 | Gorn One Eye
accept Blackmaw Counter-Offensive | Felwood 65.2 2.7 | Gorn One Eye
accept Mystery Goo | Felwood 60.2 5.8 | Deadwood Cauldron
turnin Kroshius' Infernal Core | Felwood 41.4 44.8 | Niby the Almighty
accept Wild Guardians #4521 | Felwood 34.7 52.8 | Trull Failbane
accept Rescue From Jaedenar | Felwood 36.2 55.5 | Captured Arko'narin
do Rescue From Jaedenar | Felwood 35.4 59.1
turnin Cleansing Felwood #4102 | Felwood 46.8 83.1 | Maybess Riverbreeze
accept Salve via Gathering #5889 | Felwood 46.8 83.1 | Maybess Riverbreeze
accept Salve via Mining #5888 | Felwood 46.8 83.1 | Maybess Riverbreeze
accept Salve via Hunting #5887 | Felwood 46.8 83.1 | Maybess Riverbreeze
do Salve via Gathering #5889 | Felwood 44.3 82.7
do Salve via Hunting #5887 | Felwood 43.4 87.3
turnin Salve via Gathering #5889 | Felwood 46.8 83.1 | Maybess Riverbreeze
turnin Salve via Hunting #5887 | Felwood 46.8 83.1 | Maybess Riverbreeze
turnin Verifying the Corruption | Felwood 50.9 81.6 | Taronn Redfeather
turnin Collection of the Corrupt Water | Felwood 51.2 82.1 | Greta Mosshoof
accept Seeking Spiritual Aid | Felwood 51.2 82.1 | Greta Mosshoof
accept A Final Blow | Felwood 51.2 82.1 | Greta Mosshoof
turnin Rescue From Jaedenar | Felwood 51.4 82.0 | Jessir Moonbow
accept Retribution of the Light | Felwood 51.4 82.0 | Jessir Moonbow
do Salve via Mining #5888 | Felwood 47.2 95.3
do Blackmaw Counter-Offensive | Azshara 66.8 18.8
turnin Blackmaw Counter-Offensive | Azshara 42.3 20.1 | Gatekeeper Rageroar
do Aquementas | Tanaris 70.4 49.9
do Hot and Itchy | Winterspring 58.9 78.4
do Wild Guardians #4521 | Winterspring 55.5 28.6
turnin Mystery Goo | Winterspring 31.3 45.2 | Donova Snowden
turnin Speak to Salfa | Winterspring 27.7 34.5 | Salfa
turnin Aquementas | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin Seeking Spiritual Aid | The Barrens 65.8 43.8 | Islen Waterseer
turnin Hot and Itchy | Felwood 41.4 45.0 | Impsy
accept The Wrong Stuff | Felwood 41.4 45.0 | Impsy
do A Final Blow | Felwood 38.8 46.9
accept Guarding Secrets #4883 | Felwood 34.7 52.8 | Trull Failbane
turnin Wild Guardians #4521 | Felwood 34.7 52.8 | Trull Failbane
accept Wild Guardians #4741 | Felwood 34.7 52.8 | Trull Failbane
turnin Salve via Mining #5888 | Felwood 46.8 83.1 | Maybess Riverbreeze
turnin A Final Blow | Felwood 51.2 82.1 | Greta Mosshoof
accept The Source of the Corruption | Felwood 51.2 82.1 | Greta Mosshoof
turnin Guarding Secrets #4883 | Thunder Bluff 75.6 31.6 | Nara Wildmane
do Wild Guardians #4741 | Winterspring 64.1 21.8
turnin The Source of the Corruption | Mount Hyjal 73.3 81.9 | Ketharas
turnin Wild Guardians #4741 | Felwood 34.7 52.8 | Trull Failbane
accept Wild Guardians #4721 | Felwood 34.7 52.8 | Trull Failbane
do Retribution of the Light | Felwood 38.3 50.5
turnin Retribution of the Light | Felwood 38.5 50.4 | Remains of Trey Lightforge
accept The Remains of Trey Lightforge | Felwood 38.5 50.4 | Remains of Trey Lightforge
do The Wrong Stuff | Felwood 42.2 46.5
do Wild Guardians #4721 | Winterspring 63.3 23.4
turnin The Wrong Stuff | Felwood 41.4 45.0 | Impsy
turnin Wild Guardians #4721 | Felwood 34.7 52.8 | Trull Failbane
turnin The Remains of Trey Lightforge | Felwood 51.4 82.0 | Jessir Moonbow
accept Ulathek the Traitor | Felwood 35.9 44.4 | Lord Banehollow
do Ulathek the Traitor | Felwood 40.8 48.4
turnin Ulathek the Traitor | Felwood 35.9 44.4 | Lord Banehollow
accept Xorothian Stardust | Felwood 35.9 44.4 | Lord Banehollow
do Xorothian Stardust | Felwood 36.2 44.5
turnin Xorothian Stardust | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
accept The Root of All Evil | Felwood 65.2 2.7 | Gorn One Eye
do The Root of All Evil | Winterspring 69.8 38.2
turnin The Root of All Evil | Felwood 65.2 2.7 | Gorn One Eye
]==] },
{ name = "Un'Goro Crater 51-55 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Un'Goro Crater (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Bloodpetal Poison | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Fare of Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Apes of Un'Goro | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept Uncanny Crystal | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
do Uncanny Crystal | Un'Goro Crater 66.3 75.2
do The Fare of Lar'korwi | Un'Goro Crater 68.7 56.7
do Bloodpetal Poison | Un'Goro Crater 74.3 63.0
turnin Bloodpetal Poison | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept Toxic Test | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin Uncanny Crystal | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin The Fare of Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Scent of Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
do The Scent of Lar'korwi | Un'Goro Crater 67.0 73.0
turnin The Scent of Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Bait for Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
do The Bait for Lar'korwi | Un'Goro Crater 79.6 49.8
do The Apes of Un'Goro | Un'Goro Crater 68.1 15.9
accept Chasing A-Me 01 #4243 | Un'Goro Crater 46.4 13.4 | Karna Remtravel
accept Shizzle's Flyer | Un'Goro Crater 44.2 11.6 | Shizzle
accept Bloodpetal Sprouts | Un'Goro Crater 42.9 9.6 | Muigin
accept Muigin and Larion | Un'Goro Crater 42.9 9.6 | Muigin
accept Beware of Pterrordax | Un'Goro Crater 43.5 8.4 | Beware of Pterrordax
accept Lost! | Un'Goro Crater 43.6 8.5 | Spraggle Frock
accept Roll the Bones | Un'Goro Crater 43.5 7.4 | Spark Nilminer
accept A Gnome's Assistance | Un'Goro Crater 44.7 8.1 | Linken
accept Alien Ecology | Un'Goro Crater 43.9 7.2 | Hol'anyee Marshal
accept Expedition Salvation | Un'Goro Crater 44.0 7.1 | Williden Marshal
do Lost! | Un'Goro Crater 43.7 8.3
turnin A Gnome's Assistance | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Crystals of Power | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Linken's Adventure | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Linken's Memory | Un'Goro Crater 41.9 2.7 | J.D. Collie
do Crystals of Power | Un'Goro Crater 37.7 20.4
do Muigin and Larion | Un'Goro Crater 44.6 27.0
do Shizzle's Flyer | Un'Goro Crater 35.8 34.4
do Beware of Pterrordax | Un'Goro Crater 28.4 41.6
turnin Linken's Adventure | Un'Goro Crater 44.7 8.1 | Linken
turnin Beware of Pterrordax | Un'Goro Crater 43.6 8.5 | Spraggle Frock
turnin Muigin and Larion | Un'Goro Crater 42.9 9.6 | Muigin
accept A Visit to Gregan | Un'Goro Crater 42.9 9.6 | Muigin
turnin Crystals of Power | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept The Eastern Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept The Northern Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept The Western Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
do Bloodpetal Sprouts | Un'Goro Crater 57.2 10.2
do The Northern Pylon | Un'Goro Crater 56.5 12.5
turnin The Bait for Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin The Apes of Un'Goro | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Mighty U'cha | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
do The Eastern Pylon | Un'Goro Crater 77.2 50.0
do The Mighty U'cha | Un'Goro Crater 68.3 12.2
turnin Chasing A-Me 01 #4243 | Un'Goro Crater 67.7 16.8 | A-Me 01
accept Chasing A-Me 01 #4245 | Un'Goro Crater 67.7 16.8 | A-Me 01
do Expedition Salvation | Un'Goro Crater 68.5 36.5
accept Finding the Source | Un'Goro Crater 30.9 50.4 | Krakle
do The Western Pylon | Un'Goro Crater 23.9 59.2
do Roll the Bones | Un'Goro Crater 34.8 67.5
do Alien Ecology | Un'Goro Crater 48.7 85.3
turnin The Mighty U'cha | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept It's a Secret to Everybody #3844 | Un'Goro Crater 63.0 68.6 | A Wrecked Raft
turnin It's a Secret to Everybody #3844 | Un'Goro Crater 63.1 69.1 | A Small Pack
do Toxic Test | Un'Goro Crater 57.3 61.8
turnin Toxic Test | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin Lost! | Un'Goro Crater 51.9 49.8 | Ringo
accept A Little Help From My Friends | Un'Goro Crater 51.9 49.8 | Ringo
do Finding the Source | Un'Goro Crater 49.7 45.6
turnin Finding the Source | Un'Goro Crater 30.9 50.4 | Krakle
accept The New Springs | Un'Goro Crater 30.9 50.4 | Krakle
do Chasing A-Me 01 #4245 | Un'Goro Crater 46.4 13.8
turnin Chasing A-Me 01 #4245 | Un'Goro Crater 46.4 13.4 | Karna Remtravel
turnin Shizzle's Flyer | Un'Goro Crater 44.2 11.6 | Shizzle
turnin Bloodpetal Sprouts | Un'Goro Crater 42.9 9.6 | Muigin
accept It's Dangerous to Go Alone | Un'Goro Crater 44.7 8.1 | Linken
accept It's a Secret to Everybody #3908 | Un'Goro Crater 44.7 8.1 | Linken
do A Little Help From My Friends | Un'Goro Crater 43.7 8.3
turnin A Little Help From My Friends | Un'Goro Crater 43.6 8.5 | Spraggle Frock
turnin The Northern Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin The Western Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin The Eastern Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Making Sense of It | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin Making Sense of It | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin Expedition Salvation | Un'Goro Crater 44.0 7.1 | Williden Marshal
turnin Roll the Bones | Un'Goro Crater 43.5 7.4 | Spark Nilminer
turnin Alien Ecology | Un'Goro Crater 43.9 7.2 | Hol'anyee Marshal
accept Hol'anyee's Big Book of Big Lizards | Un'Goro Crater 43.9 7.2 | Hol'anyee Marshal
do It's Dangerous to Go Alone | Un'Goro Crater 49.4 49.3
turnin It's Dangerous to Go Alone | Un'Goro Crater 44.7 8.1 | Linken
# From here on it's outside Un'Goro Crater: do these on your way out.
turnin It's a Secret to Everybody #3908 | Winterspring 31.3 45.2 | Donova Snowden
turnin The New Springs | Winterspring 31.3 45.2 | Donova Snowden
turnin Linken's Memory | Felwood 51.4 81.5 | Eridan Bluewind
turnin A Visit to Gregan | Feralas 45.1 25.6 | Gregan Brewspewer
turnin Hol'anyee's Big Book of Big Lizards | Mount Hyjal 68.8 50.6 | Tiala Whitemane
]==] },
{ name = "Un'Goro Crater 51-55 quests (Horde)", faction = "H", text = [==[
# Zone guide for Un'Goro Crater (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Bloodpetal Poison | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Fare of Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Apes of Un'Goro | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept Uncanny Crystal | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
do Uncanny Crystal | Un'Goro Crater 66.3 75.2
do The Fare of Lar'korwi | Un'Goro Crater 68.7 56.7
turnin Uncanny Crystal | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin The Fare of Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Scent of Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
do The Scent of Lar'korwi | Un'Goro Crater 67.0 73.0
turnin The Scent of Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Bait for Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
do The Bait for Lar'korwi | Un'Goro Crater 79.6 49.8
do The Apes of Un'Goro | Un'Goro Crater 68.1 15.9
accept Chasing A-Me 01 #4243 | Un'Goro Crater 46.4 13.4 | Karna Remtravel
accept Shizzle's Flyer | Un'Goro Crater 44.2 11.6 | Shizzle
accept Roll the Bones | Un'Goro Crater 43.5 7.4 | Spark Nilminer
accept A Gnome's Assistance | Un'Goro Crater 44.7 8.1 | Linken
accept Alien Ecology | Un'Goro Crater 43.9 7.2 | Hol'anyee Marshal
accept Expedition Salvation | Un'Goro Crater 44.0 7.1 | Williden Marshal
accept Beware of Pterrordax | Un'Goro Crater 43.5 8.4 | Beware of Pterrordax
accept Lost! | Un'Goro Crater 43.6 8.5 | Spraggle Frock
do Lost! | Un'Goro Crater 43.7 8.3
accept Bloodpetal Zapper | Un'Goro Crater 45.5 8.7 | Larion
accept Larion and Muigin | Un'Goro Crater 45.5 8.7 | Larion
turnin A Gnome's Assistance | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Crystals of Power | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Linken's Adventure | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Linken's Memory | Un'Goro Crater 41.9 2.7 | J.D. Collie
do Crystals of Power | Un'Goro Crater 37.7 20.4
do Larion and Muigin | Un'Goro Crater 40.3 23.3
turnin Lost! | Un'Goro Crater 51.9 49.8 | Ringo
accept A Little Help From My Friends | Un'Goro Crater 51.9 49.8 | Ringo
turnin The Bait for Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin The Apes of Un'Goro | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Mighty U'cha | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
do Bloodpetal Poison | Un'Goro Crater 74.3 63.0
do Alien Ecology | Un'Goro Crater 48.7 85.3
accept Finding the Source | Un'Goro Crater 30.9 50.4 | Krakle
do Roll the Bones | Un'Goro Crater 32.8 62.7
do Expedition Salvation | Un'Goro Crater 38.4 66.1
do Shizzle's Flyer | Un'Goro Crater 64.8 35.4
do Bloodpetal Zapper | Un'Goro Crater 57.2 10.2
do Beware of Pterrordax | Un'Goro Crater 57.2 10.2
turnin Shizzle's Flyer | Un'Goro Crater 44.2 11.6 | Shizzle
turnin Crystals of Power | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept The Eastern Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept The Northern Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept The Western Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
do A Little Help From My Friends | Un'Goro Crater 43.7 8.3
turnin A Little Help From My Friends | Un'Goro Crater 43.6 8.5 | Spraggle Frock
turnin Linken's Adventure | Un'Goro Crater 44.7 8.1 | Linken
accept It's Dangerous to Go Alone | Un'Goro Crater 44.7 8.1 | Linken
turnin Beware of Pterrordax | Un'Goro Crater 43.6 8.5 | Spraggle Frock
turnin Roll the Bones | Un'Goro Crater 43.5 7.4 | Spark Nilminer
turnin Expedition Salvation | Un'Goro Crater 44.0 7.1 | Williden Marshal
turnin Alien Ecology | Un'Goro Crater 43.9 7.2 | Hol'anyee Marshal
turnin Bloodpetal Zapper | Un'Goro Crater 45.5 8.7 | Larion
turnin Larion and Muigin | Un'Goro Crater 45.5 8.7 | Larion
accept Marvon's Workshop | Un'Goro Crater 45.5 8.7 | Larion
do The Northern Pylon | Un'Goro Crater 56.5 12.5
do The Mighty U'cha | Un'Goro Crater 68.3 12.2
turnin Chasing A-Me 01 #4243 | Un'Goro Crater 67.7 16.8 | A-Me 01
accept Chasing A-Me 01 #4245 | Un'Goro Crater 67.7 16.8 | A-Me 01
do The Eastern Pylon | Un'Goro Crater 77.2 50.0
turnin Bloodpetal Poison | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept Toxic Test | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin The Mighty U'cha | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept It's a Secret to Everybody #3844 | Un'Goro Crater 63.0 68.6 | A Wrecked Raft
turnin It's a Secret to Everybody #3844 | Un'Goro Crater 63.1 69.1 | A Small Pack
do Toxic Test | Un'Goro Crater 57.3 61.8
turnin Toxic Test | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
do It's Dangerous to Go Alone | Un'Goro Crater 49.4 49.3
do Finding the Source | Un'Goro Crater 49.7 45.6
do The Western Pylon | Un'Goro Crater 23.9 59.2
turnin Finding the Source | Un'Goro Crater 30.9 50.4 | Krakle
accept The New Springs | Un'Goro Crater 30.9 50.4 | Krakle
do Chasing A-Me 01 #4245 | Un'Goro Crater 46.4 13.8
turnin Chasing A-Me 01 #4245 | Un'Goro Crater 46.4 13.4 | Karna Remtravel
turnin It's Dangerous to Go Alone | Un'Goro Crater 44.7 8.1 | Linken
turnin The Northern Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin The Western Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin The Eastern Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Making Sense of It | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin Making Sense of It | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Hol'anyee's Big Book of Big Lizards | Un'Goro Crater 43.9 7.2 | Hol'anyee Marshal
accept It's a Secret to Everybody #3908 | Un'Goro Crater 44.7 8.1 | Linken
# From here on it's outside Un'Goro Crater: do these on your way out.
turnin It's a Secret to Everybody #3908 | Winterspring 31.3 45.2 | Donova Snowden
turnin The New Springs | Winterspring 31.3 45.2 | Donova Snowden
turnin Linken's Memory | Felwood 51.4 81.5 | Eridan Bluewind
turnin Marvon's Workshop | The Barrens 62.4 38.7 | Liv Rizzlefix
turnin Hol'anyee's Big Book of Big Lizards | Mount Hyjal 68.8 50.6 | Tiala Whitemane
]==] },
{ name = "Moonglade 54-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Moonglade (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Uncovering Past Secrets | Moonglade 44.9 35.6 | Umber
accept The Great Cat Spirit #98394 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept The Great Windborne Cat Spirit #98341 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Trial of the Lake #29 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Power over Poison #6125 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept The Principal Source #6122 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Great Bear Spirit #5929 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept The Ancient, Orokai | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Wasteland | Moonglade 51.7 45.1 | Rabine Saturna
turnin Uncovering Past Secrets | Moonglade 51.7 45.1 | Rabine Saturna
turnin The Ancient, Orokai | Moonglade 41.4 43.6 | Orokai
accept Stolen Power | Moonglade 41.4 43.6 | Orokai
do Stolen Power | Moonglade 41.1 43.3
do Trial of the Lake #29 | Moonglade 36.0 41.4
turnin Trial of the Lake #29 | Moonglade 36.5 40.1 | Tajarri
accept Trial of the Sea Lion #272 | Moonglade 36.5 40.1 | Tajarri
do Trial of the Sea Lion #272 | Moonglade 36.0 41.4
do Great Bear Spirit #5929 | Moonglade 39.1 27.5
accept Under the Chitin Was... | Moonglade 44.9 35.6 | Umber
turnin Under the Chitin Was... | Moonglade 44.9 35.6 | Umber
turnin Trial of the Sea Lion #272 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Aquatic Form #5061 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Great Bear Spirit #5929 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Back to Darnassus | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Stolen Power | Moonglade 56.2 30.6 | Dendrite Starblaze
accept The Pact | Moonglade 56.2 30.6 | Dendrite Starblaze
accept A Reliquary of Purity | Moonglade 51.7 45.1 | Rabine Saturna
do Back to Darnassus | Moonglade 44.2 45.2
turnin The Great Windborne Cat Spirit #98341 | Moonglade 43.9 73.4 | Avatar of Saeyleenan
accept The Great Windborne Cat Spirit #98404 | Moonglade 43.9 73.4 | Avatar of Saeyleenan
turnin The Great Cat Spirit #98394 | Moonglade 58.4 73.5 | Great Cat Spirit
accept The Great Cat Spirit #98396 | Moonglade 58.4 73.5 | Great Cat Spirit
do The Great Windborne Cat Spirit #98404 | Moonglade 72.4 66.0
do The Great Cat Spirit #98396 | Moonglade 72.4 66.0
turnin The Great Cat Spirit #98396 | Moonglade 58.4 73.5 | Great Cat Spirit
accept Blessings of the Great Cat Spirit #98731 | Moonglade 58.4 73.5 | Great Cat Spirit
turnin The Great Windborne Cat Spirit #98404 | Moonglade 43.9 73.4 | Avatar of Saeyleenan
accept Blessings of the Great Windborne Cat Spirit | Moonglade 43.9 73.4 | Avatar of Saeyleenan
do The Principal Source #6122 | Darkshore 54.9 33.3
turnin The Principal Source #6122 | Darkshore 37.7 40.7 | Alanndarian Nightsong
turnin Aquatic Form #5061 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
turnin Power over Poison #6125 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
turnin Back to Darnassus | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
do A Reliquary of Purity | Silithus 63.2 55.4
turnin Wasteland | Silithus 81.9 18.9 | Layo Starstrike
turnin The Pact | Mount Hyjal 73.3 81.9 | Ketharas
turnin Blessings of the Great Windborne Cat Spirit | Moonglade 56.2 30.6 | Dendrite Starblaze
accept To Darnassus | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Blessings of the Great Cat Spirit #98731 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin A Reliquary of Purity | Moonglade 51.7 45.1 | Rabine Saturna
accept Shards of the Felvine | Moonglade 51.7 45.1 | Rabine Saturna
do Shards of the Felvine | Feralas 64.8 30.2
turnin Shards of the Felvine | Moonglade 51.7 45.1 | Rabine Saturna
# From here on it's outside Moonglade: do these on your way out.
turnin To Darnassus | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
]==] },
{ name = "Moonglade 54-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Moonglade (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Uncovering Past Secrets | Moonglade 44.9 35.6 | Umber
accept The Great Cat Spirit #98405 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept The Great Windborne Cat Spirit #98341 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Trial of the Lake #28 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Power over Poison #6130 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept The Principal Source #6127 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Great Bear Spirit #5930 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept The Ancient, Orokai | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Wasteland | Moonglade 51.7 45.1 | Rabine Saturna
turnin Uncovering Past Secrets | Moonglade 51.7 45.1 | Rabine Saturna
turnin The Ancient, Orokai | Moonglade 41.4 43.6 | Orokai
accept Stolen Power | Moonglade 41.4 43.6 | Orokai
do Stolen Power | Moonglade 41.1 43.3
do Trial of the Lake #28 | Moonglade 36.0 41.4
turnin Trial of the Lake #28 | Moonglade 36.5 40.1 | Tajarri
accept Trial of the Sea Lion #30 | Moonglade 36.5 40.1 | Tajarri
do Trial of the Sea Lion #30 | Moonglade 36.0 41.4
do Great Bear Spirit #5930 | Moonglade 39.1 27.5
accept Under the Chitin Was... | Moonglade 44.9 35.6 | Umber
turnin Under the Chitin Was... | Moonglade 44.9 35.6 | Umber
turnin Trial of the Sea Lion #30 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Aquatic Form #31 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Great Bear Spirit #5930 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Back to Thunder Bluff | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Stolen Power | Moonglade 56.2 30.6 | Dendrite Starblaze
accept The Pact | Moonglade 56.2 30.6 | Dendrite Starblaze
accept A Reliquary of Purity | Moonglade 51.7 45.1 | Rabine Saturna
do Back to Thunder Bluff | Moonglade 44.3 45.9
turnin The Great Windborne Cat Spirit #98341 | Moonglade 43.9 73.4 | Avatar of Saeyleenan
accept The Great Windborne Cat Spirit #98404 | Moonglade 43.9 73.4 | Avatar of Saeyleenan
do The Principal Source #6127 | The Barrens 48.4 18.9
turnin The Principal Source #6127 | The Barrens 52.3 31.9 | Tonga Runetotem
turnin Aquatic Form #31 | Thunder Bluff 76.5 27.2 | Turak Runetotem
turnin Power over Poison #6130 | Thunder Bluff 76.5 27.2 | Turak Runetotem
turnin Back to Thunder Bluff | Thunder Bluff 76.5 27.2 | Turak Runetotem
do A Reliquary of Purity | Silithus 63.2 55.4
turnin Wasteland | Silithus 81.9 18.9 | Layo Starstrike
turnin The Pact | Mount Hyjal 73.3 81.9 | Ketharas
turnin A Reliquary of Purity | Moonglade 51.7 45.1 | Rabine Saturna
accept Shards of the Felvine | Moonglade 51.7 45.1 | Rabine Saturna
do The Great Windborne Cat Spirit #98404 | Moonglade 72.4 66.0
turnin The Great Cat Spirit #98405 | Moonglade 58.4 73.5 | Great Cat Spirit
accept The Great Cat Spirit #98342 | Moonglade 58.4 73.5 | Great Cat Spirit
turnin The Great Windborne Cat Spirit #98404 | Moonglade 43.9 73.4 | Avatar of Saeyleenan
accept Blessings of the Great Windborne Cat Spirit | Moonglade 43.9 73.4 | Avatar of Saeyleenan
do The Great Cat Spirit #98342 | Moonglade 72.4 66.0
turnin The Great Cat Spirit #98342 | Moonglade 58.4 73.5 | Great Cat Spirit
accept Blessings of the Great Cat Spirit #98739 | Moonglade 58.4 73.5 | Great Cat Spirit
turnin Blessings of the Great Cat Spirit #98739 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept To Thunder Bluff | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Blessings of the Great Windborne Cat Spirit | Moonglade 56.2 30.6 | Dendrite Starblaze
do Shards of the Felvine | Feralas 64.8 30.2
turnin Shards of the Felvine | Moonglade 51.7 45.1 | Rabine Saturna
# From here on it's outside Moonglade: do these on your way out.
turnin To Thunder Bluff | Thunder Bluff 76.5 27.2 | Turak Runetotem
]==] },
{ name = "Silithus 55-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Silithus (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Spirits of Southwind | Silithus 81.9 18.9 | Layo Starstrike
accept Desert Recipe | Silithus 51.9 39.2 | Calandrath
accept Deadly Desert Venom | Silithus 51.6 38.6 | Beetix Ficklespragg
accept WANTED: Deathclasp, Terror of the Sands | Silithus 51.4 38.3 | Wanted Poster: Deathclasp
accept Securing the Supply Lines | Silithus 51.2 38.3 | Windcaller Proudhorn
accept The Twilight Mystery | Silithus 49.7 37.5 | Geologist Larksbane
do Deadly Desert Venom | Silithus 52.2 24.7
do Securing the Supply Lines | Silithus 54.1 32.6
turnin Securing the Supply Lines | Silithus 51.2 38.3 | Windcaller Proudhorn
turnin Deadly Desert Venom | Silithus 51.6 38.6 | Beetix Ficklespragg
accept Noggle's Last Hope | Silithus 51.6 38.6 | Beetix Ficklespragg
accept Stepping Up Security | Silithus 51.2 38.3 | Windcaller Proudhorn
do Stepping Up Security | Silithus 48.3 56.9
do Noggle's Last Hope | Silithus 47.1 60.3
turnin Desert Recipe | Silithus 37.9 45.3 | Sandy Cookbook
accept Sharing the Knowledge | Silithus 37.9 45.3 | Sandy Cookbook
do The Twilight Mystery | Silithus 28.4 11.7
turnin The Twilight Mystery | Silithus 49.7 37.5 | Geologist Larksbane
accept The Deserter | Silithus 49.7 37.5 | Geologist Larksbane
turnin Stepping Up Security | Silithus 51.2 38.3 | Windcaller Proudhorn
turnin Noggle's Last Hope | Silithus 51.6 38.6 | Beetix Ficklespragg
accept Noggle's Lost Satchel | Silithus 51.6 38.5 | Noggle Ficklespragg
turnin Sharing the Knowledge | Silithus 51.9 39.2 | Calandrath
accept Kitchen Assistance | Silithus 51.9 39.2 | Calandrath
do Noggle's Lost Satchel | Silithus 44.6 91.4
do WANTED: Deathclasp, Terror of the Sands | Silithus 45.1 92.3
turnin The Deserter | Silithus 67.2 69.8 | Hermit Ortell
accept The Twilight Lexicon | Silithus 67.2 69.8 | Hermit Ortell
do The Spirits of Southwind | Silithus 64.9 47.2
turnin Noggle's Lost Satchel | Silithus 51.6 38.5 | Noggle Ficklespragg
do The Twilight Lexicon | Silithus 40.9 42.2
turnin The Twilight Lexicon | Silithus 67.2 69.8 | Hermit Ortell
accept True Believers | Silithus 67.2 69.8 | Hermit Ortell
accept A Terrible Purpose | Silithus 67.2 69.8 | Hermit Ortell
do True Believers | Silithus 39.2 44.6
turnin A Terrible Purpose | Silithus 49.2 34.2 | Commander Mar'alith
turnin WANTED: Deathclasp, Terror of the Sands | Silithus 50.8 33.6 | Vish Kozus
do Kitchen Assistance | Silithus 54.1 32.6
turnin The Spirits of Southwind | Silithus 81.9 18.9 | Layo Starstrike
accept Hive in the Tower | Silithus 81.9 18.9 | Layo Starstrike
turnin True Believers | Silithus 67.2 69.8 | Hermit Ortell
do Hive in the Tower | Silithus 60.2 52.4
turnin Hive in the Tower | Silithus 81.9 18.9 | Layo Starstrike
accept Umber, Archivist | Silithus 81.9 18.9 | Layo Starstrike
turnin Umber, Archivist | Moonglade 44.9 35.6 | Umber
accept Secret Communication | Silithus 48.6 37.8 | Bor Wildmane
accept Aurel Goldleaf | Silithus 48.6 37.9 | Huum Wildmane
do Secret Communication | Silithus 39.2 44.6
turnin Secret Communication | Silithus 48.6 37.8 | Bor Wildmane
accept Twilight Geolords | Silithus 48.6 37.9 | Huum Wildmane
do Twilight Geolords | Silithus 40.2 45.9
turnin Twilight Geolords | Silithus 48.6 37.9 | Huum Wildmane
accept Vyral the Vile | Silithus 48.6 37.9 | Huum Wildmane
turnin Kitchen Assistance | Silithus 51.9 39.2 | Calandrath
accept Dukes of the Council | Silithus 52.0 38.2 | Aurel Goldleaf
turnin Aurel Goldleaf | Silithus 52.0 38.2 | Aurel Goldleaf
do Vyral the Vile | Silithus 72.4 15.6
accept Dearest Natalia | Silithus 49.2 34.2 | Commander Mar'alith
turnin Vyral the Vile | Silithus 48.6 37.9 | Huum Wildmane
do Dearest Natalia | Silithus 41.3 88.4
turnin Dearest Natalia | Silithus 49.2 34.2 | Commander Mar'alith
accept Glyph Chasing | Silithus 41.3 88.4 | Rutgar Glyphshaper
do Glyph Chasing | Silithus 37.3 62.5
do Dukes of the Council | Silithus 39.0 42.4
turnin Glyph Chasing | Silithus 41.3 88.4 | Rutgar Glyphshaper
accept Breaking the Code | Silithus 40.8 88.9 | Frankal Stonebridge
do Breaking the Code | Silithus 51.4 93.5
turnin Breaking the Code | Silithus 40.8 88.9 | Frankal Stonebridge
accept Unraveling the Mystery | Silithus 41.3 88.4 | Rutgar Glyphshaper
turnin Unraveling the Mystery | Silithus 49.7 37.5 | Geologist Larksbane
turnin Dukes of the Council | Silithus 52.0 38.2 | Aurel Goldleaf
]==] },
{ name = "Silithus 55-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Silithus (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Spirits of Southwind | Silithus 81.9 18.9 | Layo Starstrike
accept Desert Recipe | Silithus 51.9 39.2 | Calandrath
accept Deadly Desert Venom | Silithus 51.6 38.6 | Beetix Ficklespragg
accept WANTED: Deathclasp, Terror of the Sands | Silithus 51.4 38.3 | Wanted Poster: Deathclasp
accept Securing the Supply Lines | Silithus 51.2 38.3 | Windcaller Proudhorn
accept The Twilight Mystery | Silithus 49.7 37.5 | Geologist Larksbane
do Deadly Desert Venom | Silithus 52.2 24.7
do Securing the Supply Lines | Silithus 54.1 32.6
turnin Securing the Supply Lines | Silithus 51.2 38.3 | Windcaller Proudhorn
turnin Deadly Desert Venom | Silithus 51.6 38.6 | Beetix Ficklespragg
accept Noggle's Last Hope | Silithus 51.6 38.6 | Beetix Ficklespragg
accept Stepping Up Security | Silithus 51.2 38.3 | Windcaller Proudhorn
do Stepping Up Security | Silithus 48.3 56.9
do Noggle's Last Hope | Silithus 47.1 60.3
turnin Desert Recipe | Silithus 37.9 45.3 | Sandy Cookbook
accept Sharing the Knowledge | Silithus 37.9 45.3 | Sandy Cookbook
do The Twilight Mystery | Silithus 28.4 11.7
turnin The Twilight Mystery | Silithus 49.7 37.5 | Geologist Larksbane
accept The Deserter | Silithus 49.7 37.5 | Geologist Larksbane
turnin Stepping Up Security | Silithus 51.2 38.3 | Windcaller Proudhorn
turnin Noggle's Last Hope | Silithus 51.6 38.6 | Beetix Ficklespragg
accept Noggle's Lost Satchel | Silithus 51.6 38.5 | Noggle Ficklespragg
turnin Sharing the Knowledge | Silithus 51.9 39.2 | Calandrath
accept Kitchen Assistance | Silithus 51.9 39.2 | Calandrath
do Noggle's Lost Satchel | Silithus 44.6 91.4
do WANTED: Deathclasp, Terror of the Sands | Silithus 45.1 92.3
turnin The Deserter | Silithus 67.2 69.8 | Hermit Ortell
accept The Twilight Lexicon | Silithus 67.2 69.8 | Hermit Ortell
do The Spirits of Southwind | Silithus 64.9 47.2
turnin Noggle's Lost Satchel | Silithus 51.6 38.5 | Noggle Ficklespragg
do The Twilight Lexicon | Silithus 40.9 42.2
turnin The Twilight Lexicon | Silithus 67.2 69.8 | Hermit Ortell
accept True Believers | Silithus 67.2 69.8 | Hermit Ortell
accept A Terrible Purpose | Silithus 67.2 69.8 | Hermit Ortell
do True Believers | Silithus 39.2 44.6
turnin A Terrible Purpose | Silithus 49.2 34.2 | Commander Mar'alith
turnin WANTED: Deathclasp, Terror of the Sands | Silithus 50.8 33.6 | Vish Kozus
do Kitchen Assistance | Silithus 54.1 32.6
turnin The Spirits of Southwind | Silithus 81.9 18.9 | Layo Starstrike
accept Hive in the Tower | Silithus 81.9 18.9 | Layo Starstrike
turnin True Believers | Silithus 67.2 69.8 | Hermit Ortell
do Hive in the Tower | Silithus 60.2 52.4
turnin Hive in the Tower | Silithus 81.9 18.9 | Layo Starstrike
accept Umber, Archivist | Silithus 81.9 18.9 | Layo Starstrike
turnin Umber, Archivist | Moonglade 44.9 35.6 | Umber
accept Secret Communication | Silithus 48.6 37.8 | Bor Wildmane
accept Aurel Goldleaf | Silithus 48.6 37.9 | Huum Wildmane
do Secret Communication | Silithus 39.2 44.6
turnin Secret Communication | Silithus 48.6 37.8 | Bor Wildmane
accept Twilight Geolords | Silithus 48.6 37.9 | Huum Wildmane
do Twilight Geolords | Silithus 40.2 45.9
turnin Twilight Geolords | Silithus 48.6 37.9 | Huum Wildmane
accept Vyral the Vile | Silithus 48.6 37.9 | Huum Wildmane
turnin Kitchen Assistance | Silithus 51.9 39.2 | Calandrath
accept Dukes of the Council | Silithus 52.0 38.2 | Aurel Goldleaf
turnin Aurel Goldleaf | Silithus 52.0 38.2 | Aurel Goldleaf
do Vyral the Vile | Silithus 72.4 15.6
accept Dearest Natalia | Silithus 49.2 34.2 | Commander Mar'alith
turnin Vyral the Vile | Silithus 48.6 37.9 | Huum Wildmane
do Dearest Natalia | Silithus 41.3 88.4
turnin Dearest Natalia | Silithus 49.2 34.2 | Commander Mar'alith
accept Glyph Chasing | Silithus 41.3 88.4 | Rutgar Glyphshaper
do Glyph Chasing | Silithus 37.3 62.5
do Dukes of the Council | Silithus 39.0 42.4
turnin Glyph Chasing | Silithus 41.3 88.4 | Rutgar Glyphshaper
accept Breaking the Code | Silithus 40.8 88.9 | Frankal Stonebridge
do Breaking the Code | Silithus 51.4 93.5
turnin Breaking the Code | Silithus 40.8 88.9 | Frankal Stonebridge
accept Unraveling the Mystery | Silithus 41.3 88.4 | Rutgar Glyphshaper
turnin Unraveling the Mystery | Silithus 49.7 37.5 | Geologist Larksbane
turnin Dukes of the Council | Silithus 52.0 38.2 | Aurel Goldleaf
]==] },
{ name = "Winterspring 52-59 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Winterspring (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Duke Nicholas Zverenhoff | Winterspring 61.4 39.0 | Gregor Greystone
accept The Everlook Report #6028 | Winterspring 61.4 39.0 | Gregor Greystone
accept Chillwind Horns | Winterspring 61.6 38.6 | Felnok Steelspring
accept Sister Pamela | Winterspring 61.3 39.0 | Jessica Redpath
do Chillwind Horns | Winterspring 65.6 30.7
turnin Chillwind Horns | Winterspring 61.6 38.6 | Felnok Steelspring
accept Return to Tinkee | Winterspring 61.6 38.6 | Felnok Steelspring
accept The Videre Elixir #3909 | Winterspring 31.3 45.2 | Donova Snowden
accept Strange Sources | Winterspring 31.3 45.2 | Donova Snowden
do Strange Sources | Winterspring 59.8 74.2
turnin Strange Sources | Winterspring 31.3 45.2 | Donova Snowden
accept Falling to Corruption | Winterspring 31.3 45.2 | Donova Snowden
accept Threat of the Winterfall | Winterspring 31.3 45.2 | Donova Snowden
accept Toxic Horrors | Winterspring 31.3 45.2 | Donova Snowden
do Threat of the Winterfall | Winterspring 32.4 37.1
accept Are We There, Yeti? #3783 | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Trouble in Winterspring! | Winterspring 60.7 38.2 | Meggi Peppinrocker
do Are We There, Yeti? #3783 | Winterspring 65.8 41.7
turnin Are We There, Yeti? #3783 | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Are We There, Yeti? #977 | Winterspring 60.9 37.6 | Umi Rumplesnicker
do Are We There, Yeti? #977 | Winterspring 64.9 40.4
turnin Are We There, Yeti? #977 | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Are We There, Yeti? #5163 | Winterspring 60.9 37.6 | Umi Rumplesnicker
do Are We There, Yeti? #5163 | Winterspring 61.5 38.6
do The Videre Elixir #3909 | Feralas 45.1 25.6
turnin Falling to Corruption | Felwood 60.2 5.8 | Deadwood Cauldron
do Toxic Horrors | Felwood 49.8 27.4
accept Rocket Gnomes | Winterspring 27.7 44.1 | Wennzut Togglespring
turnin Threat of the Winterfall | Winterspring 31.3 45.2 | Donova Snowden
turnin Trouble in Winterspring! | Winterspring 31.3 45.2 | Donova Snowden
turnin The Videre Elixir #3909 | Winterspring 31.3 45.2 | Donova Snowden
turnin Toxic Horrors | Winterspring 31.3 45.2 | Donova Snowden
accept Meet at the Grave | Winterspring 31.3 45.2 | Donova Snowden
accept Winterfall Runners | Winterspring 31.3 45.2 | Donova Snowden
accept Winterfall Activity | Winterspring 27.7 34.5 | Salfa
do Winterfall Runners | Winterspring 28.0 34.5
do Winterfall Activity | Winterspring 30.3 36.3
turnin Are We There, Yeti? #5163 | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Enraged Wildkin #6604 | Winterspring 61.1 38.4 | Harlo Wigglesworth
turnin Enraged Wildkin #6604 | Winterspring 52.1 30.4 | Jaron Stoneshaper
accept The Ruins of Kel'Theril | Winterspring 52.0 30.4 | Wynd Nightchaser
accept Enraged Wildkin #4861 | Winterspring 52.1 30.4 | Jaron Stoneshaper
turnin The Ruins of Kel'Theril | Winterspring 52.1 30.4 | Jaron Stoneshaper
accept Troubled Spirits of Kel'Theril | Winterspring 52.1 30.4 | Jaron Stoneshaper
do Troubled Spirits of Kel'Theril | Winterspring 52.4 41.5
accept Remorseful Highborne | Winterspring 56.1 44.4 | Remorseful Highborne
turnin Enraged Wildkin #4861 | Winterspring 59.0 59.8 | Damaged Crate
accept Enraged Wildkin #4863 | Winterspring 59.0 59.8 | Damaged Crate
accept Guardians of the Altar | Winterspring 63.1 59.5 | Ranshalla
do Guardians of the Altar | Winterspring 64.8 63.7
turnin Enraged Wildkin #4863 | Winterspring 61.4 60.7 | Jaron's Wagon
accept Enraged Wildkin #4864 | Winterspring 61.4 60.7 | Jaron's Wagon
do Enraged Wildkin #4864 | Winterspring 61.4 60.7
turnin Winterfall Runners | Winterspring 31.3 45.2 | Donova Snowden
turnin Winterfall Activity | Winterspring 27.7 34.5 | Salfa
turnin Remorseful Highborne | Winterspring 52.0 30.4 | Wynd Nightchaser
accept The Crystal of Zin-Malor | Winterspring 52.0 30.4 | Wynd Nightchaser
turnin Enraged Wildkin #4864 | Winterspring 52.1 30.4 | Jaron Stoneshaper
accept Red Bag Blues | Winterspring 61.3 36.9 | Nami
accept Crate Expectations | Winterspring 61.3 36.9 | Nami
accept A Yeti of Your Own | Winterspring 60.9 37.6 | Umi Rumplesnicker
turnin A Yeti of Your Own | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Shroud of the Winter Wilds #92859 | Winterspring 60.8 37.8 | Evie Whirlbrew
do Shroud of the Winter Wilds #92859 | Winterspring 61.2 32.9
turnin Shroud of the Winter Wilds #92859 | Winterspring 60.8 37.8 | Evie Whirlbrew
accept Unfrozen Deliveries | Winterspring 61.4 38.8 | Innkeeper Vizzie
do Unfrozen Deliveries | Winterspring 65.3 39.6
turnin Unfrozen Deliveries | Winterspring 61.4 38.8 | Innkeeper Vizzie
accept Top of the Post | Winterspring 61.4 38.8 | Innkeeper Vizzie
accept Words of the High Chief | Winterspring 31.3 45.2 | Donova Snowden
accept High Chief Winterfall | Winterspring 31.3 45.2 | Donova Snowden
accept Halt the Hail | Winterspring 61.9 38.2 | Umaron Stragarelm
accept Luck Be With You | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
do High Chief Winterfall | Winterspring 69.6 38.3
do Halt the Hail | Winterspring 66.2 55.4
do Luck Be With You | Winterspring 66.2 55.4
accept Lorax's Tale | Winterspring 63.8 73.8 | Lorax
do Lorax's Tale | Winterspring 63.8 73.8
turnin Lorax's Tale | Winterspring 63.8 73.8 | Lorax
turnin Halt the Hail | Winterspring 61.9 38.2 | Umaron Stragarelm
turnin Luck Be With You | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Cache of Mau'ari | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
turnin Cache of Mau'ari | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
turnin High Chief Winterfall | Winterspring 31.3 45.2 | Donova Snowden
turnin Words of the High Chief | Felwood 51.1 81.8 | Kelek Skykeeper
accept Wrath of the Blue Flight #5161 | Winterspring 54.6 51.2 | Haleh
turnin Wrath of the Blue Flight #5161 | Winterspring 54.6 51.2 | Haleh
accept Wrath of the Blue Flight #5162 | Winterspring 54.6 51.2 | Haleh
# From here on it's outside Winterspring: do these on your way out.
do Meet at the Grave | Tanaris 53.8 29.1
turnin Meet at the Grave | Tanaris 53.9 23.3 | Gaeriyan
turnin Top of the Post | Mount Hyjal 70.9 51.6 | Sebelia
do Crate Expectations | Mount Hyjal 60.6 61.8
turnin Crate Expectations | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
turnin Rocket Gnomes | Mount Hyjal 25.3 75.9 | Fenwick Togglespring
turnin Guardians of the Altar | Teldrassil 55.5 92.0 | Erelas Ambersky
turnin The Crystal of Zin-Malor | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
turnin Red Bag Blues | Burning Steppes 53.0 24.4 | Red Bag
turnin Return to Tinkee | Burning Steppes 65.2 24.0 | Tinkee Steamboil
turnin Troubled Spirits of Kel'Theril | Eastern Plaguelands 46.5 16.0 | Aurora Skycaller
turnin Duke Nicholas Zverenhoff | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin Sister Pamela | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
turnin Wrath of the Blue Flight #5162 | Western Plaguelands 39.4 66.8 | Jeziba
turnin The Everlook Report #6028 | Western Plaguelands 43.0 83.6 | Argent Officer Pureheart
]==] },
{ name = "Winterspring 52-59 quests (Horde)", faction = "H", text = [==[
# Zone guide for Winterspring (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Duke Nicholas Zverenhoff | Winterspring 61.4 39.0 | Gregor Greystone
accept The Everlook Report #6029 | Winterspring 61.4 39.0 | Gregor Greystone
accept A Strange One | Winterspring 61.1 38.4 | Harlo Wigglesworth
accept Chillwind Horns | Winterspring 61.6 38.6 | Felnok Steelspring
accept Sister Pamela | Winterspring 61.3 39.0 | Jessica Redpath
do Chillwind Horns | Winterspring 65.6 30.7
turnin Chillwind Horns | Winterspring 61.6 38.6 | Felnok Steelspring
accept Return to Tinkee | Winterspring 61.6 38.6 | Felnok Steelspring
accept The Videre Elixir #3909 | Winterspring 31.3 45.2 | Donova Snowden
accept Strange Sources | Winterspring 31.3 45.2 | Donova Snowden
do Strange Sources | Winterspring 59.8 74.2
turnin Strange Sources | Winterspring 31.3 45.2 | Donova Snowden
accept Falling to Corruption | Winterspring 31.3 45.2 | Donova Snowden
accept Threat of the Winterfall | Winterspring 31.3 45.2 | Donova Snowden
accept Toxic Horrors | Winterspring 31.3 45.2 | Donova Snowden
do Threat of the Winterfall | Winterspring 32.4 37.1
accept Winterfall Activity | Winterspring 27.7 34.5 | Salfa
do Winterfall Activity | Winterspring 30.3 36.3
accept Are We There, Yeti? #3783 | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Trouble in Winterspring! | Winterspring 60.7 38.2 | Meggi Peppinrocker
do Are We There, Yeti? #3783 | Winterspring 65.8 41.7
turnin Are We There, Yeti? #3783 | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Are We There, Yeti? #977 | Winterspring 60.9 37.6 | Umi Rumplesnicker
do Are We There, Yeti? #977 | Winterspring 64.9 40.4
turnin Are We There, Yeti? #977 | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Are We There, Yeti? #5163 | Winterspring 60.9 37.6 | Umi Rumplesnicker
do Are We There, Yeti? #5163 | Winterspring 61.5 38.6
do The Videre Elixir #3909 | Feralas 45.1 25.6
turnin Falling to Corruption | Felwood 60.2 5.8 | Deadwood Cauldron
do Toxic Horrors | Felwood 49.8 27.4
turnin A Strange One | Felwood 34.2 52.3 | Winna Hazzard
turnin Threat of the Winterfall | Winterspring 31.3 45.2 | Donova Snowden
turnin Trouble in Winterspring! | Winterspring 31.3 45.2 | Donova Snowden
turnin The Videre Elixir #3909 | Winterspring 31.3 45.2 | Donova Snowden
turnin Toxic Horrors | Winterspring 31.3 45.2 | Donova Snowden
accept Meet at the Grave | Winterspring 31.3 45.2 | Donova Snowden
accept Winterfall Runners | Winterspring 31.3 45.2 | Donova Snowden
turnin Winterfall Activity | Winterspring 27.7 34.5 | Salfa
do Winterfall Runners | Winterspring 28.0 34.5
turnin Winterfall Runners | Winterspring 31.3 45.2 | Donova Snowden
accept Words of the High Chief | Winterspring 31.3 45.2 | Donova Snowden
accept High Chief Winterfall | Winterspring 31.3 45.2 | Donova Snowden
turnin Are We There, Yeti? #5163 | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Crate Expectations | Winterspring 61.3 36.9 | Nami
accept Shroud of the Winter Wilds #92859 | Winterspring 60.8 37.8 | Evie Whirlbrew
do Shroud of the Winter Wilds #92859 | Winterspring 61.2 32.9
accept Shardtooth Pulling | Winterspring 58.3 12.8 | Sarna Brownhorn
accept Two-Headed Ravagers | Winterspring 58.3 12.9 | Rilan Howard
do Two-Headed Ravagers | Winterspring 57.9 13.5
do Shardtooth Pulling | Winterspring 59.1 12.1
turnin Two-Headed Ravagers | Winterspring 58.3 12.9 | Rilan Howard
turnin Shardtooth Pulling | Winterspring 58.3 12.8 | Sarna Brownhorn
accept Too Bad to Bear | Winterspring 58.3 12.8 | Sarna Brownhorn
do Too Bad to Bear | Winterspring 59.5 12.4
turnin Too Bad to Bear | Winterspring 58.3 12.8 | Sarna Brownhorn
accept A Yeti of Your Own | Winterspring 60.9 37.6 | Umi Rumplesnicker
turnin A Yeti of Your Own | Winterspring 60.9 37.6 | Umi Rumplesnicker
turnin Shroud of the Winter Wilds #92859 | Winterspring 60.8 37.8 | Evie Whirlbrew
accept Unfrozen Deliveries | Winterspring 61.4 38.8 | Innkeeper Vizzie
accept Halt the Hail | Winterspring 61.9 38.2 | Umaron Stragarelm
accept Luck Be With You | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Ursius of the Shardtooth | Winterspring 61.9 38.4 | Storm Shadowhoof
do Unfrozen Deliveries | Winterspring 65.3 39.6
turnin Unfrozen Deliveries | Winterspring 61.4 38.8 | Innkeeper Vizzie
accept Top of the Post | Winterspring 61.4 38.8 | Innkeeper Vizzie
accept Red Bag Blues | Winterspring 61.3 36.9 | Nami
do Ursius of the Shardtooth | Winterspring 60.9 32.9
turnin Ursius of the Shardtooth | Winterspring 61.9 38.4 | Storm Shadowhoof
accept Brumeran of the Chillwind | Winterspring 61.9 38.4 | Storm Shadowhoof
do Halt the Hail | Winterspring 66.2 55.4
do Luck Be With You | Winterspring 66.2 55.4
accept Lorax's Tale | Winterspring 63.8 73.8 | Lorax
do Lorax's Tale | Winterspring 63.8 73.8
turnin Lorax's Tale | Winterspring 63.8 73.8 | Lorax
do Brumeran of the Chillwind | Winterspring 62.5 57.9
turnin Brumeran of the Chillwind | Winterspring 61.9 38.4 | Storm Shadowhoof
accept Shy-Rotam | Winterspring 61.9 38.4 | Storm Shadowhoof
turnin Luck Be With You | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Cache of Mau'ari | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
turnin Cache of Mau'ari | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
do High Chief Winterfall | Winterspring 69.6 38.3
do Shy-Rotam | Winterspring 49.8 9.8
turnin Halt the Hail | Winterspring 61.9 38.2 | Umaron Stragarelm
turnin Shy-Rotam | Winterspring 61.9 38.4 | Storm Shadowhoof
accept Past Endeavors | Winterspring 61.9 38.4 | Storm Shadowhoof
turnin Past Endeavors | Winterspring 61.9 38.4 | Storm Shadowhoof
accept Wrath of the Blue Flight #5161 | Winterspring 54.6 51.2 | Haleh
turnin Wrath of the Blue Flight #5161 | Winterspring 54.6 51.2 | Haleh
accept Wrath of the Blue Flight #5162 | Winterspring 54.6 51.2 | Haleh
turnin High Chief Winterfall | Winterspring 31.3 45.2 | Donova Snowden
# From here on it's outside Winterspring: do these on your way out.
turnin Words of the High Chief | Felwood 51.1 81.8 | Kelek Skykeeper
do Meet at the Grave | Tanaris 53.8 29.1
turnin Meet at the Grave | Tanaris 53.9 23.3 | Gaeriyan
do Crate Expectations | Mount Hyjal 60.6 61.8
turnin Crate Expectations | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
turnin Top of the Post | Mount Hyjal 70.9 51.6 | Sebelia
turnin Wrath of the Blue Flight #5162 | Western Plaguelands 39.4 66.8 | Jeziba
turnin Red Bag Blues | Burning Steppes 53.0 24.4 | Red Bag
turnin Return to Tinkee | Burning Steppes 65.2 24.0 | Tinkee Steamboil
turnin Sister Pamela | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
turnin Duke Nicholas Zverenhoff | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin The Everlook Report #6029 | Tirisfal Glades 83.2 68.4 | Argent Officer Garush
]==] },
{ name = "Stormwind City 2-52 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Stormwind City (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Wine Shop Advert | Stormwind City 63.8 73.6 | Renato Gallina
accept Harlan Needs a Resupply | Stormwind City 62.3 68.0 | Harlan Bagley
turnin Harlan Needs a Resupply | Stormwind City 58.1 67.5 | Rema Schneider
accept Package for Thurman | Stormwind City 58.1 67.5 | Rema Schneider
turnin Wine Shop Advert | Stormwind City 60.3 76.8 | Suzetta Gallina
turnin Package for Thurman | Stormwind City 52.6 83.4 | Thurman Schneider
accept Fishin' Time | Stormwind City 26.1 47.1 | Gilbert Gray
do Fishin' Time | Stormwind City 55.1 69.8
turnin Fishin' Time | Stormwind City 26.1 47.1 | Gilbert Gray
accept Philmor's Favor | Stormwind City 30.5 28.8 | Manifest Clerk Philmor
accept Detonation at a Distance #92750 | Stormwind City 61.9 30.6 | Sprite Jumpsprocket
turnin Philmor's Favor | Stormwind City 66.6 73.4 | Elaine Trias
accept Gatehouse Goods | Stormwind City 66.6 73.4 | Elaine Trias
do Gatehouse Goods | Stormwind City 66.5 74.8
turnin Gatehouse Goods | Stormwind City 66.6 73.4 | Elaine Trias
accept Snatch and Grab | Stormwind City 78.3 70.7 | Master Mathias Shaw
turnin Detonation at a Distance #92750 | Stormwind City 80.3 70.1 | Jasper Fel
accept Detonation at a Distance #92751 | Stormwind City 80.3 70.1 | Jasper Fel
accept Dungar Longdrink | Stormwind City 77.2 61.0 | Osric Strang
accept Bartleby the Drunk | Stormwind City 77.1 53.3 | Harry Burlguard
turnin Bartleby the Drunk | Stormwind City 76.8 52.6 | Bartleby
accept Beat Bartleby | Stormwind City 76.8 52.6 | Bartleby
do Beat Bartleby | Stormwind City 76.8 52.6
turnin Beat Bartleby | Stormwind City 76.8 52.6 | Bartleby
accept Bartleby's Mug | Stormwind City 76.8 52.6 | Bartleby
turnin Detonation at a Distance #92751 | Stormwind City 61.9 30.6 | Sprite Jumpsprocket
accept Explosive Consultation #92752 | Stormwind City 61.9 30.6 | Sprite Jumpsprocket
accept Stormpike's Delivery | Stormwind City 59.7 33.8 | Grimand Elmore
accept Business in Auberdine | Stormwind City 59.4 34.3 | Borgus Steelhand
accept Contingency Plan #94819 | Stormwind City 49.5 44.6 | High Priestess Laurena
accept Arcane Feedback #5676 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin Arcane Feedback #5676 | Stormwind City 49.5 44.6 | High Priestess Laurena
accept Elune's Grace #5673 | Stormwind City 49.5 44.6 | High Priestess Laurena
accept Chastise #5645 | Stormwind City 49.5 44.6 | High Priestess Laurena
accept Confounding Flash #94821 | Stormwind City 49.5 44.6 | High Priestess Laurena
accept Divine Grace #94773 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin Divine Grace #94773 | Stormwind City 49.5 44.6 | High Priestess Laurena
accept Desperate Prayer #5634 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin Desperate Prayer #5634 | Stormwind City 49.5 44.6 | High Priestess Laurena
accept Returning Home #5631 | Stormwind City 49.5 44.6 | High Priestess Laurena
accept Reading Room | Stormwind City 38.8 62.4 | Roy Lewells
accept Tome of Divinity #3000 | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept The Tome of Valor #1650 | Stormwind City 50.5 47.5 | Duthorian Rall
accept The Test of Righteousness #1653 | Stormwind City 50.5 47.5 | Duthorian Rall
accept The Tome of Divinity #1643 | Stormwind City 50.5 47.5 | Duthorian Rall
accept Tinkmaster Overspark | Stormwind City 51.0 48.4 | Brother Sarno
accept Furen's Armor | Stormwind City 64.6 37.2 | Furen Longbeard
turnin Furen's Armor | Stormwind City 64.6 37.2 | Furen Longbeard
accept Klockmort Spannerspan | Stormwind City 64.6 37.2 | Furen Longbeard
accept Mathiel | Stormwind City 64.6 37.2 | Furen Longbeard
accept Grimand Elmore | Stormwind City 64.6 37.2 | Furen Longbeard
accept The Hunter's Path #6073 | Stormwind City 67.4 36.2 | Einris Brightspear
turnin Reading Room | Stormwind City 75.0 30.1 | Donyal Tovald
accept Shelf Picked | Stormwind City 75.0 30.1 | Donyal Tovald
do Shelf Picked | Stormwind City 75.6 30.5
accept Deeprun Rat Roundup | Stormwind City 72.0 27.6 | Monty
do Deeprun Rat Roundup | Stormwind City 72.0 27.6
turnin Deeprun Rat Roundup | Stormwind City 72.0 27.6 | Monty
accept Bazil Thredd | Stormwind City 57.7 47.9 | Baros Alexston
accept Making Do | Stormwind City 57.7 47.9 | Baros Alexston
turnin Shelf Picked | Stormwind City 38.8 62.4 | Roy Lewells
accept Speaking of Fortitude | Stormwind City 55.0 54.2 | Brother Kristoff
accept Remember That I Love You #95161 | Stormwind City 56.3 54.0 | Orphan Matron Nightingale
turnin Speaking of Fortitude | Stormwind City 77.1 30.2 | Milton Sheaf
accept Brother Paxton | Stormwind City 77.1 30.2 | Milton Sheaf
accept Journey to Sentinel Hill | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
accept A Friend of the Family #98191 | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
turnin Brother Paxton | Elwynn Forest 49.6 40.4 | Brother Paxton
accept A Second Opinion | Stormwind City 48.5 49.1 | Katherine the Pure
turnin A Friend of the Family #98191 | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept The Shamed Lieutenant | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept The Legend of Stalvan #72 | Stormwind City 42.5 72.4 | Caretaker Folsom
turnin The Legend of Stalvan #72 | Stormwind City 42.5 72.0 | Sealed Crate
accept The Legend of Stalvan #74 | Stormwind City 42.5 72.0 | Sealed Crate
turnin A Second Opinion | Stormwind City 39.9 84.2 | Ursula Deline
accept In Search of Menara Voidrender #4738 | Stormwind City 39.2 85.0 | Demisette Cloyce
accept Devourer of Souls #1716 | Stormwind City 39.2 85.2 | Gakin the Darkbinder
accept Surena Caledon | Stormwind City 39.2 85.2 | Gakin the Darkbinder
do Surena Caledon | Elwynn Forest 71.0 80.8
turnin The Legend of Stalvan #74 | Elwynn Forest 84.6 69.4 | Marshal Haggard
accept The Missing Diplomat #1246 | Stormwind City 66.0 74.1 | Elling Trias
turnin The Missing Diplomat #1246 | Stormwind City 74.3 59.2 | Dashel Stonefist
accept The Missing Diplomat #1447 | Stormwind City 74.3 59.2 | Dashel Stonefist
do The Missing Diplomat #1447 | Stormwind City 74.3 59.2
turnin The Missing Diplomat #1447 | Stormwind City 74.3 59.2 | Dashel Stonefist
accept The Missing Diplomat #1247 | Stormwind City 74.3 59.2 | Dashel Stonefist
turnin The Missing Diplomat #1247 | Stormwind City 66.0 74.1 | Elling Trias
turnin The Tome of Divinity #1643 | Stormwind City 63.8 72.2 | Stephanie Turner
accept The Tome of Divinity #1644 | Stormwind City 63.8 72.2 | Stephanie Turner
accept The Tome of Nobility #1661 | Stormwind City 50.5 47.5 | Duthorian Rall
turnin The Tome of Nobility #1661 | Stormwind City 50.5 47.5 | Duthorian Rall
accept The Doomed Fleet | Stormwind City 49.9 46.0 | Bishop Farthing
accept The Missing Diplomat #1274 | Stormwind City 49.6 44.5 | Thomas
accept Brother Anton | Stormwind City 52.6 43.2 | Brother Crowley
accept In Search of Galvan | Stormwind City 62.8 36.8 | Hank the Hammer
turnin The Missing Diplomat #1274 | Stormwind City 80.2 44.1 | Bishop DeLavey
accept The Missing Diplomat #1241 | Stormwind City 80.2 44.1 | Bishop DeLavey
turnin Bartleby's Mug | Stormwind City 77.1 53.3 | Harry Burlguard
accept Marshal Haggard | Stormwind City 77.1 53.3 | Harry Burlguard
accept The Color of Blood | Stormwind City 76.4 63.7 | Nikova Raskol
accept A Simple Request | Stormwind City 77.4 65.3 | Osborne the Night Man
accept The Touch of Zanzil #2607 | Stormwind City 78.3 70.7 | Master Mathias Shaw
accept Mathias and the Defias | Stormwind City 78.3 70.7 | Master Mathias Shaw
accept The Defias Brotherhood #141 | Stormwind City 78.3 70.7 | Master Mathias Shaw
accept Redridge Rendezvous | Stormwind City 78.3 71.1 | Renzik "The Shiv"
turnin The Missing Diplomat #1241 | Stormwind City 76.3 85.1 | Jorgen
accept The Missing Diplomat #1242 | Stormwind City 76.3 85.1 | Jorgen
accept Messenger to Stormwind #121 | Stormwind City 69.2 82.7 | General Marcus Jonathan
turnin The Missing Diplomat #1242 | Stormwind City 66.0 74.1 | Elling Trias
accept The Missing Diplomat #1243 | Stormwind City 66.0 74.1 | Elling Trias
accept Assisting Arch Druid Staghelm #3789 | Stormwind City 60.4 75.3 | Innkeeper Allison
accept Jonespyre's Request #3787 | Stormwind City 54.3 84.1 | Tannysa
accept Morgan Stern | Stormwind City 51.8 93.6 | Angus Stern
accept Feast at the Blue Recluse | Stormwind City 51.8 93.6 | Angus Stern
turnin Feast at the Blue Recluse | Stormwind City 51.8 93.6 | Angus Stern
accept James Hyal #1301 | Stormwind City 51.1 95.5 | Connor Rivers
accept Malin's Request #690 | Stormwind City 50.5 87.5 | Archmage Malin
accept Investigate the Blue Recluse | Stormwind City 49.6 85.8 | Jennea Cannon
accept Mirror Lake | Stormwind City 49.6 85.8 | Jennea Cannon
accept Magecraft | Stormwind City 49.2 87.8 | Maginor Dumas
accept Vital Supplies | Stormwind City 48.7 87.6 | High Sorcerer Andromath
turnin Surena Caledon | Stormwind City 39.2 85.2 | Gakin the Darkbinder
accept The Binding #1689 | Stormwind City 39.2 85.2 | Gakin the Darkbinder
accept Summon Felsteed #4488 | Stormwind City 39.2 85.0 | Demisette Cloyce
accept Knowledge of the Orb of Orahil #4968 | Stormwind City 39.2 85.0 | Demisette Cloyce
do The Binding #1689 | Stormwind City 39.1 84.4
turnin The Binding #1689 | Stormwind City 39.2 85.2 | Gakin the Darkbinder
accept The Binding #1739 | Stormwind City 39.2 85.2 | Gakin the Darkbinder
do The Binding #1739 | Stormwind City 39.1 84.4
turnin The Binding #1739 | Stormwind City 39.2 85.2 | Gakin the Darkbinder
accept The Binding #65603 | Stormwind City 39.2 85.2 | Gakin the Darkbinder
do The Binding #65603 | Stormwind City 39.2 84.4
turnin The Binding #65603 | Stormwind City 39.2 85.2 | Gakin the Darkbinder
accept Mazen's Behest #1363 | Stormwind City 51.8 74.2 | Mazen Mac'Nadir
turnin Mazen's Behest #1363 | Stormwind City 51.4 73.8 | Acolyte Dellis
accept Quell the Uprising | Stormwind City 51.5 69.4 | Warden Thelwater
turnin Bazil Thredd | Stormwind City 51.5 69.4 | Warden Thelwater
accept The Stockade Riots | Stormwind City 51.5 69.4 | Warden Thelwater
do Quell the Uprising | Stormwind City 52.4 70.0
do The Color of Blood | Stormwind City 52.4 70.0
do The Stockade Riots | Stormwind City 52.4 70.0
turnin The Stockade Riots | Stormwind City 51.5 69.4 | Warden Thelwater
turnin Quell the Uprising | Stormwind City 51.5 69.4 | Warden Thelwater
accept The True Masters #4185 | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
do The True Masters #4185 | Stormwind City 80.1 38.2
turnin The True Masters #4185 | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
accept The True Masters #4186 | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
accept Southshore | Stormwind City 77.1 30.2 | Milton Sheaf
accept Good Natured Emma | Stormwind City 57.2 48.1 | Royal Factor Bathrilor
turnin Good Natured Emma | Stormwind City 60.2 57.0 | Ol' Emma
accept Good Luck Charm | Stormwind City 60.2 57.0 | Ol' Emma
do Mirror Lake | Elwynn Forest 28.6 61.4
do Snatch and Grab | Elwynn Forest 48.1 87.0
do The Tome of Divinity #1644 | Elwynn Forest 76.5 86.4
turnin Marshal Haggard | Elwynn Forest 84.6 69.4 | Marshal Haggard
turnin The Touch of Zanzil #2607 | Stormwind City 80.1 69.9 | Doc Mixilpixil
accept The Touch of Zanzil #2608 | Stormwind City 80.1 69.9 | Doc Mixilpixil
do The Touch of Zanzil #2608 | Stormwind City 80.1 70.1
turnin The Touch of Zanzil #2608 | Stormwind City 80.1 69.9 | Doc Mixilpixil
turnin Snatch and Grab | Stormwind City 78.3 70.7 | Master Mathias Shaw
turnin Dungar Longdrink | Stormwind City 71.3 72.2 | Dungar Longdrink
accept Return to Lewis | Stormwind City 71.3 72.2 | Dungar Longdrink
turnin The Tome of Divinity #1644 | Stormwind City 63.8 72.2 | Stephanie Turner
accept The Tome of Divinity #1780 | Stormwind City 63.8 72.2 | Stephanie Turner
accept A Call to Arms: The Plaguelands! #5066 | Stormwind City 56.4 74.1 | Crier Goodman
turnin Mirror Lake | Stormwind City 49.6 85.8 | Jennea Cannon
do Investigate the Blue Recluse | Stormwind City 49.6 85.4
turnin Investigate the Blue Recluse | Stormwind City 49.6 85.8 | Jennea Cannon
turnin A Simple Request | Alterac Mountains 86.0 78.9 | Lord Jorach Ravenholdt
turnin Good Luck Charm | Western Plaguelands 38.4 54.0 | Janice Felstone
turnin A Call to Arms: The Plaguelands! #5066 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin In Search of Galvan | Stranglethorn Vale 28.9 75.4 | McGavan
turnin Malin's Request #690 | Arathi Highlands 46.6 47.0 | Skuerto
turnin Southshore | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
turnin The Shamed Lieutenant | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
turnin James Hyal #1301 | Wetlands 10.8 60.4 | Vincent Hyal
turnin The Doomed Fleet | Wetlands 10.6 60.6 | Glorin Steelbrow
turnin Vital Supplies | Duskwood 75.8 46.2 | Watchmaster Sorigal
turnin The Missing Diplomat #1243 | Duskwood 74.8 44.2 | Watcher Backus
turnin Remember That I Love You #95161 | Duskwood 73.0 44.4 | Avette Fellwood
turnin Stormpike's Delivery | Loch Modan 24.8 18.4 | Mountaineer Stormpike
turnin Redridge Rendezvous | Redridge Mountains 23.0 52.0 | Lucius
turnin The True Masters #4186 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
turnin Messenger to Stormwind #121 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
turnin The Tome of Valor #1650 | Westfall 41.7 89.2 | Daphne Stilwell
turnin Explosive Consultation #92752 | Westfall 52.5 53.0 | Alba Fairmoon
turnin The Defias Brotherhood #141 | Westfall 56.3 47.5 | Gryan Stoutmantle
turnin Journey to Sentinel Hill | Westfall 56.3 47.5 | Gryan Stoutmantle
turnin Return to Lewis | Westfall 57.0 47.2 | Quartermaster Lewis
turnin Mathias and the Defias | Westfall 68.5 70.1 | Agent Kearnen
turnin Magecraft | Azshara 28.1 50.1 | Sanath Lim-yo
turnin Jonespyre's Request #3787 | Feralas 32.4 43.8 | Quintis Jonespyre
turnin Brother Anton | Desolace 66.5 7.9 | Brother Anton
turnin Morgan Stern | Dustwallow Marsh 66.3 45.5 | Morgan Stern
turnin Summon Felsteed #4488 | The Barrens 62.6 35.5 | Strahad Farsan
turnin Knowledge of the Orb of Orahil #4968 | The Barrens 62.5 35.4 | Menara Voidrender
turnin In Search of Menara Voidrender #4738 | The Barrens 62.5 35.4 | Menara Voidrender
turnin Devourer of Souls #1716 | The Barrens 49.3 57.1 | Takar the Seer
turnin Making Do | Darkshore 37.4 40.1 | Thundris Windweaver
turnin Business in Auberdine | Darkshore 38.1 41.2 | Gorbold Steelhand
turnin The Hunter's Path #6073 | Teldrassil 56.7 59.5 | Dazalar
turnin Elune's Grace #5673 | Darnassus 39.5 81.2 | Priestess Alathea
turnin Returning Home #5631 | Darnassus 39.5 81.2 | Priestess Alathea
accept The Corruption Abroad | Stormwind City 36.2 67.6 | Argos Nightwhisper
accept Moonglade #94914 | Stormwind City 35.8 67.4 | Sheldras Moontree
accept Heeding the Call #5924 | Stormwind City 36.1 64.4 | Theridran
accept Elune's Grace #5674 | Stormwind City 35.7 63.2 | Nara Meideros
accept Divine Grace #94777 | Stormwind City 35.7 63.2 | Nara Meideros
accept Desperate Prayer #5638 | Stormwind City 35.7 63.2 | Nara Meideros
accept Returning Home #5632 | Stormwind City 35.7 63.2 | Nara Meideros
accept Chillwind Point | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept Battle at the Mannoroc Coven | Stormwind City 48.5 49.1 | Katherine the Pure
accept A Lost Brother | Stormwind City 48.5 49.1 | Katherine the Pure
do A Lost Brother | Stormwind City 48.5 49.1
turnin A Lost Brother | Stormwind City 48.5 49.1 | Katherine the Pure
accept Some Good News | Stormwind City 48.6 49.1 | Aeonas the Vindicated
turnin Some Good News | Stormwind City 48.5 49.1 | Katherine the Pure
turnin The Tome of Divinity #1780 | Stormwind City 50.5 47.5 | Duthorian Rall
accept The Tome of Divinity #1781 | Stormwind City 50.5 47.5 | Duthorian Rall
turnin The Tome of Divinity #1781 | Stormwind City 49.5 45.0 | Gazin Tenorm
accept The Tome of Divinity #1786 | Stormwind City 49.5 45.0 | Gazin Tenorm
turnin Divine Grace #94777 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin Desperate Prayer #5638 | Stormwind City 49.5 44.6 | High Priestess Laurena
accept The Hunter's Path #6076 | Stormwind City 67.4 36.2 | Einris Brightspear
do The Tome of Divinity #1786 | Elwynn Forest 72.6 51.4
turnin The Tome of Divinity #1786 | Elwynn Forest 72.6 51.4 | Henze Faulk
turnin Chillwind Point | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin Chastise #5645 | Ironforge 24.7 8.2 | High Priest Rohan
turnin Tome of Divinity #3000 | Ironforge 27.6 12.2 | Tiza Battleforge
turnin Klockmort Spannerspan | Ironforge 67.9 46.1 | Klockmort Spannerspan
turnin Tinkmaster Overspark | Ironforge 69.6 50.3 | Tinkmaster Overspark
turnin Contingency Plan #94819 | Dun Morogh 55.0 22.4 | High Priestess Mims
turnin Confounding Flash #94821 | Dun Morogh 55.0 22.4 | High Priestess Mims
turnin The Test of Righteousness #1653 | Dun Morogh 52.5 36.9 | Jordan Stilwell
turnin The Hunter's Path #6076 | Dun Morogh 45.8 53.0 | Grif Wildheart
turnin Battle at the Mannoroc Coven | Desolace 52.7 84.8 | Broken Warhammer
turnin The Corruption Abroad | Darkshore 38.3 43.0 | Gershala Nightwhisper
turnin Moonglade #94914 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Assisting Arch Druid Staghelm #3789 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
turnin Heeding the Call #5924 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
turnin Mathiel | Darnassus 59.5 45.4 | Mathiel
turnin Elune's Grace #5674 | Darnassus 39.5 81.2 | Priestess Alathea
turnin Returning Home #5632 | Darnassus 39.5 81.2 | Priestess Alathea
accept The Tome of Divinity #1788 | Stormwind City 49.5 45.0 | Gazin Tenorm
turnin The Tome of Divinity #1788 | Stormwind City 50.5 47.5 | Duthorian Rall
accept Armed and Ready | Stormwind City 59.7 33.8 | Grimand Elmore
turnin Grimand Elmore | Stormwind City 59.7 33.8 | Grimand Elmore
accept Goblin Engineering #4181 | Stormwind City 62.1 30.3 | Lilliam Sparkspindle
accept Gnome Engineering #3630 | Stormwind City 62.1 30.3 | Lilliam Sparkspindle
accept Me Brother, Nipsy | Stormwind City 72.0 27.6 | Monty
turnin Me Brother, Nipsy | Stormwind City 72.0 27.6 | Nipsy
turnin Gnome Engineering #3630 | Ironforge 69.6 50.3 | Tinkmaster Overspark
turnin Armed and Ready | Duskwood 7.8 34.1 | Sven Yorgen
accept The Curious Visitor | Stormwind City 51.5 69.4 | Warden Thelwater
turnin The Curious Visitor | Stormwind City 57.7 47.9 | Baros Alexston
accept Shadow of the Past | Stormwind City 57.7 47.9 | Baros Alexston
turnin The Color of Blood | Stormwind City 76.4 63.7 | Nikova Raskol
turnin Shadow of the Past | Stormwind City 78.3 70.7 | Master Mathias Shaw
accept Look to an Old Friend | Stormwind City 78.3 70.7 | Master Mathias Shaw
accept The Missing Diplomat #1248 | Stormwind City 66.0 74.1 | Elling Trias
turnin Look to an Old Friend | Stormwind City 66.0 74.1 | Elling Trias
accept Infiltrating the Castle | Stormwind City 66.0 74.1 | Elling Trias
turnin Infiltrating the Castle | Stormwind City 73.2 35.6 | Tyrion
turnin The Missing Diplomat #1248 | Wetlands 10.6 60.8 | Mikhail
turnin Goblin Engineering #4181 | Tanaris 52.5 27.3 | Nixx Sprocketspring
accept The New Frontier #1015 | Stormwind City 56.4 74.1 | Crier Goodman
turnin The New Frontier #1015 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
accept Feathermoon Stronghold | Stormwind City 56.4 74.1 | Crier Goodman
turnin Feathermoon Stronghold | Feralas 30.4 46.2 | Latronicus Moonspear
accept Mor'zul Bloodbringer | Stormwind City 39.5 84.5 | Spackle Thornberry
turnin Mor'zul Bloodbringer | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
accept Unsealing Blackthorne Pact | Stormwind City 78.3 70.7 | Master Mathias Shaw
turnin Unsealing Blackthorne Pact | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
accept The First and the Last | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
turnin The First and the Last | Stormwind City 78.3 70.7 | Master Mathias Shaw
accept Honor the Dead | Stormwind City 78.3 70.7 | Master Mathias Shaw
turnin Honor the Dead | Stormwind City 78.3 70.7 | Master Mathias Shaw
accept Flint Shadowmore | Stormwind City 78.3 70.7 | Master Mathias Shaw
turnin Flint Shadowmore | Western Plaguelands 43.6 84.5 | Flint Shadowmore
accept Celebrating Good Times | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
turnin Celebrating Good Times | Stormwind City 67.2 85.5 | Major Mattingly
accept The Journey Has Just Begun #7497 | Stormwind City 67.2 85.5 | Major Mattingly
turnin The Journey Has Just Begun #7497 | Stormwind City 67.2 85.5 | Major Mattingly
accept Lord Grayson Shadowbreaker #7638 | Stormwind City 50.5 47.5 | Duthorian Rall
turnin Lord Grayson Shadowbreaker #7638 | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept Emphasis on Sacrifice | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
turnin Emphasis on Sacrifice | Ironforge 24.7 8.2 | High Priest Rohan
accept End of the Dark Horde #97883 | Stormwind City 78.3 70.7 | Master Mathias Shaw
turnin End of the Dark Horde #97883 | Stormwind City 67.2 85.5 | Major Mattingly
]==] },
{ name = "Orgrimmar 12-54 quests (Horde)", faction = "H", text = [==[
# Zone guide for Orgrimmar (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Journey to the Crossroads #98024 | Orgrimmar 31.7 37.8 | Thrall
accept Hidden Enemies #5726 | Orgrimmar 31.7 37.8 | Thrall
do Hidden Enemies #5726 | Durotar 53.0 9.0
turnin Hidden Enemies #5726 | Orgrimmar 31.7 37.8 | Thrall
accept Hidden Enemies #5727 | Orgrimmar 31.7 37.8 | Thrall
do Hidden Enemies #5727 | Orgrimmar 49.5 50.6
accept Doras the Wind Rider Master | Orgrimmar 54.1 68.4 | Innkeeper Gryshka
accept Heeding the Call #5927 | Orgrimmar 54.1 68.4 | Innkeeper Gryshka
accept Meal Appeal | Orgrimmar 55.7 72.1 | Thatog
turnin Meal Appeal | Orgrimmar 57.2 53.3 | Borstan
accept Favorite Food | Orgrimmar 57.2 53.3 | Borstan
accept Beasts of Thunder Ridge | Orgrimmar 63.3 44.8 | Kamari
accept Yelmak's Medley | Orgrimmar 56.0 34.1 | Kor'geld
do Yelmak's Medley | Orgrimmar 67.9 29.8
accept The Hunter's Path #6066 | Orgrimmar 68.0 17.8 | Sian'dur
turnin Yelmak's Medley | Orgrimmar 56.0 34.1 | Kor'geld
accept Whuut's the Rush | Orgrimmar 56.8 33.0 | Yelmak
turnin Whuut's the Rush | Orgrimmar 55.8 32.9 | Whuut
turnin Favorite Food | Orgrimmar 36.5 29.1 | Migi
accept Rocks to Rests | Orgrimmar 36.5 28.5 | Thra
do Rocks to Rests | Orgrimmar 38.5 26.7
turnin Rocks to Rests | Orgrimmar 36.5 28.5 | Thra
turnin Hidden Enemies #5727 | Orgrimmar 31.7 37.8 | Thrall
accept Hidden Enemies #5728 | Orgrimmar 31.7 37.8 | Thrall
accept Call of Air #1531 | Orgrimmar 38.0 37.7 | Searn Firewarder
accept Call of Water #1528 | Orgrimmar 38.0 37.7 | Searn Firewarder
accept Call of Fire #1522 | Orgrimmar 38.0 37.7 | Searn Firewarder
accept The Spirits of Stonetalon | Orgrimmar 38.9 38.4 | Zor Lonetree
accept Seeking Strahad #2996 | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
accept Devourer of Souls #1507 | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
accept Creature of the Void #1501 | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
accept Alliance Relations #1431 | Orgrimmar 51.3 45.9 | Craven Drok
turnin Devourer of Souls #1507 | Orgrimmar 47.1 46.4 | Cazul
accept Love Hurts | Orgrimmar 47.1 46.4 | Cazul
accept Blind Cazul | Orgrimmar 47.1 46.4 | Cazul
accept Hinott's Assistance #2479 | Orgrimmar 43.0 53.7 | Shenthul
accept The Shattered Salute | Orgrimmar 43.0 53.7 | Shenthul
do The Shattered Salute | Orgrimmar 43.0 53.7
turnin The Shattered Salute | Orgrimmar 43.0 53.7 | Shenthul
accept Deep Cover | Orgrimmar 43.0 53.7 | Shenthul
accept Zando'zan | Orgrimmar 43.0 53.7 | Shenthul
turnin Zando'zan | Orgrimmar 42.7 53.0 | Zando'zan
accept Wrenix of Ratchet | Orgrimmar 42.7 53.0 | Zando'zan
turnin Blind Cazul | Orgrimmar 37.0 59.4 | Zankaja
accept News of Dogran #1509 | Orgrimmar 37.0 59.4 | Zankaja
turnin Alliance Relations #1431 | Orgrimmar 22.6 52.6 | Keldran
accept Alliance Relations #1432 | Orgrimmar 22.6 52.6 | Keldran
accept The Eastern Kingdoms | Orgrimmar 31.7 37.8 | Thrall
turnin The Eastern Kingdoms | Orgrimmar 31.7 37.8 | Thrall
accept The Missing Kor'kron | Orgrimmar 34.3 39.4 | Eitrigg
accept Service to the Horde | Orgrimmar 38.9 38.4 | Zor Lonetree
turnin Service to the Horde | Orgrimmar 38.9 38.4 | Zor Lonetree
accept Remote Contact #91735 | Orgrimmar 55.5 34.1 | Jes'rimon
accept Jes'rimon's Payment to Jediga | Orgrimmar 55.5 34.1 | Jes'rimon
accept Necklace Recovery, Take 3 | Orgrimmar 59.5 36.6 | Dran Droffers
accept Necklace Recovery, Take 2 | Orgrimmar 59.5 36.6 | Dran Droffers
accept Ripple Recovery #649 | Orgrimmar 59.5 36.6 | Dran Droffers
turnin Ripple Recovery #649 | Orgrimmar 59.6 36.9 | Malton Droffers
accept Ripple Recovery #650 | Orgrimmar 59.6 36.9 | Malton Droffers
accept March of the Silithid #4494 | Orgrimmar 56.3 46.7 | Zilzibin Drumlore
accept Calm Before the Storm #4511 | Orgrimmar 56.3 46.7 | Zilzibin Drumlore
accept Returning the Lost Satchel | Orgrimmar 52.6 49.0 | Maur Grimtotem
accept Slaying the Beast | Orgrimmar 49.5 50.6 | Neeru Fireblade
accept Return to Witch Doctor Uzer'i | Orgrimmar 49.5 50.6 | Neeru Fireblade
turnin Doras the Wind Rider Master | Orgrimmar 45.1 63.9 | Doras
accept Return to the Crossroads | Orgrimmar 45.1 63.9 | Doras
accept Assisting Arch Druid Runetotem #936 | Orgrimmar 54.1 68.4 | Innkeeper Gryshka
turnin Calm Before the Storm #4511 | Orgrimmar 49.6 69.1 | Karus
accept A Call to Arms: The Plaguelands! #5093 | Orgrimmar 37.7 75.2 | Warcaller Gorlach
accept The Ashenvale Hunt #235 | Orgrimmar 37.7 75.2 | Warcaller Gorlach
accept Horde Trauma | Orgrimmar 34.2 84.6 | Arnok
accept Shadowguard #5680 | Orgrimmar 35.6 87.8 | Ur'kyo
turnin Shadowguard #5680 | Orgrimmar 35.6 87.8 | Ur'kyo
accept Dark Sacrifice #5646 | Orgrimmar 35.6 87.8 | Ur'kyo
accept Touch of Weakness #5662 | Orgrimmar 35.6 87.8 | Ur'kyo
accept Hex of Weakness #5652 | Orgrimmar 35.6 87.8 | Ur'kyo
turnin Hex of Weakness #5652 | Orgrimmar 35.6 87.8 | Ur'kyo
turnin Remote Contact #91735 | Azshara 22.6 51.4 | Jediga
turnin Jes'rimon's Payment to Jediga | Azshara 22.6 51.4 | Jediga
turnin Call of Air #1531 | Thousand Needles 53.5 42.6 | Prate Cloudseer
turnin Alliance Relations #1432 | Desolace 52.6 54.4 | Takata Steelblade
turnin The Ashenvale Hunt #235 | Ashenvale 73.8 61.5 | Senani Thunderheart
turnin The Hunter's Path #6066 | Mulgore 46.9 59.6 | Yaw Sharpmane
turnin Returning the Lost Satchel | Thunder Bluff 70.1 29.5 | Rahauro
turnin Heeding the Call #5927 | Thunder Bluff 76.5 27.2 | Turak Runetotem
turnin Assisting Arch Druid Runetotem #936 | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
accept This Is Spinal Axe | Orgrimmar 80.8 23.7 | Ug'thok
accept Booty Bay or Bust! | Orgrimmar 80.4 23.5 | Ox
accept Joys of Omosh | Orgrimmar 79.2 22.4 | Orokk Omosh
do Joys of Omosh | Orgrimmar 79.2 22.4
turnin Joys of Omosh | Orgrimmar 79.2 22.4 | Orokk Omosh
accept Chief Engineer Scooty | Orgrimmar 75.5 25.4 | Sovik
accept You Too Good. | Orgrimmar 69.8 29.2 | Lumak
accept The Hunter's Path #6068 | Orgrimmar 68.0 17.8 | Sian'dur
accept Learning to Ride #97194 | Orgrimmar 69.4 13.1 | Kildar
do Learning to Ride #97194 | Orgrimmar 69.4 13.1
turnin Learning to Ride #97194 | Orgrimmar 69.4 12.2 | Ogunaro Wolfrunner
accept Your First Riding Wolf | Orgrimmar 69.4 12.2 | Ogunaro Wolfrunner
do Your First Riding Wolf | Orgrimmar 69.6 12.1
turnin Your First Riding Wolf | Orgrimmar 69.4 12.2 | Ogunaro Wolfrunner
do Creature of the Void #1501 | Durotar 51.6 9.8
do Beasts of Thunder Ridge | Durotar 40.5 29.0
do This Is Spinal Axe | Durotar 40.5 29.0
turnin The Hunter's Path #6068 | Durotar 51.8 43.5 | Thotar
turnin Creature of the Void #1501 | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
accept The Binding #1504 | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
do The Binding #1504 | Orgrimmar 49.4 50.0
turnin The Binding #1504 | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
accept The Binding #1513 | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
accept Summon Felsteed #3631 | Orgrimmar 48.5 45.4 | Zevrost
accept Knowledge of the Orb of Orahil #4967 | Orgrimmar 48.5 45.4 | Zevrost
accept In Search of Menara Voidrender #4737 | Orgrimmar 48.5 45.4 | Zevrost
do Hidden Enemies #5728 | Orgrimmar 52.6 49.0
do Slaying the Beast | Orgrimmar 52.6 49.0
accept To Gadgetzan You Go! | Orgrimmar 57.4 54.0 | Zamja
turnin Love Hurts | Orgrimmar 63.6 49.9 | Magar
turnin Beasts of Thunder Ridge | Orgrimmar 63.3 44.8 | Kamari
accept A Threat in Feralas | Orgrimmar 75.2 34.2 | Belgrom Rockmaul
accept The Swarm Grows #1146 | Orgrimmar 75.2 34.2 | Belgrom Rockmaul
turnin This Is Spinal Axe | Orgrimmar 80.8 23.7 | Ug'thok
turnin March of the Silithid #4494 | Tanaris 50.9 27.0 | Alchemist Pestlezugg
turnin To Gadgetzan You Go! | Tanaris 52.6 28.1 | Dirge Quikcleave
turnin The Missing Kor'kron | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
turnin You Too Good. | Dustwallow Marsh 58.6 60.1 | Nat Pagle
turnin Return to Witch Doctor Uzer'i | Feralas 74.4 43.4 | Witch Doctor Uzer'i
turnin A Threat in Feralas | Feralas 75.8 43.6 | Rok Orhan
turnin The Swarm Grows #1146 | Thousand Needles 67.6 63.9 | Moktar Krin
turnin Call of Water #1528 | The Barrens 65.8 43.8 | Islen Waterseer
turnin Wrenix of Ratchet | The Barrens 63.1 36.3 | Wrenix the Wretched
turnin Summon Felsteed #3631 | The Barrens 62.6 35.5 | Strahad Farsan
turnin Seeking Strahad #2996 | The Barrens 62.6 35.5 | Strahad Farsan
turnin Knowledge of the Orb of Orahil #4967 | The Barrens 62.5 35.4 | Menara Voidrender
turnin In Search of Menara Voidrender #4737 | The Barrens 62.5 35.4 | Menara Voidrender
turnin Journey to the Crossroads #98024 | The Barrens 51.5 30.9 | Thork
turnin News of Dogran #1509 | The Barrens 51.9 30.3 | Gazrog
turnin Return to the Crossroads | The Barrens 52.6 29.8 | Zargh
turnin Call of Fire #1522 | The Barrens 56.0 19.9 | Kranal Fiss
turnin Deep Cover | The Barrens 55.4 5.6 | Taskmaster Fizzule
turnin The Spirits of Stonetalon | The Barrens 35.3 27.9 | Seereth Stonebreak
turnin Ripple Recovery #650 | The Hinterlands 26.7 48.6 | Gilveradin Sunchaser
turnin Horde Trauma | Arathi Highlands 73.4 36.9 | Doctor Gregory Victor
turnin Necklace Recovery, Take 3 | Badlands 2.4 46.1 | Jarkal Mossmeld
turnin Necklace Recovery, Take 2 | Badlands 44.6 12.1 | Remains of a Paladin
turnin Booty Bay or Bust! | Stranglethorn Vale 28.9 75.4 | McGavan
turnin Chief Engineer Scooty | Stranglethorn Vale 27.6 77.5 | Scooty
turnin Hinott's Assistance #2479 | Hillsbrad Foothills 61.6 19.2 | Serge Hinott
turnin A Call to Arms: The Plaguelands! #5093 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
turnin Dark Sacrifice #5646 | Undercity 49.0 18.3 | Aelthalyste
turnin Touch of Weakness #5662 | Undercity 49.0 18.3 | Aelthalyste
turnin Hidden Enemies #5728 | Orgrimmar 31.7 37.8 | Thrall
accept Hidden Enemies #5729 | Orgrimmar 31.7 37.8 | Thrall
do The Binding #1513 | Orgrimmar 49.4 50.0
turnin Slaying the Beast | Orgrimmar 49.5 50.6 | Neeru Fireblade
turnin Hidden Enemies #5729 | Orgrimmar 49.5 50.6 | Neeru Fireblade
accept Hidden Enemies #5730 | Orgrimmar 49.5 50.6 | Neeru Fireblade
turnin The Binding #1513 | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
turnin Hidden Enemies #5730 | Orgrimmar 31.7 37.8 | Thrall
accept The New Frontier #1018 | Orgrimmar 37.7 75.2 | Warcaller Gorlach
turnin The New Frontier #1018 | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
accept Taking Back Silithus #8276 | Orgrimmar 47.6 65.8 | Cenarion Emissary Blackhoof
turnin Taking Back Silithus #8276 | Silithus 51.2 38.3 | Windcaller Proudhorn
accept What the Wind Carries | Orgrimmar 31.7 37.8 | Thrall
do What the Wind Carries | Orgrimmar 31.7 37.8
turnin What the Wind Carries | Orgrimmar 31.7 37.8 | Thrall
accept The Champion of the Horde | Orgrimmar 31.7 37.8 | Thrall
turnin The Champion of the Horde | Desolace 55.3 68.5 | Rexxar
accept For All To See | Orgrimmar 31.7 37.8 | Thrall
turnin For All To See | Orgrimmar 51.7 75.5 | Overlord Runthak
accept The Journey Has Just Begun #7493 | Orgrimmar 51.7 75.5 | Overlord Runthak
turnin The Journey Has Just Begun #7493 | Orgrimmar 51.7 75.5 | Overlord Runthak
accept A Supernatural Device #8923 | Orgrimmar 35.0 38.3 | Mokvar
turnin A Supernatural Device #8923 | Tanaris 52.5 27.2 | Mux Manascrambler
accept In Search of Anthion #8930 | Orgrimmar 35.0 38.3 | Mokvar
turnin In Search of Anthion #8930 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Acts of Mercy | Orgrimmar 35.7 86.9 | Zayus
turnin Acts of Mercy | Tirisfal Glades 22.1 44.7 | Danitha Morr
accept Swift as the Wind #99204 | Orgrimmar 69.4 13.1 | Kildar
do Swift as the Wind #99204 | Orgrimmar 69.4 13.1
turnin Swift as the Wind #99204 | Orgrimmar 69.4 12.2 | Ogunaro Wolfrunner
accept An Epic Ride #99215 | Orgrimmar 69.4 12.2 | Ogunaro Wolfrunner
do An Epic Ride #99215 | Orgrimmar 69.2 12.2
turnin An Epic Ride #99215 | Orgrimmar 69.4 12.2 | Ogunaro Wolfrunner
]==] },
{ name = "Ironforge 2-54 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Ironforge (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Your Package Has Arrived | Ironforge 72.3 48.5 | Misplaced Packages
accept Data Hoarders | Ironforge 67.7 44.2 | Jemma Quikswitch
accept Call of Earth #96243 | Ironforge 47.1 13.8 | Eldrun Stormbreaker
turnin Your Package Has Arrived | Ironforge 47.1 13.8 | Eldrun Stormbreaker
turnin Call of Earth #96243 | Dun Morogh 28.8 66.2 | Teo Hammerstorm
do Data Hoarders | Dun Morogh 26.0 42.0
accept Ineptitude + Chemicals = Fun #1074 | Ironforge 72.1 51.9 | Lomac Gearstrip
accept Save Techbot's Brain! | Ironforge 69.6 50.3 | Tinkmaster Overspark
accept The Day After | Ironforge 69.2 50.6 | Gnoarn
accept Speak with Shoni | Ironforge 69.2 50.6 | Gnoarn
accept Find Bingles | Ironforge 69.2 50.6 | Gnoarn
accept The Grand Betrayal | Ironforge 68.8 49.0 | High Tinker Mekkatorque
accept Data Rescue | Ironforge 69.8 48.1 | Master Mechanic Castpipe
accept Essential Artificials | Ironforge 67.9 46.1 | Klockmort Spannerspan
turnin Data Hoarders | Ironforge 67.7 44.2 | Jemma Quikswitch
accept Passing Word of a Threat #725 | Ironforge 77.5 11.8 | Historian Karnik
turnin Passing Word of a Threat #725 | Ironforge 77.3 9.7 | Advisor Belgrum
accept Passing Word of a Threat #726 | Ironforge 77.3 9.7 | Advisor Belgrum
turnin Passing Word of a Threat #726 | Ironforge 77.5 11.8 | Historian Karnik
accept A Future Task #2964 | Ironforge 77.5 11.8 | Historian Karnik
accept At Last! | Ironforge 71.5 15.7 | Curator Thorius
turnin A Future Task #2964 | Ironforge 69.9 18.6 | High Explorer Magellas
accept The Platinum Discs #2439 | Ironforge 69.9 18.6 | High Explorer Magellas
accept Reclaimers' Business in Desolace | Ironforge 70.0 21.3 | Roetten Stonehammer
accept I Know A Guy... | Ironforge 60.1 36.4 | Daryl Riknussun
turnin The Platinum Discs #2439 | Ironforge 33.9 59.2 | Dinita Stonemantle
accept An Ancient Grudge | Ironforge 27.6 47.8 | Ghostly Attendant
accept The Restless Dead | Ironforge 33.0 48.2 | Afadra Dunwall
accept Important Heirlooms | Ironforge 32.2 44.5 | Thom Filch
accept Portents of Uldum #2963 | Ironforge 69.9 18.6 | High Explorer Magellas
turnin Portents of Uldum #2963 | Ironforge 77.5 11.8 | Historian Karnik
accept Seeing What Happens #2946 | Ironforge 77.5 11.8 | Historian Karnik
accept Passing the Burden | Ironforge 77.5 11.8 | Historian Karnik
accept The Lost Dwarves | Ironforge 74.6 11.7 | Prospector Stormpike
accept Ironband Wants You! | Ironforge 74.6 11.7 | Prospector Stormpike
accept Further Mysteries | Ironforge 74.6 11.7 | Prospector Stormpike
accept Powder to Ironband | Ironforge 74.6 11.7 | Prospector Stormpike
accept Kingly Shakedown | Ironforge 52.0 14.8 | Hulfdan Blackbeard
accept Simple Subterfugin' | Ironforge 52.0 14.8 | Hulfdan Blackbeard
accept Call of Air #94789 | Ironforge 47.1 13.8 | Eldrun Stormbreaker
accept Call of Water #94494 | Ironforge 47.1 13.8 | Eldrun Stormbreaker
accept Call of Fire #94449 | Ironforge 47.1 13.8 | Eldrun Stormbreaker
accept Seeking Strahad #1798 | Ironforge 47.6 9.3 | Lago Blackwrench
accept Gakin's Summons #1717 | Ironforge 47.6 9.3 | Lago Blackwrench
accept The Slaughtered Lamb | Ironforge 47.6 9.3 | Lago Blackwrench
accept Forbidden Knowledge | Ironforge 50.8 5.6 | Gerrig Bonegrip
accept Theldurin the Lost | Ironforge 50.8 5.6 | Gerrig Bonegrip
accept Summon Felsteed #4487 | Ironforge 50.4 5.7 | Briarthorn
accept Knowledge of the Orb of Orahil #4965 | Ironforge 50.4 5.7 | Briarthorn
accept In Search of Menara Voidrender #4736 | Ironforge 50.4 5.7 | Briarthorn
accept I Got Nothin' Left! | Ironforge 48.1 6.9 | Grimnur Stonebrand
accept Restoring the Necklace #2361 | Ironforge 36.4 3.6 | Talvash del Kissel
turnin Restoring the Necklace #2361 | Ironforge 36.4 3.6 | Talvash del Kissel
turnin Passing the Burden | Ironforge 31.0 4.8 | Tymor
accept An Easy Pickup | Ironforge 31.0 4.8 | Tymor
accept High Sorcerer Andromath | Ironforge 27.2 8.3 | Bink
accept Mage-tastic Gizmonitor | Ironforge 27.2 8.3 | Bink
accept Gryth Thurden | Ironforge 51.5 26.3 | Golnir Bouldertoe
turnin Gryth Thurden | Ironforge 55.5 47.7 | Gryth Thurden
accept Return to Brock | Ironforge 55.5 47.7 | Gryth Thurden
accept Camping 101: Enchanting #96059 | Ironforge 60.3 45.4 | Thonys Pillarstone
do Camping 101: Enchanting #96059 | Ironforge 60.3 45.4
turnin Camping 101: Enchanting #96059 | Ironforge 60.3 45.4 | Thonys Pillarstone
accept Camping 101: Alchemy #96045 | Ironforge 66.3 55.7 | Vosur Brakthel
do Camping 101: Alchemy #96045 | Ironforge 66.3 55.7
turnin Camping 101: Alchemy #96045 | Ironforge 66.3 55.7 | Vosur Brakthel
accept Sara Balloo's Plea | Ironforge 63.5 67.3 | Sara Balloo
accept The Hunter's Path #6074 | Ironforge 70.9 83.6 | Olmin Burningbeard
accept Vejrek | Ironforge 70.8 90.3 | Muren Stormpike
accept Yorus Barleybrew | Ironforge 70.3 90.6 | Kelv Sternhammer
accept The Brassbolts Brothers #1179 | Ironforge 72.7 94.0 | Pilot Longbeard
turnin An Easy Pickup | Ironforge 70.9 94.6 | Xiggs Fuselighter
accept Signal for Pickup #3451 | Ironforge 70.9 94.6 | Xiggs Fuselighter
turnin Signal for Pickup #3451 | Ironforge 70.9 94.6 | Xiggs Fuselighter
accept Alliance Trauma | Ironforge 55.1 58.3 | Nissa Firestone
turnin Sara Balloo's Plea | Ironforge 39.1 56.2 | King Magni Bronzebeard
accept A King's Tribute #686 | Ironforge 39.1 56.2 | King Magni Bronzebeard
accept The Smoldering Ruins of Thaurissan #3702 | Ironforge 38.4 55.3 | Royal Historian Archesonus
do The Smoldering Ruins of Thaurissan #3702 | Ironforge 38.4 55.3
turnin The Smoldering Ruins of Thaurissan #3702 | Ironforge 38.4 55.3 | Royal Historian Archesonus
do Vejrek | Dun Morogh 27.8 58.0
turnin Simple Subterfugin' | Dun Morogh 25.2 44.4 | Onin MacHammar
do Essential Artificials | Dun Morogh 24.3 39.8
do Data Rescue | Dun Morogh 24.3 39.8
do The Grand Betrayal | Dun Morogh 24.3 39.8
do Save Techbot's Brain! | Dun Morogh 19.8 31.9
do Mage-tastic Gizmonitor | Dun Morogh 27.7 36.4
turnin The Day After | Dun Morogh 45.9 49.4 | Ozzie Togglevolt
turnin The Hunter's Path #6074 | Dun Morogh 45.8 53.0 | Grif Wildheart
turnin Call of Fire #94449 | Dun Morogh 87.9 44.8 | Bruegs Kindleborn
accept Tome of Divinity #2999 | Ironforge 23.1 6.1 | Brandur Ironhammer
accept Arcane Feedback #5677 | Ironforge 24.7 8.2 | High Priest Rohan
accept Elune's Grace #5675 | Ironforge 24.7 8.2 | High Priest Rohan
accept Chastise #5641 | Ironforge 24.7 8.2 | High Priest Rohan
turnin Chastise #5641 | Ironforge 24.7 8.2 | High Priest Rohan
accept Divine Grace #94778 | Ironforge 24.7 8.2 | High Priest Rohan
accept Desperate Prayer #5639 | Ironforge 24.7 8.2 | High Priest Rohan
accept Returning Home #5633 | Ironforge 24.7 8.2 | High Priest Rohan
turnin Mage-tastic Gizmonitor | Ironforge 27.2 8.3 | Bink
accept The Tome of Nobility #4485 | Ironforge 27.6 12.2 | Tiza Battleforge
turnin Tome of Divinity #2999 | Ironforge 27.6 12.2 | Tiza Battleforge
accept The Tome of Divinity #1647 | Ironforge 27.6 12.2 | Tiza Battleforge
accept Tome of Divinity #3681 | Ironforge 23.1 6.1 | Brandur Ironhammer
do The Restless Dead | Ironforge 27.6 47.8
do An Ancient Grudge | Ironforge 27.6 47.8
do Important Heirlooms | Ironforge 27.6 47.8
turnin An Ancient Grudge | Ironforge 27.6 47.8 | Ghostly Attendant
accept Assisting Arch Druid Staghelm #3790 | Ironforge 18.2 51.4 | Innkeeper Firebrew
turnin The Tome of Divinity #1647 | Ironforge 23.3 61.9 | John Turner
turnin A King's Tribute #686 | Ironforge 39.0 88.0 | Grand Mason Marblesten
accept A Call to Arms: The Plaguelands! #5090 | Ironforge 55.9 81.4 | Courier Hammerfall
accept The Hunter's Path #6721 | Ironforge 70.9 83.6 | Olmin Burningbeard
turnin Vejrek | Ironforge 70.8 90.3 | Muren Stormpike
accept Tormus Deepforge | Ironforge 70.8 90.3 | Muren Stormpike
turnin Save Techbot's Brain! | Ironforge 69.6 50.3 | Tinkmaster Overspark
turnin Data Rescue | Ironforge 69.8 48.1 | Master Mechanic Castpipe
turnin The Grand Betrayal | Ironforge 68.8 49.0 | High Tinker Mekkatorque
accept Ironband's Compound | Ironforge 48.6 42.5 | Tormus Deepforge
turnin Tormus Deepforge | Ironforge 48.6 42.5 | Tormus Deepforge
turnin The Restless Dead | Ironforge 33.0 48.2 | Afadra Dunwall
turnin Important Heirlooms | Ironforge 32.2 44.5 | Thom Filch
accept The Tome of Divinity #1785 | Ironforge 23.5 8.3 | Muiredon Battleforge
turnin The Tome of Divinity #1785 | Ironforge 27.6 12.2 | Tiza Battleforge
do Ironband's Compound | Dun Morogh 78.0 62.2
turnin Ironband's Compound | Ironforge 48.6 42.5 | Tormus Deepforge
accept Grey Iron Weapons | Ironforge 48.6 42.5 | Tormus Deepforge
turnin Grey Iron Weapons | Ironforge 48.6 42.5 | Tormus Deepforge
turnin A Call to Arms: The Plaguelands! #5090 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin The Lost Dwarves | Badlands 44.6 12.1 | Baelog
turnin Forbidden Knowledge | Badlands 51.2 76.8 | Theldurin the Lost
turnin Theldurin the Lost | Badlands 51.2 76.8 | Theldurin the Lost
turnin Further Mysteries | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
turnin Call of Air #94789 | Arathi Highlands 59.8 27.6 | Veyric Thunderhame
turnin Yorus Barleybrew | Redridge Mountains 21.5 44.7 | Yorus Barleybrew
turnin At Last! | Loch Modan 18.2 84.0 | Mountaineer Pebblebitty
turnin Ironband Wants You! | Loch Modan 65.9 65.6 | Prospector Ironband
turnin Find Bingles | Loch Modan 63.6 47.9 | Bingles Blastenheimer
turnin Powder to Ironband | Loch Modan 37.2 47.4 | Jern Hornhelm
turnin Return to Brock | Loch Modan 37.0 47.8 | Brock Stoneseeker
turnin Call of Water #94494 | Loch Modan 41.8 19.0 | Norric Lochthane
turnin Kingly Shakedown | Stormwind City 78.3 71.1 | Renzik "The Shiv"
turnin Speak with Shoni | Stormwind City 62.6 34.1 | Shoni the Shilent
turnin Arcane Feedback #5677 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin Divine Grace #94778 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin Desperate Prayer #5639 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin The Tome of Nobility #4485 | Stormwind City 50.5 47.5 | Duthorian Rall
turnin Tome of Divinity #3681 | Stormwind City 50.5 47.5 | Duthorian Rall
turnin High Sorcerer Andromath | Stormwind City 48.7 87.6 | High Sorcerer Andromath
turnin Gakin's Summons #1717 | Stormwind City 39.2 85.2 | Gakin the Darkbinder
turnin The Slaughtered Lamb | Stormwind City 39.2 85.2 | Gakin the Darkbinder
accept The Tome of Nobility #4486 | Ironforge 23.1 6.1 | Brandur Ironhammer
turnin The Tome of Nobility #4486 | Stormwind City 50.5 47.5 | Duthorian Rall
turnin Seeing What Happens #2946 | Tanaris 37.6 81.4 | Uldum Pedestal
turnin I Know A Guy... | Tanaris 52.6 28.1 | Dirge Quikcleave
turnin Alliance Trauma | Dustwallow Marsh 67.8 49.0 | Doctor Gustaf VanHowzen
turnin I Got Nothin' Left! | Dustwallow Marsh 58.6 60.1 | Nat Pagle
turnin Reclaimers' Business in Desolace | Desolace 66.2 9.6 | Kreldig Ungor
turnin Knowledge of the Orb of Orahil #4965 | The Barrens 62.5 35.4 | Menara Voidrender
turnin In Search of Menara Voidrender #4736 | The Barrens 62.5 35.4 | Menara Voidrender
turnin Summon Felsteed #4487 | The Barrens 62.6 35.5 | Strahad Farsan
turnin Seeking Strahad #1798 | The Barrens 62.6 35.5 | Strahad Farsan
turnin The Brassbolts Brothers #1179 | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
turnin Ineptitude + Chemicals = Fun #1074 | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
turnin The Hunter's Path #6721 | Teldrassil 56.7 59.5 | Dazalar
turnin Assisting Arch Druid Staghelm #3790 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
turnin Elune's Grace #5675 | Darnassus 39.5 81.2 | Priestess Alathea
turnin Returning Home #5633 | Darnassus 39.5 81.2 | Priestess Alathea
accept Gnome Engineering #3632 | Ironforge 68.5 43.5 | Springspindle Fizzlegear
accept Goblin Engineering #3629 | Ironforge 68.5 43.5 | Springspindle Fizzlegear
turnin Essential Artificials | Ironforge 67.9 46.1 | Klockmort Spannerspan
accept The Brassbolts Brothers #2769 | Ironforge 67.9 46.1 | Klockmort Spannerspan
turnin Gnome Engineering #3632 | Ironforge 69.6 50.3 | Tinkmaster Overspark
turnin Goblin Engineering #3629 | Tanaris 52.5 27.3 | Nixx Sprocketspring
turnin The Brassbolts Brothers #2769 | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
accept The New Frontier #1019 | Ironforge 55.9 81.4 | Courier Hammerfall
turnin The New Frontier #1019 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
accept Dwarven Justice | Ironforge 71.5 15.7 | Curator Thorius
turnin Dwarven Justice | Searing Gorge 41.1 25.6 | Dying Archaeologist
accept Taking Back Silithus #8275 | Ironforge 58.5 47.3 | Cenarion Emissary Jademoon
turnin Taking Back Silithus #8275 | Silithus 51.2 38.3 | Windcaller Proudhorn
accept To Show Due Judgment | Ironforge 24.7 8.2 | High Priest Rohan
turnin To Show Due Judgment | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept Lord Grayson Shadowbreaker #7670 | Ironforge 23.1 6.1 | Brandur Ironhammer
turnin Lord Grayson Shadowbreaker #7670 | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept A Supernatural Device #8922 | Ironforge 43.6 52.6 | Deliana
# From here on it's outside Ironforge: do these on your way out.
turnin A Supernatural Device #8922 | Tanaris 52.5 27.2 | Mux Manascrambler
]==] },
{ name = "Thunder Bluff 10-55 quests (Horde)", faction = "H", text = [==[
# Zone guide for Thunder Bluff (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Preparation for Ceremony | Thunder Bluff 37.8 59.6 | Eyahn Eagletalon
accept Traditions of the Bluff | Thunder Bluff 38.0 55.9 | Eylah Sunhorn
do Traditions of the Bluff | Thunder Bluff 43.8 45.1
accept Rites of the Earthmother #776 | Thunder Bluff 60.3 51.7 | Cairne Bloodhoof
accept Kodo Hide Bag | Thunder Bluff 44.4 44.7 | Veren Tallstrider
do Kodo Hide Bag | Thunder Bluff 43.8 45.1
turnin Kodo Hide Bag | Thunder Bluff 44.4 44.7 | Veren Tallstrider
do Preparation for Ceremony | Thunder Bluff 13.2 23.2
do Rites of the Earthmother #776 | Mulgore 51.2 24.8
turnin Traditions of the Bluff | Thunder Bluff 38.0 55.9 | Eylah Sunhorn
turnin Preparation for Ceremony | Thunder Bluff 37.8 59.6 | Eyahn Eagletalon
accept Tal the Wind Rider Master | Thunder Bluff 45.8 55.8 | Ahanu
turnin Rites of the Earthmother #776 | Thunder Bluff 60.3 51.7 | Cairne Bloodhoof
accept The Barrens Oases | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
accept Nara Wildmane | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
turnin Nara Wildmane | Thunder Bluff 75.6 31.6 | Nara Wildmane
accept A Future Task #2968 | Thunder Bluff 75.6 31.6 | Nara Wildmane
accept Forsaken Aid | Thunder Bluff 69.8 30.9 | Magatha Grimtotem
accept Return to the Marsh | Thunder Bluff 25.7 14.2 | Ursyn Ghull
accept Journey to the Marsh | Thunder Bluff 25.7 14.2 | Ursyn Ghull
accept Dark Sacrifice #5644 | Thunder Bluff 25.3 15.3 | Miles Welsh
accept Shadowguard #5642 | Thunder Bluff 25.3 15.3 | Miles Welsh
accept Touch of Weakness #5663 | Thunder Bluff 25.3 15.3 | Miles Welsh
accept Hex of Weakness #5656 | Thunder Bluff 25.3 15.3 | Miles Welsh
accept Call of Air #1532 | Thunder Bluff 25.2 20.5 | Xanis Flameweaver
accept Call of Water #1529 | Thunder Bluff 25.2 20.5 | Xanis Flameweaver
accept Speak with Un'thuwa | Thunder Bluff 25.2 21.0 | Thurston Xane
accept Call of Fire #1523 | Thunder Bluff 25.2 20.5 | Xanis Flameweaver
turnin Forsaken Aid | Thunder Bluff 22.8 20.9 | Apothecary Zamah
accept Journey to Tarren Mill | Thunder Bluff 22.8 20.9 | Apothecary Zamah
accept Cenarion Aid | Thunder Bluff 24.6 22.6 | Malakai Cross
accept Until Death Do Us Part | Thunder Bluff 27.2 24.4 | Clarice Foster
turnin A Future Task #2968 | Thunder Bluff 34.4 46.9 | Sage Truthseeker
accept The Platinum Discs #2440 | Thunder Bluff 34.4 46.9 | Sage Truthseeker
accept Stalk With The Earthmother #76156 | Thunder Bluff 39.4 65.8 | Boarton Shadetotem
accept Heeding the Call #5926 | Thunder Bluff 45.8 64.7 | Innkeeper Pala
accept Assisting Arch Druid Runetotem #3762 | Thunder Bluff 45.8 64.7 | Innkeeper Pala
accept A Troubled Spirit | Thunder Bluff 57.2 87.4 | Torm Ragetotem
accept The Islander | Thunder Bluff 57.2 87.4 | Torm Ragetotem
accept Speak with Ruga | Thunder Bluff 57.2 87.4 | Torm Ragetotem
accept Veteran Uzzek | Thunder Bluff 57.2 87.4 | Torm Ragetotem
accept The Hunter's Path #6065 | Thunder Bluff 58.5 88.3 | Kary Thunderhorn
accept Sergra Darkthorn | Thunder Bluff 61.5 80.9 | Melor Stonehoof
turnin Assisting Arch Druid Runetotem #3762 | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
accept Torwa Pathfinder | Thunder Bluff 76.5 27.2 | Turak Runetotem
accept The Great Cat Spirit #98340 | Thunder Bluff 76.5 27.2 | Turak Runetotem
accept A Lesson to Learn #27 | Thunder Bluff 76.5 27.2 | Turak Runetotem
accept Lessons Anew #6126 | Thunder Bluff 76.5 27.2 | Turak Runetotem
turnin Heeding the Call #5926 | Thunder Bluff 76.5 27.2 | Turak Runetotem
accept Moonglade #5922 | Thunder Bluff 76.5 27.2 | Turak Runetotem
accept Searching for the Lost Satchel | Thunder Bluff 70.1 29.5 | Rahauro
accept Remote Contact #91737 | Thunder Bluff 69.8 30.9 | Magatha Grimtotem
accept Magatha's Payment to Jediga | Thunder Bluff 69.8 30.9 | Magatha Grimtotem
turnin The Platinum Discs #2440 | Thunder Bluff 46.6 33.2 | Bena Winterhoof
turnin Tal the Wind Rider Master | Thunder Bluff 47.0 49.8 | Tal
accept Return to Jahan | Thunder Bluff 47.0 49.8 | Tal
accept A Call to Arms: The Plaguelands! #5095 | Thunder Bluff 44.3 58.8 | Bluff Runner Windstrider
accept The Ashenvale Hunt #742 | Thunder Bluff 44.3 58.8 | Bluff Runner Windstrider
accept The New Frontier #1000 | Thunder Bluff 44.3 58.8 | Bluff Runner Windstrider
accept Earthen Echo | Thunder Bluff 71.1 34.2 | Bashana Runetotem
turnin The New Frontier #1000 | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
accept Rabine Saturna #1123 | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
do Stalk With The Earthmother #76156 | Mulgore 59.2 46.9
turnin The Hunter's Path #6065 | Mulgore 46.9 59.6 | Yaw Sharpmane
turnin Stalk With The Earthmother #76156 | Thunder Bluff 39.4 65.8 | Boarton Shadetotem
accept Stalk With The Earthmother #76160 | Thunder Bluff 39.4 65.8 | Boarton Shadetotem
accept The Hunter's Charm | Thunder Bluff 57.3 89.8 | Holt Thunderhorn
accept The Hunter's Path #6070 | Thunder Bluff 58.5 88.3 | Kary Thunderhorn
turnin Earthen Echo | Mulgore 33.4 22.6 | Muln Earthfury
do Stalk With The Earthmother #76160 | Mulgore 37.2 23.7
turnin Torwa Pathfinder | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin Cenarion Aid | Azshara 42.4 42.6 | Ogtinc
turnin The Hunter's Charm | Azshara 42.4 42.6 | Ogtinc
turnin Remote Contact #91737 | Azshara 22.6 51.4 | Jediga
turnin Magatha's Payment to Jediga | Azshara 22.6 51.4 | Jediga
turnin Return to the Marsh | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Journey to the Marsh | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Call of Air #1532 | Thousand Needles 53.5 42.6 | Prate Cloudseer
turnin The Ashenvale Hunt #742 | Ashenvale 73.8 61.5 | Senani Thunderheart
turnin Rabine Saturna #1123 | Moonglade 51.7 45.1 | Rabine Saturna
turnin The Great Cat Spirit #98340 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin A Lesson to Learn #27 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Lessons Anew #6126 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Moonglade #5922 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Stalk With The Earthmother #76160 | Thunder Bluff 39.4 65.8 | Boarton Shadetotem
accept Portents of Uldum #2965 | Thunder Bluff 34.4 46.9 | Sage Truthseeker
turnin Portents of Uldum #2965 | Thunder Bluff 75.6 31.6 | Nara Wildmane
accept Seeing What Happens #2966 | Thunder Bluff 75.6 31.6 | Nara Wildmane
accept Moonglade #94913 | Thunder Bluff 76.5 27.2 | Turak Runetotem
turnin Seeing What Happens #2966 | Tanaris 37.6 81.4 | Uldum Pedestal
turnin Moonglade #94913 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Searching for the Lost Satchel | Orgrimmar 52.6 49.0 | Maur Grimtotem
turnin Shadowguard #5642 | Orgrimmar 35.6 87.8 | Ur'kyo
turnin Hex of Weakness #5656 | Orgrimmar 35.6 87.8 | Ur'kyo
turnin The Hunter's Path #6070 | Durotar 51.8 43.5 | Thotar
turnin Speak with Un'thuwa | Durotar 56.3 75.1 | Un'Thuwa
turnin Speak with Ruga | The Barrens 44.7 59.4 | Ruga Ragetotem
turnin The Islander | The Barrens 68.6 49.2 | Klannoc Macleod
turnin Call of Water #1529 | The Barrens 65.8 43.8 | Islen Waterseer
turnin The Barrens Oases | The Barrens 52.3 31.9 | Tonga Runetotem
turnin Sergra Darkthorn | The Barrens 52.2 31.0 | Sergra Darkthorn
turnin Return to Jahan | The Barrens 51.2 29.0 | Jahan Hawkwing
turnin Call of Fire #1523 | The Barrens 56.0 19.9 | Kranal Fiss
turnin Veteran Uzzek | The Barrens 61.4 21.1 | Uzzek
turnin A Troubled Spirit | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin Journey to Tarren Mill | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
turnin Until Death Do Us Part | Silverpine Forest 44.2 42.7 | Yuriv's Tombstone
turnin A Call to Arms: The Plaguelands! #5095 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
turnin Dark Sacrifice #5644 | Undercity 49.0 18.3 | Aelthalyste
turnin Touch of Weakness #5663 | Undercity 49.0 18.3 | Aelthalyste
accept A Worthy Endeavor | Thunder Bluff 25.4 14.6 | Alodan the Hopeful
# From here on it's outside Thunder Bluff: do these on your way out.
turnin A Worthy Endeavor | Tirisfal Glades 22.1 44.7 | Danitha Morr
]==] },
{ name = "Darnassus 9-55 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Darnassus (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Crown of the Earth #98046 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
accept Tumors | Darnassus 38.2 21.6 | Rellian Greenspyre
accept The Temple of the Moon | Darnassus 28.9 45.8 | Sister Aquinne
turnin The Temple of the Moon | Darnassus 36.6 85.9 | Priestess A'moora
accept Tears of the Moon | Darnassus 36.6 85.9 | Priestess A'moora
turnin Crown of the Earth #98046 | Darnassus 40.4 88.7 | Lariia
accept Crown of the Earth #98065 | Darnassus 40.4 88.7 | Lariia
accept Eyes of the Sentinels | Darnassus 39.6 89.5 | Sentinel Dalia Sunblade
do Tumors | Teldrassil 43.9 27.0
do Tears of the Moon | Teldrassil 41.4 25.2
turnin Tumors | Darnassus 38.2 21.6 | Rellian Greenspyre
accept Return to Denalan | Darnassus 38.2 21.6 | Rellian Greenspyre
do Eyes of the Sentinels | Darnassus 41.0 43.6
turnin Return to Denalan | Teldrassil 60.9 68.5 | Denalan
turnin Tears of the Moon | Darnassus 36.6 85.9 | Priestess A'moora
accept Sathrah's Sacrifice | Darnassus 36.6 85.9 | Priestess A'moora
do Sathrah's Sacrifice | Darnassus 39.2 85.6
turnin Sathrah's Sacrifice | Darnassus 36.6 85.9 | Priestess A'moora
turnin Eyes of the Sentinels | Darnassus 39.6 89.5 | Sentinel Dalia Sunblade
turnin Crown of the Earth #98065 | Darnassus 39.1 81.6 | Tyrande Whisperwind
accept Contingency Plan #94820 | Darnassus 39.5 81.2 | Priestess Alathea
accept Arcane Feedback #5678 | Darnassus 39.5 81.2 | Priestess Alathea
accept Elune's Grace #5672 | Darnassus 39.5 81.2 | Priestess Alathea
turnin Elune's Grace #5672 | Darnassus 39.5 81.2 | Priestess Alathea
accept Chastise #5647 | Darnassus 39.5 81.2 | Priestess Alathea
accept Desperate Prayer #5640 | Darnassus 39.5 81.2 | Priestess Alathea
accept Stars of Elune | Darnassus 39.5 81.2 | Priestess Alathea
turnin Stars of Elune | Darnassus 39.5 81.2 | Priestess Alathea
accept Klockmort's Essentials | Darnassus 59.5 45.4 | Mathiel
accept Velinde's Effects | Darnassus 61.8 39.2 | Thyn'tel Bladeweaver
accept Nessa Shadowsong | Darnassus 70.7 45.4 | Mydrannul
do Velinde's Effects | Darnassus 62.3 83.3
turnin Velinde's Effects | Darnassus 61.8 39.2 | Thyn'tel Bladeweaver
accept The Barrens Port | Darnassus 61.8 39.2 | Thyn'tel Bladeweaver
accept Vorlus Vilehoof | Darnassus 57.3 34.6 | Elanaria
accept Assisting Arch Druid Staghelm #3763 | Darnassus 67.4 15.6 | Innkeeper Saelienne
accept The Hunter's Path #6071 | Darnassus 40.4 8.6 | Jocaste
accept Grove of the Ancients | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
turnin Assisting Arch Druid Staghelm #3763 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
accept Erion's Behest | Darnassus 34.5 25.9 | Erion Shadewhisper
accept The Absent Minded Prospector #942 | Darnassus 31.2 84.5 | Chief Archaeologist Greywhisker
accept Trouble In Darkshore? | Darnassus 31.2 84.5 | Chief Archaeologist Greywhisker
accept Sisters In Duty | Darnassus 39.6 89.5 | Sentinel Dalia Sunblade
accept March of the Silithid #4493 | Darnassus 41.8 85.6 | Gracina Spiritmight
accept Calm Before the Storm #4510 | Darnassus 41.8 85.6 | Gracina Spiritmight
turnin Calm Before the Storm #4510 | Darnassus 39.4 42.4 | Idriana
accept A Call to Arms: The Plaguelands! #5091 | Darnassus 47.8 82.0 | Herald Moonstalker
accept The New Frontier #1047 | Darnassus 47.8 82.0 | Herald Moonstalker
accept Destiny Calls | Darnassus 37.0 21.9 | Syurna
accept Learning to Ride #97074 | Darnassus 38.7 15.8 | Jartsam
do Learning to Ride #97074 | Darnassus 38.7 15.8
turnin Learning to Ride #97074 | Darnassus 38.3 15.4 | Lelanai
accept Your First Feline Friend | Darnassus 38.3 15.4 | Lelanai
do Your First Feline Friend | Darnassus 38.7 15.6
turnin Your First Feline Friend | Darnassus 38.3 15.4 | Lelanai
turnin The New Frontier #1047 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
accept The New Frontier #6761 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
accept The Great Cat Spirit #98393 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
accept A Lesson to Learn #26 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
accept Lessons Anew #6121 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
accept Moonglade #5921 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
turnin The New Frontier #6761 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
accept Rabine Saturna #6762 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
accept Heeding the Call #5923 | Darnassus 34.8 7.4 | Denatharion
turnin Heeding the Call #5923 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
do Destiny Calls | Teldrassil 37.1 22.8
do Vorlus Vilehoof | Teldrassil 47.2 63.6
turnin The Hunter's Path #6071 | Teldrassil 56.7 59.5 | Dazalar
turnin Nessa Shadowsong | Teldrassil 56.3 92.4 | Nessa Shadowsong
turnin Destiny Calls | Darnassus 37.0 21.9 | Syurna
accept In Search of Thaelrid | Darnassus 55.4 25.0 | Dawnwatcher Shaedlass
turnin Vorlus Vilehoof | Darnassus 57.3 34.6 | Elanaria
turnin March of the Silithid #4493 | Tanaris 50.9 27.0 | Alchemist Pestlezugg
turnin Sisters In Duty | Azshara 11.8 78.4 | Commander Truesong
turnin The Barrens Port | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
turnin In Search of Thaelrid | Ashenvale 14.5 14.2 | Argent Guard Thaelrid
turnin Grove of the Ancients | Darkshore 43.6 76.3 | Onu
turnin Trouble In Darkshore? | Darkshore 37.4 41.8 | Archaeologist Hollee
turnin Rabine Saturna #6762 | Moonglade 51.7 45.1 | Rabine Saturna
turnin The Great Cat Spirit #98393 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin A Lesson to Learn #26 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Lessons Anew #6121 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Moonglade #5921 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin A Call to Arms: The Plaguelands! #5091 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin Contingency Plan #94820 | Dun Morogh 55.0 22.4 | High Priestess Mims
turnin Klockmort's Essentials | Ironforge 67.9 46.1 | Klockmort Spannerspan
turnin Chastise #5647 | Ironforge 24.7 8.2 | High Priest Rohan
turnin The Absent Minded Prospector #942 | Wetlands 10.8 60.4 | Archaeologist Flagongut
turnin Erion's Behest | Stormwind City 78.3 71.1 | Renzik "The Shiv"
turnin Arcane Feedback #5678 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin Desperate Prayer #5640 | Stormwind City 49.5 44.6 | High Priestess Laurena
accept Swift as the Wind #99205 | Darnassus 38.7 15.8 | Jartsam
do Swift as the Wind #99205 | Darnassus 38.7 15.8
turnin Swift as the Wind #99205 | Darnassus 38.3 15.4 | Lelanai
accept An Epic Ride #99214 | Darnassus 38.3 15.4 | Lelanai
do An Epic Ride #99214 | Darnassus 38.2 15.7
turnin An Epic Ride #99214 | Darnassus 38.3 15.4 | Lelanai
]==] },
{ name = "Undercity 8-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Undercity (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Lich's Identity | Undercity 84.1 17.4 | Bethor Iceshard
do The Lich's Identity | Tirisfal Glades 68.0 42.1
turnin The Lich's Identity | Undercity 84.1 17.4 | Bethor Iceshard
accept Return the Book | Undercity 84.1 17.4 | Bethor Iceshard
turnin Return the Book | Tirisfal Glades 68.2 41.9 | Gunther Arcanus
accept Prompt Potion Runner | Undercity 58.6 54.7 | Alessandro Luca
accept Sample for Helbrim | Undercity 50.1 68.0 | Apothecary Zinge
do Prompt Potion Runner | Undercity 46.6 74.1
turnin Prompt Potion Runner | Undercity 46.6 74.1 | Doctor Martin Felben
accept The New Plague | Undercity 46.3 71.9 | Theodore Griffs
accept Hearts of Zeal | Undercity 48.8 69.3 | Master Apothecary Faranell
accept Unending Torment #97289 | Undercity 48.8 69.3 | Master Apothecary Faranell
accept Errand for Apothecary Zinge #232 | Undercity 50.1 68.0 | Apothecary Zinge
turnin Errand for Apothecary Zinge #232 | Undercity 58.6 54.7 | Alessandro Luca
accept Errand for Apothecary Zinge #238 | Undercity 58.6 54.7 | Alessandro Luca
turnin Errand for Apothecary Zinge #238 | Undercity 50.1 68.0 | Apothecary Zinge
accept Into the Field | Undercity 50.1 68.0 | Apothecary Zinge
accept Test of Lore #1160 | Undercity 57.8 65.4 | Parqual Fintallas
accept Oran's Gratitude | Undercity 73.1 32.8 | Oran Snakewrithe
turnin Oran's Gratitude | Undercity 73.1 32.8 | Oran Snakewrithe
accept Research Access | Undercity 73.4 33.0 | Owen Thadd
turnin Research Access | Undercity 73.4 33.0 | Owen Thadd
accept Find the Shattered Hand | Undercity 83.5 69.1 | Mennet Carkad
accept Gnome Engineering #3635 | Undercity 75.3 73.1 | Graham Van Talen
accept Goblin Engineering #3526 | Undercity 75.3 73.1 | Graham Van Talen
accept The Crown of Will #495 | Undercity 57.6 93.8 | Sharlindra
accept Into The Scarlet Monastery | Undercity 56.2 92.2 | Varimathras
accept Light's Justice | Undercity 58.1 89.5 | Morbin Lightbane
accept Remote Contact #91734 | Undercity 54.8 76.3 | Andron Gant
accept Andron's Payment to Jediga | Undercity 54.8 76.3 | Andron Gant
accept A Sample of Slime... | Undercity 47.4 73.4 | Chemist Fuely
accept ... and a Batch of Ooze | Undercity 47.4 73.4 | Chemist Fuely
do A Sample of Slime... | Undercity 47.8 73.5
do ... and a Batch of Ooze | Undercity 47.7 73.6
turnin A Sample of Slime... | Undercity 47.4 73.4 | Chemist Fuely
turnin ... and a Batch of Ooze | Undercity 47.4 73.4 | Chemist Fuely
accept Seeping Corruption #3569 | Undercity 48.7 71.4 | Chemist Cuely
turnin Seeping Corruption #3569 | Undercity 49.0 70.8 | Thersa Windsong
accept Seeping Corruption #3570 | Undercity 48.7 71.4 | Chemist Cuely
turnin Seeping Corruption #3570 | Undercity 48.7 71.4 | Chemist Cuely
turnin Unending Torment #97289 | Undercity 45.9 61.7 | Unfinished Abomination
accept Unending Torment #97290 | Undercity 45.9 61.7 | Unfinished Abomination
accept Camp Mojache | Undercity 63.9 44.1 | Harbinger Balthazad
accept The New Frontier #1004 | Undercity 63.9 44.1 | Harbinger Balthazad
accept A Call to Arms: The Plaguelands! #5094 | Undercity 63.9 44.1 | Harbinger Balthazad
accept The Jeremiah Blues | Undercity 69.8 43.2 | Royal Overseer Bauhaus
turnin The Jeremiah Blues | Undercity 67.6 44.2 | Jeremiah Payson
accept Seeking Strahad #3001 | Undercity 85.1 26.0 | Carendin Halgar
accept Devourer of Souls #1472 | Undercity 85.1 26.0 | Carendin Halgar
accept Creature of the Void #1473 | Undercity 85.1 26.0 | Carendin Halgar
accept Thule Ravenclaw | Undercity 84.1 17.4 | Bethor Iceshard
turnin Devourer of Souls #1472 | Undercity 84.8 14.8 | Godrick Farsan
accept Tabetha's Task | Undercity 85.1 10.0 | Anastasia Hartwell
accept Speak with Deino | Undercity 85.1 10.0 | Anastasia Hartwell
accept Investigate the Alchemist Shop | Undercity 85.1 10.0 | Anastasia Hartwell
accept The Balnir Farmstead | Undercity 85.1 10.0 | Anastasia Hartwell
do Investigate the Alchemist Shop | Undercity 85.7 9.9
turnin Unending Torment #97290 | Undercity 48.8 69.3 | Master Apothecary Faranell
accept Unending Torment #97291 | Undercity 48.8 69.3 | Master Apothecary Faranell
accept The Champion of the Banshee Queen | Undercity 58.0 91.8 | Lady Sylvanas Windrunner
do Creature of the Void #1473 | Tirisfal Glades 51.1 67.6
do The Balnir Farmstead | Tirisfal Glades 77.6 61.8
turnin A Call to Arms: The Plaguelands! #5094 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
do Test of Lore #1160 | Tirisfal Glades 82.6 33.8
do Into The Scarlet Monastery | Tirisfal Glades 82.6 33.8
do Hearts of Zeal | Tirisfal Glades 83.9 31.3
do Light's Justice | Undercity 72.4 11.4
do The New Plague | Undercity 72.4 11.4
turnin Investigate the Alchemist Shop | Undercity 85.1 10.0 | Anastasia Hartwell
turnin The Balnir Farmstead | Undercity 85.1 10.0 | Anastasia Hartwell
accept Summon Felsteed #4489 | Undercity 86.2 15.9 | Kaal Soulreaper
accept Knowledge of the Orb of Orahil #4969 | Undercity 86.2 15.9 | Kaal Soulreaper
accept In Search of Menara Voidrender #4739 | Undercity 86.2 15.9 | Kaal Soulreaper
turnin Creature of the Void #1473 | Undercity 85.1 26.0 | Carendin Halgar
accept The Binding #1471 | Undercity 85.1 26.0 | Carendin Halgar
do The Binding #1471 | Undercity 86.6 27.0
turnin The Binding #1471 | Undercity 85.1 26.0 | Carendin Halgar
accept The Binding #65597 | Undercity 85.1 26.0 | Carendin Halgar
do The Binding #65597 | Undercity 84.5 22.6
turnin The Binding #65597 | Undercity 85.1 26.0 | Carendin Halgar
accept Assisting Arch Druid Runetotem #3784 | Undercity 67.7 37.9 | Innkeeper Norman
accept Grain of Memory | Undercity 54.7 38.8 | Abigail Sawyer
accept Notarized Claim | Undercity 54.7 38.8 | Abigail Sawyer
accept Michael Garrett | Undercity 61.5 41.8 | Gordon Wendham
do Unending Torment #97291 | Undercity 54.0 49.3
turnin Notarized Claim | Undercity 69.8 43.2 | Royal Overseer Bauhaus
accept Wood Remains | Undercity 69.8 43.2 | Royal Overseer Bauhaus
turnin Michael Garrett | Undercity 63.2 48.6 | Michael Garrett
accept Return to Podrig | Undercity 63.2 48.6 | Michael Garrett
accept Vivian Lagrave | Undercity 50.1 68.0 | Apothecary Zinge
turnin Hearts of Zeal | Undercity 48.8 69.3 | Master Apothecary Faranell
turnin Unending Torment #97291 | Undercity 48.8 69.3 | Master Apothecary Faranell
accept Unending Torment #97292 | Undercity 48.8 69.3 | Master Apothecary Faranell
turnin The New Plague | Undercity 46.3 71.9 | Theodore Griffs
do Unending Torment #97292 | Undercity 46.0 61.9
turnin Unending Torment #97292 | Undercity 48.8 69.3 | Master Apothecary Faranell
turnin Wood Remains | Undercity 54.7 38.8 | Abigail Sawyer
accept Dark Sacrifice #5679 | Undercity 49.0 18.3 | Aelthalyste
turnin Dark Sacrifice #5679 | Undercity 49.0 18.3 | Aelthalyste
accept Shadowguard #5643 | Undercity 49.0 18.3 | Aelthalyste
accept Touch of Weakness #5658 | Undercity 49.0 18.3 | Aelthalyste
turnin Touch of Weakness #5658 | Undercity 49.0 18.3 | Aelthalyste
accept Hex of Weakness #5657 | Undercity 49.0 18.3 | Aelthalyste
accept Report to Danitha | Undercity 47.5 15.0 | Garen Largo
turnin Report to Danitha | Tirisfal Glades 22.1 44.7 | Danitha Morr
turnin The Champion of the Banshee Queen | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin Vivian Lagrave | Badlands 2.9 47.8 | Shadowmage Vivian Lagrave
turnin Gnome Engineering #3635 | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin The Crown of Will #495 | Hillsbrad Foothills 62.6 20.6 | Melisara
turnin Thule Ravenclaw | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
turnin Return to Podrig | Silverpine Forest 43.4 41.7 | Deathguard Podrig
turnin Grain of Memory | Mount Hyjal 33.3 41.0 | Old Wardrobe
turnin Camp Mojache | Feralas 76.2 43.8 | Talo Thornhoof
turnin Remote Contact #91734 | Azshara 22.6 51.4 | Jediga
turnin Andron's Payment to Jediga | Azshara 22.6 51.4 | Jediga
turnin The New Frontier #1004 | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
turnin Assisting Arch Druid Runetotem #3784 | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
turnin Tabetha's Task | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Goblin Engineering #3526 | Tanaris 52.5 27.3 | Nixx Sprocketspring
turnin Into the Field | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
turnin Summon Felsteed #4489 | The Barrens 62.6 35.5 | Strahad Farsan
turnin Seeking Strahad #3001 | The Barrens 62.6 35.5 | Strahad Farsan
turnin Knowledge of the Orb of Orahil #4969 | The Barrens 62.5 35.4 | Menara Voidrender
turnin In Search of Menara Voidrender #4739 | The Barrens 62.5 35.4 | Menara Voidrender
turnin Sample for Helbrim | The Barrens 51.4 30.2 | Apothecary Helbrim
turnin Find the Shattered Hand | Orgrimmar 43.0 53.7 | Shenthul
turnin Speak with Deino | Orgrimmar 38.4 86.1 | Deino
turnin Shadowguard #5643 | Orgrimmar 35.6 87.8 | Ur'kyo
turnin Hex of Weakness #5657 | Orgrimmar 35.6 87.8 | Ur'kyo
turnin Into The Scarlet Monastery | Undercity 56.2 92.2 | Varimathras
turnin Light's Justice | Undercity 58.1 89.5 | Morbin Lightbane
turnin Test of Lore #1160 | Undercity 57.8 65.4 | Parqual Fintallas
accept Test of Lore #6628 | Undercity 57.8 65.4 | Parqual Fintallas
do Test of Lore #6628 | Undercity 57.8 65.4
turnin Test of Lore #6628 | Undercity 57.8 65.4 | Parqual Fintallas
accept Final Passage | Undercity 57.8 65.4 | Parqual Fintallas
# From here on it's outside Undercity: do these on your way out.
turnin Final Passage | Thousand Needles 54.0 41.5 | Dorn Plainstalker
]==] },
{ name = "Mount Hyjal 56-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Mount Hyjal (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Disturbed Grave | Mount Hyjal 22.5 48.6 | Unmarked Grave
do Disturbed Grave | Mount Hyjal 23.1 50.5
accept Anywhere But Here | Mount Hyjal 20.4 59.3 | Veteran of the Third War
accept One Person's Trash | Mount Hyjal 19.4 62.7 | Loose Cog
accept Eyes of the Watchers | Mount Hyjal 18.8 62.0 | Eluneth
turnin Disturbed Grave | Mount Hyjal 15.7 54.7 | Sefira Everbright
accept Ewe Wandered Off | Mount Hyjal 15.9 52.7 | Mirt
accept Blight No More #92449 | Mount Hyjal 15.7 54.7 | Sefira Everbright
do Ewe Wandered Off | Mount Hyjal 13.9 54.8
accept Feathers in Flight #95027 | Mount Hyjal 15.6 50.0 | Hnaz Blunderflame
do Blight No More #92449 | Mount Hyjal 22.1 50.7
accept Kits and Cats | Mount Hyjal 31.3 50.3 | Shalla'kal
accept Sacred Refreshment | Mount Hyjal 32.9 54.4 | Galvinquam Leafsyre
accept Barkskin Breakout | Mount Hyjal 31.5 58.6 | Barkskin Matriarch
do Barkskin Breakout | Mount Hyjal 30.2 56.8
do Kits and Cats | Mount Hyjal 26.5 61.7
accept Area Denial Skunks | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
do Area Denial Skunks | Mount Hyjal 42.6 35.4
turnin Area Denial Skunks | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
accept Fox Hole | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
do Fox Hole | Mount Hyjal 43.3 36.7
turnin Fox Hole | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
accept Resupply | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
do Sacred Refreshment | Mount Hyjal 41.5 45.0
do Resupply | Mount Hyjal 36.2 42.0
turnin Kits and Cats | Mount Hyjal 31.3 50.3 | Shalla'kal
accept Past Wing and Claw | Mount Hyjal 42.1 52.1 | Lisbael Highfeather
accept Fetid Corruption | Mount Hyjal 48.6 56.3 | Corrupted Growth
do Fetid Corruption | Mount Hyjal 48.6 56.3
turnin Past Wing and Claw | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
turnin Fetid Corruption | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
accept Highfeather Helper | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
accept Tarnished Treasures | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
accept Spear of the Skylord | Mount Hyjal 54.3 64.0 | Skylord Omnuron
do Highfeather Helper | Mount Hyjal 53.8 62.2
do Tarnished Treasures | Mount Hyjal 52.5 59.8
do Spear of the Skylord | Mount Hyjal 52.6 57.8
turnin Highfeather Helper | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
turnin Tarnished Treasures | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
turnin Spear of the Skylord | Mount Hyjal 54.3 64.0 | Skylord Omnuron
accept Kindling, Kinda | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
accept Premiere Parts | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
do Kindling, Kinda | Mount Hyjal 61.1 66.5
turnin Kindling, Kinda | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
accept Rubble Rummage | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
do Rubble Rummage | Mount Hyjal 52.0 47.6
accept Maerion's Misery | Mount Hyjal 63.3 25.8 | Maerion Thaelemaches
do Maerion's Misery | Mount Hyjal 62.8 31.1
turnin Maerion's Misery | Mount Hyjal 63.3 25.8 | Maerion Thaelemaches
accept Blind Vengeance | Mount Hyjal 63.3 25.8 | Maerion Thaelemaches
accept Cleansing Winds | Mount Hyjal 68.3 46.7 | Marn Euhorn
accept Twisted Tools | Mount Hyjal 68.9 47.3 | Toron Rockhoof
do Cleansing Winds | Mount Hyjal 69.8 48.2
turnin Cleansing Winds | Mount Hyjal 68.3 46.7 | Marn Euhorn
accept Arch Absolution | Mount Hyjal 68.3 46.7 | Marn Euhorn
accept Rootwork | Mount Hyjal 68.3 46.7 | Marn Euhorn
accept Cult Closure | Mount Hyjal 69.0 50.0 | Thisalee Crow
do Cult Closure | Mount Hyjal 72.8 42.8
do Twisted Tools | Mount Hyjal 73.6 40.9
do Rootwork | Mount Hyjal 74.1 36.3
do Arch Absolution | Mount Hyjal 70.6 40.4
turnin Arch Absolution | Mount Hyjal 68.3 46.7 | Marn Euhorn
turnin Twisted Tools | Mount Hyjal 68.9 47.3 | Toron Rockhoof
turnin Rootwork | Mount Hyjal 68.3 46.7 | Marn Euhorn
turnin Cult Closure | Mount Hyjal 69.0 50.0 | Thisalee Crow
accept A Thorn in the Paw | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Memory Mist | Mount Hyjal 69.0 50.0 | Thisalee Crow
do Memory Mist | Mount Hyjal 72.3 43.7
do A Thorn in the Paw | Mount Hyjal 73.1 44.5
accept Blackthorne Blackout | Mount Hyjal 70.7 51.2 | Rhylin Stonethorn
accept Mending Communications | Mount Hyjal 70.9 51.6 | Sebelia
accept Leaves to Ligatures | Mount Hyjal 54.0 84.4 | Hyacinth
accept Rub Some Dirt In It | Mount Hyjal 54.0 84.4 | Hyacinth
do Rub Some Dirt In It | Mount Hyjal 52.0 85.9
turnin Rub Some Dirt In It | Mount Hyjal 54.0 84.4 | Hyacinth
accept Celastrus the Bitter | Mount Hyjal 54.8 84.6 | Thylaen
do Leaves to Ligatures | Mount Hyjal 56.2 82.3
turnin Leaves to Ligatures | Mount Hyjal 54.0 84.4 | Hyacinth
accept Bark Bite | Mount Hyjal 54.0 84.4 | Hyacinth
do Bark Bite | Mount Hyjal 53.3 84.3
turnin Bark Bite | Mount Hyjal 53.3 84.3 | Fraxinus
accept The Dying Ancients | Mount Hyjal 53.3 84.3 | Fraxinus
accept Fine Feathered Friend | Mount Hyjal 53.3 84.3 | Fraxinus
turnin Fine Feathered Friend | Mount Hyjal 48.3 85.7 | Curious Crow
accept A Curious Question | Mount Hyjal 48.3 85.7 | Curious Crow
accept Notation, Notation, Notation | Mount Hyjal 48.3 85.7 | Curious Crow
do Notation, Notation, Notation | Mount Hyjal 48.0 78.0
turnin A Curious Question | Mount Hyjal 48.6 73.5 | Felflick
accept Taste of Ash | Mount Hyjal 48.6 73.5 | Felflick
do Taste of Ash | Mount Hyjal 49.7 74.3
turnin Taste of Ash | Mount Hyjal 48.6 73.5 | Felflick
accept Crystalline Collection | Mount Hyjal 48.6 73.5 | Felflick
do Crystalline Collection | Mount Hyjal 47.7 75.5
turnin Notation, Notation, Notation | Mount Hyjal 48.3 85.7 | Curious Crow
accept A Prolific Source | Mount Hyjal 48.3 85.7 | Curious Crow
accept Prickly Pinecones | Mount Hyjal 48.3 85.7 | Curious Crow
do A Prolific Source | Mount Hyjal 46.3 84.0
do Prickly Pinecones | Mount Hyjal 47.9 87.8
turnin A Prolific Source | Mount Hyjal 48.3 85.7 | Curious Crow
turnin Prickly Pinecones | Mount Hyjal 48.3 85.7 | Curious Crow
accept The Experimental Method | Mount Hyjal 48.3 85.7 | Curious Crow
turnin The Experimental Method | Mount Hyjal 48.3 85.7 | Curious Crow
accept The Western Post #91881 | Mount Hyjal 48.3 85.7 | Curious Crow
turnin Crystalline Collection | Mount Hyjal 48.6 73.5 | Felflick
accept A Revenge So Sweet | Mount Hyjal 48.6 73.5 | Felflick
accept The Hydra's Head | Mount Hyjal 48.6 73.5 | Felflick
do A Revenge So Sweet | Mount Hyjal 49.2 70.6
do The Hydra's Head | Mount Hyjal 48.5 68.8
turnin A Revenge So Sweet | Mount Hyjal 48.6 73.5 | Felflick
turnin The Hydra's Head | Mount Hyjal 48.6 73.5 | Felflick
accept A Fitting End | Mount Hyjal 48.6 73.5 | Felflick
do A Fitting End | Mount Hyjal 40.8 80.2
turnin A Fitting End | Mount Hyjal 40.8 80.2 | Bone Pile
accept Amalgamated Marrow | Mount Hyjal 40.8 80.2 | Bone Pile
do Amalgamated Marrow | Mount Hyjal 40.1 77.6
accept The Dying God | Mount Hyjal 36.7 78.3 | Velician
do Feathers in Flight #95027 | Mount Hyjal 33.9 80.0
turnin Barkskin Breakout | Mount Hyjal 31.5 58.6 | Barkskin Matriarch
accept Open Season | Mount Hyjal 31.5 58.6 | Barkskin Matriarch
turnin Sacred Refreshment | Mount Hyjal 32.9 54.4 | Galvinquam Leafsyre
accept Trail Assist | Mount Hyjal 32.9 54.4 | Galvinquam Leafsyre
accept Ends Meet | Mount Hyjal 27.5 50.9 | Veteran of the Third War
do Ends Meet | Mount Hyjal 27.5 51.0
turnin Ends Meet | Mount Hyjal 27.5 50.9 | Veteran of the Third War
accept Soldier's Solace | Mount Hyjal 27.5 50.9 | Veteran of the Third War
do Soldier's Solace | Mount Hyjal 28.8 52.4
turnin Soldier's Solace | Mount Hyjal 29.0 52.8 | Battle Cache
do Eyes of the Watchers | Mount Hyjal 22.2 55.9
turnin Ewe Wandered Off | Mount Hyjal 15.9 52.7 | Mirt
turnin Blight No More #92449 | Mount Hyjal 15.7 54.7 | Sefira Everbright
turnin The Western Post #91881 | Mount Hyjal 15.7 54.7 | Sefira Everbright
accept More Work? | Mount Hyjal 15.7 54.7 | Sefira Everbright
accept Final Death #92591 | Mount Hyjal 15.7 54.7 | Sefira Everbright
turnin Eyes of the Watchers | Mount Hyjal 18.8 62.0 | Eluneth
turnin Open Season | Mount Hyjal 20.6 71.7 | Brerufa
accept Balance Through Strength | Mount Hyjal 20.6 71.7 | Brerufa
do Balance Through Strength | Mount Hyjal 24.3 71.8
accept Branch Out | Mount Hyjal 25.3 75.9 | Fenwick Togglespring
do Branch Out | Mount Hyjal 24.5 77.5
turnin Branch Out | Mount Hyjal 25.3 75.9 | Fenwick Togglespring
accept Tree Free | Mount Hyjal 25.3 75.9 | Fenwick Togglespring
do Tree Free | Mount Hyjal 25.3 76.3
turnin Tree Free | Mount Hyjal 25.3 75.9 | Fenwick Togglespring
accept Supply Drop | Mount Hyjal 25.3 75.9 | Fenwick Togglespring
turnin Supply Drop | Mount Hyjal 25.5 74.6 | Personal Survival Pack
accept Contents Under Pressure | Mount Hyjal 25.5 74.6 | Personal Survival Pack
do Contents Under Pressure | Mount Hyjal 25.7 74.1
turnin Contents Under Pressure | Mount Hyjal 25.5 74.6 | Personal Survival Pack
accept Burrow Beetles | Mount Hyjal 21.1 78.5 | Dala Fairmaw
accept Wicked Wisdom | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
do Burrow Beetles | Mount Hyjal 21.1 78.9
turnin Balance Through Strength | Mount Hyjal 20.6 71.7 | Brerufa
accept Of Friend and Fur | Mount Hyjal 20.6 71.7 | Brerufa
do Wicked Wisdom | Mount Hyjal 19.5 68.4
turnin Burrow Beetles | Mount Hyjal 21.1 78.5 | Dala Fairmaw
accept Water of Hyjal #95273 | Mount Hyjal 20.2 78.0 | Fennar Mossmane
accept Herbs of the Hollow | Mount Hyjal 20.2 78.0 | Fennar Mossmane
turnin Herbs of the Hollow | Mount Hyjal 20.2 78.0 | Fennar Mossmane
accept Deeproar Down | Mount Hyjal 21.8 79.0 | Elder Mistpaw
accept Mystic Mix | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
turnin Mystic Mix | Mount Hyjal 21.8 79.0 | Elder Mistpaw
accept Shatter the Stonewatchers | Mount Hyjal 21.8 79.0 | Elder Mistpaw
turnin Of Friend and Fur | Mount Hyjal 21.1 80.2 | Osi Mistpaw
turnin Wicked Wisdom | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
accept Barkskin Beginnings | Mount Hyjal 21.8 79.0 | Elder Mistpaw
accept Sweetpaw Jam | Mount Hyjal 21.1 80.2 | Osi Mistpaw
turnin Barkskin Beginnings | Mount Hyjal 21.8 79.0 | Elder Mistpaw
do Sweetpaw Jam | Mount Hyjal 24.5 77.8
turnin Sweetpaw Jam | Mount Hyjal 21.1 80.2 | Osi Mistpaw
accept Meet the Elders | Mount Hyjal 21.1 80.2 | Osi Mistpaw
do Meet the Elders | Mount Hyjal 21.8 79.4
turnin Meet the Elders | Mount Hyjal 21.8 79.0 | Elder Mistpaw
accept Barkbound Blessings | Mount Hyjal 20.8 79.8 | Suma Mossmane
accept Deal Dread to Deadwood | Mount Hyjal 21.8 79.0 | Elder Mistpaw
do Barkbound Blessings | Mount Hyjal 24.8 78.0
do Deal Dread to Deadwood | Mount Hyjal 25.6 74.0
turnin Barkbound Blessings | Mount Hyjal 20.8 79.8 | Suma Mossmane
turnin Deal Dread to Deadwood | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
accept Windswept Wards | Mount Hyjal 18.5 78.6 | Thobon Sapclaw
do Shatter the Stonewatchers | Mount Hyjal 27.0 61.7
do Deeproar Down | Mount Hyjal 26.6 59.2
do Final Death #92591 | Mount Hyjal 24.3 54.7
do More Work? | Mount Hyjal 15.4 52.0
turnin Feathers in Flight #95027 | Mount Hyjal 15.6 50.0 | Hnaz Blunderflame
turnin More Work? | Mount Hyjal 15.6 52.1 | Daythor Brellan
accept More of the Same | Mount Hyjal 15.6 52.1 | Daythor Brellan
turnin Final Death #92591 | Mount Hyjal 15.7 54.7 | Sefira Everbright
accept To the Summit of Eternity #91688 | Mount Hyjal 15.7 54.7 | Sefira Everbright
turnin More of the Same | Mount Hyjal 15.7 54.7 | Sefira Everbright
accept Belle's Ring #94832 | Mount Hyjal 15.7 54.7 | Sefira Everbright
turnin Belle's Ring #94832 | Mount Hyjal 15.6 52.1 | Daythor Brellan
accept Belle's Ring #96077 | Mount Hyjal 15.6 52.1 | Daythor Brellan
accept CLUCK! CLUCK! | Mount Hyjal 14.4 47.1 | Wild Chicken
do CLUCK! CLUCK! | Mount Hyjal 13.5 44.3
turnin Anywhere But Here | Mount Hyjal 8.7 46.4 | Embroidered Scabbard
accept Battle Recall | Mount Hyjal 8.7 46.4 | Embroidered Scabbard
do Battle Recall | Mount Hyjal 9.1 46.7
turnin Battle Recall | Mount Hyjal 8.8 46.5 | Veteran of the Third War
accept Lifted by Legacy | Mount Hyjal 8.8 46.5 | Veteran of the Third War
turnin CLUCK! CLUCK! | Mount Hyjal 14.4 47.1 | Wild Chicken
turnin Resupply | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
accept Avalanche of Corruption | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
accept Siphoned Ephemeral Essence | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
accept Stemming the Demon Tide | Mount Hyjal 43.7 31.9 | Witherbeard
do Stemming the Demon Tide | Mount Hyjal 47.6 32.7
do Siphoned Ephemeral Essence | Mount Hyjal 49.4 35.8
do Avalanche of Corruption | Mount Hyjal 53.7 33.5
accept Blademaster's Bonfires | Mount Hyjal 49.3 32.6 | Yashiro
turnin Blademaster's Bonfires | Mount Hyjal 49.3 32.6 | Yashiro
accept Yashiro's Windwalk | Mount Hyjal 49.3 32.6 | Yashiro
turnin Stemming the Demon Tide | Mount Hyjal 43.7 31.9 | Witherbeard
turnin Siphoned Ephemeral Essence | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
accept Drawing Down the Malevolent | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
turnin Avalanche of Corruption | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
accept Gathering Storm | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
do Blind Vengeance | Mount Hyjal 53.3 33.4
do Yashiro's Windwalk | Mount Hyjal 59.5 35.3
turnin Blind Vengeance | Mount Hyjal 63.3 25.8 | Maerion Thaelemaches
do Gathering Storm | Mount Hyjal 84.0 33.6
accept Venom Maws | Mount Hyjal 79.8 70.7 | Quintus Wainworth
turnin One Person's Trash | Mount Hyjal 73.3 81.9 | Ketharas
turnin Venom Maws | Mount Hyjal 73.3 81.9 | Ketharas
accept Hope for Hatchlings | Mount Hyjal 73.3 81.9 | Ketharas
accept Seeds for a New Season | Mount Hyjal 73.3 81.9 | Ketharas
accept Woods Workshop | Mount Hyjal 73.3 81.9 | Ketharas
accept Taking to New Heights | Mount Hyjal 73.3 81.9 | Ketharas
accept The Capricious Corvid | Mount Hyjal 73.3 81.9 | Ketharas
do Hope for Hatchlings | Mount Hyjal 72.5 82.4
do Seeds for a New Season | Mount Hyjal 73.5 80.5
turnin Hope for Hatchlings | Mount Hyjal 73.3 81.9 | Ketharas
turnin Seeds for a New Season | Mount Hyjal 73.3 81.9 | Ketharas
accept The Bounty of Nature | Mount Hyjal 73.3 81.9 | Ketharas
accept Violence Into Verdure | Mount Hyjal 73.3 81.9 | Ketharas
turnin Violence Into Verdure | Mount Hyjal 73.3 81.9 | Ketharas
do The Bounty of Nature | Mount Hyjal 74.4 76.4
turnin The Bounty of Nature | Mount Hyjal 73.3 81.9 | Ketharas
accept Rites of Respect | Mount Hyjal 73.3 81.9 | Ketharas
do Rites of Respect | Mount Hyjal 66.6 84.1
do Celastrus the Bitter | Mount Hyjal 63.2 79.5
do The Dying Ancients | Mount Hyjal 60.2 79.1
turnin Taking to New Heights | Mount Hyjal 54.3 64.0 | Skylord Omnuron
accept A Bit of the Sky | Mount Hyjal 54.3 64.0 | Skylord Omnuron
do A Bit of the Sky | Mount Hyjal 47.7 59.4
turnin Rites of Respect | Mount Hyjal 73.3 81.9 | Ketharas
accept Ancient Allies | Mount Hyjal 73.3 81.9 | Ketharas
turnin A Bit of the Sky | Mount Hyjal 73.3 81.9 | Ketharas
turnin Celastrus the Bitter | Mount Hyjal 54.8 84.6 | Thylaen
turnin The Dying Ancients | Mount Hyjal 53.3 84.3 | Fraxinus
turnin Ancient Allies | Mount Hyjal 53.3 84.3 | Fraxinus
turnin The Dying God | Mount Hyjal 48.3 85.7 | Curious Crow
turnin The Capricious Corvid | Mount Hyjal 48.3 85.7 | Curious Crow
accept An Oldstone But An Old Friend | Mount Hyjal 48.3 85.7 | Curious Crow
accept Heading Up the Mountain | Mount Hyjal 48.3 85.7 | Curious Crow
turnin Amalgamated Marrow | Mount Hyjal 48.6 73.5 | Felflick
accept A Revenge Now Bitter | Mount Hyjal 48.6 73.5 | Felflick
do A Revenge Now Bitter | Mount Hyjal 48.6 73.5
do Windswept Wards | Mount Hyjal 46.9 60.3
turnin Heading Up the Mountain | Mount Hyjal 41.2 45.2 | Jereman
accept Violent Venison | Mount Hyjal 41.2 45.2 | Jereman
accept The Balance of Life and Death | Mount Hyjal 41.2 45.2 | Jereman
accept A Clever Creature | Mount Hyjal 41.2 45.2 | Jereman
turnin Gathering Storm | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
accept A Shaw Deal | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
turnin Violent Venison | Mount Hyjal 28.7 43.0 | Kala'th
accept Prey and Predator | Mount Hyjal 28.7 43.0 | Kala'th
do Prey and Predator | Mount Hyjal 28.6 44.9
turnin Prey and Predator | Mount Hyjal 28.7 43.0 | Kala'th
turnin The Balance of Life and Death | Mount Hyjal 27.1 50.0 | Marrosis
accept Bone Sweet Bone | Mount Hyjal 27.1 50.0 | Marrosis
accept Stolen Life | Mount Hyjal 27.1 50.0 | Marrosis
do Stolen Life | Mount Hyjal 28.0 50.3
do Bone Sweet Bone | Mount Hyjal 26.3 52.2
turnin Bone Sweet Bone | Mount Hyjal 27.1 50.0 | Marrosis
do Water of Hyjal #95273 | Mount Hyjal 32.1 60.8
turnin Windswept Wards | Mount Hyjal 18.5 78.6 | Thobon Sapclaw
turnin Water of Hyjal #95273 | Mount Hyjal 20.2 78.0 | Fennar Mossmane
turnin Shatter the Stonewatchers | Mount Hyjal 21.8 79.0 | Elder Mistpaw
turnin Deeproar Down | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
turnin A Revenge Now Bitter | Mount Hyjal 48.3 85.7 | Curious Crow
turnin A Clever Creature | Mount Hyjal 60.0 49.4 | Renalard
accept Ashes of the Legion Ascent | Mount Hyjal 60.0 49.4 | Renalard
accept To Outfox a Demon | Mount Hyjal 60.0 49.4 | Renalard
do To Outfox a Demon | Mount Hyjal 56.1 43.5
do Ashes of the Legion Ascent | Mount Hyjal 49.2 34.2
do Drawing Down the Malevolent | Mount Hyjal 50.1 39.3
turnin Yashiro's Windwalk | Mount Hyjal 49.3 32.6 | Yashiro
turnin Drawing Down the Malevolent | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
accept As the Crow Flies | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
turnin To Outfox a Demon | Mount Hyjal 60.0 49.4 | Renalard
turnin Rubble Rummage | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
accept Siegecraft | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
turnin Siegecraft | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
accept Drum Up Trouble | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
turnin Woods Workshop | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
do Drum Up Trouble | Mount Hyjal 60.3 62.1
turnin Drum Up Trouble | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
turnin An Oldstone But An Old Friend | Mount Hyjal 73.3 81.9 | Ketharas
accept Aid from Moonglade | Mount Hyjal 73.3 81.9 | Ketharas
turnin Stolen Life | Mount Hyjal 73.3 81.9 | Ketharas
turnin Ashes of the Legion Ascent | Mount Hyjal 73.3 81.9 | Ketharas
accept The Staff of the Mountain | Mount Hyjal 73.3 81.9 | Ketharas
turnin The Staff of the Mountain | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Paying Back the Pact | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin Paying Back the Pact | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Ve'han's Fall | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin As the Crow Flies | Mount Hyjal 69.0 50.0 | Thisalee Crow
turnin Memory Mist | Mount Hyjal 69.0 50.0 | Thisalee Crow
turnin A Thorn in the Paw | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept A Thorny Solution | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Summit Sentries | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin A Thorny Solution | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin Summit Sentries | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin To the Summit of Eternity #91688 | Mount Hyjal 69.0 50.0 | Thisalee Crow
turnin Trail Assist | Mount Hyjal 68.3 46.7 | Marn Euhorn
accept Bait the Beast | Mount Hyjal 68.6 44.1 | Fayran Elthas
do Bait the Beast | Mount Hyjal 69.2 22.9
do Ve'han's Fall | Mount Hyjal 76.0 34.0
accept Challenger of the Gods | Mount Hyjal 76.9 35.4 | Bookshelf
do Blackthorne Blackout | Mount Hyjal 73.2 41.9
turnin Bait the Beast | Mount Hyjal 68.6 44.1 | Fayran Elthas
accept Power Wash | Mount Hyjal 68.3 46.7 | Marn Euhorn
do Power Wash | Mount Hyjal 74.2 39.0
turnin Power Wash | Mount Hyjal 68.3 46.7 | Marn Euhorn
accept Dust to Dust | Mount Hyjal 71.1 51.2 | Aisarra Nightmeadow
turnin Dust to Dust | Mount Hyjal 71.1 51.2 | Aisarra Nightmeadow
accept Choice Ammunition | Mount Hyjal 71.1 51.2 | Aisarra Nightmeadow
turnin Choice Ammunition | Mount Hyjal 71.1 51.2 | Aisarra Nightmeadow
accept A Useful Concoction | Mount Hyjal 71.1 51.2 | Aisarra Nightmeadow
turnin A Useful Concoction | Mount Hyjal 71.1 51.2 | Aisarra Nightmeadow
accept Friendly Advice | Mount Hyjal 71.1 51.2 | Aisarra Nightmeadow
turnin Friendly Advice | Mount Hyjal 71.1 51.2 | Aisarra Nightmeadow
accept Skill Issue | Mount Hyjal 70.7 51.2 | Rhylin Stonethorn
turnin Skill Issue | Mount Hyjal 71.1 51.2 | Aisarra Nightmeadow
turnin Blackthorne Blackout | Mount Hyjal 70.7 51.2 | Rhylin Stonethorn
turnin Challenger of the Gods | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin Ve'han's Fall | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Return to Jereman | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Work Well Done | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin Work Well Done | Mount Hyjal 73.3 81.9 | Ketharas
turnin Return to Jereman | Mount Hyjal 41.2 45.2 | Jereman
# From here on it's outside Mount Hyjal: do these on your way out.
do Lifted by Legacy | Thousand Needles 31.9 24.1
turnin Lifted by Legacy | Thousand Needles 31.9 24.0 | Carving
turnin Premiere Parts | Winterspring 61.3 36.9 | Nami
turnin Mending Communications | Winterspring 61.4 38.8 | Innkeeper Vizzie
turnin Aid from Moonglade | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Belle's Ring #96077 | Elwynn Forest 43.4 65.6 | Michelle Belle
turnin A Shaw Deal | Stormwind City 78.3 70.7 | Master Mathias Shaw
]==] },
{ name = "Mount Hyjal 56-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Mount Hyjal (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept One Person's Trash | Mount Hyjal 19.4 62.7 | Loose Cog
accept Eyes of the Watchers | Mount Hyjal 18.8 62.0 | Eluneth
accept Anywhere But Here | Mount Hyjal 20.4 59.3 | Veteran of the Third War
accept Feathers in Flight #92609 | Mount Hyjal 13.8 54.8 | Zet'gan
accept Blight No More #95026 | Mount Hyjal 13.8 54.8 | Zet'gan
accept Herbs for the Bruised and Weary | Mount Hyjal 12.9 52.8 | Ortak Lomgok
accept Flags of Our Forebears | Mount Hyjal 13.8 53.1 | Kal'tinzan
do Blight No More #95026 | Mount Hyjal 22.1 50.7
do Herbs for the Bruised and Weary | Mount Hyjal 29.4 43.8
accept Kits and Cats | Mount Hyjal 31.3 50.3 | Shalla'kal
accept Sacred Refreshment | Mount Hyjal 32.9 54.4 | Galvinquam Leafsyre
accept Barkskin Breakout | Mount Hyjal 31.5 58.6 | Barkskin Matriarch
do Barkskin Breakout | Mount Hyjal 30.2 56.8
do Kits and Cats | Mount Hyjal 26.5 61.7
accept Siphoned Ephemeral Essence | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
accept Stemming the Demon Tide | Mount Hyjal 43.7 31.9 | Witherbeard
do Stemming the Demon Tide | Mount Hyjal 47.6 32.7
do Flags of Our Forebears | Mount Hyjal 47.6 32.7
do Siphoned Ephemeral Essence | Mount Hyjal 49.4 35.8
turnin Stemming the Demon Tide | Mount Hyjal 43.7 31.9 | Witherbeard
turnin Siphoned Ephemeral Essence | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
do Sacred Refreshment | Mount Hyjal 41.5 45.0
do Feathers in Flight #92609 | Mount Hyjal 35.7 67.7
accept The Dying God | Mount Hyjal 36.7 78.3 | Velician
turnin The Dying God | Mount Hyjal 48.3 85.7 | Curious Crow
accept A Curious Question | Mount Hyjal 48.3 85.7 | Curious Crow
accept Notation, Notation, Notation | Mount Hyjal 48.3 85.7 | Curious Crow
accept An Oldstone But An Old Friend | Mount Hyjal 48.3 85.7 | Curious Crow
do Notation, Notation, Notation | Mount Hyjal 48.0 78.0
turnin A Curious Question | Mount Hyjal 48.6 73.5 | Felflick
accept Taste of Ash | Mount Hyjal 48.6 73.5 | Felflick
do Taste of Ash | Mount Hyjal 49.7 74.3
turnin Taste of Ash | Mount Hyjal 48.6 73.5 | Felflick
accept Crystalline Collection | Mount Hyjal 48.6 73.5 | Felflick
do Crystalline Collection | Mount Hyjal 47.7 75.5
turnin Notation, Notation, Notation | Mount Hyjal 48.3 85.7 | Curious Crow
accept A Prolific Source | Mount Hyjal 48.3 85.7 | Curious Crow
accept Prickly Pinecones | Mount Hyjal 48.3 85.7 | Curious Crow
do Prickly Pinecones | Mount Hyjal 47.9 87.8
do A Prolific Source | Mount Hyjal 46.3 84.0
accept Leaves to Ligatures | Mount Hyjal 54.0 84.4 | Hyacinth
accept Celastrus the Bitter | Mount Hyjal 54.8 84.6 | Thylaen
do Leaves to Ligatures | Mount Hyjal 56.2 82.3
turnin Leaves to Ligatures | Mount Hyjal 54.0 84.4 | Hyacinth
accept Rub Some Dirt In It | Mount Hyjal 54.0 84.4 | Hyacinth
do Rub Some Dirt In It | Mount Hyjal 52.0 85.9
turnin Rub Some Dirt In It | Mount Hyjal 54.0 84.4 | Hyacinth
accept Bark Bite | Mount Hyjal 54.0 84.4 | Hyacinth
do Bark Bite | Mount Hyjal 53.3 84.3
turnin Bark Bite | Mount Hyjal 53.3 84.3 | Fraxinus
accept The Dying Ancients | Mount Hyjal 53.3 84.3 | Fraxinus
accept Fine Feathered Friend | Mount Hyjal 53.3 84.3 | Fraxinus
turnin Prickly Pinecones | Mount Hyjal 48.3 85.7 | Curious Crow
turnin A Prolific Source | Mount Hyjal 48.3 85.7 | Curious Crow
accept The Experimental Method | Mount Hyjal 48.3 85.7 | Curious Crow
turnin The Experimental Method | Mount Hyjal 48.3 85.7 | Curious Crow
accept The Western Post #94782 | Mount Hyjal 48.3 85.7 | Curious Crow
turnin Fine Feathered Friend | Mount Hyjal 48.3 85.7 | Curious Crow
turnin Crystalline Collection | Mount Hyjal 48.6 73.5 | Felflick
accept A Revenge So Sweet | Mount Hyjal 48.6 73.5 | Felflick
accept The Hydra's Head | Mount Hyjal 48.6 73.5 | Felflick
do A Revenge So Sweet | Mount Hyjal 49.2 70.6
do The Hydra's Head | Mount Hyjal 48.5 68.8
turnin A Revenge So Sweet | Mount Hyjal 48.6 73.5 | Felflick
turnin The Hydra's Head | Mount Hyjal 48.6 73.5 | Felflick
accept A Fitting End | Mount Hyjal 48.6 73.5 | Felflick
accept Highfeather Helper | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
accept Tarnished Treasures | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
accept Spear of the Skylord | Mount Hyjal 54.3 64.0 | Skylord Omnuron
do Highfeather Helper | Mount Hyjal 53.8 62.2
do Tarnished Treasures | Mount Hyjal 52.5 59.8
do Spear of the Skylord | Mount Hyjal 52.6 57.8
turnin Highfeather Helper | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
turnin Tarnished Treasures | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
turnin Spear of the Skylord | Mount Hyjal 54.3 64.0 | Skylord Omnuron
accept Kindling, Kinda | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
accept Premiere Parts | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
accept Rubble Rummage | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
do Kindling, Kinda | Mount Hyjal 61.1 66.5
turnin One Person's Trash | Mount Hyjal 73.3 81.9 | Ketharas
turnin An Oldstone But An Old Friend | Mount Hyjal 73.3 81.9 | Ketharas
accept Hope for Hatchlings | Mount Hyjal 73.3 81.9 | Ketharas
accept Seeds for a New Season | Mount Hyjal 73.3 81.9 | Ketharas
do Hope for Hatchlings | Mount Hyjal 72.5 82.4
do Seeds for a New Season | Mount Hyjal 73.5 80.5
turnin Hope for Hatchlings | Mount Hyjal 73.3 81.9 | Ketharas
turnin Seeds for a New Season | Mount Hyjal 73.3 81.9 | Ketharas
accept The Bounty of Nature | Mount Hyjal 73.3 81.9 | Ketharas
accept Violence Into Verdure | Mount Hyjal 73.3 81.9 | Ketharas
turnin Violence Into Verdure | Mount Hyjal 73.3 81.9 | Ketharas
accept Woods Workshop | Mount Hyjal 73.3 81.9 | Ketharas
do The Bounty of Nature | Mount Hyjal 74.4 76.4
turnin The Bounty of Nature | Mount Hyjal 73.3 81.9 | Ketharas
accept Rites of Respect | Mount Hyjal 73.3 81.9 | Ketharas
do Rites of Respect | Mount Hyjal 66.6 84.1
accept A Thorn in the Paw | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Blackthorne Blackout | Mount Hyjal 70.7 51.2 | Rhylin Stonethorn
do A Thorn in the Paw | Mount Hyjal 73.1 44.5
turnin A Thorn in the Paw | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept A Thorny Solution | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin A Thorny Solution | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Cult Closure | Mount Hyjal 69.0 50.0 | Thisalee Crow
accept Cleansing Winds | Mount Hyjal 68.3 46.7 | Marn Euhorn
do Cleansing Winds | Mount Hyjal 69.8 48.2
turnin Cleansing Winds | Mount Hyjal 68.3 46.7 | Marn Euhorn
accept Arch Absolution | Mount Hyjal 68.3 46.7 | Marn Euhorn
accept Rootwork | Mount Hyjal 68.3 46.7 | Marn Euhorn
accept Twisted Tools | Mount Hyjal 68.9 47.3 | Toron Rockhoof
do Cult Closure | Mount Hyjal 72.8 42.8
do Blackthorne Blackout | Mount Hyjal 73.2 41.9
do Twisted Tools | Mount Hyjal 73.6 40.9
do Rootwork | Mount Hyjal 74.1 36.3
do Arch Absolution | Mount Hyjal 70.6 40.4
do Rubble Rummage | Mount Hyjal 60.2 46.5
turnin Kindling, Kinda | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
turnin Woods Workshop | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
turnin Rubble Rummage | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
accept Siegecraft | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
turnin Siegecraft | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
accept Drum Up Trouble | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
do Drum Up Trouble | Mount Hyjal 60.3 62.1
turnin Drum Up Trouble | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
accept Past Wing and Claw | Mount Hyjal 42.1 52.1 | Lisbael Highfeather
turnin Sacred Refreshment | Mount Hyjal 32.9 54.4 | Galvinquam Leafsyre
accept Trail Assist | Mount Hyjal 32.9 54.4 | Galvinquam Leafsyre
turnin Barkskin Breakout | Mount Hyjal 31.5 58.6 | Barkskin Matriarch
accept Open Season | Mount Hyjal 31.5 58.6 | Barkskin Matriarch
do Eyes of the Watchers | Mount Hyjal 22.2 55.9
turnin Blight No More #95026 | Mount Hyjal 13.8 54.8 | Zet'gan
accept Leather for Inclement Weather | Mount Hyjal 13.8 54.8 | Zet'gan
turnin Feathers in Flight #92609 | Mount Hyjal 13.8 54.8 | Zet'gan
accept Head Scratcher | Mount Hyjal 13.8 54.8 | Zet'gan
turnin The Western Post #94782 | Mount Hyjal 13.8 54.8 | Zet'gan
accept Final Death #92592 | Mount Hyjal 13.8 54.8 | Zet'gan
turnin Eyes of the Watchers | Mount Hyjal 18.8 62.0 | Eluneth
turnin Open Season | Mount Hyjal 20.6 71.7 | Brerufa
accept Balance Through Strength | Mount Hyjal 20.6 71.7 | Brerufa
do Balance Through Strength | Mount Hyjal 24.3 71.8
accept Burrow Beetles | Mount Hyjal 21.1 78.5 | Dala Fairmaw
accept Wicked Wisdom | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
do Burrow Beetles | Mount Hyjal 21.1 78.9
turnin Balance Through Strength | Mount Hyjal 20.6 71.7 | Brerufa
accept Of Friend and Fur | Mount Hyjal 20.6 71.7 | Brerufa
do Wicked Wisdom | Mount Hyjal 19.5 68.4
turnin Burrow Beetles | Mount Hyjal 21.1 78.5 | Dala Fairmaw
accept Water of Hyjal #95273 | Mount Hyjal 20.2 78.0 | Fennar Mossmane
accept Herbs of the Hollow | Mount Hyjal 20.2 78.0 | Fennar Mossmane
turnin Herbs of the Hollow | Mount Hyjal 20.2 78.0 | Fennar Mossmane
accept Deeproar Down | Mount Hyjal 21.8 79.0 | Elder Mistpaw
turnin Of Friend and Fur | Mount Hyjal 21.1 80.2 | Osi Mistpaw
turnin Wicked Wisdom | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
accept Barkskin Beginnings | Mount Hyjal 21.8 79.0 | Elder Mistpaw
accept Sweetpaw Jam | Mount Hyjal 21.1 80.2 | Osi Mistpaw
turnin Barkskin Beginnings | Mount Hyjal 21.8 79.0 | Elder Mistpaw
accept Mystic Mix | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
turnin Mystic Mix | Mount Hyjal 21.8 79.0 | Elder Mistpaw
accept Shatter the Stonewatchers | Mount Hyjal 21.8 79.0 | Elder Mistpaw
do Sweetpaw Jam | Mount Hyjal 24.5 77.8
turnin Sweetpaw Jam | Mount Hyjal 21.1 80.2 | Osi Mistpaw
accept Meet the Elders | Mount Hyjal 21.1 80.2 | Osi Mistpaw
do Meet the Elders | Mount Hyjal 21.8 79.4
turnin Meet the Elders | Mount Hyjal 21.8 79.0 | Elder Mistpaw
accept Barkbound Blessings | Mount Hyjal 20.8 79.8 | Suma Mossmane
accept Deal Dread to Deadwood | Mount Hyjal 21.8 79.0 | Elder Mistpaw
accept Windswept Wards | Mount Hyjal 18.5 78.6 | Thobon Sapclaw
do Barkbound Blessings | Mount Hyjal 24.8 78.0
do Deal Dread to Deadwood | Mount Hyjal 25.6 74.0
do Shatter the Stonewatchers | Mount Hyjal 27.0 61.7
do Deeproar Down | Mount Hyjal 26.6 59.2
do Final Death #92592 | Mount Hyjal 24.3 54.7
turnin Final Death #92592 | Mount Hyjal 13.8 54.8 | Zet'gan
accept To the Summit of Eternity #95248 | Mount Hyjal 13.8 54.8 | Zet'gan
turnin Flags of Our Forebears | Mount Hyjal 13.8 53.1 | Kal'tinzan
turnin Herbs for the Bruised and Weary | Mount Hyjal 12.9 52.8 | Ortak Lomgok
accept A Rest Without Pain | Mount Hyjal 12.9 52.8 | Ortak Lomgok
do A Rest Without Pain | Mount Hyjal 12.9 53.7
turnin Anywhere But Here | Mount Hyjal 8.7 46.4 | Embroidered Scabbard
accept Battle Recall | Mount Hyjal 8.7 46.4 | Embroidered Scabbard
do Battle Recall | Mount Hyjal 9.1 46.7
turnin Battle Recall | Mount Hyjal 8.8 46.5 | Veteran of the Third War
accept Lifted by Legacy | Mount Hyjal 8.8 46.5 | Veteran of the Third War
accept CLUCK! CLUCK! | Mount Hyjal 14.4 47.1 | Wild Chicken
do CLUCK! CLUCK! | Mount Hyjal 13.5 44.3
turnin CLUCK! CLUCK! | Mount Hyjal 14.4 47.1 | Wild Chicken
accept Ends Meet | Mount Hyjal 27.5 50.9 | Veteran of the Third War
do Ends Meet | Mount Hyjal 27.5 51.0
turnin Ends Meet | Mount Hyjal 27.5 50.9 | Veteran of the Third War
accept Soldier's Solace | Mount Hyjal 27.5 50.9 | Veteran of the Third War
do Soldier's Solace | Mount Hyjal 28.8 52.4
turnin Soldier's Solace | Mount Hyjal 29.0 52.8 | Battle Cache
turnin Kits and Cats | Mount Hyjal 31.3 50.3 | Shalla'kal
do Water of Hyjal #95273 | Mount Hyjal 32.1 60.8
do Windswept Wards | Mount Hyjal 46.9 60.3
accept Fetid Corruption | Mount Hyjal 48.6 56.3 | Corrupted Growth
do Fetid Corruption | Mount Hyjal 48.6 56.3
accept Tribal Colors | Mount Hyjal 61.6 41.5 | Troll Remains
accept Maerion's Misery | Mount Hyjal 63.3 25.8 | Maerion Thaelemaches
do Maerion's Misery | Mount Hyjal 62.8 31.1
turnin Maerion's Misery | Mount Hyjal 63.3 25.8 | Maerion Thaelemaches
accept Blind Vengeance | Mount Hyjal 63.3 25.8 | Maerion Thaelemaches
turnin Arch Absolution | Mount Hyjal 68.3 46.7 | Marn Euhorn
turnin Rootwork | Mount Hyjal 68.3 46.7 | Marn Euhorn
turnin Trail Assist | Mount Hyjal 68.3 46.7 | Marn Euhorn
turnin Twisted Tools | Mount Hyjal 68.9 47.3 | Toron Rockhoof
turnin Cult Closure | Mount Hyjal 69.0 50.0 | Thisalee Crow
accept Memory Mist | Mount Hyjal 69.0 50.0 | Thisalee Crow
accept Blood Pact #99015 | Mount Hyjal 68.5 47.8 | Loren Ravenlock
accept Blood Pact #99010 | Mount Hyjal 68.5 47.8 | Loren Ravenlock
accept Blood Pact #99008 | Mount Hyjal 68.5 47.8 | Loren Ravenlock
accept Bait the Beast | Mount Hyjal 68.6 44.1 | Fayran Elthas
do Memory Mist | Mount Hyjal 72.3 43.7
turnin Memory Mist | Mount Hyjal 69.0 50.0 | Thisalee Crow
accept Summit Sentries | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin Summit Sentries | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin To the Summit of Eternity #95248 | Mount Hyjal 69.0 50.0 | Thisalee Crow
accept Skill Issue | Mount Hyjal 70.7 51.2 | Rhylin Stonethorn
turnin Blackthorne Blackout | Mount Hyjal 70.7 51.2 | Rhylin Stonethorn
accept Dust to Dust | Mount Hyjal 71.1 51.2 | Aisarra Nightmeadow
turnin Dust to Dust | Mount Hyjal 71.1 51.2 | Aisarra Nightmeadow
accept Choice Ammunition | Mount Hyjal 71.1 51.2 | Aisarra Nightmeadow
turnin Choice Ammunition | Mount Hyjal 71.1 51.2 | Aisarra Nightmeadow
accept A Useful Concoction | Mount Hyjal 71.1 51.2 | Aisarra Nightmeadow
turnin A Useful Concoction | Mount Hyjal 71.1 51.2 | Aisarra Nightmeadow
turnin Skill Issue | Mount Hyjal 71.1 51.2 | Aisarra Nightmeadow
accept Friendly Advice | Mount Hyjal 71.1 51.2 | Aisarra Nightmeadow
turnin Friendly Advice | Mount Hyjal 71.1 51.2 | Aisarra Nightmeadow
accept Mending Communications | Mount Hyjal 70.9 51.6 | Sebelia
accept Farsight Guided | Mount Hyjal 79.9 70.7 | Thark Gorax
turnin Rites of Respect | Mount Hyjal 73.3 81.9 | Ketharas
accept Ancient Allies | Mount Hyjal 73.3 81.9 | Ketharas
accept Aid from Moonglade | Mount Hyjal 73.3 81.9 | Ketharas
accept Taking to New Heights | Mount Hyjal 73.3 81.9 | Ketharas
accept The Capricious Corvid | Mount Hyjal 73.3 81.9 | Ketharas
do Celastrus the Bitter | Mount Hyjal 63.2 79.5
do The Dying Ancients | Mount Hyjal 60.2 79.1
turnin Celastrus the Bitter | Mount Hyjal 54.8 84.6 | Thylaen
turnin The Dying Ancients | Mount Hyjal 53.3 84.3 | Fraxinus
turnin Ancient Allies | Mount Hyjal 53.3 84.3 | Fraxinus
turnin The Capricious Corvid | Mount Hyjal 48.3 85.7 | Curious Crow
accept Heading Up the Mountain | Mount Hyjal 48.3 85.7 | Curious Crow
turnin Fetid Corruption | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
turnin Past Wing and Claw | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
turnin Taking to New Heights | Mount Hyjal 54.3 64.0 | Skylord Omnuron
accept A Bit of the Sky | Mount Hyjal 54.3 64.0 | Skylord Omnuron
do A Bit of the Sky | Mount Hyjal 47.7 59.4
turnin Heading Up the Mountain | Mount Hyjal 41.2 45.2 | Jereman
accept Violent Venison | Mount Hyjal 41.2 45.2 | Jereman
accept The Balance of Life and Death | Mount Hyjal 41.2 45.2 | Jereman
accept A Clever Creature | Mount Hyjal 41.2 45.2 | Jereman
accept Sawyer's Legacy | Mount Hyjal 33.3 41.0 | Old Wardrobe
turnin Violent Venison | Mount Hyjal 28.7 43.0 | Kala'th
accept Prey and Predator | Mount Hyjal 28.7 43.0 | Kala'th
do Prey and Predator | Mount Hyjal 28.6 44.9
turnin Prey and Predator | Mount Hyjal 28.7 43.0 | Kala'th
turnin The Balance of Life and Death | Mount Hyjal 27.1 50.0 | Marrosis
accept Bone Sweet Bone | Mount Hyjal 27.1 50.0 | Marrosis
accept Stolen Life | Mount Hyjal 27.1 50.0 | Marrosis
do Stolen Life | Mount Hyjal 28.0 50.3
do Bone Sweet Bone | Mount Hyjal 26.3 52.2
turnin Bone Sweet Bone | Mount Hyjal 27.1 50.0 | Marrosis
turnin Tribal Colors | Mount Hyjal 13.8 54.8 | Zet'gan
accept Wrap Return | Mount Hyjal 13.8 54.8 | Zet'gan
turnin A Rest Without Pain | Mount Hyjal 12.9 52.8 | Ortak Lomgok
turnin Farsight Guided | Mount Hyjal 12.9 52.8 | Ortak Lomgok
turnin Windswept Wards | Mount Hyjal 18.5 78.6 | Thobon Sapclaw
turnin Water of Hyjal #95273 | Mount Hyjal 20.2 78.0 | Fennar Mossmane
turnin Barkbound Blessings | Mount Hyjal 20.8 79.8 | Suma Mossmane
turnin Deal Dread to Deadwood | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
turnin Shatter the Stonewatchers | Mount Hyjal 21.8 79.0 | Elder Mistpaw
turnin Deeproar Down | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
do Head Scratcher | Mount Hyjal 32.8 70.0
do A Fitting End | Mount Hyjal 40.8 80.2
turnin A Fitting End | Mount Hyjal 40.8 80.2 | Bone Pile
accept Amalgamated Marrow | Mount Hyjal 40.8 80.2 | Bone Pile
do Amalgamated Marrow | Mount Hyjal 40.1 77.6
turnin Amalgamated Marrow | Mount Hyjal 48.6 73.5 | Felflick
accept A Revenge Now Bitter | Mount Hyjal 48.6 73.5 | Felflick
do A Revenge Now Bitter | Mount Hyjal 48.6 73.5
turnin A Revenge Now Bitter | Mount Hyjal 48.3 85.7 | Curious Crow
turnin A Clever Creature | Mount Hyjal 60.0 49.4 | Renalard
accept Ashes of the Legion Ascent | Mount Hyjal 60.0 49.4 | Renalard
accept To Outfox a Demon | Mount Hyjal 60.0 49.4 | Renalard
do To Outfox a Demon | Mount Hyjal 56.1 43.5
do Ashes of the Legion Ascent | Mount Hyjal 49.2 34.2
accept Drawing Down the Malevolent | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
accept Blademaster's Bonfires | Mount Hyjal 49.3 32.6 | Yashiro
turnin Blademaster's Bonfires | Mount Hyjal 49.3 32.6 | Yashiro
accept Yashiro's Windwalk | Mount Hyjal 49.3 32.6 | Yashiro
do Blind Vengeance | Mount Hyjal 53.3 33.4
do Drawing Down the Malevolent | Mount Hyjal 50.1 39.3
do Yashiro's Windwalk | Mount Hyjal 59.5 35.3
turnin Blind Vengeance | Mount Hyjal 63.3 25.8 | Maerion Thaelemaches
do Bait the Beast | Mount Hyjal 69.2 22.9
turnin Yashiro's Windwalk | Mount Hyjal 49.3 32.6 | Yashiro
turnin Drawing Down the Malevolent | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
accept As the Crow Flies | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
turnin To Outfox a Demon | Mount Hyjal 60.0 49.4 | Renalard
turnin A Bit of the Sky | Mount Hyjal 73.3 81.9 | Ketharas
turnin Stolen Life | Mount Hyjal 73.3 81.9 | Ketharas
turnin Ashes of the Legion Ascent | Mount Hyjal 73.3 81.9 | Ketharas
accept The Staff of the Mountain | Mount Hyjal 73.3 81.9 | Ketharas
turnin The Staff of the Mountain | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Paying Back the Pact | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin Paying Back the Pact | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Ve'han's Fall | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin As the Crow Flies | Mount Hyjal 69.0 50.0 | Thisalee Crow
turnin Bait the Beast | Mount Hyjal 68.6 44.1 | Fayran Elthas
do Ve'han's Fall | Mount Hyjal 76.0 34.0
accept Challenger of the Gods | Mount Hyjal 76.9 35.4 | Bookshelf
accept Power Wash | Mount Hyjal 68.3 46.7 | Marn Euhorn
do Power Wash | Mount Hyjal 74.2 39.0
turnin Power Wash | Mount Hyjal 68.3 46.7 | Marn Euhorn
turnin Challenger of the Gods | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin Ve'han's Fall | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Return to Jereman | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Work Well Done | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin Work Well Done | Mount Hyjal 73.3 81.9 | Ketharas
do Blood Pact #99008 | Feralas 60.3 30.2
do Blood Pact #99010 | Feralas 60.3 30.2
do Blood Pact #99015 | Feralas 60.3 30.2
do Lifted by Legacy | Thousand Needles 31.9 24.1
turnin Lifted by Legacy | Thousand Needles 31.9 24.0 | Carving
do Leather for Inclement Weather | Tanaris 43.4 51.0
turnin Blood Pact #99015 | Mount Hyjal 68.5 47.8 | Loren Ravenlock
turnin Blood Pact #99010 | Mount Hyjal 68.5 47.8 | Loren Ravenlock
turnin Blood Pact #99008 | Mount Hyjal 68.5 47.8 | Loren Ravenlock
turnin Return to Jereman | Mount Hyjal 41.2 45.2 | Jereman
turnin Head Scratcher | Mount Hyjal 13.8 54.8 | Zet'gan
turnin Leather for Inclement Weather | Mount Hyjal 13.8 54.8 | Zet'gan
# From here on it's outside Mount Hyjal: do these on your way out.
turnin Premiere Parts | Winterspring 61.3 36.9 | Nami
turnin Mending Communications | Winterspring 61.4 38.8 | Innkeeper Vizzie
turnin Aid from Moonglade | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Wrap Return | Durotar 56.4 73.8 | Tai'tasi
turnin Sawyer's Legacy | Undercity 54.7 38.8 | Abigail Sawyer
]==] },
{ name = "Zephras Isle 2-13 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Zephras Isle (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Coming of Age | Zephras Isle 42.8 23.4 | Ailee Farheart
turnin Coming of Age | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept Harmony in Balance | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
do Harmony in Balance | Zephras Isle 43.2 22.0
accept Infestation Investigation | Zephras Isle 43.4 24.8 | Elatrell Featherlight
do Infestation Investigation | Zephras Isle 45.2 24.0
turnin Infestation Investigation | Zephras Isle 43.4 24.8 | Elatrell Featherlight
turnin Harmony in Balance | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept The Warrior's Path | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept A Student of Nature | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept Embracing the Elements | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept At Home in the Shadows | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept The Way of the Hunter | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept A Student of the Arcane | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept Elemental Unrest | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
turnin A Student of Nature | Zephras Isle 41.7 23.3 | Xyton Silverwind
turnin A Student of the Arcane | Zephras Isle 41.6 23.7 | Dorii Brightwhisper
turnin The Way of the Hunter | Zephras Isle 42.5 23.8 | Tai'ree Farsight
turnin Embracing the Elements | Zephras Isle 42.8 23.6 | Windshaper Boro
accept Harvesting Windstones | Zephras Isle 43.4 24.0 | Dalia the Collector
turnin The Warrior's Path | Zephras Isle 43.6 24.1 | Blademaster Ren
accept Falling With Style | Zephras Isle 43.7 24.1 | Myriaal Mistwake
accept The Anchors of Zephras | Zephras Isle 43.8 24.1 | Halaan Hawk-Eye
turnin At Home in the Shadows | Zephras Isle 43.7 24.4 | Akeri Duskblade
accept The Cirrusfly Queen | Zephras Isle 43.4 24.8 | Elatrell Featherlight
accept Reading the Leylines | Zephras Isle 43.3 24.9 | Falorne Fallwind
do Harvesting Windstones | Zephras Isle 43.5 23.8
do The Anchors of Zephras | Zephras Isle 43.8 24.1
do The Cirrusfly Queen | Zephras Isle 48.4 28.5
accept Al'Aketh Thugs | Zephras Isle 38.3 30.2 | Hanaa Nightwind
do Al'Aketh Thugs | Zephras Isle 36.9 32.2
turnin Al'Aketh Thugs | Zephras Isle 38.3 30.2 | Hanaa Nightwind
turnin Harvesting Windstones | Zephras Isle 43.4 24.0 | Dalia the Collector
turnin The Anchors of Zephras | Zephras Isle 43.8 24.1 | Halaan Hawk-Eye
turnin The Cirrusfly Queen | Zephras Isle 43.4 24.8 | Elatrell Featherlight
turnin Elemental Unrest | Zephras Isle 47.2 22.0 | Yala Windwatcher
accept Agitators | Zephras Isle 47.2 22.0 | Yala Windwatcher
do Agitators | Zephras Isle 47.4 20.3
turnin Agitators | Zephras Isle 47.2 22.0 | Yala Windwatcher
accept Return to Rorian | Zephras Isle 47.2 22.0 | Yala Windwatcher
do Falling With Style | Zephras Isle 42.1 23.5
turnin Falling With Style | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
turnin Return to Rorian | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
do Reading the Leylines | Zephras Isle 46.3 17.9
accept The Ancient Hilt | Zephras Isle 58.2 24.0 | Ancient Hilt
turnin The Ancient Hilt | Zephras Isle 66.0 74.3 | Ealaane Nimbuswalker
accept Eluvi'ana | Zephras Isle 66.0 74.3 | Ealaane Nimbuswalker
do Eluvi'ana | Zephras Isle 59.9 82.2
turnin Eluvi'ana | Zephras Isle 66.0 74.3 | Ealaane Nimbuswalker
accept The High Order | Zephras Isle 45.0 46.4 | Rathiril Sunlance
accept Welcome to Shen'dar Village #93461 | Zephras Isle 45.7 45.5 | Constable Aonda
do The High Order | Zephras Isle 45.0 46.4
turnin The High Order | Zephras Isle 45.0 46.4 | Rathiril Sunlance
accept A Magical Affront | Zephras Isle 45.0 46.4 | Rathiril Sunlance
do Welcome to Shen'dar Village #93461 | Zephras Isle 45.0 46.4
accept The Great Outdoors #96101 | Zephras Isle 41.7 44.8 | Raan Wildwind
do The Great Outdoors #96101 | Zephras Isle 41.7 44.8
do A Magical Affront | Zephras Isle 40.7 45.7
turnin The Great Outdoors #96101 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Tailoring #97973 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Skinning #97971 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Mining #97970 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Leatherworking #97969 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Herbalism #97968 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Fishing #97967 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: First Aid #97965 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Blacksmithing #97964 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Alchemy #97963 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Cooking #96646 | Zephras Isle 41.7 44.8 | Raan Wildwind
do Camping 101: Skinning #97971 | Zephras Isle 43.3 43.4
turnin Camping 101: Skinning #97971 | Zephras Isle 43.3 43.4 | Mendalass Tattermend
do Camping 101: Alchemy #97963 | Zephras Isle 43.7 43.4
turnin Camping 101: Alchemy #97963 | Zephras Isle 43.7 43.4 | Nyassa Swiftdraught
do Camping 101: Cooking #96646 | Zephras Isle 43.8 43.8
turnin Camping 101: Cooking #96646 | Zephras Isle 43.8 43.8 | Zerril Softbreeze
do Camping 101: Leatherworking #97969 | Zephras Isle 44.7 44.5
turnin Camping 101: Leatherworking #97969 | Zephras Isle 44.7 44.5 | Indari Sunseam
do Camping 101: Mining #97970 | Zephras Isle 44.8 44.6
turnin Camping 101: Mining #97970 | Zephras Isle 44.8 44.6 | Messana Crestwind
do Camping 101: Blacksmithing #97964 | Zephras Isle 44.9 44.4
turnin Camping 101: Blacksmithing #97964 | Zephras Isle 44.9 44.4 | Aedi Thriceforged
turnin Welcome to Shen'dar Village #93461 | Zephras Isle 45.7 45.5 | Constable Aonda
turnin A Magical Affront | Zephras Isle 45.0 46.4 | Rathiril Sunlance
accept The Problem With Prideclaws | Zephras Isle 44.7 44.5 | Indari Sunseam
do Camping 101: Tailoring #97973 | Zephras Isle 44.9 44.2
turnin Camping 101: Tailoring #97973 | Zephras Isle 44.9 44.2 | Taleen Shimmerthread
accept A Little Beauty | Zephras Isle 44.9 44.2 | Taleen Shimmerthread
accept Hippogryph Harassment | Zephras Isle 44.5 45.0 | Teeri Wellwind
accept Pilfered Windstones | Zephras Isle 44.5 45.0 | Teeri Wellwind
accept The Criminal Element | Zephras Isle 45.7 45.5 | Constable Aonda
do The Problem With Prideclaws | Zephras Isle 45.2 42.0
do Pilfered Windstones | Zephras Isle 48.0 37.9
do The Criminal Element | Zephras Isle 48.0 37.9
turnin Reading the Leylines | Zephras Isle 43.3 24.9 | Falorne Fallwind
accept Aetheen of the Gales | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
turnin Aetheen of the Gales | Zephras Isle 42.8 23.7 | Aetheen of the Gales
accept Aggressive Encroachment | Zephras Isle 42.4 25.2 | Valreaa Valewind
accept Foul Matriarch | Zephras Isle 42.8 23.7 | Aetheen of the Gales
do Aggressive Encroachment | Zephras Isle 41.8 26.2
do Foul Matriarch | Zephras Isle 38.4 27.5
turnin Aggressive Encroachment | Zephras Isle 42.4 25.2 | Valreaa Valewind
turnin Foul Matriarch | Zephras Isle 42.8 23.7 | Aetheen of the Gales
accept The Next Step | Zephras Isle 42.8 23.7 | Aetheen of the Gales
accept The Adventurer #96638 | Zephras Isle 42.8 23.7 | Aetheen of the Gales
turnin The Adventurer #96638 | Zephras Isle 41.7 44.8 | Raan Wildwind
do A Little Beauty | Zephras Isle 37.8 51.0
do Hippogryph Harassment | Zephras Isle 38.8 52.5
do Camping 101: First Aid #97965 | Zephras Isle 43.1 46.3
turnin Camping 101: First Aid #97965 | Zephras Isle 43.1 46.3 | Naleeia Tattermend
accept WANTED: Vulgara the Insatiable | Zephras Isle 43.4 45.8 | Bounty Available: Vulgara the Insatiable!
turnin The Problem With Prideclaws | Zephras Isle 44.7 44.5 | Indari Sunseam
turnin Pilfered Windstones | Zephras Isle 44.5 45.0 | Teeri Wellwind
turnin The Criminal Element | Zephras Isle 45.7 45.5 | Constable Aonda
turnin A Little Beauty | Zephras Isle 44.9 44.2 | Taleen Shimmerthread
turnin Hippogryph Harassment | Zephras Isle 44.5 45.0 | Teeri Wellwind
accept Infiltrating the Cult | Zephras Isle 45.7 45.5 | Constable Aonda
turnin Infiltrating the Cult | Zephras Isle 44.9 45.5 | Sania Silverstream
accept Falaath Village | Zephras Isle 44.9 45.5 | Sania Silverstream
do Camping 101: Fishing #97967 | Zephras Isle 45.0 48.4
turnin Camping 101: Fishing #97967 | Zephras Isle 45.0 48.4 | Fenn Fairweather
turnin Falaath Village | Zephras Isle 46.9 56.2 | Missionary Jasaan
accept Among the Faithful | Zephras Isle 46.9 56.2 | Missionary Jasaan
do Among the Faithful | Zephras Isle 48.8 53.9
turnin Among the Faithful | Zephras Isle 45.7 45.5 | Constable Aonda
accept Havoc in the Highlands | Zephras Isle 45.7 45.5 | Constable Aonda
accept Stolen Supplies | Zephras Isle 45.2 45.2 | Danarii Bellowveil
accept The Western Watch | Zephras Isle 45.7 45.5 | Constable Aonda
do Havoc in the Highlands | Zephras Isle 49.0 53.8
do Stolen Supplies | Zephras Isle 49.5 54.8
do The Western Watch | Zephras Isle 42.3 62.0
turnin The Western Watch | Zephras Isle 42.3 62.0 | Peacekeeper Vaaniel
accept A Last Request | Zephras Isle 42.3 62.0 | Peacekeeper Vaaniel
do A Last Request | Zephras Isle 42.4 62.1
do WANTED: Vulgara the Insatiable | Zephras Isle 42.7 52.8
turnin Havoc in the Highlands | Zephras Isle 45.7 45.5 | Constable Aonda
turnin WANTED: Vulgara the Insatiable | Zephras Isle 45.2 45.2 | Danarii Bellowveil
turnin Stolen Supplies | Zephras Isle 45.2 45.2 | Danarii Bellowveil
accept Taming the Beast #94007 | Zephras Isle 45.3 44.2 | Elayaa Easewind
turnin A Last Request | Zephras Isle 45.7 45.5 | Constable Aonda
accept Deliver the Signet | Zephras Isle 45.7 45.5 | Constable Aonda
accept To Valanaar #92701 | Zephras Isle 45.7 45.5 | Constable Aonda
turnin The Next Step | Zephras Isle 45.7 45.5 | Constable Aonda
accept Al'Aketh Assassins | Zephras Isle 56.8 61.1 | Fendaal Windstone
do Al'Aketh Assassins | Zephras Isle 55.5 60.2
turnin Taming the Beast #94007 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
accept Taming the Beast #94978 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
accept The Skybreaker Bulwark | Zephras Isle 59.9 72.9 | Seena Skybreaker
accept Crab Season | Zephras Isle 60.6 72.7 | Nyalah Brightfire
accept Blood Tithe | Zephras Isle 62.1 73.3 | Alvarion Windfield
do Blood Tithe | Zephras Isle 62.1 73.3
turnin Blood Tithe | Zephras Isle 46.7 82.0 | Aamelia Windfield
accept Flutterfly Dust | Zephras Isle 46.7 82.0 | Aamelia Windfield
accept Make Yourself Useful | Zephras Isle 46.7 82.0 | Aamelia Windfield
accept Ornery Ornery Galestriders | Zephras Isle 46.7 82.0 | Aamelia Windfield
do Make Yourself Useful | Zephras Isle 47.9 82.4
do Ornery Ornery Galestriders | Zephras Isle 49.5 84.8
accept What Is My Purpose? | Zephras Isle 48.9 78.2 | Malfunctioning Cyclone Construct
do Flutterfly Dust | Zephras Isle 48.0 79.5
turnin Make Yourself Useful | Zephras Isle 46.7 82.0 | Aamelia Windfield
turnin Flutterfly Dust | Zephras Isle 46.7 82.0 | Aamelia Windfield
turnin Ornery Ornery Galestriders | Zephras Isle 46.7 82.0 | Aamelia Windfield
turnin What Is My Purpose? | Zephras Isle 46.7 82.0 | Aamelia Windfield
accept The Hills Have Eyes | Zephras Isle 46.7 82.0 | Aamelia Windfield
do The Hills Have Eyes | Zephras Isle 45.8 78.1
turnin The Hills Have Eyes | Zephras Isle 46.7 82.0 | Aamelia Windfield
accept Standing Our Ground | Zephras Isle 46.7 82.0 | Aamelia Windfield
do Standing Our Ground | Zephras Isle 46.7 82.0
turnin Standing Our Ground | Zephras Isle 46.7 82.0 | Aamelia Windfield
accept Deliver the News | Zephras Isle 46.7 82.0 | Aamelia Windfield
do Taming the Beast #94978 | Zephras Isle 53.4 77.8
do Crab Season | Zephras Isle 53.4 77.8
do Camping 101: Herbalism #97968 | Zephras Isle 57.9 75.5
turnin Taming the Beast #94978 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
accept Taming the Beast #94979 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
turnin Crab Season | Zephras Isle 60.6 72.7 | Nyalah Brightfire
turnin Deliver the News | Zephras Isle 62.1 73.3 | Alvarion Windfield
accept The Great Ursera Spirit | Zephras Isle 64.0 75.1 | Lotheluum Starbreeze
accept Unnerving Silence | Zephras Isle 64.0 75.1 | Lotheluum Starbreeze
accept Aid For The Refugees | Zephras Isle 66.0 74.3 | Ealaane Nimbuswalker
accept The Fate of a Loved One | Zephras Isle 66.0 74.3 | Ealaane Nimbuswalker
turnin The Great Ursera Spirit | Zephras Isle 69.8 61.7 | Urs'endris
accept Strength and Mercy | Zephras Isle 69.8 61.7 | Urs'endris
accept The Fate of the Den | Zephras Isle 61.8 39.1 | Elegael Thornpaw
turnin Unnerving Silence | Zephras Isle 61.8 39.1 | Elegael Thornpaw
accept A Sacrifice in Vain | Zephras Isle 61.8 39.1 | Elegael Thornpaw
accept Feathers for Binding | Zephras Isle 61.8 39.1 | Elegael Thornpaw
accept Unwanted and Unworthy | Zephras Isle 61.8 39.1 | Elegael Thornpaw
accept Tears of the Lady | Zephras Isle 61.8 39.1 | Elegael Thornpaw
turnin A Sacrifice in Vain | Zephras Isle 61.8 39.1 | Elegael Thornpaw
do Feathers for Binding | Zephras Isle 62.3 38.0
do Unwanted and Unworthy | Zephras Isle 63.0 37.3
do Tears of the Lady | Zephras Isle 62.0 36.5
accept Mercy Falls on Deaf Ears | Zephras Isle 63.8 36.0 | Vayn Moongaze
do Mercy Falls on Deaf Ears | Zephras Isle 63.0 37.3
do Aid For The Refugees | Zephras Isle 58.4 32.7
do The Fate of a Loved One | Zephras Isle 57.0 29.4
accept Camping 101: Engineering #98285 | Zephras Isle 54.0 38.9 | Strange Hermit
do Camping 101: Engineering #98285 | Zephras Isle 54.0 38.9
turnin Camping 101: Engineering #98285 | Zephras Isle 54.0 38.9 | Strange Hermit
accept The Strange Hermit | Zephras Isle 54.0 38.9 | Strange Hermit
do The Strange Hermit | Zephras Isle 54.0 38.9
turnin The Strange Hermit | Zephras Isle 54.0 38.9 | Strange Hermit
accept Free the Hollows | Zephras Isle 54.0 38.9 | Strange Hermit
accept The Forest's Bounty | Zephras Isle 54.0 38.9 | Strange Hermit
do The Forest's Bounty | Zephras Isle 55.6 39.2
do Free the Hollows | Zephras Isle 57.6 33.2
turnin The Forest's Bounty | Zephras Isle 54.0 38.9 | Strange Hermit
turnin Free the Hollows | Zephras Isle 54.0 38.9 | Strange Hermit
turnin Feathers for Binding | Zephras Isle 61.8 39.1 | Elegael Thornpaw
turnin Unwanted and Unworthy | Zephras Isle 61.8 39.1 | Elegael Thornpaw
turnin Tears of the Lady | Zephras Isle 61.8 39.1 | Elegael Thornpaw
accept The Ties That Bind | Zephras Isle 61.8 39.1 | Elegael Thornpaw
accept The Wounds of Betrayal | Zephras Isle 61.8 39.1 | Elegael Thornpaw
turnin Mercy Falls on Deaf Ears | Zephras Isle 63.8 36.0 | Vayn Moongaze
do The Wounds of Betrayal | Zephras Isle 64.5 34.7
do The Ties That Bind | Zephras Isle 65.5 36.3
turnin The Wounds of Betrayal | Zephras Isle 61.8 39.1 | Elegael Thornpaw
turnin The Ties That Bind | Zephras Isle 61.8 39.1 | Elegael Thornpaw
turnin Aid For The Refugees | Zephras Isle 66.0 74.3 | Ealaane Nimbuswalker
turnin The Fate of a Loved One | Zephras Isle 66.0 74.3 | Ealaane Nimbuswalker
turnin Deliver the Signet | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
turnin To Valanaar #92701 | Zephras Isle 66.1 76.7 | Valennia Stormfist
accept Bugged | Zephras Isle 66.1 76.7 | Valennia Stormfist
accept The Supreme Magister | Zephras Isle 66.1 76.7 | Valennia Stormfist
turnin The Supreme Magister | Zephras Isle 66.6 79.9 | Elaadrin Evengale
accept The Missing Scholar #92727 | Zephras Isle 66.3 79.8 | Dondallion Whisperwind
accept A Grand Adventure #92709 | Zephras Isle 66.6 79.9 | Elaadrin Evengale
accept Unwelcome Visitors | Zephras Isle 66.3 79.5 | Iaadaria Bitterwind
do Bugged | Zephras Isle 66.3 79.6
do A Grand Adventure #92709 | Zephras Isle 66.6 79.9
turnin A Grand Adventure #92709 | Zephras Isle 66.6 79.9 | Elaadrin Evengale
accept Speak with Belann | Zephras Isle 65.9 80.6 | Anathamaas Aetherwind
turnin Speak with Belann | Zephras Isle 62.9 77.4 | Belann Windwood
accept Boughs in the Wind | Zephras Isle 62.9 77.4 | Belann Windwood
turnin The Missing Scholar #92727 | Zephras Isle 53.3 72.1 | Bloodstained Satchel
accept The Missing Scholar #92849 | Zephras Isle 53.3 72.1 | Bloodstained Satchel
do The Missing Scholar #92849 | Zephras Isle 52.1 69.4
turnin The Missing Scholar #92849 | Zephras Isle 52.1 69.4 | Fillion Flamebreeze
accept The Missing Scholar #92850 | Zephras Isle 52.1 69.4 | Fillion Flamebreeze
do The Missing Scholar #92850 | Zephras Isle 51.8 65.5
turnin Camping 101: Herbalism #97968 | Zephras Isle 43.0 43.5 | Halassa Fernbreeze
do Unwelcome Visitors | Zephras Isle 54.2 44.1
do The Skybreaker Bulwark | Zephras Isle 56.6 50.4
turnin The Fate of the Den | Zephras Isle 64.0 75.1 | Lotheluum Starbreeze
turnin The Missing Scholar #92850 | Zephras Isle 66.2 79.9 | Fillion Flamebreeze
turnin Unwelcome Visitors | Zephras Isle 66.3 79.5 | Iaadaria Bitterwind
accept Fillion's Mission | Zephras Isle 66.2 79.9 | Fillion Flamebreeze
turnin Fillion's Mission | Zephras Isle 66.6 79.9 | Elaadrin Evengale
accept Catching Wind | Zephras Isle 66.6 79.9 | Elaadrin Evengale
turnin The Skybreaker Bulwark | Zephras Isle 59.9 72.9 | Seena Skybreaker
do Taming the Beast #94979 | Zephras Isle 58.9 68.2
do Strength and Mercy | Zephras Isle 54.0 64.6
do Boughs in the Wind | Zephras Isle 48.4 67.5
do Catching Wind | Zephras Isle 47.4 68.3
turnin Taming the Beast #94979 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
accept Taming the Beast #94013 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
do Taming the Beast #94013 | Zephras Isle 58.6 73.6
turnin Taming the Beast #94013 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
accept Training the Beast #94050 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
turnin Training the Beast #94050 | Zephras Isle 59.9 72.9 | Quel'dora Quickgale
turnin Boughs in the Wind | Zephras Isle 62.9 77.4 | Belann Windwood
turnin Catching Wind | Zephras Isle 66.6 79.9 | Elaadrin Evengale
accept Avenged Tenfold | Zephras Isle 66.6 79.9 | Elaadrin Evengale
accept In Service of Zephras #92860 | Zephras Isle 66.6 79.9 | Elaadrin Evengale
turnin Bugged | Zephras Isle 66.1 76.7 | Valennia Stormfist
turnin In Service of Zephras #92860 | Zephras Isle 66.1 76.7 | Valennia Stormfist
accept Tower Defense | Zephras Isle 66.1 76.7 | Valennia Stormfist
turnin Tower Defense | Zephras Isle 69.6 67.1 | Yorana Windyreed
accept Breaking the Breaker | Zephras Isle 69.6 67.1 | Yorana Windyreed
accept Disrupting Logistics | Zephras Isle 69.6 67.1 | Yorana Windyreed
do Breaking the Breaker | Zephras Isle 67.9 67.6
do Disrupting Logistics | Zephras Isle 67.9 67.6
turnin Breaking the Breaker | Zephras Isle 69.6 67.1 | Yorana Windyreed
turnin Disrupting Logistics | Zephras Isle 69.6 67.1 | Yorana Windyreed
accept Return to Valanaar | Zephras Isle 69.6 67.1 | Yorana Windyreed
turnin Return to Valanaar | Zephras Isle 66.1 76.7 | Valennia Stormfist
accept The High Elder's Request | Zephras Isle 66.1 76.7 | Valennia Stormfist
turnin The High Elder's Request | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
accept The Turncoat | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
do The Turncoat | Zephras Isle 56.2 60.6
turnin Al'Aketh Assassins | Zephras Isle 56.8 61.1 | Fendaal Windstone
turnin The Turncoat | Zephras Isle 56.3 59.2 | Dead Cultist
accept Unfortunate News | Zephras Isle 56.3 59.2 | Dead Cultist
turnin Unfortunate News | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
accept The Cult's True Plans | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
do The Cult's True Plans | Zephras Isle 66.2 76.5
turnin The Cult's True Plans | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
accept Desperate Times | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
do Desperate Times | Zephras Isle 66.1 76.7
turnin Desperate Times | Zephras Isle 66.1 76.7 | Valennia Stormfist
accept Prepare for Battle | Zephras Isle 66.1 76.7 | Valennia Stormfist
do Prepare for Battle | Zephras Isle 61.2 70.9
turnin Prepare for Battle | Zephras Isle 61.2 70.9 | Valennia Stormfist
accept Making Our Move | Zephras Isle 61.2 70.9 | Valennia Stormfist
do Avenged Tenfold | Zephras Isle 64.6 64.4
do Making Our Move | Zephras Isle 63.5 54.4
turnin Making Our Move | Zephras Isle 63.8 50.5 | Hyusaa Quickbreeze
accept The Inner Sanctum | Zephras Isle 63.8 50.5 | Hyusaa Quickbreeze
turnin The Inner Sanctum | Zephras Isle 65.2 50.4 | Valennia Stormfist
accept Confront Lorthuna #93835 | Zephras Isle 65.2 50.4 | Valennia Stormfist
do Confront Lorthuna #93835 | Zephras Isle 74.9 53.0
turnin Strength and Mercy | Zephras Isle 69.8 61.7 | Urs'endris
turnin Avenged Tenfold | Zephras Isle 66.6 79.9 | Elaadrin Evengale
turnin Confront Lorthuna #93835 | Zephras Isle 66.6 79.9 | Elaadrin Evengale
accept The Fate of Zephras #94369 | Zephras Isle 66.6 79.9 | Elaadrin Evengale
do The Fate of Zephras #94369 | Zephras Isle 66.2 76.5
turnin The Fate of Zephras #94369 | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
accept What Comes Next #93089 | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
turnin What Comes Next #93089 | Zephras Isle 66.6 79.9 | Elaadrin Evengale
accept The Magical City of Dalaran | Zephras Isle 66.6 79.9 | Elaadrin Evengale
turnin The Magical City of Dalaran | Alterac Mountains 12.3 56.3 | Denaaris Stargale
accept Your First Riding Galestrider | Zephras Isle 53.8 81.3 | Genn Fairweather
do Your First Riding Galestrider | Zephras Isle 53.7 81.3
turnin Your First Riding Galestrider | Zephras Isle 53.8 81.3 | Genn Fairweather
accept Learning to Ride #97205 | Zephras Isle 53.8 81.3 | Genn Fairweather
do Learning to Ride #97205 | Zephras Isle 53.8 81.3
turnin Learning to Ride #97205 | Zephras Isle 53.8 81.3 | Genn Fairweather
accept Swift as the Wind #99203 | Zephras Isle 53.8 81.3 | Genn Fairweather
do Swift as the Wind #99203 | Zephras Isle 53.8 81.3
turnin Swift as the Wind #99203 | Zephras Isle 53.8 81.3 | Genn Fairweather
accept An Epic Ride #99216 | Zephras Isle 53.8 81.3 | Genn Fairweather
do An Epic Ride #99216 | Zephras Isle 54.0 80.7
turnin An Epic Ride #99216 | Zephras Isle 53.8 81.3 | Genn Fairweather
]==] },
{ name = "Zephras Isle 2-13 quests (Horde)", faction = "H", text = [==[
# Zone guide for Zephras Isle (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Coming of Age | Zephras Isle 42.8 23.4 | Ailee Farheart
turnin Coming of Age | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept Harmony in Balance | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
do Harmony in Balance | Zephras Isle 43.2 22.0
accept Infestation Investigation | Zephras Isle 43.4 24.8 | Elatrell Featherlight
do Infestation Investigation | Zephras Isle 45.2 24.0
turnin Infestation Investigation | Zephras Isle 43.4 24.8 | Elatrell Featherlight
turnin Harmony in Balance | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept The Warrior's Path | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept A Student of Nature | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept Embracing the Elements | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept At Home in the Shadows | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept The Way of the Hunter | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept A Student of the Arcane | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept Elemental Unrest | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
turnin A Student of Nature | Zephras Isle 41.7 23.3 | Xyton Silverwind
turnin A Student of the Arcane | Zephras Isle 41.6 23.7 | Dorii Brightwhisper
turnin The Way of the Hunter | Zephras Isle 42.5 23.8 | Tai'ree Farsight
turnin Embracing the Elements | Zephras Isle 42.8 23.6 | Windshaper Boro
accept Harvesting Windstones | Zephras Isle 43.4 24.0 | Dalia the Collector
turnin The Warrior's Path | Zephras Isle 43.6 24.1 | Blademaster Ren
accept Falling With Style | Zephras Isle 43.7 24.1 | Myriaal Mistwake
accept The Anchors of Zephras | Zephras Isle 43.8 24.1 | Halaan Hawk-Eye
turnin At Home in the Shadows | Zephras Isle 43.7 24.4 | Akeri Duskblade
accept The Cirrusfly Queen | Zephras Isle 43.4 24.8 | Elatrell Featherlight
do Harvesting Windstones | Zephras Isle 43.5 23.8
do The Anchors of Zephras | Zephras Isle 43.8 24.1
do The Cirrusfly Queen | Zephras Isle 48.4 28.5
accept Al'Aketh Thugs | Zephras Isle 38.3 30.2 | Hanaa Nightwind
do Al'Aketh Thugs | Zephras Isle 36.9 32.2
turnin Al'Aketh Thugs | Zephras Isle 38.3 30.2 | Hanaa Nightwind
accept The Gift of Skysight | Zephras Isle 42.6 24.4 | Ventaari Brightwish
turnin Harvesting Windstones | Zephras Isle 43.4 24.0 | Dalia the Collector
turnin The Anchors of Zephras | Zephras Isle 43.8 24.1 | Halaan Hawk-Eye
turnin The Cirrusfly Queen | Zephras Isle 43.4 24.8 | Elatrell Featherlight
turnin Elemental Unrest | Zephras Isle 47.2 22.0 | Yala Windwatcher
accept Agitators | Zephras Isle 47.2 22.0 | Yala Windwatcher
do Agitators | Zephras Isle 47.4 20.3
turnin Agitators | Zephras Isle 47.2 22.0 | Yala Windwatcher
accept Return to Rorian | Zephras Isle 47.2 22.0 | Yala Windwatcher
accept Call of Earth #92466 | Zephras Isle 42.8 23.6 | Windshaper Boro
do Falling With Style | Zephras Isle 42.1 23.5
turnin Falling With Style | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
turnin Return to Rorian | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
do Call of Earth #92466 | Zephras Isle 47.8 19.8
do The Gift of Skysight | Zephras Isle 48.3 20.6
accept The Ancient Hilt | Zephras Isle 58.2 24.0 | Ancient Hilt
turnin The Ancient Hilt | Zephras Isle 66.0 74.3 | Ealaane Nimbuswalker
accept Eluvi'ana | Zephras Isle 66.0 74.3 | Ealaane Nimbuswalker
do Eluvi'ana | Zephras Isle 59.9 82.2
turnin Eluvi'ana | Zephras Isle 66.0 74.3 | Ealaane Nimbuswalker
accept Welcome to Shen'dar Village #92514 | Zephras Isle 45.7 45.5 | Constable Aonda
accept The Windshapers | Zephras Isle 43.5 44.8 | Illaya Amberwind
do The Windshapers | Zephras Isle 43.5 44.8
turnin The Windshapers | Zephras Isle 43.5 44.8 | Illaya Amberwind
accept Meddlesome Mages | Zephras Isle 43.5 44.8 | Illaya Amberwind
do Welcome to Shen'dar Village #92514 | Zephras Isle 43.5 44.8
accept Aetheen of the Gales | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
turnin Call of Earth #92466 | Zephras Isle 42.8 23.6 | Windshaper Boro
accept Call of Earth #92467 | Zephras Isle 42.8 23.6 | Windshaper Boro
turnin Aetheen of the Gales | Zephras Isle 42.8 23.7 | Aetheen of the Gales
turnin The Gift of Skysight | Zephras Isle 42.6 24.4 | Ventaari Brightwish
accept Aggressive Encroachment | Zephras Isle 42.4 25.2 | Valreaa Valewind
accept Foul Matriarch | Zephras Isle 42.8 23.7 | Aetheen of the Gales
do Aggressive Encroachment | Zephras Isle 41.8 26.2
do Foul Matriarch | Zephras Isle 38.4 27.5
turnin Aggressive Encroachment | Zephras Isle 42.4 25.2 | Valreaa Valewind
turnin Foul Matriarch | Zephras Isle 42.8 23.7 | Aetheen of the Gales
accept The Next Step | Zephras Isle 42.8 23.7 | Aetheen of the Gales
accept The Adventurer #96638 | Zephras Isle 42.8 23.7 | Aetheen of the Gales
turnin Call of Earth #92467 | Zephras Isle 49.7 23.8 | Minor Manifestation of Earth
accept Call of Earth #92468 | Zephras Isle 49.7 23.8 | Minor Manifestation of Earth
turnin Call of Earth #92468 | Zephras Isle 42.8 23.6 | Windshaper Boro
accept The Great Outdoors #96101 | Zephras Isle 41.7 44.8 | Raan Wildwind
do The Great Outdoors #96101 | Zephras Isle 41.7 44.8
turnin The Great Outdoors #96101 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Enchanting #98284 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Tailoring #97972 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Skinning #97971 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Mining #97970 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Leatherworking #97969 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Herbalism #97968 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Fishing #97967 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: First Aid #97965 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Blacksmithing #97964 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Alchemy #97963 | Zephras Isle 41.7 44.8 | Raan Wildwind
turnin The Adventurer #96638 | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Cooking #96646 | Zephras Isle 41.7 44.8 | Raan Wildwind
do Camping 101: Enchanting #98284 | Zephras Isle 43.2 43.2
turnin Camping 101: Enchanting #98284 | Zephras Isle 43.2 43.2 | Nasalanna Windsinger
do Camping 101: Skinning #97971 | Zephras Isle 43.3 43.4
turnin Camping 101: Skinning #97971 | Zephras Isle 43.3 43.4 | Mendalass Tattermend
do Camping 101: Cooking #96646 | Zephras Isle 43.8 43.8
turnin Camping 101: Cooking #96646 | Zephras Isle 43.8 43.8 | Zerril Softbreeze
do Camping 101: Leatherworking #97969 | Zephras Isle 44.7 44.5
turnin Camping 101: Leatherworking #97969 | Zephras Isle 44.7 44.5 | Indari Sunseam
do Camping 101: Mining #97970 | Zephras Isle 44.8 44.6
turnin Camping 101: Mining #97970 | Zephras Isle 44.8 44.6 | Messana Crestwind
do Camping 101: Blacksmithing #97964 | Zephras Isle 44.9 44.4
turnin Camping 101: Blacksmithing #97964 | Zephras Isle 44.9 44.4 | Aedi Thriceforged
turnin Welcome to Shen'dar Village #92514 | Zephras Isle 45.7 45.5 | Constable Aonda
turnin The Next Step | Zephras Isle 45.7 45.5 | Constable Aonda
accept The Problem With Prideclaws | Zephras Isle 44.7 44.5 | Indari Sunseam
do Camping 101: Tailoring #97972 | Zephras Isle 44.9 44.2
turnin Camping 101: Tailoring #97972 | Zephras Isle 44.9 44.2 | Taleen Shimmerthread
accept A Little Beauty | Zephras Isle 44.9 44.2 | Taleen Shimmerthread
accept Hippogryph Harassment | Zephras Isle 44.5 45.0 | Teeri Wellwind
accept Pilfered Windstones | Zephras Isle 44.5 45.0 | Teeri Wellwind
accept The Criminal Element | Zephras Isle 45.7 45.5 | Constable Aonda
do The Problem With Prideclaws | Zephras Isle 45.2 42.0
do Pilfered Windstones | Zephras Isle 48.0 37.9
do The Criminal Element | Zephras Isle 48.0 37.9
do Meddlesome Mages | Zephras Isle 46.4 38.9
do Camping 101: Alchemy #97963 | Zephras Isle 43.7 43.4
turnin Camping 101: Alchemy #97963 | Zephras Isle 43.7 43.4 | Nyassa Swiftdraught
do A Little Beauty | Zephras Isle 37.8 51.0
do Hippogryph Harassment | Zephras Isle 38.8 52.5
do Camping 101: First Aid #97965 | Zephras Isle 43.1 46.3
turnin Camping 101: First Aid #97965 | Zephras Isle 43.1 46.3 | Naleeia Tattermend
accept WANTED: Vulgara the Insatiable | Zephras Isle 43.4 45.8 | Bounty Available: Vulgara the Insatiable!
turnin Meddlesome Mages | Zephras Isle 43.5 44.8 | Illaya Amberwind
turnin The Problem With Prideclaws | Zephras Isle 44.7 44.5 | Indari Sunseam
turnin Pilfered Windstones | Zephras Isle 44.5 45.0 | Teeri Wellwind
turnin The Criminal Element | Zephras Isle 45.7 45.5 | Constable Aonda
turnin A Little Beauty | Zephras Isle 44.9 44.2 | Taleen Shimmerthread
turnin Hippogryph Harassment | Zephras Isle 44.5 45.0 | Teeri Wellwind
accept Infiltrating the Cult | Zephras Isle 45.7 45.5 | Constable Aonda
turnin Infiltrating the Cult | Zephras Isle 44.9 45.5 | Sania Silverstream
accept Falaath Village | Zephras Isle 44.9 45.5 | Sania Silverstream
do Camping 101: Fishing #97967 | Zephras Isle 45.0 48.4
turnin Camping 101: Fishing #97967 | Zephras Isle 45.0 48.4 | Fenn Fairweather
turnin Falaath Village | Zephras Isle 46.9 56.2 | Missionary Jasaan
accept Among the Faithful | Zephras Isle 46.9 56.2 | Missionary Jasaan
do Among the Faithful | Zephras Isle 48.8 53.9
accept Al'Aketh Assassins | Zephras Isle 56.8 61.1 | Fendaal Windstone
accept The Skybreaker Bulwark | Zephras Isle 59.9 72.9 | Seena Skybreaker
accept Crab Season | Zephras Isle 60.6 72.7 | Nyalah Brightfire
accept Blood Tithe | Zephras Isle 62.1 73.3 | Alvarion Windfield
do Blood Tithe | Zephras Isle 62.1 73.3
turnin Blood Tithe | Zephras Isle 46.7 82.0 | Aamelia Windfield
accept Flutterfly Dust | Zephras Isle 46.7 82.0 | Aamelia Windfield
accept Make Yourself Useful | Zephras Isle 46.7 82.0 | Aamelia Windfield
accept Ornery Ornery Galestriders | Zephras Isle 46.7 82.0 | Aamelia Windfield
do Make Yourself Useful | Zephras Isle 47.9 82.4
do Ornery Ornery Galestriders | Zephras Isle 49.5 84.8
accept What Is My Purpose? | Zephras Isle 48.9 78.2 | Malfunctioning Cyclone Construct
do Flutterfly Dust | Zephras Isle 48.0 79.5
turnin Make Yourself Useful | Zephras Isle 46.7 82.0 | Aamelia Windfield
turnin Flutterfly Dust | Zephras Isle 46.7 82.0 | Aamelia Windfield
turnin Ornery Ornery Galestriders | Zephras Isle 46.7 82.0 | Aamelia Windfield
turnin What Is My Purpose? | Zephras Isle 46.7 82.0 | Aamelia Windfield
accept The Hills Have Eyes | Zephras Isle 46.7 82.0 | Aamelia Windfield
do The Hills Have Eyes | Zephras Isle 45.8 78.1
turnin The Hills Have Eyes | Zephras Isle 46.7 82.0 | Aamelia Windfield
accept Standing Our Ground | Zephras Isle 46.7 82.0 | Aamelia Windfield
do Standing Our Ground | Zephras Isle 46.7 82.0
turnin Standing Our Ground | Zephras Isle 46.7 82.0 | Aamelia Windfield
accept Deliver the News | Zephras Isle 46.7 82.0 | Aamelia Windfield
do Crab Season | Zephras Isle 53.4 77.8
do Camping 101: Herbalism #97968 | Zephras Isle 57.9 75.5
turnin Crab Season | Zephras Isle 60.6 72.7 | Nyalah Brightfire
turnin Deliver the News | Zephras Isle 62.1 73.3 | Alvarion Windfield
accept The Great Ursera Spirit | Zephras Isle 64.0 75.1 | Lotheluum Starbreeze
accept Unnerving Silence | Zephras Isle 64.0 75.1 | Lotheluum Starbreeze
accept Aid For The Refugees | Zephras Isle 66.0 74.3 | Ealaane Nimbuswalker
accept The Fate of a Loved One | Zephras Isle 66.0 74.3 | Ealaane Nimbuswalker
accept The Fate of the Den | Zephras Isle 61.8 39.1 | Elegael Thornpaw
turnin Unnerving Silence | Zephras Isle 61.8 39.1 | Elegael Thornpaw
accept A Sacrifice in Vain | Zephras Isle 61.8 39.1 | Elegael Thornpaw
accept Feathers for Binding | Zephras Isle 61.8 39.1 | Elegael Thornpaw
accept Unwanted and Unworthy | Zephras Isle 61.8 39.1 | Elegael Thornpaw
accept Tears of the Lady | Zephras Isle 61.8 39.1 | Elegael Thornpaw
turnin A Sacrifice in Vain | Zephras Isle 61.8 39.1 | Elegael Thornpaw
do Feathers for Binding | Zephras Isle 62.3 38.0
do Unwanted and Unworthy | Zephras Isle 63.0 37.3
do Tears of the Lady | Zephras Isle 62.0 36.5
accept Mercy Falls on Deaf Ears | Zephras Isle 63.8 36.0 | Vayn Moongaze
do Mercy Falls on Deaf Ears | Zephras Isle 63.0 37.3
do Aid For The Refugees | Zephras Isle 58.4 32.7
do The Fate of a Loved One | Zephras Isle 57.0 29.4
accept Camping 101: Engineering #98285 | Zephras Isle 54.0 38.9 | Strange Hermit
do Camping 101: Engineering #98285 | Zephras Isle 54.0 38.9
turnin Camping 101: Engineering #98285 | Zephras Isle 54.0 38.9 | Strange Hermit
accept The Strange Hermit | Zephras Isle 54.0 38.9 | Strange Hermit
do The Strange Hermit | Zephras Isle 54.0 38.9
turnin The Strange Hermit | Zephras Isle 54.0 38.9 | Strange Hermit
accept Free the Hollows | Zephras Isle 54.0 38.9 | Strange Hermit
accept The Forest's Bounty | Zephras Isle 54.0 38.9 | Strange Hermit
do The Forest's Bounty | Zephras Isle 55.6 39.2
turnin Feathers for Binding | Zephras Isle 61.8 39.1 | Elegael Thornpaw
turnin Unwanted and Unworthy | Zephras Isle 61.8 39.1 | Elegael Thornpaw
turnin Tears of the Lady | Zephras Isle 61.8 39.1 | Elegael Thornpaw
accept The Ties That Bind | Zephras Isle 61.8 39.1 | Elegael Thornpaw
accept The Wounds of Betrayal | Zephras Isle 61.8 39.1 | Elegael Thornpaw
turnin Mercy Falls on Deaf Ears | Zephras Isle 63.8 36.0 | Vayn Moongaze
do The Wounds of Betrayal | Zephras Isle 64.5 34.7
do The Ties That Bind | Zephras Isle 65.5 36.3
turnin The Wounds of Betrayal | Zephras Isle 61.8 39.1 | Elegael Thornpaw
turnin The Ties That Bind | Zephras Isle 61.8 39.1 | Elegael Thornpaw
turnin Among the Faithful | Zephras Isle 45.7 45.5 | Constable Aonda
accept Havoc in the Highlands | Zephras Isle 45.7 45.5 | Constable Aonda
accept Stolen Supplies | Zephras Isle 45.2 45.2 | Danarii Bellowveil
accept The Western Watch | Zephras Isle 45.7 45.5 | Constable Aonda
do Havoc in the Highlands | Zephras Isle 49.0 53.8
do Stolen Supplies | Zephras Isle 49.5 54.8
do The Western Watch | Zephras Isle 42.3 62.0
turnin The Western Watch | Zephras Isle 42.3 62.0 | Peacekeeper Vaaniel
accept A Last Request | Zephras Isle 42.3 62.0 | Peacekeeper Vaaniel
do A Last Request | Zephras Isle 42.4 62.1
do WANTED: Vulgara the Insatiable | Zephras Isle 42.7 52.8
turnin Camping 101: Herbalism #97968 | Zephras Isle 43.0 43.5 | Halassa Fernbreeze
accept Taming the Beast #94007 | Zephras Isle 45.3 44.2 | Elayaa Easewind
turnin WANTED: Vulgara the Insatiable | Zephras Isle 45.2 45.2 | Danarii Bellowveil
turnin Havoc in the Highlands | Zephras Isle 45.7 45.5 | Constable Aonda
turnin Stolen Supplies | Zephras Isle 45.2 45.2 | Danarii Bellowveil
turnin A Last Request | Zephras Isle 45.7 45.5 | Constable Aonda
accept To Valanaar #92579 | Zephras Isle 45.7 45.5 | Constable Aonda
accept Deliver the Signet | Zephras Isle 45.7 45.5 | Constable Aonda
do Al'Aketh Assassins | Zephras Isle 55.5 60.2
turnin Al'Aketh Assassins | Zephras Isle 56.8 61.1 | Fendaal Windstone
turnin The Fate of the Den | Zephras Isle 64.0 75.1 | Lotheluum Starbreeze
turnin Aid For The Refugees | Zephras Isle 66.0 74.3 | Ealaane Nimbuswalker
turnin The Fate of a Loved One | Zephras Isle 66.0 74.3 | Ealaane Nimbuswalker
turnin Deliver the Signet | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
turnin To Valanaar #92579 | Zephras Isle 66.1 76.7 | Valennia Stormfist
accept Bugged | Zephras Isle 66.1 76.7 | Valennia Stormfist
accept The Grand Skyseer | Zephras Isle 66.1 76.7 | Valennia Stormfist
do Bugged | Zephras Isle 66.3 79.6
turnin The Grand Skyseer | Zephras Isle 59.2 79.8 | Ayessa Dawnsinger
accept The Broken Construct #93735 | Zephras Isle 59.2 79.8 | Ayessa Dawnsinger
accept Call of Fire #97243 | Zephras Isle 58.3 78.5 | Sessaria Skystride
accept Unwelcome Spirits | Zephras Isle 58.1 78.3 | Endaria Mistgaze
accept A Grand Adventure #92708 | Zephras Isle 59.2 79.8 | Ayessa Dawnsinger
do A Grand Adventure #92708 | Zephras Isle 59.2 79.8
turnin A Grand Adventure #92708 | Zephras Isle 59.2 79.8 | Ayessa Dawnsinger
turnin The Broken Construct #93735 | Zephras Isle 59.1 73.0 | Riaani Nightwind
accept The Broken Construct #93737 | Zephras Isle 59.1 73.0 | Riaani Nightwind
do The Broken Construct #93737 | Zephras Isle 59.1 73.0
do Unwelcome Spirits | Zephras Isle 57.6 33.2
do Free the Hollows | Zephras Isle 57.6 33.2
turnin The Forest's Bounty | Zephras Isle 54.0 38.9 | Strange Hermit
turnin Free the Hollows | Zephras Isle 54.0 38.9 | Strange Hermit
do The Skybreaker Bulwark | Zephras Isle 56.6 50.4
turnin The Broken Construct #93737 | Zephras Isle 59.1 73.0 | Riaani Nightwind
accept The Broken Construct #93738 | Zephras Isle 59.1 73.0 | Riaani Nightwind
turnin Unwelcome Spirits | Zephras Isle 58.1 78.3 | Endaria Mistgaze
turnin The Broken Construct #93738 | Zephras Isle 59.2 79.8 | Ayessa Dawnsinger
accept A Firm Response | Zephras Isle 59.2 79.8 | Ayessa Dawnsinger
turnin The Skybreaker Bulwark | Zephras Isle 59.9 72.9 | Seena Skybreaker
do A Firm Response | Zephras Isle 59.9 56.9
turnin Taming the Beast #94007 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
accept Taming the Beast #94978 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
turnin A Firm Response | Zephras Isle 59.2 79.8 | Ayessa Dawnsinger
accept Blood for Blood | Zephras Isle 59.2 79.8 | Ayessa Dawnsinger
accept In Service of Zephras #92871 | Zephras Isle 59.2 79.8 | Ayessa Dawnsinger
turnin Bugged | Zephras Isle 66.1 76.7 | Valennia Stormfist
turnin In Service of Zephras #92871 | Zephras Isle 66.1 76.7 | Valennia Stormfist
accept Tower Defense | Zephras Isle 66.1 76.7 | Valennia Stormfist
turnin Tower Defense | Zephras Isle 69.6 67.1 | Yorana Windyreed
accept Breaking the Breaker | Zephras Isle 69.6 67.1 | Yorana Windyreed
accept Disrupting Logistics | Zephras Isle 69.6 67.1 | Yorana Windyreed
do Breaking the Breaker | Zephras Isle 67.9 67.6
do Disrupting Logistics | Zephras Isle 67.9 67.6
turnin Breaking the Breaker | Zephras Isle 69.6 67.1 | Yorana Windyreed
turnin Disrupting Logistics | Zephras Isle 69.6 67.1 | Yorana Windyreed
accept Return to Valanaar | Zephras Isle 69.6 67.1 | Yorana Windyreed
turnin Return to Valanaar | Zephras Isle 66.1 76.7 | Valennia Stormfist
accept The High Elder's Request | Zephras Isle 66.1 76.7 | Valennia Stormfist
turnin The High Elder's Request | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
accept The Turncoat | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
do The Turncoat | Zephras Isle 56.2 60.6
turnin The Turncoat | Zephras Isle 56.3 59.2 | Dead Cultist
accept Unfortunate News | Zephras Isle 56.3 59.2 | Dead Cultist
turnin Unfortunate News | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
accept The Cult's True Plans | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
do The Cult's True Plans | Zephras Isle 66.2 76.5
turnin The Cult's True Plans | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
accept Desperate Times | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
do Desperate Times | Zephras Isle 66.1 76.7
turnin Desperate Times | Zephras Isle 66.1 76.7 | Valennia Stormfist
accept Prepare for Battle | Zephras Isle 66.1 76.7 | Valennia Stormfist
do Prepare for Battle | Zephras Isle 61.2 70.9
turnin Prepare for Battle | Zephras Isle 61.2 70.9 | Valennia Stormfist
accept Making Our Move | Zephras Isle 61.2 70.9 | Valennia Stormfist
do Blood for Blood | Zephras Isle 62.0 64.6
do Making Our Move | Zephras Isle 63.5 54.4
turnin Making Our Move | Zephras Isle 63.8 50.5 | Hyusaa Quickbreeze
accept The Inner Sanctum | Zephras Isle 63.8 50.5 | Hyusaa Quickbreeze
turnin The Inner Sanctum | Zephras Isle 65.2 50.4 | Valennia Stormfist
accept Confront Lorthuna #92646 | Zephras Isle 65.2 50.4 | Valennia Stormfist
do Confront Lorthuna #92646 | Zephras Isle 74.9 53.0
turnin The Great Ursera Spirit | Zephras Isle 69.8 61.7 | Urs'endris
accept Strength and Mercy | Zephras Isle 69.8 61.7 | Urs'endris
do Strength and Mercy | Zephras Isle 54.0 64.6
do Taming the Beast #94978 | Zephras Isle 53.4 77.8
turnin Call of Fire #97243 | Zephras Isle 51.2 86.2 | Olariaan Swiftburn
accept Call of Fire #97244 | Zephras Isle 51.2 86.2 | Olariaan Swiftburn
turnin Blood for Blood | Zephras Isle 59.2 79.8 | Ayessa Dawnsinger
turnin Confront Lorthuna #92646 | Zephras Isle 59.2 79.8 | Ayessa Dawnsinger
accept The Fate of Zephras #93836 | Zephras Isle 59.2 79.8 | Ayessa Dawnsinger
do The Fate of Zephras #93836 | Zephras Isle 66.2 76.5
turnin The Fate of Zephras #93836 | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
accept What Comes Next #93090 | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
turnin What Comes Next #93090 | Zephras Isle 59.2 79.8 | Ayessa Dawnsinger
accept The Earthen Ring | Zephras Isle 59.2 79.8 | Ayessa Dawnsinger
turnin Taming the Beast #94978 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
accept Taming the Beast #94979 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
do Taming the Beast #94979 | Zephras Isle 58.9 68.2
turnin Taming the Beast #94979 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
accept Taming the Beast #94013 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
do Taming the Beast #94013 | Zephras Isle 58.6 73.6
turnin Taming the Beast #94013 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
accept Training the Beast #94050 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
turnin Training the Beast #94050 | Zephras Isle 59.9 72.9 | Quel'dora Quickgale
do Call of Fire #97244 | Zephras Isle 64.4 63.7
turnin Strength and Mercy | Zephras Isle 69.8 61.7 | Urs'endris
turnin Call of Fire #97244 | Zephras Isle 51.2 86.2 | Olariaan Swiftburn
accept Call of Fire #97245 | Zephras Isle 51.2 86.2 | Olariaan Swiftburn
do Call of Fire #97245 | Zephras Isle 42.4 68.8
turnin Call of Fire #97245 | Zephras Isle 51.2 86.2 | Olariaan Swiftburn
accept Call of Fire #97257 | Zephras Isle 51.2 86.2 | Olariaan Swiftburn
do Call of Fire #97257 | Zephras Isle 51.2 85.9
turnin Call of Fire #97257 | Zephras Isle 58.3 78.5 | Sessaria Skystride
turnin The Earthen Ring | Mulgore 33.4 22.5 | Alaana Stormwalker
accept Your First Riding Galestrider | Zephras Isle 53.8 81.3 | Genn Fairweather
do Your First Riding Galestrider | Zephras Isle 53.7 81.3
turnin Your First Riding Galestrider | Zephras Isle 53.8 81.3 | Genn Fairweather
accept Learning to Ride #97205 | Zephras Isle 53.8 81.3 | Genn Fairweather
do Learning to Ride #97205 | Zephras Isle 53.8 81.3
turnin Learning to Ride #97205 | Zephras Isle 53.8 81.3 | Genn Fairweather
accept Swift as the Wind #99203 | Zephras Isle 53.8 81.3 | Genn Fairweather
do Swift as the Wind #99203 | Zephras Isle 53.8 81.3
turnin Swift as the Wind #99203 | Zephras Isle 53.8 81.3 | Genn Fairweather
accept An Epic Ride #99216 | Zephras Isle 53.8 81.3 | Genn Fairweather
do An Epic Ride #99216 | Zephras Isle 54.0 80.7
turnin An Epic Ride #99216 | Zephras Isle 53.8 81.3 | Genn Fairweather
]==] },
{ name = "Riverglades 37-44 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Riverglades (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Stuff 'Em and Stick 'Em | Riverglades 66.2 79.6 | Ember Bladewhisper
accept Curious Trinkets | Riverglades 66.8 81.1 | Ashe Amberhall
accept My Kingdom for a Horse | Riverglades 66.7 81.0 | Demar Brant
accept Saving Sunnyglade | Riverglades 66.7 81.0 | Demar Brant
accept Scraps of Knowledge | Riverglades 66.8 81.1 | Ashe Amberhall
accept Love Thy Neighbor | Riverglades 64.6 82.9 | Cassandra Wheeler
accept Foreman's Plight | Riverglades 63.4 80.6 | Bertrand Ironbrow
accept Bats in the Belfry | Riverglades 61.8 83.1 | Sister Rowland
do Bats in the Belfry | Riverglades 60.8 85.3
do Stuff 'Em and Stick 'Em | Riverglades 54.7 75.3
turnin My Kingdom for a Horse | Riverglades 54.9 73.0 | Benjy Wheeler
accept Foal Play | Riverglades 54.9 73.0 | Benjy Wheeler
accept Freshwater Fiends | Riverglades 54.9 73.0 | Benjy Wheeler
do Foal Play | Riverglades 54.1 78.1
do Freshwater Fiends | Riverglades 52.1 81.2
accept Eyes for the Watchman | Riverglades 43.4 82.4 | Eleanor Holmsby
accept Hats Off | Riverglades 43.3 82.7 | Robbie Holmsby
accept Snargl's Snout #94679 | Riverglades 39.6 74.7 | Cedric Dalton
accept Gnoll Infestation #94678 | Riverglades 39.6 74.7 | Cedric Dalton
accept If a Tree Falls, and No One Hears... | Riverglades 46.1 71.0 | Curly
turnin Love Thy Neighbor | Riverglades 41.2 62.9 | Halligan Turner
turnin If a Tree Falls, and No One Hears... | Riverglades 41.4 64.5 | Hurley
accept Stolen Saws | Riverglades 41.2 62.9 | Halligan Turner
accept Unsavory Plant Food | Riverglades 41.2 62.9 | Halligan Turner
accept Helping Hands | Riverglades 41.4 64.5 | Hurley
do Unsavory Plant Food | Riverglades 42.2 64.9
do Hats Off | Riverglades 49.3 78.7
do Helping Hands | Riverglades 46.1 71.0
do Scraps of Knowledge | Riverglades 45.4 55.9
do Saving Sunnyglade | Riverglades 45.6 54.2
do Curious Trinkets | Riverglades 45.6 52.1
accept Biting the Hand #94961 | Riverglades 47.3 51.4 | Fuzzle
do Biting the Hand #94961 | Riverglades 46.1 50.9
accept Abominable Magics | Riverglades 47.7 47.3 | Apprentice Claire
accept Indiscriminate Purge | Riverglades 47.7 47.3 | Apprentice Claire
do Abominable Magics | Riverglades 48.9 48.7
do Indiscriminate Purge | Riverglades 48.9 48.7
turnin Biting the Hand #94961 | Riverglades 47.3 51.4 | Fuzzle
accept Biting the Hand #94963 | Riverglades 47.3 51.4 | Fuzzle
turnin Abominable Magics | Riverglades 47.7 47.3 | Apprentice Claire
turnin Indiscriminate Purge | Riverglades 47.7 47.3 | Apprentice Claire
accept Cut Off the Heads | Riverglades 47.7 47.3 | Apprentice Claire
accept What We Lost | Riverglades 52.8 42.4 | Farmer Elbrim
do What We Lost | Riverglades 48.4 44.1
turnin What We Lost | Riverglades 52.8 42.4 | Farmer Elbrim
accept All That's Left | Riverglades 52.8 42.4 | Farmer Elbrim
do All That's Left | Riverglades 53.0 44.8
turnin All That's Left | Riverglades 52.8 42.4 | Farmer Elbrim
do Foreman's Plight | Riverglades 51.2 57.2
turnin Foal Play | Riverglades 54.9 73.0 | Benjy Wheeler
turnin Freshwater Fiends | Riverglades 54.9 73.0 | Benjy Wheeler
accept Coyote Huntin' | Riverglades 54.9 73.0 | Benjy Wheeler
accept Wheeler's Fleeing Steeds | Riverglades 54.9 73.0 | Benjy Wheeler
turnin Wheeler's Fleeing Steeds | Riverglades 53.7 66.3 | Lost Horse
accept Rescue Roundup | Riverglades 53.7 66.3 | Lost Horse
do Rescue Roundup | Riverglades 55.1 73.0
turnin Bats in the Belfry | Riverglades 61.8 83.1 | Sister Rowland
accept Keeping the Light On | Riverglades 61.8 83.1 | Sister Rowland
do Keeping the Light On | Riverglades 62.2 86.0
turnin Keeping the Light On | Riverglades 61.8 83.1 | Sister Rowland
accept In Memoriam | Riverglades 61.8 83.1 | Sister Rowland
do In Memoriam | Riverglades 61.7 83.6
accept Key Ingredients #94981 | Riverglades 64.5 82.0 | Alphonse Dumas
accept WANTED: Ghostmaw #95991 | Riverglades 65.6 80.8 | WANTED!
turnin Stuff 'Em and Stick 'Em | Riverglades 66.2 79.6 | Ember Bladewhisper
turnin Scraps of Knowledge | Riverglades 66.8 81.1 | Ashe Amberhall
turnin Curious Trinkets | Riverglades 66.8 81.1 | Ashe Amberhall
turnin Saving Sunnyglade | Riverglades 66.7 81.0 | Demar Brant
accept Out in the Field | Riverglades 66.7 81.0 | Demar Brant
accept Wound Dressings | Riverglades 65.6 79.0 | Brother Lowley
accept A Small Favor | Riverglades 66.8 81.1 | Ashe Amberhall
accept The Western Front | Riverglades 66.7 81.0 | Demar Brant
accept WANTED: Blademaster Kaijo | Riverglades 65.9 81.1 | Wanted
turnin Foreman's Plight | Riverglades 63.4 80.6 | Bertrand Ironbrow
accept High Stakes | Riverglades 63.4 80.6 | Bertrand Ironbrow
accept Apple of My Eye | Riverglades 63.8 82.2 | Tessa Dawnbright
do Apple of My Eye | Riverglades 65.3 83.5
turnin Apple of My Eye | Riverglades 63.8 82.2 | Tessa Dawnbright
accept Fit for a Princess | Riverglades 63.8 82.2 | Tessa Dawnbright
do Fit for a Princess | Riverglades 55.2 82.2
do Coyote Huntin' | Riverglades 54.9 84.9
turnin Fit for a Princess | Riverglades 63.8 82.2 | Tessa Dawnbright
accept Stepped Out | Riverglades 63.8 82.2 | Tessa Dawnbright
turnin Rescue Roundup | Riverglades 54.9 73.0 | Benjy Wheeler
turnin Coyote Huntin' | Riverglades 54.9 73.0 | Benjy Wheeler
do WANTED: Ghostmaw #95991 | Riverglades 50.8 68.0
accept A Fur Trade | Riverglades 59.5 64.0 | Watcher Cornelius
accept Hunting the Hunters | Riverglades 59.5 64.0 | Watcher Cornelius
do Hunting the Hunters | Riverglades 59.2 62.8
do A Fur Trade | Riverglades 57.2 56.0
accept A Feast for Buzzards #95983 | Riverglades 61.6 58.8 | Picked Carcass
turnin Hunting the Hunters | Riverglades 59.5 64.0 | Watcher Cornelius
accept Preventative Measures | Riverglades 59.5 64.0 | Watcher Cornelius
turnin A Fur Trade | Riverglades 59.5 64.0 | Watcher Cornelius
accept A Few Furs for Friz | Riverglades 59.5 64.0 | Watcher Cornelius
accept Rog'mar Supplies | Riverglades 59.5 64.0 | Watcher Cornelius
turnin Out in the Field | Riverglades 59.5 64.0 | Watcher Cornelius
accept In Need of Relief | Riverglades 59.5 64.0 | Watcher Cornelius
turnin A Feast for Buzzards #95983 | Riverglades 59.5 64.0 | Watcher Cornelius
accept Song of the Strider #95984 | Riverglades 59.5 64.0 | Watcher Cornelius
do Song of the Strider #95984 | Riverglades 59.4 61.6
accept Terrors From the Deep | Riverglades 72.3 61.9 | Painted Hide
accept WANTED: Old Rot-Chum | Riverglades 78.5 53.9 | WANTED!
turnin Terrors From the Deep | Riverglades 80.0 52.5 | Argo Brinewhistle
accept Saltwater Savages | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
do Saltwater Savages | Riverglades 74.9 62.5
turnin Saltwater Savages | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
accept A Taste of the Sea | Riverglades 79.0 54.2 | Fimbo Greasemitz
do A Taste of the Sea | Riverglades 79.7 49.2
turnin A Taste of the Sea | Riverglades 79.0 54.2 | Fimbo Greasemitz
accept WANTED: Trapclaw | Riverglades 78.5 53.9 | WANTED!
do WANTED: Trapclaw | Riverglades 84.4 51.2
turnin WANTED: Trapclaw | Riverglades 79.0 54.2 | Fimbo Greasemitz
accept Unfriendly Competition | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
do Unfriendly Competition | Riverglades 83.6 46.5
turnin Unfriendly Competition | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
accept It Takes Guts | Riverglades 80.0 52.5 | Argo Brinewhistle
do It Takes Guts | Riverglades 79.7 49.2
turnin In Need of Relief | Riverglades 68.5 12.8 | Dunston Willis
accept An Ogre's Captive | Riverglades 68.5 12.8 | Dunston Willis
do An Ogre's Captive | Riverglades 67.2 18.6
turnin An Ogre's Captive | Riverglades 68.5 12.8 | Dunston Willis
accept Dunston Checks Out | Riverglades 68.5 12.8 | Dunston Willis
do Dunston Checks Out | Riverglades 67.0 29.7
do Preventative Measures | Riverglades 63.0 37.2
do Rog'mar Supplies | Riverglades 59.8 38.8
do WANTED: Blademaster Kaijo | Riverglades 60.2 41.0
turnin Song of the Strider #95984 | Riverglades 59.5 64.0 | Watcher Cornelius
accept King of the Wild Plains #95986 | Riverglades 59.5 64.0 | Watcher Cornelius
turnin Dunston Checks Out | Riverglades 59.5 64.0 | Watcher Cornelius
turnin Preventative Measures | Riverglades 59.5 64.0 | Watcher Cornelius
turnin Rog'mar Supplies | Riverglades 59.5 64.0 | Watcher Cornelius
accept The Rog'mar Situation | Riverglades 59.5 64.0 | Watcher Cornelius
do King of the Wild Plains #95986 | Riverglades 59.4 53.9
accept Gaseous Gold | Riverglades 68.2 48.6 | Sleebo Fizzlespout
do Gaseous Gold | Riverglades 63.2 57.5
turnin Gaseous Gold | Riverglades 68.2 48.6 | Sleebo Fizzlespout
accept Rock 'em and Sock 'em | Riverglades 68.2 48.6 | Sleebo Fizzlespout
do Rock 'em and Sock 'em | Riverglades 68.2 48.7
turnin Rock 'em and Sock 'em | Riverglades 68.2 48.6 | Sleebo Fizzlespout
turnin A Few Furs for Friz | Riverglades 77.1 52.9 | Friz Frazzlespark
accept Frazzlespark's Crate #95059 | Riverglades 77.1 52.9 | Friz Frazzlespark
accept From Port to Port | Riverglades 77.1 52.9 | Friz Frazzlespark
accept Smuggler's Paradise | Riverglades 77.1 52.9 | Friz Frazzlespark
turnin It Takes Guts | Riverglades 80.0 52.5 | Argo Brinewhistle
accept The Monster Surfaces | Riverglades 80.0 52.5 | Argo Brinewhistle
do WANTED: Old Rot-Chum | Riverglades 77.2 72.8
do The Monster Surfaces | Riverglades 74.4 72.6
turnin The Monster Surfaces | Riverglades 80.0 52.5 | Argo Brinewhistle
turnin Stepped Out | Riverglades 78.8 54.2 | Gray Dawnbright
accept Goes Down Smooth | Riverglades 78.8 54.0 | Innkeeper Zizplink
turnin WANTED: Old Rot-Chum | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
accept A Blast Ye Scurvy Dogs! | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
accept Unchecked Expansion | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
do Goes Down Smooth | Riverglades 78.4 55.0
do Unchecked Expansion | Riverglades 79.2 39.7
do A Blast Ye Scurvy Dogs! | Riverglades 78.5 36.0
do Smuggler's Paradise | Riverglades 83.6 46.3
turnin Smuggler's Paradise | Riverglades 77.1 52.9 | Friz Frazzlespark
accept Smuggler's Special | Riverglades 77.1 52.9 | Friz Frazzlespark
turnin Unchecked Expansion | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
turnin A Blast Ye Scurvy Dogs! | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
accept See Ya, Scallywags! | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
accept Admiral Lamora | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
turnin Smuggler's Special | Riverglades 91.3 39.7 | Captain Bentcoin
accept Smuggler's Bargain | Riverglades 91.2 39.8 | Captain Haynes
do See Ya, Scallywags! | Riverglades 90.9 39.4
do Admiral Lamora | Riverglades 90.5 29.2
turnin See Ya, Scallywags! | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
turnin Admiral Lamora | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
turnin Goes Down Smooth | Riverglades 78.8 54.0 | Innkeeper Zizplink
accept Drink Up! | Riverglades 78.8 54.0 | Innkeeper Zizplink
turnin Drink Up! | Riverglades 78.8 54.2 | Gray Dawnbright
accept Her World | Riverglades 78.8 54.2 | Gray Dawnbright
turnin Smuggler's Bargain | Riverglades 77.1 52.9 | Friz Frazzlespark
accept I Know a Guy | Riverglades 77.1 52.9 | Friz Frazzlespark
accept Shipping and Handling #95296 | Riverglades 77.1 52.9 | Friz Frazzlespark
do Her World | Riverglades 74.7 51.4
do Key Ingredients #94981 | Elwynn Forest 41.2 69.9
do Wound Dressings | Hillsbrad Foothills 43.5 30.2
turnin I Know a Guy | Stranglethorn Vale 27.4 74.1 | Caravaneer Ruzzgot
turnin Unsavory Plant Food | Riverglades 41.2 62.9 | Halligan Turner
turnin Helping Hands | Riverglades 41.2 62.9 | Halligan Turner
accept From Seed to Sprout | Riverglades 41.2 62.9 | Halligan Turner
do High Stakes | Riverglades 41.1 64.8
do From Seed to Sprout | Riverglades 38.2 63.3
do Gnoll Infestation #94678 | Riverglades 31.8 62.1
accept Clear 'em Out | Riverglades 30.2 69.1 | Gelinda Coppergleam
accept Proof of Profit | Riverglades 30.2 69.1 | Gelinda Coppergleam
do Clear 'em Out | Riverglades 30.0 68.7
do Proof of Profit | Riverglades 30.1 73.3
turnin Clear 'em Out | Riverglades 30.2 69.1 | Gelinda Coppergleam
turnin Proof of Profit | Riverglades 30.2 69.1 | Gelinda Coppergleam
accept The Lost Scout | Riverglades 23.7 67.8 | Scout Bolain
do Snargl's Snout #94679 | Riverglades 16.0 73.2
do Stolen Saws | Riverglades 20.9 64.8
do A Small Favor | Riverglades 26.6 47.8
turnin The Western Front | Riverglades 30.7 49.1 | Sergeant Riftan
accept A Miner Problem | Riverglades 30.7 49.1 | Sergeant Riftan
accept Carving a Path #94889 | Riverglades 30.7 49.1 | Sergeant Riftan
accept No Soldier Left Behind | Riverglades 30.7 49.1 | Sergeant Riftan
do Carving a Path #94889 | Riverglades 30.1 48.8
do No Soldier Left Behind | Riverglades 28.6 45.2
do A Miner Problem | Riverglades 26.5 35.6
turnin Carving a Path #94889 | Riverglades 30.7 49.1 | Sergeant Riftan
turnin No Soldier Left Behind | Riverglades 30.7 49.1 | Sergeant Riftan
accept Bring Me His Head #94890 | Riverglades 30.7 49.1 | Sergeant Riftan
turnin A Miner Problem | Riverglades 30.7 49.1 | Sergeant Riftan
do Bring Me His Head #94890 | Riverglades 26.0 44.2
turnin Bring Me His Head #94890 | Riverglades 30.7 49.1 | Sergeant Riftan
accept Twilight Mementos | Riverglades 30.7 49.1 | Sergeant Riftan
accept News to Farholde | Riverglades 30.7 49.1 | Sergeant Riftan
do Biting the Hand #94963 | Riverglades 41.6 47.7
turnin Biting the Hand #94963 | Riverglades 41.6 47.7 | Fuzzle's Treasure
do Cut Off the Heads | Riverglades 44.8 51.2
turnin Cut Off the Heads | Riverglades 47.7 47.3 | Apprentice Claire
accept An Unsettling Discovery | Riverglades 47.7 47.3 | Apprentice Claire
turnin From Seed to Sprout | Riverglades 41.2 62.9 | Halligan Turner
turnin Stolen Saws | Riverglades 41.2 62.9 | Halligan Turner
turnin Snargl's Snout #94679 | Riverglades 39.6 74.7 | Cedric Dalton
turnin Gnoll Infestation #94678 | Riverglades 39.6 74.7 | Cedric Dalton
turnin The Lost Scout | Riverglades 39.6 74.7 | Cedric Dalton
accept Southern Watch Gnoll Report | Riverglades 39.6 74.7 | Cedric Dalton
turnin Eyes for the Watchman | Riverglades 36.4 75.8 | Watcher Fredericks
turnin Hats Off | Riverglades 43.3 82.7 | Robbie Holmsby
turnin WANTED: Ghostmaw #95991 | Riverglades 63.5 85.1 | Wheatley
turnin Her World | Riverglades 63.8 82.2 | Tessa Dawnbright
turnin High Stakes | Riverglades 63.4 80.6 | Bertrand Ironbrow
turnin Key Ingredients #94981 | Riverglades 64.5 82.0 | Alphonse Dumas
accept Eye of Mugg #94982 | Riverglades 66.7 81.0 | Demar Brant
accept Saving Marshal Ryan | Riverglades 66.7 81.0 | Demar Brant
turnin Frazzlespark's Crate #95059 | Riverglades 66.7 81.0 | Demar Brant
turnin The Rog'mar Situation | Riverglades 66.7 81.0 | Demar Brant
turnin News to Farholde | Riverglades 66.8 81.1 | Ashe Amberhall
turnin An Unsettling Discovery | Riverglades 66.8 81.1 | Ashe Amberhall
turnin A Small Favor | Riverglades 66.8 81.1 | Ashe Amberhall
accept Tome of Twilight #94984 | Riverglades 66.8 81.1 | Ashe Amberhall
accept The Twilight Threat | Riverglades 66.7 81.0 | Demar Brant
turnin Southern Watch Gnoll Report | Riverglades 66.7 81.0 | Demar Brant
turnin WANTED: Blademaster Kaijo | Riverglades 66.2 79.6 | Ember Bladewhisper
turnin Wound Dressings | Riverglades 65.6 79.0 | Brother Lowley
accept Doctor's Orderly | Riverglades 65.6 79.0 | Brother Lowley
do Doctor's Orderly | Riverglades 65.4 79.2
turnin Doctor's Orderly | Riverglades 65.6 79.0 | Brother Lowley
accept Clerical Quarantine | Riverglades 65.6 79.0 | Brother Lowley
turnin In Memoriam | Riverglades 61.8 83.1 | Sister Rowland
turnin Clerical Quarantine | Riverglades 61.8 83.1 | Sister Rowland
accept Something's in the Water | Riverglades 61.8 83.1 | Sister Rowland
turnin King of the Wild Plains #95986 | Riverglades 59.5 64.0 | Watcher Cornelius
do Something's in the Water | Riverglades 62.0 56.3
turnin Something's in the Water | Riverglades 61.8 83.1 | Sister Rowland
accept Upstream Contamination | Riverglades 61.8 83.1 | Sister Rowland
do Upstream Contamination | Riverglades 59.5 30.4
turnin Upstream Contamination | Riverglades 61.8 83.1 | Sister Rowland
turnin The Twilight Threat | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
turnin From Port to Port | Feralas 31.0 43.1 | Mardrack Greenwell
turnin Shipping and Handling #95296 | Tanaris 67.6 23.2 | Wharfmaster Steamfizzle
do Saving Marshal Ryan | Riverglades 26.2 40.8
turnin Saving Marshal Ryan | Riverglades 26.2 40.8 | Marshal Ryan
accept Dying Wish | Riverglades 26.2 40.8 | Marshal Ryan
accept Lingering Essence | Riverglades 30.7 49.1 | Sergeant Riftan
do Tome of Twilight #94984 | Riverglades 37.4 37.3
do Twilight Mementos | Riverglades 37.4 37.3
do Eye of Mugg #94982 | Riverglades 37.4 37.3
turnin Twilight Mementos | Riverglades 30.7 49.1 | Sergeant Riftan
turnin Eye of Mugg #94982 | Riverglades 66.7 81.0 | Demar Brant
turnin Dying Wish | Riverglades 66.7 81.0 | Demar Brant
accept Delivering Closure | Riverglades 66.7 81.0 | Demar Brant
turnin Tome of Twilight #94984 | Riverglades 66.8 81.1 | Ashe Amberhall
turnin Lingering Essence | Riverglades 66.8 81.1 | Ashe Amberhall
accept Curios of Curiosity | Riverglades 66.8 81.1 | Ashe Amberhall
turnin Curios of Curiosity | Riverglades 66.2 83.4 | Melanie Sable
# From here on it's outside Riverglades: do these on your way out.
turnin Delivering Closure | Stormwind City 50.1 51.6 | Abigail Lawson
]==] },
{ name = "Riverglades 36-44 quests (Horde)", faction = "H", text = [==[
# Zone guide for Riverglades (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept A Message in Blood | Riverglades 59.4 45.6 | Krom'rosh
do A Message in Blood | Riverglades 46.0 76.0
turnin A Message in Blood | Riverglades 59.4 45.6 | Krom'rosh
accept Food for the Taking | Riverglades 59.4 45.6 | Krom'rosh
accept Borrowed Blades | Riverglades 59.9 46.0 | Kreza Darkthorn
accept Fetch 'n' Fletch | Riverglades 58.1 45.3 | Tan'jani
accept Feathers for Fletching | Riverglades 60.5 47.9 | Neza Bloodsnout
accept Gaseous Gold | Riverglades 68.2 48.6 | Sleebo Fizzlespout
do Feathers for Fletching | Riverglades 64.6 53.2
do Gaseous Gold | Riverglades 63.2 57.5
accept A Feast for Buzzards #96103 | Riverglades 61.6 58.8 | Picked Carcass
accept Biting the Hand #94961 | Riverglades 47.3 51.4 | Fuzzle
do Biting the Hand #94961 | Riverglades 46.1 50.9
turnin Biting the Hand #94961 | Riverglades 47.3 51.4 | Fuzzle
accept Biting the Hand #94963 | Riverglades 47.3 51.4 | Fuzzle
do Biting the Hand #94963 | Riverglades 41.6 47.7
turnin Biting the Hand #94963 | Riverglades 41.6 47.7 | Fuzzle's Treasure
do Borrowed Blades | Riverglades 43.1 56.9
do Fetch 'n' Fletch | Riverglades 40.3 60.6
do Food for the Taking | Riverglades 46.3 81.8
turnin Fetch 'n' Fletch | Riverglades 58.1 45.3 | Tan'jani
turnin Food for the Taking | Riverglades 59.4 45.6 | Krom'rosh
accept A Gift From Our Enemies | Riverglades 59.4 45.6 | Krom'rosh
accept Show Them How It's Done | Riverglades 59.4 45.6 | Krom'rosh
accept Stick 'Em | Riverglades 58.1 45.3 | Tan'jani
turnin A Gift From Our Enemies | Riverglades 58.6 44.6 | Gorg
accept A Serving of Strength | Riverglades 58.6 44.6 | Gorg
do Stick 'Em | Riverglades 58.3 42.9
do A Serving of Strength | Riverglades 57.3 41.6
turnin Stick 'Em | Riverglades 58.1 45.3 | Tan'jani
turnin A Serving of Strength | Riverglades 58.6 44.6 | Gorg
turnin Feathers for Fletching | Riverglades 60.5 47.9 | Neza Bloodsnout
turnin A Feast for Buzzards #96103 | Riverglades 60.5 47.9 | Neza Bloodsnout
turnin Borrowed Blades | Riverglades 59.9 46.0 | Kreza Darkthorn
accept The Goblin Trader | Riverglades 59.9 46.0 | Kreza Darkthorn
accept Song of the Strider #96104 | Riverglades 60.5 47.9 | Neza Bloodsnout
accept Poison Tips | Riverglades 60.5 47.9 | Neza Bloodsnout
do Song of the Strider #96104 | Riverglades 62.6 50.7
do Poison Tips | Riverglades 62.4 54.0
turnin Song of the Strider #96104 | Riverglades 60.5 47.9 | Neza Bloodsnout
accept King of the Wild Plains #96105 | Riverglades 60.5 47.9 | Neza Bloodsnout
turnin Poison Tips | Riverglades 60.5 47.9 | Neza Bloodsnout
accept A Hunter's Quiver | Riverglades 60.5 47.9 | Neza Bloodsnout
do A Hunter's Quiver | Riverglades 59.5 49.0
turnin A Hunter's Quiver | Riverglades 60.5 47.9 | Neza Bloodsnout
accept Snargl's Snout #94533 | Riverglades 60.5 47.9 | Neza Bloodsnout
accept WANTED: Ghostmaw #95992 | Riverglades 59.5 47.0 | WANTED!
accept Key Ingredients #94974 | Riverglades 59.9 46.0 | Kreza Darkthorn
accept Bristle Hills Bandits | Riverglades 59.9 46.0 | Kreza Darkthorn
accept Gnoll Infestation #94532 | Riverglades 60.5 47.9 | Neza Bloodsnout
accept Terrors From the Deep | Riverglades 72.3 61.9 | Painted Hide
turnin The Goblin Trader | Riverglades 77.1 52.9 | Friz Frazzlespark
accept Frazzlespark's Crate #95062 | Riverglades 77.1 52.9 | Friz Frazzlespark
accept Smuggler's Paradise | Riverglades 77.1 52.9 | Friz Frazzlespark
accept WANTED: Old Rot-Chum | Riverglades 78.5 53.9 | WANTED!
accept A Taste of the Sea | Riverglades 79.0 54.2 | Fimbo Greasemitz
accept Saltwater Savages | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
accept WANTED: Trapclaw | Riverglades 78.5 53.9 | WANTED!
accept Unfriendly Competition | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
do WANTED: Trapclaw | Riverglades 84.4 51.2
do Smuggler's Paradise | Riverglades 83.6 46.3
do Unfriendly Competition | Riverglades 83.6 46.5
do A Taste of the Sea | Riverglades 79.7 49.2
do Saltwater Savages | Riverglades 74.9 62.5
turnin A Taste of the Sea | Riverglades 79.0 54.2 | Fimbo Greasemitz
turnin Saltwater Savages | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
turnin WANTED: Trapclaw | Riverglades 79.0 54.2 | Fimbo Greasemitz
turnin Unfriendly Competition | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
accept A Blast Ye Scurvy Dogs! | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
accept Unchecked Expansion | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
do Unchecked Expansion | Riverglades 79.2 39.7
do A Blast Ye Scurvy Dogs! | Riverglades 78.5 36.0
accept Jom-jom's Escape | Riverglades 73.4 24.7 | Jom-jom
accept Drive Them Back | Riverglades 70.7 28.1 | Na'zok
accept Paletusk Harvesting | Riverglades 70.7 28.1 | Na'zok
do Drive Them Back | Riverglades 69.5 36.5
turnin Gaseous Gold | Riverglades 68.2 48.6 | Sleebo Fizzlespout
accept Rock 'em and Sock 'em | Riverglades 68.2 48.6 | Sleebo Fizzlespout
do Rock 'em and Sock 'em | Riverglades 68.2 48.7
turnin Rock 'em and Sock 'em | Riverglades 68.2 48.6 | Sleebo Fizzlespout
do King of the Wild Plains #96105 | Riverglades 59.4 53.9
do Show Them How It's Done | Riverglades 52.6 68.5
accept Clear 'em Out | Riverglades 30.2 69.1 | Gelinda Coppergleam
accept Proof of Profit | Riverglades 30.2 69.1 | Gelinda Coppergleam
do Clear 'em Out | Riverglades 30.0 68.7
do Proof of Profit | Riverglades 30.1 73.3
do Snargl's Snout #94533 | Riverglades 16.0 73.2
turnin Clear 'em Out | Riverglades 30.2 69.1 | Gelinda Coppergleam
turnin Proof of Profit | Riverglades 30.2 69.1 | Gelinda Coppergleam
do Gnoll Infestation #94532 | Riverglades 31.8 62.1
do Bristle Hills Bandits | Riverglades 31.3 61.6
turnin Frazzlespark's Crate #95062 | Riverglades 59.4 45.6 | Krom'rosh
turnin Show Them How It's Done | Riverglades 59.4 45.6 | Krom'rosh
turnin Bristle Hills Bandits | Riverglades 59.9 46.0 | Kreza Darkthorn
accept Encroaching Twilight | Riverglades 59.5 44.0 | Tran'gul
accept Twilight Missives | Riverglades 59.5 44.0 | Tran'gul
do WANTED: Ghostmaw #95992 | Riverglades 58.5 42.2
do Encroaching Twilight | Riverglades 52.7 45.1
do Twilight Missives | Riverglades 49.9 47.3
turnin Encroaching Twilight | Riverglades 59.5 44.0 | Tran'gul
turnin Twilight Missives | Riverglades 59.5 44.0 | Tran'gul
accept Digging for Answers | Riverglades 59.5 44.0 | Tran'gul
turnin WANTED: Ghostmaw #95992 | Riverglades 58.1 45.3 | Tan'jani
accept On the Other Side | Riverglades 58.1 45.3 | Tan'jani
do Digging for Answers | Riverglades 50.0 47.0
turnin Digging for Answers | Riverglades 50.0 47.0 | Clubtoe
accept Sickening Lights | Riverglades 50.0 47.0 | Clubtoe
accept The Purple Ones #95417 | Riverglades 50.0 47.0 | Clubtoe
turnin The Purple Ones #95417 | Riverglades 48.0 48.0 | Twilight Brute
accept The Purple Ones #95601 | Riverglades 48.0 48.0 | Twilight Brute
do Sickening Lights | Riverglades 48.2 49.9
do The Purple Ones #95601 | Riverglades 48.4 49.8
turnin Sickening Lights | Riverglades 50.0 47.0 | Clubtoe
turnin The Purple Ones #95601 | Riverglades 50.0 47.0 | Clubtoe
accept Twilight No More! | Riverglades 50.0 47.0 | Clubtoe
do Twilight No More! | Riverglades 44.8 51.2
turnin Twilight No More! | Riverglades 50.0 47.0 | Clubtoe
accept Spread the Word | Riverglades 50.0 47.0 | Clubtoe
accept WANTED: Scoutmaster Vargas | Riverglades 59.6 47.0 | Wanted
turnin King of the Wild Plains #96105 | Riverglades 60.5 47.9 | Neza Bloodsnout
turnin Snargl's Snout #94533 | Riverglades 60.5 47.9 | Neza Bloodsnout
turnin Gnoll Infestation #94532 | Riverglades 60.5 47.9 | Neza Bloodsnout
turnin Smuggler's Paradise | Riverglades 77.1 52.9 | Friz Frazzlespark
accept Smuggler's Special | Riverglades 77.1 52.9 | Friz Frazzlespark
turnin Terrors From the Deep | Riverglades 80.0 52.5 | Argo Brinewhistle
turnin Unchecked Expansion | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
turnin A Blast Ye Scurvy Dogs! | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
accept It Takes Guts | Riverglades 80.0 52.5 | Argo Brinewhistle
accept See Ya, Scallywags! | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
accept Admiral Lamora | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
do It Takes Guts | Riverglades 79.7 49.2
do Admiral Lamora | Riverglades 90.6 30.3
do See Ya, Scallywags! | Riverglades 88.3 25.8
turnin Smuggler's Special | Riverglades 91.3 39.7 | Captain Bentcoin
accept Smuggler's Bargain | Riverglades 91.2 39.8 | Captain Haynes
turnin It Takes Guts | Riverglades 80.0 52.5 | Argo Brinewhistle
turnin See Ya, Scallywags! | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
turnin Admiral Lamora | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
accept The Monster Surfaces | Riverglades 80.0 52.5 | Argo Brinewhistle
turnin Smuggler's Bargain | Riverglades 77.1 52.9 | Friz Frazzlespark
accept I Know a Guy | Riverglades 77.1 52.9 | Friz Frazzlespark
accept Shipping and Handling #95296 | Riverglades 77.1 52.9 | Friz Frazzlespark
do The Monster Surfaces | Riverglades 74.4 72.6
do WANTED: Old Rot-Chum | Riverglades 77.2 72.8
turnin WANTED: Old Rot-Chum | Riverglades 79.4 52.7 | Wharfmaster Whizzbuzz
turnin The Monster Surfaces | Riverglades 80.0 52.5 | Argo Brinewhistle
do Key Ingredients #94974 | Elwynn Forest 41.2 69.9
do Paletusk Harvesting | Loch Modan 38.5 36.1
turnin I Know a Guy | Stranglethorn Vale 27.4 74.1 | Caravaneer Ruzzgot
turnin Key Ingredients #94974 | Riverglades 59.9 46.0 | Kreza Darkthorn
turnin Spread the Word | Riverglades 59.5 44.0 | Tran'gul
accept Land of Giants | Riverglades 59.5 44.0 | Tran'gul
turnin Drive Them Back | Riverglades 70.7 28.1 | Na'zok
turnin Paletusk Harvesting | Riverglades 70.7 28.1 | Na'zok
do Jom-jom's Escape | Riverglades 64.6 14.8
turnin Land of Giants | Riverglades 64.5 14.7 | Clugfist
accept Unworthy Champion | Riverglades 64.5 14.7 | Clugfist
accept Might Makes Right | Riverglades 64.5 14.7 | Clugfist
turnin Jom-jom's Escape | Riverglades 64.5 14.7 | Clugfist
do Might Makes Right | Riverglades 73.3 24.8
do Unworthy Champion | Riverglades 73.9 26.7
turnin Unworthy Champion | Riverglades 64.5 14.7 | Clugfist
turnin Might Makes Right | Riverglades 64.5 14.7 | Clugfist
accept Clugfist's Decree | Riverglades 64.5 14.7 | Clugfist
accept Bloodmaster's Ring #94668 | Riverglades 64.5 14.7 | Clugfist
turnin Bloodmaster's Ring #94668 | Riverglades 65.6 21.3 | Jezap Jinglesprocket
accept Pay to Play | Riverglades 65.6 21.3 | Jezap Jinglesprocket
turnin Pay to Play | Riverglades 65.6 21.3 | Jezap Jinglesprocket
accept Bloodmaster's Ring #94670 | Riverglades 65.6 21.3 | Jezap Jinglesprocket
do Bloodmaster's Ring #94670 | Riverglades 65.4 19.7
turnin Bloodmaster's Ring #94670 | Riverglades 65.6 21.3 | Jezap Jinglesprocket
accept Bloodmaster's Ring #94739 | Riverglades 65.6 21.3 | Jezap Jinglesprocket
do Bloodmaster's Ring #94739 | Riverglades 65.4 19.7
turnin Bloodmaster's Ring #94739 | Riverglades 65.6 21.3 | Jezap Jinglesprocket
accept Bloodmaster's Ring #94962 | Riverglades 65.6 21.3 | Jezap Jinglesprocket
do Bloodmaster's Ring #94962 | Riverglades 65.4 19.7
turnin Bloodmaster's Ring #94962 | Riverglades 65.6 21.3 | Jezap Jinglesprocket
accept Bloodmaster's Ring #94964 | Riverglades 65.6 21.3 | Jezap Jinglesprocket
do Bloodmaster's Ring #94964 | Riverglades 65.4 19.7
turnin Bloodmaster's Ring #94964 | Riverglades 65.6 21.3 | Jezap Jinglesprocket
accept Our Ogre Friend | Riverglades 65.6 21.3 | Jezap Jinglesprocket
turnin Our Ogre Friend | Riverglades 67.0 17.2 | Gobam
accept A Boar's Delight | Riverglades 67.0 17.2 | Gobam
accept Step One: Rock | Riverglades 69.6 25.9 | Gorgegut
do Step One: Rock | Riverglades 68.4 29.2
turnin Step One: Rock | Riverglades 67.2 21.8 | Hamur
do A Boar's Delight | Riverglades 62.6 38.9
do WANTED: Scoutmaster Vargas | Riverglades 75.5 34.4
turnin A Boar's Delight | Riverglades 67.0 17.2 | Gobam
accept A Treat for a Friend | Riverglades 67.0 17.2 | Gobam
turnin A Treat for a Friend | Riverglades 65.6 21.3 | Jezap Jinglesprocket
accept Bloodmaster's Ring #94965 | Riverglades 65.6 21.3 | Jezap Jinglesprocket
do Bloodmaster's Ring #94965 | Riverglades 65.4 19.7
turnin Bloodmaster's Ring #94965 | Riverglades 65.6 21.3 | Jezap Jinglesprocket
accept Bloodmaster's Ring #95063 | Riverglades 65.6 21.3 | Jezap Jinglesprocket
do Bloodmaster's Ring #95063 | Riverglades 65.6 21.5
turnin Bloodmaster's Ring #95063 | Riverglades 64.5 14.7 | Clugfist
turnin WANTED: Scoutmaster Vargas | Riverglades 60.5 47.9 | Neza Bloodsnout
turnin Clugfist's Decree | Riverglades 59.4 45.6 | Krom'rosh
accept The Wayward Warrior | Riverglades 59.4 45.6 | Krom'rosh
turnin The Wayward Warrior | Riverglades 33.5 37.9 | Da'grosh
accept Break Their Chains | Riverglades 33.5 37.9 | Da'grosh
accept Carving a Path #94745 | Riverglades 33.5 37.9 | Da'grosh
accept Rumblings of Discontent | Riverglades 33.5 37.9 | Da'grosh
do Carving a Path #94745 | Riverglades 32.9 42.0
do Break Their Chains | Riverglades 28.5 40.8
turnin Rumblings of Discontent | Riverglades 27.3 37.0 | Crag'rog
accept Rise Up! | Riverglades 27.3 37.0 | Crag'rog
do Rise Up! | Riverglades 26.5 35.6
turnin Rise Up! | Riverglades 27.3 37.0 | Crag'rog
accept Death to the Executioner | Riverglades 27.3 37.0 | Crag'rog
turnin Break Their Chains | Riverglades 33.5 37.9 | Da'grosh
turnin Carving a Path #94745 | Riverglades 33.5 37.9 | Da'grosh
accept Bring Me His Head #94768 | Riverglades 33.5 37.9 | Da'grosh
do Death to the Executioner | Riverglades 30.0 41.6
do Bring Me His Head #94768 | Riverglades 26.0 44.2
turnin Bring Me His Head #94768 | Riverglades 33.5 37.9 | Da'grosh
accept A Token of Vengeance | Riverglades 33.5 37.9 | Da'grosh
accept It Is Time, Brother... | Riverglades 33.5 37.9 | Da'grosh
turnin It Is Time, Brother... | Riverglades 59.4 45.6 | Krom'rosh
accept Eye of Mugg #94968 | Riverglades 59.4 45.6 | Krom'rosh
accept Tome of Twilight #94972 | Riverglades 59.5 44.0 | Tran'gul
turnin Death to the Executioner | Riverglades 64.5 14.7 | Clugfist
do A Token of Vengeance | Riverglades 37.4 37.3
do Tome of Twilight #94972 | Riverglades 37.4 37.3
do Eye of Mugg #94968 | Riverglades 37.4 37.3
turnin A Token of Vengeance | Riverglades 33.5 37.9 | Da'grosh
turnin Tome of Twilight #94972 | Riverglades 59.5 44.0 | Tran'gul
turnin Eye of Mugg #94968 | Riverglades 59.4 45.6 | Krom'rosh
# From here on it's outside Riverglades: do these on your way out.
turnin On the Other Side | Feralas 74.4 43.4 | Witch Doctor Uzer'i
turnin Shipping and Handling #95296 | Tanaris 67.6 23.2 | Wharfmaster Steamfizzle
]==] },
{ name = "Shen'dralas 41-43 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Shen'dralas (Alliance): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Outing Outcasts | Shen'dralas 20.9 22.7 | Nerlokh
accept Ravaging Ravagers | Shen'dralas 20.9 22.7 | Nerlokh
accept Bone Burying | Shen'dralas 20.9 22.7 | Nerlokh
accept Saving Our Own | Shen'dralas 20.9 22.7 | Nerlokh
do Bone Burying | Shen'dralas 34.5 27.7
do Saving Our Own | Shen'dralas 45.6 30.8
accept Strange Pylons | Shen'dralas 43.7 34.7 | Shen'dralar Pylon
do Strange Pylons | Shen'dralas 43.7 34.7
accept Long-Term Solutions | Shen'dralas 59.3 53.9 | Hagiak
accept Threat of Starvation | Shen'dralas 59.3 53.9 | Hagiak
do Long-Term Solutions | Shen'dralas 45.1 64.3
do Outing Outcasts | Desolace 63.9 90.5
do Ravaging Ravagers | Desolace 64.2 90.4
turnin Outing Outcasts | Shen'dralas 20.9 22.7 | Nerlokh
turnin Ravaging Ravagers | Shen'dralas 20.9 22.7 | Nerlokh
accept Facing the Truth | Shen'dralas 20.9 22.7 | Nerlokh
turnin Bone Burying | Shen'dralas 20.9 22.7 | Nerlokh
turnin Saving Our Own | Shen'dralas 20.9 22.7 | Nerlokh
accept Checking Things Out | Shen'dralas 20.9 22.7 | Nerlokh
do Threat of Starvation | Shen'dralas 29.4 69.9
accept Going Home | Shen'dralas 34.1 77.9 | Rokren
turnin Long-Term Solutions | Shen'dralas 59.3 53.9 | Hagiak
turnin Threat of Starvation | Shen'dralas 59.3 53.9 | Hagiak
do Checking Things Out | Shen'dralas 60.9 54.7
do Going Home | Shen'dralas 48.6 47.6
turnin Strange Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Fragments of the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
do Facing the Truth | Shen'dralas 31.3 24.3
turnin Going Home | Shen'dralas 20.9 22.7 | Nerlokh
turnin Checking Things Out | Shen'dralas 20.9 22.7 | Nerlokh
accept Khan Jehn #93128 | Shen'dralas 20.9 22.7 | Nerlokh
do Khan Jehn #93128 | Desolace 66.0 80.4
do Fragments of the Pylons | Desolace 68.0 78.7
turnin Facing the Truth | Desolace 36.2 79.2 | Uthek the Wise
turnin Khan Jehn #93128 | Desolace 36.2 79.2 | Uthek the Wise
turnin Fragments of the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Powering the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
do Powering the Pylons | Shen'dralas 43.7 34.7
turnin Powering the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept A Brief History Lesson | Shen'dralas 35.2 46.6 | Mordent Evenshade
do A Brief History Lesson | Shen'dralas 35.2 46.6
turnin A Brief History Lesson | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Meeting the Magister | Shen'dralas 35.2 46.6 | Mordent Evenshade
turnin Meeting the Magister | Shen'dralas 47.4 76.5 | Magister Kirandis
accept A Heart of Crystal | Shen'dralas 46.0 78.2 | Historian Biraxas
accept Phantasmal Problems | Shen'dralas 42.0 79.0 | Vindael
do Phantasmal Problems | Shen'dralas 42.1 78.8
turnin Phantasmal Problems | Shen'dralas 42.0 79.0 | Vindael
accept Spectral Iron Ore | Shen'dralas 42.0 79.0 | Vindael
accept Forlorn Gardens | Shen'dralas 53.3 76.0 | Mithera
do Spectral Iron Ore | Shen'dralas 54.1 76.8
do Forlorn Gardens | Shen'dralas 70.3 79.7
turnin Forlorn Gardens | Shen'dralas 53.3 76.0 | Mithera
accept What They've Done to My Peonies | Shen'dralas 53.3 76.0 | Mithera
accept Word of the Woods | Shen'dralas 53.3 76.0 | Mithera
do What They've Done to My Peonies | Shen'dralas 59.8 72.0
turnin Word of the Woods | Shen'dralas 69.7 71.8 | Woodwyrd
turnin What They've Done to My Peonies | Shen'dralas 53.3 76.0 | Mithera
turnin Spectral Iron Ore | Shen'dralas 42.0 79.0 | Vindael
accept Tempered Expectations | Shen'dralas 42.0 79.0 | Vindael
do Tempered Expectations | Shen'dralas 48.8 62.6
do A Heart of Crystal | Shen'dralas 46.4 39.0
turnin A Heart of Crystal | Shen'dralas 46.0 78.2 | Historian Biraxas
accept Mana Mania | Shen'dralas 46.0 78.2 | Historian Biraxas
turnin Tempered Expectations | Shen'dralas 42.0 79.0 | Vindael
do Mana Mania | Shen'dralas 57.6 78.9
turnin Mana Mania | Shen'dralas 46.0 78.2 | Historian Biraxas
accept Passing the Blame | Shen'dralas 69.7 71.8 | Woodwyrd
turnin Passing the Blame | Shen'dralas 72.7 31.2 | Kog'thug the Brave
accept Agamaggan's Blood | Shen'dralas 72.7 31.2 | Kog'thug the Brave
do Agamaggan's Blood | The Barrens 49.1 93.5
turnin Agamaggan's Blood | Shen'dralas 72.7 31.2 | Kog'thug the Brave
accept Not on Squealing Terms | Shen'dralas 72.7 31.2 | Kog'thug the Brave
do Not on Squealing Terms | Shen'dralas 66.9 59.7
turnin Not on Squealing Terms | Shen'dralas 58.2 14.8 | Quolga the Wise
accept Rot and Regret | Shen'dralas 69.7 71.8 | Woodwyrd
do Rot and Regret | Shen'dralas 69.7 71.8
turnin Rot and Regret | Shen'dralas 69.7 71.8 | Woodwyrd
]==] },
{ name = "Shen'dralas 41-43 quests (Horde)", faction = "H", text = [==[
# Zone guide for Shen'dralas (Horde): pick up quests, do them, turn them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Outing Outcasts | Shen'dralas 20.9 22.7 | Nerlokh
accept Ravaging Ravagers | Shen'dralas 20.9 22.7 | Nerlokh
accept Bone Burying | Shen'dralas 20.9 22.7 | Nerlokh
accept Saving Our Own | Shen'dralas 20.9 22.7 | Nerlokh
do Bone Burying | Shen'dralas 34.5 27.7
do Saving Our Own | Shen'dralas 45.6 30.8
accept Strange Pylons | Shen'dralas 43.7 34.7 | Shen'dralar Pylon
do Strange Pylons | Shen'dralas 43.7 34.7
accept Long-Term Solutions | Shen'dralas 59.3 53.9 | Hagiak
accept Threat of Starvation | Shen'dralas 59.3 53.9 | Hagiak
do Long-Term Solutions | Shen'dralas 45.1 64.3
do Outing Outcasts | Desolace 63.9 90.5
do Ravaging Ravagers | Desolace 64.2 90.4
turnin Outing Outcasts | Shen'dralas 20.9 22.7 | Nerlokh
turnin Ravaging Ravagers | Shen'dralas 20.9 22.7 | Nerlokh
accept Facing the Truth | Shen'dralas 20.9 22.7 | Nerlokh
turnin Bone Burying | Shen'dralas 20.9 22.7 | Nerlokh
turnin Saving Our Own | Shen'dralas 20.9 22.7 | Nerlokh
accept Checking Things Out | Shen'dralas 20.9 22.7 | Nerlokh
do Threat of Starvation | Shen'dralas 29.4 69.9
accept Going Home | Shen'dralas 34.1 77.9 | Rokren
turnin Long-Term Solutions | Shen'dralas 59.3 53.9 | Hagiak
turnin Threat of Starvation | Shen'dralas 59.3 53.9 | Hagiak
do Checking Things Out | Shen'dralas 60.9 54.7
do Going Home | Shen'dralas 48.6 47.6
turnin Strange Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Fragments of the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
do Facing the Truth | Shen'dralas 31.3 24.3
turnin Going Home | Shen'dralas 20.9 22.7 | Nerlokh
turnin Checking Things Out | Shen'dralas 20.9 22.7 | Nerlokh
accept Khan Jehn #93128 | Shen'dralas 20.9 22.7 | Nerlokh
do Khan Jehn #93128 | Desolace 66.0 80.4
do Fragments of the Pylons | Desolace 68.0 78.7
turnin Facing the Truth | Desolace 36.2 79.2 | Uthek the Wise
turnin Khan Jehn #93128 | Desolace 36.2 79.2 | Uthek the Wise
turnin Fragments of the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Powering the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
do Powering the Pylons | Shen'dralas 43.7 34.7
turnin Powering the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept A Brief History Lesson | Shen'dralas 35.2 46.6 | Mordent Evenshade
do A Brief History Lesson | Shen'dralas 35.2 46.6
turnin A Brief History Lesson | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Meeting the Magister | Shen'dralas 35.2 46.6 | Mordent Evenshade
turnin Meeting the Magister | Shen'dralas 47.4 76.5 | Magister Kirandis
accept A Heart of Crystal | Shen'dralas 46.0 78.2 | Historian Biraxas
accept Phantasmal Problems | Shen'dralas 42.0 79.0 | Vindael
do Phantasmal Problems | Shen'dralas 42.1 78.8
turnin Phantasmal Problems | Shen'dralas 42.0 79.0 | Vindael
accept Spectral Iron Ore | Shen'dralas 42.0 79.0 | Vindael
accept Forlorn Gardens | Shen'dralas 53.3 76.0 | Mithera
do Spectral Iron Ore | Shen'dralas 54.1 76.8
do Forlorn Gardens | Shen'dralas 70.3 79.7
turnin Forlorn Gardens | Shen'dralas 53.3 76.0 | Mithera
accept What They've Done to My Peonies | Shen'dralas 53.3 76.0 | Mithera
accept Word of the Woods | Shen'dralas 53.3 76.0 | Mithera
do What They've Done to My Peonies | Shen'dralas 59.8 72.0
turnin Word of the Woods | Shen'dralas 69.7 71.8 | Woodwyrd
turnin What They've Done to My Peonies | Shen'dralas 53.3 76.0 | Mithera
turnin Spectral Iron Ore | Shen'dralas 42.0 79.0 | Vindael
accept Tempered Expectations | Shen'dralas 42.0 79.0 | Vindael
do Tempered Expectations | Shen'dralas 48.8 62.6
do A Heart of Crystal | Shen'dralas 46.4 39.0
turnin A Heart of Crystal | Shen'dralas 46.0 78.2 | Historian Biraxas
accept Mana Mania | Shen'dralas 46.0 78.2 | Historian Biraxas
turnin Tempered Expectations | Shen'dralas 42.0 79.0 | Vindael
do Mana Mania | Shen'dralas 57.6 78.9
turnin Mana Mania | Shen'dralas 46.0 78.2 | Historian Biraxas
accept Passing the Blame | Shen'dralas 69.7 71.8 | Woodwyrd
turnin Passing the Blame | Shen'dralas 72.7 31.2 | Kog'thug the Brave
accept Agamaggan's Blood | Shen'dralas 72.7 31.2 | Kog'thug the Brave
do Agamaggan's Blood | The Barrens 49.1 93.5
turnin Agamaggan's Blood | Shen'dralas 72.7 31.2 | Kog'thug the Brave
accept Not on Squealing Terms | Shen'dralas 72.7 31.2 | Kog'thug the Brave
do Not on Squealing Terms | Shen'dralas 66.9 59.7
turnin Not on Squealing Terms | Shen'dralas 58.2 14.8 | Quolga the Wise
accept Rot and Regret | Shen'dralas 69.7 71.8 | Woodwyrd
do Rot and Regret | Shen'dralas 69.7 71.8
turnin Rot and Regret | Shen'dralas 69.7 71.8 | Woodwyrd
]==] },
{ name = "Hall of Thanes quests 15-16 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Hall of Thanes (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Old Ironforge Incursion | Dun Morogh 64.9 58.5 | Earthseer Farsen
accept Important Heirlooms | Ironforge 32.2 44.5 | Thom Filch
accept The Restless Dead | Ironforge 33.0 48.2 | Afadra Dunwall
accept An Ancient Grudge | Ironforge 27.6 47.8 | Ghostly Attendant
goto Ironforge 27.6 47.8 | Hall of Thanes entrance
do Old Ironforge Incursion | Ironforge 27.6 47.8
do An Ancient Grudge | Ironforge 27.6 47.8
turnin An Ancient Grudge | Ironforge 27.6 47.8 | Ghostly Attendant
do The Restless Dead | Ironforge 27.6 47.8
do Important Heirlooms | Ironforge 27.6 47.8
turnin Important Heirlooms | Ironforge 32.2 44.5 | Thom Filch
turnin The Restless Dead | Ironforge 33.0 48.2 | Afadra Dunwall
turnin Old Ironforge Incursion | Ironforge 39.1 56.2 | King Magni Bronzebeard
]==] },
{ name = "Hall of Thanes quests 15-15 (Horde)", faction = "H", text = [==[
# Dungeon guide for Hall of Thanes (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Important Heirlooms | Ironforge 32.2 44.5 | Thom Filch
accept An Ancient Grudge | Ironforge 27.6 47.8 | Ghostly Attendant
goto Ironforge 27.6 47.8 | Hall of Thanes entrance
do An Ancient Grudge | Ironforge 27.6 47.8
do Important Heirlooms | Ironforge 27.6 47.8
turnin An Ancient Grudge | Ironforge 27.6 47.8 | Ghostly Attendant
turnin Important Heirlooms | Ironforge 32.2 44.5 | Thom Filch
]==] },
{ name = "Ruins of Lordaeron quests 21-22 (Horde)", faction = "H", text = [==[
# Dungeon guide for Ruins of Lordaeron (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept A Recipe For Death #447 | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
do A Recipe For Death #447 | Silverpine Forest 44.6 50.4
accept Rear Guard Patrol #356 | Tirisfal Glades 65.5 60.2 | Deathguard Linnea
do Rear Guard Patrol #356 | Tirisfal Glades 74.2 62.8
turnin Rear Guard Patrol #356 | Tirisfal Glades 65.5 60.2 | Deathguard Linnea
accept Rear Guard Patrol #99156 | Tirisfal Glades 65.5 60.2 | Deathguard Linnea
do Rear Guard Patrol #99156 | Tirisfal Glades 80.3 47.2
turnin Rear Guard Patrol #99156 | Tirisfal Glades 65.5 60.2 | Deathguard Linnea
turnin A Recipe For Death #447 | Undercity 48.8 69.3 | Master Apothecary Faranell
accept A Recipe For Death #450 | Undercity 48.8 69.3 | Master Apothecary Faranell
do A Recipe For Death #450 | Silverpine Forest 43.0 73.2
turnin A Recipe For Death #450 | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
accept A Recipe For Death #451 | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
do A Recipe For Death #451 | Silverpine Forest 56.1 27.7
turnin A Recipe For Death #451 | Undercity 48.8 69.3 | Master Apothecary Faranell
accept Unending Torment #97289 | Undercity 48.8 69.3 | Master Apothecary Faranell
turnin Unending Torment #97289 | Undercity 45.9 61.7 | Unfinished Abomination
accept Unending Torment #97290 | Undercity 45.9 61.7 | Unfinished Abomination
turnin Unending Torment #97290 | Undercity 48.8 69.3 | Master Apothecary Faranell
accept Unending Torment #97291 | Undercity 48.8 69.3 | Master Apothecary Faranell
accept The New Plague | Undercity 46.3 71.9 | Theodore Griffs
accept Light's Justice | Undercity 58.1 89.5 | Morbin Lightbane
accept The Wrath of Rath'mael | Tirisfal Glades 65.2 60.2 | Deathguard Kristof
accept A Frightened Request | Silverpine Forest 44.5 43.0 | Tabitha Heartweaver
goto Undercity 72.4 11.4 | Ruins of Lordaeron entrance
do A Frightened Request | Undercity 72.4 11.4
do Light's Justice | Undercity 72.4 11.4
do The New Plague | Undercity 72.4 11.4
do The Wrath of Rath'mael | Undercity 72.4 11.4
do Unending Torment #97291 | Undercity 54.0 49.3
turnin Unending Torment #97291 | Undercity 48.8 69.3 | Master Apothecary Faranell
accept Unending Torment #97292 | Undercity 48.8 69.3 | Master Apothecary Faranell
do Unending Torment #97292 | Undercity 46.0 61.9
turnin Unending Torment #97292 | Undercity 48.8 69.3 | Master Apothecary Faranell
turnin The New Plague | Undercity 46.3 71.9 | Theodore Griffs
turnin Light's Justice | Undercity 58.1 89.5 | Morbin Lightbane
turnin The Wrath of Rath'mael | Tirisfal Glades 65.2 60.2 | Deathguard Kristof
turnin A Frightened Request | Silverpine Forest 44.5 43.0 | Tabitha Heartweaver
]==] },
{ name = "Excavation Site quests 28-31 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Excavation Site (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Tramping Paws | Wetlands 56.4 40.4 | Rethiel the Greenwarden
do Tramping Paws | Wetlands 61.3 57.9
turnin Tramping Paws | Wetlands 56.4 40.4 | Rethiel the Greenwarden
accept Fire Taboo | Wetlands 56.4 40.4 | Rethiel the Greenwarden
do Fire Taboo | Wetlands 51.2 30.8
turnin Fire Taboo | Wetlands 56.4 40.4 | Rethiel the Greenwarden
accept Blisters on the Land | Wetlands 56.4 40.4 | Rethiel the Greenwarden
do Blisters on the Land | Wetlands 54.0 41.4
turnin Blisters on the Land | Wetlands 56.4 40.4 | Rethiel the Greenwarden
accept Young Crocolisk Skins | Wetlands 8.6 55.7 | James Halloran
do Young Crocolisk Skins | Wetlands 14.6 53.2
turnin Young Crocolisk Skins | Wetlands 8.6 55.7 | James Halloran
accept Highland Hides | Wetlands 8.6 55.7 | James Halloran
accept Lost in the Thicket Things | Wetlands 11.9 58.8 | Caitlin Grassman
accept Prehistoric Prism | Wetlands 38.8 52.4 | Prospector Whelgar
accept Horrors in the Highland | Wetlands 56.4 40.4 | Rethiel the Greenwarden
do Horrors in the Highland | Wetlands 50.5 58.1
goto Wetlands 47.8 56.2 | Excavation Site entrance
do Lost in the Thicket Things | Wetlands 47.8 56.2
do Prehistoric Prism | Wetlands 47.8 56.2
turnin Lost in the Thicket Things | Wetlands 47.8 56.2 | Ardin Grassman
accept Heartwoven | Wetlands 47.8 56.2 | Ardin Grassman
turnin Horrors in the Highland | Wetlands 56.4 40.4 | Rethiel the Greenwarden
accept Songblade Search | Redridge Mountains 25.8 46.4 | Dorin Songblade
turnin Prehistoric Prism | Ironforge 69.9 18.6 | High Explorer Magellas
accept Seeking Caitlin | Ashenvale 35.0 48.5 | Llana
turnin Songblade Search | Wetlands 47.8 56.2 | Daewyn Songblade
accept Fallen in the Fen | Wetlands 47.8 56.2 | Daewyn Songblade
do Highland Hides | Wetlands 47.8 56.2
turnin Heartwoven | Wetlands 11.9 58.8 | Caitlin Grassman
turnin Seeking Caitlin | Wetlands 11.9 58.8 | Caitlin Grassman
turnin Highland Hides | Wetlands 8.6 55.7 | James Halloran
turnin Fallen in the Fen | Redridge Mountains 25.8 46.4 | Dorin Songblade
]==] },
{ name = "Excavation Site quests 31-31 (Horde)", faction = "H", text = [==[
# Dungeon guide for Excavation Site (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Changing Tastes | Orgrimmar 57.2 53.3 | Borstan
accept Earthen Echo | Thunder Bluff 71.1 34.2 | Bashana Runetotem
turnin Earthen Echo | Mulgore 33.4 22.6 | Muln Earthfury
accept Dragonmaw Rumors | Arathi Highlands 74.5 35.6 | Zaruk
turnin Dragonmaw Rumors | Wetlands 51.5 59.3 | Deathstalker Agent
accept Open the Maw | Wetlands 51.5 59.3 | Deathstalker Agent
goto Wetlands 47.8 56.2 | Excavation Site entrance
do Open the Maw | Wetlands 47.8 56.2
do Changing Tastes | Wetlands 47.8 56.2
turnin Open the Maw | Wetlands 51.5 59.3 | Deathstalker Agent
turnin Changing Tastes | Orgrimmar 57.2 53.3 | Borstan
]==] },
{ name = "City of Dalaran quests 33-60 (Alliance)", faction = "A", text = [==[
# Dungeon guide for City of Dalaran (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept An Alarming Request | Hillsbrad Foothills 48.3 60.0 | Emissary Jacques
accept A Green Sample | Stormwind City 31.5 62.6 | Shylamiir
accept Power Overwhelming | Stormwind City 48.7 87.6 | High Sorcerer Andromath
turnin An Alarming Request | Silverpine Forest 68.6 45.1 | Image of Archmage Modera
accept Heart of Disruption #92458 | Silverpine Forest 68.6 45.1 | Image of Archmage Modera
accept Starving Arcane | Silverpine Forest 68.6 45.1 | Image of Archmage Modera
goto Alterac Mountains 8.5 59.2 | City of Dalaran entrance
do A Green Sample | Alterac Mountains 8.5 59.2
do Power Overwhelming | Alterac Mountains 8.5 59.2
do Heart of Disruption #92458 | Alterac Mountains 8.5 59.2
do Starving Arcane | Alterac Mountains 8.5 59.2
turnin A Green Sample | Stormwind City 31.5 62.6 | Shylamiir
turnin Power Overwhelming | Stormwind City 48.7 87.6 | High Sorcerer Andromath
turnin Heart of Disruption #92458 | Silverpine Forest 68.6 45.1 | Image of Archmage Modera
turnin Starving Arcane | Silverpine Forest 68.6 45.1 | Image of Archmage Modera
accept A Taste of Home | Alterac Mountains 18.5 65.7 | Arille Azuregaze
accept The Orphan | Alterac Mountains 21.6 73.2 | Orphan Matron Aria
turnin The Orphan | Blasted Lands 66.1 19.4 | Lieutenant Connar
accept Into the Darkness | Blasted Lands 66.1 19.4 | Lieutenant Connar
turnin Into the Darkness | Blasted Lands 66.7 31.7 | Sergeant Danneth
accept Escaping the Shadows | Blasted Lands 66.7 31.7 | Sergeant Danneth
turnin Escaping the Shadows | Blasted Lands 66.1 19.4 | Lieutenant Connar
accept A Heavy Responsibility | Blasted Lands 66.1 19.4 | Lieutenant Connar
turnin A Heavy Responsibility | Blasted Lands 65.2 15.3 | Sergeant Danneth
accept Thicker Than Water | Blasted Lands 65.2 15.3 | Sergeant Danneth
do A Taste of Home | Azshara 69.8 30.3
turnin Thicker Than Water | Alterac Mountains 21.6 73.2 | Orphan Matron Aria
turnin A Taste of Home | Alterac Mountains 18.5 65.7 | Arille Azuregaze
accept Unstable Magic #96603 | Alterac Mountains 14.2 60.0 | Archmage Celindra
do Unstable Magic #96603 | Alterac Mountains 8.5 59.2
turnin Unstable Magic #96603 | Alterac Mountains 14.2 60.0 | Archmage Celindra
]==] },
{ name = "City of Dalaran quests 33-33 (Horde)", faction = "H", text = [==[
# Dungeon guide for City of Dalaran (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Key to the City | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
accept Prison Break In | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
accept The Grave Knight | Hillsbrad Foothills 62.6 20.6 | Melisara
do Key to the City | Alterac Mountains 16.3 89.3
do Prison Break In | Alterac Mountains 16.6 89.0
accept Opportunistic Education | Alterac Mountains 8.5 59.2 | Rexxie Copperclutch
goto Alterac Mountains 8.5 59.2 | City of Dalaran entrance
do The Grave Knight | Alterac Mountains 8.5 59.2
do Opportunistic Education | Alterac Mountains 8.5 59.2
turnin Opportunistic Education | Alterac Mountains 8.5 59.2 | Rexxie Copperclutch
accept Source of Power | Undercity 46.6 74.1 | Doctor Martin Felben
turnin Key to the City | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
turnin Prison Break In | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
turnin The Grave Knight | Hillsbrad Foothills 62.6 20.6 | Melisara
accept Dalaran Patrols | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
do Dalaran Patrols | Alterac Mountains 23.8 57.2
do Source of Power | Alterac Mountains 8.5 59.2
turnin Dalaran Patrols | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
accept Blood in the Streets | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
do Blood in the Streets | Silverpine Forest 68.6 45.1
turnin Blood in the Streets | Silverpine Forest 68.6 45.1 | Image of Archmage Modera
accept Heart of Disruption #96984 | Silverpine Forest 68.6 45.1 | Image of Archmage Modera
turnin Source of Power | Undercity 46.6 74.1 | Doctor Martin Felben
do Heart of Disruption #96984 | Alterac Mountains 8.5 59.2
turnin Heart of Disruption #96984 | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
]==] },
{ name = "The Drowned City quests 40-40 (Alliance)", faction = "A", text = [==[
# Dungeon guide for The Drowned City (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Second Rebellion | Stranglethorn Vale 38.0 3.3 | Sergeant Yohwa
accept Bad Medicine | Stranglethorn Vale 38.0 3.3 | Sergeant Yohwa
do The Second Rebellion | Stranglethorn Vale 43.9 9.7
do Bad Medicine | Stranglethorn Vale 44.1 9.5
turnin The Second Rebellion | Stranglethorn Vale 38.0 3.3 | Sergeant Yohwa
turnin Bad Medicine | Stranglethorn Vale 38.0 3.3 | Sergeant Yohwa
accept Kurzen's Mystery | Stranglethorn Vale 37.8 3.6 | Brother Nimetz
do Kurzen's Mystery | Stranglethorn Vale 29.5 19.1
turnin Kurzen's Mystery | Stranglethorn Vale 37.8 3.6 | Brother Nimetz
accept Troll Witchery | Stranglethorn Vale 37.8 3.6 | Brother Nimetz
do Troll Witchery | Stranglethorn Vale 46.5 31.5
turnin Troll Witchery | Stranglethorn Vale 37.8 3.6 | Brother Nimetz
accept An Acquaintance in Southshore | Stranglethorn Vale 37.8 3.6 | Brother Nimetz
accept Ancient Gurubashi Secrets | Alterac Mountains 15.4 74.1 | Archmage Timear
turnin An Acquaintance in Southshore | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
accept Magics of the Drowned City | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
accept Take Two With Water | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
accept Shady Saltseers | Stranglethorn Vale 27.0 77.2 | Krazek
accept The Saltseer Captain | Stranglethorn Vale 27.0 77.2 | Krazek
goto Stranglethorn Vale 21.2 27.8 | The Drowned City entrance
do Take Two With Water | Stranglethorn Vale 21.2 27.8
do Ancient Gurubashi Secrets | Stranglethorn Vale 21.2 27.8
do Magics of the Drowned City | Stranglethorn Vale 21.2 27.8
do Shady Saltseers | Stranglethorn Vale 21.2 27.8
do The Saltseer Captain | Stranglethorn Vale 21.2 27.8
turnin Shady Saltseers | Stranglethorn Vale 27.0 77.2 | Krazek
turnin The Saltseer Captain | Stranglethorn Vale 27.0 77.2 | Krazek
turnin Take Two With Water | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
turnin Magics of the Drowned City | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
turnin Ancient Gurubashi Secrets | Alterac Mountains 15.4 74.1 | Archmage Timear
]==] },
{ name = "The Drowned City quests 38-40 (Horde)", faction = "H", text = [==[
# Dungeon guide for The Drowned City (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Ancient Gurubashi Idol | Mulgore 32.5 20.7 | Mazu'kon
accept Shady Saltseers | Stranglethorn Vale 27.0 77.2 | Krazek
accept The Saltseer Captain | Stranglethorn Vale 27.0 77.2 | Krazek
accept The Vile Reef | Stranglethorn Vale 32.3 27.7 | Kin'weelay
do The Vile Reef | Stranglethorn Vale 24.8 23.0
turnin The Vile Reef | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept The Gurubashi Legends of Old | Stranglethorn Vale 32.3 27.7 | Kin'weelay
do The Gurubashi Legends of Old | Stranglethorn Vale 23.0 12.0
turnin The Gurubashi Legends of Old | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept Enemies in the Water | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
accept Locating the Lost City | Stranglethorn Vale 32.3 27.7 | Kin'weelay
do Enemies in the Water | Stranglethorn Vale 26.4 27.9
do Locating the Lost City | Stranglethorn Vale 22.1 27.5
turnin Enemies in the Water | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
turnin Locating the Lost City | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept The Only Good Brinescale... | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
accept The Drowned City | Stranglethorn Vale 32.3 27.7 | Kin'weelay
goto Stranglethorn Vale 21.2 27.8 | The Drowned City entrance
do Ancient Gurubashi Idol | Stranglethorn Vale 21.2 27.8
do The Drowned City | Stranglethorn Vale 21.2 27.8
do The Only Good Brinescale... | Stranglethorn Vale 21.2 27.8
do Shady Saltseers | Stranglethorn Vale 21.2 27.8
do The Saltseer Captain | Stranglethorn Vale 21.2 27.8
turnin The Drowned City | Stranglethorn Vale 32.3 27.7 | Kin'weelay
turnin The Only Good Brinescale... | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
turnin Shady Saltseers | Stranglethorn Vale 27.0 77.2 | Krazek
turnin The Saltseer Captain | Stranglethorn Vale 27.0 77.2 | Krazek
turnin Ancient Gurubashi Idol | Mulgore 32.5 20.7 | Mazu'kon
]==] },
{ name = "Krol'dok Stronghold quests 41-45 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Krol'dok Stronghold (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Curious Trinkets | Riverglades 66.8 81.1 | Ashe Amberhall
accept Scraps of Knowledge | Riverglades 66.8 81.1 | Ashe Amberhall
accept Key Ingredients #94981 | Riverglades 64.5 82.0 | Alphonse Dumas
do Curious Trinkets | Riverglades 50.4 53.8
do Scraps of Knowledge | Riverglades 50.9 49.3
turnin Curious Trinkets | Riverglades 66.8 81.1 | Ashe Amberhall
turnin Scraps of Knowledge | Riverglades 66.8 81.1 | Ashe Amberhall
accept A Small Favor | Riverglades 66.8 81.1 | Ashe Amberhall
accept The Western Front | Riverglades 66.7 81.0 | Demar Brant
do Key Ingredients #94981 | Elwynn Forest 41.2 69.9
accept Vengeance of the Highborne | Alterac Mountains 17.8 66.0 | Ranath Nightstride
turnin The Western Front | Riverglades 30.7 49.1 | Sergeant Riftan
accept Carving a Path #94889 | Riverglades 30.7 49.1 | Sergeant Riftan
accept No Soldier Left Behind | Riverglades 30.7 49.1 | Sergeant Riftan
do Carving a Path #94889 | Riverglades 30.1 48.8
do No Soldier Left Behind | Riverglades 28.6 45.2
turnin Carving a Path #94889 | Riverglades 30.7 49.1 | Sergeant Riftan
turnin No Soldier Left Behind | Riverglades 30.7 49.1 | Sergeant Riftan
accept Bring Me His Head #94890 | Riverglades 30.7 49.1 | Sergeant Riftan
do A Small Favor | Riverglades 26.6 47.8
do Bring Me His Head #94890 | Riverglades 26.0 44.2
turnin Bring Me His Head #94890 | Riverglades 30.7 49.1 | Sergeant Riftan
accept Twilight Mementos | Riverglades 30.7 49.1 | Sergeant Riftan
turnin Key Ingredients #94981 | Riverglades 64.5 82.0 | Alphonse Dumas
turnin A Small Favor | Riverglades 66.8 81.1 | Ashe Amberhall
accept Tome of Twilight #94984 | Riverglades 66.8 81.1 | Ashe Amberhall
accept Eye of Mugg #94982 | Riverglades 66.7 81.0 | Demar Brant
goto Riverglades 37.5 37.3 | Krol'dok Stronghold entrance
do Tome of Twilight #94984 | Riverglades 37.4 37.3
do Vengeance of the Highborne | Riverglades 37.4 37.3
do Eye of Mugg #94982 | Riverglades 37.4 37.3
do Twilight Mementos | Riverglades 37.4 37.3
turnin Twilight Mementos | Riverglades 30.7 49.1 | Sergeant Riftan
accept Lingering Essence | Riverglades 30.7 49.1 | Sergeant Riftan
turnin Tome of Twilight #94984 | Riverglades 66.8 81.1 | Ashe Amberhall
turnin Eye of Mugg #94982 | Riverglades 66.7 81.0 | Demar Brant
turnin Lingering Essence | Riverglades 66.8 81.1 | Ashe Amberhall
accept Curios of Curiosity | Riverglades 66.8 81.1 | Ashe Amberhall
turnin Curios of Curiosity | Riverglades 66.2 83.4 | Melanie Sable
turnin Vengeance of the Highborne | Alterac Mountains 17.8 66.0 | Ranath Nightstride
]==] },
{ name = "Krol'dok Stronghold quests 41-45 (Horde)", faction = "H", text = [==[
# Dungeon guide for Krol'dok Stronghold (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Key Ingredients #94974 | Riverglades 59.9 46.0 | Kreza Darkthorn
accept Tome of Twilight #94972 | Riverglades 59.5 44.0 | Tran'gul
accept A Token of Vengeance | Riverglades 33.5 37.9 | Da'grosh
goto Riverglades 37.5 37.3 | Krol'dok Stronghold entrance
do Tome of Twilight #94972 | Riverglades 37.4 37.3
do A Token of Vengeance | Riverglades 37.4 37.3
turnin A Token of Vengeance | Riverglades 33.5 37.9 | Da'grosh
do Key Ingredients #94974 | Elwynn Forest 41.2 69.9
turnin Tome of Twilight #94972 | Riverglades 59.5 44.0 | Tran'gul
turnin Key Ingredients #94974 | Riverglades 59.9 46.0 | Kreza Darkthorn
accept Eye of Mugg #94968 | Riverglades 59.4 45.6 | Krom'rosh
do Eye of Mugg #94968 | Riverglades 37.4 37.3
turnin Eye of Mugg #94968 | Riverglades 59.4 45.6 | Krom'rosh
]==] },
{ name = "Alcaz Prison quests 53-53 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Alcaz Prison (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Our Man in Theramore | Stormwind City 78.3 70.7 | Master Mathias Shaw
accept The Dragon's Journal | Alterac Mountains 15.3 73.9 | Archmage Lan'dalock
do Our Man in Theramore | Dustwallow Marsh 66.2 45.1
turnin Our Man in Theramore | Dustwallow Marsh 66.2 45.1 | Sully McCleary
accept Watch Yer Back | Dustwallow Marsh 66.2 45.1 | Sully McCleary
do Watch Yer Back | Dustwallow Marsh 63.4 42.3
turnin Watch Yer Back | Dustwallow Marsh 63.4 42.3 | Sully McCleary
accept The Return of the King? | Dustwallow Marsh 63.4 42.3 | Sully McCleary
do The Return of the King? | Dustwallow Marsh 66.3 49.4
turnin The Return of the King? | Dustwallow Marsh 63.4 42.3 | Sully McCleary
accept A Bit of Wet Work | Dustwallow Marsh 63.4 42.3 | Sully McCleary
accept The Secret Prison | Dustwallow Marsh 63.4 42.3 | Sully McCleary
turnin A Bit of Wet Work | Dustwallow Marsh 63.4 42.3 | Sully McCleary
accept The Man in the Iron Chains | Dustwallow Marsh 75.3 14.1 | Mason Connery
goto Dustwallow Marsh 75.3 14.1 | Alcaz Prison entrance
do The Secret Prison | Dustwallow Marsh 75.3 14.1
do The Dragon's Journal | Dustwallow Marsh 75.3 14.1
do The Man in the Iron Chains | Dustwallow Marsh 75.3 14.1
turnin The Secret Prison | Dustwallow Marsh 75.3 14.1 | Perfumed Note
turnin The Man in the Iron Chains | Dustwallow Marsh 75.3 14.1 | Mason Connery
accept More Valuable Than Gold | Dustwallow Marsh 75.3 14.1 | Mason Connery
accept Somber News | Dustwallow Marsh 75.3 14.1 | Perfumed Note
turnin Somber News | Dustwallow Marsh 63.4 42.3 | Sully McCleary
do More Valuable Than Gold | Westfall 43.4 67.8
turnin More Valuable Than Gold | Westfall 43.4 67.9 | Connery's Trunk
accept State Secrets #96377 | Stormwind City 78.3 71.1 | Renzik "The Shiv"
turnin The Dragon's Journal | Alterac Mountains 15.3 73.9 | Archmage Lan'dalock
do State Secrets #96377 | Dustwallow Marsh 75.3 14.1
turnin State Secrets #96377 | Stormwind City 78.3 71.1 | Renzik "The Shiv"
accept State Secrets #96379 | Stranglethorn Vale 28.5 75.8 | Rix Xizzix
turnin State Secrets #96379 | Stranglethorn Vale 28.5 75.8 | Rix Xizzix
]==] },
{ name = "Alcaz Prison quests 53-53 (Horde)", faction = "H", text = [==[
# Dungeon guide for Alcaz Prison (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Elite of the Elite | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
turnin The Elite of the Elite | Dustwallow Marsh 70.3 18.8 | Sergeant Ulka
accept Right Place, Wrong Time | Dustwallow Marsh 70.3 18.8 | Sergeant Ulka
do Right Place, Wrong Time | Dustwallow Marsh 70.3 18.8
turnin Right Place, Wrong Time | Dustwallow Marsh 70.3 18.8 | Sergeant Ulka
accept A Little Payback | Dustwallow Marsh 70.3 18.8 | Sergeant Ulka
accept Blood Red Bandanas | Dustwallow Marsh 70.3 18.8 | Sergeant Ulka
accept No Orc Left Behind | Dustwallow Marsh 70.3 18.8 | Sergeant Ulka
accept The Man in the Iron Chains | Dustwallow Marsh 75.3 14.1 | Mason Connery
goto Dustwallow Marsh 75.3 14.1 | Alcaz Prison entrance
do No Orc Left Behind | Dustwallow Marsh 75.3 14.1
do The Man in the Iron Chains | Dustwallow Marsh 75.3 14.1
do Blood Red Bandanas | Dustwallow Marsh 75.3 14.1
turnin No Orc Left Behind | Dustwallow Marsh 75.3 14.1 | Commander Folkar
turnin The Man in the Iron Chains | Dustwallow Marsh 75.3 14.1 | Mason Connery
accept More Valuable Than Gold | Dustwallow Marsh 75.3 14.1 | Mason Connery
accept The Honor of the Kor'kron | Dustwallow Marsh 75.3 14.1 | Commander Folkar
do The Honor of the Kor'kron | Dustwallow Marsh 75.3 14.1
turnin The Honor of the Kor'kron | Dustwallow Marsh 75.3 14.1 | Perfumed Note
accept Bad News for Folkar | Dustwallow Marsh 75.3 14.1 | Perfumed Note
turnin Bad News for Folkar | Dustwallow Marsh 75.3 14.1 | Commander Folkar
accept Thrall Needs to Know | Dustwallow Marsh 75.3 14.1 | Commander Folkar
do A Little Payback | Dustwallow Marsh 75.3 14.1
turnin A Little Payback | Dustwallow Marsh 70.3 18.8 | Sergeant Ulka
do More Valuable Than Gold | Westfall 43.4 67.8
turnin More Valuable Than Gold | Westfall 43.4 67.9 | Connery's Trunk
accept State Secrets #96379 | Stranglethorn Vale 28.5 75.8 | Rix Xizzix
turnin State Secrets #96379 | Stranglethorn Vale 28.5 75.8 | Rix Xizzix
turnin Blood Red Bandanas | Orgrimmar 34.3 39.4 | Eitrigg
turnin Thrall Needs to Know | Orgrimmar 31.7 37.8 | Thrall
accept State Secrets #96376 | Orgrimmar 32.3 35.8 | Nazgrel
do State Secrets #96376 | Dustwallow Marsh 75.3 14.1
turnin State Secrets #96376 | Orgrimmar 32.3 35.8 | Nazgrel
]==] },
{ name = "Blackmaw Hold quests 55-60 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Blackmaw Hold (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Beneath Nordrassil #92345 | Azshara 11.8 78.4 | Commander Truesong
accept Claws That Rend, Tusks that Gore | Azshara 42.4 42.6 | Ogtinc
accept The Legashi Threat | Azshara 42.0 38.9 | Ekkal
do The Legashi Threat | Azshara 57.1 21.4
turnin The Legashi Threat | Azshara 42.0 38.9 | Ekkal
accept Report to Rageroar | Azshara 42.0 38.9 | Ekkal
accept The Twin Bears | Azshara 41.3 20.1 | Lorekeeper Nok
turnin Report to Rageroar | Azshara 42.3 20.1 | Gatekeeper Rageroar
accept Missing Blackmaw Scouts | Azshara 42.3 20.1 | Gatekeeper Rageroar
turnin Missing Blackmaw Scouts | Azshara 63.0 21.4 | Korsa
accept Master Feardred | Azshara 63.0 21.4 | Korsa
accept Thinning Their Forces | Azshara 63.0 21.4 | Korsa
do Thinning Their Forces | Azshara 63.0 18.4
do Master Feardred | Azshara 61.7 25.4
turnin Thinning Their Forces | Azshara 63.0 21.4 | Korsa
turnin Master Feardred | Azshara 63.0 21.4 | Korsa
accept Return to Rageroar | Azshara 63.0 21.4 | Korsa
goto Azshara 38.6 33.2 | Blackmaw Hold entrance
do Claws That Rend, Tusks that Gore | Azshara 38.6 33.2
do The Twin Bears | Azshara 38.6 33.2
turnin Return to Rageroar | Azshara 42.3 20.1 | Gatekeeper Rageroar
accept Timbermaw Reinforcements | Azshara 42.3 20.1 | Gatekeeper Rageroar
turnin The Twin Bears | Azshara 41.3 20.1 | Lorekeeper Nok
turnin Timbermaw Reinforcements | Felwood 65.2 2.7 | Gorn One Eye
accept Chieftain Bloodmaw | Felwood 65.2 2.7 | Gorn One Eye
do Chieftain Bloodmaw | Felwood 62.8 7.7
turnin Chieftain Bloodmaw | Felwood 65.2 2.7 | Gorn One Eye
accept Blackmaw Counter-Offensive | Felwood 65.2 2.7 | Gorn One Eye
turnin Beneath Nordrassil #92345 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
accept Get to the Roots of It #92344 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
accept Blackmaw Magic #97173 | Alterac Mountains 15.4 74.1 | Archmage Timear
do Blackmaw Counter-Offensive | Azshara 66.8 18.8
turnin Blackmaw Counter-Offensive | Azshara 42.3 20.1 | Gatekeeper Rageroar
accept Blackmaw Reclamation | Azshara 42.3 20.1 | Gatekeeper Rageroar
do Blackmaw Magic #97173 | Azshara 38.6 33.2
do Get to the Roots of It #92344 | Azshara 38.6 33.2
turnin Get to the Roots of It #92344 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
turnin Blackmaw Magic #97173 | Alterac Mountains 15.4 74.1 | Archmage Timear
turnin Claws That Rend, Tusks that Gore | Azshara 42.4 42.6 | Ogtinc
accept Blackmaw Pouches #97327 | Azshara 42.0 38.9 | Ekkal
do Blackmaw Pouches #97327 | Azshara 38.8 33.4
do Blackmaw Reclamation | Azshara 38.6 33.2
turnin Blackmaw Pouches #97327 | Azshara 42.0 38.9 | Ekkal
turnin Blackmaw Reclamation | Azshara 42.3 20.1 | Gatekeeper Rageroar
]==] },
{ name = "Blackmaw Hold quests 55-60 (Horde)", faction = "H", text = [==[
# Dungeon guide for Blackmaw Hold (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Reliquary of Tyr | Tirisfal Glades 17.6 67.6 | Knight of Mourning
accept Claws That Rend, Tusks that Gore | Azshara 42.4 42.6 | Ogtinc
accept The Legashi Threat | Azshara 42.0 38.9 | Ekkal
do The Legashi Threat | Azshara 57.1 21.4
turnin The Legashi Threat | Azshara 42.0 38.9 | Ekkal
accept Report to Rageroar | Azshara 42.0 38.9 | Ekkal
accept The Twin Bears | Azshara 41.3 20.1 | Lorekeeper Nok
turnin Report to Rageroar | Azshara 42.3 20.1 | Gatekeeper Rageroar
accept Missing Blackmaw Scouts | Azshara 42.3 20.1 | Gatekeeper Rageroar
turnin Missing Blackmaw Scouts | Azshara 63.0 21.4 | Korsa
accept Master Feardred | Azshara 63.0 21.4 | Korsa
accept Thinning Their Forces | Azshara 63.0 21.4 | Korsa
do Thinning Their Forces | Azshara 63.0 18.4
do Master Feardred | Azshara 61.7 25.4
turnin Thinning Their Forces | Azshara 63.0 21.4 | Korsa
turnin Master Feardred | Azshara 63.0 21.4 | Korsa
accept Return to Rageroar | Azshara 63.0 21.4 | Korsa
goto Azshara 38.6 33.2 | Blackmaw Hold entrance
do The Reliquary of Tyr | Azshara 38.6 33.2
do The Twin Bears | Azshara 38.6 33.2
turnin Return to Rageroar | Azshara 42.3 20.1 | Gatekeeper Rageroar
accept Timbermaw Reinforcements | Azshara 42.3 20.1 | Gatekeeper Rageroar
turnin The Twin Bears | Azshara 41.3 20.1 | Lorekeeper Nok
turnin The Reliquary of Tyr | Tirisfal Glades 17.6 67.6 | Knight of Mourning
accept Blackmaw Magic #97198 | Mulgore 33.4 22.6 | Muln Earthfury
accept Get to the Roots of It #92343 | Thunder Bluff 75.6 31.6 | Nara Wildmane
turnin Timbermaw Reinforcements | Felwood 65.2 2.7 | Gorn One Eye
accept Chieftain Bloodmaw | Felwood 65.2 2.7 | Gorn One Eye
do Chieftain Bloodmaw | Felwood 62.8 7.7
turnin Chieftain Bloodmaw | Felwood 65.2 2.7 | Gorn One Eye
accept Blackmaw Counter-Offensive | Felwood 65.2 2.7 | Gorn One Eye
do Blackmaw Counter-Offensive | Azshara 66.8 18.8
turnin Blackmaw Counter-Offensive | Azshara 42.3 20.1 | Gatekeeper Rageroar
accept Blackmaw Reclamation | Azshara 42.3 20.1 | Gatekeeper Rageroar
do Claws That Rend, Tusks that Gore | Azshara 38.6 33.2
do Blackmaw Magic #97198 | Azshara 38.6 33.2
do Get to the Roots of It #92343 | Azshara 38.6 33.2
turnin Get to the Roots of It #92343 | Thunder Bluff 75.6 31.6 | Nara Wildmane
turnin Blackmaw Magic #97198 | Mulgore 33.4 22.6 | Muln Earthfury
turnin Claws That Rend, Tusks that Gore | Azshara 42.4 42.6 | Ogtinc
accept Blackmaw Pouches #97327 | Azshara 42.0 38.9 | Ekkal
do Blackmaw Pouches #97327 | Azshara 38.8 33.4
do Blackmaw Reclamation | Azshara 38.6 33.2
turnin Blackmaw Pouches #97327 | Azshara 42.0 38.9 | Ekkal
turnin Blackmaw Reclamation | Azshara 42.3 20.1 | Gatekeeper Rageroar
]==] },
{ name = "Shaper's Terrace quests 60-60 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Shaper's Terrace (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Mapping the Way Forward | Ironforge 71.5 15.7 | Curator Thorius
accept Panic at the Digsite | Ironforge 71.5 15.7 | Curator Thorius
goto Un'Goro Crater 48.0 6.0 | Shaper's Terrace entrance
do Panic at the Digsite | Un'Goro Crater 48.0 6.0
do Mapping the Way Forward | Un'Goro Crater 48.0 6.0
turnin Panic at the Digsite | Ironforge 71.5 15.7 | Curator Thorius
turnin Mapping the Way Forward | Ironforge 71.5 15.7 | Curator Thorius
]==] },
{ name = "Shaper's Terrace quests 60-60 (Horde)", faction = "H", text = [==[
# Dungeon guide for Shaper's Terrace (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Dark Crystal | Undercity 48.8 69.3 | Master Apothecary Faranell
accept Essence of Seeping Slimes | Undercity 47.4 73.4 | Chemist Fuely
accept Crystalline Elements | Mulgore 35.0 22.1 | Mayena Earthseeker
goto Un'Goro Crater 48.0 6.0 | Shaper's Terrace entrance
do The Dark Crystal | Un'Goro Crater 48.0 6.0
do Essence of Seeping Slimes | Un'Goro Crater 48.0 6.0
do Crystalline Elements | Un'Goro Crater 48.0 6.0
turnin Crystalline Elements | Mulgore 35.0 22.1 | Mayena Earthseeker
turnin The Dark Crystal | Undercity 48.8 69.3 | Master Apothecary Faranell
turnin Essence of Seeping Slimes | Undercity 47.4 73.4 | Chemist Fuely
]==] },
{ name = "Ragefire Chasm quests 15-16 (Horde)", faction = "H", text = [==[
# Dungeon guide for Ragefire Chasm (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Power to Destroy... | Undercity 56.2 92.2 | Varimathras
accept Testing an Enemy's Strength | Thunder Bluff 70.1 29.5 | Rahauro
accept Searching for the Lost Satchel | Thunder Bluff 70.1 29.5 | Rahauro
accept Hidden Enemies #5726 | Orgrimmar 31.7 37.8 | Thrall
do Hidden Enemies #5726 | Durotar 53.0 9.0
turnin Hidden Enemies #5726 | Orgrimmar 31.7 37.8 | Thrall
accept Hidden Enemies #5727 | Orgrimmar 31.7 37.8 | Thrall
accept Slaying the Beast | Orgrimmar 49.5 50.6 | Neeru Fireblade
do Hidden Enemies #5727 | Orgrimmar 49.5 50.6
turnin Hidden Enemies #5727 | Orgrimmar 31.7 37.8 | Thrall
accept Hidden Enemies #5728 | Orgrimmar 31.7 37.8 | Thrall
goto Orgrimmar 52.6 49.0 | Ragefire Chasm entrance
do The Power to Destroy... | Orgrimmar 52.6 49.0
turnin Searching for the Lost Satchel | Orgrimmar 52.6 49.0 | Maur Grimtotem
accept Returning the Lost Satchel | Orgrimmar 52.6 49.0 | Maur Grimtotem
do Testing an Enemy's Strength | Orgrimmar 52.6 49.0
do Hidden Enemies #5728 | Orgrimmar 52.6 49.0
do Slaying the Beast | Orgrimmar 52.6 49.0
turnin Slaying the Beast | Orgrimmar 49.5 50.6 | Neeru Fireblade
turnin Hidden Enemies #5728 | Orgrimmar 31.7 37.8 | Thrall
turnin Returning the Lost Satchel | Thunder Bluff 70.1 29.5 | Rahauro
turnin Testing an Enemy's Strength | Thunder Bluff 70.1 29.5 | Rahauro
turnin The Power to Destroy... | Undercity 56.2 92.2 | Varimathras
]==] },
{ name = "Wailing Caverns quests 17-21 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Wailing Caverns (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Raptor Horns | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Trouble at the Docks | The Barrens 63.1 37.6 | Crane Operator Bigglefuzz
do Raptor Horns | The Barrens 60.2 32.2
accept Deviate Hides | The Barrens 46.0 35.7 | Nalpak
accept Deviate Eradication | The Barrens 46.0 35.7 | Ebru
do Trouble at the Docks | The Barrens 46.5 35.5
do Deviate Hides | The Barrens 46.2 34.6
goto The Barrens 46.0 36.5 | Wailing Caverns entrance
do Deviate Eradication | The Barrens 46.0 36.5
turnin Deviate Hides | The Barrens 46.0 35.7 | Nalpak
turnin Deviate Eradication | The Barrens 46.0 35.7 | Ebru
turnin Raptor Horns | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin Trouble at the Docks | The Barrens 63.1 37.6 | Crane Operator Bigglefuzz
accept Smart Drinks | The Barrens 62.4 37.6 | Mebok Mizzyrix
do Smart Drinks | The Barrens 49.3 33.8
turnin Smart Drinks | The Barrens 62.4 37.6 | Mebok Mizzyrix
]==] },
{ name = "Wailing Caverns quests 16-22 (Horde)", faction = "H", text = [==[
# Dungeon guide for Wailing Caverns (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Raptor Horns | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Trouble at the Docks | The Barrens 63.1 37.6 | Crane Operator Bigglefuzz
do Raptor Horns | The Barrens 60.2 32.2
accept The Forgotten Pools | The Barrens 52.3 31.9 | Tonga Runetotem
accept Deviate Hides | The Barrens 46.0 35.7 | Nalpak
do Trouble at the Docks | The Barrens 46.5 35.5
do Deviate Hides | The Barrens 46.2 34.6
do The Forgotten Pools | The Barrens 45.1 22.5
turnin The Forgotten Pools | The Barrens 52.3 31.9 | Tonga Runetotem
accept The Stagnant Oasis | The Barrens 52.3 31.9 | Tonga Runetotem
do The Stagnant Oasis | The Barrens 55.6 42.8
turnin Raptor Horns | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin Trouble at the Docks | The Barrens 63.1 37.6 | Crane Operator Bigglefuzz
accept Smart Drinks | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin The Stagnant Oasis | The Barrens 52.3 31.9 | Tonga Runetotem
accept Altered Beings | The Barrens 52.3 31.9 | Tonga Runetotem
do Smart Drinks | The Barrens 49.3 33.8
do Altered Beings | The Barrens 48.0 40.0
turnin Altered Beings | The Barrens 52.3 31.9 | Tonga Runetotem
accept Hamuul Runetotem | The Barrens 52.3 31.9 | Tonga Runetotem
turnin Smart Drinks | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin Hamuul Runetotem | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
accept Nara Wildmane | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
turnin Nara Wildmane | Thunder Bluff 75.6 31.6 | Nara Wildmane
accept Leaders of the Fang | Thunder Bluff 75.6 31.6 | Nara Wildmane
accept Serpentbloom | Thunder Bluff 22.8 20.9 | Apothecary Zamah
do Serpentbloom | The Barrens 47.7 32.2
turnin Deviate Hides | The Barrens 46.0 35.7 | Nalpak
accept Deviate Eradication | The Barrens 46.0 35.7 | Ebru
goto The Barrens 46.0 36.5 | Wailing Caverns entrance
do Leaders of the Fang | The Barrens 46.0 36.5
do Deviate Eradication | The Barrens 46.0 36.5
turnin Deviate Eradication | The Barrens 46.0 35.7 | Ebru
turnin Leaders of the Fang | Thunder Bluff 75.6 31.6 | Nara Wildmane
turnin Serpentbloom | Thunder Bluff 22.8 20.9 | Apothecary Zamah
]==] },
{ name = "The Deadmines quests 17-22 (Alliance)", faction = "A", text = [==[
# Dungeon guide for The Deadmines (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Collecting Memories | Stormwind City 70.3 40.8 | Wilder Thistlenettle
accept Oh Brother... | Stormwind City 70.3 40.8 | Wilder Thistlenettle
accept Underground Assault | Stormwind City 62.6 34.1 | Shoni the Shilent
accept The Defias Brotherhood #65 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept Destruction in Deadmines #92753 | Westfall 52.5 53.0 | Alba Fairmoon
goto Westfall 42.5 71.7 | The Deadmines entrance
do Destruction in Deadmines #92753 | Westfall 52.0 49.2
do Underground Assault | Westfall 42.5 71.7
turnin Destruction in Deadmines #92753 | Westfall 38.7 83.7 | Alba Fairmoon
do Oh Brother... | Westfall 42.2 82.6
do Collecting Memories | Westfall 41.6 81.7
turnin The Defias Brotherhood #65 | Redridge Mountains 21.4 45.4 | Wiley the Black
accept The Defias Brotherhood #132 | Redridge Mountains 21.4 45.4 | Wiley the Black
turnin The Defias Brotherhood #132 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept The Defias Brotherhood #135 | Westfall 56.3 47.5 | Gryan Stoutmantle
turnin The Defias Brotherhood #135 | Stormwind City 78.3 70.7 | Master Mathias Shaw
accept The Defias Brotherhood #141 | Stormwind City 78.3 70.7 | Master Mathias Shaw
turnin Oh Brother... | Stormwind City 70.3 40.8 | Wilder Thistlenettle
turnin Collecting Memories | Stormwind City 70.3 40.8 | Wilder Thistlenettle
turnin Underground Assault | Stormwind City 62.6 34.1 | Shoni the Shilent
turnin The Defias Brotherhood #141 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept The Defias Brotherhood #142 | Westfall 56.3 47.5 | Gryan Stoutmantle
do The Defias Brotherhood #142 | Westfall 45.1 69.3
turnin The Defias Brotherhood #142 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept The Defias Brotherhood #155 | Westfall 55.7 47.5 | The Defias Traitor
do The Defias Brotherhood #155 | Westfall 42.6 71.5
turnin The Defias Brotherhood #155 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept Red Silk Bandanas | Westfall 56.7 47.4 | Scout Riell
accept The Defias Brotherhood #166 | Westfall 56.3 47.5 | Gryan Stoutmantle
do Red Silk Bandanas | Westfall 43.0 73.7
do The Defias Brotherhood #166 | Westfall 42.5 71.7
turnin Red Silk Bandanas | Westfall 56.7 47.4 | Scout Riell
turnin The Defias Brotherhood #166 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept The Test of Righteousness #1654 | Dun Morogh 52.5 36.9 | Jordan Stilwell
do The Test of Righteousness #1654 | Westfall 42.5 71.7
turnin The Test of Righteousness #1654 | Dun Morogh 52.5 36.9 | Jordan Stilwell
]==] },
{ name = "Shadowfang Keep quests 23-27 (Horde)", faction = "H", text = [==[
# Dungeon guide for Shadowfang Keep (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Book of Ur | Undercity 53.7 54.5 | Keeper Bel'dugur
accept Deathstalkers in Shadowfang | Silverpine Forest 43.4 40.9 | High Executor Hadrec
accept Arugal Must Die | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
turnin Deathstalkers in Shadowfang | Silverpine Forest 44.8 67.8 | Deathstalker Vincent
goto Silverpine Forest 44.8 67.8 | Shadowfang Keep entrance
do Arugal Must Die | Silverpine Forest 44.8 67.8
do The Book of Ur | Silverpine Forest 44.8 67.8
accept The Horn of Xelthos #78261 | Silverpine Forest 47.1 71.0 | Dead Drop
do The Horn of Xelthos #78261 | Silverpine Forest 44.8 67.8
turnin The Book of Ur | Undercity 53.7 54.5 | Keeper Bel'dugur
turnin Arugal Must Die | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
turnin The Horn of Xelthos #78261 | Silverpine Forest 47.1 71.0 | Dead Drop
]==] },
{ name = "Blackfathom Deeps quests 23-27 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Blackfathom Deeps (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Knowledge in the Deeps | Ironforge 50.8 5.6 | Gerrig Bonegrip
accept In Search of Thaelrid | Darnassus 55.4 25.0 | Dawnwatcher Shaedlass
accept Twilight Falls | Darnassus 55.2 24.0 | Argent Guard Manados
accept Researching the Corruption | Darkshore 38.3 43.0 | Gershala Nightwhisper
do Researching the Corruption | Darkshore 31.2 92.6
turnin Researching the Corruption | Darkshore 38.3 43.0 | Gershala Nightwhisper
accept The Orb of Soran'ruk | The Barrens 49.3 57.2 | Doan Karhan
turnin In Search of Thaelrid | Ashenvale 14.5 14.2 | Argent Guard Thaelrid
accept Blackfathom Villainy #1200 | Ashenvale 14.5 14.2 | Argent Guard Thaelrid
goto Ashenvale 14.5 14.2 | Blackfathom Deeps entrance
do Knowledge in the Deeps | Ashenvale 14.5 14.2
do Twilight Falls | Ashenvale 14.5 14.2
do Blackfathom Villainy #1200 | Ashenvale 14.5 14.2
do The Orb of Soran'ruk | Ashenvale 14.5 14.2
turnin Knowledge in the Deeps | Ironforge 50.8 5.6 | Gerrig Bonegrip
turnin Twilight Falls | Darnassus 55.2 24.0 | Argent Guard Manados
turnin Blackfathom Villainy #1200 | Darnassus 56.2 24.4 | Dawnwatcher Selgorm
turnin The Orb of Soran'ruk | The Barrens 49.3 57.2 | Doan Karhan
]==] },
{ name = "Blackfathom Deeps quests 22-27 (Horde)", faction = "H", text = [==[
# Dungeon guide for Blackfathom Deeps (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept In Search of Thaelrid | Darnassus 55.4 25.0 | Dawnwatcher Shaedlass
accept The Orb of Soran'ruk | The Barrens 49.3 57.2 | Doan Karhan
accept Trouble in the Deeps | Stonetalon Mountains 47.4 64.2 | Tsunaman
turnin Trouble in the Deeps | Ashenvale 11.6 34.3 | Je'neu Sancrea
accept The Essence of Aku'Mai | Ashenvale 11.6 34.3 | Je'neu Sancrea
accept Allegiance to the Old Gods #6565 | Ashenvale 11.6 34.3 | Je'neu Sancrea
turnin In Search of Thaelrid | Ashenvale 14.5 14.2 | Argent Guard Thaelrid
accept Blackfathom Villainy #6561 | Ashenvale 14.5 14.2 | Argent Guard Thaelrid
do The Essence of Aku'Mai | Ashenvale 13.6 13.1
goto Ashenvale 14.5 14.2 | Blackfathom Deeps entrance
do Allegiance to the Old Gods #6565 | Ashenvale 14.5 14.2
do Blackfathom Villainy #6561 | Ashenvale 14.5 14.2
turnin The Essence of Aku'Mai | Ashenvale 11.6 34.3 | Je'neu Sancrea
turnin Allegiance to the Old Gods #6565 | Ashenvale 11.6 34.3 | Je'neu Sancrea
accept Amongst the Ruins | Ashenvale 11.6 34.3 | Je'neu Sancrea
do Amongst the Ruins | Ashenvale 14.5 14.2
turnin Amongst the Ruins | Ashenvale 11.6 34.3 | Je'neu Sancrea
do The Orb of Soran'ruk | Ashenvale 14.5 14.2
turnin The Orb of Soran'ruk | The Barrens 49.3 57.2 | Doan Karhan
turnin Blackfathom Villainy #6561 | Thunder Bluff 71.1 34.2 | Bashana Runetotem
]==] },
{ name = "The Stockade quests 25-29 (Alliance)", faction = "A", text = [==[
# Dungeon guide for The Stockade (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Crime and Punishment | Duskwood 71.9 47.8 | Councilman Millstipe
accept What Comes Around... | Redridge Mountains 21.2 46.6 | Guard Berton
accept The Color of Blood | Stormwind City 76.4 63.7 | Nikova Raskol
accept Quell the Uprising | Stormwind City 51.5 69.4 | Warden Thelwater
accept The Stockade Riots | Stormwind City 51.5 69.4 | Warden Thelwater
goto Stormwind City 52.4 70.0 | The Stockade entrance
do Crime and Punishment | Stormwind City 52.4 70.0
do What Comes Around... | Stormwind City 52.4 70.0
do The Stockade Riots | Stormwind City 52.4 70.0
do Quell the Uprising | Stormwind City 52.4 70.0
do The Color of Blood | Stormwind City 52.4 70.0
turnin The Stockade Riots | Stormwind City 51.5 69.4 | Warden Thelwater
turnin Quell the Uprising | Stormwind City 51.5 69.4 | Warden Thelwater
turnin The Color of Blood | Stormwind City 76.4 63.7 | Nikova Raskol
turnin Crime and Punishment | Duskwood 71.9 47.8 | Councilman Millstipe
turnin What Comes Around... | Redridge Mountains 21.2 46.6 | Guard Berton
accept The Dark Iron War | Wetlands 49.7 18.2 | Motley Garmason
do The Dark Iron War | Wetlands 48.0 16.6
turnin The Dark Iron War | Wetlands 49.7 18.2 | Motley Garmason
accept The Fury Runs Deep | Wetlands 49.7 18.2 | Motley Garmason
do The Fury Runs Deep | Stormwind City 52.4 70.0
turnin The Fury Runs Deep | Wetlands 49.7 18.2 | Motley Garmason
]==] },
{ name = "Gnomeregan quests 26-35 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Gnomeregan (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Tinkmaster Overspark | Stormwind City 51.0 48.4 | Brother Sarno
accept Gyrodrillmatic Excavationators | Stormwind City 62.6 34.1 | Shoni the Shilent
accept Save Techbot's Brain! | Ironforge 69.6 50.3 | Tinkmaster Overspark
accept The Day After | Ironforge 69.2 50.6 | Gnoarn
accept Essential Artificials | Ironforge 67.9 46.1 | Klockmort Spannerspan
turnin The Day After | Dun Morogh 45.9 49.4 | Ozzie Togglevolt
accept Gnogaine | Dun Morogh 45.9 49.4 | Ozzie Togglevolt
goto Dun Morogh 24.3 39.8 | Gnomeregan entrance
do Essential Artificials | Dun Morogh 24.3 39.8
do Gyrodrillmatic Excavationators | Dun Morogh 21.8 33.1
do Save Techbot's Brain! | Dun Morogh 19.8 31.9
do Gnogaine | Dun Morogh 20.9 36.0
turnin Gnogaine | Dun Morogh 45.9 49.4 | Ozzie Togglevolt
accept The Only Cure is More Green Glow | Dun Morogh 45.9 49.4 | Ozzie Togglevolt
turnin Save Techbot's Brain! | Ironforge 69.6 50.3 | Tinkmaster Overspark
accept Data Rescue | Ironforge 69.8 48.1 | Master Mechanic Castpipe
accept A Fine Mess | Dun Morogh 24.3 39.8 | Kernobee
accept The Sparklematic 5200! #2951 | Dun Morogh 24.3 39.8 | The Sparklematic 5200
do Data Rescue | Dun Morogh 24.3 39.8
do The Only Cure is More Green Glow | Dun Morogh 24.3 39.8
do A Fine Mess | Dun Morogh 24.3 39.8
turnin The Only Cure is More Green Glow | Dun Morogh 45.9 49.4 | Ozzie Togglevolt
turnin A Fine Mess | Stranglethorn Vale 27.6 77.5 | Scooty
turnin Gyrodrillmatic Excavationators | Stormwind City 62.6 34.1 | Shoni the Shilent
accept Klockmort's Essentials | Darnassus 59.5 45.4 | Mathiel
accept Castpipe's Task | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
turnin Essential Artificials | Ironforge 67.9 46.1 | Klockmort Spannerspan
turnin Klockmort's Essentials | Ironforge 67.9 46.1 | Klockmort Spannerspan
turnin Data Rescue | Ironforge 69.8 48.1 | Master Mechanic Castpipe
turnin Tinkmaster Overspark | Ironforge 69.6 50.3 | Tinkmaster Overspark
turnin Castpipe's Task | Ironforge 69.8 48.1 | Master Mechanic Castpipe
accept The Grand Betrayal | Ironforge 68.8 49.0 | High Tinker Mekkatorque
do The Sparklematic 5200! #2951 | Dun Morogh 20.6 37.0
do The Grand Betrayal | Dun Morogh 24.3 39.8
turnin The Sparklematic 5200! #2951 | Dun Morogh 24.3 39.8 | The Sparklematic 5200
accept The Sparklematic 5200! #2952 | Dun Morogh 24.3 39.8 | The Sparklematic 5200
turnin The Sparklematic 5200! #2952 | Dun Morogh 24.3 39.8 | The Sparklematic 5200
accept Return of the Ring #2947 | Dun Morogh 24.3 39.8 | The Sparklematic 5200
turnin Return of the Ring #2947 | Ironforge 36.4 3.6 | Talvash del Kissel
turnin The Grand Betrayal | Ironforge 68.8 49.0 | High Tinker Mekkatorque
]==] },
{ name = "Gnomeregan quests 30-35 (Horde)", faction = "H", text = [==[
# Dungeon guide for Gnomeregan (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept A Fine Mess | Dun Morogh 24.3 39.8 | Kernobee
accept The Sparklematic 5200! #2951 | Dun Morogh 24.3 39.8 | The Sparklematic 5200
accept Return of the Ring #2949 | Dun Morogh 24.3 39.8 | The Sparklematic 5200
goto Dun Morogh 24.3 39.8 | Gnomeregan entrance
do A Fine Mess | Dun Morogh 24.3 39.8
turnin Return of the Ring #2949 | Orgrimmar 76.0 25.4 | Nogg
accept Chief Engineer Scooty | Orgrimmar 75.5 25.4 | Sovik
accept Rig Wars | Orgrimmar 76.0 25.4 | Nogg
turnin A Fine Mess | Stranglethorn Vale 27.6 77.5 | Scooty
turnin Chief Engineer Scooty | Stranglethorn Vale 27.6 77.5 | Scooty
accept Gnomer-gooooone! | Stranglethorn Vale 27.6 77.5 | Scooty
do Gnomer-gooooone! | Stranglethorn Vale 27.6 77.5
turnin Gnomer-gooooone! | Stranglethorn Vale 27.6 77.5 | Scooty
do The Sparklematic 5200! #2951 | Dun Morogh 20.6 37.0
turnin The Sparklematic 5200! #2951 | Dun Morogh 24.3 39.8 | The Sparklematic 5200
accept The Sparklematic 5200! #2952 | Dun Morogh 24.3 39.8 | The Sparklematic 5200
turnin The Sparklematic 5200! #2952 | Dun Morogh 24.3 39.8 | The Sparklematic 5200
do Rig Wars | Dun Morogh 24.3 39.8
turnin Rig Wars | Orgrimmar 76.0 25.4 | Nogg
]==] },
{ name = "Razorfen Kraul quests 26-34 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Razorfen Kraul (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Rethban Gauntlet | Redridge Mountains 21.5 44.7 | Yorus Barleybrew
do The Rethban Gauntlet | Redridge Mountains 14.0 24.7
turnin The Rethban Gauntlet | Redridge Mountains 21.5 44.7 | Yorus Barleybrew
accept The Shieldsmith | Redridge Mountains 21.5 44.7 | Yorus Barleybrew
turnin The Shieldsmith | Stormwind City 64.6 37.2 | Furen Longbeard
accept Fire Hardened Mail | Stormwind City 64.6 37.2 | Furen Longbeard
goto The Barrens 42.9 90.2 | Razorfen Kraul entrance
do Fire Hardened Mail | Wetlands 50.3 61.0
accept Blueleaf Tubers | The Barrens 62.4 37.6 | Mebok Mizzyrix
do Blueleaf Tubers | The Barrens 62.3 37.6
turnin Blueleaf Tubers | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin Fire Hardened Mail | Stormwind City 64.6 37.2 | Furen Longbeard
accept Mortality Wanes | The Barrens 42.9 90.2 | Heralath Fallowbrook
accept Willix the Importer | The Barrens 42.9 90.2 | Willix the Importer
do Mortality Wanes | The Barrens 42.9 90.2
do Willix the Importer | The Barrens 42.9 90.2
turnin Willix the Importer | The Barrens 42.9 90.2 | Willix the Importer
turnin Mortality Wanes | Darnassus 69.5 67.8 | Treshala Fallowbrook
accept The Crone of the Kraul | Feralas 89.6 46.6 | Falfindel Waywarder
do The Crone of the Kraul | The Barrens 42.9 90.2
turnin The Crone of the Kraul | Feralas 89.6 46.6 | Falfindel Waywarder
accept Call of Air #94789 | Ironforge 47.1 13.8 | Eldrun Stormbreaker
turnin Call of Air #94789 | Arathi Highlands 59.8 27.6 | Veyric Thunderhame
accept Elemental Aid #96264 | Arathi Highlands 59.8 27.6 | Veyric Thunderhame
do Elemental Aid #96264 | The Barrens 42.9 90.2
turnin Elemental Aid #96264 | Arathi Highlands 59.8 27.6 | Veyric Thunderhame
]==] },
{ name = "Razorfen Kraul quests 26-34 (Horde)", faction = "H", text = [==[
# Dungeon guide for Razorfen Kraul (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Blueleaf Tubers | The Barrens 62.4 37.6 | Mebok Mizzyrix
goto The Barrens 42.9 90.2 | Razorfen Kraul entrance
do Blueleaf Tubers | The Barrens 62.3 37.6
accept Trial at the Field of Giants | The Barrens 44.7 59.4 | Ruga Ragetotem
do Trial at the Field of Giants | The Barrens 43.5 69.4
turnin Trial at the Field of Giants | The Barrens 44.7 59.4 | Ruga Ragetotem
accept Brutal Armor | The Barrens 57.2 30.3 | Thun'grim Firegaze
turnin Blueleaf Tubers | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Willix the Importer | The Barrens 42.9 90.2 | Willix the Importer
do Willix the Importer | The Barrens 42.9 90.2
turnin Willix the Importer | The Barrens 42.9 90.2 | Willix the Importer
do Brutal Armor | The Barrens 42.9 90.2
turnin Brutal Armor | The Barrens 57.2 30.3 | Thun'grim Firegaze
accept A Vengeful Fate | Thunder Bluff 36.0 59.9 | Auld Stonespire
do A Vengeful Fate | The Barrens 42.9 90.2
turnin A Vengeful Fate | Thunder Bluff 36.0 59.9 | Auld Stonespire
accept Call of Air #1531 | Orgrimmar 38.0 37.7 | Searn Firewarder
turnin Call of Air #1531 | Thousand Needles 53.5 42.6 | Prate Cloudseer
accept Elemental Aid #79360 | Thousand Needles 46.1 51.7 | Rau Cliffrunner
accept Going, Going, Guano! | Undercity 48.8 69.3 | Master Apothecary Faranell
do Going, Going, Guano! | The Barrens 42.9 90.2
do Elemental Aid #79360 | The Barrens 42.9 90.2
turnin Elemental Aid #79360 | Thousand Needles 46.1 51.7 | Rau Cliffrunner
turnin Going, Going, Guano! | Undercity 48.8 69.3 | Master Apothecary Faranell
]==] },
{ name = "Scarlet Monastery quests 35-40 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Scarlet Monastery (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Horn of Xelthos #78261 | Silverpine Forest 47.1 71.0 | Dead Drop
goto Tirisfal Glades 82.6 33.8 | Scarlet Monastery entrance
do The Horn of Xelthos #78261 | Silverpine Forest 44.8 67.8
turnin The Horn of Xelthos #78261 | Silverpine Forest 47.1 71.0 | Dead Drop
accept The Horn of Xelthos #78307 | Silverpine Forest 47.1 71.0 | Dead Drop
turnin The Horn of Xelthos #78307 | Silverpine Forest 47.1 71.0 | Dead Drop
accept The Eye of Bhossca #78676 | Silverpine Forest 47.1 71.0 | Dead Drop
accept Mythology of the Titans | Ironforge 75.0 12.5 | Librarian Mae Paledust
accept Past Due | Alterac Mountains 9.5 62.2 | Magus Olvek
do Mythology of the Titans | Tirisfal Glades 82.6 33.8
do Past Due | Tirisfal Glades 82.6 33.8
do The Eye of Bhossca #78676 | Tirisfal Glades 82.6 33.8
turnin The Eye of Bhossca #78676 | Silverpine Forest 47.1 71.0 | Dead Drop
turnin Mythology of the Titans | Ironforge 75.0 12.5 | Librarian Mae Paledust
turnin Past Due | Alterac Mountains 9.5 62.2 | Magus Olvek
accept Journey to the Marsh | Thunder Bluff 25.7 14.2 | Ursyn Ghull
turnin Journey to the Marsh | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Hidden Secrets | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Hidden Secrets | Thousand Needles 78.3 75.7 | Magus Tirth
accept Get the Scoop | Thousand Needles 78.3 75.7 | Magus Tirth
do Get the Scoop | Thousand Needles 79.6 75.6
turnin Get the Scoop | Thousand Needles 78.3 75.7 | Magus Tirth
accept Rituals of Power | Thousand Needles 78.3 75.7 | Magus Tirth
accept Down the Scarlet Path #261 | Desolace 66.5 7.9 | Brother Anton
do Down the Scarlet Path #261 | Desolace 64.3 82.9
turnin Down the Scarlet Path #261 | Desolace 66.5 7.9 | Brother Anton
accept Down the Scarlet Path #1052 | Desolace 66.5 7.9 | Brother Anton
turnin Down the Scarlet Path #1052 | Hillsbrad Foothills 51.5 58.4 | Raleigh the Devout
accept In the Name of the Light | Hillsbrad Foothills 51.5 58.4 | Raleigh the Devout
do Rituals of Power | Tirisfal Glades 82.6 33.8
do In the Name of the Light | Tirisfal Glades 82.6 33.8
turnin In the Name of the Light | Hillsbrad Foothills 51.5 58.4 | Raleigh the Devout
turnin Rituals of Power | Dustwallow Marsh 46.1 57.1 | Tabetha
]==] },
{ name = "Scarlet Monastery quests 33-42 (Horde)", faction = "H", text = [==[
# Dungeon guide for Scarlet Monastery (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Horn of Xelthos #78261 | Silverpine Forest 47.1 71.0 | Dead Drop
goto Tirisfal Glades 82.6 33.8 | Scarlet Monastery entrance
do The Horn of Xelthos #78261 | Silverpine Forest 44.8 67.8
turnin The Horn of Xelthos #78261 | Silverpine Forest 47.1 71.0 | Dead Drop
accept The Horn of Xelthos #78307 | Silverpine Forest 47.1 71.0 | Dead Drop
turnin The Horn of Xelthos #78307 | Silverpine Forest 47.1 71.0 | Dead Drop
accept The Eye of Bhossca #78676 | Silverpine Forest 47.1 71.0 | Dead Drop
accept Vorrel's Revenge | Tirisfal Glades 82.6 33.8 | Vorrel Sengutz
do The Eye of Bhossca #78676 | Tirisfal Glades 82.6 33.8
turnin The Eye of Bhossca #78676 | Silverpine Forest 47.1 71.0 | Dead Drop
do Vorrel's Revenge | Alterac Mountains 32.3 32.8
turnin Vorrel's Revenge | Hillsbrad Foothills 62.7 18.9 | Monika Sengutz
accept Going, Going, Guano! | Undercity 48.8 69.3 | Master Apothecary Faranell
do Going, Going, Guano! | The Barrens 42.9 90.2
turnin Going, Going, Guano! | Undercity 48.8 69.3 | Master Apothecary Faranell
accept Hearts of Zeal | Undercity 48.8 69.3 | Master Apothecary Faranell
accept Test of Lore #1160 | Undercity 57.8 65.4 | Parqual Fintallas
do Test of Lore #1160 | Tirisfal Glades 82.6 33.8
do Hearts of Zeal | Tirisfal Glades 83.9 31.3
turnin Hearts of Zeal | Undercity 48.8 69.3 | Master Apothecary Faranell
turnin Test of Lore #1160 | Undercity 57.8 65.4 | Parqual Fintallas
accept Into The Scarlet Monastery | Undercity 56.2 92.2 | Varimathras
accept Compendium of the Fallen | Thunder Bluff 34.4 46.9 | Sage Truthseeker
accept Journey to the Marsh | Thunder Bluff 25.7 14.2 | Ursyn Ghull
turnin Journey to the Marsh | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Hidden Secrets | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Hidden Secrets | Thousand Needles 78.3 75.7 | Magus Tirth
accept Get the Scoop | Thousand Needles 78.3 75.7 | Magus Tirth
do Get the Scoop | Thousand Needles 79.6 75.6
turnin Get the Scoop | Thousand Needles 78.3 75.7 | Magus Tirth
accept Rituals of Power | Thousand Needles 78.3 75.7 | Magus Tirth
do Compendium of the Fallen | Tirisfal Glades 82.6 33.8
do Rituals of Power | Tirisfal Glades 82.6 33.8
do Into The Scarlet Monastery | Tirisfal Glades 82.6 33.8
turnin Into The Scarlet Monastery | Undercity 56.2 92.2 | Varimathras
turnin Compendium of the Fallen | Thunder Bluff 34.4 46.9 | Sage Truthseeker
turnin Rituals of Power | Dustwallow Marsh 46.1 57.1 | Tabetha
]==] },
{ name = "Razorfen Downs quests 35-45 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Razorfen Downs (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept A Host of Evil | The Barrens 49.0 94.9 | Myriam Moonsinger
accept Scourge of the Downs | The Barrens 49.0 93.9 | Belnistrasz
turnin Scourge of the Downs | The Barrens 49.0 93.9 | Belnistrasz
accept Extinguishing the Idol | The Barrens 49.0 93.9 | Belnistrasz
do A Host of Evil | The Barrens 48.6 95.2
accept Strange Pylons | Shen'dralas 43.7 34.7 | Shen'dralar Pylon
do Strange Pylons | Shen'dralas 43.7 34.7
turnin Strange Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Fragments of the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
do Fragments of the Pylons | Desolace 68.0 78.7
turnin Fragments of the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Powering the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
do Powering the Pylons | Shen'dralas 43.7 34.7
turnin Powering the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept A Brief History Lesson | Shen'dralas 35.2 46.6 | Mordent Evenshade
do A Brief History Lesson | Shen'dralas 35.2 46.6
turnin A Brief History Lesson | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Meeting the Magister | Shen'dralas 35.2 46.6 | Mordent Evenshade
turnin Meeting the Magister | Shen'dralas 47.4 76.5 | Magister Kirandis
accept Forlorn Gardens | Shen'dralas 53.3 76.0 | Mithera
do Forlorn Gardens | Shen'dralas 70.3 79.7
turnin Forlorn Gardens | Shen'dralas 53.3 76.0 | Mithera
accept Word of the Woods | Shen'dralas 53.3 76.0 | Mithera
turnin Word of the Woods | Shen'dralas 69.7 71.8 | Woodwyrd
accept Rot and Regret | Shen'dralas 69.7 71.8 | Woodwyrd
goto The Barrens 49.0 93.9 | Razorfen Downs entrance
do Rot and Regret | Shen'dralas 69.7 71.8
accept The Coldbringer's Eye #96773 | Alterac Mountains 15.3 73.9 | Archmage Lan'dalock
accept Bring the Light | Stormwind City 50.3 45.5 | Archbishop Benedictus
turnin Rot and Regret | Shen'dralas 69.7 71.8 | Woodwyrd
accept Passing the Blame | Shen'dralas 69.7 71.8 | Woodwyrd
turnin Passing the Blame | Shen'dralas 72.7 31.2 | Kog'thug the Brave
accept Agamaggan's Blood | Shen'dralas 72.7 31.2 | Kog'thug the Brave
do Extinguishing the Idol | The Barrens 50.9 92.9
turnin A Host of Evil | The Barrens 49.0 94.9 | Myriam Moonsinger
turnin Extinguishing the Idol | The Barrens 49.0 93.9 | Belnistrasz's Brazier
do Bring the Light | The Barrens 49.0 93.9
do The Coldbringer's Eye #96773 | The Barrens 49.0 93.9
do Agamaggan's Blood | The Barrens 49.1 93.5
turnin Agamaggan's Blood | Shen'dralas 72.7 31.2 | Kog'thug the Brave
turnin The Coldbringer's Eye #96773 | Alterac Mountains 15.3 73.9 | Archmage Lan'dalock
turnin Bring the Light | Stormwind City 50.3 45.5 | Archbishop Benedictus
]==] },
{ name = "Razorfen Downs quests 35-45 (Horde)", faction = "H", text = [==[
# Dungeon guide for Razorfen Downs (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept An Unholy Alliance #6521 | Undercity 56.2 92.2 | Varimathras
accept The Coldbringer's Eye #97196 | Mulgore 34.6 23.0 | Sutara Plainstalker
do An Unholy Alliance #6521 | The Barrens 48.4 95.4
accept A Host of Evil | The Barrens 49.0 94.9 | Myriam Moonsinger
accept Scourge of the Downs | The Barrens 49.0 93.9 | Belnistrasz
turnin Scourge of the Downs | The Barrens 49.0 93.9 | Belnistrasz
accept Extinguishing the Idol | The Barrens 49.0 93.9 | Belnistrasz
do A Host of Evil | The Barrens 48.6 95.2
do Extinguishing the Idol | The Barrens 50.9 92.9
turnin A Host of Evil | The Barrens 49.0 94.9 | Myriam Moonsinger
turnin Extinguishing the Idol | The Barrens 49.0 93.9 | Belnistrasz's Brazier
goto The Barrens 49.0 93.9 | Razorfen Downs entrance
do The Coldbringer's Eye #97196 | The Barrens 49.0 93.9
turnin The Coldbringer's Eye #97196 | Mulgore 34.6 23.0 | Sutara Plainstalker
turnin An Unholy Alliance #6521 | Undercity 56.2 92.2 | Varimathras
accept Bring the End | Undercity 74.0 33.3 | Andrew Brownell
accept Strange Pylons | Shen'dralas 43.7 34.7 | Shen'dralar Pylon
do Strange Pylons | Shen'dralas 43.7 34.7
turnin Strange Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Fragments of the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
do Fragments of the Pylons | Desolace 68.0 78.7
turnin Fragments of the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Powering the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
do Powering the Pylons | Shen'dralas 43.7 34.7
turnin Powering the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept A Brief History Lesson | Shen'dralas 35.2 46.6 | Mordent Evenshade
do A Brief History Lesson | Shen'dralas 35.2 46.6
turnin A Brief History Lesson | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Meeting the Magister | Shen'dralas 35.2 46.6 | Mordent Evenshade
turnin Meeting the Magister | Shen'dralas 47.4 76.5 | Magister Kirandis
accept Forlorn Gardens | Shen'dralas 53.3 76.0 | Mithera
do Forlorn Gardens | Shen'dralas 70.3 79.7
turnin Forlorn Gardens | Shen'dralas 53.3 76.0 | Mithera
accept Word of the Woods | Shen'dralas 53.3 76.0 | Mithera
turnin Word of the Woods | Shen'dralas 69.7 71.8 | Woodwyrd
accept Rot and Regret | Shen'dralas 69.7 71.8 | Woodwyrd
do Rot and Regret | Shen'dralas 69.7 71.8
turnin Rot and Regret | Shen'dralas 69.7 71.8 | Woodwyrd
accept Passing the Blame | Shen'dralas 69.7 71.8 | Woodwyrd
turnin Passing the Blame | Shen'dralas 72.7 31.2 | Kog'thug the Brave
accept Agamaggan's Blood | Shen'dralas 72.7 31.2 | Kog'thug the Brave
do Bring the End | The Barrens 49.0 93.9
do Agamaggan's Blood | The Barrens 49.1 93.5
turnin Agamaggan's Blood | Shen'dralas 72.7 31.2 | Kog'thug the Brave
turnin Bring the End | Undercity 74.0 33.3 | Andrew Brownell
]==] },
{ name = "Uldaman quests 35-47 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Uldaman (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Wild Leather Armor #2847 | Feralas 30.6 42.7 | Pratt McGrubben
do Wild Leather Armor #2847 | Elwynn Forest 41.2 69.9
accept Solution to Doom | Badlands 51.2 76.8 | Theldurin the Lost
accept Power Stones | Badlands 42.4 52.9 | Rigglefuzz
accept A Sign of Hope #720 | Badlands 53.0 33.9 | Crumpled Map
turnin A Sign of Hope #720 | Badlands 53.4 43.4 | Prospector Ryedol
accept A Sign of Hope #721 | Badlands 53.4 43.4 | Prospector Ryedol
do Power Stones | Badlands 50.6 12.6
accept The Hidden Chamber | Badlands 44.6 12.1 | Baelog
turnin A Sign of Hope #721 | Badlands 37.9 10.6 | Hammertoe Grez
accept Amulet of Secrets | Badlands 37.9 10.6 | Hammertoe Grez
do Solution to Doom | Badlands 39.3 18.8
do Amulet of Secrets | Badlands 39.0 19.7
turnin Amulet of Secrets | Badlands 37.9 10.6 | Hammertoe Grez
accept Prospect of Faith #723 | Badlands 37.9 10.6 | Hammertoe Grez
turnin Prospect of Faith #723 | Badlands 53.4 43.4 | Prospector Ryedol
accept Prospect of Faith #724 | Badlands 53.4 43.4 | Prospector Ryedol
goto Badlands 44.6 12.1 | Uldaman entrance
do The Hidden Chamber | Badlands 65.2 43.5
accept Find Agmond | Loch Modan 65.9 65.6 | Prospector Ironband
accept Badlands Reagent Run #2500 | Loch Modan 37.1 49.4 | Ghak Healtouch
accept Lore for a Price | Ironforge 36.4 3.6 | Talvash del Kissel
do Lore for a Price | Westfall 29.6 47.3
turnin Prospect of Faith #724 | Ironforge 77.5 11.8 | Historian Karnik
accept Passing Word of a Threat #725 | Ironforge 77.5 11.8 | Historian Karnik
turnin Passing Word of a Threat #725 | Ironforge 77.3 9.7 | Advisor Belgrum
accept Passing Word of a Threat #726 | Ironforge 77.3 9.7 | Advisor Belgrum
turnin Passing Word of a Threat #726 | Ironforge 77.5 11.8 | Historian Karnik
accept An Ambassador of Evil | Ironforge 77.5 11.8 | Historian Karnik
turnin The Hidden Chamber | Ironforge 74.6 11.7 | Prospector Stormpike
accept The Lost Dwarves | Ironforge 74.6 11.7 | Prospector Stormpike
accept Reclaimed Treasures #1360 | Ironforge 74.2 9.4 | Krom Stoutarm
turnin Lore for a Price | Ironforge 36.4 3.6 | Talvash del Kissel
accept Back to Uldaman | Ironforge 36.4 3.6 | Talvash del Kissel
do Badlands Reagent Run #2500 | Badlands 16.0 58.7
turnin Power Stones | Badlands 42.4 52.9 | Rigglefuzz
turnin Find Agmond | Badlands 50.9 62.4 | Battered Dwarven Skeleton
accept Murdaloc | Badlands 50.9 62.4 | Battered Dwarven Skeleton
do Murdaloc | Badlands 49.6 66.3
turnin Solution to Doom | Badlands 51.2 76.8 | Theldurin the Lost
turnin Murdaloc | Loch Modan 65.9 65.6 | Prospector Ironband
accept Agmond's Fate | Loch Modan 65.9 65.6 | Prospector Ironband
turnin Badlands Reagent Run #2500 | Loch Modan 37.1 49.4 | Ghak Healtouch
accept Uldaman Reagent Run #17 | Loch Modan 37.1 49.4 | Ghak Healtouch
do Uldaman Reagent Run #17 | Loch Modan 37.2 85.6
turnin Uldaman Reagent Run #17 | Loch Modan 37.1 49.4 | Ghak Healtouch
do Agmond's Fate | Badlands 34.1 21.5
do Reclaimed Treasures #1360 | Badlands 35.6 23.5
do An Ambassador of Evil | Badlands 42.1 28.9
turnin The Lost Dwarves | Badlands 44.6 12.1 | Baelog
turnin Back to Uldaman | Badlands 44.6 12.1 | Remains of a Paladin
accept Find the Gems | Badlands 44.6 12.1 | Remains of a Paladin
do Find the Gems | Badlands 44.6 12.1
turnin Find the Gems | Badlands 44.6 12.1 | Talvash's Scrying Bowl
accept Restoring the Necklace #2204 | Badlands 44.6 12.1 | Talvash's Scrying Bowl
do Restoring the Necklace #2204 | Badlands 44.6 12.1
turnin Agmond's Fate | Loch Modan 65.9 65.6 | Prospector Ironband
turnin An Ambassador of Evil | Ironforge 77.3 9.7 | Advisor Belgrum
accept The Lost Tablets of Will | Ironforge 77.3 9.7 | Advisor Belgrum
accept The Infernal Orb | Dustwallow Marsh 46.1 57.1 | Tabetha
do The Infernal Orb | Desolace 80.3 77.0
turnin The Infernal Orb | Dustwallow Marsh 46.1 57.1 | Tabetha
accept The Exorcism | Dustwallow Marsh 46.1 57.1 | Tabetha
do The Exorcism | Dustwallow Marsh 45.8 57.0
turnin The Exorcism | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Power in Uldaman | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Wild Leather Armor #2847 | Feralas 30.6 42.7 | Pratt McGrubben
accept Wild Leather Shoulders #2848 | Feralas 30.6 42.7 | Pratt McGrubben
do Wild Leather Shoulders #2848 | Feralas 25.4 52.0
accept The Platinum Discs #2278 | Badlands 44.6 12.1 | The Discs of Norgannon
do Power in Uldaman | Badlands 44.6 12.1
do The Platinum Discs #2278 | Badlands 44.6 12.1
turnin The Platinum Discs #2278 | Badlands 44.6 12.1 | The Discs of Norgannon
accept The Platinum Discs #2279 | Badlands 44.6 12.1 | The Discs of Norgannon
do The Lost Tablets of Will | Badlands 44.6 12.1
turnin The Lost Tablets of Will | Ironforge 77.3 9.7 | Advisor Belgrum
turnin Reclaimed Treasures #1360 | Ironforge 74.2 9.4 | Krom Stoutarm
turnin The Platinum Discs #2279 | Ironforge 69.9 18.6 | High Explorer Magellas
turnin Restoring the Necklace #2204 | Ironforge 36.4 3.6 | Talvash del Kissel
accept Restoring the Necklace #2361 | Ironforge 36.4 3.6 | Talvash del Kissel
turnin Restoring the Necklace #2361 | Ironforge 36.4 3.6 | Talvash del Kissel
turnin Power in Uldaman | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Wild Leather Shoulders #2848 | Feralas 30.6 42.7 | Pratt McGrubben
]==] },
{ name = "Uldaman quests 36-47 (Horde)", faction = "H", text = [==[
# Dungeon guide for Uldaman (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Infernal Orb | Dustwallow Marsh 46.1 57.1 | Tabetha
do The Infernal Orb | Desolace 80.3 77.0
accept Necklace Recovery | Orgrimmar 59.5 36.6 | Dran Droffers
turnin The Infernal Orb | Dustwallow Marsh 46.1 57.1 | Tabetha
accept The Exorcism | Dustwallow Marsh 46.1 57.1 | Tabetha
do The Exorcism | Dustwallow Marsh 45.8 57.0
turnin The Exorcism | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Power in Uldaman | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Wild Leather Armor #2854 | Feralas 74.4 42.9 | Jangdor Swiftstrider
do Wild Leather Armor #2854 | Elwynn Forest 41.2 69.9
accept Solution to Doom | Badlands 51.2 76.8 | Theldurin the Lost
accept Power Stones | Badlands 42.4 52.9 | Rigglefuzz
do Solution to Doom | Badlands 39.3 18.8
goto Badlands 44.6 12.1 | Uldaman entrance
do Power in Uldaman | Badlands 44.6 12.1
do Power Stones | Badlands 46.6 11.0
do Necklace Recovery | Badlands 46.6 11.0
turnin Power Stones | Badlands 42.4 52.9 | Rigglefuzz
turnin Solution to Doom | Badlands 51.2 76.8 | Theldurin the Lost
turnin Power in Uldaman | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Necklace Recovery | Orgrimmar 59.5 36.6 | Dran Droffers
accept Necklace Recovery, Take 2 | Orgrimmar 59.5 36.6 | Dran Droffers
accept Reclaimed Treasures #2342 | Undercity 62.3 48.6 | Patrick Garrett
accept Badlands Reagent Run #2258 | Badlands 2.4 46.1 | Jarkal Mossmeld
do Badlands Reagent Run #2258 | Badlands 15.1 37.6
turnin Badlands Reagent Run #2258 | Badlands 2.4 46.1 | Jarkal Mossmeld
accept Uldaman Reagent Run #2202 | Badlands 2.4 46.1 | Jarkal Mossmeld
do Reclaimed Treasures #2342 | Badlands 34.2 18.6
turnin Necklace Recovery, Take 2 | Badlands 44.6 12.1 | Remains of a Paladin
accept Translating the Journal #2318 | Badlands 44.6 12.1 | Remains of a Paladin
do Uldaman Reagent Run #2202 | Badlands 34.0 24.4
turnin Uldaman Reagent Run #2202 | Badlands 2.4 46.1 | Jarkal Mossmeld
turnin Translating the Journal #2318 | Badlands 2.4 46.1 | Jarkal Mossmeld
accept Translating the Journal #2338 | Badlands 2.4 46.1 | Jarkal Mossmeld
turnin Translating the Journal #2338 | Badlands 2.4 46.1 | Jarkal Mossmeld
accept Find the Gems and Power Source | Badlands 2.4 46.1 | Jarkal Mossmeld
do Find the Gems and Power Source | Badlands 44.6 12.1
turnin Find the Gems and Power Source | Badlands 2.4 46.1 | Jarkal Mossmeld
accept Deliver the Gems | Badlands 2.4 46.1 | Jarkal Mossmeld
turnin Reclaimed Treasures #2342 | Undercity 62.3 48.6 | Patrick Garrett
turnin Deliver the Gems | Orgrimmar 59.5 36.6 | Dran Droffers
accept Necklace Recovery, Take 3 | Orgrimmar 59.5 36.6 | Dran Droffers
turnin Wild Leather Armor #2854 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept Wild Leather Shoulders #2855 | Feralas 74.4 42.9 | Jangdor Swiftstrider
do Wild Leather Shoulders #2855 | Feralas 64.4 32.1
accept The Platinum Discs #2278 | Badlands 44.6 12.1 | The Discs of Norgannon
do The Platinum Discs #2278 | Badlands 44.6 12.1
turnin The Platinum Discs #2278 | Badlands 44.6 12.1 | The Discs of Norgannon
accept The Platinum Discs #2280 | Badlands 44.6 12.1 | The Discs of Norgannon
turnin Necklace Recovery, Take 3 | Badlands 2.4 46.1 | Jarkal Mossmeld
turnin Wild Leather Shoulders #2855 | Feralas 74.4 42.9 | Jangdor Swiftstrider
turnin The Platinum Discs #2280 | Thunder Bluff 34.4 46.9 | Sage Truthseeker
]==] },
{ name = "Zul'Farrak quests 45-50 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Zul'Farrak (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept Tiara of the Deep | Dustwallow Marsh 46.1 57.1 | Tabetha
do Screecher Spirits | Feralas 46.6 47.6
turnin Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
accept Scarab Shells | Tanaris 51.6 26.8 | Tran'rek
accept Troll Temper | Tanaris 51.4 28.8 | Trenton Lighthammer
accept Divino-matic Rod | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
goto Tanaris 38.7 20.1 | Zul'Farrak entrance
do Divino-matic Rod | Tanaris 38.7 20.1
do Scarab Shells | Tanaris 38.7 20.1
do Troll Temper | Tanaris 38.7 20.1
do Tiara of the Deep | Tanaris 38.7 20.1
do The Prophecy of Mosh'aru | Tanaris 38.7 20.1
accept Tabetha's Task | Undercity 85.1 10.0 | Anastasia Hartwell
accept A Lesson in Literacy | Undercity 73.4 33.0 | Owen Thadd
accept Tran'rek | Stranglethorn Vale 27.0 77.2 | Krazek
accept Witherbark Cages | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
do Witherbark Cages | The Hinterlands 23.1 58.8
turnin Witherbark Cages | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
accept The Altar of Zul | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
do The Altar of Zul | The Hinterlands 49.0 68.7
turnin The Altar of Zul | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
accept Thadius Grimshade | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
do A Lesson in Literacy | The Hinterlands 52.4 55.8
turnin Divino-matic Rod | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
turnin Scarab Shells | Tanaris 51.6 26.8 | Tran'rek
turnin Troll Temper | Tanaris 51.4 28.8 | Trenton Lighthammer
turnin Tran'rek | Tanaris 51.6 26.8 | Tran'rek
turnin The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
turnin Tiara of the Deep | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Tabetha's Task | Dustwallow Marsh 46.1 57.1 | Tabetha
accept The Witch Doctor's Head | Alterac Mountains 15.3 73.9 | Archmage Lan'dalock
turnin Thadius Grimshade | Blasted Lands 66.9 19.5 | Thadius Grimshade
accept Nekrum's Medallion | Blasted Lands 66.9 19.5 | Thadius Grimshade
turnin A Lesson in Literacy | Undercity 73.4 33.0 | Owen Thadd
do Nekrum's Medallion | Tanaris 38.7 20.1
do The Witch Doctor's Head | Tanaris 38.7 20.1
turnin Nekrum's Medallion | Blasted Lands 66.9 19.5 | Thadius Grimshade
accept Fool Me Twice | Alterac Mountains 84.4 80.3 | Fahrad
turnin Fool Me Twice | Alterac Mountains 84.4 80.3 | Fahrad
accept The Talisman of Kazdor | Alterac Mountains 84.4 80.3 | Fahrad
turnin The Witch Doctor's Head | Alterac Mountains 15.3 73.9 | Archmage Lan'dalock
accept Gahz'rilla | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
do Gahz'rilla | Tanaris 38.7 20.1
do The Talisman of Kazdor | Tanaris 38.7 20.1
turnin Gahz'rilla | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
turnin The Talisman of Kazdor | Alterac Mountains 84.4 80.3 | Fahrad
]==] },
{ name = "Zul'Farrak quests 45-50 (Horde)", faction = "H", text = [==[
# Dungeon guide for Zul'Farrak (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept Tiara of the Deep | Dustwallow Marsh 46.1 57.1 | Tabetha
do Screecher Spirits | Feralas 46.6 47.6
accept Zum'rah's Head | Mulgore 32.5 20.7 | Mazu'kon
turnin Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
accept Scarab Shells | Tanaris 51.6 26.8 | Tran'rek
accept Troll Temper | Tanaris 51.4 28.8 | Trenton Lighthammer
accept Divino-matic Rod | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
goto Tanaris 38.7 20.1 | Zul'Farrak entrance
do Divino-matic Rod | Tanaris 38.7 20.1
do Scarab Shells | Tanaris 38.7 20.1
do Troll Temper | Tanaris 38.7 20.1
do Tiara of the Deep | Tanaris 38.7 20.1
do Zum'rah's Head | Tanaris 38.7 20.1
do The Prophecy of Mosh'aru | Tanaris 38.7 20.1
turnin Zum'rah's Head | Mulgore 32.5 20.7 | Mazu'kon
accept Tabetha's Task | Undercity 85.1 10.0 | Anastasia Hartwell
accept A Lesson in Literacy | Undercity 73.4 33.0 | Owen Thadd
accept Tran'rek | Stranglethorn Vale 27.0 77.2 | Krazek
accept Venom Bottles | The Hinterlands 23.5 58.8 | Venom Bottle
turnin Venom Bottles | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Undamaged Venom Sac | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
do Undamaged Venom Sac | The Hinterlands 31.0 72.5
do A Lesson in Literacy | The Hinterlands 52.4 55.8
turnin Divino-matic Rod | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
turnin Scarab Shells | Tanaris 51.6 26.8 | Tran'rek
turnin Troll Temper | Tanaris 51.4 28.8 | Trenton Lighthammer
turnin Tran'rek | Tanaris 51.6 26.8 | Tran'rek
turnin The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
turnin Tiara of the Deep | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Tabetha's Task | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Undamaged Venom Sac | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Consult Master Gadrin | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
turnin A Lesson in Literacy | Undercity 73.4 33.0 | Owen Thadd
turnin Consult Master Gadrin | Durotar 56.0 74.7 | Master Gadrin
accept The Spider God | Durotar 56.0 74.7 | Master Gadrin
accept Gahz'rilla | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
do Gahz'rilla | Tanaris 38.7 20.1
do The Spider God | Tanaris 38.7 20.1
turnin The Spider God | Durotar 56.0 74.7 | Master Gadrin
turnin Gahz'rilla | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
accept Fool Me Twice | Alterac Mountains 84.4 80.3 | Fahrad
turnin Fool Me Twice | Alterac Mountains 84.4 80.3 | Fahrad
accept The Talisman of Kazdor | Alterac Mountains 84.4 80.3 | Fahrad
do The Talisman of Kazdor | Tanaris 38.7 20.1
turnin The Talisman of Kazdor | Alterac Mountains 84.4 80.3 | Fahrad
]==] },
{ name = "Maraudon quests 42-53 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Maraudon (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Shadowshard Fragments #7070 | Dustwallow Marsh 66.4 49.3 | Archmage Tervosh
accept Strange Pylons | Shen'dralas 43.7 34.7 | Shen'dralar Pylon
do Strange Pylons | Shen'dralas 43.7 34.7
turnin Strange Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Fragments of the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
do Fragments of the Pylons | Desolace 68.0 78.7
accept The Pariah's Instructions | Desolace 50.4 86.6 | Centaur Pariah
goto Desolace 29.1 62.5 | Maraudon entrance
do The Pariah's Instructions | Desolace 35.8 60.4
do Shadowshard Fragments #7070 | Desolace 27.5 54.2
turnin Shadowshard Fragments #7070 | Dustwallow Marsh 66.4 49.3 | Archmage Tervosh
turnin Fragments of the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Powering the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
do Powering the Pylons | Shen'dralas 43.7 34.7
turnin Powering the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept A Brief History Lesson | Shen'dralas 35.2 46.6 | Mordent Evenshade
do A Brief History Lesson | Shen'dralas 35.2 46.6
turnin A Brief History Lesson | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Meeting the Magister | Shen'dralas 35.2 46.6 | Mordent Evenshade
turnin Meeting the Magister | Shen'dralas 47.4 76.5 | Magister Kirandis
accept Forlorn Gardens | Shen'dralas 53.3 76.0 | Mithera
do Forlorn Gardens | Shen'dralas 70.3 79.7
turnin Forlorn Gardens | Shen'dralas 53.3 76.0 | Mithera
accept Word of the Woods | Shen'dralas 53.3 76.0 | Mithera
turnin Word of the Woods | Shen'dralas 69.7 71.8 | Woodwyrd
accept Rot and Regret | Shen'dralas 69.7 71.8 | Woodwyrd
do Rot and Regret | Shen'dralas 69.7 71.8
turnin The Pariah's Instructions | Desolace 50.4 86.6 | Centaur Pariah
accept Twisted Evils | Desolace 62.2 39.6 | Willow
accept Vyletongue Corruption #7041 | Desolace 68.5 8.9 | Talendria
accept Legends of Maraudon | Desolace 31.9 63.8 | Cavindra
do Vyletongue Corruption #7041 | Desolace 33.2 65.7
do Legends of Maraudon | Desolace 29.1 62.5
turnin Legends of Maraudon | Desolace 29.1 62.5 | Celebras the Redeemed
accept The Scepter of Celebras | Desolace 29.1 62.5 | Celebras the Redeemed
do The Scepter of Celebras | Desolace 29.1 62.5
turnin The Scepter of Celebras | Desolace 29.1 62.5 | Celebras the Redeemed
do Twisted Evils | Desolace 30.4 60.2
turnin Twisted Evils | Desolace 62.2 39.6 | Willow
turnin Vyletongue Corruption #7041 | Desolace 68.5 8.9 | Talendria
turnin Rot and Regret | Shen'dralas 69.7 71.8 | Woodwyrd
accept Materials of Significance | Felwood 44.7 52.0 | Gregory
do Materials of Significance | Felwood 45.4 42.3
accept Corruption of Earth and Seed #7065 | Desolace 63.8 10.7 | Keeper Marandis
accept Seed of Life | Desolace 29.1 62.5 | Zaetar's Spirit
do Corruption of Earth and Seed #7065 | Desolace 29.1 62.5
turnin Corruption of Earth and Seed #7065 | Desolace 63.8 10.7 | Keeper Marandis
turnin Seed of Life | Moonglade 36.2 41.8 | Keeper Remulos
turnin Materials of Significance | Felwood 44.7 52.0 | Gregory
]==] },
{ name = "Maraudon quests 42-51 (Horde)", faction = "H", text = [==[
# Dungeon guide for Maraudon (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Shadowshard Fragments #7068 | Orgrimmar 39.2 86.3 | Uthel'nay
accept Strange Pylons | Shen'dralas 43.7 34.7 | Shen'dralar Pylon
do Strange Pylons | Shen'dralas 43.7 34.7
turnin Strange Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Fragments of the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
do Fragments of the Pylons | Desolace 68.0 78.7
accept The Pariah's Instructions | Desolace 50.4 86.6 | Centaur Pariah
goto Desolace 29.1 62.5 | Maraudon entrance
do The Pariah's Instructions | Desolace 35.8 60.4
do Shadowshard Fragments #7068 | Desolace 27.5 54.2
turnin Shadowshard Fragments #7068 | Orgrimmar 39.2 86.3 | Uthel'nay
turnin Fragments of the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Powering the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
do Powering the Pylons | Shen'dralas 43.7 34.7
turnin Powering the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept A Brief History Lesson | Shen'dralas 35.2 46.6 | Mordent Evenshade
do A Brief History Lesson | Shen'dralas 35.2 46.6
turnin A Brief History Lesson | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Meeting the Magister | Shen'dralas 35.2 46.6 | Mordent Evenshade
turnin Meeting the Magister | Shen'dralas 47.4 76.5 | Magister Kirandis
accept Forlorn Gardens | Shen'dralas 53.3 76.0 | Mithera
do Forlorn Gardens | Shen'dralas 70.3 79.7
turnin Forlorn Gardens | Shen'dralas 53.3 76.0 | Mithera
accept Word of the Woods | Shen'dralas 53.3 76.0 | Mithera
turnin Word of the Woods | Shen'dralas 69.7 71.8 | Woodwyrd
accept Rot and Regret | Shen'dralas 69.7 71.8 | Woodwyrd
do Rot and Regret | Shen'dralas 69.7 71.8
accept Twisted Evils | Desolace 62.2 39.6 | Willow
turnin The Pariah's Instructions | Desolace 50.4 86.6 | Centaur Pariah
accept Legends of Maraudon | Desolace 31.9 63.8 | Cavindra
do Twisted Evils | Desolace 30.4 60.2
do Legends of Maraudon | Desolace 29.1 62.5
turnin Legends of Maraudon | Desolace 29.1 62.5 | Celebras the Redeemed
accept The Scepter of Celebras | Desolace 29.1 62.5 | Celebras the Redeemed
do The Scepter of Celebras | Desolace 29.1 62.5
turnin The Scepter of Celebras | Desolace 29.1 62.5 | Celebras the Redeemed
accept Vyletongue Corruption #7029 | Desolace 23.2 70.3 | Vark Battlescar
turnin Rot and Regret | Shen'dralas 69.7 71.8 | Woodwyrd
accept An'she's Radiance | Mulgore 32.6 24.2 | Olana Brighthoof
turnin Twisted Evils | Desolace 62.2 39.6 | Willow
do Vyletongue Corruption #7029 | Desolace 33.2 65.7
turnin Vyletongue Corruption #7029 | Desolace 23.2 70.3 | Vark Battlescar
accept Corruption of Earth and Seed #7064 | Desolace 26.9 77.7 | Selendra
accept Seed of Life | Desolace 29.1 62.5 | Zaetar's Spirit
do Corruption of Earth and Seed #7064 | Desolace 29.1 62.5
do An'she's Radiance | Desolace 29.1 62.5
turnin Corruption of Earth and Seed #7064 | Desolace 26.9 77.7 | Selendra
turnin Seed of Life | Moonglade 36.2 41.8 | Keeper Remulos
turnin An'she's Radiance | Mulgore 32.6 24.2 | Olana Brighthoof
]==] },
{ name = "The Temple of Atal'Hakkar quests 50-53 (Alliance)", faction = "A", text = [==[
# Dungeon guide for The Temple of Atal'Hakkar (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept In Search of The Temple | Stormwind City 69.4 40.4 | Brohann Caskbelly
do In Search of The Temple | Swamp of Sorrows 70.2 45.2
turnin In Search of The Temple | Stormwind City 69.4 40.4 | Brohann Caskbelly
accept To The Hinterlands | Stormwind City 69.4 40.4 | Brohann Caskbelly
turnin To The Hinterlands | The Hinterlands 11.8 46.8 | Falstad Wildhammer
accept Gryphon Master Talonaxe | The Hinterlands 11.8 46.8 | Falstad Wildhammer
turnin Gryphon Master Talonaxe | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
accept Rhapsody Shindigger | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
turnin Rhapsody Shindigger | The Hinterlands 26.9 48.6 | Rhapsody Shindigger
accept Rhapsody's Kalimdor Kocktail | The Hinterlands 26.9 48.6 | Rhapsody Shindigger
accept Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
do Rhapsody's Kalimdor Kocktail | Tanaris 49.3 35.5
do Screecher Spirits | Feralas 44.8 36.1
turnin Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
goto Swamp of Sorrows 69.9 53.5 | The Temple of Atal'Hakkar entrance
do The Prophecy of Mosh'aru | Tanaris 38.7 20.1
turnin The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
accept The Ancient Egg | Tanaris 67.0 22.4 | Yeh'kinya
do The Ancient Egg | The Hinterlands 57.6 86.8
accept Jammal'an the Prophet | The Hinterlands 33.8 75.2 | Atal'ai Exile
turnin Rhapsody's Kalimdor Kocktail | The Hinterlands 26.9 48.6 | Rhapsody Shindigger
accept Rhapsody's Tale | The Hinterlands 26.9 48.6 | Rhapsody Shindigger
turnin Rhapsody's Tale | Stormwind City 69.4 40.4 | Brohann Caskbelly
accept Into The Temple of Atal'Hakkar | Stormwind City 69.4 40.4 | Brohann Caskbelly
do Into The Temple of Atal'Hakkar | Swamp of Sorrows 74.8 46.7
turnin Into The Temple of Atal'Hakkar | Stormwind City 69.4 40.4 | Brohann Caskbelly
turnin The Ancient Egg | Tanaris 67.0 22.4 | Yeh'kinya
accept The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
accept Into the Depths | Tanaris 52.7 45.9 | Marvon Rivetseeker
accept Secret of the Circle | Tanaris 52.7 45.9 | Marvon Rivetseeker
do Jammal'an the Prophet | Swamp of Sorrows 69.9 53.5
do The God Hakkar | Swamp of Sorrows 69.9 53.5
turnin Into the Depths | Swamp of Sorrows 69.9 53.5 | Altar of Hakkar
turnin Secret of the Circle | Swamp of Sorrows 69.9 53.5 | Idol of Hakkar
accept Muigin and Larion | Un'Goro Crater 42.9 9.6 | Muigin
do Muigin and Larion | Un'Goro Crater 44.6 27.0
turnin Muigin and Larion | Un'Goro Crater 42.9 9.6 | Muigin
accept A Visit to Gregan | Un'Goro Crater 42.9 9.6 | Muigin
turnin A Visit to Gregan | Feralas 45.1 25.6 | Gregan Brewspewer
accept Haze of Evil | Feralas 45.1 25.6 | Gregan Brewspewer
turnin Jammal'an the Prophet | The Hinterlands 33.8 75.2 | Atal'ai Exile
do Haze of Evil | Swamp of Sorrows 69.9 53.5
turnin Haze of Evil | Un'Goro Crater 42.9 9.6 | Muigin
turnin The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
accept The Hunter's Charm | Thunder Bluff 57.3 89.8 | Holt Thunderhorn
accept Magic Dust | Azshara 29.2 40.2 | Archmage Xylem
turnin The Hunter's Charm | Azshara 42.4 42.6 | Ogtinc
accept Courser Antlers | Azshara 42.4 42.6 | Ogtinc
accept Of Coursers We Know | Azshara 42.4 42.6 | Ogtinc
do Courser Antlers | Azshara 48.7 26.2
do Of Coursers We Know | Azshara 48.7 26.2
do Magic Dust | Azshara 55.4 26.4
turnin Courser Antlers | Azshara 42.4 42.6 | Ogtinc
turnin Of Coursers We Know | Azshara 42.4 42.6 | Ogtinc
accept The Ichor of Undeath | Azshara 42.4 42.6 | Ogtinc
accept Wavethrashing | Azshara 42.4 42.6 | Ogtinc
turnin Magic Dust | Azshara 29.2 40.2 | Archmage Xylem
accept The Siren's Coral | Azshara 29.2 40.2 | Archmage Xylem
do The Ichor of Undeath | Azshara 17.3 68.6
do The Siren's Coral | Azshara 34.5 53.0
turnin The Siren's Coral | Azshara 29.2 40.2 | Archmage Xylem
accept Destroy Morphaz | Azshara 29.2 40.2 | Archmage Xylem
do Wavethrashing | Azshara 58.0 9.9
turnin The Ichor of Undeath | Azshara 42.4 42.6 | Ogtinc
accept Blood of Morphaz | Azshara 42.4 42.6 | Ogtinc
turnin Wavethrashing | Azshara 42.4 42.6 | Ogtinc
accept The Green Drake | Azshara 42.4 42.6 | Ogtinc
accept Bloodpetal Poison | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
do Bloodpetal Poison | Un'Goro Crater 74.3 63.0
turnin Bloodpetal Poison | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept Toxic Test | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
do Toxic Test | Un'Goro Crater 57.3 61.8
turnin Toxic Test | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept A Better Ingredient | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept Sealed Azure Bag | Alterac Mountains 86.0 78.9 | Lord Jorach Ravenholdt
accept Dispelling Evil | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
do Dispelling Evil | Western Plaguelands 41.9 71.3
turnin Dispelling Evil | Western Plaguelands 52.0 83.3 | High Priest Thel'danis
accept Inert Scourgestones | Western Plaguelands 52.0 83.3 | High Priest Thel'danis
turnin Inert Scourgestones | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept Forging the Mightstone | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept An Imp's Request | Stormwind City 39.2 85.0 | Demisette Cloyce
accept Warrior Kinship | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do Forging the Mightstone | Swamp of Sorrows 69.9 53.5
do The Green Drake | Swamp of Sorrows 69.9 53.5
do Destroy Morphaz | Swamp of Sorrows 69.9 53.5
do Blood of Morphaz | Swamp of Sorrows 69.9 53.5
do A Better Ingredient | Swamp of Sorrows 69.9 53.5
do Warrior Kinship | Blasted Lands 52.2 37.4
turnin Forging the Mightstone | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin Warrior Kinship | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept War on the Shadowsworn | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do War on the Shadowsworn | Blasted Lands 67.1 31.4
do Sealed Azure Bag | Azshara 44.4 26.6
turnin The Green Drake | Azshara 42.4 42.6 | Ogtinc
turnin Destroy Morphaz | Azshara 29.2 40.2 | Archmage Xylem
turnin Sealed Azure Bag | Azshara 29.2 40.2 | Archmage Xylem
accept Encoded Fragments | Azshara 29.2 40.2 | Archmage Xylem
do Encoded Fragments | Azshara 36.2 67.9
turnin Encoded Fragments | Azshara 29.2 40.2 | Archmage Xylem
accept The Azure Key | Azshara 29.2 40.2 | Archmage Xylem
do An Imp's Request | Winterspring 58.9 78.4
turnin Blood of Morphaz | Felwood 51.2 82.1 | Greta Mosshoof
turnin An Imp's Request | Felwood 41.4 45.0 | Impsy
accept The Wrong Stuff | Felwood 41.4 45.0 | Impsy
do The Wrong Stuff | Felwood 42.2 46.5
turnin The Wrong Stuff | Felwood 41.4 45.0 | Impsy
accept Trolls of a Feather | Felwood 41.4 45.0 | Impsy
turnin A Better Ingredient | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin War on the Shadowsworn | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept Voodoo Feathers | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do The Azure Key | Swamp of Sorrows 69.9 53.5
do Trolls of a Feather | Swamp of Sorrows 69.9 53.5
do Voodoo Feathers | Swamp of Sorrows 69.9 53.5
turnin Voodoo Feathers | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin The Azure Key | Alterac Mountains 86.0 78.9 | Lord Jorach Ravenholdt
turnin Trolls of a Feather | Felwood 41.4 45.0 | Impsy
]==] },
{ name = "The Temple of Atal'Hakkar quests 50-53 (Horde)", faction = "H", text = [==[
# Dungeon guide for The Temple of Atal'Hakkar (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Pool of Tears | Swamp of Sorrows 47.9 54.8 | Fel'zerul
do Pool of Tears | Swamp of Sorrows 66.1 53.9
turnin Pool of Tears | Swamp of Sorrows 47.9 54.8 | Fel'zerul
accept The Atal'ai Exile | Swamp of Sorrows 47.9 54.8 | Fel'zerul
turnin The Atal'ai Exile | The Hinterlands 33.8 75.2 | Atal'ai Exile
accept Return to Fel'Zerul | The Hinterlands 33.8 75.2 | Atal'ai Exile
accept Jammal'an the Prophet | The Hinterlands 33.8 75.2 | Atal'ai Exile
turnin Return to Fel'Zerul | Swamp of Sorrows 47.9 54.8 | Fel'zerul
accept The Temple of Atal'Hakkar | Swamp of Sorrows 47.9 54.8 | Fel'zerul
do The Temple of Atal'Hakkar | Swamp of Sorrows 80.6 47.5
turnin The Temple of Atal'Hakkar | Swamp of Sorrows 47.9 54.8 | Fel'zerul
accept Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept The Sunken Temple #3380 | Feralas 74.4 43.4 | Witch Doctor Uzer'i
do Screecher Spirits | Feralas 46.6 47.6
turnin Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
goto Swamp of Sorrows 69.9 53.5 | The Temple of Atal'Hakkar entrance
do The Prophecy of Mosh'aru | Tanaris 38.7 20.1
turnin The Sunken Temple #3380 | Tanaris 52.7 45.9 | Marvon Rivetseeker
accept The Stone Circle | Tanaris 52.7 45.9 | Marvon Rivetseeker
turnin The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
accept The Ancient Egg | Tanaris 67.0 22.4 | Yeh'kinya
do The Stone Circle | The Barrens 62.5 38.5
do The Ancient Egg | The Hinterlands 57.6 86.8
turnin The Ancient Egg | Tanaris 67.0 22.4 | Yeh'kinya
accept The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
turnin The Stone Circle | Tanaris 52.7 45.9 | Marvon Rivetseeker
accept Into the Depths | Tanaris 52.7 45.9 | Marvon Rivetseeker
accept Secret of the Circle | Tanaris 52.7 45.9 | Marvon Rivetseeker
turnin Into the Depths | Swamp of Sorrows 69.9 53.5 | Altar of Hakkar
turnin Secret of the Circle | Swamp of Sorrows 69.9 53.5 | Idol of Hakkar
do The God Hakkar | Swamp of Sorrows 69.9 53.5
turnin The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
accept Larion and Muigin | Un'Goro Crater 45.5 8.7 | Larion
do Larion and Muigin | Un'Goro Crater 53.4 14.8
turnin Larion and Muigin | Un'Goro Crater 45.5 8.7 | Larion
accept Marvon's Workshop | Un'Goro Crater 45.5 8.7 | Larion
turnin Marvon's Workshop | The Barrens 62.4 38.7 | Liv Rizzlefix
accept Zapper Fuel | The Barrens 62.4 38.7 | Liv Rizzlefix
do Jammal'an the Prophet | Swamp of Sorrows 69.9 53.5
do Zapper Fuel | Swamp of Sorrows 69.9 53.5
turnin Zapper Fuel | Un'Goro Crater 45.5 8.7 | Larion
turnin Jammal'an the Prophet | The Hinterlands 33.8 75.2 | Atal'ai Exile
accept Sealed Azure Bag | Alterac Mountains 86.0 78.9 | Lord Jorach Ravenholdt
accept An Imp's Request | Stormwind City 39.2 85.0 | Demisette Cloyce
accept Warrior Kinship | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do Warrior Kinship | Blasted Lands 52.2 37.4
turnin Warrior Kinship | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept War on the Shadowsworn | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do War on the Shadowsworn | Blasted Lands 67.1 31.4
accept The Hunter's Charm | Thunder Bluff 57.3 89.8 | Holt Thunderhorn
accept Elemental Mastery | Thunder Bluff 22.0 18.8 | Beram Skychaser
turnin The Hunter's Charm | Azshara 42.4 42.6 | Ogtinc
accept Courser Antlers | Azshara 42.4 42.6 | Ogtinc
accept Of Coursers We Know | Azshara 42.4 42.6 | Ogtinc
do Courser Antlers | Azshara 48.7 26.2
do Of Coursers We Know | Azshara 48.7 26.2
do Sealed Azure Bag | Azshara 44.4 26.6
turnin Sealed Azure Bag | Azshara 29.2 40.2 | Archmage Xylem
accept Encoded Fragments | Azshara 29.2 40.2 | Archmage Xylem
accept Magic Dust | Azshara 29.2 40.2 | Archmage Xylem
turnin Courser Antlers | Azshara 42.4 42.6 | Ogtinc
turnin Of Coursers We Know | Azshara 42.4 42.6 | Ogtinc
accept The Ichor of Undeath | Azshara 42.4 42.6 | Ogtinc
accept Wavethrashing | Azshara 42.4 42.6 | Ogtinc
do Magic Dust | Azshara 55.9 29.4
do Wavethrashing | Azshara 58.0 9.9
do Encoded Fragments | Azshara 36.2 67.9
do The Ichor of Undeath | Azshara 17.3 68.6
turnin Encoded Fragments | Azshara 29.2 40.2 | Archmage Xylem
turnin Magic Dust | Azshara 29.2 40.2 | Archmage Xylem
accept The Azure Key | Azshara 29.2 40.2 | Archmage Xylem
accept The Siren's Coral | Azshara 29.2 40.2 | Archmage Xylem
do The Siren's Coral | Azshara 34.5 53.0
turnin The Siren's Coral | Azshara 29.2 40.2 | Archmage Xylem
accept Destroy Morphaz | Azshara 29.2 40.2 | Archmage Xylem
turnin Wavethrashing | Azshara 42.4 42.6 | Ogtinc
turnin The Ichor of Undeath | Azshara 42.4 42.6 | Ogtinc
accept Blood of Morphaz | Azshara 42.4 42.6 | Ogtinc
accept The Green Drake | Azshara 42.4 42.6 | Ogtinc
do Elemental Mastery | Azshara 79.6 25.3
do An Imp's Request | Winterspring 58.9 78.4
accept Bloodpetal Poison | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
do Bloodpetal Poison | Un'Goro Crater 74.3 63.0
turnin Bloodpetal Poison | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept Toxic Test | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
do Toxic Test | Un'Goro Crater 57.3 61.8
turnin Toxic Test | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept A Better Ingredient | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin An Imp's Request | Felwood 41.4 45.0 | Impsy
accept The Wrong Stuff | Felwood 41.4 45.0 | Impsy
do The Wrong Stuff | Felwood 42.2 46.5
turnin The Wrong Stuff | Felwood 41.4 45.0 | Impsy
accept Trolls of a Feather | Felwood 41.4 45.0 | Impsy
turnin Elemental Mastery | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept Spirit Totem | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
do Spirit Totem | Western Plaguelands 32.1 63.5
turnin Spirit Totem | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept Da Voodoo | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin War on the Shadowsworn | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept Voodoo Feathers | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do The Green Drake | Swamp of Sorrows 69.9 53.5
do The Azure Key | Swamp of Sorrows 69.9 53.5
do Destroy Morphaz | Swamp of Sorrows 69.9 53.5
do Blood of Morphaz | Swamp of Sorrows 69.9 53.5
do A Better Ingredient | Swamp of Sorrows 69.9 53.5
do Da Voodoo | Swamp of Sorrows 69.9 53.5
do Trolls of a Feather | Swamp of Sorrows 69.9 53.5
do Voodoo Feathers | Swamp of Sorrows 69.9 53.5
turnin Voodoo Feathers | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin The Azure Key | Alterac Mountains 86.0 78.9 | Lord Jorach Ravenholdt
turnin Da Voodoo | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin The Green Drake | Azshara 42.4 42.6 | Ogtinc
turnin Destroy Morphaz | Azshara 29.2 40.2 | Archmage Xylem
turnin Blood of Morphaz | Felwood 51.2 82.1 | Greta Mosshoof
turnin Trolls of a Feather | Felwood 41.4 45.0 | Impsy
turnin A Better Ingredient | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
]==] },
{ name = "Blackrock Depths quests 52-60 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Blackrock Depths (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Divine Retribution | Searing Gorge 39.1 39.0 | Velarok Windblade
do Divine Retribution | Searing Gorge 39.1 39.0
turnin Divine Retribution | Searing Gorge 39.1 39.0 | Velarok Windblade
accept The Flawless Flame | Searing Gorge 39.1 39.0 | Velarok Windblade
do The Flawless Flame | Searing Gorge 40.7 36.7
turnin The Flawless Flame | Searing Gorge 39.1 39.0 | Velarok Windblade
accept Forging the Shaft | Searing Gorge 39.1 39.0 | Velarok Windblade
do Forging the Shaft | Searing Gorge 38.9 39.6
turnin Forging the Shaft | Searing Gorge 39.1 39.0 | Velarok Windblade
accept The Flame's Casing | Searing Gorge 39.1 39.0 | Velarok Windblade
do The Flame's Casing | Searing Gorge 28.7 25.1
turnin The Flame's Casing | Searing Gorge 39.1 39.0 | Velarok Windblade
accept The Torch of Retribution #3453 | Searing Gorge 39.1 39.0 | Velarok Windblade
do The Torch of Retribution #3453 | Searing Gorge 39.1 39.0
turnin The Torch of Retribution #3453 | Searing Gorge 39.1 39.0 | Velarok Windblade
accept The Torch of Retribution #3454 | Searing Gorge 39.1 39.0 | Velarok Windblade
turnin The Torch of Retribution #3454 | Searing Gorge 39.1 39.1 | Torch of Retribution
accept Squire Maltrake | Searing Gorge 39.1 39.0 | Velarok Windblade
turnin Squire Maltrake | Searing Gorge 39.2 39.0 | Squire Maltrake
accept Set Them Ablaze! | Searing Gorge 39.2 39.0 | Squire Maltrake
do Set Them Ablaze! | Searing Gorge 33.3 54.5
turnin Set Them Ablaze! | Searing Gorge 39.2 39.0 | Squire Maltrake
accept Trinkets... | Searing Gorge 38.8 39.0 | Hoard of the Black Dragonflight
turnin Trinkets... | Searing Gorge 38.8 39.0 | Hoard of the Black Dragonflight
accept Dark Iron Legacy #3801 | Burning Steppes 29.0 28.9 | Franclorn Forgewright
turnin Dark Iron Legacy #3801 | Burning Steppes 29.0 28.9 | Franclorn Forgewright
accept Dark Iron Legacy #3802 | Burning Steppes 29.0 28.9 | Franclorn Forgewright
accept Dragonkin Menace | Burning Steppes 85.8 69.0 | Helendis Riverhorn
accept Incendius! | Burning Steppes 85.4 70.1 | Jalinda Sprig
accept The Good Stuff | Burning Steppes 84.6 68.7 | Oralius
do Dragonkin Menace | Burning Steppes 84.6 62.1
accept Ribbly Screwspigot | Burning Steppes 66.1 22.0 | Yuka Screwspigot
goto Searing Gorge 34.8 85.3 | Blackrock Depths entrance
do Dark Iron Legacy #3802 | Burning Steppes 29.4 38.3
do Ribbly Screwspigot | Burning Steppes 29.4 38.3
do Incendius! | Burning Steppes 29.4 38.3
do The Good Stuff | Burning Steppes 29.4 38.3
turnin Dark Iron Legacy #3802 | Burning Steppes 29.4 38.3 | Monument of Franclorn Forgewright
accept The Smoldering Ruins of Thaurissan #3702 | Ironforge 38.4 55.3 | Royal Historian Archesonus
do The Smoldering Ruins of Thaurissan #3702 | Ironforge 38.4 55.3
turnin The Smoldering Ruins of Thaurissan #3702 | Ironforge 38.4 55.3 | Royal Historian Archesonus
accept The Smoldering Ruins of Thaurissan #3701 | Ironforge 38.4 55.3 | Royal Historian Archesonus
accept Hurley Blackbreath | Dun Morogh 46.8 52.4 | Ragnar Thunderbrew
turnin Dragonkin Menace | Burning Steppes 85.8 69.0 | Helendis Riverhorn
accept The True Masters #4183 | Burning Steppes 85.8 69.0 | Helendis Riverhorn
turnin Incendius! | Burning Steppes 85.4 70.1 | Jalinda Sprig
turnin The Good Stuff | Burning Steppes 84.6 68.7 | Oralius
do The Smoldering Ruins of Thaurissan #3701 | Burning Steppes 54.2 38.3
do Hurley Blackbreath | Burning Steppes 29.4 38.3
accept Ragnar Thunderbrew | Blasted Lands 63.6 20.6 | Enohar Thunderbrew
turnin The Smoldering Ruins of Thaurissan #3701 | Ironforge 38.4 55.3 | Royal Historian Archesonus
accept Kharan Mighthammer | Ironforge 39.1 56.2 | King Magni Bronzebeard
turnin Hurley Blackbreath | Dun Morogh 46.8 52.4 | Ragnar Thunderbrew
turnin Ragnar Thunderbrew | Dun Morogh 46.8 52.4 | Ragnar Thunderbrew
turnin The True Masters #4183 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
accept The True Masters #4184 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
turnin The True Masters #4184 | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
accept The True Masters #4185 | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
do The True Masters #4185 | Stormwind City 80.1 38.2
turnin The True Masters #4185 | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
accept The True Masters #4186 | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
turnin The True Masters #4186 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
accept The True Masters #4223 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
turnin The True Masters #4223 | Burning Steppes 84.7 69.0 | Marshal Maxwell
accept The True Masters #4224 | Burning Steppes 84.7 69.0 | Marshal Maxwell
accept A Taste of Flame #4022 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
do A Taste of Flame #4022 | Burning Steppes 95.1 31.6
turnin A Taste of Flame #4022 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
accept A Taste of Flame #4024 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
accept The Heart of the Mountain | Burning Steppes 65.2 23.9 | Maxwort Uberglint
do The True Masters #4224 | Burning Steppes 65.0 23.8
turnin The True Masters #4224 | Burning Steppes 84.7 69.0 | Marshal Maxwell
accept Marshal Windsor | Burning Steppes 84.7 69.0 | Marshal Maxwell
turnin Marshal Windsor | Burning Steppes 29.4 38.3 | Marshal Windsor
do A Taste of Flame #4024 | Burning Steppes 29.4 38.3
do The Heart of the Mountain | Burning Steppes 29.4 38.3
accept Abandoned Hope | Searing Gorge 34.8 85.3 | Marshal Windsor
accept The Love Potion | Searing Gorge 34.8 85.3 | Mistress Nagmara
accept The Spectral Chalice | Searing Gorge 34.8 85.3 | Spectral Chalice
accept Ever After | Searing Gorge 34.8 85.3 | Rugged Traveler
accept A Shred of Hope | Searing Gorge 34.8 85.3 | Marshal Windsor
turnin Ever After | Searing Gorge 34.8 85.3 | Rugged Traveler
do The Spectral Chalice | Searing Gorge 35.9 58.8
do A Shred of Hope | Burning Steppes 29.4 38.3
do The Love Potion | Blasted Lands 55.6 51.0
accept Yuka Screwspigot | Tanaris 67.0 24.0 | Yorba Screwspigot
turnin Kharan Mighthammer | Searing Gorge 34.8 85.3 | Kharan Mighthammer
accept Kharan's Tale | Searing Gorge 34.8 85.3 | Kharan Mighthammer
do Kharan's Tale | Searing Gorge 34.8 85.3
turnin Kharan's Tale | Searing Gorge 34.8 85.3 | Kharan Mighthammer
accept The Bearer of Bad News | Searing Gorge 34.8 85.3 | Kharan Mighthammer
turnin The Spectral Chalice | Searing Gorge 34.8 85.3 | Spectral Chalice
turnin A Shred of Hope | Searing Gorge 34.8 85.3 | Marshal Windsor
turnin The Love Potion | Searing Gorge 34.8 85.3 | Mistress Nagmara
accept Jail Break! | Searing Gorge 34.8 85.3 | Marshal Windsor
do Jail Break! | Searing Gorge 34.8 85.3
turnin Ribbly Screwspigot | Burning Steppes 66.1 22.0 | Yuka Screwspigot
turnin Yuka Screwspigot | Burning Steppes 66.1 22.0 | Yuka Screwspigot
turnin The Heart of the Mountain | Burning Steppes 65.2 23.9 | Maxwort Uberglint
turnin A Taste of Flame #4024 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
turnin Abandoned Hope | Burning Steppes 84.7 69.0 | Marshal Maxwell
turnin Jail Break! | Burning Steppes 84.7 69.0 | Marshal Maxwell
turnin The Bearer of Bad News | Ironforge 39.1 56.2 | King Magni Bronzebeard
accept The Fate of the Kingdom | Ironforge 39.1 56.2 | King Magni Bronzebeard
do The Fate of the Kingdom | Searing Gorge 34.8 85.3
turnin The Fate of the Kingdom | Searing Gorge 34.8 85.3 | Princess Moira Bronzebeard
accept The Princess's Surprise | Searing Gorge 34.8 85.3 | Princess Moira Bronzebeard
turnin The Princess's Surprise | Ironforge 39.1 56.2 | King Magni Bronzebeard
accept The Challenge | Feralas 62.5 24.9 | Falrin Treeshaper
do The Challenge | Searing Gorge 34.8 85.3
turnin The Challenge | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
]==] },
{ name = "Blackrock Depths quests 52-60 (Horde)", faction = "H", text = [==[
# Dungeon guide for Blackrock Depths (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Divine Retribution | Searing Gorge 39.1 39.0 | Velarok Windblade
do Divine Retribution | Searing Gorge 39.1 39.0
turnin Divine Retribution | Searing Gorge 39.1 39.0 | Velarok Windblade
accept The Flawless Flame | Searing Gorge 39.1 39.0 | Velarok Windblade
do The Flawless Flame | Searing Gorge 40.7 36.7
turnin The Flawless Flame | Searing Gorge 39.1 39.0 | Velarok Windblade
accept Forging the Shaft | Searing Gorge 39.1 39.0 | Velarok Windblade
do Forging the Shaft | Searing Gorge 38.9 39.6
turnin Forging the Shaft | Searing Gorge 39.1 39.0 | Velarok Windblade
accept The Flame's Casing | Searing Gorge 39.1 39.0 | Velarok Windblade
do The Flame's Casing | Searing Gorge 28.7 25.1
turnin The Flame's Casing | Searing Gorge 39.1 39.0 | Velarok Windblade
accept The Torch of Retribution #3453 | Searing Gorge 39.1 39.0 | Velarok Windblade
do The Torch of Retribution #3453 | Searing Gorge 39.1 39.0
turnin The Torch of Retribution #3453 | Searing Gorge 39.1 39.0 | Velarok Windblade
accept The Torch of Retribution #3454 | Searing Gorge 39.1 39.0 | Velarok Windblade
turnin The Torch of Retribution #3454 | Searing Gorge 39.1 39.1 | Torch of Retribution
accept Squire Maltrake | Searing Gorge 39.1 39.0 | Velarok Windblade
turnin Squire Maltrake | Searing Gorge 39.2 39.0 | Squire Maltrake
accept Set Them Ablaze! | Searing Gorge 39.2 39.0 | Squire Maltrake
do Set Them Ablaze! | Searing Gorge 33.3 54.5
turnin Set Them Ablaze! | Searing Gorge 39.2 39.0 | Squire Maltrake
accept Trinkets... | Searing Gorge 38.8 39.0 | Hoard of the Black Dragonflight
turnin Trinkets... | Searing Gorge 38.8 39.0 | Hoard of the Black Dragonflight
accept Dark Iron Legacy #3801 | Burning Steppes 29.0 28.9 | Franclorn Forgewright
turnin Dark Iron Legacy #3801 | Burning Steppes 29.0 28.9 | Franclorn Forgewright
accept Dark Iron Legacy #3802 | Burning Steppes 29.0 28.9 | Franclorn Forgewright
accept Commander Gor'shak | Badlands 6.0 47.7 | Galamav the Marksman
accept KILL ON SIGHT: Dark Iron Dwarves | Badlands 3.7 47.4 | WANTED
accept Lost Thunderbrew Recipe | Badlands 2.9 47.8 | Shadowmage Vivian Lagrave
accept Disharmony of Fire | Badlands 3.3 48.3 | Thunderheart
turnin Commander Gor'shak | Searing Gorge 34.8 85.3 | Commander Gor'shak
accept The Love Potion | Searing Gorge 34.8 85.3 | Mistress Nagmara
accept What Is Going On? #3982 | Searing Gorge 34.8 85.3 | Commander Gor'shak
accept The Spectral Chalice | Searing Gorge 34.8 85.3 | Spectral Chalice
accept Ever After | Searing Gorge 34.8 85.3 | Rugged Traveler
turnin Ever After | Searing Gorge 34.8 85.3 | Rugged Traveler
goto Searing Gorge 34.8 85.3 | Blackrock Depths entrance
do Disharmony of Fire | Searing Gorge 34.8 85.3
do Lost Thunderbrew Recipe | Searing Gorge 34.8 85.3
do What Is Going On? #3982 | Searing Gorge 34.8 85.3
turnin What Is Going On? #3982 | Searing Gorge 34.8 85.3 | Commander Gor'shak
accept What Is Going On? #4001 | Searing Gorge 34.8 85.3 | Commander Gor'shak
do The Spectral Chalice | Searing Gorge 35.9 58.8
accept Ribbly Screwspigot | Burning Steppes 66.1 22.0 | Yuka Screwspigot
accept The Heart of the Mountain | Burning Steppes 65.2 23.9 | Maxwort Uberglint
do Dark Iron Legacy #3802 | Burning Steppes 29.4 38.3
do Ribbly Screwspigot | Burning Steppes 29.4 38.3
turnin Dark Iron Legacy #3802 | Burning Steppes 29.4 38.3 | Monument of Franclorn Forgewright
do KILL ON SIGHT: Dark Iron Dwarves | Burning Steppes 29.4 38.3
do What Is Going On? #4001 | Burning Steppes 29.4 38.3
do The Heart of the Mountain | Burning Steppes 29.4 38.3
turnin The Heart of the Mountain | Burning Steppes 65.2 23.9 | Maxwort Uberglint
turnin Ribbly Screwspigot | Burning Steppes 66.1 22.0 | Yuka Screwspigot
accept Vivian Lagrave | Undercity 50.1 68.0 | Apothecary Zinge
do The Love Potion | Blasted Lands 55.6 51.0
accept Yuka Screwspigot | Tanaris 67.0 24.0 | Yorba Screwspigot
accept Fragment of the Firelands | Mulgore 33.4 22.5 | Alaana Stormwalker
turnin What Is Going On? #4001 | Orgrimmar 31.7 37.8 | Thrall
accept The Eastern Kingdoms | Orgrimmar 31.7 37.8 | Thrall
turnin The Eastern Kingdoms | Orgrimmar 31.7 37.8 | Thrall
accept The Royal Rescue | Orgrimmar 31.7 37.8 | Thrall
turnin KILL ON SIGHT: Dark Iron Dwarves | Badlands 5.8 47.5 | Warlord Goretooth
turnin Disharmony of Fire | Badlands 3.3 48.3 | Thunderheart
turnin Lost Thunderbrew Recipe | Badlands 2.9 47.8 | Shadowmage Vivian Lagrave
turnin Vivian Lagrave | Badlands 2.9 47.8 | Shadowmage Vivian Lagrave
accept KILL ON SIGHT: High Ranking Dark Iron Officials | Badlands 3.9 46.7 | KILL ON SIGHT
accept The Rise of the Machines #4061 | Badlands 3.0 47.8 | Hierophant Theodora Mulvadania
accept A Taste of Flame #4022 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
do A Taste of Flame #4022 | Burning Steppes 95.1 31.6
turnin A Taste of Flame #4022 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
accept A Taste of Flame #4024 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
do The Rise of the Machines #4061 | Burning Steppes 67.4 37.6
do A Taste of Flame #4024 | Burning Steppes 29.4 38.3
do Fragment of the Firelands | Burning Steppes 29.4 38.3
do KILL ON SIGHT: High Ranking Dark Iron Officials | Burning Steppes 29.4 38.3
turnin The Rise of the Machines #4061 | Badlands 3.0 47.8 | Hierophant Theodora Mulvadania
accept The Rise of the Machines #4062 | Badlands 3.0 47.8 | Hierophant Theodora Mulvadania
turnin KILL ON SIGHT: High Ranking Dark Iron Officials | Badlands 5.8 47.5 | Warlord Goretooth
accept Grark Lorkrub | Badlands 5.9 47.6 | Lexlort
turnin The Rise of the Machines #4062 | Badlands 26.0 44.9 | Lotwil Veriatus
accept The Rise of the Machines #4063 | Badlands 26.0 44.9 | Lotwil Veriatus
turnin A Taste of Flame #4024 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
turnin Yuka Screwspigot | Burning Steppes 66.1 22.0 | Yuka Screwspigot
turnin Grark Lorkrub | Burning Steppes 40.2 34.2 | Grark Lorkrub
accept Precarious Predicament | Burning Steppes 40.2 34.2 | Grark Lorkrub
do The Rise of the Machines #4063 | Burning Steppes 29.4 38.3
do Precarious Predicament | Burning Steppes 25.7 27.1
turnin The Rise of the Machines #4063 | Badlands 26.0 44.9 | Lotwil Veriatus
turnin Precarious Predicament | Badlands 5.9 47.6 | Lexlort
accept Operation: Death to Angerforge | Badlands 5.8 47.5 | Warlord Goretooth
turnin The Spectral Chalice | Searing Gorge 34.8 85.3 | Spectral Chalice
turnin The Love Potion | Searing Gorge 34.8 85.3 | Mistress Nagmara
do The Royal Rescue | Searing Gorge 34.8 85.3
turnin The Royal Rescue | Searing Gorge 34.8 85.3 | Princess Moira Bronzebeard
accept The Princess Saved? | Searing Gorge 34.8 85.3 | Princess Moira Bronzebeard
do Operation: Death to Angerforge | Searing Gorge 34.8 85.3
turnin Operation: Death to Angerforge | Badlands 5.8 47.5 | Warlord Goretooth
turnin Fragment of the Firelands | Mulgore 33.4 22.5 | Alaana Stormwalker
turnin The Princess Saved? | Orgrimmar 31.7 37.8 | Thrall
accept The Challenge | Feralas 62.5 24.9 | Falrin Treeshaper
do The Challenge | Searing Gorge 34.8 85.3
turnin The Challenge | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
]==] },
{ name = "Lower Blackrock Spire quests 58-60 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Lower Blackrock Spire (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
do Screecher Spirits | Feralas 46.6 47.6
accept Lorax's Tale | Winterspring 63.8 73.8 | Lorax
do Lorax's Tale | Winterspring 63.8 73.8
turnin Lorax's Tale | Winterspring 63.8 73.8 | Lorax
accept The Demon Forge | Winterspring 63.8 73.8 | Lorax
accept Snakestone of the Shadow Huntress | Winterspring 61.3 37.1 | Kilram
turnin Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
goto Searing Gorge 34.8 85.3 | Lower Blackrock Spire entrance
do The Prophecy of Mosh'aru | Tanaris 38.7 20.1
turnin The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
accept The Ancient Egg | Tanaris 67.0 22.4 | Yeh'kinya
accept Mother's Milk | Burning Steppes 65.0 23.8 | Ragged John
do Mother's Milk | Burning Steppes 65.0 23.8
accept En-Ay-Es-Tee-Why | Burning Steppes 65.9 21.9 | Kibler
accept Kibler's Exotic Pets | Burning Steppes 65.9 21.9 | Kibler
turnin Mother's Milk | Burning Steppes 65.0 23.8 | Ragged John
accept Put Her Down | Burning Steppes 85.8 69.0 | Helendis Riverhorn
accept Delivery to Ridgewell | Burning Steppes 84.8 69.1 | Mayara Brightwing
do The Demon Forge | Burning Steppes 29.4 38.3
do Put Her Down | Burning Steppes 29.4 38.3
do Snakestone of the Shadow Huntress | Burning Steppes 29.4 38.3
do En-Ay-Es-Tee-Why | Burning Steppes 29.4 38.3
do Kibler's Exotic Pets | Burning Steppes 29.4 38.3
turnin En-Ay-Es-Tee-Why | Burning Steppes 65.9 21.9 | Kibler
turnin Kibler's Exotic Pets | Burning Steppes 65.9 21.9 | Kibler
do The Ancient Egg | The Hinterlands 57.6 86.8
turnin Delivery to Ridgewell | Stormwind City 76.9 47.8 | Count Remington Ridgewell
accept Bijou's Belongings #5001 | Searing Gorge 34.8 85.3 | Bijou
accept Hot Fiery Death | Searing Gorge 34.8 85.3 | Human Remains
accept Pip Quickwit, At Your Service! | Searing Gorge 34.8 85.3 | Pip Quickwit
accept Seal of Ascension #4742 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
accept The Matron Protectorate | Searing Gorge 34.8 85.3 | Awbee
accept Urok Doomhowl | Searing Gorge 34.8 85.3 | Warosh
do Seal of Ascension #4742 | Searing Gorge 34.8 85.3
do Bijou's Belongings #5001 | Searing Gorge 34.8 85.3
do Urok Doomhowl | Searing Gorge 34.8 85.3
turnin Seal of Ascension #4742 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
turnin Bijou's Belongings #5001 | Searing Gorge 34.8 85.3 | Bijou
turnin Urok Doomhowl | Searing Gorge 34.8 85.3 | Warosh
accept Message to Maxwell | Searing Gorge 34.8 85.3 | Bijou
accept Seal of Ascension #4743 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
accept An Earnest Proposition #84147 | Ironforge 43.6 52.6 | Deliana
do An Earnest Proposition #84147 | Eastern Plaguelands 26.5 10.4
turnin Snakestone of the Shadow Huntress | Winterspring 61.3 37.1 | Kilram
turnin Hot Fiery Death | Winterspring 61.0 38.8 | Malyfous Darkhammer
turnin Pip Quickwit, At Your Service! | Winterspring 61.0 38.8 | Malyfous Darkhammer
accept Fiery Plate Gauntlets | Winterspring 61.0 38.8 | Malyfous Darkhammer
turnin The Matron Protectorate | Winterspring 54.6 51.2 | Haleh
accept Wrath of the Blue Flight #5161 | Winterspring 54.6 51.2 | Haleh
turnin Wrath of the Blue Flight #5161 | Winterspring 54.6 51.2 | Haleh
accept Wrath of the Blue Flight #5162 | Winterspring 54.6 51.2 | Haleh
turnin The Demon Forge | Winterspring 63.8 73.8 | Lorax
do Fiery Plate Gauntlets | Winterspring 59.0 78.2
turnin An Earnest Proposition #84147 | Ironforge 43.6 52.6 | Deliana
accept A Supernatural Device #8922 | Ironforge 43.6 52.6 | Deliana
accept An Earnest Proposition #84148 | Ironforge 43.6 52.6 | Deliana
do An Earnest Proposition #84148 | Searing Gorge 34.8 85.3
turnin Fiery Plate Gauntlets | Winterspring 61.0 38.8 | Malyfous Darkhammer
do Seal of Ascension #4743 | Dustwallow Marsh 56.4 87.8
turnin The Ancient Egg | Tanaris 67.0 22.4 | Yeh'kinya
accept The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
turnin A Supernatural Device #8922 | Tanaris 52.5 27.2 | Mux Manascrambler
accept The Ectoplasmic Distiller | Tanaris 52.5 27.2 | Mux Manascrambler
turnin Put Her Down | Burning Steppes 85.8 69.0 | Helendis Riverhorn
turnin Message to Maxwell | Burning Steppes 84.7 69.0 | Marshal Maxwell
accept Maxwell's Mission | Burning Steppes 84.7 69.0 | Marshal Maxwell
do The Ectoplasmic Distiller | Burning Steppes 44.5 43.5
turnin An Earnest Proposition #84148 | Ironforge 43.6 52.6 | Deliana
accept An Earnest Proposition #84149 | Ironforge 43.6 52.6 | Deliana
do The God Hakkar | Swamp of Sorrows 69.9 53.5
turnin Seal of Ascension #4743 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
do An Earnest Proposition #84149 | Searing Gorge 34.8 85.3
turnin The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
accept The Lost Tablets of Mosh'aru | Tanaris 66.9 24.0 | Prospector Ironboot
turnin The Ectoplasmic Distiller | Tanaris 52.5 27.2 | Mux Manascrambler
accept Hunting for Ectoplasm | Tanaris 52.5 27.2 | Mux Manascrambler
do Hunting for Ectoplasm | Silithus 62.8 49.9
do The Lost Tablets of Mosh'aru | Eastern Plaguelands 63.8 10.2
turnin An Earnest Proposition #84149 | Ironforge 43.6 52.6 | Deliana
accept An Earnest Proposition #84153 | Ironforge 43.6 52.6 | Deliana
do An Earnest Proposition #84153 | Searing Gorge 34.8 85.3
turnin The Lost Tablets of Mosh'aru | Tanaris 66.9 24.0 | Prospector Ironboot
accept The Final Tablets | Tanaris 66.9 24.0 | Prospector Ironboot
turnin Hunting for Ectoplasm | Tanaris 52.5 27.2 | Mux Manascrambler
accept A Portable Power Source | Tanaris 52.5 27.2 | Mux Manascrambler
do The Final Tablets | Burning Steppes 29.4 38.3
do Maxwell's Mission | Burning Steppes 29.4 38.3
do A Portable Power Source | Burning Steppes 35.4 57.8
turnin Maxwell's Mission | Burning Steppes 84.7 69.0 | Marshal Maxwell
turnin An Earnest Proposition #84153 | Ironforge 43.6 52.6 | Deliana
accept An Earnest Proposition #84154 | Ironforge 43.6 52.6 | Deliana
do An Earnest Proposition #84154 | Searing Gorge 34.8 85.3
turnin The Final Tablets | Tanaris 66.9 24.0 | Prospector Ironboot
turnin A Portable Power Source | Tanaris 52.5 27.2 | Mux Manascrambler
accept A Shifty Merchant | Tanaris 52.5 27.2 | Mux Manascrambler
do A Shifty Merchant | Winterspring 58.9 78.4
turnin A Shifty Merchant | Tanaris 52.5 27.2 | Mux Manascrambler
accept Return to Deliana | Tanaris 52.5 27.2 | Mux Manascrambler
turnin An Earnest Proposition #84154 | Ironforge 43.6 52.6 | Deliana
turnin Return to Deliana | Ironforge 43.6 52.6 | Deliana
accept Just Compensation #84163 | Ironforge 43.6 52.6 | Deliana
do Just Compensation #84163 | Searing Gorge 34.8 85.3
turnin Just Compensation #84163 | Ironforge 43.6 52.6 | Deliana
accept In Search of Anthion #8929 | Ironforge 43.6 52.6 | Deliana
accept Just Compensation #84164 | Ironforge 43.6 52.6 | Deliana
turnin Wrath of the Blue Flight #5162 | Western Plaguelands 39.4 66.8 | Jeziba
accept Catalogue of the Wayward | Western Plaguelands 39.4 66.8 | Jeziba
turnin Catalogue of the Wayward | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
accept Breastplate of the Chromatic Flight | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
accept Legplates of the Chromatic Defier | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
do Breastplate of the Chromatic Flight | Western Plaguelands 39.7 69.4
turnin In Search of Anthion #8929 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Dead Man's Plea | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Dead Man's Plea | Eastern Plaguelands 26.5 10.4
turnin Dead Man's Plea | Eastern Plaguelands 26.5 10.4 | Ysida Harmon
accept Proof of Life | Eastern Plaguelands 26.5 10.4 | Ysida Harmon
turnin Proof of Life | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Strange Request | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Strange Request | Elwynn Forest 41.2 69.9
do Legplates of the Chromatic Defier | Western Plaguelands 39.7 69.4
do Just Compensation #84164 | Searing Gorge 34.8 85.3
turnin Just Compensation #84164 | Ironforge 43.6 52.6 | Deliana
accept Just Compensation #84165 | Ironforge 43.6 52.6 | Deliana
do Just Compensation #84165 | Searing Gorge 34.8 85.3
turnin Breastplate of the Chromatic Flight | Western Plaguelands 39.4 66.8 | Jeziba
turnin Legplates of the Chromatic Defier | Western Plaguelands 39.4 66.8 | Jeziba
turnin Just Compensation #84165 | Ironforge 43.6 52.6 | Deliana
accept Just Compensation #84167 | Ironforge 43.6 52.6 | Deliana
do Just Compensation #84167 | Searing Gorge 34.8 85.3
turnin Anthion's Strange Request | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Old Friend | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
turnin Just Compensation #84167 | Ironforge 43.6 52.6 | Deliana
accept Just Compensation #84168 | Ironforge 43.6 52.6 | Deliana
do Just Compensation #84168 | Searing Gorge 34.8 85.3
turnin Just Compensation #84168 | Ironforge 43.6 52.6 | Deliana
accept Just Compensation #84170 | Ironforge 43.6 52.6 | Deliana
turnin Anthion's Old Friend | Feralas 62.5 24.9 | Falrin Treeshaper
accept Falrin's Vendetta | Feralas 62.5 24.9 | Falrin Treeshaper
do Just Compensation #84170 | Searing Gorge 34.8 85.3
turnin Just Compensation #84170 | Ironforge 43.6 52.6 | Deliana
accept Just Compensation #97448 | Ironforge 43.6 52.6 | Deliana
do Just Compensation #97448 | Searing Gorge 34.8 85.3
do Falrin's Vendetta | Searing Gorge 34.8 85.3
turnin Falrin's Vendetta | Feralas 62.5 24.9 | Falrin Treeshaper
accept The Instigator's Enchantment | Feralas 62.5 24.9 | Falrin Treeshaper
do The Instigator's Enchantment | Feralas 60.3 30.2
turnin The Instigator's Enchantment | Feralas 62.5 24.9 | Falrin Treeshaper
accept The Challenge | Feralas 62.5 24.9 | Falrin Treeshaper
do The Challenge | Searing Gorge 34.8 85.3
turnin The Challenge | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #84179 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #84179 | Eastern Plaguelands 26.5 10.4
turnin Just Compensation #97448 | Ironforge 43.6 52.6 | Deliana
turnin Anthion's Parting Words #84179 | Ironforge 43.6 52.6 | Deliana
accept Anthion's Parting Words #97449 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #97449 | Eastern Plaguelands 26.5 10.4
turnin Anthion's Parting Words #97449 | Ironforge 43.6 52.6 | Deliana
]==] },
{ name = "Lower Blackrock Spire quests 58-60 (Horde)", faction = "H", text = [==[
# Dungeon guide for Lower Blackrock Spire (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
do Screecher Spirits | Feralas 46.6 47.6
accept Lorax's Tale | Winterspring 63.8 73.8 | Lorax
do Lorax's Tale | Winterspring 63.8 73.8
turnin Lorax's Tale | Winterspring 63.8 73.8 | Lorax
accept The Demon Forge | Winterspring 63.8 73.8 | Lorax
accept Snakestone of the Shadow Huntress | Winterspring 61.3 37.1 | Kilram
turnin Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
goto Searing Gorge 34.8 85.3 | Lower Blackrock Spire entrance
do The Prophecy of Mosh'aru | Tanaris 38.7 20.1
turnin The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
accept The Ancient Egg | Tanaris 67.0 22.4 | Yeh'kinya
accept Operative Bijou | Badlands 5.9 47.6 | Lexlort
accept The Pack Mistress | Badlands 6.0 47.7 | Galamav the Marksman
accept Blood and Thunder | Badlands 5.8 47.5 | Warlord Goretooth
accept Warlord's Command | Badlands 5.8 47.5 | Warlord Goretooth
do Blood and Thunder | Badlands 5.8 47.5
turnin Blood and Thunder | Badlands 5.8 47.5 | Warlord Goretooth
accept En-Ay-Es-Tee-Why | Burning Steppes 65.9 21.9 | Kibler
accept Kibler's Exotic Pets | Burning Steppes 65.9 21.9 | Kibler
accept Mother's Milk | Burning Steppes 65.0 23.8 | Ragged John
do Mother's Milk | Burning Steppes 65.0 23.8
turnin Mother's Milk | Burning Steppes 65.0 23.8 | Ragged John
do Warlord's Command | Burning Steppes 29.4 38.3
do The Demon Forge | Burning Steppes 29.4 38.3
do The Pack Mistress | Burning Steppes 29.4 38.3
do Snakestone of the Shadow Huntress | Burning Steppes 29.4 38.3
do En-Ay-Es-Tee-Why | Burning Steppes 29.4 38.3
do Kibler's Exotic Pets | Burning Steppes 29.4 38.3
turnin En-Ay-Es-Tee-Why | Burning Steppes 65.9 21.9 | Kibler
turnin Kibler's Exotic Pets | Burning Steppes 65.9 21.9 | Kibler
do The Ancient Egg | The Hinterlands 57.6 86.8
turnin Operative Bijou | Searing Gorge 34.8 85.3 | Bijou
accept Bijou's Belongings #4982 | Searing Gorge 34.8 85.3 | Bijou
accept Hot Fiery Death | Searing Gorge 34.8 85.3 | Human Remains
accept Pip Quickwit, At Your Service! | Searing Gorge 34.8 85.3 | Pip Quickwit
accept Seal of Ascension #4742 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
accept The Matron Protectorate | Searing Gorge 34.8 85.3 | Awbee
accept Urok Doomhowl | Searing Gorge 34.8 85.3 | Warosh
do Seal of Ascension #4742 | Searing Gorge 34.8 85.3
do Bijou's Belongings #4982 | Searing Gorge 34.8 85.3
do Urok Doomhowl | Searing Gorge 34.8 85.3
turnin Seal of Ascension #4742 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
turnin Bijou's Belongings #4982 | Searing Gorge 34.8 85.3 | Bijou
turnin Urok Doomhowl | Searing Gorge 34.8 85.3 | Warosh
accept Bijou's Reconnaissance Report | Searing Gorge 34.8 85.3 | Bijou
accept Seal of Ascension #4743 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
turnin The Pack Mistress | Badlands 6.0 47.7 | Galamav the Marksman
turnin Warlord's Command | Badlands 5.8 47.5 | Warlord Goretooth
turnin Bijou's Reconnaissance Report | Badlands 5.9 47.6 | Lexlort
do Seal of Ascension #4743 | Dustwallow Marsh 56.4 87.8
accept Falrin's Vendetta | Feralas 62.5 24.9 | Falrin Treeshaper
accept An Earnest Proposition #84156 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #84171 | Orgrimmar 35.0 38.3 | Mokvar
turnin The Ancient Egg | Tanaris 67.0 22.4 | Yeh'kinya
accept The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
turnin Snakestone of the Shadow Huntress | Winterspring 61.3 37.1 | Kilram
turnin Hot Fiery Death | Winterspring 61.0 38.8 | Malyfous Darkhammer
turnin Pip Quickwit, At Your Service! | Winterspring 61.0 38.8 | Malyfous Darkhammer
accept Fiery Plate Gauntlets | Winterspring 61.0 38.8 | Malyfous Darkhammer
turnin The Matron Protectorate | Winterspring 54.6 51.2 | Haleh
accept Wrath of the Blue Flight #5161 | Winterspring 54.6 51.2 | Haleh
turnin Wrath of the Blue Flight #5161 | Winterspring 54.6 51.2 | Haleh
accept Wrath of the Blue Flight #5162 | Winterspring 54.6 51.2 | Haleh
turnin The Demon Forge | Winterspring 63.8 73.8 | Lorax
do Fiery Plate Gauntlets | Winterspring 59.0 78.2
turnin Seal of Ascension #4743 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
do Falrin's Vendetta | Searing Gorge 34.8 85.3
do An Earnest Proposition #84156 | Searing Gorge 34.8 85.3
accept The Eyes of the Spire #98970 | Mount Hyjal 68.5 47.8 | Loren Ravenlock
turnin Fiery Plate Gauntlets | Winterspring 61.0 38.8 | Malyfous Darkhammer
turnin Falrin's Vendetta | Feralas 62.5 24.9 | Falrin Treeshaper
accept The Instigator's Enchantment | Feralas 62.5 24.9 | Falrin Treeshaper
do The Instigator's Enchantment | Feralas 60.3 30.2
turnin Wrath of the Blue Flight #5162 | Western Plaguelands 39.4 66.8 | Jeziba
accept Catalogue of the Wayward | Western Plaguelands 39.4 66.8 | Jeziba
turnin Catalogue of the Wayward | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
accept Breastplate of the Chromatic Flight | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
accept Legplates of the Chromatic Defier | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
do Breastplate of the Chromatic Flight | Western Plaguelands 39.7 69.4
do Just Compensation #84171 | Eastern Plaguelands 26.5 10.4
do Legplates of the Chromatic Defier | Searing Gorge 34.8 85.3
turnin Breastplate of the Chromatic Flight | Western Plaguelands 39.4 66.8 | Jeziba
turnin Legplates of the Chromatic Defier | Western Plaguelands 39.4 66.8 | Jeziba
do The God Hakkar | Swamp of Sorrows 69.9 53.5
do The Eyes of the Spire #98970 | Searing Gorge 34.8 85.3
turnin The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
accept The Lost Tablets of Mosh'aru | Tanaris 66.9 24.0 | Prospector Ironboot
turnin The Instigator's Enchantment | Feralas 62.5 24.9 | Falrin Treeshaper
accept The Challenge | Feralas 62.5 24.9 | Falrin Treeshaper
turnin An Earnest Proposition #84156 | Orgrimmar 35.0 38.3 | Mokvar
turnin Just Compensation #84171 | Orgrimmar 35.0 38.3 | Mokvar
accept An Earnest Proposition #84157 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #84172 | Orgrimmar 35.0 38.3 | Mokvar
turnin The Eyes of the Spire #98970 | Mount Hyjal 68.5 47.8 | Loren Ravenlock
do An Earnest Proposition #84157 | Silithus 36.5 59.3
do The Challenge | Searing Gorge 34.8 85.3
do Just Compensation #84172 | Searing Gorge 34.8 85.3
do The Lost Tablets of Mosh'aru | Eastern Plaguelands 63.4 7.8
turnin The Challenge | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #84187 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #84187 | Eastern Plaguelands 26.5 10.4
turnin The Lost Tablets of Mosh'aru | Tanaris 66.9 24.0 | Prospector Ironboot
accept The Final Tablets | Tanaris 66.9 24.0 | Prospector Ironboot
turnin An Earnest Proposition #84157 | Orgrimmar 35.0 38.3 | Mokvar
turnin Just Compensation #84172 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #84187 | Orgrimmar 35.0 38.3 | Mokvar
accept An Earnest Proposition #84161 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #84173 | Orgrimmar 35.0 38.3 | Mokvar
do An Earnest Proposition #84161 | Silithus 36.5 59.3
do The Final Tablets | Searing Gorge 34.8 85.3
do Just Compensation #84173 | Searing Gorge 34.8 85.3
accept Anthion's Parting Words #84192 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #84192 | Eastern Plaguelands 26.5 10.4
turnin The Final Tablets | Tanaris 66.9 24.0 | Prospector Ironboot
turnin An Earnest Proposition #84161 | Orgrimmar 35.0 38.3 | Mokvar
turnin Just Compensation #84173 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #84192 | Orgrimmar 35.0 38.3 | Mokvar
accept An Earnest Proposition #84162 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #84174 | Orgrimmar 35.0 38.3 | Mokvar
do An Earnest Proposition #84162 | Silithus 36.5 59.3
do Just Compensation #84174 | Searing Gorge 34.8 85.3
turnin An Earnest Proposition #84162 | Orgrimmar 35.0 38.3 | Mokvar
turnin Just Compensation #84174 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #84175 | Orgrimmar 35.0 38.3 | Mokvar
do Just Compensation #84175 | Searing Gorge 34.8 85.3
turnin Just Compensation #84175 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #84176 | Orgrimmar 35.0 38.3 | Mokvar
do Just Compensation #84176 | Searing Gorge 34.8 85.3
turnin Just Compensation #84176 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #84178 | Orgrimmar 35.0 38.3 | Mokvar
do Just Compensation #84178 | Searing Gorge 34.8 85.3
turnin Just Compensation #84178 | Orgrimmar 35.0 38.3 | Mokvar
]==] },
{ name = "Upper Blackrock Spire quests 58-60 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Upper Blackrock Spire (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
do Screecher Spirits | Feralas 46.6 47.6
accept Lorax's Tale | Winterspring 63.8 73.8 | Lorax
do Lorax's Tale | Winterspring 63.8 73.8
turnin Lorax's Tale | Winterspring 63.8 73.8 | Lorax
accept The Demon Forge | Winterspring 63.8 73.8 | Lorax
accept Snakestone of the Shadow Huntress | Winterspring 61.3 37.1 | Kilram
turnin Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
goto Searing Gorge 34.8 85.3 | Upper Blackrock Spire entrance
do The Prophecy of Mosh'aru | Tanaris 38.7 20.1
turnin The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
accept The Ancient Egg | Tanaris 67.0 22.4 | Yeh'kinya
accept Mother's Milk | Burning Steppes 65.0 23.8 | Ragged John
do Mother's Milk | Burning Steppes 65.0 23.8
accept En-Ay-Es-Tee-Why | Burning Steppes 65.9 21.9 | Kibler
accept Kibler's Exotic Pets | Burning Steppes 65.9 21.9 | Kibler
turnin Mother's Milk | Burning Steppes 65.0 23.8 | Ragged John
accept Put Her Down | Burning Steppes 85.8 69.0 | Helendis Riverhorn
accept Delivery to Ridgewell | Burning Steppes 84.8 69.1 | Mayara Brightwing
do The Demon Forge | Burning Steppes 29.4 38.3
do Put Her Down | Burning Steppes 29.4 38.3
do Snakestone of the Shadow Huntress | Burning Steppes 29.4 38.3
do En-Ay-Es-Tee-Why | Burning Steppes 29.4 38.3
do Kibler's Exotic Pets | Burning Steppes 29.4 38.3
turnin En-Ay-Es-Tee-Why | Burning Steppes 65.9 21.9 | Kibler
turnin Kibler's Exotic Pets | Burning Steppes 65.9 21.9 | Kibler
do The Ancient Egg | The Hinterlands 57.6 86.8
turnin Delivery to Ridgewell | Stormwind City 76.9 47.8 | Count Remington Ridgewell
accept Bijou's Belongings #5001 | Searing Gorge 34.8 85.3 | Bijou
accept Hot Fiery Death | Searing Gorge 34.8 85.3 | Human Remains
accept Pip Quickwit, At Your Service! | Searing Gorge 34.8 85.3 | Pip Quickwit
accept Seal of Ascension #4742 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
accept The Matron Protectorate | Searing Gorge 34.8 85.3 | Awbee
accept Urok Doomhowl | Searing Gorge 34.8 85.3 | Warosh
do Seal of Ascension #4742 | Searing Gorge 34.8 85.3
do Bijou's Belongings #5001 | Searing Gorge 34.8 85.3
do Urok Doomhowl | Searing Gorge 34.8 85.3
turnin Seal of Ascension #4742 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
turnin Bijou's Belongings #5001 | Searing Gorge 34.8 85.3 | Bijou
turnin Urok Doomhowl | Searing Gorge 34.8 85.3 | Warosh
accept Message to Maxwell | Searing Gorge 34.8 85.3 | Bijou
accept Seal of Ascension #4743 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
accept An Earnest Proposition #84147 | Ironforge 43.6 52.6 | Deliana
do An Earnest Proposition #84147 | Eastern Plaguelands 26.5 10.4
turnin Snakestone of the Shadow Huntress | Winterspring 61.3 37.1 | Kilram
turnin Hot Fiery Death | Winterspring 61.0 38.8 | Malyfous Darkhammer
turnin Pip Quickwit, At Your Service! | Winterspring 61.0 38.8 | Malyfous Darkhammer
accept Fiery Plate Gauntlets | Winterspring 61.0 38.8 | Malyfous Darkhammer
turnin The Matron Protectorate | Winterspring 54.6 51.2 | Haleh
accept Wrath of the Blue Flight #5161 | Winterspring 54.6 51.2 | Haleh
turnin Wrath of the Blue Flight #5161 | Winterspring 54.6 51.2 | Haleh
accept Wrath of the Blue Flight #5162 | Winterspring 54.6 51.2 | Haleh
turnin The Demon Forge | Winterspring 63.8 73.8 | Lorax
do Fiery Plate Gauntlets | Winterspring 59.0 78.2
turnin An Earnest Proposition #84147 | Ironforge 43.6 52.6 | Deliana
accept A Supernatural Device #8922 | Ironforge 43.6 52.6 | Deliana
accept An Earnest Proposition #84148 | Ironforge 43.6 52.6 | Deliana
do An Earnest Proposition #84148 | Searing Gorge 34.8 85.3
turnin Fiery Plate Gauntlets | Winterspring 61.0 38.8 | Malyfous Darkhammer
do Seal of Ascension #4743 | Dustwallow Marsh 56.4 87.8
turnin The Ancient Egg | Tanaris 67.0 22.4 | Yeh'kinya
accept The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
turnin A Supernatural Device #8922 | Tanaris 52.5 27.2 | Mux Manascrambler
accept The Ectoplasmic Distiller | Tanaris 52.5 27.2 | Mux Manascrambler
turnin Put Her Down | Burning Steppes 85.8 69.0 | Helendis Riverhorn
turnin Message to Maxwell | Burning Steppes 84.7 69.0 | Marshal Maxwell
accept Maxwell's Mission | Burning Steppes 84.7 69.0 | Marshal Maxwell
do The Ectoplasmic Distiller | Burning Steppes 44.5 43.5
turnin An Earnest Proposition #84148 | Ironforge 43.6 52.6 | Deliana
accept An Earnest Proposition #84149 | Ironforge 43.6 52.6 | Deliana
do The God Hakkar | Swamp of Sorrows 69.9 53.5
turnin Seal of Ascension #4743 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
do An Earnest Proposition #84149 | Searing Gorge 34.8 85.3
turnin The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
accept The Lost Tablets of Mosh'aru | Tanaris 66.9 24.0 | Prospector Ironboot
turnin The Ectoplasmic Distiller | Tanaris 52.5 27.2 | Mux Manascrambler
accept Hunting for Ectoplasm | Tanaris 52.5 27.2 | Mux Manascrambler
do Hunting for Ectoplasm | Silithus 62.8 49.9
do The Lost Tablets of Mosh'aru | Eastern Plaguelands 63.8 10.2
turnin An Earnest Proposition #84149 | Ironforge 43.6 52.6 | Deliana
accept An Earnest Proposition #84153 | Ironforge 43.6 52.6 | Deliana
do An Earnest Proposition #84153 | Searing Gorge 34.8 85.3
turnin The Lost Tablets of Mosh'aru | Tanaris 66.9 24.0 | Prospector Ironboot
accept The Final Tablets | Tanaris 66.9 24.0 | Prospector Ironboot
turnin Hunting for Ectoplasm | Tanaris 52.5 27.2 | Mux Manascrambler
accept A Portable Power Source | Tanaris 52.5 27.2 | Mux Manascrambler
do The Final Tablets | Burning Steppes 29.4 38.3
do Maxwell's Mission | Burning Steppes 29.4 38.3
do A Portable Power Source | Burning Steppes 35.4 57.8
turnin Maxwell's Mission | Burning Steppes 84.7 69.0 | Marshal Maxwell
turnin An Earnest Proposition #84153 | Ironforge 43.6 52.6 | Deliana
accept An Earnest Proposition #84154 | Ironforge 43.6 52.6 | Deliana
do An Earnest Proposition #84154 | Searing Gorge 34.8 85.3
turnin The Final Tablets | Tanaris 66.9 24.0 | Prospector Ironboot
turnin A Portable Power Source | Tanaris 52.5 27.2 | Mux Manascrambler
accept A Shifty Merchant | Tanaris 52.5 27.2 | Mux Manascrambler
do A Shifty Merchant | Winterspring 58.9 78.4
turnin A Shifty Merchant | Tanaris 52.5 27.2 | Mux Manascrambler
accept Return to Deliana | Tanaris 52.5 27.2 | Mux Manascrambler
turnin An Earnest Proposition #84154 | Ironforge 43.6 52.6 | Deliana
turnin Return to Deliana | Ironforge 43.6 52.6 | Deliana
accept Just Compensation #84163 | Ironforge 43.6 52.6 | Deliana
do Just Compensation #84163 | Searing Gorge 34.8 85.3
turnin Just Compensation #84163 | Ironforge 43.6 52.6 | Deliana
accept In Search of Anthion #8929 | Ironforge 43.6 52.6 | Deliana
accept Just Compensation #84164 | Ironforge 43.6 52.6 | Deliana
turnin Wrath of the Blue Flight #5162 | Western Plaguelands 39.4 66.8 | Jeziba
accept Catalogue of the Wayward | Western Plaguelands 39.4 66.8 | Jeziba
turnin Catalogue of the Wayward | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
accept Breastplate of the Chromatic Flight | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
accept Legplates of the Chromatic Defier | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
do Breastplate of the Chromatic Flight | Western Plaguelands 39.7 69.4
turnin In Search of Anthion #8929 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Dead Man's Plea | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Dead Man's Plea | Eastern Plaguelands 26.5 10.4
turnin Dead Man's Plea | Eastern Plaguelands 26.5 10.4 | Ysida Harmon
accept Proof of Life | Eastern Plaguelands 26.5 10.4 | Ysida Harmon
turnin Proof of Life | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Strange Request | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Strange Request | Elwynn Forest 41.2 69.9
do Legplates of the Chromatic Defier | Western Plaguelands 39.7 69.4
do Just Compensation #84164 | Searing Gorge 34.8 85.3
turnin Just Compensation #84164 | Ironforge 43.6 52.6 | Deliana
accept Just Compensation #84165 | Ironforge 43.6 52.6 | Deliana
do Just Compensation #84165 | Searing Gorge 34.8 85.3
turnin Breastplate of the Chromatic Flight | Western Plaguelands 39.4 66.8 | Jeziba
turnin Legplates of the Chromatic Defier | Western Plaguelands 39.4 66.8 | Jeziba
turnin Just Compensation #84165 | Ironforge 43.6 52.6 | Deliana
accept Just Compensation #84167 | Ironforge 43.6 52.6 | Deliana
do Just Compensation #84167 | Searing Gorge 34.8 85.3
turnin Anthion's Strange Request | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Old Friend | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
turnin Just Compensation #84167 | Ironforge 43.6 52.6 | Deliana
accept Just Compensation #84168 | Ironforge 43.6 52.6 | Deliana
do Just Compensation #84168 | Searing Gorge 34.8 85.3
turnin Just Compensation #84168 | Ironforge 43.6 52.6 | Deliana
accept Just Compensation #84170 | Ironforge 43.6 52.6 | Deliana
turnin Anthion's Old Friend | Feralas 62.5 24.9 | Falrin Treeshaper
accept Falrin's Vendetta | Feralas 62.5 24.9 | Falrin Treeshaper
do Just Compensation #84170 | Searing Gorge 34.8 85.3
turnin Just Compensation #84170 | Ironforge 43.6 52.6 | Deliana
accept Just Compensation #97448 | Ironforge 43.6 52.6 | Deliana
do Just Compensation #97448 | Searing Gorge 34.8 85.3
do Falrin's Vendetta | Searing Gorge 34.8 85.3
turnin Falrin's Vendetta | Feralas 62.5 24.9 | Falrin Treeshaper
accept The Instigator's Enchantment | Feralas 62.5 24.9 | Falrin Treeshaper
do The Instigator's Enchantment | Feralas 60.3 30.2
turnin The Instigator's Enchantment | Feralas 62.5 24.9 | Falrin Treeshaper
accept The Challenge | Feralas 62.5 24.9 | Falrin Treeshaper
do The Challenge | Searing Gorge 34.8 85.3
turnin The Challenge | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #84179 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #84179 | Eastern Plaguelands 26.5 10.4
turnin Just Compensation #97448 | Ironforge 43.6 52.6 | Deliana
turnin Anthion's Parting Words #84179 | Ironforge 43.6 52.6 | Deliana
accept Anthion's Parting Words #97449 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #97449 | Eastern Plaguelands 26.5 10.4
turnin Anthion's Parting Words #97449 | Ironforge 43.6 52.6 | Deliana
]==] },
{ name = "Upper Blackrock Spire quests 58-60 (Horde)", faction = "H", text = [==[
# Dungeon guide for Upper Blackrock Spire (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
do Screecher Spirits | Feralas 46.6 47.6
accept Lorax's Tale | Winterspring 63.8 73.8 | Lorax
do Lorax's Tale | Winterspring 63.8 73.8
turnin Lorax's Tale | Winterspring 63.8 73.8 | Lorax
accept The Demon Forge | Winterspring 63.8 73.8 | Lorax
accept Snakestone of the Shadow Huntress | Winterspring 61.3 37.1 | Kilram
turnin Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
goto Searing Gorge 34.8 85.3 | Upper Blackrock Spire entrance
do The Prophecy of Mosh'aru | Tanaris 38.7 20.1
turnin The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
accept The Ancient Egg | Tanaris 67.0 22.4 | Yeh'kinya
accept Operative Bijou | Badlands 5.9 47.6 | Lexlort
accept The Pack Mistress | Badlands 6.0 47.7 | Galamav the Marksman
accept Blood and Thunder | Badlands 5.8 47.5 | Warlord Goretooth
accept Warlord's Command | Badlands 5.8 47.5 | Warlord Goretooth
do Blood and Thunder | Badlands 5.8 47.5
turnin Blood and Thunder | Badlands 5.8 47.5 | Warlord Goretooth
accept En-Ay-Es-Tee-Why | Burning Steppes 65.9 21.9 | Kibler
accept Kibler's Exotic Pets | Burning Steppes 65.9 21.9 | Kibler
accept Mother's Milk | Burning Steppes 65.0 23.8 | Ragged John
do Mother's Milk | Burning Steppes 65.0 23.8
turnin Mother's Milk | Burning Steppes 65.0 23.8 | Ragged John
do Warlord's Command | Burning Steppes 29.4 38.3
do The Demon Forge | Burning Steppes 29.4 38.3
do The Pack Mistress | Burning Steppes 29.4 38.3
do Snakestone of the Shadow Huntress | Burning Steppes 29.4 38.3
do En-Ay-Es-Tee-Why | Burning Steppes 29.4 38.3
do Kibler's Exotic Pets | Burning Steppes 29.4 38.3
turnin En-Ay-Es-Tee-Why | Burning Steppes 65.9 21.9 | Kibler
turnin Kibler's Exotic Pets | Burning Steppes 65.9 21.9 | Kibler
do The Ancient Egg | The Hinterlands 57.6 86.8
turnin Operative Bijou | Searing Gorge 34.8 85.3 | Bijou
accept Bijou's Belongings #4982 | Searing Gorge 34.8 85.3 | Bijou
accept Hot Fiery Death | Searing Gorge 34.8 85.3 | Human Remains
accept Pip Quickwit, At Your Service! | Searing Gorge 34.8 85.3 | Pip Quickwit
accept Seal of Ascension #4742 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
accept The Matron Protectorate | Searing Gorge 34.8 85.3 | Awbee
accept Urok Doomhowl | Searing Gorge 34.8 85.3 | Warosh
do Seal of Ascension #4742 | Searing Gorge 34.8 85.3
do Bijou's Belongings #4982 | Searing Gorge 34.8 85.3
do Urok Doomhowl | Searing Gorge 34.8 85.3
turnin Seal of Ascension #4742 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
turnin Bijou's Belongings #4982 | Searing Gorge 34.8 85.3 | Bijou
turnin Urok Doomhowl | Searing Gorge 34.8 85.3 | Warosh
accept Bijou's Reconnaissance Report | Searing Gorge 34.8 85.3 | Bijou
accept Seal of Ascension #4743 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
turnin The Pack Mistress | Badlands 6.0 47.7 | Galamav the Marksman
turnin Warlord's Command | Badlands 5.8 47.5 | Warlord Goretooth
turnin Bijou's Reconnaissance Report | Badlands 5.9 47.6 | Lexlort
do Seal of Ascension #4743 | Dustwallow Marsh 56.4 87.8
accept Falrin's Vendetta | Feralas 62.5 24.9 | Falrin Treeshaper
accept An Earnest Proposition #84156 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #84171 | Orgrimmar 35.0 38.3 | Mokvar
turnin The Ancient Egg | Tanaris 67.0 22.4 | Yeh'kinya
accept The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
turnin Snakestone of the Shadow Huntress | Winterspring 61.3 37.1 | Kilram
turnin Hot Fiery Death | Winterspring 61.0 38.8 | Malyfous Darkhammer
turnin Pip Quickwit, At Your Service! | Winterspring 61.0 38.8 | Malyfous Darkhammer
accept Fiery Plate Gauntlets | Winterspring 61.0 38.8 | Malyfous Darkhammer
turnin The Matron Protectorate | Winterspring 54.6 51.2 | Haleh
accept Wrath of the Blue Flight #5161 | Winterspring 54.6 51.2 | Haleh
turnin Wrath of the Blue Flight #5161 | Winterspring 54.6 51.2 | Haleh
accept Wrath of the Blue Flight #5162 | Winterspring 54.6 51.2 | Haleh
turnin The Demon Forge | Winterspring 63.8 73.8 | Lorax
do Fiery Plate Gauntlets | Winterspring 59.0 78.2
turnin Seal of Ascension #4743 | Searing Gorge 34.8 85.3 | Scarshield Infiltrator
do Falrin's Vendetta | Searing Gorge 34.8 85.3
do An Earnest Proposition #84156 | Searing Gorge 34.8 85.3
accept The Eyes of the Spire #98970 | Mount Hyjal 68.5 47.8 | Loren Ravenlock
turnin Fiery Plate Gauntlets | Winterspring 61.0 38.8 | Malyfous Darkhammer
turnin Falrin's Vendetta | Feralas 62.5 24.9 | Falrin Treeshaper
accept The Instigator's Enchantment | Feralas 62.5 24.9 | Falrin Treeshaper
do The Instigator's Enchantment | Feralas 60.3 30.2
turnin Wrath of the Blue Flight #5162 | Western Plaguelands 39.4 66.8 | Jeziba
accept Catalogue of the Wayward | Western Plaguelands 39.4 66.8 | Jeziba
turnin Catalogue of the Wayward | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
accept Breastplate of the Chromatic Flight | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
accept Legplates of the Chromatic Defier | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
do Breastplate of the Chromatic Flight | Western Plaguelands 39.7 69.4
do Just Compensation #84171 | Eastern Plaguelands 26.5 10.4
do Legplates of the Chromatic Defier | Searing Gorge 34.8 85.3
turnin Breastplate of the Chromatic Flight | Western Plaguelands 39.4 66.8 | Jeziba
turnin Legplates of the Chromatic Defier | Western Plaguelands 39.4 66.8 | Jeziba
do The God Hakkar | Swamp of Sorrows 69.9 53.5
do The Eyes of the Spire #98970 | Searing Gorge 34.8 85.3
turnin The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
accept The Lost Tablets of Mosh'aru | Tanaris 66.9 24.0 | Prospector Ironboot
turnin The Instigator's Enchantment | Feralas 62.5 24.9 | Falrin Treeshaper
accept The Challenge | Feralas 62.5 24.9 | Falrin Treeshaper
turnin An Earnest Proposition #84156 | Orgrimmar 35.0 38.3 | Mokvar
turnin Just Compensation #84171 | Orgrimmar 35.0 38.3 | Mokvar
accept An Earnest Proposition #84157 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #84172 | Orgrimmar 35.0 38.3 | Mokvar
turnin The Eyes of the Spire #98970 | Mount Hyjal 68.5 47.8 | Loren Ravenlock
do An Earnest Proposition #84157 | Silithus 36.5 59.3
do The Challenge | Searing Gorge 34.8 85.3
do Just Compensation #84172 | Searing Gorge 34.8 85.3
do The Lost Tablets of Mosh'aru | Eastern Plaguelands 63.4 7.8
turnin The Challenge | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #84187 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #84187 | Eastern Plaguelands 26.5 10.4
turnin The Lost Tablets of Mosh'aru | Tanaris 66.9 24.0 | Prospector Ironboot
accept The Final Tablets | Tanaris 66.9 24.0 | Prospector Ironboot
turnin An Earnest Proposition #84157 | Orgrimmar 35.0 38.3 | Mokvar
turnin Just Compensation #84172 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #84187 | Orgrimmar 35.0 38.3 | Mokvar
accept An Earnest Proposition #84161 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #84173 | Orgrimmar 35.0 38.3 | Mokvar
do An Earnest Proposition #84161 | Silithus 36.5 59.3
do The Final Tablets | Searing Gorge 34.8 85.3
do Just Compensation #84173 | Searing Gorge 34.8 85.3
accept Anthion's Parting Words #84192 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #84192 | Eastern Plaguelands 26.5 10.4
turnin The Final Tablets | Tanaris 66.9 24.0 | Prospector Ironboot
turnin An Earnest Proposition #84161 | Orgrimmar 35.0 38.3 | Mokvar
turnin Just Compensation #84173 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #84192 | Orgrimmar 35.0 38.3 | Mokvar
accept An Earnest Proposition #84162 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #84174 | Orgrimmar 35.0 38.3 | Mokvar
do An Earnest Proposition #84162 | Silithus 36.5 59.3
do Just Compensation #84174 | Searing Gorge 34.8 85.3
turnin An Earnest Proposition #84162 | Orgrimmar 35.0 38.3 | Mokvar
turnin Just Compensation #84174 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #84175 | Orgrimmar 35.0 38.3 | Mokvar
do Just Compensation #84175 | Searing Gorge 34.8 85.3
turnin Just Compensation #84175 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #84176 | Orgrimmar 35.0 38.3 | Mokvar
do Just Compensation #84176 | Searing Gorge 34.8 85.3
turnin Just Compensation #84176 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #84178 | Orgrimmar 35.0 38.3 | Mokvar
do Just Compensation #84178 | Searing Gorge 34.8 85.3
turnin Just Compensation #84178 | Orgrimmar 35.0 38.3 | Mokvar
]==] },
{ name = "Dire Maul quests 57-60 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Dire Maul (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Free Knot! #5525 | Feralas 62.5 24.9 | Knot Thimblejack
accept The Gordok Ogre Suit #5518 | Feralas 62.5 24.9 | Knot Thimblejack
accept The Gordok Taste Test | Feralas 62.5 24.9 | Stomper Kreeg
accept Unfinished Gordok Business | Feralas 62.5 24.9 | Captain Kromcrush
turnin The Gordok Taste Test | Feralas 62.5 24.9 | Stomper Kreeg
accept The Madness Within | Feralas 60.3 30.2 | Shen'dralar Ancient
accept Elven Legends #7482 | Feralas 31.6 43.4 | Scholar Runethorn
goto Feralas 59.0 44.0 | Dire Maul entrance
do The Gordok Ogre Suit #5518 | Feralas 31.3 43.5
accept Feathermoon Stronghold | Stormwind City 56.4 74.1 | Crier Goodman
accept An Earnest Proposition #84147 | Ironforge 43.6 52.6 | Deliana
do An Earnest Proposition #84147 | Eastern Plaguelands 26.5 10.4
accept A Reliquary of Purity | Moonglade 51.7 45.1 | Rabine Saturna
do A Reliquary of Purity | Silithus 63.2 55.4
turnin A Reliquary of Purity | Moonglade 51.7 45.1 | Rabine Saturna
accept Shards of the Felvine | Moonglade 51.7 45.1 | Rabine Saturna
accept Pusillin and the Elder Azj'Tordin | Feralas 76.9 37.4 | Azj'Tordin
turnin The Gordok Ogre Suit #5518 | Feralas 62.5 24.9 | Knot Thimblejack
do Free Knot! #5525 | Feralas 62.5 24.9
do Unfinished Gordok Business | Feralas 62.5 24.9
do Elven Legends #7482 | Feralas 62.5 24.9
turnin Free Knot! #5525 | Feralas 62.5 24.9 | Knot Thimblejack
turnin Unfinished Gordok Business | Feralas 62.5 24.9 | Captain Kromcrush
turnin Elven Legends #7482 | Feralas 31.6 43.4 | Scholar Runethorn
accept Lethtendris's Web #7488 | Feralas 30.4 46.2 | Latronicus Moonspear
turnin Feathermoon Stronghold | Feralas 30.4 46.2 | Latronicus Moonspear
do The Madness Within | Feralas 60.3 30.2
do Shards of the Felvine | Feralas 64.8 30.2
do Pusillin and the Elder Azj'Tordin | Feralas 64.8 30.2
do Lethtendris's Web #7488 | Feralas 64.8 30.2
turnin The Madness Within | Feralas 60.3 30.2 | Shen'dralar Ancient
accept The Treasure of the Shen'dralar | Feralas 60.3 30.2 | Shen'dralar Ancient
turnin Lethtendris's Web #7488 | Feralas 30.4 46.2 | Latronicus Moonspear
turnin Shards of the Felvine | Moonglade 51.7 45.1 | Rabine Saturna
accept The Prison's Bindings | Blasted Lands 34.1 50.1 | Daio the Decrepit
turnin An Earnest Proposition #84147 | Ironforge 43.6 52.6 | Deliana
accept A Supernatural Device #8922 | Ironforge 43.6 52.6 | Deliana
turnin A Supernatural Device #8922 | Tanaris 52.5 27.2 | Mux Manascrambler
accept The Ectoplasmic Distiller | Tanaris 52.5 27.2 | Mux Manascrambler
turnin The Treasure of the Shen'dralar | Feralas 62.5 24.9 | Treasure of the Shen'dralar
accept Arcane Refreshment | Feralas 62.5 24.9 | Lorekeeper Lydros
do Arcane Refreshment | Feralas 64.8 30.2
do The Prison's Bindings | Feralas 64.8 30.2
turnin Pusillin and the Elder Azj'Tordin | Feralas 76.9 37.4 | Azj'Tordin
do The Ectoplasmic Distiller | Burning Steppes 44.5 43.5
turnin The Prison's Bindings | Blasted Lands 34.1 50.1 | Daio the Decrepit
turnin The Ectoplasmic Distiller | Tanaris 52.5 27.2 | Mux Manascrambler
accept Hunting for Ectoplasm | Tanaris 52.5 27.2 | Mux Manascrambler
do Hunting for Ectoplasm | Silithus 62.8 49.9
turnin Hunting for Ectoplasm | Tanaris 52.5 27.2 | Mux Manascrambler
accept A Portable Power Source | Tanaris 52.5 27.2 | Mux Manascrambler
accept Dreadsteed of Xoroth | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
do A Portable Power Source | Burning Steppes 35.4 57.8
turnin A Portable Power Source | Tanaris 52.5 27.2 | Mux Manascrambler
accept A Shifty Merchant | Tanaris 52.5 27.2 | Mux Manascrambler
do A Shifty Merchant | Winterspring 58.9 78.4
turnin A Shifty Merchant | Tanaris 52.5 27.2 | Mux Manascrambler
accept Return to Deliana | Tanaris 52.5 27.2 | Mux Manascrambler
turnin Return to Deliana | Ironforge 43.6 52.6 | Deliana
accept Just Compensation #84163 | Ironforge 43.6 52.6 | Deliana
do Just Compensation #84163 | Searing Gorge 34.8 85.3
turnin Just Compensation #84163 | Ironforge 43.6 52.6 | Deliana
accept In Search of Anthion #8929 | Ironforge 43.6 52.6 | Deliana
turnin In Search of Anthion #8929 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Dead Man's Plea | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Dead Man's Plea | Eastern Plaguelands 26.5 10.4
turnin Dead Man's Plea | Eastern Plaguelands 26.5 10.4 | Ysida Harmon
accept Proof of Life | Eastern Plaguelands 26.5 10.4 | Ysida Harmon
turnin Proof of Life | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Strange Request | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Strange Request | Elwynn Forest 41.2 69.9
turnin Anthion's Strange Request | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Old Friend | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
turnin Arcane Refreshment | Feralas 62.5 24.9 | Lorekeeper Lydros
turnin Anthion's Old Friend | Feralas 62.5 24.9 | Falrin Treeshaper
accept Falrin's Vendetta | Feralas 62.5 24.9 | Falrin Treeshaper
do Falrin's Vendetta | Searing Gorge 34.8 85.3
turnin Falrin's Vendetta | Feralas 62.5 24.9 | Falrin Treeshaper
accept The Instigator's Enchantment | Feralas 62.5 24.9 | Falrin Treeshaper
do Dreadsteed of Xoroth | Feralas 60.3 30.2
turnin Dreadsteed of Xoroth | Feralas 60.3 30.2 | Dreadsteed Spirit
do The Instigator's Enchantment | Feralas 60.3 30.2
turnin The Instigator's Enchantment | Feralas 62.5 24.9 | Falrin Treeshaper
]==] },
{ name = "Dire Maul quests 57-60 (Horde)", faction = "H", text = [==[
# Dungeon guide for Dire Maul (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Elven Legends #7481 | Feralas 74.4 44.0 | Sage Korolusk
accept Lethtendris's Web #7489 | Feralas 76.2 43.8 | Talo Thornhoof
accept Pusillin and the Elder Azj'Tordin | Feralas 76.9 37.4 | Azj'Tordin
accept The Madness Within | Feralas 60.3 30.2 | Shen'dralar Ancient
goto Feralas 59.0 44.0 | Dire Maul entrance
do The Madness Within | Feralas 60.3 30.2
accept The Gordok Ogre Suit #5518 | Feralas 62.5 24.9 | Knot Thimblejack
accept Unfinished Gordok Business | Feralas 62.5 24.9 | Captain Kromcrush
turnin The Madness Within | Feralas 60.3 30.2 | Shen'dralar Ancient
accept The Treasure of the Shen'dralar | Feralas 60.3 30.2 | Shen'dralar Ancient
do Pusillin and the Elder Azj'Tordin | Feralas 64.8 30.2
do Lethtendris's Web #7489 | Feralas 64.8 30.2
turnin Pusillin and the Elder Azj'Tordin | Feralas 76.9 37.4 | Azj'Tordin
do The Gordok Ogre Suit #5518 | Feralas 74.5 42.7
accept Camp Mojache | Undercity 63.9 44.1 | Harbinger Balthazad
accept A Reliquary of Purity | Moonglade 51.7 45.1 | Rabine Saturna
do A Reliquary of Purity | Silithus 63.2 55.4
turnin A Reliquary of Purity | Moonglade 51.7 45.1 | Rabine Saturna
accept Shards of the Felvine | Moonglade 51.7 45.1 | Rabine Saturna
turnin The Gordok Ogre Suit #5518 | Feralas 62.5 24.9 | Knot Thimblejack
accept Free Knot! #5525 | Feralas 62.5 24.9 | Knot Thimblejack
accept The Gordok Taste Test | Feralas 62.5 24.9 | Stomper Kreeg
turnin The Gordok Taste Test | Feralas 62.5 24.9 | Stomper Kreeg
do Free Knot! #5525 | Feralas 62.5 24.9
do Unfinished Gordok Business | Feralas 62.5 24.9
do Elven Legends #7481 | Feralas 62.5 24.9
turnin Free Knot! #5525 | Feralas 62.5 24.9 | Knot Thimblejack
turnin Unfinished Gordok Business | Feralas 62.5 24.9 | Captain Kromcrush
do Shards of the Felvine | Feralas 64.8 30.2
turnin Lethtendris's Web #7489 | Feralas 76.2 43.8 | Talo Thornhoof
turnin Camp Mojache | Feralas 76.2 43.8 | Talo Thornhoof
turnin Elven Legends #7481 | Feralas 74.4 44.0 | Sage Korolusk
turnin Shards of the Felvine | Moonglade 51.7 45.1 | Rabine Saturna
accept Anthion's Old Friend | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
turnin The Treasure of the Shen'dralar | Feralas 62.5 24.9 | Treasure of the Shen'dralar
turnin Anthion's Old Friend | Feralas 62.5 24.9 | Falrin Treeshaper
accept Falrin's Vendetta | Feralas 62.5 24.9 | Falrin Treeshaper
do Falrin's Vendetta | Searing Gorge 34.8 85.3
turnin Falrin's Vendetta | Feralas 62.5 24.9 | Falrin Treeshaper
accept The Instigator's Enchantment | Feralas 62.5 24.9 | Falrin Treeshaper
do The Instigator's Enchantment | Feralas 60.3 30.2
turnin The Instigator's Enchantment | Feralas 62.5 24.9 | Falrin Treeshaper
accept Arcane Refreshment | Feralas 62.5 24.9 | Lorekeeper Lydros
accept Blood Pact #99008 | Mount Hyjal 68.5 47.8 | Loren Ravenlock
do Blood Pact #99008 | Feralas 60.3 30.2
turnin Blood Pact #99008 | Mount Hyjal 68.5 47.8 | Loren Ravenlock
accept Blood Pact #99010 | Mount Hyjal 68.5 47.8 | Loren Ravenlock
do Blood Pact #99010 | Feralas 60.3 30.2
turnin Blood Pact #99010 | Mount Hyjal 68.5 47.8 | Loren Ravenlock
accept Blood Pact #99015 | Mount Hyjal 68.5 47.8 | Loren Ravenlock
accept The Prison's Bindings | Blasted Lands 34.1 50.1 | Daio the Decrepit
accept Dreadsteed of Xoroth | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
do The Prison's Bindings | Feralas 64.8 30.2
do Arcane Refreshment | Feralas 64.8 30.2
turnin Arcane Refreshment | Feralas 62.5 24.9 | Lorekeeper Lydros
do Dreadsteed of Xoroth | Feralas 60.3 30.2
turnin Dreadsteed of Xoroth | Feralas 60.3 30.2 | Dreadsteed Spirit
do Blood Pact #99015 | Feralas 60.3 30.2
turnin Blood Pact #99015 | Mount Hyjal 68.5 47.8 | Loren Ravenlock
turnin The Prison's Bindings | Blasted Lands 34.1 50.1 | Daio the Decrepit
]==] },
{ name = "Stratholme quests 59-60 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Stratholme (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Blood Tinged Skies | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Carrion Grubbage | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Demon Dogs | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
do Demon Dogs | Eastern Plaguelands 5.8 45.6
do Carrion Grubbage | Eastern Plaguelands 53.1 45.0
accept Oi! | Eastern Plaguelands 53.4 58.5 | Orthas
do Oi! | Eastern Plaguelands 53.5 58.6
turnin Oi! | Eastern Plaguelands 53.4 58.5 | Orthas
accept Oh No Ye Don't! | Eastern Plaguelands 53.4 58.5 | Orthas
accept The Restless Souls #5281 | Eastern Plaguelands 69.9 53.7 | Caretaker Alen
accept Above and Beyond | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept Houses of the Holy | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept The Archivist | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept The Flesh Does Not Lie | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept The Great Ezra Grimm | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
do Oh No Ye Don't! | Eastern Plaguelands 76.2 31.5
turnin Oh No Ye Don't! | Eastern Plaguelands 53.4 58.5 | Orthas
accept A Wee Bit O' Necromancy | Eastern Plaguelands 53.4 58.5 | Orthas
do Blood Tinged Skies | Eastern Plaguelands 48.8 65.8
turnin Demon Dogs | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Carrion Grubbage | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Blood Tinged Skies | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Redemption | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
do Redemption | Eastern Plaguelands 5.2 35.6
turnin Redemption | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Of Forgotten Memories | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
do Of Forgotten Memories | Eastern Plaguelands 23.8 74.2
turnin Of Forgotten Memories | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Of Lost Honor | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin The Restless Souls #5281 | Eastern Plaguelands 11.4 26.6 | Egan
accept The Restless Souls #5282 | Eastern Plaguelands 11.4 26.6 | Egan
goto Eastern Plaguelands 26.5 10.4 | Stratholme entrance
do The Flesh Does Not Lie | Eastern Plaguelands 26.5 10.4
do Above and Beyond | Eastern Plaguelands 26.5 10.4
do Houses of the Holy | Eastern Plaguelands 26.5 10.4
do The Great Ezra Grimm | Eastern Plaguelands 26.5 10.4
do A Wee Bit O' Necromancy | Eastern Plaguelands 26.5 10.4
do The Restless Souls #5282 | Eastern Plaguelands 26.5 10.4
turnin The Flesh Does Not Lie | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Above and Beyond | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin Houses of the Holy | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin The Great Ezra Grimm | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
accept The Active Agent | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
do Of Lost Honor | Eastern Plaguelands 62.5 26.8
do The Active Agent | Eastern Plaguelands 41.4 17.7
do The Archivist | Eastern Plaguelands 41.4 17.7
turnin The Restless Souls #5282 | Eastern Plaguelands 11.4 26.6 | Egan
turnin Of Lost Honor | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Of Love and Family #5846 | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Of Love and Family #5846 | Western Plaguelands 65.8 75.4 | Artist Renfray
accept Of Love and Family #5848 | Western Plaguelands 65.8 75.4 | Artist Renfray
accept Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
do Doctor Theolen Krastinov, the Butcher | Western Plaguelands 69.7 73.2
turnin Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Krastinov's Bag of Horrors | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
do Krastinov's Bag of Horrors | Western Plaguelands 69.7 73.2
turnin Krastinov's Bag of Horrors | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
do Kirtonos the Herald | Western Plaguelands 69.7 73.2
turnin Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept The Human, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
do The Human, Ras Frostwhisper | Arathi Highlands 18.5 66.2
accept An Earnest Proposition #84147 | Ironforge 43.6 52.6 | Deliana
turnin The Human, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept The Dying, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
turnin The Active Agent | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin The Archivist | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin The Dying, Ras Frostwhisper | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept Menethil's Gift #5463 | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept Aurius' Reckoning | Eastern Plaguelands 26.5 10.4 | Aurius
turnin Aurius' Reckoning | Eastern Plaguelands 26.5 10.4 | Aurius
turnin Menethil's Gift #5463 | Eastern Plaguelands 26.5 10.4 | Menethil's Gift
do An Earnest Proposition #84147 | Eastern Plaguelands 26.5 10.4
accept Corruption | Winterspring 61.3 37.2 | Seril Scourgebane
accept Sweet Serenity | Winterspring 61.3 37.1 | Lilith the Lithe
turnin An Earnest Proposition #84147 | Ironforge 43.6 52.6 | Deliana
accept A Supernatural Device #8922 | Ironforge 43.6 52.6 | Deliana
accept An Earnest Proposition #84151 | Ironforge 43.6 52.6 | Deliana
do Sweet Serenity | Eastern Plaguelands 26.5 10.4
do Corruption | Eastern Plaguelands 26.5 10.4
do An Earnest Proposition #84151 | Eastern Plaguelands 26.5 10.4
turnin Sweet Serenity | Winterspring 61.3 37.1 | Lilith the Lithe
turnin Corruption | Winterspring 61.3 37.2 | Seril Scourgebane
turnin A Supernatural Device #8922 | Tanaris 52.5 27.2 | Mux Manascrambler
accept The Ectoplasmic Distiller | Tanaris 52.5 27.2 | Mux Manascrambler
accept Lord Grayson Shadowbreaker #7638 | Stormwind City 50.5 47.5 | Duthorian Rall
turnin Lord Grayson Shadowbreaker #7638 | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept Emphasis on Sacrifice | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
do The Ectoplasmic Distiller | Burning Steppes 44.5 43.5
turnin Emphasis on Sacrifice | Ironforge 24.7 8.2 | High Priest Rohan
accept To Show Due Judgment | Ironforge 24.7 8.2 | High Priest Rohan
turnin An Earnest Proposition #84151 | Ironforge 43.6 52.6 | Deliana
accept An Earnest Proposition #97447 | Ironforge 43.6 52.6 | Deliana
turnin To Show Due Judgment | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept Exorcising Terrordale #7640 | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
do Exorcising Terrordale #7640 | Eastern Plaguelands 11.8 21.3
do An Earnest Proposition #97447 | Eastern Plaguelands 26.5 10.4
turnin The Ectoplasmic Distiller | Tanaris 52.5 27.2 | Mux Manascrambler
accept Hunting for Ectoplasm | Tanaris 52.5 27.2 | Mux Manascrambler
do Hunting for Ectoplasm | Silithus 62.8 49.9
turnin Exorcising Terrordale #7640 | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept The Work of Grimand Elmore | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
turnin The Work of Grimand Elmore | Stormwind City 59.7 33.8 | Grimand Elmore
accept Collection of Goods #7642 | Stormwind City 59.7 33.8 | Grimand Elmore
turnin Hunting for Ectoplasm | Tanaris 52.5 27.2 | Mux Manascrambler
accept A Portable Power Source | Tanaris 52.5 27.2 | Mux Manascrambler
do A Portable Power Source | Burning Steppes 35.4 57.8
turnin A Portable Power Source | Tanaris 52.5 27.2 | Mux Manascrambler
accept A Shifty Merchant | Tanaris 52.5 27.2 | Mux Manascrambler
do A Shifty Merchant | Winterspring 58.9 78.4
turnin A Shifty Merchant | Tanaris 52.5 27.2 | Mux Manascrambler
accept Return to Deliana | Tanaris 52.5 27.2 | Mux Manascrambler
turnin An Earnest Proposition #97447 | Ironforge 43.6 52.6 | Deliana
turnin Return to Deliana | Ironforge 43.6 52.6 | Deliana
accept Just Compensation #84163 | Ironforge 43.6 52.6 | Deliana
do Just Compensation #84163 | Searing Gorge 34.8 85.3
do Of Love and Family #5848 | Eastern Plaguelands 26.5 10.4
turnin Of Love and Family #5848 | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Just Compensation #84163 | Ironforge 43.6 52.6 | Deliana
accept In Search of Anthion #8929 | Ironforge 43.6 52.6 | Deliana
accept Just Compensation #84166 | Ironforge 43.6 52.6 | Deliana
turnin In Search of Anthion #8929 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Dead Man's Plea | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Just Compensation #84166 | Eastern Plaguelands 26.5 10.4
do Dead Man's Plea | Eastern Plaguelands 26.5 10.4
turnin Dead Man's Plea | Eastern Plaguelands 26.5 10.4 | Ysida Harmon
accept Proof of Life | Eastern Plaguelands 26.5 10.4 | Ysida Harmon
turnin Proof of Life | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Strange Request | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Collection of Goods #7642 | Eastern Plaguelands 26.5 10.4
turnin A Wee Bit O' Necromancy | Eastern Plaguelands 23.0 73.5 | Rotting Dwarf Corpse
turnin Collection of Goods #7642 | Stormwind City 59.7 33.8 | Grimand Elmore
do Anthion's Strange Request | Elwynn Forest 41.2 69.9
turnin Just Compensation #84166 | Ironforge 43.6 52.6 | Deliana
accept Just Compensation #84169 | Ironforge 43.6 52.6 | Deliana
turnin Anthion's Strange Request | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Old Friend | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Just Compensation #84169 | Eastern Plaguelands 26.5 10.4
turnin Anthion's Old Friend | Feralas 62.5 24.9 | Falrin Treeshaper
accept Falrin's Vendetta | Feralas 62.5 24.9 | Falrin Treeshaper
do Falrin's Vendetta | Searing Gorge 34.8 85.3
turnin Falrin's Vendetta | Feralas 62.5 24.9 | Falrin Treeshaper
accept The Instigator's Enchantment | Feralas 62.5 24.9 | Falrin Treeshaper
do The Instigator's Enchantment | Feralas 60.3 30.2
turnin The Instigator's Enchantment | Feralas 62.5 24.9 | Falrin Treeshaper
accept The Challenge | Feralas 62.5 24.9 | Falrin Treeshaper
do The Challenge | Searing Gorge 34.8 85.3
turnin The Challenge | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #84180 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #84180 | Eastern Plaguelands 26.5 10.4
turnin Just Compensation #84169 | Ironforge 43.6 52.6 | Deliana
turnin Anthion's Parting Words #84180 | Ironforge 43.6 52.6 | Deliana
accept Anthion's Parting Words #84181 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #84181 | Eastern Plaguelands 26.5 10.4
turnin Anthion's Parting Words #84181 | Ironforge 43.6 52.6 | Deliana
accept Anthion's Parting Words #84182 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #84182 | Eastern Plaguelands 26.5 10.4
turnin Anthion's Parting Words #84182 | Ironforge 43.6 52.6 | Deliana
accept Anthion's Parting Words #84183 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #84183 | Eastern Plaguelands 26.5 10.4
turnin Anthion's Parting Words #84183 | Ironforge 43.6 52.6 | Deliana
accept Anthion's Parting Words #84185 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #84185 | Eastern Plaguelands 26.5 10.4
turnin Anthion's Parting Words #84185 | Ironforge 43.6 52.6 | Deliana
]==] },
{ name = "Stratholme quests 59-60 (Horde)", faction = "H", text = [==[
# Dungeon guide for Stratholme (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept To Kill With Purpose | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept Un-Life's Little Annoyances | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept The Ranger Lord's Behest | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept Blood Tinged Skies | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Carrion Grubbage | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Demon Dogs | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
do Demon Dogs | Eastern Plaguelands 5.8 45.6
do Carrion Grubbage | Eastern Plaguelands 53.1 45.0
accept Oi! | Eastern Plaguelands 53.4 58.5 | Orthas
do Oi! | Eastern Plaguelands 53.5 58.6
turnin Oi! | Eastern Plaguelands 53.4 58.5 | Orthas
accept Oh No Ye Don't! | Eastern Plaguelands 53.4 58.5 | Orthas
accept The Restless Souls #5281 | Eastern Plaguelands 69.9 53.7 | Caretaker Alen
accept Above and Beyond | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept Houses of the Holy | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept The Archivist | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept The Flesh Does Not Lie | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept The Great Ezra Grimm | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
do Oh No Ye Don't! | Eastern Plaguelands 76.2 31.5
turnin Oh No Ye Don't! | Eastern Plaguelands 53.4 58.5 | Orthas
accept A Wee Bit O' Necromancy | Eastern Plaguelands 53.4 58.5 | Orthas
do Blood Tinged Skies | Eastern Plaguelands 48.8 65.8
do Un-Life's Little Annoyances | Eastern Plaguelands 39.9 55.4
do The Ranger Lord's Behest | Eastern Plaguelands 44.9 15.7
do To Kill With Purpose | Eastern Plaguelands 32.1 14.7
turnin The Restless Souls #5281 | Eastern Plaguelands 11.4 26.6 | Egan
accept The Restless Souls #5282 | Eastern Plaguelands 11.4 26.6 | Egan
turnin Demon Dogs | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Carrion Grubbage | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Blood Tinged Skies | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Redemption | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
do Redemption | Eastern Plaguelands 5.2 35.6
turnin Redemption | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Of Forgotten Memories | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
do Of Forgotten Memories | Eastern Plaguelands 23.8 74.2
turnin Un-Life's Little Annoyances | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin The Ranger Lord's Behest | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin To Kill With Purpose | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept Duskwing, Oh How I Hate Thee... | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept The Corpulent One | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin Of Forgotten Memories | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Of Lost Honor | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
do The Corpulent One | Eastern Plaguelands 47.7 24.9
do Of Lost Honor | Eastern Plaguelands 62.5 26.8
do Duskwing, Oh How I Hate Thee... | Eastern Plaguelands 26.1 59.0
turnin Duskwing, Oh How I Hate Thee... | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin The Corpulent One | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept Ramstein | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin Of Lost Honor | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Of Love and Family #5846 | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
goto Eastern Plaguelands 26.5 10.4 | Stratholme entrance
do The Flesh Does Not Lie | Eastern Plaguelands 26.5 10.4
do Above and Beyond | Eastern Plaguelands 26.5 10.4
do Houses of the Holy | Eastern Plaguelands 26.5 10.4
do The Great Ezra Grimm | Eastern Plaguelands 26.5 10.4
do A Wee Bit O' Necromancy | Eastern Plaguelands 26.5 10.4
do The Restless Souls #5282 | Eastern Plaguelands 26.5 10.4
do Ramstein | Eastern Plaguelands 26.5 10.4
turnin The Restless Souls #5282 | Eastern Plaguelands 11.4 26.6 | Egan
accept Aurius' Reckoning | Eastern Plaguelands 26.5 10.4 | Aurius
turnin Aurius' Reckoning | Eastern Plaguelands 26.5 10.4 | Aurius
accept Dead Man's Plea | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
turnin Ramstein | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin A Wee Bit O' Necromancy | Eastern Plaguelands 23.0 73.5 | Rotting Dwarf Corpse
turnin The Flesh Does Not Lie | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Above and Beyond | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin Houses of the Holy | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin The Great Ezra Grimm | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
accept The Active Agent | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
do The Active Agent | Eastern Plaguelands 41.4 17.7
do Dead Man's Plea | Eastern Plaguelands 41.4 17.7
turnin Dead Man's Plea | Eastern Plaguelands 26.5 10.4 | Ysida Harmon
accept Proof of Life | Eastern Plaguelands 26.5 10.4 | Ysida Harmon
turnin Proof of Life | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Strange Request | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do The Archivist | Eastern Plaguelands 26.5 10.4
turnin Of Love and Family #5846 | Western Plaguelands 65.8 75.4 | Artist Renfray
accept Of Love and Family #5848 | Western Plaguelands 65.8 75.4 | Artist Renfray
accept Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
do Doctor Theolen Krastinov, the Butcher | Western Plaguelands 69.7 73.2
turnin Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Krastinov's Bag of Horrors | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
do Krastinov's Bag of Horrors | Western Plaguelands 69.7 73.2
turnin Krastinov's Bag of Horrors | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
do Kirtonos the Herald | Western Plaguelands 69.7 73.2
turnin Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept The Human, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
do The Human, Ras Frostwhisper | Arathi Highlands 18.5 66.2
do Anthion's Strange Request | Elwynn Forest 41.2 69.9
accept Ott of Tarren Mill | Tirisfal Glades 22.1 44.7 | Danitha Morr
turnin The Human, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept The Dying, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
turnin Ott of Tarren Mill | Hillsbrad Foothills 60.4 26.2 | Ott
accept Collection of Goods #97179 | Hillsbrad Foothills 60.4 26.2 | Ott
turnin Anthion's Strange Request | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Old Friend | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Of Love and Family #5848 | Eastern Plaguelands 26.5 10.4
turnin The Active Agent | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin The Archivist | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin The Dying, Ras Frostwhisper | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept Menethil's Gift #5463 | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept Corruption | Winterspring 61.3 37.2 | Seril Scourgebane
accept Sweet Serenity | Winterspring 61.3 37.1 | Lilith the Lithe
accept An Earnest Proposition #84155 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #84177 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Old Friend | Feralas 62.5 24.9 | Falrin Treeshaper
accept Falrin's Vendetta | Feralas 62.5 24.9 | Falrin Treeshaper
do An Earnest Proposition #84155 | Silithus 36.5 59.3
do Sweet Serenity | Eastern Plaguelands 26.5 10.4
do Corruption | Eastern Plaguelands 26.5 10.4
do Just Compensation #84177 | Eastern Plaguelands 26.5 10.4
do Falrin's Vendetta | Searing Gorge 34.8 85.3
turnin Sweet Serenity | Winterspring 61.3 37.1 | Lilith the Lithe
turnin Corruption | Winterspring 61.3 37.2 | Seril Scourgebane
turnin Falrin's Vendetta | Feralas 62.5 24.9 | Falrin Treeshaper
accept The Instigator's Enchantment | Feralas 62.5 24.9 | Falrin Treeshaper
do The Instigator's Enchantment | Feralas 60.3 30.2
turnin The Instigator's Enchantment | Feralas 62.5 24.9 | Falrin Treeshaper
accept The Challenge | Feralas 62.5 24.9 | Falrin Treeshaper
turnin An Earnest Proposition #84155 | Orgrimmar 35.0 38.3 | Mokvar
turnin Just Compensation #84177 | Orgrimmar 35.0 38.3 | Mokvar
accept An Earnest Proposition #84158 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #97412 | Orgrimmar 35.0 38.3 | Mokvar
do An Earnest Proposition #84158 | Silithus 36.5 59.3
do Just Compensation #97412 | Eastern Plaguelands 26.5 10.4
turnin Menethil's Gift #5463 | Eastern Plaguelands 26.5 10.4 | Menethil's Gift
do Collection of Goods #97179 | Eastern Plaguelands 26.5 10.4
turnin Collection of Goods #97179 | Hillsbrad Foothills 60.4 26.2 | Ott
do The Challenge | Searing Gorge 34.8 85.3
turnin Of Love and Family #5848 | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin The Challenge | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #84188 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #84188 | Eastern Plaguelands 26.5 10.4
turnin An Earnest Proposition #84158 | Orgrimmar 35.0 38.3 | Mokvar
turnin Just Compensation #97412 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #84188 | Orgrimmar 35.0 38.3 | Mokvar
accept An Earnest Proposition #84160 | Orgrimmar 35.0 38.3 | Mokvar
do An Earnest Proposition #84160 | Silithus 36.5 59.3
accept Anthion's Parting Words #84189 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #84189 | Eastern Plaguelands 26.5 10.4
turnin An Earnest Proposition #84160 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #84189 | Orgrimmar 35.0 38.3 | Mokvar
accept Anthion's Parting Words #84190 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #84190 | Eastern Plaguelands 26.5 10.4
turnin Anthion's Parting Words #84190 | Orgrimmar 35.0 38.3 | Mokvar
accept Anthion's Parting Words #84193 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #84193 | Eastern Plaguelands 26.5 10.4
turnin Anthion's Parting Words #84193 | Orgrimmar 35.0 38.3 | Mokvar
accept Anthion's Parting Words #97413 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #97413 | Eastern Plaguelands 26.5 10.4
turnin Anthion's Parting Words #97413 | Orgrimmar 35.0 38.3 | Mokvar
]==] },
{ name = "Scholomance quests 58-60 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Scholomance (Alliance): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Barov Family Fortune #5343 | Western Plaguelands 43.4 83.7 | Weldon Barov
accept Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
goto Western Plaguelands 69.7 73.2 | Scholomance entrance
do Doctor Theolen Krastinov, the Butcher | Western Plaguelands 69.7 73.2
turnin Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Krastinov's Bag of Horrors | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
do Krastinov's Bag of Horrors | Western Plaguelands 69.7 73.2
turnin Krastinov's Bag of Horrors | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
do Kirtonos the Herald | Western Plaguelands 69.7 73.2
turnin Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept The Human, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
do The Human, Ras Frostwhisper | Arathi Highlands 18.5 66.2
accept Plagued Hatchlings | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept Betina Bigglezink | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin Betina Bigglezink | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept Dawn's Gambit | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept Anthion's Parting Words #84184 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #84184 | Eastern Plaguelands 26.5 10.4
turnin The Human, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept The Dying, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
do Dawn's Gambit | Western Plaguelands 69.7 73.2
do Plagued Hatchlings | Western Plaguelands 69.7 73.2
do Barov Family Fortune #5343 | Western Plaguelands 69.7 73.2
turnin Barov Family Fortune #5343 | Western Plaguelands 43.4 83.7 | Weldon Barov
turnin Anthion's Parting Words #84184 | Ironforge 43.6 52.6 | Deliana
accept An Earnest Proposition #84150 | Ironforge 43.6 52.6 | Deliana
accept Saving the Best for Last #84195 | Ironforge 43.6 52.6 | Deliana
accept The Darkreaver Menace #97169 | Ironforge 47.1 13.8 | Eldrun Stormbreaker
turnin The Dying, Ras Frostwhisper | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin Dawn's Gambit | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Plagued Hatchlings | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept Menethil's Gift #5463 | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept Anthion's Parting Words #84186 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
turnin Menethil's Gift #5463 | Eastern Plaguelands 26.5 10.4 | Menethil's Gift
accept Menethil's Gift #5464 | Eastern Plaguelands 26.5 10.4 | Menethil's Gift
turnin Menethil's Gift #5464 | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept Soulbound Keepsake | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
do Anthion's Parting Words #84186 | Eastern Plaguelands 41.4 17.7
do Saving the Best for Last #84195 | Searing Gorge 34.8 85.3
turnin Soulbound Keepsake | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept The Lich, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
do The Lich, Ras Frostwhisper | Western Plaguelands 69.7 73.2
do The Darkreaver Menace #97169 | Western Plaguelands 69.7 73.2
turnin The Lich, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
do An Earnest Proposition #84150 | Western Plaguelands 69.7 73.2
accept Lord Banehollow | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
accept Judgment and Redemption | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
turnin Anthion's Parting Words #84186 | Ironforge 43.6 52.6 | Deliana
turnin Saving the Best for Last #84195 | Ironforge 43.6 52.6 | Deliana
turnin An Earnest Proposition #84150 | Ironforge 43.6 52.6 | Deliana
accept An Earnest Proposition #84152 | Ironforge 43.6 52.6 | Deliana
accept Saving the Best for Last #84196 | Ironforge 43.6 52.6 | Deliana
turnin The Darkreaver Menace #97169 | Ironforge 47.1 13.8 | Eldrun Stormbreaker
do Judgment and Redemption | Western Plaguelands 69.7 73.2
turnin Judgment and Redemption | Western Plaguelands 69.7 73.2 | Darkreaver's Fallen Charger
do An Earnest Proposition #84152 | Western Plaguelands 69.7 73.2
turnin Lord Banehollow | Felwood 35.9 44.4 | Lord Banehollow
accept Ulathek the Traitor | Felwood 35.9 44.4 | Lord Banehollow
do Ulathek the Traitor | Felwood 40.8 48.4
turnin Ulathek the Traitor | Felwood 35.9 44.4 | Lord Banehollow
accept Xorothian Stardust | Felwood 35.9 44.4 | Lord Banehollow
do Xorothian Stardust | Felwood 36.2 44.5
turnin Xorothian Stardust | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
accept Imp Delivery | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
do Saving the Best for Last #84196 | Burning Steppes 29.4 38.3
do Imp Delivery | Western Plaguelands 69.7 73.2
turnin Imp Delivery | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
turnin An Earnest Proposition #84152 | Ironforge 43.6 52.6 | Deliana
turnin Saving the Best for Last #84196 | Ironforge 43.6 52.6 | Deliana
accept Saving the Best for Last #84197 | Ironforge 43.6 52.6 | Deliana
do Saving the Best for Last #84197 | Western Plaguelands 69.7 73.2
turnin Saving the Best for Last #84197 | Ironforge 43.6 52.6 | Deliana
accept Saving the Best for Last #84198 | Ironforge 43.6 52.6 | Deliana
do Saving the Best for Last #84198 | Western Plaguelands 69.7 73.2
turnin Saving the Best for Last #84198 | Ironforge 43.6 52.6 | Deliana
accept Saving the Best for Last #84199 | Ironforge 43.6 52.6 | Deliana
do Saving the Best for Last #84199 | Western Plaguelands 69.7 73.2
turnin Saving the Best for Last #84199 | Ironforge 43.6 52.6 | Deliana
accept Saving the Best for Last #84200 | Ironforge 43.6 52.6 | Deliana
do Saving the Best for Last #84200 | Western Plaguelands 69.7 73.2
turnin Saving the Best for Last #84200 | Ironforge 43.6 52.6 | Deliana
accept Saving the Best for Last #84201 | Ironforge 43.6 52.6 | Deliana
do Saving the Best for Last #84201 | Western Plaguelands 69.7 73.2
turnin Saving the Best for Last #84201 | Ironforge 43.6 52.6 | Deliana
accept Saving the Best for Last #84202 | Ironforge 43.6 52.6 | Deliana
do Saving the Best for Last #84202 | Western Plaguelands 69.7 73.2
turnin Saving the Best for Last #84202 | Ironforge 43.6 52.6 | Deliana
accept Saving the Best for Last #97450 | Ironforge 43.6 52.6 | Deliana
do Saving the Best for Last #97450 | Western Plaguelands 69.7 73.2
turnin Saving the Best for Last #97450 | Ironforge 43.6 52.6 | Deliana
]==] },
{ name = "Scholomance quests 58-60 (Horde)", faction = "H", text = [==[
# Dungeon guide for Scholomance (Horde): the quests that lead there, its own quests, then hand them in.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Barov Family Fortune #5341 | Tirisfal Glades 83.1 71.6 | Alexi Barov
accept Plagued Hatchlings | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept Betina Bigglezink | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin Betina Bigglezink | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept Dawn's Gambit | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept Anthion's Parting Words #84191 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
goto Western Plaguelands 69.7 73.2 | Scholomance entrance
do Anthion's Parting Words #84191 | Eastern Plaguelands 26.5 10.4
accept Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
do Dawn's Gambit | Western Plaguelands 69.7 73.2
do Plagued Hatchlings | Western Plaguelands 69.7 73.2
do Barov Family Fortune #5341 | Western Plaguelands 69.7 73.2
do Doctor Theolen Krastinov, the Butcher | Western Plaguelands 69.7 73.2
turnin Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Krastinov's Bag of Horrors | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
do Krastinov's Bag of Horrors | Western Plaguelands 69.7 73.2
turnin Krastinov's Bag of Horrors | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
do Kirtonos the Herald | Western Plaguelands 69.7 73.2
turnin Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept The Human, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
do The Human, Ras Frostwhisper | Arathi Highlands 18.5 66.2
turnin Barov Family Fortune #5341 | Tirisfal Glades 83.1 71.6 | Alexi Barov
turnin The Human, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept The Dying, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
turnin Dawn's Gambit | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Plagued Hatchlings | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin The Dying, Ras Frostwhisper | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept Menethil's Gift #5463 | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin Menethil's Gift #5463 | Eastern Plaguelands 26.5 10.4 | Menethil's Gift
accept Menethil's Gift #5464 | Eastern Plaguelands 26.5 10.4 | Menethil's Gift
turnin Menethil's Gift #5464 | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept Soulbound Keepsake | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept Lord Banehollow | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
accept The Darkreaver Menace #8258 | Orgrimmar 38.7 35.9 | Sagorne Creststrider
turnin Anthion's Parting Words #84191 | Orgrimmar 35.0 38.3 | Mokvar
accept An Earnest Proposition #84159 | Orgrimmar 35.0 38.3 | Mokvar
accept Saving the Best for Last #84203 | Orgrimmar 35.0 38.3 | Mokvar
turnin Lord Banehollow | Felwood 35.9 44.4 | Lord Banehollow
accept Ulathek the Traitor | Felwood 35.9 44.4 | Lord Banehollow
do Ulathek the Traitor | Felwood 40.8 48.4
turnin Ulathek the Traitor | Felwood 35.9 44.4 | Lord Banehollow
accept Xorothian Stardust | Felwood 35.9 44.4 | Lord Banehollow
do Xorothian Stardust | Felwood 36.2 44.5
do An Earnest Proposition #84159 | Silithus 36.5 59.3
do The Darkreaver Menace #8258 | Western Plaguelands 69.7 73.2
do Saving the Best for Last #84203 | Western Plaguelands 69.7 73.2
accept Anthion's Parting Words #84194 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do Anthion's Parting Words #84194 | Eastern Plaguelands 26.5 10.4
turnin Xorothian Stardust | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
accept Imp Delivery | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
turnin Soulbound Keepsake | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept The Lich, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
do The Lich, Ras Frostwhisper | Western Plaguelands 69.7 73.2
turnin The Lich, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
do Imp Delivery | Western Plaguelands 69.7 73.2
turnin Imp Delivery | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
turnin The Darkreaver Menace #8258 | Orgrimmar 38.7 35.9 | Sagorne Creststrider
turnin An Earnest Proposition #84159 | Orgrimmar 35.0 38.3 | Mokvar
turnin Saving the Best for Last #84203 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #84194 | Orgrimmar 35.0 38.3 | Mokvar
accept An Earnest Proposition #97411 | Orgrimmar 35.0 38.3 | Mokvar
accept Saving the Best for Last #84204 | Orgrimmar 35.0 38.3 | Mokvar
do An Earnest Proposition #97411 | Silithus 36.5 59.3
do Saving the Best for Last #84204 | Western Plaguelands 69.7 73.2
turnin An Earnest Proposition #97411 | Orgrimmar 35.0 38.3 | Mokvar
turnin Saving the Best for Last #84204 | Orgrimmar 35.0 38.3 | Mokvar
accept Saving the Best for Last #84205 | Orgrimmar 35.0 38.3 | Mokvar
do Saving the Best for Last #84205 | Western Plaguelands 69.7 73.2
turnin Saving the Best for Last #84205 | Orgrimmar 35.0 38.3 | Mokvar
accept Saving the Best for Last #84206 | Orgrimmar 35.0 38.3 | Mokvar
do Saving the Best for Last #84206 | Western Plaguelands 69.7 73.2
turnin Saving the Best for Last #84206 | Orgrimmar 35.0 38.3 | Mokvar
accept Saving the Best for Last #84207 | Orgrimmar 35.0 38.3 | Mokvar
do Saving the Best for Last #84207 | Western Plaguelands 69.7 73.2
turnin Saving the Best for Last #84207 | Orgrimmar 35.0 38.3 | Mokvar
accept Saving the Best for Last #84208 | Orgrimmar 35.0 38.3 | Mokvar
do Saving the Best for Last #84208 | Western Plaguelands 69.7 73.2
turnin Saving the Best for Last #84208 | Orgrimmar 35.0 38.3 | Mokvar
accept Saving the Best for Last #84209 | Orgrimmar 35.0 38.3 | Mokvar
do Saving the Best for Last #84209 | Western Plaguelands 69.7 73.2
turnin Saving the Best for Last #84209 | Orgrimmar 35.0 38.3 | Mokvar
accept Saving the Best for Last #84210 | Orgrimmar 35.0 38.3 | Mokvar
do Saving the Best for Last #84210 | Western Plaguelands 69.7 73.2
turnin Saving the Best for Last #84210 | Orgrimmar 35.0 38.3 | Mokvar
accept Saving the Best for Last #97414 | Orgrimmar 35.0 38.3 | Mokvar
do Saving the Best for Last #97414 | Western Plaguelands 69.7 73.2
turnin Saving the Best for Last #97414 | Orgrimmar 35.0 38.3 | Mokvar
]==] },
}
