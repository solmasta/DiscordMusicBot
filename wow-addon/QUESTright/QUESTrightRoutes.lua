-- QUESTrightRoutes.lua: zone guides (pick up, do, turn in), built by tools/build_routes.py from
-- giver positions compiled from public community guides (wowforeveraddon.com, bindonforever.com).
-- Our own ordering; no guide's route is copied. Unverified: positions may be a little off.
QUESTRIGHT_ROUTES = {
{ name = "Zephras Isle 1-10 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Zephras Isle (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: community guides (wowforeveraddon.com, bindonforever.com). Unverified.
accept Coming of Age | Zephras Isle 42.8 23.3 | Ailee Farheart
turnin Coming of Age | Zephras Isle 42.1 23.5 | Rorian the Dayseeker
accept Harmony in Balance | Zephras Isle 42.1 23.5 | Rorian the Dayseeker
accept Infestation Investigation | Zephras Isle 43.4 24.7 | Elatrell Featherlight
do Harmony in Balance | Zephras Isle 44.6 25.4
do Infestation Investigation | Zephras Isle 46.0 25.6
accept The Ancient Hilt | Zephras Isle 58.2 24.0 | Ancient Hilt
turnin Infestation Investigation | Zephras Isle 43.4 24.8 | Elatrell Featherlight
turnin Harmony in Balance | Zephras Isle 42.1 23.5 ?
accept A Student of Nature | Zephras Isle 42.1 23.5 | Rorian the Dayseeker
accept A Student of the Arcane | Zephras Isle 42.1 23.5 | Rorian the Dayseeker
accept At Home in the Shadows | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept The Warrior's Path | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept The Way of the Hunter | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept Elemental Unrest | Zephras Isle 42.1 23.5 | Rorian the Dayseeker
accept Harvesting Windstones | Zephras Isle 43.3 24.0 | Dalia the Collector
accept Falling With Style | Zephras Isle 43.7 24.1 | Myriaal Mistwake
accept The Anchors of Zephras | Zephras Isle 43.8 24.1 | Halaan Hawk-Eye
accept The Cirrusfly Queen | Zephras Isle 43.4 24.8 | Elatrell Featherlight
accept Reading the Leylines | Zephras Isle 43.3 24.8 | Falorne Fallwind
do Harvesting Windstones | Zephras Isle 44.6 23.0
do The Anchors of Zephras | Zephras Isle 43.8 24.1
do Falling With Style | Zephras Isle 42.1 23.5
turnin Elemental Unrest | Zephras Isle 47.3 22.0 | Yala Windwatcher
accept Agitators | Zephras Isle 47.3 22.0 | Yala Windwatcher
do Agitators | Zephras Isle 46.7 20.4
do Reading the Leylines | Zephras Isle 46.4 18.2
do The Cirrusfly Queen | Zephras Isle 48.0 28.5
accept Al'Aketh Thugs | Zephras Isle 38.4 30.2 | Hanaa Nightwind
do Al'Aketh Thugs | Zephras Isle 36.0 33.5
accept Camping 101: Alchemy | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Blacksmithing | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Enchanting | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: First Aid | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Fishing | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Herbalism | Zephras Isle 41.7 44.8 | Raan Wildwind
turnin Al'Aketh Thugs | Zephras Isle 38.4 30.2 ?
turnin The Anchors of Zephras | Zephras Isle 43.8 24.1 ?
turnin Reading the Leylines | Zephras Isle 43.3 24.8 ?
turnin The Cirrusfly Queen | Zephras Isle 43.4 24.8 ?
turnin Falling With Style | Zephras Isle 42.1 23.5 | Rorian the Dayseeker
turnin Agitators | Zephras Isle 47.2 21.8 | Yala Windwatcher
accept Return to Rorian | Zephras Isle 47.2 21.8 | Yala Windwatcher
turnin Return to Rorian | Zephras Isle 42.1 23.5 | Rorian the Dayseeker
accept Camping 101: Leatherworking | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Mining | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Skinning | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Tailoring | Zephras Isle 41.7 44.8 | Raan Wildwind
do Camping 101: Alchemy | Zephras Isle 41.7 44.8 ?
turnin Camping 101: Alchemy | Zephras Isle 41.7 44.8 ?
do Camping 101: Blacksmithing | Zephras Isle 41.7 44.8 ?
turnin Camping 101: Blacksmithing | Zephras Isle 41.7 44.8 ?
do Camping 101: Enchanting | Zephras Isle 41.7 44.8 ?
turnin Camping 101: Enchanting | Zephras Isle 41.7 44.8 ?
do Camping 101: First Aid | Zephras Isle 41.7 44.8 ?
turnin Camping 101: First Aid | Zephras Isle 41.7 44.8 ?
accept The Great Outdoors | Zephras Isle 41.7 44.8 | Raan Wildwind
do The Great Outdoors | Zephras Isle 41.7 44.8
accept The High Order | Zephras Isle 45.0 46.4 | Rathiril Sunlance
accept Welcome to Shen'dar Village #93461 | Zephras Isle 45.6 45.5 | Constable Aonda
do The High Order | Zephras Isle 45.0 46.5
do Welcome to Shen'dar Village #93461 | Zephras Isle 45.0 46.5
turnin The High Order | Zephras Isle 45.0 46.3 | Rathiril Sunlance
turnin Welcome to Shen'dar Village #93461 | Zephras Isle 45.7 45.5 | Constable Aonda
accept A Magical Affront | Zephras Isle 45.0 46.3 | Rathiril Sunlance
accept Hippogryph Harassment | Zephras Isle 44.5 45.0 | Teeri Wellwind
accept Pilfered Windstones | Zephras Isle 44.5 45.0 | Teeri Wellwind
accept The Criminal Element | Zephras Isle 45.7 45.5 | Constable Aonda
accept Restocking the Larders | Zephras Isle 43.9 43.8 | Zerril Softbreeze
turnin The Great Outdoors | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Cooking | Zephras Isle 41.7 44.8 | Raan Wildwind
turnin Camping 101: Cooking | Zephras Isle 43.9 43.8 | Zerril Softbreeze
accept The Problem With Prideclaws | Zephras Isle 44.5 44.5 | Indari Sunseam
do A Magical Affront | Zephras Isle 39.9 47.2
turnin A Magical Affront | Zephras Isle 45.0 46.3 ?
accept WANTED: Vulgara the Insatiable | Zephras Isle 43.4 45.8 | Bounty notice
do WANTED: Vulgara the Insatiable | Zephras Isle 42.8 52.7
do Restocking the Larders | Zephras Isle 47.3 52.6
do The Problem With Prideclaws | Zephras Isle 47.1 52.7
turnin The Problem With Prideclaws | Zephras Isle 44.5 44.5 | Indari Sunseam
accept A Little Beauty | Zephras Isle 44.9 44.2 | Taleen Shimmerthread
turnin Restocking the Larders | Zephras Isle 43.9 43.8 | Zerril Softbreeze
do Pilfered Windstones | Zephras Isle 48.9 36.4
do The Criminal Element | Zephras Isle 50.7 34.2
turnin Harvesting Windstones | Zephras Isle 43.3 24.0 ?
accept Aetheen of the Gales | Zephras Isle 42.1 23.5 | Rorian the Dayseeker
turnin Aetheen of the Gales | Zephras Isle 42.7 23.6 | Aetheen of the Gales
accept Foul Matriarch | Zephras Isle 42.7 23.6 | Aetheen of the Gales
accept Aggressive Encroachment | Zephras Isle 42.4 25.1 | Valreaa Valewind
do Aggressive Encroachment | Zephras Isle 40.6 26.8
turnin Aggressive Encroachment | Zephras Isle 42.4 25.1 | Valreaa Valewind
do Foul Matriarch | Zephras Isle 35.5 25.5
turnin Foul Matriarch | Zephras Isle 42.8 23.6 | Aetheen of the Gales
accept The Next Step | Zephras Isle 42.8 23.6 | Aetheen of the Gales
accept The Adventurer | Zephras Isle 42.8 23.6 | Aetheen of the Gales
turnin The Criminal Element | Zephras Isle 45.7 45.5 | Constable Aonda
accept Infiltrating the Cult | Zephras Isle 45.7 45.5 | Constable Aonda
turnin Infiltrating the Cult | Zephras Isle 44.9 45.5 | Sania Silverstream
accept Falaath Village | Zephras Isle 44.9 45.5 | Sania Silverstream
do Hippogryph Harassment | Zephras Isle 36.7 54.6
do A Little Beauty | Zephras Isle 35.5 54.2
turnin Falaath Village | Zephras Isle 46.9 56.2 | Missionary Jasaan
accept Among the Faithful | Zephras Isle 46.9 56.2 | Missionary Jasaan
do Among the Faithful | Zephras Isle 48.9 53.9
turnin The Next Step | Zephras Isle 45.6 45.5 | Constable Aonda
turnin Pilfered Windstones | Zephras Isle 44.5 45.0 | Teeri Wellwind
turnin WANTED: Vulgara the Insatiable | Zephras Isle 45.2 45.2 | Danarii Bellowveil
turnin Hippogryph Harassment | Zephras Isle 44.5 45.0 | Teeri Wellwind
turnin Among the Faithful | Zephras Isle 45.7 45.5 | Constable Aonda
accept Havoc in the Highlands | Zephras Isle 45.7 45.5 | Constable Aonda
accept Stolen Supplies | Zephras Isle 45.2 45.2 | Danarii Bellowveil
accept The Western Watch | Zephras Isle 45.7 45.5 | Constable Aonda
turnin A Little Beauty | Zephras Isle 44.9 44.2 | Taleen Shimmerthread
do Havoc in the Highlands | Zephras Isle 50.4 56.9
do Stolen Supplies | Zephras Isle 49.7 56.9
do The Western Watch | Zephras Isle 42.3 62.0
turnin The Western Watch | Zephras Isle 42.3 62.0 | Peacekeeper Vaaniel
accept A Last Request | Zephras Isle 42.3 62.0 | Peacekeeper Vaaniel
do A Last Request | Zephras Isle 42.4 62.1
accept Crab Season | Zephras Isle 60.6 72.7 | Nyalah Brightfire
accept Blood Tithe | Zephras Isle 62.1 73.3 | Alvarion Windfield
do Blood Tithe | Zephras Isle 62.1 73.2
accept Eluvi'ana | Zephras Isle 66.0 74.3 | Ealaane Nimbuswalker
do Crab Season | Zephras Isle 53.6 59.2
turnin Crab Season | Zephras Isle 60.6 72.7 | Nyalah Brightfire
accept Fillion's Mission | Zephras Isle 66.2 79.9 | Fillion Flamebreeze
turnin Fillion's Mission | Zephras Isle 66.6 79.9 | Elaadrin Evengale
turnin Blood Tithe | Zephras Isle 46.7 81.9 | Aamelia Windfield
accept Flutterfly Dust | Zephras Isle 46.7 81.9 | Aamelia Windfield
accept Make Yourself Useful | Zephras Isle 46.7 81.9 | Aamelia Windfield
do Make Yourself Useful | Zephras Isle 46.3 78.0
turnin Make Yourself Useful | Zephras Isle 46.7 81.9 | Aamelia Windfield
accept Ornery Ornery Galestriders | Zephras Isle 46.7 81.9 | Aamelia Windfield
do Flutterfly Dust | Zephras Isle 50.4 78.1
do Ornery Ornery Galestriders | Zephras Isle 50.0 77.7
turnin Flutterfly Dust | Zephras Isle 46.7 81.9 | Aamelia Windfield
turnin Ornery Ornery Galestriders | Zephras Isle 46.7 81.9 | Aamelia Windfield
accept The Hills Have Eyes | Zephras Isle 46.7 81.9 | Aamelia Windfield
accept What Is My Purpose? | Zephras Isle 48.9 78.2 | Malfunctioning Cyclone Construct
turnin What Is My Purpose? | Zephras Isle 46.7 81.9 | Aamelia Windfield
do The Hills Have Eyes | Zephras Isle 43.5 75.0
turnin The Hills Have Eyes | Zephras Isle 46.7 81.9 | Aamelia Windfield
accept Standing Our Ground | Zephras Isle 46.7 81.9 | Aamelia Windfield
do Standing Our Ground | Zephras Isle 46.7 81.9
turnin Standing Our Ground | Zephras Isle 46.7 81.9 | Aamelia Windfield
accept Deliver the News | Zephras Isle 46.7 81.9 | Aamelia Windfield
turnin Deliver the News | Zephras Isle 46.7 81.9 ?
turnin Havoc in the Highlands | Zephras Isle 45.7 45.5 | Constable Aonda
turnin Stolen Supplies | Zephras Isle 45.2 45.2 | Danarii Bellowveil
turnin A Last Request | Zephras Isle 45.7 45.5 | Constable Aonda
accept Deliver the Signet | Zephras Isle 45.7 45.5 | Constable Aonda
accept To Valanaar #92701 | Zephras Isle 45.7 45.5 | Constable Aonda
turnin The Adventurer | Zephras Isle 41.7 44.8 | Raan Wildwind
do Camping 101: Fishing | Zephras Isle 41.7 44.8 ?
turnin Camping 101: Fishing | Zephras Isle 41.7 44.8 ?
do Camping 101: Herbalism | Zephras Isle 41.7 44.8 ?
turnin Camping 101: Herbalism | Zephras Isle 41.7 44.8 ?
do Camping 101: Leatherworking | Zephras Isle 41.7 44.8 ?
turnin Camping 101: Leatherworking | Zephras Isle 41.7 44.8 ?
do Camping 101: Mining | Zephras Isle 41.7 44.8 ?
turnin Camping 101: Mining | Zephras Isle 41.7 44.8 ?
do Camping 101: Skinning | Zephras Isle 41.7 44.8 ?
turnin Camping 101: Skinning | Zephras Isle 41.7 44.8 ?
do Camping 101: Tailoring | Zephras Isle 41.7 44.8 ?
turnin Camping 101: Tailoring | Zephras Isle 41.7 44.8 ?
accept Taming the Beast #94979 | Zephras Isle 59.6 72.6 | Elayaa Easewind
accept The Skybreaker Bulwark | Zephras Isle 59.9 72.9 | Seena Skybreaker
accept Training the Beast #94050 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
accept The Great Ursera Spirit | Zephras Isle 64.0 75.1 | Lotheluum Starbreeze
accept Speak with Belann | Zephras Isle 62.9 77.4 | Anathamaas Aetherwind
turnin Speak with Belann | Zephras Isle 62.9 77.4 | Belann Windwood
accept Boughs in the Wind | Zephras Isle 62.9 77.4 | Belann Windwood
do Taming the Beast #94979 | Zephras Isle 53.8 72.2
do Boughs in the Wind | Zephras Isle 48.6 67.8
do The Skybreaker Bulwark | Zephras Isle 56.6 50.4
turnin The Great Ursera Spirit | Zephras Isle 69.8 61.7 | Urs'endris
accept Strength and Mercy | Zephras Isle 69.8 61.7 | Urs'endris
do Strength and Mercy | Zephras Isle 54.3 65.8
turnin Taming the Beast #94979 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
turnin The Skybreaker Bulwark | Zephras Isle 59.9 72.9 | Seena Skybreaker
turnin Boughs in the Wind | Zephras Isle 62.9 77.4 ?
turnin Deliver the Signet | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
turnin To Valanaar #92701 | Zephras Isle 66.1 76.7 | Valennia Stormfist
accept Bugged | Zephras Isle 66.1 76.7 | Valennia Stormfist
accept The Supreme Magister | Zephras Isle 66.1 76.7 | Valennia Stormfist
do Bugged | Zephras Isle 62.2 75.1
turnin Bugged | Zephras Isle 66.1 76.7 | Valennia Stormfist
turnin The Supreme Magister | Zephras Isle 66.6 79.9 | Elaadrin Evengale
accept The Missing Scholar #92727 | Zephras Isle 66.3 79.8 | Dondallion Whisperwind
turnin Strength and Mercy | Zephras Isle 69.8 61.7 ?
do Eluvi'ana | Zephras Isle 66.0 74.3 ?
turnin Eluvi'ana | Zephras Isle 66.0 74.3 ?
do The Missing Scholar #92727 | Zephras Isle 66.3 79.8 ?
turnin The Missing Scholar #92727 | Zephras Isle 66.3 79.8 ?
accept The Missing Scholar #92849 | Zephras Isle 53.3 72.1 | Bloodstained Satchel
do The Missing Scholar #92849 | Zephras Isle 50.7 65.4
turnin The Missing Scholar #92849 | Zephras Isle 52.1 69.4 | Fillion Flamebreeze
do The Ancient Hilt | Zephras Isle 58.2 24.0 ?
turnin The Ancient Hilt | Zephras Isle 58.2 24.0 ?
do A Student of Nature | Zephras Isle 42.1 23.5 ?
turnin A Student of Nature | Zephras Isle 41.7 23.4 | Xyton Silverwind
do At Home in the Shadows | Zephras Isle 42.0 23.5 ?
turnin At Home in the Shadows | Zephras Isle 43.7 24.4 | Akeri Duskblade
do A Student of the Arcane | Zephras Isle 42.1 23.5 ?
turnin A Student of the Arcane | Zephras Isle 41.6 23.6 | Dorii Brightwhisper
do The Warrior's Path | Zephras Isle 42.0 23.5 ?
turnin The Warrior's Path | Zephras Isle 42.0 23.5 ?
do The Way of the Hunter | Zephras Isle 42.0 23.5 ?
turnin The Way of the Hunter | Zephras Isle 42.5 23.8 | Tai'ree Farsight
# Turned in outside Zephras Isle: on your way out of the zone.
turnin Training the Beast #94050 | Orgrimmar 66.0 18.5 | Ormak Grimshot
]==] },
{ name = "Zephras Isle 2-10 quests (Horde)", faction = "H", text = [==[
# Zone guide for Zephras Isle (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: community guides (wowforeveraddon.com, bindonforever.com). Unverified.
accept Coming of Age | Zephras Isle 42.8 23.3 | Ailee Farheart
turnin Coming of Age | Zephras Isle 42.1 23.5 | Rorian the Dayseeker
accept Harmony in Balance | Zephras Isle 42.1 23.5 | Rorian the Dayseeker
accept Infestation Investigation | Zephras Isle 43.4 24.7 | Elatrell Featherlight
do Harmony in Balance | Zephras Isle 44.6 25.4
do Infestation Investigation | Zephras Isle 46.0 25.6
accept The Ancient Hilt | Zephras Isle 58.2 24.0 | Ancient Hilt
turnin Infestation Investigation | Zephras Isle 43.4 24.8 | Elatrell Featherlight
turnin Harmony in Balance | Zephras Isle 42.1 23.5 ?
accept A Student of Nature | Zephras Isle 42.1 23.5 | Rorian the Dayseeker
accept At Home in the Shadows | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept Embracing the Elements | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept The Warrior's Path | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept The Way of the Hunter | Zephras Isle 42.0 23.5 | Rorian the Dayseeker
accept Elemental Unrest | Zephras Isle 42.1 23.5 | Rorian the Dayseeker
accept Harvesting Windstones | Zephras Isle 43.3 24.0 | Dalia the Collector
accept The Gift of Skysight | Zephras Isle 42.6 24.4 | Ventaari Brightwish
accept Falling With Style | Zephras Isle 43.7 24.1 | Myriaal Mistwake
accept The Anchors of Zephras | Zephras Isle 43.8 24.1 | Halaan Hawk-Eye
accept The Cirrusfly Queen | Zephras Isle 43.4 24.8 | Elatrell Featherlight
do Harvesting Windstones | Zephras Isle 44.6 23.0
do The Anchors of Zephras | Zephras Isle 43.8 24.1
do Falling With Style | Zephras Isle 42.1 23.5
turnin Elemental Unrest | Zephras Isle 47.3 22.0 | Yala Windwatcher
accept Agitators | Zephras Isle 47.3 22.0 | Yala Windwatcher
do Agitators | Zephras Isle 46.7 20.4
do The Gift of Skysight | Zephras Isle 48.4 20.4
do The Cirrusfly Queen | Zephras Isle 48.0 28.5
accept Al'Aketh Thugs | Zephras Isle 38.4 30.2 | Hanaa Nightwind
do Al'Aketh Thugs | Zephras Isle 36.0 33.5
accept Camping 101: Alchemy | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Blacksmithing | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Enchanting | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: First Aid | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Fishing | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Herbalism | Zephras Isle 41.7 44.8 | Raan Wildwind
turnin Al'Aketh Thugs | Zephras Isle 38.4 30.2 ?
turnin The Anchors of Zephras | Zephras Isle 43.8 24.1 ?
turnin Falling With Style | Zephras Isle 42.1 23.5 | Rorian the Dayseeker
turnin The Gift of Skysight | Zephras Isle 42.6 24.4 | Ventaari Brightwish
turnin The Cirrusfly Queen | Zephras Isle 43.4 24.8 ?
accept Call of Earth #92466 | Zephras Isle 42.8 23.6 | Windshaper Boro
do Call of Earth #92466 | Zephras Isle 46.6 19.6
turnin Agitators | Zephras Isle 47.2 21.8 | Yala Windwatcher
accept Return to Rorian | Zephras Isle 47.2 21.8 | Yala Windwatcher
turnin Call of Earth #92466 | Zephras Isle 42.8 23.6 | Windshaper Boro
turnin Return to Rorian | Zephras Isle 42.1 23.5 | Rorian the Dayseeker
accept Call of Earth #92468 | Zephras Isle 49.7 23.8 | Minor Manifestation of Earth
accept Camping 101: Engineering | Zephras Isle 54.0 38.9 | Strange Hermit
accept Camping 101: Leatherworking | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Mining | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Skinning | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Tailoring | Zephras Isle 41.7 44.8 | Raan Wildwind
turnin Call of Earth #92468 | Zephras Isle 42.8 23.6 | Windshaper Boro
do A Student of Nature | Zephras Isle 42.1 23.5 ?
turnin A Student of Nature | Zephras Isle 41.7 23.4 | Xyton Silverwind
do At Home in the Shadows | Zephras Isle 42.0 23.5 ?
accept Aetheen of the Gales | Zephras Isle 42.1 23.5 | Rorian the Dayseeker
turnin Aetheen of the Gales | Zephras Isle 42.7 23.6 | Aetheen of the Gales
accept Foul Matriarch | Zephras Isle 42.7 23.6 | Aetheen of the Gales
accept Aggressive Encroachment | Zephras Isle 42.4 25.1 | Valreaa Valewind
do Aggressive Encroachment | Zephras Isle 40.6 26.8
turnin Aggressive Encroachment | Zephras Isle 42.4 25.1 | Valreaa Valewind
do Foul Matriarch | Zephras Isle 35.5 25.5
turnin At Home in the Shadows | Zephras Isle 43.7 24.4 | Akeri Duskblade
turnin Foul Matriarch | Zephras Isle 42.8 23.6 | Aetheen of the Gales
accept The Next Step | Zephras Isle 42.8 23.6 | Aetheen of the Gales
accept The Adventurer | Zephras Isle 42.8 23.6 | Aetheen of the Gales
accept The Windshapers | Zephras Isle 43.5 44.8 | Illaya Amberwind
do The Windshapers | Zephras Isle 43.5 44.8
turnin The Windshapers | Zephras Isle 43.5 44.8 | Illaya Amberwind
accept Meddlesome Mages | Zephras Isle 43.5 44.8 | Illaya Amberwind
turnin The Adventurer | Zephras Isle 41.7 44.8 | Raan Wildwind
accept The Great Outdoors | Zephras Isle 41.7 44.8 | Raan Wildwind
do The Great Outdoors | Zephras Isle 41.7 44.8
turnin The Great Outdoors | Zephras Isle 41.7 44.8 | Raan Wildwind
accept Camping 101: Cooking | Zephras Isle 41.7 44.8 | Raan Wildwind
turnin Camping 101: Cooking | Zephras Isle 43.9 43.8 | Zerril Softbreeze
turnin The Next Step | Zephras Isle 45.6 45.5 | Constable Aonda
accept Welcome to Shen'dar Village #92514 | Zephras Isle 45.6 45.5 | Constable Aonda
do Welcome to Shen'dar Village #92514 | Zephras Isle 43.5 44.8
turnin Welcome to Shen'dar Village #92514 | Zephras Isle 45.7 45.5 | Constable Aonda
accept Hippogryph Harassment | Zephras Isle 44.5 45.0 | Teeri Wellwind
accept Pilfered Windstones | Zephras Isle 44.5 45.0 | Teeri Wellwind
do Meddlesome Mages | Zephras Isle 45.8 39.3
do Pilfered Windstones | Zephras Isle 48.9 36.4
turnin Meddlesome Mages | Zephras Isle 43.5 44.8 ?
turnin Pilfered Windstones | Zephras Isle 44.5 45.0 | Teeri Wellwind
accept Restocking the Larders | Zephras Isle 43.9 43.8 | Zerril Softbreeze
accept The Problem With Prideclaws | Zephras Isle 44.5 44.5 | Indari Sunseam
do Restocking the Larders | Zephras Isle 47.3 52.6
do The Problem With Prideclaws | Zephras Isle 47.1 52.7
turnin Restocking the Larders | Zephras Isle 43.9 43.8 | Zerril Softbreeze
turnin The Problem With Prideclaws | Zephras Isle 44.5 44.5 | Indari Sunseam
accept A Little Beauty | Zephras Isle 44.9 44.2 | Taleen Shimmerthread
accept The Criminal Element | Zephras Isle 45.7 45.5 | Constable Aonda
do The Criminal Element | Zephras Isle 50.7 34.2
turnin The Criminal Element | Zephras Isle 45.7 45.5 | Constable Aonda
accept Infiltrating the Cult | Zephras Isle 45.7 45.5 | Constable Aonda
turnin Infiltrating the Cult | Zephras Isle 44.9 45.5 | Sania Silverstream
accept Falaath Village | Zephras Isle 44.9 45.5 | Sania Silverstream
turnin Falaath Village | Zephras Isle 46.9 56.2 | Missionary Jasaan
accept Among the Faithful | Zephras Isle 46.9 56.2 | Missionary Jasaan
do Among the Faithful | Zephras Isle 48.9 53.9
turnin Among the Faithful | Zephras Isle 45.7 45.5 | Constable Aonda
accept Havoc in the Highlands | Zephras Isle 45.7 45.5 | Constable Aonda
do Havoc in the Highlands | Zephras Isle 50.4 56.9
turnin Havoc in the Highlands | Zephras Isle 45.7 45.5 | Constable Aonda
accept Stolen Supplies | Zephras Isle 45.2 45.2 | Danarii Bellowveil
do Stolen Supplies | Zephras Isle 49.7 56.9
turnin Stolen Supplies | Zephras Isle 45.2 45.2 | Danarii Bellowveil
accept The Western Watch | Zephras Isle 45.7 45.5 | Constable Aonda
do Hippogryph Harassment | Zephras Isle 36.7 54.6
do A Little Beauty | Zephras Isle 35.5 54.2
do The Western Watch | Zephras Isle 42.3 62.0
turnin The Western Watch | Zephras Isle 42.3 62.0 | Peacekeeper Vaaniel
accept A Last Request | Zephras Isle 42.3 62.0 | Peacekeeper Vaaniel
do A Last Request | Zephras Isle 42.4 62.1
turnin Hippogryph Harassment | Zephras Isle 44.5 45.0 | Teeri Wellwind
turnin A Last Request | Zephras Isle 45.7 45.5 | Constable Aonda
accept To Valanaar #92579 | Zephras Isle 45.7 45.5 | Constable Aonda
accept Deliver the Signet | Zephras Isle 45.7 45.5 | Constable Aonda
turnin A Little Beauty | Zephras Isle 44.9 44.2 | Taleen Shimmerthread
accept WANTED: Vulgara the Insatiable | Zephras Isle 43.4 45.8 | Bounty notice
do WANTED: Vulgara the Insatiable | Zephras Isle 42.8 52.7
turnin WANTED: Vulgara the Insatiable | Zephras Isle 45.2 45.2 | Danarii Bellowveil
accept Crab Season | Zephras Isle 60.6 72.7 | Nyalah Brightfire
turnin To Valanaar #92579 | Zephras Isle 66.1 76.7 | Valennia Stormfist
turnin Deliver the Signet | Zephras Isle 66.2 76.5 | Talaanis Shadowsong
accept Bugged | Zephras Isle 66.1 76.7 | Valennia Stormfist
accept The Grand Skyseer | Zephras Isle 66.1 76.7 | Valennia Stormfist
do Bugged | Zephras Isle 62.2 75.1
turnin Bugged | Zephras Isle 66.1 76.7 | Valennia Stormfist
accept Eluvi'ana | Zephras Isle 66.0 74.3 | Ealaane Nimbuswalker
turnin The Grand Skyseer | Zephras Isle 59.1 79.8 | Ayessa Dawnsinger
accept A Firm Response | Zephras Isle 59.1 79.8 | Ayessa Dawnsinger
do Crab Season | Zephras Isle 53.6 59.2
do A Firm Response | Zephras Isle 59.9 57.1
turnin Crab Season | Zephras Isle 60.6 72.7 | Nyalah Brightfire
accept Blood Tithe | Zephras Isle 62.1 73.3 | Alvarion Windfield
do Blood Tithe | Zephras Isle 62.1 73.2
turnin A Firm Response | Zephras Isle 59.1 79.8 | Ayessa Dawnsinger
accept The Broken Construct #93735 | Zephras Isle 59.1 79.8 | Ayessa Dawnsinger
turnin The Broken Construct #93735 | Zephras Isle 59.1 73.0 | Riaani Nightwind
accept The Broken Construct #93737 | Zephras Isle 59.1 73.0 | Riaani Nightwind
do The Broken Construct #93737 | Zephras Isle 59.1 73.0
turnin The Broken Construct #93737 | Zephras Isle 59.1 73.0 | Riaani Nightwind
accept Unwelcome Spirits | Zephras Isle 58.1 78.3 | Endaria Mistgaze
turnin Blood Tithe | Zephras Isle 46.7 81.9 | Aamelia Windfield
accept Flutterfly Dust | Zephras Isle 46.7 81.9 | Aamelia Windfield
do Flutterfly Dust | Zephras Isle 50.4 78.1
turnin Flutterfly Dust | Zephras Isle 46.7 81.9 | Aamelia Windfield
accept Make Yourself Useful | Zephras Isle 46.7 81.9 | Aamelia Windfield
do Make Yourself Useful | Zephras Isle 46.3 78.0
turnin Make Yourself Useful | Zephras Isle 46.7 81.9 | Aamelia Windfield
accept Ornery Ornery Galestriders | Zephras Isle 46.7 81.9 | Aamelia Windfield
do Ornery Ornery Galestriders | Zephras Isle 50.0 77.7
turnin Ornery Ornery Galestriders | Zephras Isle 46.7 81.9 | Aamelia Windfield
accept The Hills Have Eyes | Zephras Isle 46.7 81.9 | Aamelia Windfield
do The Hills Have Eyes | Zephras Isle 43.5 75.0
turnin The Hills Have Eyes | Zephras Isle 46.7 81.9 | Aamelia Windfield
accept Standing Our Ground | Zephras Isle 46.7 81.9 | Aamelia Windfield
do Standing Our Ground | Zephras Isle 46.7 81.9
turnin Standing Our Ground | Zephras Isle 46.7 81.9 | Aamelia Windfield
accept Deliver the News | Zephras Isle 46.7 81.9 | Aamelia Windfield
turnin Deliver the News | Zephras Isle 46.7 81.9 ?
accept What Is My Purpose? | Zephras Isle 48.9 78.2 | Malfunctioning Cyclone Construct
turnin What Is My Purpose? | Zephras Isle 46.7 81.9 | Aamelia Windfield
accept Call of Fire #97257 | Zephras Isle 51.2 86.2 | Olariaan Swiftburn
do Call of Fire #97257 | Zephras Isle 51.3 85.9
do Eluvi'ana | Zephras Isle 66.0 74.3 ?
turnin Eluvi'ana | Zephras Isle 66.0 74.3 ?
accept The Great Ursera Spirit | Zephras Isle 64.0 75.1 | Lotheluum Starbreeze
turnin The Great Ursera Spirit | Zephras Isle 69.8 61.7 | Urs'endris
accept Strength and Mercy | Zephras Isle 69.8 61.7 | Urs'endris
do Strength and Mercy | Zephras Isle 54.3 65.8
turnin Strength and Mercy | Zephras Isle 69.8 61.7 ?
accept Taming the Beast #94979 | Zephras Isle 59.6 72.6 | Elayaa Easewind
do Taming the Beast #94979 | Zephras Isle 53.8 72.2
turnin Taming the Beast #94979 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
accept The Skybreaker Bulwark | Zephras Isle 59.9 72.9 | Seena Skybreaker
do The Skybreaker Bulwark | Zephras Isle 56.6 50.4
do Unwelcome Spirits | Zephras Isle 57.7 30.8
do The Ancient Hilt | Zephras Isle 58.2 24.0 ?
turnin The Ancient Hilt | Zephras Isle 58.2 24.0 ?
do Camping 101: Engineering | Zephras Isle 54.0 38.9 ?
turnin Camping 101: Engineering | Zephras Isle 54.0 38.9 ?
turnin The Skybreaker Bulwark | Zephras Isle 59.9 72.9 | Seena Skybreaker
accept Training the Beast #94050 | Zephras Isle 59.6 72.6 | Quel'ana Quickgale
do Camping 101: Alchemy | Zephras Isle 41.7 44.8 ?
turnin Camping 101: Alchemy | Zephras Isle 41.7 44.8 ?
do Camping 101: Blacksmithing | Zephras Isle 41.7 44.8 ?
turnin Camping 101: Blacksmithing | Zephras Isle 41.7 44.8 ?
do Camping 101: Enchanting | Zephras Isle 41.7 44.8 ?
turnin Camping 101: Enchanting | Zephras Isle 41.7 44.8 ?
do Camping 101: First Aid | Zephras Isle 41.7 44.8 ?
turnin Camping 101: First Aid | Zephras Isle 41.7 44.8 ?
do Camping 101: Fishing | Zephras Isle 41.7 44.8 ?
turnin Camping 101: Fishing | Zephras Isle 41.7 44.8 ?
do Camping 101: Herbalism | Zephras Isle 41.7 44.8 ?
turnin Camping 101: Herbalism | Zephras Isle 41.7 44.8 ?
do Camping 101: Leatherworking | Zephras Isle 41.7 44.8 ?
turnin Camping 101: Leatherworking | Zephras Isle 41.7 44.8 ?
do Camping 101: Mining | Zephras Isle 41.7 44.8 ?
turnin Camping 101: Mining | Zephras Isle 41.7 44.8 ?
do Camping 101: Skinning | Zephras Isle 41.7 44.8 ?
turnin Camping 101: Skinning | Zephras Isle 41.7 44.8 ?
do Camping 101: Tailoring | Zephras Isle 41.7 44.8 ?
turnin Camping 101: Tailoring | Zephras Isle 41.7 44.8 ?
turnin Harvesting Windstones | Zephras Isle 43.3 24.0 ?
do Embracing the Elements | Zephras Isle 42.0 23.5 ?
turnin Embracing the Elements | Zephras Isle 42.8 23.6 | Windshaper Boro
do The Warrior's Path | Zephras Isle 42.0 23.5 ?
turnin The Warrior's Path | Zephras Isle 42.0 23.5 ?
do The Way of the Hunter | Zephras Isle 42.0 23.5 ?
turnin The Way of the Hunter | Zephras Isle 42.5 23.8 | Tai'ree Farsight
turnin Unwelcome Spirits | Zephras Isle 58.1 78.3 | Endaria Mistgaze
accept Call of Fire #97243 | Zephras Isle 58.3 78.5 | Sessaria Skystride
turnin Call of Fire #97243 | Zephras Isle 51.2 86.2 | Olariaan Swiftburn
# Turned in outside Zephras Isle: on your way out of the zone.
turnin Call of Fire #97257 | The Barrens 56.0 19.9 | Kranal Fiss
turnin Training the Beast #94050 | Orgrimmar 66.0 18.5 | Ormak Grimshot
]==] },
{ name = "Riverglades 37-45 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Riverglades (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: community guides (wowforeveraddon.com, bindonforever.com). Unverified.
accept Eyes for the Watchman | Riverglades 43.4 82.4 | Eleanor Holmsby
accept Hats Off | Riverglades 43.3 82.7 | Robbie Holmsby
do Hats Off | Riverglades 49.3 78.7
accept Freshwater Fiends | Riverglades 54.9 73.0 | Benjy Wheeler
do Freshwater Fiends | Riverglades 50.2 78.3
accept If a Tree Falls, and No One Hears... | Riverglades 46.1 71.0 | Curly
accept Gnoll Infestation #94678 | Riverglades 39.6 74.7 | Cedric Dalton
accept Snargl's Snout #94679 | Riverglades 39.6 74.7 | Cedric Dalton
accept Stolen Saws | Riverglades 41.2 62.9 | Halligan Turner
accept Unsavory Plant Food | Riverglades 41.2 62.9 | Halligan Turner
do Unsavory Plant Food | Riverglades 49.5 69.3
accept A Fur Trade | Riverglades 59.5 64.0 | Watcher Cornelius
accept Hunting the Hunters | Riverglades 59.5 64.0 | Watcher Cornelius
accept A Feast for Buzzards #95983 | Riverglades 61.6 58.8 | Picked Carcass
do A Fur Trade | Riverglades 59.2 53.6
do Hunting the Hunters | Riverglades 62.7 51.2
accept Gaseous Gold | Riverglades 68.2 48.6 | Sleebo Fizzlespout
accept Frazzlespark's Crate #95059 | Riverglades 77.1 52.9 | Friz Frazzlespark
accept Not My Circus | Riverglades 76.0 52.6 | Jasper Geartoggle
accept A Taste of the Sea | Riverglades 79.0 54.2 | Fimbo Greasemitz
accept WANTED: Trapclaw | Riverglades 78.5 53.9 | WANTED!
accept Saltwater Savages | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
do WANTED: Trapclaw | Riverglades 84.4 51.2
turnin WANTED: Trapclaw | Riverglades 79.0 54.2 | Fimbo Greasemitz
do A Taste of the Sea | Riverglades 72.9 68.0
do Saltwater Savages | Riverglades 73.3 67.2
turnin Frazzlespark's Crate #95059 | Riverglades 66.7 81.0 | Demar Brant
accept Stuff 'Em and Stick 'Em | Riverglades 66.2 79.6 | Ember Bladewhisper
accept My Kingdom for a Horse | Riverglades 66.7 81.0 | Demar Brant
accept Saving Sunnyglade | Riverglades 66.7 81.0 | Demar Brant
accept Curious Trinkets | Riverglades 66.8 81.1 | Ashe Amberhall
do Stuff 'Em and Stick 'Em | Riverglades 54.7 75.9
turnin Freshwater Fiends | Riverglades 54.9 73.0 | Benjy Wheeler
turnin My Kingdom for a Horse | Riverglades 54.9 73.0 | Benjy Wheeler
accept Foal Play | Riverglades 54.9 73.0 | Benjy Wheeler
do Foal Play | Riverglades 54.5 78.1
turnin Foal Play | Riverglades 54.9 73.0 | Benjy Wheeler
accept Coyote Huntin' | Riverglades 54.9 73.0 | Benjy Wheeler
accept Wheeler's Fleeing Steeds | Riverglades 54.9 73.0 | Benjy Wheeler
turnin Wheeler's Fleeing Steeds | Riverglades 53.7 66.3 | Lost Horse
accept Rescue Roundup | Riverglades 53.7 66.3 | Lost Horse
turnin A Feast for Buzzards #95983 | Riverglades 59.5 64.0 | Watcher Cornelius
turnin A Fur Trade | Riverglades 59.5 64.0 | Watcher Cornelius
turnin Hunting the Hunters | Riverglades 59.5 64.0 | Watcher Cornelius
accept A Few Furs for Friz | Riverglades 59.5 64.0 | Watcher Cornelius
accept Preventative Measures | Riverglades 59.5 64.0 | Watcher Cornelius
accept Rog'mar Supplies | Riverglades 59.5 64.0 | Watcher Cornelius
do Gaseous Gold | Riverglades 61.8 58.3
turnin Gaseous Gold | Riverglades 68.2 48.6 | Sleebo Fizzlespout
accept Rock 'em and Sock 'em | Riverglades 68.2 48.6 | Sleebo Fizzlespout
do Rock 'em and Sock 'em | Riverglades 68.2 48.7
turnin Rock 'em and Sock 'em | Riverglades 68.2 48.6 | Sleebo Fizzlespout
turnin A Few Furs for Friz | Riverglades 77.1 52.9 | Friz Frazzlespark
accept Smuggler's Paradise | Riverglades 77.1 52.9 | Friz Frazzlespark
turnin A Taste of the Sea | Riverglades 79.0 54.2 | Fimbo Greasemitz
accept Unfriendly Competition | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
accept Terrors From the Deep | Riverglades 72.4 61.9 | Painted Hide
turnin Terrors From the Deep | Riverglades 80.0 52.5 | Argo Brinewhistle
accept It Takes Guts | Riverglades 80.0 52.5 | Argo Brinewhistle
do Smuggler's Paradise | Riverglades 86.4 37.4
do Unfriendly Competition | Riverglades 86.3 37.5
turnin Saltwater Savages | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
turnin Unfriendly Competition | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
accept A Blast Ye Scurvy Dogs! | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
accept Unchecked Expansion | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
turnin Smuggler's Paradise | Riverglades 77.1 52.9 | Friz Frazzlespark
accept Smuggler's Special | Riverglades 77.1 52.9 | Friz Frazzlespark
do It Takes Guts | Riverglades 65.2 59.6
turnin It Takes Guts | Riverglades 80.0 52.5 | Argo Brinewhistle
accept The Monster Surfaces | Riverglades 80.0 52.5 | Argo Brinewhistle
turnin Smuggler's Special | Riverglades 91.3 39.7 | Captain Bentcoin
accept Smuggler's Bargain | Riverglades 91.2 39.8 | Captain Haynes
do A Blast Ye Scurvy Dogs! | Riverglades 78.8 34.3
do Unchecked Expansion | Riverglades 78.7 33.9
turnin A Blast Ye Scurvy Dogs! | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
turnin Unchecked Expansion | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
accept See Ya, Scallywags! | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
accept Admiral Lamora | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
turnin Not My Circus | Riverglades 76.0 52.6 | Jasper Geartoggle
turnin Smuggler's Bargain | Riverglades 77.1 52.9 | Friz Frazzlespark
accept I Know a Guy | Riverglades 77.1 52.9 | Friz Frazzlespark
turnin I Know a Guy | Riverglades 77.1 52.9 ?
accept Shipping and Handling #95296 | Riverglades 77.1 52.9 | Friz Frazzlespark
turnin Shipping and Handling #95296 | Riverglades 77.1 52.9 ?
accept From Port to Port | Riverglades 77.1 52.9 | Friz Frazzlespark
turnin From Port to Port | Riverglades 77.1 52.9 ?
do The Monster Surfaces | Riverglades 74.4 72.6
turnin Stuff 'Em and Stick 'Em | Riverglades 66.2 79.6 | Ember Bladewhisper
accept The Sharpest of Blades | Riverglades 66.2 79.6 | Ember Bladewhisper
accept WANTED: Ghostmaw #95991 | Riverglades 65.6 80.8 | WANTED!
accept Eye of Mugg | Riverglades 66.7 81.0 | Demar Brant
do Coyote Huntin' | Riverglades 54.8 85.2
turnin Hats Off | Riverglades 43.3 82.7 | Robbie Holmsby
turnin Eyes for the Watchman | Riverglades 36.4 75.8 | Watcher Fredericks
accept Clear 'em Out | Riverglades 30.2 69.1 | Gelinda Coppergleam
accept Proof of Profit | Riverglades 30.2 69.1 | Gelinda Coppergleam
do Clear 'em Out | Riverglades 30.1 72.9
do Proof of Profit | Riverglades 30.1 73.3
turnin Clear 'em Out | Riverglades 30.2 69.1 | Gelinda Coppergleam
turnin Proof of Profit | Riverglades 30.2 69.1 | Gelinda Coppergleam
accept The Lost Scout | Riverglades 23.7 67.8 | Scout Bolain
do Stolen Saws | Riverglades 19.8 68.5
do Snargl's Snout #94679 | Riverglades 16.0 73.2
do Gnoll Infestation #94678 | Riverglades 30.6 61.1
turnin Unsavory Plant Food | Riverglades 41.2 62.9 | Halligan Turner
turnin Stolen Saws | Riverglades 41.2 62.9 | Halligan Turner
accept From Seed to Sprout | Riverglades 41.2 62.9 | Halligan Turner
do From Seed to Sprout | Riverglades 38.4 62.8
turnin From Seed to Sprout | Riverglades 41.2 62.9 | Halligan Turner
turnin If a Tree Falls, and No One Hears... | Riverglades 41.4 64.5 | Hurley
accept Helping Hands | Riverglades 41.4 64.5 | Hurley
do Helping Hands | Riverglades 46.1 71.0
accept Song of the Strider #95984 | Riverglades 59.5 64.0 | Watcher Cornelius
accept In Need of Relief | Riverglades 59.5 64.0 | Watcher Cornelius
turnin Rescue Roundup | Riverglades 54.9 73.0 | Benjy Wheeler
turnin Coyote Huntin' | Riverglades 54.9 73.0 | Benjy Wheeler
accept Foreman's Plight | Riverglades 63.4 80.6 | Bertrand Ironbrow
accept Love Thy Neighbor | Riverglades 64.6 82.9 | Cassandra Wheeler
accept Key Ingredients | Riverglades 64.5 82.0 | Alphonse Dumas
turnin The Lost Scout | Riverglades 39.6 74.7 | Cedric Dalton
turnin Snargl's Snout #94679 | Riverglades 39.6 74.7 | Cedric Dalton
turnin Gnoll Infestation #94678 | Riverglades 39.6 74.7 | Cedric Dalton
accept Southern Watch Gnoll Report | Riverglades 39.6 74.7 | Cedric Dalton
do Foreman's Plight | Riverglades 51.1 57.2
accept Abominable Magics | Riverglades 47.7 47.3 | Apprentice Claire
accept Indiscriminate Purge | Riverglades 47.7 47.3 | Apprentice Claire
do Saving Sunnyglade | Riverglades 48.4 47.9
do Curious Trinkets | Riverglades 47.5 47.9
do Abominable Magics | Riverglades 47.9 49.8
do Indiscriminate Purge | Riverglades 48.0 49.9
turnin Abominable Magics | Riverglades 47.7 47.3 | Apprentice Claire
turnin Indiscriminate Purge | Riverglades 47.7 47.3 | Apprentice Claire
accept Cut Off the Heads | Riverglades 47.7 47.3 | Apprentice Claire
do Cut Off the Heads | Riverglades 44.9 51.2
turnin Cut Off the Heads | Riverglades 47.7 47.3 | Apprentice Claire
accept An Unsettling Discovery | Riverglades 47.7 47.3 | Apprentice Claire
accept Biting the Hand #94961 | Riverglades 41.6 47.6 | Fuzzle
do Biting the Hand #94961 | Riverglades 47.7 47.7
turnin Biting the Hand #94961 | Riverglades 41.6 47.6 | Fuzzle
accept Lingering Essence | Riverglades 30.7 49.1 | Sergeant Riftan
turnin Helping Hands | Riverglades 41.2 62.9 | Halligan Turner
turnin Love Thy Neighbor | Riverglades 41.2 62.9 | Halligan Turner
accept Twilight Mementos | Riverglades 30.7 49.1 | Sergeant Riftan
accept What We Lost | Riverglades 52.8 42.4 | Farmer Elbrim
do WANTED: Ghostmaw #95991 | Riverglades 59.9 41.3
do Preventative Measures | Riverglades 59.7 37.3
do Rog'mar Supplies | Riverglades 60.2 36.7
do Song of the Strider #95984 | Riverglades 65.4 50.3
turnin Preventative Measures | Riverglades 59.5 64.0 | Watcher Cornelius
turnin Rog'mar Supplies | Riverglades 59.5 64.0 | Watcher Cornelius
turnin Song of the Strider #95984 | Riverglades 59.5 64.0 | Watcher Cornelius
accept The Rog'mar Situation | Riverglades 59.5 64.0 | Watcher Cornelius
accept King of the Wild Plains #95986 | Riverglades 59.5 64.0 | Watcher Cornelius
do King of the Wild Plains #95986 | Riverglades 59.4 53.9
turnin King of the Wild Plains #95986 | Riverglades 59.5 64.0 | Watcher Cornelius
turnin The Sharpest of Blades | Riverglades 66.2 79.6 | Ember Bladewhisper
turnin Southern Watch Gnoll Report | Riverglades 66.7 81.0 | Demar Brant
turnin Saving Sunnyglade | Riverglades 66.7 81.0 | Demar Brant
turnin Curious Trinkets | Riverglades 66.8 81.1 | Ashe Amberhall
turnin An Unsettling Discovery | Riverglades 66.8 81.1 | Ashe Amberhall
turnin The Rog'mar Situation | Riverglades 66.7 81.0 | Demar Brant
accept Out in the Field | Riverglades 66.7 81.0 | Demar Brant
accept Scraps of Knowledge | Riverglades 66.8 81.1 | Ashe Amberhall
accept Curios of Curiosity | Riverglades 66.8 81.1 | Ashe Amberhall
accept WANTED: Blademaster Kaijo | Riverglades 65.9 81.1 | Wanted
accept A Small Favor | Riverglades 66.8 81.1 | Ashe Amberhall
accept Tome of Twilight | Riverglades 66.8 81.1 | Ashe Amberhall
accept Saving Marshal Ryan | Riverglades 66.7 81.0 | Demar Brant
accept Wound Dressings | Riverglades 65.5 79.0 | Brother Lowley
turnin Foreman's Plight | Riverglades 63.4 80.6 | Bertrand Ironbrow
accept High Stakes | Riverglades 63.4 80.6 | Bertrand Ironbrow
turnin WANTED: Ghostmaw #95991 | Riverglades 63.5 85.1 | Wheatley
accept Bats in the Belfry | Riverglades 61.8 83.1 | Sister Rowland
do Bats in the Belfry | Riverglades 61.0 85.0
turnin Bats in the Belfry | Riverglades 61.8 83.1 | Sister Rowland
accept Keeping the Light On | Riverglades 61.8 83.1 | Sister Rowland
turnin Keeping the Light On | Riverglades 61.8 83.1 | Sister Rowland
accept In Memoriam | Riverglades 61.8 83.1 | Sister Rowland
do In Memoriam | Riverglades 61.9 83.7
turnin In Memoriam | Riverglades 61.8 83.1 | Sister Rowland
accept Apple of My Eye | Riverglades 63.8 82.2 | Tessa Dawnbright
do Apple of My Eye | Riverglades 62.9 83.5
turnin Apple of My Eye | Riverglades 63.8 82.2 | Tessa Dawnbright
accept Fit for a Princess | Riverglades 63.8 82.2 | Tessa Dawnbright
do Fit for a Princess | Riverglades 52.7 84.1
turnin Fit for a Princess | Riverglades 63.8 82.2 | Tessa Dawnbright
accept Stepped Out | Riverglades 63.8 82.2 | Tessa Dawnbright
do Scraps of Knowledge | Riverglades 46.6 49.2
do High Stakes | Riverglades 39.2 61.8
do A Small Favor | Riverglades 26.6 47.8
do Saving Marshal Ryan | Riverglades 26.1 40.8
turnin Saving Marshal Ryan | Riverglades 26.1 40.8 | Marshal Ryan
accept Dying Wish | Riverglades 26.1 40.8 | Marshal Ryan
do WANTED: Blademaster Kaijo | Riverglades 58.5 38.8
turnin Stepped Out | Riverglades 78.8 54.2 | Gray Dawnbright
accept Goes Down Smooth | Riverglades 78.8 54.0 | Innkeeper Zizplink
do Goes Down Smooth | Riverglades 86.7 29.5
do Admiral Lamora | Riverglades 90.6 30.3
do See Ya, Scallywags! | Riverglades 88.3 25.8
turnin In Need of Relief | Riverglades 68.5 12.8 | Dunston Willis
accept An Ogre's Captive | Riverglades 68.5 12.8 | Dunston Willis
do An Ogre's Captive | Riverglades 67.0 18.4
turnin An Ogre's Captive | Riverglades 68.5 12.8 | Dunston Willis
accept Dunston Checks Out | Riverglades 68.5 12.8 | Dunston Willis
do Dunston Checks Out | Riverglades 68.5 12.8 ?
turnin Goes Down Smooth | Riverglades 78.8 54.0 | Innkeeper Zizplink
turnin The Monster Surfaces | Riverglades 80.0 52.5 | Argo Brinewhistle
turnin Admiral Lamora | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
turnin See Ya, Scallywags! | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
accept Drink Up! | Riverglades 78.8 54.0 | Innkeeper Zizplink
turnin Drink Up! | Riverglades 78.8 54.2 | Gray Dawnbright
accept Her World | Riverglades 78.8 54.2 | Gray Dawnbright
do Her World | Riverglades 67.7 53.4
turnin Out in the Field | Riverglades 59.5 64.0 | Watcher Cornelius
turnin Dunston Checks Out | Riverglades 59.5 64.0 | Watcher Cornelius
turnin Dying Wish | Riverglades 66.7 81.0 | Demar Brant
accept Delivering Closure | Riverglades 66.7 81.0 | Demar Brant
turnin Scraps of Knowledge | Riverglades 66.8 81.1 | Ashe Amberhall
accept The Western Front | Riverglades 66.7 81.0 | Demar Brant
turnin Her World | Riverglades 63.8 82.2 | Tessa Dawnbright
turnin High Stakes | Riverglades 63.4 80.6 | Bertrand Ironbrow
do Key Ingredients | Riverglades 64.5 82.0 ?
turnin Key Ingredients | Riverglades 64.5 82.0 ?
do Eye of Mugg | Riverglades 66.7 81.0 ?
do Curios of Curiosity | Riverglades 66.8 81.1 ?
do Tome of Twilight | Riverglades 66.8 81.1 ?
do Wound Dressings | Riverglades 65.5 79.0 ?
turnin Wound Dressings | Riverglades 65.5 79.0 | Brother Lowley
accept Doctor's Orderly | Riverglades 65.5 79.0 | Brother Lowley
do Doctor's Orderly | Riverglades 65.4 79.2
turnin Doctor's Orderly | Riverglades 65.5 79.0 | Brother Lowley
accept Clerical Quarantine | Riverglades 65.5 79.0 | Brother Lowley
turnin Clerical Quarantine | Riverglades 61.8 83.1 | Sister Rowland
accept Something's in the Water | Riverglades 61.8 83.1 | Sister Rowland
do Something's in the Water | Riverglades 62.0 56.3
turnin Something's in the Water | Riverglades 61.8 83.1 | Sister Rowland
accept Upstream Contamination | Riverglades 61.8 83.1 | Sister Rowland
turnin Upstream Contamination | Riverglades 61.8 83.1 | Sister Rowland
turnin The Western Front | Riverglades 30.7 49.1 | Sergeant Riftan
accept A Miner Problem | Riverglades 30.7 49.1 | Sergeant Riftan
accept Carving a Path #94889 | Riverglades 30.7 49.1 | Sergeant Riftan
accept No Soldier Left Behind | Riverglades 30.7 49.1 | Sergeant Riftan
do Carving a Path #94889 | Riverglades 29.3 43.2
do No Soldier Left Behind | Riverglades 28.1 41.9
do A Miner Problem | Riverglades 26.8 34.6
turnin Carving a Path #94889 | Riverglades 30.7 49.1 | Sergeant Riftan
turnin No Soldier Left Behind | Riverglades 30.7 49.1 | Sergeant Riftan
turnin A Miner Problem | Riverglades 30.7 49.1 | Sergeant Riftan
accept Bring Me His Head #94890 | Riverglades 30.7 49.1 | Sergeant Riftan
do Bring Me His Head #94890 | Riverglades 25.9 44.2
turnin Bring Me His Head #94890 | Riverglades 30.7 49.1 | Sergeant Riftan
accept News to Farholde | Riverglades 30.7 49.1 | Sergeant Riftan
do Lingering Essence | Riverglades 30.7 49.1 ?
turnin Lingering Essence | Riverglades 30.7 49.1 ?
do Twilight Mementos | Riverglades 30.7 49.1 ?
turnin Twilight Mementos | Riverglades 30.7 49.1 ?
do What We Lost | Riverglades 52.8 42.4 ?
turnin What We Lost | Riverglades 52.8 42.4 | Farmer Elbrim
accept All That's Left | Riverglades 52.8 42.4 | Farmer Elbrim
do All That's Left | Riverglades 53.7 44.9
turnin All That's Left | Riverglades 52.8 42.4 | Farmer Elbrim
turnin Tome of Twilight | Riverglades 66.8 81.1 ?
turnin Curios of Curiosity | Riverglades 66.8 81.1 ?
turnin Eye of Mugg | Riverglades 66.7 81.0 ?
turnin Delivering Closure | Riverglades 66.7 81.0 ?
turnin A Small Favor | Riverglades 66.8 81.1 | Ashe Amberhall
turnin News to Farholde | Riverglades 66.8 81.1 | Ashe Amberhall
turnin WANTED: Blademaster Kaijo | Riverglades 66.2 79.6 | Ember Bladewhisper
accept The Twilight Threat | Riverglades 66.7 81.0 | Demar Brant
turnin The Twilight Threat | Riverglades 66.7 81.0 ?
]==] },
{ name = "Riverglades 36-45 quests (Horde)", faction = "H", text = [==[
# Zone guide for Riverglades (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: community guides (wowforeveraddon.com, bindonforever.com). Unverified.
accept A Message in Blood | Riverglades 59.4 45.6 | Krom'rosh
accept Food for the Taking | Riverglades 59.4 45.6 | Krom'rosh
accept Borrowed Blades | Riverglades 59.9 46.0 | Kreza Darkthorn
accept Fetch 'n' Fletch | Riverglades 58.1 45.3 | Tan'jani
accept Feathers for Fletching | Riverglades 60.5 47.9 | Neza Bloodsnout
accept Gaseous Gold | Riverglades 68.2 48.6 | Sleebo Fizzlespout
accept Frazzlespark's Crate #95062 | Riverglades 77.1 52.9 | Friz Frazzlespark
accept Not My Circus | Riverglades 76.0 52.6 | Jasper Geartoggle
accept A Taste of the Sea | Riverglades 79.0 54.2 | Fimbo Greasemitz
accept WANTED: Trapclaw | Riverglades 78.5 53.9 | WANTED!
accept Saltwater Savages | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
do WANTED: Trapclaw | Riverglades 84.4 51.2
do Feathers for Fletching | Riverglades 64.9 57.3
accept A Feast for Buzzards #96103 | Riverglades 61.6 58.8 | Picked Carcass
do Gaseous Gold | Riverglades 61.8 58.3
do A Taste of the Sea | Riverglades 72.9 68.0
do Saltwater Savages | Riverglades 73.3 67.2
turnin WANTED: Trapclaw | Riverglades 79.0 54.2 | Fimbo Greasemitz
turnin A Taste of the Sea | Riverglades 79.0 54.2 | Fimbo Greasemitz
accept Key Ingredients | Riverglades 59.9 46.0 | Kreza Darkthorn
turnin Feathers for Fletching | Riverglades 60.5 47.9 | Neza Bloodsnout
turnin A Feast for Buzzards #96103 | Riverglades 60.5 47.9 | Neza Bloodsnout
accept Song of the Strider #96104 | Riverglades 60.5 47.9 | Neza Bloodsnout
accept Poison Tips | Riverglades 60.5 47.9 | Neza Bloodsnout
do Song of the Strider #96104 | Riverglades 65.4 50.3
do Poison Tips | Riverglades 61.8 58.5
turnin Song of the Strider #96104 | Riverglades 60.5 47.9 | Neza Bloodsnout
turnin Poison Tips | Riverglades 60.5 47.9 | Neza Bloodsnout
accept A Hunter's Quiver | Riverglades 60.5 47.9 | Neza Bloodsnout
accept King of the Wild Plains #96105 | Riverglades 60.5 47.9 | Neza Bloodsnout
do A Hunter's Quiver | Riverglades 59.2 53.6
do King of the Wild Plains #96105 | Riverglades 59.4 53.9
turnin A Hunter's Quiver | Riverglades 60.5 47.9 | Neza Bloodsnout
accept Gnoll Infestation #94532 | Riverglades 60.5 47.9 | Neza Bloodsnout
accept Snargl's Snout #94533 | Riverglades 60.5 47.9 | Neza Bloodsnout
accept WANTED: Ghostmaw #95992 | Riverglades 59.5 47.0 | WANTED!
accept WANTED: Scoutmaster Vargas | Riverglades 59.6 47.0 | Wanted
accept Bristle Hills Bandits | Riverglades 59.9 46.0 | Kreza Darkthorn
do WANTED: Ghostmaw #95992 | Riverglades 59.9 41.3
turnin WANTED: Ghostmaw #95992 | Riverglades 58.1 45.3 | Tan'jani
accept Biting the Hand #94961 | Riverglades 41.6 47.6 | Fuzzle
do Biting the Hand #94961 | Riverglades 47.7 47.7
turnin Biting the Hand #94961 | Riverglades 41.6 47.6 | Fuzzle
accept A Token of Vengeance | Riverglades 33.5 37.9 | Da'grosh
do Gnoll Infestation #94532 | Riverglades 30.6 61.1
do Bristle Hills Bandits | Riverglades 30.6 61.1
accept Clear 'em Out | Riverglades 30.2 69.1 | Gelinda Coppergleam
accept Proof of Profit | Riverglades 30.2 69.1 | Gelinda Coppergleam
do Clear 'em Out | Riverglades 30.1 72.9
do Proof of Profit | Riverglades 30.1 73.3
turnin Clear 'em Out | Riverglades 30.2 69.1 | Gelinda Coppergleam
turnin Proof of Profit | Riverglades 30.2 69.1 | Gelinda Coppergleam
do Borrowed Blades | Riverglades 39.9 62.3
do A Message in Blood | Riverglades 45.6 80.8
do Food for the Taking | Riverglades 45.8 81.5
do Snargl's Snout #94533 | Riverglades 16.0 73.2
accept Terrors From the Deep | Riverglades 72.4 61.9 | Painted Hide
turnin Saltwater Savages | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
turnin Terrors From the Deep | Riverglades 80.0 52.5 | Argo Brinewhistle
accept It Takes Guts | Riverglades 80.0 52.5 | Argo Brinewhistle
accept Unfriendly Competition | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
do It Takes Guts | Riverglades 65.2 59.6
turnin Gaseous Gold | Riverglades 68.2 48.6 | Sleebo Fizzlespout
accept Rock 'em and Sock 'em | Riverglades 68.2 48.6 | Sleebo Fizzlespout
do Rock 'em and Sock 'em | Riverglades 68.2 48.7
turnin Rock 'em and Sock 'em | Riverglades 68.2 48.6 | Sleebo Fizzlespout
do WANTED: Scoutmaster Vargas | Riverglades 75.5 34.4
accept Drive Them Back | Riverglades 70.7 28.1 | Na'zok
accept Paletusk Harvesting | Riverglades 70.7 28.1 | Na'zok
do Paletusk Harvesting | Riverglades 68.8 29.5
accept Our Ogre Friend | Riverglades 65.6 21.3 | Jezap Jinglesprocket
accept Jom-jom's Escape | Riverglades 64.4 15.4 | Jom-jom
turnin Our Ogre Friend | Riverglades 67.0 17.2 | Gobam
accept A Boar's Delight | Riverglades 67.0 17.2 | Gobam
turnin Paletusk Harvesting | Riverglades 70.7 28.1 | Na'zok
do Drive Them Back | Riverglades 73.1 38.3
do A Boar's Delight | Riverglades 79.1 36.2
do Unfriendly Competition | Riverglades 86.3 37.5
turnin It Takes Guts | Riverglades 80.0 52.5 | Argo Brinewhistle
turnin Unfriendly Competition | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
accept The Monster Surfaces | Riverglades 80.0 52.5 | Argo Brinewhistle
accept A Blast Ye Scurvy Dogs! | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
accept Unchecked Expansion | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
do A Blast Ye Scurvy Dogs! | Riverglades 78.8 34.3
do Unchecked Expansion | Riverglades 78.7 33.9
turnin Drive Them Back | Riverglades 70.7 28.1 | Na'zok
accept Tome of Twilight | Riverglades 59.5 44.0 | Tran'gul
turnin Frazzlespark's Crate #95062 | Riverglades 59.4 45.6 | Krom'rosh
turnin A Message in Blood | Riverglades 59.4 45.6 | Krom'rosh
turnin Food for the Taking | Riverglades 59.4 45.6 | Krom'rosh
accept A Gift From Our Enemies | Riverglades 59.4 45.6 | Krom'rosh
accept Show Them How It's Done | Riverglades 59.4 45.6 | Krom'rosh
accept On the Other Side | Riverglades 58.1 45.3 | Tan'jani
turnin A Gift From Our Enemies | Riverglades 58.6 44.6 | Gorg
accept A Serving of Strength | Riverglades 58.6 44.6 | Gorg
turnin Bristle Hills Bandits | Riverglades 59.9 46.0 | Kreza Darkthorn
turnin Borrowed Blades | Riverglades 59.9 46.0 | Kreza Darkthorn
accept The Goblin Trader | Riverglades 59.9 46.0 | Kreza Darkthorn
accept Eye of Mugg | Riverglades 59.4 45.6 | Krom'rosh
turnin King of the Wild Plains #96105 | Riverglades 60.5 47.9 | Neza Bloodsnout
turnin Gnoll Infestation #94532 | Riverglades 60.5 47.9 | Neza Bloodsnout
turnin Snargl's Snout #94533 | Riverglades 60.5 47.9 | Neza Bloodsnout
turnin WANTED: Scoutmaster Vargas | Riverglades 60.5 47.9 | Neza Bloodsnout
do A Serving of Strength | Riverglades 59.7 37.3
do Show Them How It's Done | Riverglades 47.9 67.2
do The Monster Surfaces | Riverglades 74.4 72.6
turnin The Goblin Trader | Riverglades 77.1 52.9 | Friz Frazzlespark
accept Smuggler's Paradise | Riverglades 77.1 52.9 | Friz Frazzlespark
turnin A Blast Ye Scurvy Dogs! | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
accept See Ya, Scallywags! | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
accept Admiral Lamora | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
do Smuggler's Paradise | Riverglades 86.4 37.4
do Admiral Lamora | Riverglades 90.6 30.3
do See Ya, Scallywags! | Riverglades 88.3 25.8
turnin A Boar's Delight | Riverglades 67.0 17.2 | Gobam
accept A Treat for a Friend | Riverglades 67.0 17.2 | Gobam
turnin Show Them How It's Done | Riverglades 59.4 45.6 | Krom'rosh
accept Encroaching Twilight | Riverglades 59.5 44.0 | Tran'gul
accept Twilight Missives | Riverglades 59.5 44.0 | Tran'gul
do Encroaching Twilight | Riverglades 48.4 47.9
do Twilight Missives | Riverglades 47.4 47.8
turnin Encroaching Twilight | Riverglades 59.5 44.0 | Tran'gul
turnin Twilight Missives | Riverglades 59.5 44.0 | Tran'gul
accept Digging for Answers | Riverglades 59.5 44.0 | Tran'gul
do Digging for Answers | Riverglades 50.0 47.0
turnin Digging for Answers | Riverglades 50.0 47.0 | Clubtoe
accept Sickening Lights | Riverglades 50.0 47.0 | Clubtoe
accept The Purple Ones #95417 | Riverglades 50.0 47.0 | Clubtoe
turnin The Purple Ones #95417 | Riverglades 48.0 48.0 | Twilight Brute
do Sickening Lights | Riverglades 50.0 47.0 ?
turnin Sickening Lights | Riverglades 50.0 47.0 | Clubtoe
accept Twilight No More! | Riverglades 50.0 47.0 | Clubtoe
do Twilight No More! | Riverglades 44.9 51.2
turnin Twilight No More! | Riverglades 50.0 47.0 | Clubtoe
accept Spread the Word | Riverglades 50.0 47.0 | Clubtoe
turnin Spread the Word | Riverglades 59.5 44.0 | Tran'gul
accept Land of Giants | Riverglades 59.5 44.0 | Tran'gul
turnin Smuggler's Paradise | Riverglades 77.1 52.9 | Friz Frazzlespark
accept Smuggler's Special | Riverglades 77.1 52.9 | Friz Frazzlespark
turnin The Monster Surfaces | Riverglades 80.0 52.5 | Argo Brinewhistle
turnin Unchecked Expansion | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
turnin Admiral Lamora | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
turnin See Ya, Scallywags! | Riverglades 79.5 52.7 | Wharfmaster Whizzbuzz
turnin Smuggler's Special | Riverglades 91.3 39.7 | Captain Bentcoin
accept Smuggler's Bargain | Riverglades 91.2 39.8 | Captain Haynes
turnin Not My Circus | Riverglades 76.0 52.6 | Jasper Geartoggle
turnin Smuggler's Bargain | Riverglades 77.1 52.9 | Friz Frazzlespark
accept I Know a Guy | Riverglades 77.1 52.9 | Friz Frazzlespark
accept Shipping and Handling #95296 | Riverglades 77.1 52.9 | Friz Frazzlespark
turnin I Know a Guy | Riverglades 77.1 52.9 ?
turnin Shipping and Handling #95296 | Riverglades 77.1 52.9 ?
do Key Ingredients | Riverglades 59.9 46.0 ?
do Eye of Mugg | Riverglades 59.4 45.6 ?
do Fetch 'n' Fletch | Riverglades 58.1 45.3 ?
turnin Fetch 'n' Fletch | Riverglades 58.1 45.3 | Tan'jani
accept Stick 'Em | Riverglades 58.1 45.3 | Tan'jani
do Stick 'Em | Riverglades 49.4 69.5
do On the Other Side | Riverglades 58.1 45.3 ?
do Tome of Twilight | Riverglades 59.5 44.0 ?
turnin Land of Giants | Riverglades 64.5 14.7 | Clugfist
accept Might Makes Right | Riverglades 64.5 14.7 | Clugfist
accept Unworthy Champion | Riverglades 64.5 14.7 | Clugfist
do Unworthy Champion | Riverglades 73.9 26.7
do Might Makes Right | Riverglades 76.0 28.7
turnin Unworthy Champion | Riverglades 64.5 14.7 | Clugfist
turnin Might Makes Right | Riverglades 64.5 14.7 | Clugfist
accept Bloodmaster's Ring #94668 | Riverglades 64.5 14.7 | Clugfist
accept Clugfist's Decree | Riverglades 64.5 14.7 | Clugfist
accept Step One: Rock | Riverglades 69.6 25.9 | Gorgegut
do Step One: Rock | Riverglades 67.1 27.6
turnin Step One: Rock | Riverglades 67.2 21.8 | Hamur
accept Step Two: More Rock | Riverglades 67.2 21.8 | Hamur
turnin Step Two: More Rock | Riverglades 67.2 21.8 | Hamur
turnin A Treat for a Friend | Riverglades 65.6 21.3 | Jezap Jinglesprocket
turnin Bloodmaster's Ring #94668 | Riverglades 65.6 21.3 | Jezap Jinglesprocket
accept Pay to Play | Riverglades 65.6 21.3 | Jezap Jinglesprocket
do Pay to Play | Riverglades 65.6 21.3 ?
turnin Pay to Play | Riverglades 65.6 21.3 | Jezap Jinglesprocket
turnin Clugfist's Decree | Riverglades 59.4 45.6 | Krom'rosh
accept The Wayward Warrior | Riverglades 59.4 45.6 | Krom'rosh
turnin The Wayward Warrior | Riverglades 33.5 37.9 | Da'grosh
accept Rumblings of Discontent | Riverglades 33.5 37.9 | Da'grosh
accept Break Their Chains | Riverglades 33.5 37.9 | Da'grosh
accept Carving a Path #94745 | Riverglades 33.5 37.9 | Da'grosh
do Break Their Chains | Riverglades 28.0 42.7
do Carving a Path #94745 | Riverglades 29.3 43.2
turnin Break Their Chains | Riverglades 33.5 37.9 | Da'grosh
turnin Carving a Path #94745 | Riverglades 33.5 37.9 | Da'grosh
accept Bring Me His Head #94768 | Riverglades 33.5 37.9 | Da'grosh
do Bring Me His Head #94768 | Riverglades 25.9 44.2
turnin Bring Me His Head #94768 | Riverglades 33.5 37.9 | Da'grosh
accept It Is Time, Brother... | Riverglades 33.5 37.9 | Da'grosh
do A Token of Vengeance | Riverglades 33.5 37.9 ?
turnin A Token of Vengeance | Riverglades 33.5 37.9 ?
do Rumblings of Discontent | Riverglades 33.5 37.9 ?
turnin Rumblings of Discontent | Riverglades 27.3 37.0 | Crag'rog
accept Rise Up! | Riverglades 27.3 37.0 | Crag'rog
do Rise Up! | Riverglades 26.8 34.6
turnin Rise Up! | Riverglades 27.3 37.0 | Crag'rog
accept Death to the Executioner | Riverglades 27.3 37.0 | Crag'rog
do Death to the Executioner | Riverglades 29.9 41.6
turnin Tome of Twilight | Riverglades 59.5 44.0 ?
turnin Key Ingredients | Riverglades 59.9 46.0 ?
turnin Eye of Mugg | Riverglades 59.4 45.6 ?
turnin A Serving of Strength | Riverglades 58.6 44.6 | Gorg
turnin Stick 'Em | Riverglades 58.1 45.3 | Tan'jani
turnin On the Other Side | Riverglades 58.1 45.3 ?
turnin It Is Time, Brother... | Riverglades 59.4 45.6 | Krom'rosh
turnin Death to the Executioner | Riverglades 64.5 14.7 | Clugfist
do Jom-jom's Escape | Riverglades 64.4 15.4 ?
turnin Jom-jom's Escape | Riverglades 64.5 14.7 | Clugfist
]==] },
{ name = "Shen'dralas 38-45 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Shen'dralas (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: community guides (wowforeveraddon.com, bindonforever.com). Unverified.
accept Ravaging Ravagers | Shen'dralas 20.9 22.7 | Nerlokh
accept Outing Outcasts | Shen'dralas 20.9 22.7 | Nerlokh
accept Bone Burying | Shen'dralas 20.9 22.7 | Nerlokh
accept Saving Our Own | Shen'dralas 20.9 22.7 | Nerlokh
accept Strange Pylons | Shen'dralas 43.7 34.7 | Shen'dralar Pylon
do Strange Pylons | Shen'dralas 43.7 34.7
do Bone Burying | Shen'dralas 46.3 31.9
do Saving Our Own | Shen'dralas 48.0 29.1
accept Long-Term Solutions | Shen'dralas 59.3 53.9 | Hagiak
accept Threat of Starvation | Shen'dralas 59.3 53.9 | Hagiak
do Long-Term Solutions | Shen'dralas 37.8 51.6
turnin Strange Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Fragments of the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
do Threat of Starvation | Shen'dralas 30.6 72.9
turnin Long-Term Solutions | Shen'dralas 59.3 53.9 | Hagiak
turnin Threat of Starvation | Shen'dralas 59.3 53.9 | Hagiak
accept Return to Orgrul | Shen'dralas 59.3 53.9 | Hagiak
do Return to Orgrul | Shen'dralas 59.3 53.9 ?
turnin Return to Orgrul | Shen'dralas 59.3 53.9 ?
do Fragments of the Pylons | Shen'dralas 35.2 46.6 ?
turnin Fragments of the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Powering the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
do Powering the Pylons | Shen'dralas 43.7 34.7
turnin Powering the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept A Brief History Lesson | Shen'dralas 35.2 46.6 | Mordent Evenshade
do A Brief History Lesson | Shen'dralas 35.2 46.6
turnin A Brief History Lesson | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Meeting the Magister | Shen'dralas 35.2 46.6 | Mordent Evenshade
turnin Meeting the Magister | Shen'dralas 35.2 46.6 ?
accept Phantasmal Problems | Shen'dralas 42.0 79.0 | Vindael
accept A Heart of Crystal | Shen'dralas 46.0 78.2 | Historian Biraxas
accept Forlorn Gardens | Shen'dralas 53.3 76.0 | Mithera
turnin Phantasmal Problems | Shen'dralas 42.0 79.0 ?
accept Spectral Iron Ore | Shen'dralas 42.0 79.0 | Vindael
do Spectral Iron Ore | Shen'dralas 44.2 88.9
turnin Spectral Iron Ore | Shen'dralas 42.0 79.0 ?
accept Tempered Expectations | Shen'dralas 42.0 79.0 | Vindael
do Tempered Expectations | Shen'dralas 42.0 79.0 ?
turnin Tempered Expectations | Shen'dralas 42.0 79.0 ?
do Forlorn Gardens | Shen'dralas 53.3 76.0 ?
turnin Forlorn Gardens | Shen'dralas 53.3 76.0 ?
accept What They've Done to My Peonies | Shen'dralas 53.3 76.0 | Mithera
accept Word of the Woods | Shen'dralas 53.3 76.0 | Mithera
do What They've Done to My Peonies | Shen'dralas 67.4 75.1
accept Passing the Blame | Shen'dralas 69.7 71.8 | Woodwyrd
turnin What They've Done to My Peonies | Shen'dralas 53.3 76.0 ?
do A Heart of Crystal | Shen'dralas 44.6 34.0
accept Not on Squealing Terms | Shen'dralas 72.7 31.2 | Kog'thug the Brave
do Not on Squealing Terms | Shen'dralas 72.7 31.2 ?
turnin Not on Squealing Terms | Shen'dralas 58.1 14.8 | Quolga the Wise
turnin Passing the Blame | Shen'dralas 72.7 31.2 | Kog'thug the Brave
accept Agamaggan's Blood | Shen'dralas 72.7 31.2 | Kog'thug the Brave
do Agamaggan's Blood | Shen'dralas 72.7 31.2 ?
turnin Agamaggan's Blood | Shen'dralas 72.7 31.2 ?
do Ravaging Ravagers | Shen'dralas 20.9 22.7 ?
turnin Ravaging Ravagers | Shen'dralas 20.9 22.7 | Nerlokh
do Outing Outcasts | Shen'dralas 20.9 22.7 ?
turnin Outing Outcasts | Shen'dralas 20.9 22.7 | Nerlokh
accept Facing the Truth | Shen'dralas 20.9 22.7 | Nerlokh
do Facing the Truth | Shen'dralas 31.3 24.2
turnin Saving Our Own | Shen'dralas 20.9 22.7 | Nerlokh
turnin Bone Burying | Shen'dralas 20.9 22.7 | Nerlokh
accept Going Home | Shen'dralas 34.1 77.9 | Rokren
turnin A Heart of Crystal | Shen'dralas 46.0 78.2 ?
accept Mana Mania | Shen'dralas 46.0 78.2 | Historian Biraxas
do Mana Mania | Shen'dralas 46.0 78.2 ?
turnin Mana Mania | Shen'dralas 46.0 78.2 ?
do Going Home | Shen'dralas 34.1 77.9 ?
turnin Facing the Truth | Shen'dralas 20.9 22.7 ?
turnin Going Home | Shen'dralas 20.9 22.7 | Nerlokh
turnin Word of the Woods | Shen'dralas 69.7 71.8 | Woodwyrd
accept Rot and Regret | Shen'dralas 69.7 71.8 | Woodwyrd
do Rot and Regret | Shen'dralas 69.7 71.8 ?
turnin Rot and Regret | Shen'dralas 69.7 71.8 ?
]==] },
{ name = "Shen'dralas 38-45 quests (Horde)", faction = "H", text = [==[
# Zone guide for Shen'dralas (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: community guides (wowforeveraddon.com, bindonforever.com). Unverified.
accept Ravaging Ravagers | Shen'dralas 20.9 22.7 | Nerlokh
accept Outing Outcasts | Shen'dralas 20.9 22.7 | Nerlokh
accept Bone Burying | Shen'dralas 20.9 22.7 | Nerlokh
accept Khan Jehn | Shen'dralas 20.9 22.7 | Nerlokh
accept Saving Our Own | Shen'dralas 20.9 22.7 | Nerlokh
accept Strange Pylons | Shen'dralas 43.7 34.7 | Shen'dralar Pylon
do Strange Pylons | Shen'dralas 43.7 34.7
do Bone Burying | Shen'dralas 46.3 31.9
do Saving Our Own | Shen'dralas 48.0 29.1
accept Long-Term Solutions | Shen'dralas 59.3 53.9 | Hagiak
accept Threat of Starvation | Shen'dralas 59.3 53.9 | Hagiak
do Long-Term Solutions | Shen'dralas 37.8 51.6
turnin Strange Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Fragments of the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
do Threat of Starvation | Shen'dralas 30.6 72.9
turnin Long-Term Solutions | Shen'dralas 59.3 53.9 | Hagiak
turnin Threat of Starvation | Shen'dralas 59.3 53.9 | Hagiak
accept Return to Orgrul | Shen'dralas 59.3 53.9 | Hagiak
do Return to Orgrul | Shen'dralas 59.3 53.9 ?
turnin Return to Orgrul | Shen'dralas 59.3 53.9 ?
do Fragments of the Pylons | Shen'dralas 35.2 46.6 ?
turnin Fragments of the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Powering the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
do Powering the Pylons | Shen'dralas 43.7 34.7
turnin Powering the Pylons | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept A Brief History Lesson | Shen'dralas 35.2 46.6 | Mordent Evenshade
do A Brief History Lesson | Shen'dralas 35.2 46.6
turnin A Brief History Lesson | Shen'dralas 35.2 46.6 | Mordent Evenshade
accept Meeting the Magister | Shen'dralas 35.2 46.6 | Mordent Evenshade
turnin Meeting the Magister | Shen'dralas 35.2 46.6 ?
accept Phantasmal Problems | Shen'dralas 42.0 79.0 | Vindael
accept A Heart of Crystal | Shen'dralas 46.0 78.2 | Historian Biraxas
accept Forlorn Gardens | Shen'dralas 53.3 76.0 | Mithera
turnin Phantasmal Problems | Shen'dralas 42.0 79.0 ?
accept Spectral Iron Ore | Shen'dralas 42.0 79.0 | Vindael
do Spectral Iron Ore | Shen'dralas 44.2 88.9
turnin Spectral Iron Ore | Shen'dralas 42.0 79.0 ?
accept Tempered Expectations | Shen'dralas 42.0 79.0 | Vindael
do Tempered Expectations | Shen'dralas 42.0 79.0 ?
turnin Tempered Expectations | Shen'dralas 42.0 79.0 ?
do Forlorn Gardens | Shen'dralas 53.3 76.0 ?
turnin Forlorn Gardens | Shen'dralas 53.3 76.0 ?
accept What They've Done to My Peonies | Shen'dralas 53.3 76.0 | Mithera
accept Word of the Woods | Shen'dralas 53.3 76.0 | Mithera
do What They've Done to My Peonies | Shen'dralas 67.4 75.1
accept Passing the Blame | Shen'dralas 69.7 71.8 | Woodwyrd
turnin What They've Done to My Peonies | Shen'dralas 53.3 76.0 ?
do A Heart of Crystal | Shen'dralas 44.6 34.0
accept Not on Squealing Terms | Shen'dralas 72.7 31.2 | Kog'thug the Brave
do Not on Squealing Terms | Shen'dralas 72.7 31.2 ?
turnin Not on Squealing Terms | Shen'dralas 58.1 14.8 | Quolga the Wise
turnin Passing the Blame | Shen'dralas 72.7 31.2 | Kog'thug the Brave
accept Agamaggan's Blood | Shen'dralas 72.7 31.2 | Kog'thug the Brave
do Agamaggan's Blood | Shen'dralas 72.7 31.2 ?
turnin Agamaggan's Blood | Shen'dralas 72.7 31.2 ?
turnin Bone Burying | Shen'dralas 20.9 22.7 | Nerlokh
turnin Saving Our Own | Shen'dralas 20.9 22.7 | Nerlokh
accept Checking Things Out | Shen'dralas 20.9 22.7 | Nerlokh
do Ravaging Ravagers | Shen'dralas 20.9 22.7 ?
turnin Ravaging Ravagers | Shen'dralas 20.9 22.7 | Nerlokh
do Outing Outcasts | Shen'dralas 20.9 22.7 ?
turnin Outing Outcasts | Shen'dralas 20.9 22.7 | Nerlokh
accept Facing the Truth | Shen'dralas 20.9 22.7 | Nerlokh
do Facing the Truth | Shen'dralas 31.3 24.2
do Checking Things Out | Shen'dralas 20.9 22.7 ?
accept Going Home | Shen'dralas 34.1 77.9 | Rokren
turnin A Heart of Crystal | Shen'dralas 46.0 78.2 ?
accept Mana Mania | Shen'dralas 46.0 78.2 | Historian Biraxas
do Mana Mania | Shen'dralas 46.0 78.2 ?
turnin Mana Mania | Shen'dralas 46.0 78.2 ?
do Going Home | Shen'dralas 34.1 77.9 ?
turnin Checking Things Out | Shen'dralas 20.9 22.7 | Nerlokh
turnin Facing the Truth | Shen'dralas 20.9 22.7 ?
turnin Going Home | Shen'dralas 20.9 22.7 | Nerlokh
do Khan Jehn | Desolace 66.0 80.4
turnin Word of the Woods | Shen'dralas 69.7 71.8 | Woodwyrd
accept Rot and Regret | Shen'dralas 69.7 71.8 | Woodwyrd
do Rot and Regret | Shen'dralas 69.7 71.8 ?
turnin Rot and Regret | Shen'dralas 69.7 71.8 ?
# Turned in outside Shen'dralas: on your way out of the zone.
turnin Khan Jehn | Desolace 36.2 79.2 | Uthek the Wise
]==] },
{ name = "Mount Hyjal 56-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Mount Hyjal (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: community guides (wowforeveraddon.com, bindonforever.com). Unverified.
accept Area Denial Skunks | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
do Area Denial Skunks | Mount Hyjal 43.0 36.2
accept Siphoned Ephemeral Essence | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
accept Stemming the Demon Tide | Mount Hyjal 43.7 31.9 | Witherbeard
do Stemming the Demon Tide | Mount Hyjal 50.9 36.4
do Siphoned Ephemeral Essence | Mount Hyjal 64.4 35.4
accept Kindling, Kinda | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
accept Premiere Parts | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
accept Rubble Rummage | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
do Kindling, Kinda | Mount Hyjal 64.0 69.4
accept One Person's Trash | Mount Hyjal 75.3 77.4 | Loose Cog
accept Hope for Hatchlings | Mount Hyjal 73.3 81.9 | Ketharas
accept Seeds for a New Season | Mount Hyjal 73.3 81.9 | Ketharas
accept Aid from Moonglade | Mount Hyjal 73.3 81.9 | Ketharas
accept Taking to New Heights | Mount Hyjal 73.3 81.9 | Ketharas
accept The Capricious Corvid | Mount Hyjal 73.3 81.9 | Ketharas
do Hope for Hatchlings | Mount Hyjal 76.9 74.1
do Seeds for a New Season | Mount Hyjal 77.3 73.4
accept Venom Maws | Mount Hyjal 79.8 70.7 | Quintus Wainworth
turnin Seeds for a New Season | Mount Hyjal 73.3 81.9 | Ketharas
accept Violence Into Verdure | Mount Hyjal 73.3 81.9 | Ketharas
accept Leaves to Ligatures | Mount Hyjal 54.0 84.4 | Hyacinth
accept Rub Some Dirt In It | Mount Hyjal 54.0 84.4 | Hyacinth
accept Celastrus the Bitter | Mount Hyjal 54.8 84.6 | Thylaen
do Rub Some Dirt In It | Mount Hyjal 61.2 83.2
do Celastrus the Bitter | Mount Hyjal 65.6 72.5
do Leaves to Ligatures | Mount Hyjal 64.0 69.4
turnin Kindling, Kinda | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
turnin Taking to New Heights | Mount Hyjal 54.3 64.0 | Skylord Omnuron
accept A Bit of the Sky | Mount Hyjal 54.3 64.0 | Skylord Omnuron
accept Highfeather Helper | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
accept Tarnished Treasures | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
accept Spear of the Skylord | Mount Hyjal 54.3 64.0 | Skylord Omnuron
do Highfeather Helper | Mount Hyjal 51.5 58.3
do Spear of the Skylord | Mount Hyjal 50.8 58.0
do A Bit of the Sky | Mount Hyjal 47.8 59.5
do Tarnished Treasures | Mount Hyjal 48.8 58.7
accept Fetid Corruption | Mount Hyjal 48.5 56.3 | Corrupted Growth
do Fetid Corruption | Mount Hyjal 48.5 56.3
turnin Highfeather Helper | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
turnin Spear of the Skylord | Mount Hyjal 54.3 64.0 | Skylord Omnuron
turnin Tarnished Treasures | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
turnin Fetid Corruption | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
accept Past Wing and Claw | Mount Hyjal 42.1 52.1 | Lisbael Highfeather
accept Sacred Refreshment | Mount Hyjal 32.9 54.4 | Galvinquam Leafsyre
accept Kits and Cats | Mount Hyjal 31.3 50.3 | Shalla'kal
do Kits and Cats | Mount Hyjal 38.5 47.3
turnin Kits and Cats | Mount Hyjal 31.3 50.3 | Shalla'kal
accept Barkskin Breakout | Mount Hyjal 31.5 58.6 | Barkskin Matriarch
do Barkskin Breakout | Mount Hyjal 30.2 58.0
turnin Barkskin Breakout | Mount Hyjal 31.5 58.6 | Barkskin Matriarch
accept Open Season | Mount Hyjal 31.5 58.6 | Barkskin Matriarch
accept Ends Meet | Mount Hyjal 27.5 50.9 | Veteran of the Third War
turnin Area Denial Skunks | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
accept Fox Hole | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
do Fox Hole | Mount Hyjal 43.2 34.1
turnin Stemming the Demon Tide | Mount Hyjal 43.7 31.9 | Witherbeard
turnin Siphoned Ephemeral Essence | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
accept Drawing Down the Malevolent | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
accept Blademaster's Bonfires | Mount Hyjal 49.3 32.6 | Yashiro
do Rubble Rummage | Mount Hyjal 52.8 33.3
do Drawing Down the Malevolent | Mount Hyjal 58.5 33.2
turnin Drawing Down the Malevolent | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
accept As the Crow Flies | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
turnin Fox Hole | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
accept Resupply | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
turnin As the Crow Flies | Mount Hyjal 69.0 50.0 | Thisalee Crow
accept A Thorn in the Paw | Mount Hyjal 68.8 50.6 | Tiala Whitemane
do A Thorn in the Paw | Mount Hyjal 74.7 40.3
turnin A Thorn in the Paw | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept A Thorny Solution | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin Rubble Rummage | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
accept Siegecraft | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
turnin Past Wing and Claw | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
accept Cult Closure | Mount Hyjal 69.0 50.0 | Thisalee Crow
do Cult Closure | Mount Hyjal 72.3 40.4
turnin Cult Closure | Mount Hyjal 69.0 50.0 | Thisalee Crow
accept Memory Mist | Mount Hyjal 69.0 50.0 | Thisalee Crow
do Memory Mist | Mount Hyjal 69.0 50.0 ?
turnin Memory Mist | Mount Hyjal 69.0 50.0 | Thisalee Crow
accept Return to Jereman | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin Return to Jereman | Mount Hyjal 41.1 45.2 | Jereman
accept Disturbed Grave | Mount Hyjal 22.5 48.6 | Unmarked Grave
do Disturbed Grave | Mount Hyjal 24.6 53.8
turnin Disturbed Grave | Mount Hyjal 15.7 54.7 | Sefira Everbright
accept Blight No More #92449 | Mount Hyjal 15.7 54.7 | Sefira Everbright
do Blight No More #92449 | Mount Hyjal 23.6 52.9
turnin Blight No More #92449 | Mount Hyjal 15.7 54.7 | Sefira Everbright
accept More Work? | Mount Hyjal 15.7 54.7 | Sefira Everbright
turnin More Work? | Mount Hyjal 15.6 52.1 | Daythor Brellan
accept Ewe Wandered Off | Mount Hyjal 15.9 52.7 | Mirt
do Ewe Wandered Off | Mount Hyjal 15.9 52.7 ?
turnin Ewe Wandered Off | Mount Hyjal 15.9 52.7 ?
accept More of the Same | Mount Hyjal 15.6 52.1 | Daythor Brellan
turnin More of the Same | Mount Hyjal 15.7 54.7 | Sefira Everbright
accept Belle's Ring #94832 | Mount Hyjal 15.7 54.7 | Sefira Everbright
turnin Belle's Ring #94832 | Mount Hyjal 15.6 52.1 | Daythor Brellan
accept Feathers in Flight #95027 | Mount Hyjal 15.6 50.0 | Hnaz Blunderflame
do Ends Meet | Mount Hyjal 27.5 50.9 ?
turnin Ends Meet | Mount Hyjal 27.5 50.9 | Veteran of the Third War
accept Soldier's Solace | Mount Hyjal 27.5 50.9 | Veteran of the Third War
do Soldier's Solace | Mount Hyjal 27.5 50.9 ?
turnin Soldier's Solace | Mount Hyjal 29.0 52.8 | Battle Cache
accept Anywhere But Here | Mount Hyjal 20.4 59.3 | Veteran of the Third War
turnin Anywhere But Here | Mount Hyjal 8.8 46.5 | Embroidered Scabbard
accept Battle Recall | Mount Hyjal 8.8 46.5 | Embroidered Scabbard
do Battle Recall | Mount Hyjal 8.8 46.5 ?
turnin Battle Recall | Mount Hyjal 8.8 46.5 | Veteran of the Third War
accept Lifted by Legacy | Mount Hyjal 8.8 46.5 | Veteran of the Third War
turnin Lifted by Legacy | Mount Hyjal 8.8 46.5 ?
accept Wake Memories | Mount Hyjal 8.8 46.5 | Veteran of the Third War
turnin Wake Memories | Mount Hyjal 8.8 46.5 ?
accept Now We're Cooking #92433 | Mount Hyjal 15.6 50.0 | Hnaz Blunderflame
turnin Now We're Cooking #92433 | Mount Hyjal 15.6 50.0 | Hnaz Blunderflame
accept Final Death #92591 | Mount Hyjal 15.7 54.7 | Sefira Everbright
do Final Death #92591 | Mount Hyjal 26.4 55.2
turnin Final Death #92591 | Mount Hyjal 15.7 54.7 | Sefira Everbright
accept To the Summit of Eternity #91688 | Mount Hyjal 15.7 54.7 | Sefira Everbright
turnin The Capricious Corvid | Mount Hyjal 48.3 85.7 | Curious Crow
accept A Curious Question | Mount Hyjal 48.3 85.7 | Curious Crow
turnin Rub Some Dirt In It | Mount Hyjal 54.0 84.4 | Hyacinth
turnin Celastrus the Bitter | Mount Hyjal 54.8 84.6 | Thylaen
turnin Leaves to Ligatures | Mount Hyjal 54.0 84.4 | Hyacinth
accept Bark Bite | Mount Hyjal 54.0 84.4 | Hyacinth
do Bark Bite | Mount Hyjal 53.3 84.3
accept Notation, Notation, Notation | Mount Hyjal 48.3 85.7 | Curious Crow
accept Heading Up the Mountain | Mount Hyjal 48.3 85.7 | Curious Crow
turnin Bark Bite | Mount Hyjal 53.3 84.3 | Fraxinus
accept Fine Feathered Friend | Mount Hyjal 53.3 84.3 | Fraxinus
turnin Fine Feathered Friend | Mount Hyjal 48.3 85.7 | Curious Crow
accept The Dying Ancients | Mount Hyjal 53.3 84.3 | Fraxinus
turnin A Curious Question | Mount Hyjal 48.6 73.5 | Felflick
accept Taste of Ash | Mount Hyjal 48.6 73.5 | Felflick
do Notation, Notation, Notation | Mount Hyjal 49.3 69.5
do Taste of Ash | Mount Hyjal 49.3 69.5
turnin Taste of Ash | Mount Hyjal 48.6 73.5 | Felflick
accept Crystalline Collection | Mount Hyjal 48.6 73.5 | Felflick
do Crystalline Collection | Mount Hyjal 44.9 77.5
turnin Crystalline Collection | Mount Hyjal 48.6 73.5 | Felflick
accept A Revenge So Sweet | Mount Hyjal 48.6 73.5 | Felflick
do A Revenge So Sweet | Mount Hyjal 49.2 70.4
turnin A Revenge So Sweet | Mount Hyjal 48.6 73.5 | Felflick
accept The Hydra's Head | Mount Hyjal 48.6 73.5 | Felflick
do The Hydra's Head | Mount Hyjal 46.3 68.7
turnin The Hydra's Head | Mount Hyjal 48.6 73.5 | Felflick
accept A Fitting End | Mount Hyjal 48.6 73.5 | Felflick
do A Fitting End | Mount Hyjal 40.8 80.3
turnin A Fitting End | Mount Hyjal 40.8 80.3 | Bone Pile
accept Amalgamated Marrow | Mount Hyjal 40.8 80.3 | Bone Pile
do Amalgamated Marrow | Mount Hyjal 40.7 80.4
turnin Notation, Notation, Notation | Mount Hyjal 48.3 85.7 | Curious Crow
accept A Prolific Source | Mount Hyjal 48.3 85.7 | Curious Crow
turnin Amalgamated Marrow | Mount Hyjal 48.6 73.5 | Felflick
accept A Revenge Now Bitter | Mount Hyjal 48.6 73.5 | Felflick
do A Revenge Now Bitter | Mount Hyjal 48.6 73.5
turnin A Revenge Now Bitter | Mount Hyjal 48.3 85.7 | Curious Crow
accept Prickly Pinecones | Mount Hyjal 48.3 85.7 | Curious Crow
do Prickly Pinecones | Mount Hyjal 48.6 87.3
turnin Prickly Pinecones | Mount Hyjal 48.3 85.7 | Curious Crow
accept The Dying God | Mount Hyjal 36.7 78.2 | Velician
do A Prolific Source | Mount Hyjal 71.0 77.5
do Feathers in Flight #95027 | Mount Hyjal 73.7 77.9
turnin Hope for Hatchlings | Mount Hyjal 73.3 81.9 | Ketharas
turnin A Bit of the Sky | Mount Hyjal 73.3 81.9 | Ketharas
do Aid from Moonglade | Mount Hyjal 73.3 81.9 ?
turnin Aid from Moonglade | Mount Hyjal 73.3 81.9 ?
do Violence Into Verdure | Mount Hyjal 73.3 81.9 ?
turnin Violence Into Verdure | Mount Hyjal 73.3 81.9 | Ketharas
accept Mending Communications | Mount Hyjal 70.9 51.5 | Sebelia
accept Blackthorne Blackout | Mount Hyjal 70.7 51.2 | Rhylin Stonethorn
turnin To the Summit of Eternity #91688 | Mount Hyjal 69.0 50.0 | Thisalee Crow
accept Summit Sentries | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Twisted Tools | Mount Hyjal 68.9 48.4 | Toron Rockhoof
accept Cleansing Winds | Mount Hyjal 68.3 46.7 | Marn Euhorn
turnin Mending Communications | Mount Hyjal 70.9 51.5 ?
accept Power Wash | Mount Hyjal 68.3 46.7 | Marn Euhorn
do Twisted Tools | Mount Hyjal 72.3 40.4
turnin Twisted Tools | Mount Hyjal 68.9 48.4 | Toron Rockhoof
accept Challenger of the Gods | Mount Hyjal 76.9 35.5 | Bookshelf
do Blackthorne Blackout | Mount Hyjal 76.2 31.2
turnin Blackthorne Blackout | Mount Hyjal 70.7 51.2 | Rhylin Stonethorn
turnin Challenger of the Gods | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Maerion's Misery | Mount Hyjal 63.4 26.1 | Maerion Thaelemaches
do Maerion's Misery | Mount Hyjal 64.4 35.4
turnin Maerion's Misery | Mount Hyjal 63.4 26.1 | Maerion Thaelemaches
accept Blind Vengeance | Mount Hyjal 63.4 26.1 | Maerion Thaelemaches
do Blind Vengeance | Mount Hyjal 63.4 26.1 ?
turnin Blind Vengeance | Mount Hyjal 63.4 26.1 | Maerion Thaelemaches
do Blademaster's Bonfires | Mount Hyjal 49.3 32.6 ?
turnin Blademaster's Bonfires | Mount Hyjal 49.3 32.6 | Yashiro
accept Yashiro's Windwalk | Mount Hyjal 49.3 32.6 | Yashiro
do Yashiro's Windwalk | Mount Hyjal 61.5 31.7
turnin Yashiro's Windwalk | Mount Hyjal 49.3 32.6 | Yashiro
do Cleansing Winds | Mount Hyjal 36.5 66.8
accept Branch Out | Mount Hyjal 25.3 75.9 | Fenwick Togglespring
do Branch Out | Mount Hyjal 24.8 77.7
accept Barkskin Beginnings | Mount Hyjal 21.8 79.0 | Elder Mistpaw
accept Burrow Beetles | Mount Hyjal 21.1 78.5 | Dala Fairmaw
do Burrow Beetles | Mount Hyjal 21.5 78.5
turnin Burrow Beetles | Mount Hyjal 21.1 78.5 | Dala Fairmaw
accept Burrow Bonding | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
turnin Branch Out | Mount Hyjal 25.3 75.9 | Fenwick Togglespring
accept Tree Free | Mount Hyjal 25.3 75.9 | Fenwick Togglespring
do Tree Free | Mount Hyjal 25.3 76.3
turnin Tree Free | Mount Hyjal 25.3 75.9 | Fenwick Togglespring
accept Supply Drop | Mount Hyjal 25.3 75.9 | Fenwick Togglespring
turnin Supply Drop | Mount Hyjal 25.5 74.6 | Personal Survival Pack
accept Contents Under Pressure | Mount Hyjal 25.5 74.6 | Personal Survival Pack
turnin The Dying God | Mount Hyjal 48.3 85.7 | Curious Crow
turnin A Prolific Source | Mount Hyjal 48.3 85.7 | Curious Crow
accept The Experimental Method | Mount Hyjal 48.3 85.7 | Curious Crow
do Heading Up the Mountain | Mount Hyjal 48.3 85.7 ?
do The Experimental Method | Mount Hyjal 48.3 85.7 ?
turnin The Experimental Method | Mount Hyjal 48.3 85.7 | Curious Crow
accept The Western Post #91881 | Mount Hyjal 48.3 85.7 | Curious Crow
do The Dying Ancients | Mount Hyjal 53.3 84.3 ?
accept Wicked Wisdom | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
turnin The Western Post #91881 | Mount Hyjal 15.7 54.7 | Sefira Everbright
turnin Feathers in Flight #95027 | Mount Hyjal 15.6 50.0 | Hnaz Blunderflame
accept Eyes of the Watchers | Mount Hyjal 18.8 62.0 | Eluneth
accept Beads for Brerufa | Mount Hyjal 20.6 71.7 | Brerufa
do Eyes of the Watchers | Mount Hyjal 24.6 53.1
turnin Eyes of the Watchers | Mount Hyjal 18.8 62.0 | Eluneth
accept Balance Through Strength | Mount Hyjal 20.6 71.7 | Brerufa
do Balance Through Strength | Mount Hyjal 37.9 68.4
turnin Balance Through Strength | Mount Hyjal 20.6 71.7 | Brerufa
accept Of Friend and Fur | Mount Hyjal 20.6 71.7 | Brerufa
do Beads for Brerufa | Mount Hyjal 20.6 71.7 ?
turnin Beads for Brerufa | Mount Hyjal 20.6 71.7 ?
accept Herbs of the Hollow | Mount Hyjal 20.2 78.0 | Fennar Mossmane
do Herbs of the Hollow | Mount Hyjal 20.2 78.0 ?
turnin Herbs of the Hollow | Mount Hyjal 20.2 78.0 | Fennar Mossmane
accept Water of Hyjal #95273 | Mount Hyjal 20.2 78.0 | Fennar Mossmane
do Water of Hyjal #95273 | Mount Hyjal 20.2 78.0 ?
turnin Water of Hyjal #95273 | Mount Hyjal 20.2 78.0 | Fennar Mossmane
do Barkskin Beginnings | Mount Hyjal 21.8 79.0 ?
do Burrow Bonding | Mount Hyjal 21.8 79.4 ?
do Wicked Wisdom | Mount Hyjal 21.8 79.4 ?
do Contents Under Pressure | Mount Hyjal 25.5 74.6 ?
turnin Contents Under Pressure | Mount Hyjal 25.5 74.6 | Personal Survival Pack
do Of Friend and Fur | Mount Hyjal 20.6 71.7 ?
turnin Of Friend and Fur | Mount Hyjal 21.1 80.2 | Osi Mistpaw
accept Sweetpaw Jam | Mount Hyjal 21.1 80.2 | Osi Mistpaw
do Sweetpaw Jam | Mount Hyjal 30.3 76.6
turnin Burrow Bonding | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
turnin Barkskin Beginnings | Mount Hyjal 21.8 79.0 | Elder Mistpaw
turnin Sweetpaw Jam | Mount Hyjal 21.1 80.2 | Osi Mistpaw
accept Meet the Elders | Mount Hyjal 21.1 80.2 | Osi Mistpaw
do Meet the Elders | Mount Hyjal 21.8 79.4
turnin Meet the Elders | Mount Hyjal 21.8 79.0 | Elder Mistpaw
accept Barkbound Blessings | Mount Hyjal 20.8 79.8 | Suma Mossmane
accept Deal Dread to Deadwood | Mount Hyjal 21.8 79.0 | Elder Mistpaw
accept Windswept Wards | Mount Hyjal 18.5 78.6 | Thobon Sapclaw
do Barkbound Blessings | Mount Hyjal 31.2 78.9
do Deal Dread to Deadwood | Mount Hyjal 33.1 69.8
do Windswept Wards | Mount Hyjal 51.3 58.3
turnin Heading Up the Mountain | Mount Hyjal 41.1 45.2 | Jereman
accept Violent Venison | Mount Hyjal 41.1 45.2 | Jereman
accept The Balance of Life and Death | Mount Hyjal 41.1 45.2 | Jereman
accept A Clever Creature | Mount Hyjal 41.1 45.2 | Jereman
turnin Violent Venison | Mount Hyjal 28.7 43.0 | Kala'th
accept Prey and Predator | Mount Hyjal 28.7 43.0 | Kala'th
do Prey and Predator | Mount Hyjal 35.2 41.8
turnin Prey and Predator | Mount Hyjal 28.7 43.0 | Kala'th
turnin The Balance of Life and Death | Mount Hyjal 27.1 50.0 | Marrosis
accept Bone Sweet Bone | Mount Hyjal 27.1 50.0 | Marrosis
accept Stolen Life | Mount Hyjal 27.1 50.0 | Marrosis
do Bone Sweet Bone | Mount Hyjal 24.4 52.4
do Stolen Life | Mount Hyjal 24.6 53.8
turnin Bone Sweet Bone | Mount Hyjal 27.1 50.0 | Marrosis
do Sacred Refreshment | Mount Hyjal 32.9 54.4 ?
turnin Sacred Refreshment | Mount Hyjal 32.9 54.4 | Galvinquam Leafsyre
accept Trail Assist | Mount Hyjal 32.9 54.4 | Galvinquam Leafsyre
do Open Season | Mount Hyjal 31.5 58.6 ?
turnin Open Season | Mount Hyjal 20.6 71.7 | Brerufa
turnin Windswept Wards | Mount Hyjal 18.5 78.6 | Thobon Sapclaw
turnin Wicked Wisdom | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
turnin Barkbound Blessings | Mount Hyjal 20.8 79.8 | Suma Mossmane
turnin Deal Dread to Deadwood | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
turnin A Clever Creature | Mount Hyjal 60.0 49.4 | Renalard
accept Ashes of the Legion Ascent | Mount Hyjal 60.0 49.4 | Renalard
accept To Outfox a Demon | Mount Hyjal 60.0 49.4 | Renalard
do To Outfox a Demon | Mount Hyjal 52.4 35.1
do Ashes of the Legion Ascent | Mount Hyjal 49.4 34.5
turnin To Outfox a Demon | Mount Hyjal 60.0 49.4 | Renalard
turnin Cleansing Winds | Mount Hyjal 68.3 46.7 | Marn Euhorn
accept Arch Absolution | Mount Hyjal 68.3 46.7 | Marn Euhorn
accept Rootwork | Mount Hyjal 68.3 46.7 | Marn Euhorn
do Power Wash | Mount Hyjal 68.3 46.7 ?
do Rootwork | Mount Hyjal 68.3 46.7 ?
do A Thorny Solution | Mount Hyjal 68.8 50.6 ?
do Summit Sentries | Mount Hyjal 68.8 50.6 ?
turnin Stolen Life | Mount Hyjal 73.3 81.9 | Ketharas
turnin Ashes of the Legion Ascent | Mount Hyjal 73.3 81.9 | Ketharas
accept The Staff of the Mountain | Mount Hyjal 73.3 81.9 | Ketharas
do One Person's Trash | Mount Hyjal 75.3 77.4 ?
turnin One Person's Trash | Mount Hyjal 73.3 81.9 | Ketharas
accept The Bounty of Nature | Mount Hyjal 73.3 81.9 | Ketharas
accept Woods Workshop | Mount Hyjal 73.3 81.9 | Ketharas
do The Bounty of Nature | Mount Hyjal 77.0 74.1
turnin The Bounty of Nature | Mount Hyjal 73.3 81.9 | Ketharas
accept Rites of Respect | Mount Hyjal 73.3 81.9 | Ketharas
do Rites of Respect | Mount Hyjal 73.3 81.9 ?
turnin Rites of Respect | Mount Hyjal 73.3 81.9 | Ketharas
accept Ancient Allies | Mount Hyjal 73.3 81.9 | Ketharas
turnin The Dying Ancients | Mount Hyjal 53.3 84.3 | Fraxinus
turnin Ancient Allies | Mount Hyjal 53.3 84.3 | Fraxinus
turnin The Staff of the Mountain | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Paying Back the Pact | Mount Hyjal 68.8 50.6 | Tiala Whitemane
do Paying Back the Pact | Mount Hyjal 68.8 50.6 ?
turnin Paying Back the Pact | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Ve'han's Fall | Mount Hyjal 68.8 50.6 | Tiala Whitemane
do Ve'han's Fall | Mount Hyjal 75.9 34.1
turnin A Thorny Solution | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin Summit Sentries | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin Ve'han's Fall | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Work Well Done | Mount Hyjal 68.8 50.6 | Tiala Whitemane
do Venom Maws | Mount Hyjal 79.8 70.7 ?
turnin Work Well Done | Mount Hyjal 73.3 81.9 | Ketharas
turnin Venom Maws | Mount Hyjal 73.3 81.9 | Ketharas
turnin Woods Workshop | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
do Premiere Parts | Mount Hyjal 60.1 61.2 ?
turnin Premiere Parts | Mount Hyjal 60.1 61.2 | Nami
do Siegecraft | Mount Hyjal 60.1 61.2 ?
turnin Siegecraft | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
accept Drum Up Trouble | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
do Drum Up Trouble | Mount Hyjal 60.5 62.6
turnin Drum Up Trouble | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
accept Bait the Beast | Mount Hyjal 68.7 46.8 | Fayran Elthas
do Bait the Beast | Mount Hyjal 69.2 24.0
turnin Trail Assist | Mount Hyjal 68.3 46.7 | Marn Euhorn
turnin Arch Absolution | Mount Hyjal 68.3 46.7 | Marn Euhorn
turnin Power Wash | Mount Hyjal 68.3 46.7 | Marn Euhorn
turnin Rootwork | Mount Hyjal 68.3 46.7 | Marn Euhorn
turnin Bait the Beast | Mount Hyjal 68.7 46.8 | Fayran Elthas
do Resupply | Mount Hyjal 43.9 37.8 ?
turnin Resupply | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
accept Avalanche of Corruption | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
do Avalanche of Corruption | Mount Hyjal 43.9 37.8 ?
turnin Avalanche of Corruption | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
accept Gathering Storm | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
turnin Gathering Storm | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
accept A Shaw Deal | Mount Hyjal 43.9 37.8 | Johun "Punchy" Dillas
turnin A Shaw Deal | Mount Hyjal 43.9 37.8 ?
]==] },
{ name = "Mount Hyjal 56-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Mount Hyjal (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: community guides (wowforeveraddon.com, bindonforever.com). Unverified.
accept A Rest Without Pain | Mount Hyjal 12.9 52.9 | Ortak Lomgok
accept Herbs for the Bruised and Weary | Mount Hyjal 12.9 52.9 | Ortak Lomgok
accept Now We're Cooking #97119 | Mount Hyjal 12.9 52.9 | Ortak Lomgok
accept Flags of Our Forebears | Mount Hyjal 13.8 53.1 | Kal'tinzan
accept Feathers in Flight #92609 | Mount Hyjal 13.8 54.8 | Zet'gan
accept Blight No More #95026 | Mount Hyjal 13.8 54.8 | Zet'gan
accept Anywhere But Here | Mount Hyjal 20.4 59.3 | Veteran of the Third War
accept Eyes of the Watchers | Mount Hyjal 18.8 62.0 | Eluneth
accept Beads for Brerufa | Mount Hyjal 20.6 71.7 | Brerufa
accept Balance Through Strength | Mount Hyjal 20.6 71.7 | Brerufa
accept Burrow Beetles | Mount Hyjal 21.1 78.5 | Dala Fairmaw
accept Herbs of the Hollow | Mount Hyjal 20.2 78.0 | Fennar Mossmane
accept Water of Hyjal #95273 | Mount Hyjal 20.2 78.0 | Fennar Mossmane
do Burrow Beetles | Mount Hyjal 21.5 78.5
accept Barkskin Beginnings | Mount Hyjal 21.8 79.0 | Elder Mistpaw
accept Burrow Bonding | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
accept Wicked Wisdom | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
accept The Dying God | Mount Hyjal 36.7 78.2 | Velician
do Balance Through Strength | Mount Hyjal 37.9 68.4
accept Barkskin Breakout | Mount Hyjal 31.5 58.6 | Barkskin Matriarch
do Barkskin Breakout | Mount Hyjal 30.2 58.0
turnin Barkskin Breakout | Mount Hyjal 31.5 58.6 | Barkskin Matriarch
accept Open Season | Mount Hyjal 31.5 58.6 | Barkskin Matriarch
accept Sacred Refreshment | Mount Hyjal 32.9 54.4 | Galvinquam Leafsyre
do Blight No More #95026 | Mount Hyjal 23.6 52.9
do Eyes of the Watchers | Mount Hyjal 24.6 53.1
turnin Eyes of the Watchers | Mount Hyjal 18.8 62.0 | Eluneth
turnin Blight No More #95026 | Mount Hyjal 13.8 54.8 | Zet'gan
accept Leather for Inclement Weather | Mount Hyjal 13.8 54.8 | Zet'gan
turnin Now We're Cooking #97119 | Mount Hyjal 12.9 52.9 | Ortak Lomgok
turnin Anywhere But Here | Mount Hyjal 8.8 46.5 | Embroidered Scabbard
accept Battle Recall | Mount Hyjal 8.8 46.5 | Embroidered Scabbard
accept Kits and Cats | Mount Hyjal 31.3 50.3 | Shalla'kal
do Herbs for the Bruised and Weary | Mount Hyjal 32.0 45.0
do Kits and Cats | Mount Hyjal 38.5 47.3
accept Past Wing and Claw | Mount Hyjal 42.1 52.1 | Lisbael Highfeather
turnin Kits and Cats | Mount Hyjal 31.3 50.3 | Shalla'kal
accept Fetid Corruption | Mount Hyjal 48.5 56.3 | Corrupted Growth
do Fetid Corruption | Mount Hyjal 48.5 56.3
turnin Past Wing and Claw | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
turnin Fetid Corruption | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
accept Highfeather Helper | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
accept Tarnished Treasures | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
do Highfeather Helper | Mount Hyjal 51.5 58.3
do Tarnished Treasures | Mount Hyjal 48.8 58.7
turnin Highfeather Helper | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
turnin Tarnished Treasures | Mount Hyjal 54.5 63.9 | Phoebe Highfeather
accept Spear of the Skylord | Mount Hyjal 54.3 64.0 | Skylord Omnuron
accept Kindling, Kinda | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
do Kindling, Kinda | Mount Hyjal 64.0 69.4
turnin Kindling, Kinda | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
accept Premiere Parts | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
do Spear of the Skylord | Mount Hyjal 50.8 58.0
turnin Spear of the Skylord | Mount Hyjal 54.3 64.0 | Skylord Omnuron
accept Rubble Rummage | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
do Feathers in Flight #92609 | Mount Hyjal 73.7 77.9
turnin The Dying God | Mount Hyjal 48.3 85.7 | Curious Crow
accept A Curious Question | Mount Hyjal 48.3 85.7 | Curious Crow
turnin A Curious Question | Mount Hyjal 48.6 73.5 | Felflick
accept Taste of Ash | Mount Hyjal 48.6 73.5 | Felflick
do Taste of Ash | Mount Hyjal 49.3 69.5
turnin Taste of Ash | Mount Hyjal 48.6 73.5 | Felflick
accept Crystalline Collection | Mount Hyjal 48.6 73.5 | Felflick
do Crystalline Collection | Mount Hyjal 44.9 77.5
turnin Crystalline Collection | Mount Hyjal 48.6 73.5 | Felflick
accept A Revenge So Sweet | Mount Hyjal 48.6 73.5 | Felflick
do A Revenge So Sweet | Mount Hyjal 49.2 70.4
turnin A Revenge So Sweet | Mount Hyjal 48.6 73.5 | Felflick
accept The Hydra's Head | Mount Hyjal 48.6 73.5 | Felflick
do The Hydra's Head | Mount Hyjal 46.3 68.7
turnin The Hydra's Head | Mount Hyjal 48.6 73.5 | Felflick
accept A Fitting End | Mount Hyjal 48.6 73.5 | Felflick
do A Fitting End | Mount Hyjal 40.8 80.3
turnin A Fitting End | Mount Hyjal 40.8 80.3 | Bone Pile
accept Amalgamated Marrow | Mount Hyjal 40.8 80.3 | Bone Pile
do Amalgamated Marrow | Mount Hyjal 40.7 80.4
turnin Amalgamated Marrow | Mount Hyjal 48.6 73.5 | Felflick
accept A Revenge Now Bitter | Mount Hyjal 48.6 73.5 | Felflick
do A Revenge Now Bitter | Mount Hyjal 48.6 73.5
turnin A Revenge Now Bitter | Mount Hyjal 48.3 85.7 | Curious Crow
accept Notation, Notation, Notation | Mount Hyjal 48.3 85.7 | Curious Crow
do Notation, Notation, Notation | Mount Hyjal 49.3 69.5
turnin Notation, Notation, Notation | Mount Hyjal 48.3 85.7 | Curious Crow
accept A Prolific Source | Mount Hyjal 48.3 85.7 | Curious Crow
do A Prolific Source | Mount Hyjal 71.0 77.5
turnin A Prolific Source | Mount Hyjal 48.3 85.7 | Curious Crow
accept Prickly Pinecones | Mount Hyjal 48.3 85.7 | Curious Crow
do Prickly Pinecones | Mount Hyjal 48.6 87.3
turnin Prickly Pinecones | Mount Hyjal 48.3 85.7 | Curious Crow
accept The Experimental Method | Mount Hyjal 48.3 85.7 | Curious Crow
do The Experimental Method | Mount Hyjal 48.3 85.7 ?
turnin The Experimental Method | Mount Hyjal 48.3 85.7 | Curious Crow
accept The Western Post #94782 | Mount Hyjal 48.3 85.7 | Curious Crow
turnin Balance Through Strength | Mount Hyjal 20.6 71.7 | Brerufa
accept Of Friend and Fur | Mount Hyjal 20.6 71.7 | Brerufa
turnin Feathers in Flight #92609 | Mount Hyjal 13.8 54.8 | Zet'gan
turnin The Western Post #94782 | Mount Hyjal 13.8 54.8 | Zet'gan
accept Final Death #92592 | Mount Hyjal 13.8 54.8 | Zet'gan
accept Head Scratcher | Mount Hyjal 13.8 54.8 | Zet'gan
turnin Herbs for the Bruised and Weary | Mount Hyjal 12.9 52.9 | Ortak Lomgok
do Final Death #92592 | Mount Hyjal 26.4 55.2
accept Ends Meet | Mount Hyjal 27.5 50.9 | Veteran of the Third War
turnin Final Death #92592 | Mount Hyjal 13.8 54.8 | Zet'gan
accept To the Summit of Eternity #95248 | Mount Hyjal 13.8 54.8 | Zet'gan
do Head Scratcher | Mount Hyjal 35.0 72.4
turnin Head Scratcher | Mount Hyjal 13.8 54.8 | Zet'gan
do Leather for Inclement Weather | Mount Hyjal 13.8 54.8 ?
turnin Leather for Inclement Weather | Mount Hyjal 13.8 54.8 | Zet'gan
do A Rest Without Pain | Mount Hyjal 12.9 52.9 ?
turnin A Rest Without Pain | Mount Hyjal 12.9 52.9 ?
accept Siphoned Ephemeral Essence | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
accept Stemming the Demon Tide | Mount Hyjal 43.7 31.9 | Witherbeard
accept Blademaster's Bonfires | Mount Hyjal 49.3 32.6 | Yashiro
do Flags of Our Forebears | Mount Hyjal 50.8 34.2
do Rubble Rummage | Mount Hyjal 52.8 33.3
do Stemming the Demon Tide | Mount Hyjal 50.9 36.4
turnin Stemming the Demon Tide | Mount Hyjal 43.7 31.9 | Witherbeard
accept Tribal Colors | Mount Hyjal 61.6 41.5 | Troll Remains
do Siphoned Ephemeral Essence | Mount Hyjal 64.4 35.4
turnin To the Summit of Eternity #95248 | Mount Hyjal 69.0 50.0 | Thisalee Crow
accept A Thorn in the Paw | Mount Hyjal 68.8 50.6 | Tiala Whitemane
do A Thorn in the Paw | Mount Hyjal 74.7 40.3
turnin A Thorn in the Paw | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept A Thorny Solution | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin Rubble Rummage | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
accept Siegecraft | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
do Premiere Parts | Mount Hyjal 60.1 61.2 ?
turnin Premiere Parts | Mount Hyjal 60.1 61.2 | Nami
accept Cult Closure | Mount Hyjal 69.0 50.0 | Thisalee Crow
do Cult Closure | Mount Hyjal 72.3 40.4
turnin Cult Closure | Mount Hyjal 69.0 50.0 | Thisalee Crow
accept Memory Mist | Mount Hyjal 69.0 50.0 | Thisalee Crow
do Memory Mist | Mount Hyjal 69.0 50.0 ?
turnin Memory Mist | Mount Hyjal 69.0 50.0 | Thisalee Crow
accept Return to Jereman | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin Return to Jereman | Mount Hyjal 41.1 45.2 | Jereman
turnin Siphoned Ephemeral Essence | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
accept Drawing Down the Malevolent | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
do Drawing Down the Malevolent | Mount Hyjal 58.5 33.2
accept Maerion's Misery | Mount Hyjal 63.4 26.1 | Maerion Thaelemaches
do Maerion's Misery | Mount Hyjal 64.4 35.4
turnin Maerion's Misery | Mount Hyjal 63.4 26.1 | Maerion Thaelemaches
accept Blind Vengeance | Mount Hyjal 63.4 26.1 | Maerion Thaelemaches
turnin Drawing Down the Malevolent | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
accept As the Crow Flies | Mount Hyjal 43.8 32.2 | Elaena Moonwhisper
turnin As the Crow Flies | Mount Hyjal 69.0 50.0 | Thisalee Crow
accept Summit Sentries | Mount Hyjal 68.8 50.6 | Tiala Whitemane
do A Thorny Solution | Mount Hyjal 68.8 50.6 ?
turnin A Thorny Solution | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Mending Communications | Mount Hyjal 70.9 51.5 | Sebelia
turnin Mending Communications | Mount Hyjal 70.9 51.5 ?
accept Blackthorne Blackout | Mount Hyjal 70.7 51.2 | Rhylin Stonethorn
do Blackthorne Blackout | Mount Hyjal 76.2 31.2
turnin Blackthorne Blackout | Mount Hyjal 70.7 51.2 | Rhylin Stonethorn
accept Twisted Tools | Mount Hyjal 68.9 48.4 | Toron Rockhoof
do Twisted Tools | Mount Hyjal 72.3 40.4
turnin Twisted Tools | Mount Hyjal 68.9 48.4 | Toron Rockhoof
accept Cleansing Winds | Mount Hyjal 68.3 46.7 | Marn Euhorn
do Summit Sentries | Mount Hyjal 68.8 50.6 ?
turnin Summit Sentries | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Power Wash | Mount Hyjal 68.3 46.7 | Marn Euhorn
do Power Wash | Mount Hyjal 68.3 46.7 ?
turnin Power Wash | Mount Hyjal 68.3 46.7 | Marn Euhorn
accept Challenger of the Gods | Mount Hyjal 76.9 35.5 | Bookshelf
turnin Challenger of the Gods | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Farsight Guided | Mount Hyjal 79.9 70.7 | Thark Gorax
do Farsight Guided | Mount Hyjal 79.9 70.7 ?
do Cleansing Winds | Mount Hyjal 36.5 66.8
turnin Tribal Colors | Mount Hyjal 13.8 54.8 | Zet'gan
accept Wrap Return | Mount Hyjal 13.8 54.8 | Zet'gan
turnin Wrap Return | Mount Hyjal 13.8 54.8 ?
turnin Flags of Our Forebears | Mount Hyjal 13.8 53.1 | Kal'tinzan
turnin Farsight Guided | Mount Hyjal 12.9 52.9 | Ortak Lomgok
do Battle Recall | Mount Hyjal 8.8 46.5 ?
turnin Battle Recall | Mount Hyjal 8.8 46.5 | Veteran of the Third War
accept Lifted by Legacy | Mount Hyjal 8.8 46.5 | Veteran of the Third War
accept Wake Memories | Mount Hyjal 8.8 46.5 | Veteran of the Third War
turnin Lifted by Legacy | Mount Hyjal 8.8 46.5 ?
turnin Wake Memories | Mount Hyjal 8.8 46.5 ?
do Ends Meet | Mount Hyjal 27.5 50.9 ?
turnin Ends Meet | Mount Hyjal 27.5 50.9 | Veteran of the Third War
accept Soldier's Solace | Mount Hyjal 27.5 50.9 | Veteran of the Third War
do Soldier's Solace | Mount Hyjal 27.5 50.9 ?
turnin Soldier's Solace | Mount Hyjal 29.0 52.8 | Battle Cache
do Sacred Refreshment | Mount Hyjal 32.9 54.4 ?
turnin Sacred Refreshment | Mount Hyjal 32.9 54.4 | Galvinquam Leafsyre
accept Trail Assist | Mount Hyjal 32.9 54.4 | Galvinquam Leafsyre
do Open Season | Mount Hyjal 31.5 58.6 ?
turnin Open Season | Mount Hyjal 20.6 71.7 | Brerufa
do Beads for Brerufa | Mount Hyjal 20.6 71.7 ?
turnin Beads for Brerufa | Mount Hyjal 20.6 71.7 ?
do Of Friend and Fur | Mount Hyjal 20.6 71.7 ?
turnin Of Friend and Fur | Mount Hyjal 21.1 80.2 | Osi Mistpaw
accept Sweetpaw Jam | Mount Hyjal 21.1 80.2 | Osi Mistpaw
do Sweetpaw Jam | Mount Hyjal 30.3 76.6
turnin Sweetpaw Jam | Mount Hyjal 21.1 80.2 | Osi Mistpaw
accept Meet the Elders | Mount Hyjal 21.1 80.2 | Osi Mistpaw
do Meet the Elders | Mount Hyjal 21.8 79.4
turnin Meet the Elders | Mount Hyjal 21.8 79.0 | Elder Mistpaw
accept Barkbound Blessings | Mount Hyjal 20.8 79.8 | Suma Mossmane
accept Deal Dread to Deadwood | Mount Hyjal 21.8 79.0 | Elder Mistpaw
accept Windswept Wards | Mount Hyjal 18.5 78.6 | Thobon Sapclaw
do Barkbound Blessings | Mount Hyjal 31.2 78.9
do Deal Dread to Deadwood | Mount Hyjal 33.1 69.8
do Windswept Wards | Mount Hyjal 51.3 58.3
accept Leaves to Ligatures | Mount Hyjal 54.0 84.4 | Hyacinth
accept Rub Some Dirt In It | Mount Hyjal 54.0 84.4 | Hyacinth
accept Celastrus the Bitter | Mount Hyjal 54.8 84.6 | Thylaen
do Rub Some Dirt In It | Mount Hyjal 61.2 83.2
do Celastrus the Bitter | Mount Hyjal 65.6 72.5
do Leaves to Ligatures | Mount Hyjal 64.0 69.4
accept One Person's Trash | Mount Hyjal 75.3 77.4 | Loose Cog
accept Hope for Hatchlings | Mount Hyjal 73.3 81.9 | Ketharas
do Hope for Hatchlings | Mount Hyjal 76.9 74.1
turnin Hope for Hatchlings | Mount Hyjal 73.3 81.9 | Ketharas
accept Seeds for a New Season | Mount Hyjal 73.3 81.9 | Ketharas
do Seeds for a New Season | Mount Hyjal 77.3 73.4
turnin Seeds for a New Season | Mount Hyjal 73.3 81.9 | Ketharas
accept Violence Into Verdure | Mount Hyjal 73.3 81.9 | Ketharas
turnin Rub Some Dirt In It | Mount Hyjal 54.0 84.4 | Hyacinth
turnin Celastrus the Bitter | Mount Hyjal 54.8 84.6 | Thylaen
turnin Leaves to Ligatures | Mount Hyjal 54.0 84.4 | Hyacinth
accept Bark Bite | Mount Hyjal 54.0 84.4 | Hyacinth
do Bark Bite | Mount Hyjal 53.3 84.3
turnin Bark Bite | Mount Hyjal 53.3 84.3 | Fraxinus
accept Fine Feathered Friend | Mount Hyjal 53.3 84.3 | Fraxinus
accept The Dying Ancients | Mount Hyjal 53.3 84.3 | Fraxinus
turnin Fine Feathered Friend | Mount Hyjal 48.3 85.7 | Curious Crow
accept Aid from Moonglade | Mount Hyjal 73.3 81.9 | Ketharas
accept Taking to New Heights | Mount Hyjal 73.3 81.9 | Ketharas
turnin Taking to New Heights | Mount Hyjal 54.3 64.0 | Skylord Omnuron
accept A Bit of the Sky | Mount Hyjal 54.3 64.0 | Skylord Omnuron
do A Bit of the Sky | Mount Hyjal 47.8 59.5
turnin Cleansing Winds | Mount Hyjal 68.3 46.7 | Marn Euhorn
turnin Trail Assist | Mount Hyjal 68.3 46.7 | Marn Euhorn
accept Arch Absolution | Mount Hyjal 68.3 46.7 | Marn Euhorn
accept Rootwork | Mount Hyjal 68.3 46.7 | Marn Euhorn
do Rootwork | Mount Hyjal 68.3 46.7 ?
turnin A Bit of the Sky | Mount Hyjal 73.3 81.9 | Ketharas
accept The Capricious Corvid | Mount Hyjal 73.3 81.9 | Ketharas
do Violence Into Verdure | Mount Hyjal 73.3 81.9 ?
do Aid from Moonglade | Mount Hyjal 73.3 81.9 ?
turnin Aid from Moonglade | Mount Hyjal 73.3 81.9 ?
do One Person's Trash | Mount Hyjal 75.3 77.4 ?
turnin One Person's Trash | Mount Hyjal 73.3 81.9 | Ketharas
accept The Bounty of Nature | Mount Hyjal 73.3 81.9 | Ketharas
accept Woods Workshop | Mount Hyjal 73.3 81.9 | Ketharas
do The Bounty of Nature | Mount Hyjal 77.0 74.1
turnin Violence Into Verdure | Mount Hyjal 73.3 81.9 | Ketharas
turnin The Bounty of Nature | Mount Hyjal 73.3 81.9 | Ketharas
accept Rites of Respect | Mount Hyjal 73.3 81.9 | Ketharas
do Rites of Respect | Mount Hyjal 73.3 81.9 ?
turnin Rites of Respect | Mount Hyjal 73.3 81.9 | Ketharas
accept Ancient Allies | Mount Hyjal 73.3 81.9 | Ketharas
turnin Ancient Allies | Mount Hyjal 53.3 84.3 | Fraxinus
turnin The Capricious Corvid | Mount Hyjal 48.3 85.7 | Curious Crow
accept Heading Up the Mountain | Mount Hyjal 48.3 85.7 | Curious Crow
do Heading Up the Mountain | Mount Hyjal 48.3 85.7 ?
do The Dying Ancients | Mount Hyjal 53.3 84.3 ?
turnin The Dying Ancients | Mount Hyjal 53.3 84.3 | Fraxinus
turnin Woods Workshop | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
do Siegecraft | Mount Hyjal 60.1 61.2 ?
turnin Siegecraft | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
accept Drum Up Trouble | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
do Drum Up Trouble | Mount Hyjal 60.5 62.6
turnin Drum Up Trouble | Mount Hyjal 60.1 61.2 | Kaylaena Springwhisper
accept Bait the Beast | Mount Hyjal 68.7 46.8 | Fayran Elthas
do Bait the Beast | Mount Hyjal 69.2 24.0
turnin Arch Absolution | Mount Hyjal 68.3 46.7 | Marn Euhorn
turnin Rootwork | Mount Hyjal 68.3 46.7 | Marn Euhorn
turnin Bait the Beast | Mount Hyjal 68.7 46.8 | Fayran Elthas
turnin Heading Up the Mountain | Mount Hyjal 41.1 45.2 | Jereman
accept Violent Venison | Mount Hyjal 41.1 45.2 | Jereman
accept The Balance of Life and Death | Mount Hyjal 41.1 45.2 | Jereman
accept A Clever Creature | Mount Hyjal 41.1 45.2 | Jereman
turnin Violent Venison | Mount Hyjal 28.7 43.0 | Kala'th
accept Prey and Predator | Mount Hyjal 28.7 43.0 | Kala'th
do Prey and Predator | Mount Hyjal 35.2 41.8
turnin Prey and Predator | Mount Hyjal 28.7 43.0 | Kala'th
turnin The Balance of Life and Death | Mount Hyjal 27.1 50.0 | Marrosis
accept Bone Sweet Bone | Mount Hyjal 27.1 50.0 | Marrosis
accept Stolen Life | Mount Hyjal 27.1 50.0 | Marrosis
do Bone Sweet Bone | Mount Hyjal 24.4 52.4
do Stolen Life | Mount Hyjal 24.6 53.8
turnin Bone Sweet Bone | Mount Hyjal 27.1 50.0 | Marrosis
turnin Windswept Wards | Mount Hyjal 18.5 78.6 | Thobon Sapclaw
turnin Burrow Beetles | Mount Hyjal 21.1 78.5 | Dala Fairmaw
turnin Barkbound Blessings | Mount Hyjal 20.8 79.8 | Suma Mossmane
turnin Deal Dread to Deadwood | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
do Burrow Bonding | Mount Hyjal 21.8 79.4 ?
turnin Burrow Bonding | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
do Wicked Wisdom | Mount Hyjal 21.8 79.4 ?
turnin Wicked Wisdom | Mount Hyjal 21.8 79.4 | Elder Pinespeaker
do Barkskin Beginnings | Mount Hyjal 21.8 79.0 ?
turnin Barkskin Beginnings | Mount Hyjal 21.8 79.0 | Elder Mistpaw
do Herbs of the Hollow | Mount Hyjal 20.2 78.0 ?
turnin Herbs of the Hollow | Mount Hyjal 20.2 78.0 | Fennar Mossmane
do Water of Hyjal #95273 | Mount Hyjal 20.2 78.0 ?
turnin Water of Hyjal #95273 | Mount Hyjal 20.2 78.0 | Fennar Mossmane
turnin A Clever Creature | Mount Hyjal 60.0 49.4 | Renalard
accept Ashes of the Legion Ascent | Mount Hyjal 60.0 49.4 | Renalard
accept To Outfox a Demon | Mount Hyjal 60.0 49.4 | Renalard
do To Outfox a Demon | Mount Hyjal 52.4 35.1
do Ashes of the Legion Ascent | Mount Hyjal 49.4 34.5
turnin To Outfox a Demon | Mount Hyjal 60.0 49.4 | Renalard
turnin Stolen Life | Mount Hyjal 73.3 81.9 | Ketharas
turnin Ashes of the Legion Ascent | Mount Hyjal 73.3 81.9 | Ketharas
accept The Staff of the Mountain | Mount Hyjal 73.3 81.9 | Ketharas
turnin The Staff of the Mountain | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Paying Back the Pact | Mount Hyjal 68.8 50.6 | Tiala Whitemane
do Paying Back the Pact | Mount Hyjal 68.8 50.6 ?
turnin Paying Back the Pact | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Ve'han's Fall | Mount Hyjal 68.8 50.6 | Tiala Whitemane
do Ve'han's Fall | Mount Hyjal 75.9 34.1
turnin Ve'han's Fall | Mount Hyjal 68.8 50.6 | Tiala Whitemane
accept Work Well Done | Mount Hyjal 68.8 50.6 | Tiala Whitemane
turnin Work Well Done | Mount Hyjal 73.3 81.9 | Ketharas
do Blademaster's Bonfires | Mount Hyjal 49.3 32.6 ?
turnin Blademaster's Bonfires | Mount Hyjal 49.3 32.6 | Yashiro
accept Yashiro's Windwalk | Mount Hyjal 49.3 32.6 | Yashiro
do Yashiro's Windwalk | Mount Hyjal 61.5 31.7
turnin Yashiro's Windwalk | Mount Hyjal 49.3 32.6 | Yashiro
do Blind Vengeance | Mount Hyjal 63.4 26.1 ?
turnin Blind Vengeance | Mount Hyjal 63.4 26.1 | Maerion Thaelemaches
]==] },
{ name = "Durotar 1-45 quests (Horde)", faction = "H", text = [==[
# Zone guide for Durotar (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Your Place In The World | Durotar 43.3 68.5 | Kaltunk
accept Cutting Teeth | Durotar 42.1 68.3 | Gornek
accept Vile Familiars #1485 | Durotar 42.6 69.0 | Ruzan
do Cutting Teeth | Durotar 45.2 70.5
accept A Peon's Burden | Durotar 52.1 68.3 | Ukor
accept Sarkoth #790 | Durotar 40.6 62.6 | Hana'zua
do Sarkoth #790 | Durotar 40.5 66.8
do Vile Familiars #1485 | Durotar 46.2 56.1
turnin Sarkoth #790 | Durotar 40.6 62.6 | Hana'zua
accept Sarkoth #804 | Durotar 40.6 62.6 | Hana'zua
turnin Cutting Teeth | Durotar 42.1 68.3 | Gornek
turnin Vile Familiars #1485 | Durotar 42.6 69.0 | Ruzan
accept Encrypted Parchment | Durotar 42.1 68.3 | Gornek
accept Encrypted Tablet | Durotar 42.1 68.3 | Gornek
accept Etched Parchment | Durotar 42.1 68.3 | Gornek
accept Etched Tablet | Durotar 42.1 68.3 | Gornek
accept Glyphic Tablet | Durotar 42.1 68.3 | Gornek
accept Hallowed Tablet | Durotar 42.1 68.3 | Gornek
accept Rune-Inscribed Parchment | Durotar 42.1 68.3 | Gornek
accept Rune-Inscribed Tablet | Durotar 42.1 68.3 | Gornek
accept Simple Parchment | Durotar 42.1 68.3 | Gornek
accept Simple Tablet | Durotar 42.1 68.3 | Gornek
accept Tainted Parchment | Durotar 42.1 68.3 | Gornek
accept Galgar's Cactus Apple Surprise | Durotar 42.7 67.2 | Galgar
accept Sting of the Scorpid | Durotar 42.1 68.3 | Gornek
accept Vile Familiars #1499 | Durotar 42.6 69.0 | Ruzan
do Sting of the Scorpid | Durotar 40.5 66.8
do Galgar's Cactus Apple Surprise | Durotar 42.0 66.1
turnin Galgar's Cactus Apple Surprise | Durotar 42.7 67.2 | Galgar
accept Lazy Peons | Durotar 44.6 68.6 | Foreman Thazz'ril
do Lazy Peons | Durotar 43.9 57.8
accept The Admiral's Orders #831 | Durotar 52.0 43.5 | Gar'Thok
accept Vanquish the Betrayers | Durotar 52.0 43.5 | Gar'Thok
do Vanquish the Betrayers | Durotar 57.1 53.1
turnin Vanquish the Betrayers | Durotar 52.0 43.5 | Gar'Thok
accept From The Wreckage.... | Durotar 52.0 43.5 | Gar'Thok
do From The Wreckage.... | Durotar 64.8 53.6
turnin Lazy Peons | Durotar 44.6 68.6 | Foreman Thazz'ril
accept Thazz'ril's Pick | Durotar 44.6 68.6 | Foreman Thazz'ril
turnin Etched Parchment | Durotar 42.8 69.3 | Jen'shan
turnin Etched Tablet | Durotar 42.8 69.3 | Jen'shan
turnin Glyphic Tablet | Durotar 42.5 69.0 | Mai'ah
turnin Hallowed Tablet | Durotar 42.4 68.8 | Ken'jai
turnin Rune-Inscribed Parchment | Durotar 42.4 69.0 | Shikrik
turnin Rune-Inscribed Tablet | Durotar 42.4 69.0 | Shikrik
turnin Simple Parchment | Durotar 42.9 69.4 | Frang
turnin Simple Tablet | Durotar 42.9 69.4 | Frang
turnin Vile Familiars #1499 | Durotar 42.8 69.2 | Zureetha Fargaze
accept Call of Earth #1516 | Durotar 42.4 69.2 | Canaga Earthcaller
accept Earth Sapta #1463 | Durotar 42.4 69.2 | Canaga Earthcaller
accept In Favor of Spirituality | Durotar 42.4 68.8 | Ken'jai
accept Vile Familiars #792 | Durotar 42.8 69.2 | Zureetha Fargaze
accept Burning Blade Medallion | Durotar 42.8 69.2 | Zureetha Fargaze
turnin Earth Sapta #1463 | Durotar 42.4 69.2 | Canaga Earthcaller
turnin Tainted Parchment | Durotar 40.6 68.5 | Nartok
do Vile Familiars #792 | Durotar 46.2 56.1
do Thazz'ril's Pick | Durotar 43.7 53.8
do Burning Blade Medallion | Durotar 42.7 53.0
do Call of Earth #1516 | Durotar 43.0 52.1
accept Carry Your Weight | Durotar 49.9 40.4 | Furl Scornbrow
turnin In Favor of Spirituality | Durotar 54.3 42.9 | Tai'jin
accept Garments of Spirituality | Durotar 54.3 42.9 | Tai'jin
do Garments of Spirituality | Durotar 53.1 46.5
turnin Garments of Spirituality | Durotar 54.3 42.9 | Tai'jin
accept Thwarting Kolkar Aggression | Durotar 54.2 73.3 | Lar Prowltusk
accept A Solvent Spirit | Durotar 55.9 74.4 | Master Vornal
accept Report to Orgnil | Durotar 56.0 74.7 | Master Gadrin
accept Practical Prey | Durotar 56.0 73.9 | Vel'rin Fang
accept Minshina's Skull | Durotar 56.0 74.7 | Master Gadrin
accept Zalazane | Durotar 56.0 74.7 | Master Gadrin
do Carry Your Weight | Durotar 51.3 79.3
do Thwarting Kolkar Aggression | Durotar 49.8 81.3
do Practical Prey | Durotar 64.7 81.0
do Zalazane | Durotar 67.8 83.5
do Minshina's Skull | Durotar 67.4 87.8
turnin Thwarting Kolkar Aggression | Durotar 54.2 73.3 | Lar Prowltusk
turnin Thazz'ril's Pick | Durotar 44.6 68.6 | Foreman Thazz'ril
turnin Burning Blade Medallion | Durotar 42.8 69.2 | Zureetha Fargaze
turnin Call of Earth #1516 | Durotar 42.4 69.2 | Canaga Earthcaller
accept Call of Earth #1517 | Durotar 42.4 69.2 | Canaga Earthcaller
accept Report to Sen'jin Village | Durotar 42.8 69.2 | Zureetha Fargaze
turnin Call of Earth #1517 | Durotar 44.0 76.2 | Minor Manifestation of Earth
accept Call of Earth #1518 | Durotar 44.0 76.2 | Minor Manifestation of Earth
turnin Call of Earth #1518 | Durotar 42.4 69.2 | Canaga Earthcaller
accept Call of Earth #1521 | Durotar 44.0 76.2 | Minor Manifestation of Earth
do A Solvent Spirit | Durotar 65.2 49.8
turnin Report to Orgnil | Durotar 52.2 43.2 | Orgnil Soulscar
accept Break a Few Eggs | Durotar 51.1 42.4 | Cook Torka
accept Encroachment | Durotar 52.0 43.5 | Gar'Thok
accept Dark Storms | Durotar 52.2 43.2 | Orgnil Soulscar
do Encroachment | Durotar 44.0 49.6
turnin From The Wreckage.... | Durotar 52.0 43.5 | Gar'Thok
turnin Encroachment | Durotar 52.0 43.5 | Gar'Thok
turnin Carry Your Weight | Durotar 49.9 40.4 | Furl Scornbrow
accept Lost But Not Forgotten | Durotar 43.1 30.2 | Misha Tor'kren
do Dark Storms | Durotar 42.1 26.7
accept Winds in the Desert | Durotar 46.4 22.9 | Rezlak
accept Need for a Cure | Durotar 41.5 18.6 | Rhinag
turnin Need for a Cure | Durotar 41.5 18.6 | Rhinag
do Winds in the Desert | Durotar 48.1 34.4
do Lost But Not Forgotten | Durotar 34.3 48.1
turnin Dark Storms | Durotar 52.2 43.2 | Orgnil Soulscar
accept Margoz | Durotar 52.2 43.2 | Orgnil Soulscar
turnin Lost But Not Forgotten | Durotar 43.1 30.2 | Misha Tor'kren
turnin Winds in the Desert | Durotar 46.4 22.9 | Rezlak
accept Securing the Lines | Durotar 46.4 22.9 | Rezlak
do Securing the Lines | Durotar 51.8 23.8
turnin Securing the Lines | Durotar 46.4 22.9 | Rezlak
turnin Margoz | Durotar 56.4 20.0 | Margoz
accept Skull Rock | Durotar 56.4 20.0 | Margoz
do Skull Rock | Durotar 53.2 29.1
turnin Skull Rock | Durotar 56.4 20.0 | Margoz
accept Neeru Fireblade | Durotar 56.4 20.0 | Margoz
do Break a Few Eggs | Durotar 64.9 82.4
turnin Practical Prey | Durotar 56.0 73.9 | Vel'rin Fang
turnin Zalazane | Durotar 56.0 74.7 | Master Gadrin
turnin Minshina's Skull | Durotar 56.0 74.7 | Master Gadrin
turnin A Solvent Spirit | Durotar 55.9 74.4 | Master Vornal
turnin A Peon's Burden | Durotar 51.5 41.6 | Innkeeper Grosk
turnin Break a Few Eggs | Durotar 51.1 42.4 | Cook Torka
accept Taming the Beast #6062 | Durotar 51.8 43.5 | Thotar
accept The Hunter's Path #6067 | Durotar 51.8 43.5 | Thotar
accept Therzok | Durotar 52.0 43.7 | Kaplak
accept Conscript of the Horde | Durotar 50.8 43.6 | Takrin Pathseeker
accept Call of Fire #2983 | Durotar 54.4 42.6 | Swart
accept Hex of Weakness #5655 | Durotar 54.3 42.9 | Tai'jin
accept Touch of Weakness #5660 | Durotar 54.3 42.9 | Tai'jin
accept Gan'rul's Summons | Durotar 54.4 41.3 | Ophek
turnin Taming the Beast #6062 | Durotar 51.8 43.5 | Thotar
accept Taming the Beast #6083 | Durotar 51.8 43.5 | Thotar
turnin Taming the Beast #6083 | Durotar 51.8 43.5 | Thotar
accept Taming the Beast #6082 | Durotar 51.8 43.5 | Thotar
turnin Taming the Beast #6082 | Durotar 51.8 43.5 | Thotar
accept Training the Beast #6081 | Durotar 51.8 43.5 | Thotar
accept Fire Sapta | Durotar 38.6 59.0 | Telf Joolam
turnin Report to Sen'jin Village | Durotar 56.0 74.7 | Master Gadrin
accept Ju-Ju Heaps | Durotar 56.3 75.1 | Un'Thuwa
do Ju-Ju Heaps | Durotar 67.0 87.8
turnin Your Place In The World | Durotar 42.1 68.3 | Gornek
turnin Sarkoth #804 | Durotar 42.1 68.3 | Gornek
turnin Encrypted Parchment | Durotar 41.3 68.0 | Rwag
turnin Encrypted Tablet | Durotar 41.3 68.0 | Rwag
turnin Sting of the Scorpid | Durotar 42.1 68.3 | Gornek
turnin Vile Familiars #792 | Durotar 42.8 69.2 | Zureetha Fargaze
accept Hex of Weakness #5657 | Durotar 42.4 68.8 | Ken'jai
accept The Hunter's Path #6068 | Durotar 42.8 69.3 | Jen'shan
accept Call of Fire #1525 | Durotar 38.6 59.0 | Telf Joolam
do Call of Fire #1525 | The Barrens 54.4 25.0
turnin Fire Sapta | Durotar 38.6 59.0 | Telf Joolam
turnin Call of Fire #1525 | Durotar 38.6 59.0 | Telf Joolam
accept Call of Fire #1526 | Durotar 38.6 59.0 | Telf Joolam
do Call of Fire #1526 | Durotar 38.7 58.3
turnin Call of Fire #1526 | Durotar 39.0 58.2 | Brazier of the Dormant Flame
accept Call of Fire #1527 | Durotar 39.0 58.2 | Brazier of the Dormant Flame
accept To Orgrimmar! | Durotar 52.0 43.7 | Kaplak
accept Call of Water #2985 | Durotar 54.4 42.6 | Swart
accept Satyr Hooves | Durotar 56.3 74.3 | Ula'elek
do Satyr Hooves | Ashenvale 78.3 43.7
turnin Satyr Hooves | Durotar 56.3 74.3 | Ula'elek
accept Brutal Gauntlets | Durotar 56.3 74.3 | Ula'elek
turnin Brutal Gauntlets | Durotar 56.3 74.3 | Ula'elek
accept The Spider God | Durotar 56.0 74.7 | Master Gadrin
turnin The Spider God | Durotar 56.0 74.7 | Master Gadrin
accept Summoning Shadra | Durotar 56.0 74.7 | Master Gadrin
accept Incoming Gumdrop #8358 | Durotar 56.1 74.2 | Kali Remik
turnin The Hunter's Path #6068 | Durotar 51.8 43.5 | Thotar
accept Runetotem the Elder | Durotar 53.2 43.7 | Elder Runetotem
turnin Runetotem the Elder | Durotar 53.2 43.7 | Elder Runetotem
accept Honoring a Hero #8150 | Durotar 46.1 13.8 | Javnir Nashak
turnin Honoring a Hero #8150 | Durotar 46.1 13.8 | Javnir Nashak
turnin Incoming Gumdrop #8358 | Durotar 56.1 74.2 | Kali Remik
turnin Ju-Ju Heaps | Durotar 56.3 75.1 | Un'Thuwa
accept Ivory Raptor Replacement | Durotar 55.2 75.6 | Zjolnir
accept Red Raptor Replacement | Durotar 55.2 75.6 | Zjolnir
turnin Ivory Raptor Replacement | Durotar 55.2 75.6 | Zjolnir
turnin Red Raptor Replacement | Durotar 55.2 75.6 | Zjolnir
# Turned in outside Durotar: on your way out of the zone.
turnin Call of Earth #1521 | Mulgore 44.4 76.8 | Seer Ravenfeather
turnin The Admiral's Orders #831 | Orgrimmar 32.3 35.8 | Nazgrel
turnin The Hunter's Path #6067 | Mulgore 46.9 59.6 | Yaw Sharpmane
turnin Therzok | Orgrimmar 42.7 53.6 | Therzok
turnin Call of Fire #2983 | The Barrens 56.0 19.9 | Kranal Fiss
turnin Hex of Weakness #5655 | Orgrimmar 35.6 87.8 | Ur'kyo
turnin Touch of Weakness #5660 | Undercity 49.3 17.1 | Aelthalyste
turnin Gan'rul's Summons | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
turnin Training the Beast #6081 | Orgrimmar 66.0 18.5 | Ormak Grimshot
turnin Hex of Weakness #5657 | Orgrimmar 35.6 87.8 | Ur'kyo
turnin Neeru Fireblade | Orgrimmar 49.5 50.6 | Neeru Fireblade
turnin Conscript of the Horde | The Barrens 62.3 19.4 | Kargal Battlescar
turnin Call of Fire #1527 | The Barrens 56.0 19.9 | Kranal Fiss
turnin To Orgrimmar! | Orgrimmar 43.0 53.7 | Shenthul
turnin Call of Water #2985 | The Barrens 65.8 43.8 | Islen Waterseer
turnin Summoning Shadra | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
]==] },
{ name = "Mulgore 1-12 quests (Horde)", faction = "H", text = [==[
# Zone guide for Mulgore (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Sharing the Land | Mulgore 46.7 63.4 | Baine Bloodhoof
do Sharing the Land | Mulgore 46.5 72.8
accept A Humble Task #752 | Mulgore 43.9 76.7 | Chief Hawkwind
accept The Hunt Begins | Mulgore 44.5 77.5 | Grull Hawkwind
accept A Task Unfinished | Mulgore 39.2 81.2 | Antur Fallow
do The Hunt Begins | Mulgore 49.4 85.8
turnin A Humble Task #752 | Mulgore 48.8 80.9 | Greatmother Hawkwind
accept A Humble Task #753 | Mulgore 48.8 80.9 | Greatmother Hawkwind
do A Humble Task #753 | Mulgore 49.0 81.3
turnin The Hunt Begins | Mulgore 44.5 77.5 | Grull Hawkwind
turnin A Humble Task #753 | Mulgore 43.9 76.7 | Chief Hawkwind
accept Etched Note | Mulgore 44.5 77.5 | Grull Hawkwind
accept Rune-Inscribed Note | Mulgore 44.5 77.5 | Grull Hawkwind
accept Simple Note | Mulgore 44.5 77.5 | Grull Hawkwind
accept Verdant Note | Mulgore 44.5 77.5 | Grull Hawkwind
accept Rites of the Earthmother #755 | Mulgore 43.9 76.7 | Chief Hawkwind
accept The Hunt Continues | Mulgore 44.5 77.5 | Grull Hawkwind
do The Hunt Continues | Mulgore 53.6 91.7
turnin Rites of the Earthmother #755 | Mulgore 42.5 90.1 | Seer Graytongue
accept Rite of Strength | Mulgore 42.5 90.1 | Seer Graytongue
do Rite of Strength | Mulgore 55.2 81.4
turnin The Hunt Continues | Mulgore 44.5 77.5 | Grull Hawkwind
turnin Rite of Strength | Mulgore 43.9 76.7 | Chief Hawkwind
accept The Battleboars | Mulgore 44.5 77.5 | Grull Hawkwind
accept Break Sharptusk! | Mulgore 44.2 77.0 | Brave Windfeather
accept Rites of the Earthmother #763 | Mulgore 43.9 76.7 | Chief Hawkwind
do The Battleboars | Mulgore 61.8 78.2
do Break Sharptusk! | Mulgore 61.0 78.0
turnin Rites of the Earthmother #763 | Mulgore 46.7 63.4 | Baine Bloodhoof
accept Rite of Vision #767 | Mulgore 46.7 63.4 | Baine Bloodhoof
turnin Rite of Vision #767 | Mulgore 46.9 61.2 | Zarlman Two-Moons
accept Rite of Vision #771 | Mulgore 46.9 61.2 | Zarlman Two-Moons
accept Poison Water | Mulgore 47.5 63.6 | Mull Thunderhorn
accept Swoop Hunting | Mulgore 47.7 62.7 | Harken Windtotem
do Rite of Vision #771 | Mulgore 43.9 50.4
do Swoop Hunting | Mulgore 52.8 44.4
turnin Rite of Vision #771 | Mulgore 46.9 61.2 | Zarlman Two-Moons
accept Rite of Vision #772 | Mulgore 46.9 61.2 | Zarlman Two-Moons
accept Call of Earth #1519 | Mulgore 44.4 76.8 | Seer Ravenfeather
accept Earth Sapta #1462 | Mulgore 44.4 76.8 | Seer Ravenfeather
do Poison Water | Mulgore 35.6 74.5
do Call of Earth #1519 | Mulgore 62.2 78.1
turnin Call of Earth #1519 | Mulgore 44.4 76.8 | Seer Ravenfeather
accept Call of Earth #1520 | Mulgore 44.4 76.8 | Seer Ravenfeather
turnin Poison Water | Mulgore 47.5 63.6 | Mull Thunderhorn
accept Winterhoof Cleansing | Mulgore 47.5 63.6 | Mull Thunderhorn
turnin Winterhoof Cleansing | Mulgore 47.5 63.6 | Mull Thunderhorn
accept Thunderhorn Totem | Mulgore 47.5 63.6 | Mull Thunderhorn
accept Dangers of the Windfury | Mulgore 46.5 64.9 | Ruul Eagletalon
accept Mazzranache | Mulgore 46.2 60.8 | Maur Raincaller
do Mazzranache | Mulgore 43.7 56.7
do Dangers of the Windfury | Mulgore 35.6 48.3
turnin Rite of Vision #772 | Mulgore 34.3 43.3 | Seer Wiserunner
accept Rite of Wisdom | Mulgore 34.3 43.3 | Seer Wiserunner
do Thunderhorn Totem | Mulgore 55.6 55.5
accept The Ravaged Caravan #749 | Mulgore 54.8 64.3 | Morin Cloudstalker
turnin Thunderhorn Totem | Mulgore 47.5 63.6 | Mull Thunderhorn
accept Thunderhorn Cleansing | Mulgore 47.5 63.6 | Mull Thunderhorn
turnin Thunderhorn Cleansing | Mulgore 47.5 63.6 | Mull Thunderhorn
accept Wildmane Totem | Mulgore 47.5 63.6 | Mull Thunderhorn
accept Dwarven Digging | Mulgore 46.7 63.4 | Baine Bloodhoof
turnin The Ravaged Caravan #749 | Mulgore 51.9 53.4 | Sealed Supply Crate
accept The Ravaged Caravan #751 | Mulgore 51.9 53.4 | Sealed Supply Crate
do Wildmane Totem | Mulgore 57.9 36.3
turnin Rite of Wisdom | Mulgore 58.3 30.7 | Ancestral Spirit
accept Journey into Thunder Bluff | Mulgore 58.3 30.7 | Ancestral Spirit
turnin The Ravaged Caravan #751 | Mulgore 54.8 64.3 | Morin Cloudstalker
accept The Venture Co. | Mulgore 54.8 64.3 | Morin Cloudstalker
accept Supervisor Fizsprocket | Mulgore 54.8 64.3 | Morin Cloudstalker
do Supervisor Fizsprocket | Mulgore 61.2 49.3
do The Venture Co. | Mulgore 58.0 46.4
turnin Supervisor Fizsprocket | Mulgore 54.8 64.3 | Morin Cloudstalker
turnin The Venture Co. | Mulgore 54.8 64.3 | Morin Cloudstalker
turnin Wildmane Totem | Mulgore 47.5 63.6 | Mull Thunderhorn
accept Wildmane Cleansing | Mulgore 47.5 63.6 | Mull Thunderhorn
accept A Sacred Burial | Mulgore 57.0 34.6 | Lorekeeper Raintotem
do A Sacred Burial | Mulgore 57.4 31.5
turnin A Sacred Burial | Mulgore 57.0 34.6 | Lorekeeper Raintotem
accept Taming the Beast #6061 | Mulgore 46.9 59.6 | Yaw Sharpmane
turnin Dwarven Digging | Mulgore 46.7 63.4 | Baine Bloodhoof
accept Call of Fire #2984 | Mulgore 47.4 62.5 | Narm Skychaser
accept Heeding the Call #5926 | Mulgore 47.5 63.0 | Gennia Runetotem
accept Hex of Weakness #5654 | Mulgore 46.2 62.3 | Var'jun
turnin Dangers of the Windfury | Mulgore 46.5 64.9 | Ruul Eagletalon
turnin A Task Unfinished | Mulgore 45.9 64.2 | Innkeeper Kauth
accept The Hunter's Way | Mulgore 46.0 63.4 | Skorn Whitecloud
accept Veteran Uzzek | Mulgore 48.4 63.7 | Krang Stonehoof
turnin Earth Sapta #1462 | Mulgore 44.4 76.8 | Seer Ravenfeather
accept The Hunter's Path #6066 | Mulgore 44.0 76.4 | Lanka Farshot
turnin Taming the Beast #6061 | Mulgore 46.9 59.6 | Yaw Sharpmane
accept Taming the Beast #6087 | Mulgore 46.9 59.6 | Yaw Sharpmane
turnin Taming the Beast #6087 | Mulgore 46.9 59.6 | Yaw Sharpmane
accept Taming the Beast #6088 | Mulgore 46.9 59.6 | Yaw Sharpmane
turnin Taming the Beast #6088 | Mulgore 46.9 59.6 | Yaw Sharpmane
accept Training the Beast #6089 | Mulgore 46.9 59.6 | Yaw Sharpmane
do The Hunter's Way | Mulgore 51.8 22.6
turnin Break Sharptusk! | Mulgore 44.2 77.0 | Brave Windfeather
turnin The Battleboars | Mulgore 44.5 77.5 | Grull Hawkwind
turnin Verdant Note | Mulgore 44.6 76.6 | Gart Mistrunner
turnin Simple Note | Mulgore 43.8 76.7 | Harutt Thunderhorn
turnin Rune-Inscribed Note | Mulgore 44.6 76.6 | Meela Dawnstrider
turnin Etched Note | Mulgore 44.0 76.4 | Lanka Farshot
accept Heeding the Call #5927 | Mulgore 44.6 76.6 | Gart Mistrunner
turnin Swoop Hunting | Mulgore 47.7 62.7 | Harken Windtotem
turnin Sharing the Land | Mulgore 46.7 63.4 | Baine Bloodhoof
turnin Wildmane Cleansing | Mulgore 47.5 63.6 | Mull Thunderhorn
accept Call of Water #2986 | Mulgore 47.4 62.5 | Narm Skychaser
accept Bloodhoof the Elder | Mulgore 47.5 57.8 | Elder Bloodhoof
turnin Bloodhoof the Elder | Mulgore 47.5 57.8 | Elder Bloodhoof
turnin The Hunter's Path #6066 | Mulgore 46.9 59.6 | Yaw Sharpmane
turnin Mazzranache | Mulgore 46.2 60.8 | Maur Raincaller
accept New Kodo - Green | Mulgore 46.6 62.1 | Harb Clawhoof
accept New Kodo - Teal | Mulgore 46.6 62.1 | Harb Clawhoof
turnin New Kodo - Green | Mulgore 46.6 62.1 | Harb Clawhoof
turnin New Kodo - Teal | Mulgore 46.6 62.1 | Harb Clawhoof
# Turned in outside Mulgore: on your way out of the zone.
turnin Call of Earth #1520 | Durotar 44.0 76.2 | Minor Manifestation of Earth
turnin Journey into Thunder Bluff | Thunder Bluff 60.3 51.7 | Cairne Bloodhoof
turnin Call of Fire #2984 | The Barrens 56.0 19.9 | Kranal Fiss
turnin Heeding the Call #5926 | Thunder Bluff 76.5 27.2 | Turak Runetotem
turnin Hex of Weakness #5654 | Orgrimmar 35.6 87.8 | Ur'kyo
turnin Veteran Uzzek | The Barrens 61.4 21.1 | Uzzek
turnin Training the Beast #6089 | Thunder Bluff 57.3 89.8 | Holt Thunderhorn
turnin The Hunter's Way | Thunder Bluff 61.5 80.9 | Melor Stonehoof
turnin Heeding the Call #5927 | Thunder Bluff 76.5 27.2 | Turak Runetotem
turnin Call of Water #2986 | The Barrens 65.8 43.8 | Islen Waterseer
]==] },
{ name = "The Barrens 14-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for The Barrens (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Samophlange #894 | The Barrens 63.0 37.2 | Sputtervalve
accept Southsea Freebooters | The Barrens 62.7 36.2 | Gazlowe
accept Root Samples | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept WANTED: Baron Longshore | The Barrens 62.6 37.5 | WANTED
do Southsea Freebooters | The Barrens 64.4 46.7
do WANTED: Baron Longshore | The Barrens 64.2 47.1
turnin Southsea Freebooters | The Barrens 62.7 36.2 | Gazlowe
accept The Missing Shipment #890 | The Barrens 62.7 36.2 | Gazlowe
turnin The Missing Shipment #890 | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
accept The Missing Shipment #892 | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
turnin The Missing Shipment #892 | The Barrens 62.7 36.2 | Gazlowe
accept Stolen Booty | The Barrens 62.7 36.2 | Gazlowe
accept Raptor Horns | The Barrens 62.4 37.6 | Mebok Mizzyrix
do Stolen Booty | The Barrens 62.6 49.6
do Raptor Horns | The Barrens 57.0 53.0
accept Deviate Hides | The Barrens 46.0 35.7 | Nalpak
do Deviate Hides | The Barrens 46.0 33.6
turnin Raptor Horns | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Miner's Fortune | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
accept Smart Drinks | The Barrens 62.4 37.6 | Mebok Mizzyrix
do Smart Drinks | The Barrens 47.6 32.6
accept Ignition | The Barrens 56.5 7.4 | Wizzlecrank's Shredder
do Ignition | The Barrens 56.3 8.6
do Miner's Fortune | The Barrens 60.2 3.5
turnin Ignition | The Barrens 56.5 7.4 | Wizzlecrank's Shredder
accept The Escape #863 | The Barrens 56.5 7.4 | Wizzlecrank's Shredder
turnin Samophlange #894 | The Barrens 52.4 11.6 | Control Console
accept Samophlange #900 | The Barrens 52.4 11.6 | Control Console
do Samophlange #900 | The Barrens 52.3 11.6
turnin Samophlange #900 | The Barrens 52.4 11.6 | Control Console
accept Samophlange #901 | The Barrens 52.4 11.6 | Control Console
do Samophlange #901 | The Barrens 52.8 10.4
turnin Samophlange #901 | The Barrens 52.4 11.6 | Control Console
accept Samophlange #902 | The Barrens 52.4 11.6 | Control Console
accept Trouble at the Docks | The Barrens 63.1 37.6 | Crane Operator Bigglefuzz
do Trouble at the Docks | The Barrens 45.7 33.6
accept Deepmoss Spider Eggs | The Barrens 62.4 37.6 | Mebok Mizzyrix
do Root Samples | Dun Morogh 46.8 41.2
do Deepmoss Spider Eggs | Stonetalon Mountains 61.0 64.1
accept Ziz Fizziks | The Barrens 63.0 37.2 | Sputtervalve
turnin Deviate Hides | The Barrens 46.0 35.7 | Nalpak
accept Deviate Eradication | The Barrens 46.0 35.7 | Ebru
turnin Deviate Eradication | The Barrens 46.0 35.7 | Ebru
accept Heartswood | The Barrens 49.3 57.1 | Takar the Seer
accept The Orb of Soran'ruk | The Barrens 49.3 57.2 | Doan Karhan
turnin The Orb of Soran'ruk | The Barrens 49.3 57.2 | Doan Karhan
do Heartswood | Ashenvale 31.8 31.5
accept In Nightmares #3370 | The Barrens 48.2 32.8 | Falla Sagewind
accept Blueleaf Tubers | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Further Instructions #1095 | The Barrens 63.0 37.2 | Sputtervalve
do Blueleaf Tubers | The Barrens 62.3 37.6
accept Passage to Booty Bay | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
accept The Binding #1795 | The Barrens 62.6 35.5 | Strahad Farsan
accept Tome of the Cabal #1758 | The Barrens 62.6 35.5 | Strahad Farsan
turnin The Binding #1795 | The Barrens 62.6 35.5 | Strahad Farsan
accept Goblin Sponsorship #1180 | The Barrens 62.7 36.2 | Gazlowe
accept The Affray | The Barrens 68.6 49.2 | Klannoc Macleod
turnin The Affray | The Barrens 68.6 49.2 | Klannoc Macleod
accept The Windwatcher | The Barrens 68.6 49.2 | Klannoc Macleod
accept A Host of Evil | The Barrens 49.0 94.9 | Myriam Moonsinger
do A Host of Evil | The Barrens 47.1 88.3
turnin A Host of Evil | The Barrens 49.0 94.9 | Myriam Moonsinger
turnin Deepmoss Spider Eggs | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Parts for Kravel | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
accept Components for the Enchanted Gold Bloodrobe #1796 | The Barrens 62.5 35.4 | Menara Voidrender
turnin Components for the Enchanted Gold Bloodrobe #1796 | The Barrens 62.5 35.4 | Menara Voidrender
accept Components for the Enchanted Gold Bloodrobe #4781 | The Barrens 62.5 35.4 | Menara Voidrender
do Components for the Enchanted Gold Bloodrobe #4781 | The Barrens 39.2 11.8
turnin Root Samples | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin Trouble at the Docks | The Barrens 63.1 37.6 | Crane Operator Bigglefuzz
turnin Smart Drinks | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin WANTED: Baron Longshore | The Barrens 62.7 36.2 | Gazlowe
turnin Stolen Booty | The Barrens 62.7 36.2 | Gazlowe
accept Components for the Enchanted Gold Bloodrobe #4783 | The Barrens 62.5 35.4 | Menara Voidrender
do Components for the Enchanted Gold Bloodrobe #4783 | Desolace 78.4 14.1
turnin Components for the Enchanted Gold Bloodrobe #4783 | The Barrens 62.5 35.4 | Menara Voidrender
accept Components for the Enchanted Gold Bloodrobe #4784 | The Barrens 62.5 35.4 | Menara Voidrender
do Components for the Enchanted Gold Bloodrobe #4784 | Arathi Highlands 25.6 28.5
turnin Components for the Enchanted Gold Bloodrobe #4784 | The Barrens 62.5 35.4 | Menara Voidrender
accept The Completed Robe | The Barrens 62.5 35.4 | Menara Voidrender
turnin The Completed Robe | The Barrens 62.5 35.4 | Menara Voidrender
accept Fragments of the Orb of Orahil | The Barrens 62.5 35.4 | Menara Voidrender
accept Shard of a Felhound | The Barrens 62.6 35.3 | Acolyte Wytula
accept Shard of an Infernal | The Barrens 62.6 35.2 | Acolyte Magaz
accept The Completed Orb of Dar'Orahil | The Barrens 62.5 35.4 | Menara Voidrender
accept The Completed Orb of Noh'Orahil | The Barrens 62.5 35.4 | Menara Voidrender
turnin The Completed Orb of Noh'Orahil | The Barrens 62.5 35.4 | Menara Voidrender
do Fragments of the Orb of Orahil | Desolace 80.3 77.0
accept Summon Felsteed #4490 | The Barrens 62.6 35.5 | Strahad Farsan
turnin Miner's Fortune | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
turnin The Escape #863 | The Barrens 63.0 37.2 | Sputtervalve
turnin Samophlange #902 | The Barrens 63.0 37.2 | Sputtervalve
turnin Blueleaf Tubers | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Gnome Engineering #3634 | The Barrens 62.7 36.3 | Tinkerwiz
accept Goblin Engineering #3633 | The Barrens 62.7 36.3 | Tinkerwiz
accept Membership Card Renewal #3646 | The Barrens 62.7 36.2 | Vazario Linkgrease
turnin Membership Card Renewal #3646 | The Barrens 62.7 36.2 | Vazario Linkgrease
accept Cleansed Water Returns to Felwood | The Barrens 65.8 43.8 | Islen Waterseer
accept Volcanic Activity | The Barrens 62.4 38.7 | Liv Rizzlefix
do Volcanic Activity | Un'Goro Crater 45.1 48.5
turnin Volcanic Activity | The Barrens 62.4 38.7 | Liv Rizzlefix
accept Mending Old Wounds | The Barrens 61.2 37.8 | Mupsi Shacklefridd
turnin Summon Felsteed #4490 | The Barrens 62.6 35.5 | Strahad Farsan
turnin The Completed Orb of Dar'Orahil | The Barrens 62.5 35.4 | Menara Voidrender
turnin Shard of an Infernal | The Barrens 62.5 35.4 | Menara Voidrender
turnin Shard of a Felhound | The Barrens 62.5 35.4 | Menara Voidrender
accept Windtotem the Elder | The Barrens 62.7 36.7 | Elder Windtotem
turnin Windtotem the Elder | The Barrens 62.7 36.7 | Elder Windtotem
accept Moonwarden the Elder | The Barrens 51.4 30.7 | Elder Moonwarden
turnin Moonwarden the Elder | The Barrens 51.4 30.7 | Elder Moonwarden
accept High Mountain the Elder | The Barrens 45.1 57.9 | Elder High Mountain
turnin High Mountain the Elder | The Barrens 45.1 57.9 | Elder High Mountain
do Mending Old Wounds | Duskwood 25.1 38.2
turnin Mending Old Wounds | The Barrens 61.2 37.8 | Mupsi Shacklefridd
# Turned in outside The Barrens: on your way out of the zone.
turnin Heartswood | Stormwind City 39.2 85.2 | Gakin the Darkbinder
turnin Ziz Fizziks | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
turnin In Nightmares #3370 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
turnin Further Instructions #1095 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
turnin Passage to Booty Bay | Stranglethorn Vale 27.4 74.1 | Caravaneer Ruzzgot
turnin Tome of the Cabal #1758 | Ironforge 74.2 9.4 | Krom Stoutarm
turnin The Windwatcher | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin Components for the Enchanted Gold Bloodrobe #4781 | Stranglethorn Vale 28.7 76.9 | Xizk Goodstitch
turnin Parts for Kravel | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Goblin Sponsorship #1180 | Stranglethorn Vale 26.4 73.6 | Wharfmaster Lozgil
turnin Fragments of the Orb of Orahil | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Gnome Engineering #3634 | Ironforge 69.6 50.3 | Tinkmaster Overspark
turnin Goblin Engineering #3633 | Tanaris 52.5 27.3 | Nixx Sprocketspring
turnin Cleansed Water Returns to Felwood | Felwood 51.2 82.1 | Greta Mosshoof
]==] },
{ name = "The Barrens 12-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for The Barrens (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Samophlange #894 | The Barrens 63.0 37.2 | Sputtervalve
accept Chen's Empty Keg #821 | The Barrens 62.3 38.4 | Brewmaster Drohn
accept Root Samples | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept WANTED: Baron Longshore | The Barrens 62.6 37.5 | WANTED
accept Southsea Freebooters | The Barrens 62.7 36.2 | Gazlowe
do WANTED: Baron Longshore | The Barrens 64.2 47.1
do Southsea Freebooters | The Barrens 64.4 46.7
accept Disrupt the Attacks | The Barrens 51.5 30.9 | Thork
accept Plainstrider Menace | The Barrens 52.2 31.0 | Sergra Darkthorn
accept The Forgotten Pools | The Barrens 52.3 31.9 | Tonga Runetotem
accept Harpy Raiders | The Barrens 51.6 30.9 | Darsok Swiftdagger
accept A Bundle of Hides | The Barrens 51.2 29.0 | Jahan Hawkwing
accept Meats to Orgrimmar | The Barrens 52.6 29.8 | Zargh
accept Wharfmaster Dizzywig #1492 | The Barrens 51.4 30.2 | Apothecary Helbrim
accept Raptor Thieves | The Barrens 51.9 30.3 | Gazrog
accept Fungal Spores | The Barrens 51.4 30.2 | Apothecary Helbrim
do Disrupt the Attacks | The Barrens 54.4 25.0
accept Call of Fire #1524 | The Barrens 56.0 19.9 | Kranal Fiss
do Plainstrider Menace | The Barrens 51.8 19.7
do Chen's Empty Keg #821 | The Barrens 49.6 16.0
do Fungal Spores | The Barrens 44.7 22.5
do Raptor Thieves | The Barrens 42.9 25.6
accept Centaur Bracers | The Barrens 45.3 28.4 | Regthar Deathgate
accept Kolkar Leaders | The Barrens 45.3 28.4 | Regthar Deathgate
do Kolkar Leaders | The Barrens 42.8 23.5
do Centaur Bracers | The Barrens 43.7 21.1
do Harpy Raiders | The Barrens 40.6 16.5
turnin Samophlange #894 | The Barrens 52.4 11.6 | Control Console
accept Samophlange #900 | The Barrens 52.4 11.6 | Control Console
do Samophlange #900 | The Barrens 52.3 11.6
turnin Samophlange #900 | The Barrens 52.4 11.6 | Control Console
accept Samophlange #901 | The Barrens 52.4 11.6 | Control Console
do Samophlange #901 | The Barrens 52.8 10.4
turnin Samophlange #901 | The Barrens 52.4 11.6 | Control Console
accept Samophlange #902 | The Barrens 52.4 11.6 | Control Console
accept Crossroads Conscription | The Barrens 62.3 19.4 | Kargal Battlescar
turnin A Bundle of Hides | The Barrens 51.5 30.3 | Devrak
turnin Meats to Orgrimmar | The Barrens 51.5 30.3 | Devrak
turnin Disrupt the Attacks | The Barrens 51.5 30.9 | Thork
turnin Plainstrider Menace | The Barrens 52.2 31.0 | Sergra Darkthorn
turnin Fungal Spores | The Barrens 51.4 30.2 | Apothecary Helbrim
turnin Raptor Thieves | The Barrens 51.9 30.3 | Gazrog
turnin Harpy Raiders | The Barrens 51.6 30.9 | Darsok Swiftdagger
turnin Crossroads Conscription | The Barrens 52.2 31.0 | Sergra Darkthorn
accept Ride to Orgrimmar | The Barrens 51.5 30.3 | Devrak
accept Ride to Thunder Bluff | The Barrens 51.5 30.3 | Devrak
accept The Zhevra | The Barrens 52.2 31.0 | Sergra Darkthorn
accept Supplies for the Crossroads | The Barrens 51.5 30.9 | Thork
accept Apothecary Zamah | The Barrens 51.4 30.2 | Apothecary Helbrim
accept The Disruption Ends | The Barrens 51.5 30.9 | Thork
accept Harpy Lieutenants | The Barrens 51.6 30.9 | Darsok Swiftdagger
accept Stolen Silver | The Barrens 51.9 30.3 | Gazrog
turnin The Forgotten Pools | The Barrens 52.3 31.9 | Tonga Runetotem
accept Gathering the Cure #6128 | The Barrens 52.3 31.9 | Tonga Runetotem
turnin Kolkar Leaders | The Barrens 45.3 28.4 | Regthar Deathgate
turnin Centaur Bracers | The Barrens 45.3 28.4 | Regthar Deathgate
accept Verog the Dervish | The Barrens 45.3 28.4 | Regthar Deathgate
turnin Verog the Dervish | The Barrens 45.3 28.4 | Regthar Deathgate
accept Hezrul Bloodmark | The Barrens 45.3 28.4 | Regthar Deathgate
accept Deviate Hides | The Barrens 46.0 35.7 | Nalpak
do Deviate Hides | The Barrens 46.0 33.6
turnin Deviate Hides | The Barrens 46.0 35.7 | Nalpak
accept Deviate Eradication | The Barrens 46.0 35.7 | Ebru
turnin Deviate Eradication | The Barrens 46.0 35.7 | Ebru
do Hezrul Bloodmark | The Barrens 46.0 41.1
accept The Stagnant Oasis | The Barrens 52.3 31.9 | Tonga Runetotem
turnin Hezrul Bloodmark | The Barrens 45.3 28.4 | Regthar Deathgate
accept Counterattack! | The Barrens 45.3 28.4 | Regthar Deathgate
turnin Counterattack! | The Barrens 45.3 28.4 | Regthar Deathgate
accept Consumed by Hatred | The Barrens 52.0 31.6 | Mankrik
do Supplies for the Crossroads | The Barrens 59.4 24.9
do The Disruption Ends | The Barrens 59.1 25.1
turnin Supplies for the Crossroads | The Barrens 51.5 30.9 | Thork
turnin The Disruption Ends | The Barrens 51.5 30.9 | Thork
accept Lost in Battle | The Barrens 52.0 31.6 | Mankrik
turnin WANTED: Baron Longshore | The Barrens 62.7 36.2 | Gazlowe
turnin Southsea Freebooters | The Barrens 62.7 36.2 | Gazlowe
turnin Samophlange #902 | The Barrens 63.0 37.2 | Sputtervalve
accept The Missing Shipment #890 | The Barrens 62.7 36.2 | Gazlowe
accept Wenikee Boltbucket | The Barrens 63.0 37.2 | Sputtervalve
accept Plundering the Plunderers | The Barrens 63.1 36.3 | Wrenix the Wretched
accept Raptor Horns | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin Plundering the Plunderers | The Barrens 63.1 36.3 | Wrenix the Wretched
accept Trouble at the Docks | The Barrens 63.1 37.6 | Crane Operator Bigglefuzz
turnin Wharfmaster Dizzywig #1492 | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
turnin Chen's Empty Keg #821 | The Barrens 62.3 38.4 | Brewmaster Drohn
turnin The Missing Shipment #890 | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
accept The Missing Shipment #892 | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
accept Miner's Fortune | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
accept Deepmoss Spider Eggs | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin The Missing Shipment #892 | The Barrens 62.7 36.2 | Gazlowe
accept Stolen Booty | The Barrens 62.7 36.2 | Gazlowe
do The Stagnant Oasis | The Barrens 55.6 42.8
do Stolen Booty | The Barrens 62.6 49.6
do Stolen Silver | The Barrens 58.0 53.9
do Raptor Horns | The Barrens 57.0 53.0
do Lost in Battle | The Barrens 49.3 50.3
do Consumed by Hatred | The Barrens 47.2 53.8
do Trouble at the Docks | The Barrens 45.7 33.6
turnin The Stagnant Oasis | The Barrens 52.3 31.9 | Tonga Runetotem
turnin Stolen Silver | The Barrens 51.9 30.3 | Gazrog
turnin Lost in Battle | The Barrens 52.0 31.6 | Mankrik
turnin Consumed by Hatred | The Barrens 52.0 31.6 | Mankrik
accept Altered Beings | The Barrens 52.3 31.9 | Tonga Runetotem
accept Report to Kadrak #6541 | The Barrens 51.5 30.9 | Thork
accept Egg Hunt | The Barrens 51.1 29.6 | Korran
turnin Stolen Booty | The Barrens 62.7 36.2 | Gazlowe
turnin Raptor Horns | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin Trouble at the Docks | The Barrens 63.1 37.6 | Crane Operator Bigglefuzz
accept Smart Drinks | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Ziz Fizziks | The Barrens 63.0 37.2 | Sputtervalve
accept The Guns of Northwatch | The Barrens 62.3 39.0 | Captain Thalo'thas Brightsun
accept Chen's Empty Keg #822 | The Barrens 62.3 38.4 | Brewmaster Drohn
do Altered Beings | The Barrens 56.0 42.8
turnin Altered Beings | The Barrens 52.3 31.9 | Tonga Runetotem
accept Mura Runetotem | The Barrens 52.3 31.9 | Tonga Runetotem
do Smart Drinks | The Barrens 47.6 32.6
turnin Smart Drinks | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Dig Rat Stew | The Barrens 55.3 31.8 | Grub
do The Zhevra | The Barrens 50.7 12.7
turnin Wenikee Boltbucket | The Barrens 49.0 11.2 | Wenikee Boltbucket
accept Nugget Slugs | The Barrens 49.0 11.2 | Wenikee Boltbucket
turnin Report to Kadrak #6541 | The Barrens 48.1 5.4 | Kadrak
accept The Warsong Reports | The Barrens 48.1 5.4 | Kadrak
turnin The Warsong Reports | The Barrens 48.1 5.4 | Kadrak
accept Battle of Warsong Gulch #8368 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Battle of Warsong Gulch #8368 | The Barrens 46.7 8.7 | Horde Warbringer
accept Battle of Warsong Gulch #8389 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Battle of Warsong Gulch #8389 | The Barrens 46.7 8.7 | Horde Warbringer
accept Ignition | The Barrens 56.5 7.4 | Wizzlecrank's Shredder
do Nugget Slugs | The Barrens 55.9 6.8
do Ignition | The Barrens 56.3 8.6
turnin Ignition | The Barrens 56.5 7.4 | Wizzlecrank's Shredder
accept The Escape #863 | The Barrens 56.5 7.4 | Wizzlecrank's Shredder
do Miner's Fortune | The Barrens 60.2 3.5
turnin Nugget Slugs | The Barrens 49.0 11.2 | Wenikee Boltbucket
accept Rilli Greasygob | The Barrens 49.0 11.2 | Wenikee Boltbucket
do Harpy Lieutenants | The Barrens 37.8 16.0
turnin The Zhevra | The Barrens 52.2 31.0 | Sergra Darkthorn
turnin Harpy Lieutenants | The Barrens 51.6 30.9 | Darsok Swiftdagger
accept Prowlers of the Barrens | The Barrens 52.2 31.0 | Sergra Darkthorn
accept Hamuul Runetotem | The Barrens 52.3 31.9 | Tonga Runetotem
do Prowlers of the Barrens | The Barrens 43.0 33.1
turnin Prowlers of the Barrens | The Barrens 52.2 31.0 | Sergra Darkthorn
accept Echeyakee | The Barrens 52.2 31.0 | Sergra Darkthorn
turnin Echeyakee | The Barrens 52.2 31.0 | Sergra Darkthorn
accept The Angry Scytheclaws | The Barrens 52.2 31.0 | Sergra Darkthorn
turnin The Escape #863 | The Barrens 63.0 37.2 | Sputtervalve
turnin Miner's Fortune | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
accept Blueleaf Tubers | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Further Instructions #1095 | The Barrens 63.0 37.2 | Sputtervalve
do Blueleaf Tubers | The Barrens 62.3 37.6
turnin Blueleaf Tubers | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Water Sapta | The Barrens 65.8 43.8 | Islen Waterseer
turnin Water Sapta | The Barrens 65.8 43.8 | Islen Waterseer
accept Call of Water #1530 | The Barrens 65.8 43.8 | Islen Waterseer
do The Guns of Northwatch | The Barrens 61.8 54.6
do The Angry Scytheclaws | The Barrens 52.6 46.1
turnin The Guns of Northwatch | The Barrens 62.3 39.0 | Captain Thalo'thas Brightsun
turnin The Angry Scytheclaws | The Barrens 52.2 31.0 | Sergra Darkthorn
accept Jorn Skyseer | The Barrens 52.2 31.0 | Sergra Darkthorn
accept News of Dogran #1510 | The Barrens 51.9 30.3 | Gazrog
turnin Jorn Skyseer | The Barrens 44.9 59.1 | Jorn Skyseer
accept Journey to the Crossroads | The Barrens 44.9 58.6 | Kirge Sternhorn
do Egg Hunt | The Barrens 44.9 72.6
do Chen's Empty Keg #822 | The Barrens 43.8 73.9
turnin Call of Water #1530 | The Barrens 43.4 77.4 | Brine
accept Call of Water #1535 | The Barrens 43.4 77.4 | Brine
turnin Call of Water #1535 | The Barrens 43.4 77.4 | Brine
accept Call of Water #1536 | The Barrens 43.4 77.4 | Brine
turnin Call of Water #1536 | The Barrens 43.4 77.4 | Brine
accept Call of Water #1534 | The Barrens 43.4 77.4 | Brine
turnin Call of Water #1534 | The Barrens 43.4 77.4 | Brine
accept Call of Water #220 | The Barrens 43.4 77.4 | Brine
do Dig Rat Stew | The Barrens 49.4 83.9
turnin Call of Water #220 | The Barrens 65.8 43.8 | Islen Waterseer
accept Call of Water #63 | The Barrens 65.8 43.8 | Islen Waterseer
turnin Chen's Empty Keg #822 | The Barrens 62.3 38.4 | Brewmaster Drohn
turnin Dig Rat Stew | The Barrens 55.3 31.8 | Grub
turnin Journey to the Crossroads | The Barrens 51.5 30.9 | Thork
turnin Egg Hunt | The Barrens 51.1 29.6 | Korran
accept Serena Bloodfeather | The Barrens 51.6 30.9 | Darsok Swiftdagger
accept In Nightmares #3369 | The Barrens 48.2 32.8 | Falla Sagewind
accept Avenge My Village | The Barrens 35.2 27.8 | Makaba Flathoof
accept Kaya's Alive | The Barrens 35.2 27.8 | Makaba Flathoof
do Serena Bloodfeather | The Barrens 39.2 12.2
turnin Serena Bloodfeather | The Barrens 51.6 30.9 | Darsok Swiftdagger
accept Letter to Jin'Zil | The Barrens 51.6 30.9 | Darsok Swiftdagger
do Root Samples | Dun Morogh 46.8 41.2
turnin Root Samples | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Path of Defense | The Barrens 61.4 21.1 | Uzzek
do Gathering the Cure #6128 | Westfall 30.4 49.6
turnin Gathering the Cure #6128 | The Barrens 52.3 31.9 | Tonga Runetotem
accept Curing the Sick #6129 | The Barrens 52.3 31.9 | Tonga Runetotem
do Deepmoss Spider Eggs | Stonetalon Mountains 61.0 64.1
do Avenge My Village | Stonetalon Mountains 82.6 88.2
turnin Deepmoss Spider Eggs | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Free From the Hold | The Barrens 62.0 55.0 | Gilthares Firebough
turnin Free From the Hold | The Barrens 62.3 39.0 | Captain Thalo'thas Brightsun
accept Flawed Power Stone | The Barrens 62.3 20.0 | Flawed Power Stone
turnin Flawed Power Stone | The Barrens 62.3 20.0 | Flawed Power Stone
accept The Demon Seed | The Barrens 62.3 20.1 | Ak'Zeloth
do The Demon Seed | The Barrens 48.0 19.1
turnin The Demon Seed | The Barrens 62.3 20.1 | Ak'Zeloth
accept Mission: Possible But Not Probable | The Barrens 55.4 5.6 | Taskmaster Fizzule
do Mission: Possible But Not Probable | The Barrens 54.7 5.7
turnin Avenge My Village | The Barrens 35.2 27.8 | Makaba Flathoof
accept Kill Grundig Darkcloud | The Barrens 35.2 27.8 | Makaba Flathoof
do Call of Water #63 | Silverpine Forest 38.8 44.3
do Path of Defense | Durotar 40.5 29.8
turnin Path of Defense | The Barrens 61.4 21.1 | Uzzek
accept Thun'grim Firegaze | The Barrens 61.4 21.1 | Uzzek
turnin Thun'grim Firegaze | The Barrens 57.2 30.3 | Thun'grim Firegaze
accept Forged Steel | The Barrens 57.2 30.3 | Thun'grim Firegaze
do Forged Steel | The Barrens 55.0 26.6
turnin Forged Steel | The Barrens 57.2 30.3 | Thun'grim Firegaze
accept Goblin Invaders | The Barrens 35.3 27.9 | Seereth Stonebreak
do Kill Grundig Darkcloud | Stonetalon Mountains 77.8 85.7
do Goblin Invaders | Stonetalon Mountains 72.4 51.5
turnin Kill Grundig Darkcloud | The Barrens 35.2 27.8 | Makaba Flathoof
turnin Goblin Invaders | The Barrens 35.3 27.9 | Seereth Stonebreak
accept The Elder Crone | The Barrens 35.3 27.9 | Seereth Stonebreak
accept Shredding Machines | The Barrens 35.3 27.9 | Seereth Stonebreak
do Shredding Machines | Stonetalon Mountains 64.1 46.4
turnin Shredding Machines | The Barrens 35.3 27.9 | Seereth Stonebreak
accept Battle of Warsong Gulch #8426 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Battle of Warsong Gulch #8426 | The Barrens 46.7 8.7 | Horde Warbringer
accept Battle of Warsong Gulch #8431 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Battle of Warsong Gulch #8431 | The Barrens 46.7 8.7 | Horde Warbringer
accept Conquering Arathi Basin #8370 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Conquering Arathi Basin #8370 | The Barrens 46.7 8.7 | Horde Warbringer
accept Conquering Arathi Basin #8390 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Conquering Arathi Basin #8390 | The Barrens 46.7 8.7 | Horde Warbringer
accept Horde Presence | The Barrens 48.1 5.4 | Kadrak
do Horde Presence | Stonetalon Mountains 29.7 16.9
turnin Horde Presence | The Barrens 48.1 5.4 | Kadrak
accept Nether-lace Garment | The Barrens 52.2 31.7 | Kil'hala
turnin Nether-lace Garment | The Barrens 52.2 31.7 | Kil'hala
accept The Orb of Soran'ruk | The Barrens 49.3 57.2 | Doan Karhan
turnin The Orb of Soran'ruk | The Barrens 49.3 57.2 | Doan Karhan
accept Ishamuhale | The Barrens 44.9 59.1 | Jorn Skyseer
turnin Ishamuhale | The Barrens 44.9 59.1 | Jorn Skyseer
accept Enraged Thunder Lizards | The Barrens 44.9 59.1 | Jorn Skyseer
do Enraged Thunder Lizards | The Barrens 43.8 73.9
turnin Enraged Thunder Lizards | The Barrens 44.9 59.1 | Jorn Skyseer
accept Cry of the Thunderhawk | The Barrens 44.9 59.1 | Jorn Skyseer
do Cry of the Thunderhawk | The Barrens 48.5 56.7
turnin Cry of the Thunderhawk | The Barrens 44.9 59.1 | Jorn Skyseer
accept Dogran's Captivity | The Barrens 44.6 59.3 | Grunt Logmar
turnin Dogran's Captivity | The Barrens 43.3 47.9 | Grunt Dogran
accept Love's Gift | The Barrens 43.3 47.9 | Grunt Dogran
accept The Ashenvale Hunt #6382 | The Barrens 44.9 59.1 | Jorn Skyseer
accept Weapons of Choice | The Barrens 45.1 57.7 | Tatternack Steelforge
accept Mahren Skyseer | The Barrens 44.9 59.1 | Jorn Skyseer
accept Melor Sends Word | The Barrens 44.9 59.1 | Jorn Skyseer
accept Trial at the Field of Giants | The Barrens 44.7 59.4 | Ruga Ragetotem
accept Tribes at War | The Barrens 44.6 59.3 | Mangletooth
do Tribes at War | The Barrens 47.2 53.8
turnin Tribes at War | The Barrens 44.6 59.3 | Mangletooth
accept Blood Shards of Agamaggan | The Barrens 44.6 59.3 | Mangletooth
do Blood Shards of Agamaggan | The Barrens 43.2 47.7
accept The Kolkar of Desolace | The Barrens 45.3 28.4 | Regthar Deathgate
accept The Swarm Grows #1145 | The Barrens 51.1 29.6 | Korran
accept Parts of the Swarm #1184 | The Barrens 51.1 29.6 | Korran
accept The Binding #1795 | The Barrens 62.6 35.5 | Strahad Farsan
accept Tome of the Cabal #1801 | The Barrens 62.6 35.5 | Strahad Farsan
accept Components for the Enchanted Gold Bloodrobe #1796 | The Barrens 62.5 35.4 | Menara Voidrender
accept Goblin Sponsorship #1180 | The Barrens 62.7 36.2 | Gazlowe
turnin The Binding #1795 | The Barrens 62.6 35.5 | Strahad Farsan
turnin Components for the Enchanted Gold Bloodrobe #1796 | The Barrens 62.5 35.4 | Menara Voidrender
accept Components for the Enchanted Gold Bloodrobe #4781 | The Barrens 62.5 35.4 | Menara Voidrender
accept Parts for Kravel | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
accept The Affray | The Barrens 68.6 49.2 | Klannoc Macleod
turnin The Affray | The Barrens 68.6 49.2 | Klannoc Macleod
accept The Windwatcher | The Barrens 68.6 49.2 | Klannoc Macleod
turnin Mahren Skyseer | The Barrens 65.8 43.9 | Mahren Skyseer
accept Isha Awak | The Barrens 65.8 43.9 | Mahren Skyseer
do Isha Awak | The Barrens 63.5 53.8
turnin Isha Awak | The Barrens 65.8 43.9 | Mahren Skyseer
do Trial at the Field of Giants | The Barrens 44.9 72.6
accept Gann's Reclamation | The Barrens 45.9 77.0 | Gann Stonespire
do Weapons of Choice | The Barrens 44.3 80.0
accept The Tear of the Moons | The Barrens 49.0 86.3 | Feegly the Exiled
do Gann's Reclamation | The Barrens 48.4 86.0
do The Tear of the Moons | The Barrens 49.1 84.2
accept A Host of Evil | The Barrens 49.0 94.9 | Myriam Moonsinger
do A Host of Evil | The Barrens 47.1 88.3
turnin The Tear of the Moons | The Barrens 49.0 86.3 | Feegly the Exiled
turnin A Host of Evil | The Barrens 49.0 94.9 | Myriam Moonsinger
turnin Gann's Reclamation | The Barrens 45.9 77.0 | Gann Stonespire
accept Revenge of Gann #846 | The Barrens 45.9 77.0 | Gann Stonespire
do Revenge of Gann #846 | The Barrens 49.4 83.9
turnin Revenge of Gann #846 | The Barrens 45.9 77.0 | Gann Stonespire
accept Revenge of Gann #849 | The Barrens 45.9 77.0 | Gann Stonespire
do Revenge of Gann #849 | The Barrens 47.0 85.6
turnin Revenge of Gann #849 | The Barrens 45.9 77.0 | Gann Stonespire
turnin Blood Shards of Agamaggan | The Barrens 44.6 59.3 | Mangletooth
turnin Trial at the Field of Giants | The Barrens 44.7 59.4 | Ruga Ragetotem
accept Agamaggan's Agility | The Barrens 44.6 59.3 | Mangletooth
accept Agamaggan's Strength | The Barrens 44.6 59.3 | Mangletooth
accept Razorhide | The Barrens 44.6 59.3 | Mangletooth
accept Rising Spirit | The Barrens 44.6 59.3 | Mangletooth
accept Speak with Thun'grim | The Barrens 44.7 59.4 | Ruga Ragetotem
accept Spirit of the Wind | The Barrens 44.6 59.3 | Mangletooth
accept Wisdom of Agamaggan | The Barrens 44.6 59.3 | Mangletooth
turnin Weapons of Choice | The Barrens 45.1 57.7 | Tatternack Steelforge
accept A New Ore Sample | The Barrens 45.1 57.7 | Tatternack Steelforge
do Agamaggan's Agility | The Barrens 43.2 47.7
do Agamaggan's Strength | The Barrens 43.2 47.7
do Razorhide | The Barrens 43.2 47.7
do Rising Spirit | The Barrens 43.2 47.7
do Spirit of the Wind | The Barrens 43.2 47.7
do Wisdom of Agamaggan | The Barrens 43.2 47.7
turnin Agamaggan's Agility | The Barrens 44.6 59.3 | Mangletooth
turnin Agamaggan's Strength | The Barrens 44.6 59.3 | Mangletooth
turnin Razorhide | The Barrens 44.6 59.3 | Mangletooth
turnin Rising Spirit | The Barrens 44.6 59.3 | Mangletooth
turnin Spirit of the Wind | The Barrens 44.6 59.3 | Mangletooth
turnin Wisdom of Agamaggan | The Barrens 44.6 59.3 | Mangletooth
accept Betrayal from Within #879 | The Barrens 44.6 59.3 | Mangletooth
do Betrayal from Within #879 | The Barrens 45.1 80.1
turnin Betrayal from Within #879 | The Barrens 44.6 59.3 | Mangletooth
accept Betrayal from Within #906 | The Barrens 44.6 59.3 | Mangletooth
turnin Betrayal from Within #906 | The Barrens 51.5 30.9 | Thork
turnin Speak with Thun'grim | The Barrens 57.2 30.3 | Thun'grim Firegaze
accept Brutal Armor | The Barrens 57.2 30.3 | Thun'grim Firegaze
accept Outrider Basic Care Package | The Barrens 46.6 8.4 | Kelm Hargunth
accept Battle of Warsong Gulch #8427 | The Barrens 46.7 8.7 | Horde Warbringer
accept Conquering Arathi Basin #8436 | The Barrens 46.7 8.7 | Horde Warbringer
do Components for the Enchanted Gold Bloodrobe #4781 | The Barrens 39.2 11.8
turnin Outrider Basic Care Package | The Barrens 46.6 8.4 | Kelm Hargunth
turnin Battle of Warsong Gulch #8427 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Conquering Arathi Basin #8436 | The Barrens 46.7 8.7 | Horde Warbringer
accept Battle of Warsong Gulch #8432 | The Barrens 46.7 8.7 | Horde Warbringer
accept Conquering Arathi Basin #8440 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Battle of Warsong Gulch #8432 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Conquering Arathi Basin #8440 | The Barrens 46.7 8.7 | Horde Warbringer
accept Fragments of the Orb of Orahil | The Barrens 62.5 35.4 | Menara Voidrender
accept Shard of a Felhound | The Barrens 62.6 35.3 | Acolyte Wytula
accept Shard of an Infernal | The Barrens 62.6 35.2 | Acolyte Magaz
accept The Completed Orb of Dar'Orahil | The Barrens 62.5 35.4 | Menara Voidrender
accept The Completed Orb of Noh'Orahil | The Barrens 62.5 35.4 | Menara Voidrender
turnin Shard of a Felhound | The Barrens 62.5 35.4 | Menara Voidrender
turnin Shard of an Infernal | The Barrens 62.5 35.4 | Menara Voidrender
turnin The Completed Orb of Dar'Orahil | The Barrens 62.5 35.4 | Menara Voidrender
turnin The Completed Orb of Noh'Orahil | The Barrens 62.5 35.4 | Menara Voidrender
do A New Ore Sample | Thousand Needles 11.8 21.3
do Brutal Armor | Stonetalon Mountains 75.0 59.4
do Fragments of the Orb of Orahil | Desolace 80.3 77.0
turnin A New Ore Sample | The Barrens 45.1 57.7 | Tatternack Steelforge
turnin Brutal Armor | The Barrens 57.2 30.3 | Thun'grim Firegaze
accept Brutal Hauberk | The Barrens 57.2 30.3 | Thun'grim Firegaze
accept Orm Stonehoof and the Brutal Helm | The Barrens 57.2 30.3 | Thun'grim Firegaze
accept Ula'elek and the Brutal Gauntlets | The Barrens 57.2 30.3 | Thun'grim Firegaze
accept Velora Nitely and the Brutal Legguards | The Barrens 57.2 30.3 | Thun'grim Firegaze
turnin Brutal Hauberk | The Barrens 57.2 30.3 | Thun'grim Firegaze
accept Components for the Enchanted Gold Bloodrobe #4783 | The Barrens 62.5 35.4 | Menara Voidrender
accept Outrider Standard Care Package | The Barrens 46.6 8.4 | Kelm Hargunth
turnin Outrider Standard Care Package | The Barrens 46.6 8.4 | Kelm Hargunth
do Components for the Enchanted Gold Bloodrobe #4783 | Desolace 78.4 14.1
turnin Components for the Enchanted Gold Bloodrobe #4783 | The Barrens 62.5 35.4 | Menara Voidrender
accept Components for the Enchanted Gold Bloodrobe #4784 | The Barrens 62.5 35.4 | Menara Voidrender
do Components for the Enchanted Gold Bloodrobe #4784 | Arathi Highlands 25.6 28.5
turnin Components for the Enchanted Gold Bloodrobe #4784 | The Barrens 62.5 35.4 | Menara Voidrender
accept The Completed Robe | The Barrens 62.5 35.4 | Menara Voidrender
accept Summon Felsteed #4490 | The Barrens 62.6 35.5 | Strahad Farsan
turnin The Completed Robe | The Barrens 62.5 35.4 | Menara Voidrender
turnin Summon Felsteed #4490 | The Barrens 62.6 35.5 | Strahad Farsan
accept Gnome Engineering #3637 | The Barrens 62.7 36.3 | Tinkerwiz
accept Goblin Engineering #3633 | The Barrens 62.7 36.3 | Tinkerwiz
accept Membership Card Renewal #3646 | The Barrens 62.7 36.2 | Vazario Linkgrease
turnin Membership Card Renewal #3646 | The Barrens 62.7 36.2 | Vazario Linkgrease
accept Battle of Warsong Gulch #8428 | The Barrens 46.7 8.7 | Horde Warbringer
accept Conquering Arathi Basin #8437 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Battle of Warsong Gulch #8428 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Conquering Arathi Basin #8437 | The Barrens 46.7 8.7 | Horde Warbringer
accept Battle of Warsong Gulch #8433 | The Barrens 46.7 8.7 | Horde Warbringer
accept Conquering Arathi Basin #8441 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Battle of Warsong Gulch #8433 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Conquering Arathi Basin #8441 | The Barrens 46.7 8.7 | Horde Warbringer
accept Zapper Fuel | The Barrens 62.4 38.7 | Liv Rizzlefix
accept Cleansed Water Returns to Felwood | The Barrens 65.8 43.8 | Islen Waterseer
accept Volcanic Activity | The Barrens 62.4 38.7 | Liv Rizzlefix
do Volcanic Activity | Un'Goro Crater 45.1 48.5
turnin Volcanic Activity | The Barrens 62.4 38.7 | Liv Rizzlefix
accept Battle of Warsong Gulch #8429 | The Barrens 46.7 8.7 | Horde Warbringer
accept Conquering Arathi Basin #8438 | The Barrens 46.7 8.7 | Horde Warbringer
accept For Great Honor #8367 | The Barrens 46.7 8.7 | Horde Warbringer
accept Invaders of Alterac Valley #8369 | The Barrens 46.7 8.7 | Horde Warbringer
accept Outrider Advanced Care Package | The Barrens 46.6 8.4 | Kelm Hargunth
turnin Battle of Warsong Gulch #8429 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Conquering Arathi Basin #8438 | The Barrens 46.7 8.7 | Horde Warbringer
turnin For Great Honor #8367 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Invaders of Alterac Valley #8369 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Outrider Advanced Care Package | The Barrens 46.6 8.4 | Kelm Hargunth
accept Battle of Warsong Gulch #8434 | The Barrens 46.7 8.7 | Horde Warbringer
accept Conquering Arathi Basin #8442 | The Barrens 46.7 8.7 | Horde Warbringer
accept For Great Honor #8388 | The Barrens 46.7 8.7 | Horde Warbringer
accept Invaders of Alterac Valley #8387 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Battle of Warsong Gulch #8434 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Conquering Arathi Basin #8442 | The Barrens 46.7 8.7 | Horde Warbringer
turnin For Great Honor #8388 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Invaders of Alterac Valley #8387 | The Barrens 46.7 8.7 | Horde Warbringer
accept Moonwarden the Elder | The Barrens 51.4 30.7 | Elder Moonwarden
turnin Moonwarden the Elder | The Barrens 51.4 30.7 | Elder Moonwarden
accept Mending Old Wounds | The Barrens 61.2 37.8 | Mupsi Shacklefridd
accept Windtotem the Elder | The Barrens 62.7 36.7 | Elder Windtotem
turnin Windtotem the Elder | The Barrens 62.7 36.7 | Elder Windtotem
accept High Mountain the Elder | The Barrens 45.1 57.9 | Elder High Mountain
turnin High Mountain the Elder | The Barrens 45.1 57.9 | Elder High Mountain
do Mending Old Wounds | Duskwood 25.1 38.2
turnin Mending Old Wounds | The Barrens 61.2 37.8 | Mupsi Shacklefridd
accept Battle of Warsong Gulch #8430 | The Barrens 46.7 8.7 | Horde Warbringer
accept Conquering Arathi Basin #8443 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Battle of Warsong Gulch #8430 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Conquering Arathi Basin #8443 | The Barrens 46.7 8.7 | Horde Warbringer
accept Battle of Warsong Gulch #8435 | The Barrens 46.7 8.7 | Horde Warbringer
accept Conquering Arathi Basin #8439 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Battle of Warsong Gulch #8435 | The Barrens 46.7 8.7 | Horde Warbringer
turnin Conquering Arathi Basin #8439 | The Barrens 46.7 8.7 | Horde Warbringer
# Turned in outside The Barrens: on your way out of the zone.
turnin Ride to Orgrimmar | Orgrimmar 54.1 68.4 | Innkeeper Gryshka
turnin Ride to Thunder Bluff | Thunder Bluff 45.8 55.8 | Ahanu
turnin Call of Fire #1524 | Durotar 38.6 59.0 | Telf Joolam
turnin Curing the Sick #6129 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Apothecary Zamah | Thunder Bluff 22.8 20.9 | Apothecary Zamah
turnin Mura Runetotem | Silverpine Forest 42.9 42.0 | Mura Runetotem
turnin Hamuul Runetotem | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
turnin Rilli Greasygob | Orgrimmar 76.5 24.4 | Rilli Greasygob
turnin Kaya's Alive | Stonetalon Mountains 47.5 58.4 | Tammra Windfield
turnin The Elder Crone | Thunder Bluff 69.8 30.9 | Magatha Grimtotem
turnin News of Dogran #1510 | Stonetalon Mountains 73.2 95.1 | Ken'zigla
turnin Letter to Jin'Zil | Stonetalon Mountains 74.5 97.9 | Witch Doctor Jin'Zil
turnin Love's Gift | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
turnin The Ashenvale Hunt #6382 | Ashenvale 73.8 61.5 | Senani Thunderheart
turnin Ziz Fizziks | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
turnin Call of Water #63 | Silverpine Forest 38.3 44.6 | Brazier of Everfount
turnin Mission: Possible But Not Probable | Orgrimmar 43.0 53.7 | Shenthul
turnin In Nightmares #3369 | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
turnin Further Instructions #1095 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
turnin Melor Sends Word | Thunder Bluff 61.5 80.9 | Melor Stonehoof
turnin Tome of the Cabal #1801 | Undercity 75.9 37.9 | Jorah Annison
turnin The Windwatcher | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin Orm Stonehoof and the Brutal Helm | Thunder Bluff 39.0 56.0 | Orm Stonehoof
turnin Ula'elek and the Brutal Gauntlets | Durotar 56.3 74.3 | Ula'elek
turnin Velora Nitely and the Brutal Legguards | Undercity 62.1 39.1 | Velora Nitely
turnin The Kolkar of Desolace | Desolace 56.2 59.6 | Felgur Twocuts
turnin The Swarm Grows #1145 | Orgrimmar 75.2 34.2 | Belgrom Rockmaul
turnin Components for the Enchanted Gold Bloodrobe #4781 | Stranglethorn Vale 28.7 76.9 | Xizk Goodstitch
turnin Parts of the Swarm #1184 | Orgrimmar 75.2 34.2 | Belgrom Rockmaul
turnin Parts for Kravel | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Goblin Sponsorship #1180 | Stranglethorn Vale 26.4 73.6 | Wharfmaster Lozgil
turnin Fragments of the Orb of Orahil | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Gnome Engineering #3637 | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin Goblin Engineering #3633 | Tanaris 52.5 27.3 | Nixx Sprocketspring
turnin Zapper Fuel | Un'Goro Crater 45.5 8.7 | Larion
turnin Cleansed Water Returns to Felwood | Felwood 51.2 82.1 | Greta Mosshoof
]==] },
{ name = "Alterac Mountains 29-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Alterac Mountains (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Fight for Warsong Gulch #8372 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Claiming Arathi Basin #8374 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Fight for Warsong Gulch #8372 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Claiming Arathi Basin #8374 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Fight for Warsong Gulch #8386 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Claiming Arathi Basin #8384 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Fight for Warsong Gulch #8386 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Fight for Warsong Gulch #8399 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Fight for Warsong Gulch #8399 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Fight for Warsong Gulch #8404 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Foreboding Plans | Alterac Mountains 58.3 67.9 | Syndicate Documents
accept Encrypted Letter #511 | Alterac Mountains 58.3 67.9 | Syndicate Documents
accept You're a Mean One... #7043 | Alterac Mountains 35.4 72.5 | Strange Snowman
do You're a Mean One... #7043 | Alterac Mountains 37.3 71.2
accept Ansirem's Key | Alterac Mountains 18.8 78.5 | Archmage Ansirem Runeweaver
accept Essence of the Exile | Alterac Mountains 79.3 66.8 | Bath'rah's Cauldron
do Essence of the Exile | Arathi Highlands 81.9 37.2
turnin Fight for Warsong Gulch #8404 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Claiming Arathi Basin #8384 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Claiming Arathi Basin #8393 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Fight for Warsong Gulch #8400 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Claiming Arathi Basin #8393 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Fight for Warsong Gulch #8400 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Claiming Arathi Basin #8391 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Fight for Warsong Gulch #8405 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Essence of the Exile | Alterac Mountains 79.3 66.8 | Bath'rah's Cauldron
accept Cyclonian | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
do Cyclonian | Duskwood 65.4 67.8
turnin Cyclonian | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept The Summoning | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin The Summoning | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept Whirlwind Weapon | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin Whirlwind Weapon | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin Fight for Warsong Gulch #8405 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Claiming Arathi Basin #8391 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Claiming Arathi Basin #8394 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Fight for Warsong Gulch #8401 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Claiming Arathi Basin #8394 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Fight for Warsong Gulch #8401 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Claiming Arathi Basin #8392 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Fight for Warsong Gulch #8406 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Sealed Azure Bag | Alterac Mountains 86.0 78.9 | Lord Jorach Ravenholdt
do Sealed Azure Bag | Azshara 42.8 18.4
turnin Fight for Warsong Gulch #8406 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Claiming Arathi Basin #8392 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Claiming Arathi Basin #8395 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Fight for Warsong Gulch #8402 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Concerted Efforts #8371 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Proving Grounds #7162 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
accept Remember Alterac Valley! #8375 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Claiming Arathi Basin #8395 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Fight for Warsong Gulch #8402 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Concerted Efforts #8371 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Proving Grounds #7162 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
turnin Remember Alterac Valley! #8375 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Claiming Arathi Basin #8397 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Fight for Warsong Gulch #8407 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Concerted Efforts #8385 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Remember Alterac Valley! #8383 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Rise and Be Recognized #7168 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
accept The Battle of Alterac | Alterac Mountains 40.6 79.6 | Prospector Stonehewer
accept Alterac Valley Graveyards | Alterac Mountains 36.8 77.2 | Sergeant Durgen Stormpike
accept Capture a Mine #7122 | Alterac Mountains 36.8 77.2 | Sergeant Durgen Stormpike
accept Towers and Bunkers #7102 | Alterac Mountains 36.8 77.2 | Sergeant Durgen Stormpike
turnin Alterac Valley Graveyards | Alterac Mountains 36.8 77.2 | Sergeant Durgen Stormpike
turnin Capture a Mine #7122 | Alterac Mountains 36.8 77.2 | Sergeant Durgen Stormpike
turnin Towers and Bunkers #7102 | Alterac Mountains 36.8 77.2 | Sergeant Durgen Stormpike
turnin The Battle of Alterac | Alterac Mountains 40.6 79.6 | Prospector Stonehewer
accept Hero of the Stormpike | Alterac Mountains 40.6 79.6 | Prospector Stonehewer
turnin Hero of the Stormpike | Alterac Mountains 40.6 79.6 | Prospector Stonehewer
turnin Rise and Be Recognized #7168 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
accept Honored Amongst the Guard | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
turnin Honored Amongst the Guard | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
accept Earned Reverence #7170 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
turnin Earned Reverence #7170 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
accept Legendary Heroes #7171 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
turnin Legendary Heroes #7171 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
accept The Eye of Command #7172 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
turnin The Eye of Command #7172 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
accept Legendary Heroes #7166 | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
accept Rise and Be Recognized #7163 | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
accept The Battle for Alterac | Alterac Mountains 63.8 60.5 | Voggah Deathgrip
turnin The Battle for Alterac | Alterac Mountains 63.8 60.5 | Voggah Deathgrip
accept Hero of the Frostwolf | Alterac Mountains 63.8 60.5 | Voggah Deathgrip
turnin Hero of the Frostwolf | Alterac Mountains 63.8 60.5 | Voggah Deathgrip
turnin Legendary Heroes #7166 | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
turnin Rise and Be Recognized #7163 | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
accept Honored Amongst the Clan | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
accept The Eye of Command #7167 | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
turnin Honored Amongst the Clan | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
turnin The Eye of Command #7167 | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
accept Syndicate Emblems | Alterac Mountains 81.4 76.9 | Ravenholdt Guard
accept Junkboxes Needed | Alterac Mountains 84.4 80.3 | Fahrad
accept A Bubbling Cauldron | Alterac Mountains 89.6 75.7 | Fragrant Cauldron
turnin A Bubbling Cauldron | Alterac Mountains 89.6 75.7 | Fragrant Cauldron
turnin Syndicate Emblems | Alterac Mountains 81.4 76.9 | Ravenholdt Guard
do Junkboxes Needed | Dustwallow Marsh 69.6 49.8
turnin Junkboxes Needed | Alterac Mountains 84.4 80.3 | Fahrad
turnin Remember Alterac Valley! #8383 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Concerted Efforts #8385 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Fight for Warsong Gulch #8407 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Claiming Arathi Basin #8397 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Claiming Arathi Basin #8396 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Fight for Warsong Gulch #8403 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Claiming Arathi Basin #8396 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Fight for Warsong Gulch #8403 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Claiming Arathi Basin #8398 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
accept Fight for Warsong Gulch #8408 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Claiming Arathi Basin #8398 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
turnin Fight for Warsong Gulch #8408 | Alterac Mountains 39.3 82.3 | Alliance Brigadier General
# Turned in outside Alterac Mountains: on your way out of the zone.
turnin Foreboding Plans | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
turnin Encrypted Letter #511 | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
turnin You're a Mean One... #7043 | Ironforge 33.7 67.2 | Wulmort Jinglepocket
turnin Ansirem's Key | Stranglethorn Vale 27.3 77.5 | Catelyn the Blade
turnin Sealed Azure Bag | Azshara 29.2 40.2 | Archmage Xylem
]==] },
{ name = "Alterac Mountains 35-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Alterac Mountains (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Valik | Alterac Mountains 57.2 69.5 | Henchman Valik
do Valik | Alterac Mountains 59.3 69.8
turnin Valik | Alterac Mountains 57.2 69.5 | Henchman Valik
accept You're a Mean One... #6983 | Alterac Mountains 35.4 72.5 | Strange Snowman
do You're a Mean One... #6983 | Alterac Mountains 37.3 71.2
accept Blackmoore's Legacy | Alterac Mountains 60.0 43.7 | Gol'dir
accept Essence of the Exile | Alterac Mountains 79.3 66.8 | Bath'rah's Cauldron
accept Cyclonian | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept Taretha's Gift | Alterac Mountains 39.3 14.3 | Elysa
do Essence of the Exile | Arathi Highlands 81.9 37.2
do Cyclonian | Duskwood 65.4 67.8
turnin Cyclonian | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept The Summoning | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin The Summoning | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept Whirlwind Weapon | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept Mastering the Elements | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept Spirit Totem | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept Sealed Azure Bag | Alterac Mountains 86.0 78.9 | Lord Jorach Ravenholdt
do Mastering the Elements | Westfall 68.6 73.5
do Spirit Totem | Western Plaguelands 33.4 56.2
do Sealed Azure Bag | Azshara 42.8 18.4
turnin Whirlwind Weapon | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin Essence of the Exile | Alterac Mountains 79.3 66.8 | Bath'rah's Cauldron
turnin Mastering the Elements | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin Spirit Totem | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept Da Voodoo | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin Da Voodoo | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
accept Syndicate Emblems | Alterac Mountains 81.4 76.9 | Ravenholdt Guard
accept Junkboxes Needed | Alterac Mountains 84.4 80.3 | Fahrad
accept A Bubbling Cauldron | Alterac Mountains 89.6 75.7 | Fragrant Cauldron
turnin A Bubbling Cauldron | Alterac Mountains 89.6 75.7 | Fragrant Cauldron
turnin Syndicate Emblems | Alterac Mountains 81.4 76.9 | Ravenholdt Guard
accept The Battle for Alterac | Alterac Mountains 63.8 60.5 | Voggah Deathgrip
accept Proving Grounds #7161 | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
accept Capture a Mine #7124 | Alterac Mountains 65.6 55.1 | Corporal Teeka Bloodsnarl
accept The Graveyards of Alterac | Alterac Mountains 65.6 55.1 | Corporal Teeka Bloodsnarl
accept Towers and Bunkers #7101 | Alterac Mountains 65.6 55.1 | Corporal Teeka Bloodsnarl
turnin Capture a Mine #7124 | Alterac Mountains 65.6 55.1 | Corporal Teeka Bloodsnarl
turnin The Graveyards of Alterac | Alterac Mountains 65.6 55.1 | Corporal Teeka Bloodsnarl
turnin Towers and Bunkers #7101 | Alterac Mountains 65.6 55.1 | Corporal Teeka Bloodsnarl
turnin Proving Grounds #7161 | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
accept Rise and Be Recognized #7163 | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
turnin Rise and Be Recognized #7163 | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
accept Honored Amongst the Clan | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
turnin Honored Amongst the Clan | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
accept Earned Reverence #7165 | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
turnin Earned Reverence #7165 | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
accept Legendary Heroes #7166 | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
turnin Legendary Heroes #7166 | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
accept The Eye of Command #7167 | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
turnin The Eye of Command #7167 | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
turnin The Battle for Alterac | Alterac Mountains 63.8 60.5 | Voggah Deathgrip
accept Hero of the Frostwolf | Alterac Mountains 63.8 60.5 | Voggah Deathgrip
turnin Hero of the Frostwolf | Alterac Mountains 63.8 60.5 | Voggah Deathgrip
accept Hero of the Stormpike | Alterac Mountains 40.6 79.6 | Prospector Stonehewer
accept Proving Grounds #7162 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
turnin Proving Grounds #7162 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
accept Rise and Be Recognized #7168 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
turnin Rise and Be Recognized #7168 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
accept Honored Amongst the Guard | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
turnin Honored Amongst the Guard | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
accept Earned Reverence #7170 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
turnin Earned Reverence #7170 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
accept Legendary Heroes #7171 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
turnin Legendary Heroes #7171 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
accept The Eye of Command #7172 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
turnin The Eye of Command #7172 | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
turnin Hero of the Stormpike | Alterac Mountains 40.6 79.6 | Prospector Stonehewer
do Junkboxes Needed | Dustwallow Marsh 69.6 49.8
turnin Junkboxes Needed | Alterac Mountains 84.4 80.3 | Fahrad
# Turned in outside Alterac Mountains: on your way out of the zone.
turnin You're a Mean One... #6983 | Orgrimmar 53.3 66.5 | Kaymard Copperpinch
turnin Blackmoore's Legacy | Hillsbrad Foothills 63.2 20.7 | Krusk
turnin Taretha's Gift | Hillsbrad Foothills 63.2 20.7 | Krusk
turnin Sealed Azure Bag | Azshara 29.2 40.2 | Archmage Xylem
]==] },
{ name = "Arathi Highlands 30-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Arathi Highlands (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept MacKreel's Moonshine | Arathi Highlands 43.2 92.6 | Foggy MacKreel
accept Hints of a New Plague? #658 | Arathi Highlands 60.2 53.8 | Quae
accept Northfold Manor | Arathi Highlands 45.8 47.6 | Captain Nials
accept Worth Its Weight in Gold | Arathi Highlands 46.2 47.8 | Apprentice Kryten
accept Wanted!  Marez Cowl | Arathi Highlands 46.0 47.8 | Wanted Board
accept The Battle for Arathi Basin! #8168 | Arathi Highlands 45.8 45.5 | Field Marshal Oslight
accept Arathor Basic Care Package | Arathi Highlands 46.0 45.2 | Samuel Hawke
turnin The Battle for Arathi Basin! #8168 | Arathi Highlands 45.8 45.5 | Field Marshal Oslight
accept The Battle for Arathi Basin! #8167 | Arathi Highlands 45.8 45.5 | Field Marshal Oslight
do Worth Its Weight in Gold | Arathi Highlands 35.1 46.2
do Northfold Manor | Arathi Highlands 32.2 31.9
accept The Princess Trapped | Arathi Highlands 62.5 33.7 | Shards of Myzrael
do The Princess Trapped | Arathi Highlands 81.9 37.2
turnin The Princess Trapped | Arathi Highlands 84.3 31.0 | Iridescent Shards
accept Stones of Binding | Arathi Highlands 84.3 31.0 | Iridescent Shards
turnin Worth Its Weight in Gold | Arathi Highlands 46.2 47.8 | Apprentice Kryten
turnin Northfold Manor | Arathi Highlands 45.8 47.6 | Captain Nials
accept Stromgarde Badges | Arathi Highlands 45.8 47.6 | Captain Nials
accept Wand over Fist | Arathi Highlands 46.6 47.0 | Skuerto
do Wanted!  Marez Cowl | Arathi Highlands 29.6 63.0
do Stromgarde Badges | Arathi Highlands 25.4 63.4
do Wand over Fist | Arathi Highlands 54.8 81.9
turnin Wand over Fist | Arathi Highlands 46.6 47.0 | Skuerto
accept Trelane's Defenses | Arathi Highlands 46.6 47.0 | Skuerto
accept Wanted!  Otto and Falconcrest | Arathi Highlands 46.0 47.8 | Wanted Board
do Wanted!  Otto and Falconcrest | Arathi Highlands 26.2 65.6
do Trelane's Defenses | Arathi Highlands 18.7 66.5
do Stones of Binding | Arathi Highlands 25.6 28.5
turnin Trelane's Defenses | Arathi Highlands 46.2 47.8 | Apprentice Kryten
accept An Apprentice's Enchantment | Arathi Highlands 46.2 47.8 | Apprentice Kryten
turnin An Apprentice's Enchantment | Arathi Highlands 46.6 47.0 | Skuerto
accept Attack on the Tower | Arathi Highlands 46.6 47.0 | Skuerto
do Attack on the Tower | Arathi Highlands 18.2 68.1
turnin Wanted!  Otto and Falconcrest | Arathi Highlands 45.8 47.6 | Captain Nials
turnin Wanted!  Marez Cowl | Arathi Highlands 45.8 47.6 | Captain Nials
turnin Stromgarde Badges | Arathi Highlands 45.8 47.6 | Captain Nials
turnin Attack on the Tower | Arathi Highlands 46.6 47.0 | Skuerto
accept Malin's Request #697 | Arathi Highlands 46.6 47.0 | Skuerto
do Hints of a New Plague? #658 | Hillsbrad Foothills 45.2 28.3
turnin Hints of a New Plague? #658 | Arathi Highlands 60.2 53.8 | Quae
accept Hints of a New Plague? #657 | Arathi Highlands 60.2 53.8 | Quae
turnin Hints of a New Plague? #657 | Arathi Highlands 60.2 53.9 | Kinelory
accept Hints of a New Plague? #660 | Arathi Highlands 60.2 53.9 | Kinelory
turnin Hints of a New Plague? #660 | Arathi Highlands 60.2 53.8 | Quae
accept Hints of a New Plague? #661 | Arathi Highlands 60.2 53.8 | Quae
accept Land Ho! | Arathi Highlands 31.8 82.7 | Lolo the Lookout
turnin Land Ho! | Arathi Highlands 32.3 81.4 | Shakes O'Breen
accept Deep Sea Salvage | Arathi Highlands 32.8 81.5 | First Mate Nilzlix
accept Drowned Sorrows | Arathi Highlands 34.0 80.8 | Captain Steelgut
accept Sunken Treasure #665 | Arathi Highlands 33.9 80.6 | Professor Phizzlethorpe
do Deep Sea Salvage | Arathi Highlands 23.0 84.5
do Drowned Sorrows | Arathi Highlands 23.4 86.4
turnin Sunken Treasure #665 | Arathi Highlands 33.9 80.4 | Doctor Draxlegauge
accept Sunken Treasure #666 | Arathi Highlands 33.9 80.4 | Doctor Draxlegauge
do Sunken Treasure #666 | Arathi Highlands 21.0 90.2
turnin Sunken Treasure #666 | Arathi Highlands 33.9 80.4 | Doctor Draxlegauge
accept Sunken Treasure #668 | Arathi Highlands 33.9 80.4 | Doctor Draxlegauge
turnin Sunken Treasure #668 | Arathi Highlands 32.3 81.4 | Shakes O'Breen
accept Sunken Treasure #669 | Arathi Highlands 32.3 81.4 | Shakes O'Breen
turnin Stones of Binding | Arathi Highlands 36.2 57.4 | Stone of Inner Binding
accept Breaking the Keystone | Arathi Highlands 36.2 57.4 | Stone of Inner Binding
do Breaking the Keystone | Arathi Highlands 67.7 37.6
turnin Breaking the Keystone | Arathi Highlands 36.1 58.1 | Keystone
accept Myzrael's Allies #653 | Arathi Highlands 36.1 58.1 | Keystone
accept Arathor Standard Care Package | Arathi Highlands 46.0 45.2 | Samuel Hawke
turnin Drowned Sorrows | Arathi Highlands 34.0 80.8 | Captain Steelgut
turnin Deep Sea Salvage | Arathi Highlands 32.8 81.5 | First Mate Nilzlix
accept Death From Below | Arathi Highlands 32.3 81.4 | Shakes O'Breen
turnin Death From Below | Arathi Highlands 32.3 81.4 | Shakes O'Breen
turnin Arathor Standard Care Package | Arathi Highlands 46.0 45.2 | Samuel Hawke
turnin Arathor Basic Care Package | Arathi Highlands 46.0 45.2 | Samuel Hawke
turnin The Battle for Arathi Basin! #8167 | Arathi Highlands 45.8 45.5 | Field Marshal Oslight
accept The Battle for Arathi Basin! #8166 | Arathi Highlands 45.8 45.5 | Field Marshal Oslight
turnin The Battle for Arathi Basin! #8166 | Arathi Highlands 45.8 45.5 | Field Marshal Oslight
accept The Battle for Arathi Basin! #8105 | Arathi Highlands 45.8 45.5 | Field Marshal Oslight
turnin The Battle for Arathi Basin! #8105 | Arathi Highlands 45.8 45.5 | Field Marshal Oslight
accept Arathor Advanced Care Package | Arathi Highlands 46.0 45.2 | Samuel Hawke
turnin Arathor Advanced Care Package | Arathi Highlands 46.0 45.2 | Samuel Hawke
accept Control Five Bases | Arathi Highlands 45.8 45.5 | Field Marshal Oslight
accept Control Four Bases | Arathi Highlands 45.8 45.5 | Field Marshal Oslight
turnin Control Five Bases | Arathi Highlands 45.8 45.5 | Field Marshal Oslight
turnin Control Four Bases | Arathi Highlands 45.8 45.5 | Field Marshal Oslight
# Turned in outside Arathi Highlands: on your way out of the zone.
turnin MacKreel's Moonshine | Hillsbrad Foothills 52.1 58.7 | Brewmeister Bilger
turnin Hints of a New Plague? #661 | Hillsbrad Foothills 50.4 59.0 | Phin Odelic
turnin Malin's Request #697 | Stormwind City 50.5 87.5 | Archmage Malin
turnin Sunken Treasure #669 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
turnin Myzrael's Allies #653 | Ironforge 50.8 5.6 | Gerrig Bonegrip
]==] },
{ name = "Arathi Highlands 33-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Arathi Highlands (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Call to Arms #677 | Arathi Highlands 74.2 33.9 | Drum Fel
accept Hammerfall | Arathi Highlands 72.6 33.9 | Gor'mul
accept Sigil of Strom | Arathi Highlands 73.8 34.0 | Zengu
turnin Hammerfall | Arathi Highlands 74.7 36.3 | Tor'gan
accept Foul Magics #671 | Arathi Highlands 74.7 36.3 | Tor'gan
accept Raising Spirits #672 | Arathi Highlands 74.7 36.3 | Tor'gan
accept The Battle for Arathi Basin! #8171 | Arathi Highlands 73.2 29.7 | Deathmaster Dwire
accept Defiler's Basic Care Package | Arathi Highlands 73.4 29.7 | Rutherford Twing
turnin The Battle for Arathi Basin! #8171 | Arathi Highlands 73.2 29.7 | Deathmaster Dwire
accept The Battle for Arathi Basin! #8170 | Arathi Highlands 73.2 29.7 | Deathmaster Dwire
accept The Princess Trapped | Arathi Highlands 62.5 33.7 | Shards of Myzrael
do The Princess Trapped | Arathi Highlands 81.9 37.2
turnin The Princess Trapped | Arathi Highlands 84.3 31.0 | Iridescent Shards
accept Stones of Binding | Arathi Highlands 84.3 31.0 | Iridescent Shards
do Call to Arms #677 | Arathi Highlands 66.0 62.9
turnin Call to Arms #677 | Arathi Highlands 74.2 33.9 | Drum Fel
accept Call to Arms #678 | Arathi Highlands 74.2 33.9 | Drum Fel
do Foul Magics #671 | Arathi Highlands 32.2 31.9
do Stones of Binding | Arathi Highlands 25.6 28.5
do Raising Spirits #672 | Arathi Highlands 27.2 20.7
do Sigil of Strom | Arathi Highlands 25.4 63.4
do Call to Arms #678 | Arathi Highlands 54.7 78.3
turnin Raising Spirits #672 | Arathi Highlands 74.7 36.3 | Tor'gan
accept Raising Spirits #674 | Arathi Highlands 74.7 36.3 | Tor'gan
turnin Sigil of Strom | Arathi Highlands 73.8 34.0 | Zengu
turnin Call to Arms #678 | Arathi Highlands 74.2 33.9 | Drum Fel
accept Call to Arms #679 | Arathi Highlands 74.2 33.9 | Drum Fel
accept The Broken Sigil | Arathi Highlands 73.8 34.0 | Zengu
accept The Real Threat | Arathi Highlands 74.0 33.1 | Korin Fel
turnin Raising Spirits #674 | Arathi Highlands 72.6 33.9 | Gor'mul
accept Raising Spirits #675 | Arathi Highlands 72.6 33.9 | Gor'mul
turnin Raising Spirits #675 | Arathi Highlands 74.7 36.3 | Tor'gan
accept Guile of the Raptor #701 | Arathi Highlands 74.7 36.3 | Tor'gan
do Guile of the Raptor #701 | Arathi Highlands 47.5 80.7
do Call to Arms #679 | Arathi Highlands 18.7 66.5
do The Real Threat | Arathi Highlands 18.6 66.2
do The Broken Sigil | Arathi Highlands 22.1 59.6
turnin Foul Magics #671 | Arathi Highlands 74.7 36.3 | Tor'gan
turnin Guile of the Raptor #701 | Arathi Highlands 74.7 36.3 | Tor'gan
turnin The Broken Sigil | Arathi Highlands 74.7 36.3 | Tor'gan
accept Guile of the Raptor #702 | Arathi Highlands 74.7 36.3 | Tor'gan
accept Sigil of Thoradin | Arathi Highlands 74.7 36.3 | Tor'gan
turnin Sigil of Thoradin | Arathi Highlands 73.8 34.0 | Zengu
accept Sigil of Arathor | Arathi Highlands 73.8 34.0 | Zengu
turnin Guile of the Raptor #702 | Arathi Highlands 72.6 33.9 | Gor'mul
accept Guile of the Raptor #847 | Arathi Highlands 72.6 33.9 | Gor'mul
accept Foul Magics #673 | Arathi Highlands 74.7 36.3 | Tor'gan
do Sigil of Arathor | Arathi Highlands 33.5 52.1
do Foul Magics #673 | Arathi Highlands 29.6 63.0
accept Drowned Sorrows | Arathi Highlands 34.0 80.8 | Captain Steelgut
accept Sunken Treasure #665 | Arathi Highlands 33.9 80.6 | Professor Phizzlethorpe
accept Land Ho! | Arathi Highlands 31.8 82.7 | Lolo the Lookout
do Drowned Sorrows | Arathi Highlands 23.4 86.4
turnin Land Ho! | Arathi Highlands 32.3 81.4 | Shakes O'Breen
accept Deep Sea Salvage | Arathi Highlands 32.8 81.5 | First Mate Nilzlix
do Deep Sea Salvage | Arathi Highlands 23.0 84.5
turnin Sunken Treasure #665 | Arathi Highlands 33.9 80.4 | Doctor Draxlegauge
accept Sunken Treasure #666 | Arathi Highlands 33.9 80.4 | Doctor Draxlegauge
do Sunken Treasure #666 | Arathi Highlands 21.0 90.2
turnin Sunken Treasure #666 | Arathi Highlands 33.9 80.4 | Doctor Draxlegauge
accept Sunken Treasure #668 | Arathi Highlands 33.9 80.4 | Doctor Draxlegauge
turnin Sunken Treasure #668 | Arathi Highlands 32.3 81.4 | Shakes O'Breen
accept Sunken Treasure #669 | Arathi Highlands 32.3 81.4 | Shakes O'Breen
turnin Sigil of Arathor | Arathi Highlands 73.8 34.0 | Zengu
accept Sigil of Trollbane | Arathi Highlands 73.8 34.0 | Zengu
do Sigil of Trollbane | Arathi Highlands 28.4 58.1
turnin Sigil of Trollbane | Arathi Highlands 73.8 34.0 | Zengu
accept Trol'kalar #645 | Arathi Highlands 73.8 34.0 | Zengu
turnin Trol'kalar #645 | Arathi Highlands 28.9 59.6 | Trollbane's Tomb
accept Trol'kalar #646 | Arathi Highlands 28.9 59.6 | Trollbane's Tomb
turnin The Real Threat | Arathi Highlands 74.0 33.1 | Korin Fel
turnin Call to Arms #679 | Arathi Highlands 74.2 33.9 | Drum Fel
turnin Trol'kalar #646 | Arathi Highlands 73.8 34.0 | Zengu
turnin Stones of Binding | Arathi Highlands 36.2 57.4 | Stone of Inner Binding
accept Breaking the Keystone | Arathi Highlands 36.2 57.4 | Stone of Inner Binding
do Breaking the Keystone | Arathi Highlands 67.7 37.6
turnin Breaking the Keystone | Arathi Highlands 36.1 58.1 | Keystone
accept Myzrael's Allies #688 | Arathi Highlands 36.1 58.1 | Keystone
accept Defiler's Standard Care Package | Arathi Highlands 73.4 29.7 | Rutherford Twing
turnin Drowned Sorrows | Arathi Highlands 34.0 80.8 | Captain Steelgut
turnin Deep Sea Salvage | Arathi Highlands 32.8 81.5 | First Mate Nilzlix
accept Death From Below | Arathi Highlands 32.3 81.4 | Shakes O'Breen
turnin Death From Below | Arathi Highlands 32.3 81.4 | Shakes O'Breen
turnin Myzrael's Allies #688 | Arathi Highlands 74.5 35.6 | Zaruk
turnin Guile of the Raptor #847 | Arathi Highlands 74.7 36.3 | Tor'gan
turnin Foul Magics #673 | Arathi Highlands 74.7 36.3 | Tor'gan
accept Triage #6622 | Arathi Highlands 73.4 36.9 | Doctor Gregory Victor
turnin The Battle for Arathi Basin! #8170 | Arathi Highlands 73.2 29.7 | Deathmaster Dwire
accept The Battle for Arathi Basin! #8169 | Arathi Highlands 73.2 29.7 | Deathmaster Dwire
turnin The Battle for Arathi Basin! #8169 | Arathi Highlands 73.2 29.7 | Deathmaster Dwire
turnin Triage #6622 | Arathi Highlands 73.4 36.9 | Doctor Gregory Victor
accept The Battle for Arathi Basin! #8120 | Arathi Highlands 73.2 29.7 | Deathmaster Dwire
accept Elemental Leatherworking #5146 | Arathi Highlands 28.3 45.1 | Brumn Winterhoof
do Elemental Leatherworking #5146 | Feralas 45.4 68.0
turnin Elemental Leatherworking #5146 | Arathi Highlands 28.3 45.1 | Brumn Winterhoof
turnin The Battle for Arathi Basin! #8120 | Arathi Highlands 73.2 29.7 | Deathmaster Dwire
turnin Defiler's Basic Care Package | Arathi Highlands 73.4 29.7 | Rutherford Twing
turnin Defiler's Standard Care Package | Arathi Highlands 73.4 29.7 | Rutherford Twing
accept Defiler's Advanced Care Package | Arathi Highlands 73.4 29.7 | Rutherford Twing
turnin Defiler's Advanced Care Package | Arathi Highlands 73.4 29.7 | Rutherford Twing
accept Take Five Bases | Arathi Highlands 73.2 29.7 | Deathmaster Dwire
accept Take Four Bases | Arathi Highlands 73.2 29.7 | Deathmaster Dwire
turnin Take Five Bases | Arathi Highlands 73.2 29.7 | Deathmaster Dwire
turnin Take Four Bases | Arathi Highlands 73.2 29.7 | Deathmaster Dwire
# Turned in outside Arathi Highlands: on your way out of the zone.
turnin Sunken Treasure #669 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
]==] },
{ name = "Badlands 35-50 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Badlands (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Power Stones | Badlands 42.4 52.9 | Rigglefuzz
accept Flash Bomb Recipe | Badlands 42.4 52.9 | Rigglefuzz
accept Pearl Diving | Badlands 42.4 52.9 | Rigglefuzz
accept Indurium | Badlands 42.2 52.7 | Martek the Exiled
accept Barbecued Buzzard Wings | Badlands 42.4 52.9 | Rigglefuzz
do Indurium | Badlands 49.7 64.3
turnin Indurium | Badlands 42.2 52.7 | Martek the Exiled
accept News for Fizzle | Badlands 42.2 52.7 | Martek the Exiled
do Power Stones | Badlands 44.4 9.9
turnin Flash Bomb Recipe | Badlands 42.4 52.9 | Rigglefuzz
turnin Power Stones | Badlands 42.4 52.9 | Rigglefuzz
do Pearl Diving | Stranglethorn Vale 24.4 24.8
do Barbecued Buzzard Wings | Arathi Highlands 28.1 34.4
turnin Pearl Diving | Badlands 42.4 52.9 | Rigglefuzz
turnin Barbecued Buzzard Wings | Badlands 42.4 52.9 | Rigglefuzz
accept A Dwarf and His Tools | Badlands 53.4 43.4 | Prospector Ryedol
accept Mirages | Badlands 53.8 43.3 | Sigrun Ironhew
accept Prospect of Faith #724 | Badlands 53.4 43.4 | Prospector Ryedol
accept A Sign of Hope #720 | Badlands 53.0 33.9 | Crumpled Map
do A Dwarf and His Tools | Badlands 52.4 31.2
do Mirages | Badlands 66.9 23.4
turnin A Sign of Hope #720 | Badlands 53.4 43.4 | Prospector Ryedol
turnin Mirages | Badlands 53.8 43.3 | Sigrun Ironhew
accept A Sign of Hope #721 | Badlands 53.4 43.4 | Prospector Ryedol
accept Scrounging | Badlands 53.8 43.3 | Sigrun Ironhew
accept Coolant Heads Prevail | Badlands 26.0 44.9 | Lotwil Veriatus
accept Study of the Elements: Rock #710 | Badlands 26.0 44.9 | Lotwil Veriatus
do Study of the Elements: Rock #710 | Badlands 20.1 43.2
turnin Study of the Elements: Rock #710 | Badlands 26.0 44.9 | Lotwil Veriatus
accept Study of the Elements: Rock #711 | Badlands 26.0 44.9 | Lotwil Veriatus
do Scrounging | Badlands 12.5 74.4
do Study of the Elements: Rock #711 | Badlands 45.4 81.4
accept Solution to Doom | Badlands 51.4 76.9 | Theldurin the Lost
accept The Lost Fragments | Badlands 51.4 76.9 | Theldurin the Lost
do The Lost Fragments | Badlands 53.7 82.4
turnin Study of the Elements: Rock #711 | Badlands 26.0 44.9 | Lotwil Veriatus
accept Study of the Elements: Rock #712 | Badlands 26.0 44.9 | Lotwil Veriatus
do Study of the Elements: Rock #712 | Badlands 5.5 77.0
turnin Study of the Elements: Rock #712 | Badlands 26.0 44.9 | Lotwil Veriatus
accept Stone Is Better than Cloth | Badlands 25.8 44.2 | Lucien Tosselwrench
do Coolant Heads Prevail | Un'Goro Crater 47.2 31.9
do Solution to Doom | Loch Modan 38.6 93.2
turnin Coolant Heads Prevail | Badlands 26.0 44.9 | Lotwil Veriatus
accept Gyro... What? | Badlands 26.0 44.9 | Lotwil Veriatus
turnin Solution to Doom | Badlands 51.4 76.9 | Theldurin the Lost
accept To Ironforge for Yagyin's Digest | Badlands 51.4 76.9 | Theldurin the Lost
do Gyro... What? | Stranglethorn Vale 42.0 44.6
turnin Gyro... What? | Badlands 26.0 44.9 | Lotwil Veriatus
accept Liquid Stone | Badlands 25.8 44.2 | Lucien Tosselwrench
accept This Is Going to Be Hard #734 | Badlands 26.0 44.9 | Lotwil Veriatus
turnin This Is Going to Be Hard #734 | Badlands 25.8 44.2 | Lucien Tosselwrench
accept This Is Going to Be Hard #777 | Badlands 25.8 44.2 | Lucien Tosselwrench
accept Murdaloc | Badlands 50.9 62.4 | Battered Dwarven Skeleton
do Murdaloc | Badlands 49.6 66.3
do Liquid Stone | Duskwood 25.1 38.2
accept Tremors of the Earth #732 | Badlands 61.9 54.3 | Garek
do Tremors of the Earth #732 | Badlands 12.6 75.5
accept Fiery Blaze Enchantments | Badlands 53.8 43.3 | Sigrun Ironhew
turnin Liquid Stone | Badlands 25.8 44.2 | Lucien Tosselwrench
turnin Stone Is Better than Cloth | Badlands 25.8 44.2 | Lucien Tosselwrench
turnin This Is Going to Be Hard #777 | Badlands 26.0 44.9 | Lotwil Veriatus
accept This Is Going to Be Hard #778 | Badlands 26.0 44.9 | Lotwil Veriatus
turnin This Is Going to Be Hard #778 | Badlands 26.0 44.9 | Lotwil Veriatus
do Fiery Blaze Enchantments | Badlands 82.1 51.8
turnin A Dwarf and His Tools | Badlands 53.4 43.4 | Prospector Ryedol
turnin Scrounging | Badlands 53.8 43.3 | Sigrun Ironhew
turnin Fiery Blaze Enchantments | Badlands 53.8 43.3 | Sigrun Ironhew
turnin Tremors of the Earth #732 | Badlands 61.9 54.3 | Garek
accept Tremors of the Earth #717 | Badlands 61.9 54.3 | Garek
turnin Tremors of the Earth #717 | Badlands 61.9 54.3 | Garek
accept Seal of the Earth #779 | Badlands 81.5 49.9 | Seal of the Earth
do Seal of the Earth #779 | Badlands 83.5 32.8
turnin Seal of the Earth #779 | Badlands 81.5 49.9 | Seal of the Earth
turnin The Lost Fragments | Badlands 51.4 76.9 | Theldurin the Lost
accept Summoning the Princess | Badlands 51.4 76.9 | Theldurin the Lost
# Turned in outside Badlands: on your way out of the zone.
turnin A Sign of Hope #721 | Loch Modan 37.3 85.8 | Hammertoe Grez
turnin News for Fizzle | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
turnin Prospect of Faith #724 | Ironforge 77.5 11.8 | Historian Karnik
turnin To Ironforge for Yagyin's Digest | Ironforge 50.8 5.6 | Gerrig Bonegrip
turnin Murdaloc | Loch Modan 65.9 65.6 | Prospector Ironband
turnin Summoning the Princess | Arathi Highlands 62.5 33.7 | Shards of Myzrael
]==] },
{ name = "Badlands 37-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Badlands (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Power Stones | Badlands 42.4 52.9 | Rigglefuzz
accept Flash Bomb Recipe | Badlands 42.4 52.9 | Rigglefuzz
accept Pearl Diving | Badlands 42.4 52.9 | Rigglefuzz
accept Indurium | Badlands 42.2 52.7 | Martek the Exiled
accept Barbecued Buzzard Wings | Badlands 42.4 52.9 | Rigglefuzz
do Indurium | Badlands 49.7 64.3
accept Solution to Doom | Badlands 51.4 76.9 | Theldurin the Lost
accept The Lost Fragments | Badlands 51.4 76.9 | Theldurin the Lost
do The Lost Fragments | Badlands 53.7 82.4
turnin Indurium | Badlands 42.2 52.7 | Martek the Exiled
accept News for Fizzle | Badlands 42.2 52.7 | Martek the Exiled
accept Coolant Heads Prevail | Badlands 26.0 44.9 | Lotwil Veriatus
accept Study of the Elements: Rock #710 | Badlands 26.0 44.9 | Lotwil Veriatus
do Study of the Elements: Rock #710 | Badlands 20.1 43.2
accept Coyote Thieves | Badlands 6.5 47.2 | Neeka Bloodscar
accept Report to Helgrum | Badlands 6.5 47.2 | Neeka Bloodscar
turnin Study of the Elements: Rock #710 | Badlands 26.0 44.9 | Lotwil Veriatus
accept Study of the Elements: Rock #711 | Badlands 26.0 44.9 | Lotwil Veriatus
accept Badlands Reagent Run #2258 | Badlands 2.4 46.1 | Jarkal Mossmeld
do Badlands Reagent Run #2258 | Badlands 48.6 55.4
do Coyote Thieves | Badlands 49.8 46.2
do Study of the Elements: Rock #711 | Badlands 45.4 81.4
turnin Study of the Elements: Rock #711 | Badlands 26.0 44.9 | Lotwil Veriatus
accept Study of the Elements: Rock #712 | Badlands 26.0 44.9 | Lotwil Veriatus
turnin Badlands Reagent Run #2258 | Badlands 2.4 46.1 | Jarkal Mossmeld
accept Uldaman Reagent Run #2202 | Badlands 2.4 46.1 | Jarkal Mossmeld
do Study of the Elements: Rock #712 | Badlands 5.5 77.0
turnin Study of the Elements: Rock #712 | Badlands 26.0 44.9 | Lotwil Veriatus
accept Stone Is Better than Cloth | Badlands 25.8 44.2 | Lucien Tosselwrench
do Power Stones | Badlands 44.4 9.9
turnin Flash Bomb Recipe | Badlands 42.4 52.9 | Rigglefuzz
turnin Power Stones | Badlands 42.4 52.9 | Rigglefuzz
do Pearl Diving | Stranglethorn Vale 24.4 24.8
do Barbecued Buzzard Wings | Arathi Highlands 28.1 34.4
do Solution to Doom | Loch Modan 38.6 93.2
do Uldaman Reagent Run #2202 | Loch Modan 37.6 91.6
do Coolant Heads Prevail | Un'Goro Crater 47.2 31.9
turnin Pearl Diving | Badlands 42.4 52.9 | Rigglefuzz
turnin Barbecued Buzzard Wings | Badlands 42.4 52.9 | Rigglefuzz
turnin Coolant Heads Prevail | Badlands 26.0 44.9 | Lotwil Veriatus
accept Gyro... What? | Badlands 26.0 44.9 | Lotwil Veriatus
accept Translating the Journal #2338 | Badlands 2.4 46.1 | Jarkal Mossmeld
turnin Translating the Journal #2338 | Badlands 2.4 46.1 | Jarkal Mossmeld
accept Find the Gems and Power Source | Badlands 2.4 46.1 | Jarkal Mossmeld
turnin Find the Gems and Power Source | Badlands 2.4 46.1 | Jarkal Mossmeld
accept Deliver the Gems | Badlands 2.4 46.1 | Jarkal Mossmeld
turnin Solution to Doom | Badlands 51.4 76.9 | Theldurin the Lost
accept To the Undercity for Yagyin's Digest | Badlands 51.4 76.9 | Theldurin the Lost
do Gyro... What? | Stranglethorn Vale 42.0 44.6
turnin Gyro... What? | Badlands 26.0 44.9 | Lotwil Veriatus
accept Liquid Stone | Badlands 25.8 44.2 | Lucien Tosselwrench
accept This Is Going to Be Hard #734 | Badlands 26.0 44.9 | Lotwil Veriatus
turnin This Is Going to Be Hard #734 | Badlands 25.8 44.2 | Lucien Tosselwrench
accept This Is Going to Be Hard #777 | Badlands 25.8 44.2 | Lucien Tosselwrench
turnin This Is Going to Be Hard #777 | Badlands 26.0 44.9 | Lotwil Veriatus
accept This Is Going to Be Hard #778 | Badlands 26.0 44.9 | Lotwil Veriatus
do Liquid Stone | Duskwood 25.1 38.2
turnin Uldaman Reagent Run #2202 | Badlands 2.4 46.1 | Jarkal Mossmeld
accept Broken Alliances #782 | Badlands 2.9 45.6 | Gorn
accept Badlands Reagent Run II #2203 | Badlands 2.4 46.1 | Jarkal Mossmeld
do Broken Alliances #782 | Badlands 12.6 75.5
turnin Broken Alliances #782 | Badlands 2.9 45.6 | Gorn
accept Broken Alliances #793 | Badlands 2.9 45.6 | Gorn
turnin The Lost Fragments | Badlands 51.4 76.9 | Theldurin the Lost
accept Summoning the Princess | Badlands 51.4 76.9 | Theldurin the Lost
accept Seal of the Earth #779 | Badlands 81.5 49.9 | Seal of the Earth
do Seal of the Earth #779 | Badlands 83.5 32.8
accept Disharmony of Flame | Badlands 3.3 48.3 | Thunderheart
accept Dreadmaul Rock | Badlands 3.4 48.1 | Thal'trak Proudtusk
accept KILL ON SIGHT: Dark Iron Dwarves | Badlands 3.7 47.4 | WANTED
accept The Last Element | Badlands 2.9 47.8 | Shadowmage Vivian Lagrave
turnin Disharmony of Flame | Badlands 3.3 48.3 | Thunderheart
turnin KILL ON SIGHT: Dark Iron Dwarves | Badlands 5.8 47.5 | Warlord Goretooth
accept Commander Gor'shak | Badlands 6.0 47.7 | Galamav the Marksman
do The Last Element | Searing Gorge 51.2 46.8
turnin Badlands Reagent Run II #2203 | Badlands 2.4 46.1 | Jarkal Mossmeld
turnin Broken Alliances #793 | Badlands 2.9 45.6 | Gorn
accept KILL ON SIGHT: High Ranking Dark Iron Officials | Badlands 3.9 46.7 | KILL ON SIGHT
accept Lost Thunderbrew Recipe | Badlands 2.9 47.8 | Shadowmage Vivian Lagrave
accept Disharmony of Fire | Badlands 3.3 48.3 | Thunderheart
accept Dragonscale Leatherworking #5145 | Badlands 62.7 57.4 | Thorkaf Dragoneye
turnin Seal of the Earth #779 | Badlands 81.5 49.9 | Seal of the Earth
accept Seal of the Earth #795 | Badlands 81.5 49.9 | Seal of the Earth
do Seal of the Earth #795 | Badlands 83.5 32.8
turnin Seal of the Earth #795 | Badlands 81.5 49.9 | Seal of the Earth
do Dragonscale Leatherworking #5145 | Feralas 54.4 10.2
turnin Dragonscale Leatherworking #5145 | Badlands 62.7 57.4 | Thorkaf Dragoneye
accept The Rise of the Machines #4061 | Badlands 3.0 47.8 | Hierophant Theodora Mulvadania
do The Rise of the Machines #4061 | Burning Steppes 61.1 35.4
turnin The Rise of the Machines #4061 | Badlands 3.0 47.8 | Hierophant Theodora Mulvadania
accept The Rise of the Machines #4062 | Badlands 3.0 47.8 | Hierophant Theodora Mulvadania
turnin Liquid Stone | Badlands 25.8 44.2 | Lucien Tosselwrench
turnin This Is Going to Be Hard #778 | Badlands 26.0 44.9 | Lotwil Veriatus
turnin Stone Is Better than Cloth | Badlands 25.8 44.2 | Lucien Tosselwrench
turnin The Rise of the Machines #4062 | Badlands 26.0 44.9 | Lotwil Veriatus
accept The Rise of the Machines #4063 | Badlands 26.0 44.9 | Lotwil Veriatus
turnin The Rise of the Machines #4063 | Badlands 26.0 44.9 | Lotwil Veriatus
turnin KILL ON SIGHT: High Ranking Dark Iron Officials | Badlands 5.8 47.5 | Warlord Goretooth
turnin Commander Gor'shak | Badlands 6.0 47.7 ?
turnin Coyote Thieves | Badlands 6.5 47.2 | Neeka Bloodscar
accept Grark Lorkrub | Badlands 5.9 47.6 | Lexlort
accept Operation: Death to Angerforge | Badlands 5.8 47.5 | Warlord Goretooth
turnin Operation: Death to Angerforge | Badlands 5.8 47.5 | Warlord Goretooth
accept Operative Bijou | Badlands 5.9 47.6 | Lexlort
accept The Pack Mistress | Badlands 6.0 47.7 | Galamav the Marksman
accept Warlord's Command | Badlands 5.8 47.5 | Warlord Goretooth
turnin Operative Bijou | Badlands 5.9 47.6 ?
turnin The Pack Mistress | Badlands 6.0 47.7 | Galamav the Marksman
do Warlord's Command | Redridge Mountains 64.7 56.1
turnin Warlord's Command | Badlands 5.8 47.5 | Warlord Goretooth
accept Eitrigg's Wisdom | Badlands 5.8 47.5 | Warlord Goretooth
turnin Dreadmaul Rock | Badlands 3.4 48.1 ?
turnin The Last Element | Badlands 2.9 47.8 | Shadowmage Vivian Lagrave
turnin Lost Thunderbrew Recipe | Badlands 2.9 47.8 | Shadowmage Vivian Lagrave
turnin Disharmony of Fire | Badlands 3.3 48.3 | Thunderheart
accept The Darkstone Tablet | Badlands 2.9 47.8 | Shadowmage Vivian Lagrave
turnin The Darkstone Tablet | Badlands 2.9 47.8 | Shadowmage Vivian Lagrave
# Turned in outside Badlands: on your way out of the zone.
turnin News for Fizzle | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
turnin Report to Helgrum | Swamp of Sorrows 47.7 55.2 | Helgrum the Swift
turnin To the Undercity for Yagyin's Digest | Undercity 53.7 54.5 | Keeper Bel'dugur
turnin Deliver the Gems | Orgrimmar 59.5 36.6 | Dran Droffers
turnin Summoning the Princess | Arathi Highlands 62.5 33.7 | Shards of Myzrael
turnin Grark Lorkrub | Burning Steppes 40.2 34.2 | Grark Lorkrub
turnin Eitrigg's Wisdom | Orgrimmar 31.7 37.8 | Thrall
]==] },
{ name = "Blasted Lands 47-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Blasted Lands (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept A Boar's Vitality | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept Snickerfang Jowls | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept The Basilisk's Bite | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
accept The Decisive Striker | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept Vulture's Vigor | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
do The Basilisk's Bite | Blasted Lands 58.6 28.3
do A Boar's Vitality | Blasted Lands 58.2 30.4
do Snickerfang Jowls | Blasted Lands 58.6 35.6
do Vulture's Vigor | Blasted Lands 58.6 35.6
do The Decisive Striker | Blasted Lands 53.6 39.1
accept Nekrum's Medallion | Blasted Lands 66.9 19.5 | Thadius Grimshade
turnin Nekrum's Medallion | Blasted Lands 66.9 19.5 | Thadius Grimshade
accept The Divination | Blasted Lands 66.9 19.5 | Thadius Grimshade
turnin The Divination | Blasted Lands 66.9 19.5 | Thadius Grimshade
accept Return to the Hinterlands | Blasted Lands 66.9 19.5 | Thadius Grimshade
turnin The Basilisk's Bite | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
turnin A Boar's Vitality | Blasted Lands 50.6 14.2 | Bloodmage Drazial
turnin Snickerfang Jowls | Blasted Lands 50.6 14.2 | Bloodmage Drazial
turnin Vulture's Vigor | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
turnin The Decisive Striker | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept Infallible Mind | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
accept Rage of Ages | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept Salt of the Scorpok | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept Spirit of the Boar | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept Spiritual Domination | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
do Infallible Mind | Blasted Lands 58.6 28.3
do Spirit of the Boar | Blasted Lands 58.2 30.4
do Rage of Ages | Blasted Lands 58.6 35.6
do Spiritual Domination | Blasted Lands 58.6 35.6
do Salt of the Scorpok | Blasted Lands 53.6 39.1
turnin Infallible Mind | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
turnin Spirit of the Boar | Blasted Lands 50.6 14.2 | Bloodmage Drazial
turnin Rage of Ages | Blasted Lands 50.6 14.2 | Bloodmage Drazial
turnin Spiritual Domination | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
turnin Salt of the Scorpok | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept Ragnar Thunderbrew | Blasted Lands 63.6 20.6 | Enohar Thunderbrew
accept Everything Counts In Large Amounts | Blasted Lands 52.0 35.6 | Kum'isha the Collector
accept To Serve Kum'isha | Blasted Lands 52.0 35.6 | Kum'isha the Collector
do Everything Counts In Large Amounts | Blasted Lands 42.2 15.3
do To Serve Kum'isha | Blasted Lands 42.2 15.3
turnin Everything Counts In Large Amounts | Blasted Lands 52.0 35.6 | Kum'isha the Collector
turnin To Serve Kum'isha | Blasted Lands 52.0 35.6 | Kum'isha the Collector
accept Kum'isha's Endeavors | Blasted Lands 52.0 35.6 | Kum'isha the Collector
accept One Draenei's Junk... | Blasted Lands 52.0 35.6 | Kum'isha the Collector
do Kum'isha's Endeavors | Blasted Lands 42.2 15.3
do One Draenei's Junk... | Blasted Lands 42.2 15.3
turnin Kum'isha's Endeavors | Blasted Lands 52.0 35.6 | Kum'isha the Collector
turnin One Draenei's Junk... | Blasted Lands 52.0 35.6 | Kum'isha the Collector
accept Petty Squabbles | Blasted Lands 67.6 19.3 | Ambassador Ardalan
accept Bellowrage the Elder | Blasted Lands 57.9 54.9 | Elder Bellowrage
turnin Bellowrage the Elder | Blasted Lands 57.9 54.9 | Elder Bellowrage
accept Suppression | Blasted Lands 34.1 50.1 | Daio the Decrepit
accept The Prison's Bindings | Blasted Lands 34.1 50.1 | Daio the Decrepit
accept The Prison's Casing | Blasted Lands 34.1 50.1 | Daio the Decrepit
turnin Suppression | Blasted Lands 34.1 50.1 | Daio the Decrepit
turnin The Prison's Bindings | Blasted Lands 34.1 50.1 | Daio the Decrepit
do The Prison's Casing | Winterspring 55.5 84.2
turnin The Prison's Casing | Blasted Lands 34.1 50.1 | Daio the Decrepit
# Turned in outside Blasted Lands: on your way out of the zone.
turnin Return to the Hinterlands | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
turnin Ragnar Thunderbrew | Dun Morogh 46.8 52.4 | Ragnar Thunderbrew
turnin Petty Squabbles | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
]==] },
{ name = "Blasted Lands 50-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Blasted Lands (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept A Boar's Vitality | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept Snickerfang Jowls | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept The Basilisk's Bite | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
accept The Decisive Striker | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept Vulture's Vigor | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
do The Basilisk's Bite | Blasted Lands 58.6 28.3
do A Boar's Vitality | Blasted Lands 58.2 30.4
do Snickerfang Jowls | Blasted Lands 58.6 35.6
do Vulture's Vigor | Blasted Lands 58.6 35.6
do The Decisive Striker | Blasted Lands 53.6 39.1
turnin The Basilisk's Bite | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
turnin A Boar's Vitality | Blasted Lands 50.6 14.2 | Bloodmage Drazial
turnin Snickerfang Jowls | Blasted Lands 50.6 14.2 | Bloodmage Drazial
turnin Vulture's Vigor | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
turnin The Decisive Striker | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept Infallible Mind | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
accept Rage of Ages | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept Salt of the Scorpok | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept Spirit of the Boar | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept Spiritual Domination | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
do Infallible Mind | Blasted Lands 58.6 28.3
do Spirit of the Boar | Blasted Lands 58.2 30.4
do Rage of Ages | Blasted Lands 58.6 35.6
do Spiritual Domination | Blasted Lands 58.6 35.6
do Salt of the Scorpok | Blasted Lands 53.6 39.1
turnin Infallible Mind | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
turnin Spirit of the Boar | Blasted Lands 50.6 14.2 | Bloodmage Drazial
turnin Rage of Ages | Blasted Lands 50.6 14.2 | Bloodmage Drazial
turnin Spiritual Domination | Blasted Lands 50.6 14.3 | Bloodmage Lynnore
turnin Salt of the Scorpok | Blasted Lands 50.6 14.2 | Bloodmage Drazial
accept Everything Counts In Large Amounts | Blasted Lands 52.0 35.6 | Kum'isha the Collector
accept To Serve Kum'isha | Blasted Lands 52.0 35.6 | Kum'isha the Collector
do Everything Counts In Large Amounts | Blasted Lands 42.2 15.3
do To Serve Kum'isha | Blasted Lands 42.2 15.3
turnin Everything Counts In Large Amounts | Blasted Lands 52.0 35.6 | Kum'isha the Collector
turnin To Serve Kum'isha | Blasted Lands 52.0 35.6 | Kum'isha the Collector
accept Kum'isha's Endeavors | Blasted Lands 52.0 35.6 | Kum'isha the Collector
accept One Draenei's Junk... | Blasted Lands 52.0 35.6 | Kum'isha the Collector
do Kum'isha's Endeavors | Blasted Lands 42.2 15.3
do One Draenei's Junk... | Blasted Lands 42.2 15.3
turnin Kum'isha's Endeavors | Blasted Lands 52.0 35.6 | Kum'isha the Collector
turnin One Draenei's Junk... | Blasted Lands 52.0 35.6 | Kum'isha the Collector
accept Bellowrage the Elder | Blasted Lands 57.9 54.9 | Elder Bellowrage
turnin Bellowrage the Elder | Blasted Lands 57.9 54.9 | Elder Bellowrage
accept Suppression | Blasted Lands 34.1 50.1 | Daio the Decrepit
accept The Prison's Bindings | Blasted Lands 34.1 50.1 | Daio the Decrepit
accept The Prison's Casing | Blasted Lands 34.1 50.1 | Daio the Decrepit
turnin Suppression | Blasted Lands 34.1 50.1 | Daio the Decrepit
turnin The Prison's Bindings | Blasted Lands 34.1 50.1 | Daio the Decrepit
do The Prison's Casing | Winterspring 55.5 84.2
turnin The Prison's Casing | Blasted Lands 34.1 50.1 | Daio the Decrepit
]==] },
{ name = "Tirisfal Glades 1-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Tirisfal Glades (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Piercing the Veil | Tirisfal Glades 31.0 66.4 | Venya Marthand
do Piercing the Veil | Tirisfal Glades 34.6 64.4
accept A Rogue's Deal #8 | Tirisfal Glades 38.2 56.8 | Calvin Montague
accept Rude Awakening | Tirisfal Glades 30.2 71.6 | Undertaker Mordo
turnin Rude Awakening | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
accept The Mindless Ones | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
do The Mindless Ones | Tirisfal Glades 34.6 62.8
turnin The Mindless Ones | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
accept Encrypted Scroll | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
accept Glyphic Scroll | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
accept Hallowed Scroll | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
accept Simple Scroll | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
accept Tainted Scroll | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
accept The Damned | Tirisfal Glades 30.9 66.0 | Novice Elreth
accept Rattling the Rattlecages | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
do Rattling the Rattlecages | Tirisfal Glades 34.6 64.4
do The Damned | Tirisfal Glades 36.9 63.5
turnin The Damned | Tirisfal Glades 30.9 66.0 | Novice Elreth
accept Scavenging Deathknell | Tirisfal Glades 31.6 65.6 | Deathguard Saltain
accept Night Web's Hollow | Tirisfal Glades 32.2 66.0 | Executor Arren
accept Marla's Last Wish | Tirisfal Glades 30.9 66.0 | Novice Elreth
do Marla's Last Wish | Tirisfal Glades 31.2 65.1
do Scavenging Deathknell | Tirisfal Glades 32.9 64.6
do Night Web's Hollow | Tirisfal Glades 27.8 57.0
turnin Night Web's Hollow | Tirisfal Glades 32.2 66.0 | Executor Arren
accept The Scarlet Crusade | Tirisfal Glades 32.2 66.0 | Executor Arren
do The Scarlet Crusade | Tirisfal Glades 38.3 65.1
turnin The Scarlet Crusade | Tirisfal Glades 32.2 66.0 | Executor Arren
accept The Red Messenger | Tirisfal Glades 32.2 66.0 | Executor Arren
do The Red Messenger | Tirisfal Glades 36.6 68.5
turnin The Red Messenger | Tirisfal Glades 32.2 66.0 | Executor Arren
accept Vital Intelligence | Tirisfal Glades 32.2 66.0 | Executor Arren
turnin A Rogue's Deal #8 | Tirisfal Glades 61.7 52.0 | Innkeeper Renee
accept Graverobbers | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
accept A Putrid Task | Tirisfal Glades 58.2 51.4 | Deathguard Dillinger
do A Putrid Task | Tirisfal Glades 52.2 52.3
accept Fields of Grief #365 | Tirisfal Glades 40.9 54.2 | Deathguard Simmer
accept A Rogue's Deal #590 | Tirisfal Glades 38.2 56.8 | Calvin Montague
turnin A Rogue's Deal #590 | Tirisfal Glades 38.2 56.8 | Calvin Montague
do Fields of Grief #365 | Tirisfal Glades 32.6 47.0
do Graverobbers | Tirisfal Glades 57.7 41.9
turnin Vital Intelligence | Tirisfal Glades 60.6 51.8 | Executor Zygand
turnin Fields of Grief #365 | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
accept Fields of Grief #407 | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
turnin Graverobbers | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
accept At War With The Scarlet Crusade #427 | Tirisfal Glades 60.6 51.8 | Executor Zygand
accept The Prodigal Lich | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
accept Gordo's Task | Tirisfal Glades 43.1 54.7 | Gordo
do Gordo's Task | Tirisfal Glades 46.3 53.5
do At War With The Scarlet Crusade #427 | Tirisfal Glades 31.8 51.1
turnin Scavenging Deathknell | Tirisfal Glades 31.6 65.6 | Deathguard Saltain
turnin Marla's Last Wish | Tirisfal Glades 30.9 66.0 | Novice Elreth
turnin Piercing the Veil | Tirisfal Glades 31.0 66.4 | Venya Marthand
turnin Glyphic Scroll | Tirisfal Glades 30.9 66.1 | Isabella
turnin Simple Scroll | Tirisfal Glades 32.7 65.6 | Dannal Stern
turnin Encrypted Scroll | Tirisfal Glades 32.5 65.6 | David Trias
turnin Hallowed Scroll | Tirisfal Glades 31.1 66.0 | Dark Cleric Duesten
turnin Tainted Scroll | Tirisfal Glades 30.9 66.3 | Maximillion
turnin Rattling the Rattlecages | Tirisfal Glades 30.8 66.2 | Shadow Priest Sarvis
accept In Favor of Darkness | Tirisfal Glades 31.1 66.0 | Dark Cleric Duesten
turnin Gordo's Task | Tirisfal Glades 57.4 48.8 | Junior Apothecary Holland
accept Doom Weed | Tirisfal Glades 57.4 48.8 | Junior Apothecary Holland
do Doom Weed | Tirisfal Glades 58.8 40.6
turnin Doom Weed | Tirisfal Glades 57.4 48.8 | Junior Apothecary Holland
accept The Dormant Shade | Tirisfal Glades 66.6 44.9 | Lillith's Dinner Table
accept Candles of Beckoning | Tirisfal Glades 68.2 42.0 | Crate of Candles
accept Proving Allegiance | Tirisfal Glades 68.2 41.9 | Gunther Arcanus
turnin Candles of Beckoning | Tirisfal Glades 68.2 42.0 | Crate of Candles
turnin Proving Allegiance | Tirisfal Glades 68.2 41.9 | Gunther Arcanus
accept The Prodigal Lich Returns | Tirisfal Glades 68.2 41.9 | Gunther Arcanus
turnin At War With The Scarlet Crusade #427 | Tirisfal Glades 60.6 51.8 | Executor Zygand
turnin In Favor of Darkness | Tirisfal Glades 61.6 52.2 | Dark Cleric Beryl
accept Garments of Darkness | Tirisfal Glades 61.6 52.2 | Dark Cleric Beryl
accept Proof of Demise | Tirisfal Glades 60.9 52.0 | Deathguard Burgess
accept At War With The Scarlet Crusade #370 | Tirisfal Glades 60.6 51.8 | Executor Zygand
accept Forsaken Duties | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
accept Wanted: Maggot Eye | Tirisfal Glades 60.7 51.5 | Wanted!
accept A New Plague #367 | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
turnin A Putrid Task | Tirisfal Glades 58.2 51.4 | Deathguard Dillinger
accept The Mills Overrun | Tirisfal Glades 58.2 51.4 | Deathguard Dillinger
do Garments of Darkness | Tirisfal Glades 59.2 46.5
do Wanted: Maggot Eye | Tirisfal Glades 58.7 30.8
do The Mills Overrun | Tirisfal Glades 49.1 31.6
do Proof of Demise | Tirisfal Glades 31.8 51.1
do At War With The Scarlet Crusade #370 | Tirisfal Glades 46.1 65.1
turnin At War With The Scarlet Crusade #370 | Tirisfal Glades 60.6 51.8 | Executor Zygand
accept At War With The Scarlet Crusade #371 | Tirisfal Glades 60.6 51.8 | Executor Zygand
accept The Haunted Mills | Tirisfal Glades 61.7 52.3 | Coleman Farthing
accept Deaths in the Family | Tirisfal Glades 61.7 52.3 | Coleman Farthing
accept The Chill of Death | Tirisfal Glades 61.9 52.7 | Gretchen Dedmar
turnin Forsaken Duties | Tirisfal Glades 65.5 60.2 | Deathguard Linnea
accept Return to the Magistrate | Tirisfal Glades 65.5 60.2 | Deathguard Linnea
accept Rear Guard Patrol | Tirisfal Glades 65.5 60.2 | Deathguard Linnea
do The Chill of Death | Tirisfal Glades 75.6 55.8
do At War With The Scarlet Crusade #371 | Tirisfal Glades 78.8 56.1
do Rear Guard Patrol | Tirisfal Glades 77.8 59.5
do A New Plague #367 | Tirisfal Glades 88.2 41.7
turnin At War With The Scarlet Crusade #371 | Tirisfal Glades 60.6 51.8 | Executor Zygand
accept At War With The Scarlet Crusade #372 | Tirisfal Glades 60.6 51.8 | Executor Zygand
turnin A New Plague #367 | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
accept A New Plague #368 | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
do The Haunted Mills | Tirisfal Glades 47.3 40.8
do Deaths in the Family | Tirisfal Glades 46.7 29.3
do A New Plague #368 | Tirisfal Glades 34.3 44.2
turnin A New Plague #368 | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
accept A New Plague #369 | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
turnin Deaths in the Family | Tirisfal Glades 61.7 52.3 | Coleman Farthing
accept Speak with Sevren | Tirisfal Glades 61.7 52.3 | Coleman Farthing
turnin Speak with Sevren | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
accept The Family Crypt | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
turnin Rear Guard Patrol | Tirisfal Glades 65.5 60.2 | Deathguard Linnea
do A New Plague #369 | Tirisfal Glades 86.0 52.5
do At War With The Scarlet Crusade #372 | Tirisfal Glades 79.5 25.2
do The Family Crypt | Tirisfal Glades 52.7 29.3
turnin A New Plague #369 | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
accept Delivery to Silverpine Forest | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
accept A New Plague #492 | Tirisfal Glades 59.4 52.4 | Apothecary Johaan
do The Dormant Shade | Stranglethorn Vale 35.5 62.7
turnin The Dormant Shade | Tirisfal Glades 66.6 44.9 | Lillith's Dinner Table
turnin The Haunted Mills | Tirisfal Glades 61.7 52.3 | Coleman Farthing
accept Halgar's Summons | Tirisfal Glades 61.6 52.7 | Ageron Kargal
accept Mennet Carkad | Tirisfal Glades 61.8 52.0 | Marion Call
accept Speak with Anastasia | Tirisfal Glades 62.0 52.5 | Cain Firesong
accept Speak with Dillinger | Tirisfal Glades 61.8 52.5 | Austil de Mon
accept Touch of Weakness #5663 | Tirisfal Glades 61.6 52.2 | Dark Cleric Beryl
accept Raleigh and the Undercity | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
turnin The Mills Overrun | Tirisfal Glades 58.2 51.4 | Deathguard Dillinger
turnin Speak with Dillinger | Tirisfal Glades 58.2 51.4 | Deathguard Dillinger
accept Ulag the Cleaver | Tirisfal Glades 58.2 51.4 | Deathguard Dillinger
turnin Ulag the Cleaver | Tirisfal Glades 58.2 51.4 | Deathguard Dillinger
accept Speak with Coleman | Tirisfal Glades 58.2 51.4 | Deathguard Dillinger
turnin Speak with Coleman | Tirisfal Glades 61.7 52.3 | Coleman Farthing
accept Agamand Heirlooms | Tirisfal Glades 61.7 52.3 | Coleman Farthing
do Agamand Heirlooms | Tirisfal Glades 51.7 25.7
turnin Wanted: Maggot Eye | Tirisfal Glades 60.6 51.8 | Executor Zygand
turnin Garments of Darkness | Tirisfal Glades 61.6 52.2 | Dark Cleric Beryl
turnin At War With The Scarlet Crusade #372 | Tirisfal Glades 60.6 51.8 | Executor Zygand
turnin A New Plague #492 | Tirisfal Glades 61.9 51.4 | Captured Mountaineer
turnin The Family Crypt | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
turnin Return to the Magistrate | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
turnin Fields of Grief #407 | Tirisfal Glades 62.0 51.3 | Captured Scarlet Zealot
turnin Agamand Heirlooms | Tirisfal Glades 61.7 52.3 | Coleman Farthing
accept Heirloom Weapon | Tirisfal Glades 61.7 52.3 | Coleman Farthing
turnin Heirloom Weapon | Tirisfal Glades 61.7 52.3 | Coleman Farthing
accept Scarlet Diversions | Tirisfal Glades 83.1 68.9 | High Executor Derrington
accept Argent Dawn Commission #5405 | Tirisfal Glades 83.2 68.4 | Argent Officer Garush
accept Corruptor's Scourgestones #5406 | Tirisfal Glades 83.2 68.4 | Argent Officer Garush
accept Invader's Scourgestones #5407 | Tirisfal Glades 83.2 68.4 | Argent Officer Garush
accept Minion's Scourgestones #5408 | Tirisfal Glades 83.2 68.4 | Argent Officer Garush
turnin Scarlet Diversions | Tirisfal Glades 83.1 68.9 | High Executor Derrington
turnin Argent Dawn Commission #5405 | Tirisfal Glades 83.2 68.4 | Argent Officer Garush
accept The Scourge Cauldrons #5228 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
accept All Along the Watchtowers #5098 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
turnin The Scourge Cauldrons #5228 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
accept Target: Felstone Field #5229 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
accept A Plague Upon Thee #5901 | Tirisfal Glades 83.3 72.3 | Mickey Levine
accept Target: Dalson's Tears #5231 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
accept Target: Writhing Haunt #5233 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
do Corruptor's Scourgestones #5406 | Western Plaguelands 48.0 67.4
do Invader's Scourgestones #5407 | Western Plaguelands 45.1 68.8
do All Along the Watchtowers #5098 | Western Plaguelands 42.3 66.2
do Minion's Scourgestones #5408 | Western Plaguelands 39.3 54.9
do A Plague Upon Thee #5901 | Eastern Plaguelands 38.3 20.2
turnin Corruptor's Scourgestones #5406 | Tirisfal Glades 83.2 68.4 | Argent Officer Garush
turnin Invader's Scourgestones #5407 | Tirisfal Glades 83.2 68.4 | Argent Officer Garush
turnin All Along the Watchtowers #5098 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
turnin Minion's Scourgestones #5408 | Tirisfal Glades 83.2 68.4 | Argent Officer Garush
turnin A Plague Upon Thee #5901 | Tirisfal Glades 83.3 72.3 | Mickey Levine
accept A Plague Upon Thee #5902 | Tirisfal Glades 83.3 72.3 | Mickey Levine
accept Target: Gahrron's Withering #5235 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
accept Barov Family Fortune #5341 | Tirisfal Glades 83.1 71.6 | Alexi Barov
accept Mission Accomplished! #5237 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
accept Alas, Andorhal #105 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
turnin Mission Accomplished! #5237 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
turnin Alas, Andorhal #105 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
turnin Barov Family Fortune #5341 | Tirisfal Glades 83.1 71.6 | Alexi Barov
accept The Last Barov #5342 | Tirisfal Glades 83.1 71.6 | Alexi Barov
do The Last Barov #5342 | Western Plaguelands 43.4 83.7
turnin The Last Barov #5342 | Tirisfal Glades 83.1 71.6 | Alexi Barov
accept Scholomance #838 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
accept Araj's Scarab #5804 | Tirisfal Glades 83.3 69.2 | Apothecary Dithers
accept Chromatic Mantle of the Dawn #5524 | Tirisfal Glades 83.3 68.1 | Argent Quartermaster Hasana
accept Mantles of the Dawn #5504 | Tirisfal Glades 83.3 68.1 | Argent Quartermaster Hasana
turnin Scholomance #838 | Tirisfal Glades 83.3 69.2 | Apothecary Dithers
turnin Araj's Scarab #5804 | Tirisfal Glades 83.3 69.2 | Apothecary Dithers
accept Skeletal Fragments #964 | Tirisfal Glades 83.3 69.2 | Apothecary Dithers
accept The Key to Scholomance #5511 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
turnin The Key to Scholomance #5511 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
accept Dearest Elenia, #8902 | Tirisfal Glades 60.7 59.5 | Deathguard Tor
turnin Proof of Demise | Tirisfal Glades 60.9 52.0 | Deathguard Burgess
turnin The Chill of Death | Tirisfal Glades 61.9 52.7 | Gretchen Dedmar
accept Graveborn the Elder | Tirisfal Glades 61.9 53.8 | Elder Graveborn
turnin Graveborn the Elder | Tirisfal Glades 61.9 53.8 | Elder Graveborn
accept Rotten Eggs | Tirisfal Glades 55.6 69.9 | Darkcaller Yanka
accept Stinking Up Southshore | Tirisfal Glades 55.6 69.9 | Darkcaller Yanka
do Skeletal Fragments #964 | Western Plaguelands 39.3 54.9
do Stinking Up Southshore | Hillsbrad Foothills 49.8 57.9
turnin Mantles of the Dawn #5504 | Tirisfal Glades 83.3 68.1 | Argent Quartermaster Hasana
turnin Chromatic Mantle of the Dawn #5524 | Tirisfal Glades 83.3 68.1 | Argent Quartermaster Hasana
turnin Skeletal Fragments #964 | Tirisfal Glades 83.3 69.2 | Apothecary Dithers
accept Mold Rhymes With... #5514 | Tirisfal Glades 83.3 69.2 | Apothecary Dithers
turnin Stinking Up Southshore | Tirisfal Glades 55.6 69.9 | Darkcaller Yanka
# Turned in outside Tirisfal Glades: on your way out of the zone.
turnin The Prodigal Lich | Undercity 84.1 17.4 | Bethor Iceshard
turnin Delivery to Silverpine Forest | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
turnin Halgar's Summons | Undercity 85.1 26.0 | Carendin Halgar
turnin Mennet Carkad | Undercity 83.5 69.1 | Mennet Carkad
turnin Speak with Anastasia | Undercity 85.1 10.0 | Anastasia Hartwell
turnin Touch of Weakness #5663 | Undercity 49.3 17.1 | Aelthalyste
turnin The Prodigal Lich Returns | Undercity 84.1 17.4 | Bethor Iceshard
turnin Raleigh and the Undercity | Undercity 62.0 42.8 | Raleigh Andrean
turnin Target: Felstone Field #5229 | Western Plaguelands 37.2 56.8 | Scourge Cauldron
turnin Target: Dalson's Tears #5231 | Western Plaguelands 46.2 51.9 | Scourge Cauldron
turnin Target: Writhing Haunt #5233 | Western Plaguelands 53.0 65.6 | Scourge Cauldron
turnin A Plague Upon Thee #5902 | Western Plaguelands 48.3 32.0 | Termite Barrel
turnin Mold Rhymes With... #5514 | Tanaris 51.5 28.8 | Krinkle Goodsteel
turnin Target: Gahrron's Withering #5235 | Western Plaguelands 62.5 58.5 | Scourge Cauldron
turnin Dearest Elenia, #8902 | Undercity 66.9 45.2 | Elenia Haydon
turnin Rotten Eggs | Hillsbrad Foothills 51.4 59.0 | Keg
]==] },
{ name = "Silverpine Forest 10-27 quests (Horde)", faction = "H", text = [==[
# Zone guide for Silverpine Forest (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Prove Your Worth | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
accept A Recipe For Death #447 | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
do Prove Your Worth | Silverpine Forest 54.5 23.8
do A Recipe For Death #447 | Silverpine Forest 37.2 15.9
turnin Prove Your Worth | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
accept Arugal's Folly #422 | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
do Arugal's Folly #422 | Silverpine Forest 52.8 28.6
turnin Arugal's Folly #422 | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
accept Arugal's Folly #423 | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
do Arugal's Folly #423 | Silverpine Forest 42.9 32.7
turnin Arugal's Folly #423 | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
accept Arugal's Folly #424 | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
do Arugal's Folly #424 | Silverpine Forest 58.6 44.9
turnin Arugal's Folly #424 | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
accept Lost Deathstalkers | Silverpine Forest 43.4 40.9 | High Executor Hadrec
accept Border Crossings | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
accept The Dead Fields | Silverpine Forest 43.4 40.9 | High Executor Hadrec
accept Arugal's Folly #99 | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
turnin The Dead Fields | Silverpine Forest 43.4 40.9 | High Executor Hadrec
accept Supplying the Sepulcher | Silverpine Forest 43.4 41.7 | Deathguard Podrig
accept Report to Hadrec | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
accept The Decrepit Ferry | Silverpine Forest 43.4 40.9 | High Executor Hadrec
turnin Supplying the Sepulcher | Silverpine Forest 45.6 42.6 | Karos Razok
accept Ride to the Undercity | Silverpine Forest 45.6 42.6 | Karos Razok
turnin The Decrepit Ferry | Silverpine Forest 58.4 34.9 | Corpse Laden Boat
accept Rot Hide Clues | Silverpine Forest 58.4 34.9 | Corpse Laden Boat
accept Escorting Erland | Silverpine Forest 56.2 9.2 | Deathstalker Erland
turnin Lost Deathstalkers | Silverpine Forest 53.5 13.4 | Rane Yorick
turnin Escorting Erland | Silverpine Forest 53.5 13.4 | Rane Yorick
accept The Deathstalkers' Report | Silverpine Forest 53.5 13.4 | Rane Yorick
accept Wild Hearts | Silverpine Forest 53.5 13.4 | Rane Yorick
do Wild Hearts | Silverpine Forest 59.2 13.6
turnin Rot Hide Clues | Silverpine Forest 43.4 40.9 | High Executor Hadrec
turnin The Deathstalkers' Report | Silverpine Forest 43.4 40.9 | High Executor Hadrec
turnin Wild Hearts | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
accept Return to Quinn | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
accept Speak with Renferrel | Silverpine Forest 43.4 40.9 | High Executor Hadrec
accept The Engraved Ring | Silverpine Forest 43.4 40.9 | High Executor Hadrec
accept Rot Hide Ichor | Silverpine Forest 43.4 40.9 | High Executor Hadrec
turnin Speak with Renferrel | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
accept Zinge's Delivery | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
do Rot Hide Ichor | Silverpine Forest 66.7 30.3
turnin Return to Quinn | Silverpine Forest 53.4 12.6 | Quinn Yorick
accept Ivar the Foul | Silverpine Forest 53.5 13.4 | Rane Yorick
do Ivar the Foul | Silverpine Forest 51.5 13.9
turnin Ivar the Foul | Silverpine Forest 53.5 13.4 | Rane Yorick
turnin Rot Hide Ichor | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
accept Rot Hide Origins | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
turnin Border Crossings | Silverpine Forest 49.9 60.3 | Dalaran Crate
accept Maps and Runes | Silverpine Forest 49.9 60.3 | Dalaran Crate
accept Pyrewood Ambush | Silverpine Forest 46.5 74.4 | Deathstalker Faerleia
do Arugal's Folly #99 | Silverpine Forest 47.4 74.0
turnin Pyrewood Ambush | Silverpine Forest 46.5 74.4 | Deathstalker Faerleia
turnin Maps and Runes | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
accept Dalar's Analysis | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
turnin Dalar's Analysis | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
accept Dalaran's Intentions | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
turnin Dalaran's Intentions | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
accept Ambermill Investigations | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
do Ambermill Investigations | Silverpine Forest 58.5 66.5
accept A Recipe For Death #451 | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
do A Recipe For Death #451 | Silverpine Forest 70.0 33.6
accept The Hidden Niche | Silverpine Forest 67.9 24.8 | Shallow Grave
turnin The Hidden Niche | Silverpine Forest 65.4 24.8 | Dusty Shelf
accept Wand to Bethor | Silverpine Forest 65.4 24.8 | Dusty Shelf
turnin Ambermill Investigations | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
accept Beren's Peril | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
accept The Weaver | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
do The Weaver | Silverpine Forest 63.4 64.3
do Beren's Peril | Silverpine Forest 60.3 74.0
turnin Report to Hadrec | Silverpine Forest 43.4 40.9 | High Executor Hadrec
accept Journey to Hillsbrad Foothills | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
accept Assault on Fenris Isle | Silverpine Forest 43.4 40.9 | High Executor Hadrec
accept Deathstalkers in Shadowfang | Silverpine Forest 43.4 40.9 | High Executor Hadrec
do Assault on Fenris Isle | Silverpine Forest 65.7 23.7
turnin Deathstalkers in Shadowfang | Silverpine Forest 43.4 40.9 ?
turnin Beren's Peril | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
turnin The Weaver | Silverpine Forest 44.0 40.9 | Shadow Priest Allister
accept Obsidian the Elder | Silverpine Forest 45.0 41.1 | Elder Obsidian
turnin Assault on Fenris Isle | Silverpine Forest 43.4 40.9 | High Executor Hadrec
accept Call of Water #100 | Silverpine Forest 38.3 44.6 | Brazier of Everfount
turnin Call of Water #100 | Silverpine Forest 38.3 44.6 ?
accept Call of Water #1103 | Silverpine Forest 37.3 44.2 | Tiev Mordune
turnin Call of Water #1103 | Silverpine Forest 37.3 44.2 | Tiev Mordune
turnin Arugal's Folly #99 | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
accept Arugal Must Die | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
turnin Arugal Must Die | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
turnin Obsidian the Elder | Silverpine Forest 45.0 41.1 | Elder Obsidian
accept Scrying Goggles? No Problem! | Silverpine Forest 46.2 86.7 | Inconspicuous Crate
# Turned in outside Silverpine Forest: on your way out of the zone.
turnin Ride to the Undercity | Undercity 61.5 41.8 | Gordon Wendham
turnin A Recipe For Death #447 | Undercity 48.8 69.3 | Master Apothecary Faranell
turnin Zinge's Delivery | Undercity 50.1 68.0 | Apothecary Zinge
turnin The Engraved Ring | Tirisfal Glades 61.3 50.8 | Magistrate Sevren
turnin Rot Hide Origins | Undercity 84.1 17.4 | Bethor Iceshard
turnin A Recipe For Death #451 | Undercity 48.8 69.3 | Master Apothecary Faranell
turnin Wand to Bethor | Undercity 84.1 17.4 | Bethor Iceshard
turnin Journey to Hillsbrad Foothills | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
turnin Scrying Goggles? No Problem! | Tanaris 65.2 18.6 | Narain Soothfancy
]==] },
{ name = "Western Plaguelands 52-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Western Plaguelands (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Wildlife Suffers Too #4984 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
accept Return to the Bulwark #5234 | Western Plaguelands 53.0 65.6 | Scourge Cauldron
accept Writhing Haunt Cauldron | Western Plaguelands 53.0 65.6 | Scourge Cauldron
do Writhing Haunt Cauldron | Western Plaguelands 54.6 66.1
accept Little Pamela | Western Plaguelands 49.2 78.6 | Marlene Redpath
accept A Strange Historian | Western Plaguelands 49.2 78.6 | Marlene Redpath
do A Strange Historian | Western Plaguelands 49.7 76.8
accept Clear the Way | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept Dispelling Evil | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept A Plague Upon Thee #5903 | Western Plaguelands 43.4 84.8 | Nathaniel Dumah
accept Argent Dawn Commission #5401 | Western Plaguelands 43.0 83.6 | Argent Officer Pureheart
accept Corruptor's Scourgestones #5404 | Western Plaguelands 43.0 83.6 | Argent Officer Pureheart
accept Invader's Scourgestones #5403 | Western Plaguelands 43.0 83.6 | Argent Officer Pureheart
accept Minion's Scourgestones #5402 | Western Plaguelands 43.0 83.6 | Argent Officer Pureheart
do Clear the Way | Western Plaguelands 49.3 81.3
do Invader's Scourgestones #5403 | Western Plaguelands 45.1 68.8
do Corruptor's Scourgestones #5404 | Western Plaguelands 48.0 67.4
accept Better Late Than Never #5021 | Western Plaguelands 38.4 54.0 | Janice Felstone
accept Two Halves Become One | Western Plaguelands 38.4 54.0 | Janice Felstone
do Dispelling Evil | Western Plaguelands 39.3 54.9
do Minion's Scourgestones #5402 | Western Plaguelands 39.3 54.9
accept Dalson's Tears Cauldron | Western Plaguelands 46.2 51.9 | Scourge Cauldron
do The Wildlife Suffers Too #4984 | Western Plaguelands 48.0 47.3
accept Unfinished Business #6004 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
do Unfinished Business #6004 | Western Plaguelands 52.8 36.6
turnin Unfinished Business #6004 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
accept Unfinished Business #6023 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
do Unfinished Business #6023 | Western Plaguelands 57.8 36.1
turnin Unfinished Business #6023 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
accept Unfinished Business #6025 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
turnin Unfinished Business #6025 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
accept Locked Away #5059 | Western Plaguelands 48.1 49.6 | Outhouse
accept Mrs. Dalson's Diary | Western Plaguelands 47.8 50.7 | Mrs. Dalson's Diary
do Locked Away #5059 | Western Plaguelands 47.7 49.9
turnin Mrs. Dalson's Diary | Western Plaguelands 47.8 50.7 | Mrs. Dalson's Diary
turnin Locked Away #5059 | Western Plaguelands 48.1 49.6 | Outhouse
accept Locked Away #5060 | Western Plaguelands 47.4 49.6 | Locked Cabinet
turnin Locked Away #5060 | Western Plaguelands 47.4 49.6 | Locked Cabinet
do Dalson's Tears Cauldron | Western Plaguelands 54.6 66.1
turnin The Wildlife Suffers Too #4984 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
accept The Wildlife Suffers Too #4985 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
do The Wildlife Suffers Too #4985 | Western Plaguelands 59.1 59.6
turnin The Wildlife Suffers Too #4985 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
accept Glyphed Oaken Branch #4986 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
turnin A Strange Historian | Western Plaguelands 39.5 66.8 | Chromie
accept A Matter of Time | Western Plaguelands 39.5 66.8 | Chromie
accept The Annals of Darrowshire | Western Plaguelands 39.5 66.8 | Chromie
turnin A Matter of Time | Western Plaguelands 39.5 66.8 | Chromie
turnin The Annals of Darrowshire | Western Plaguelands 39.5 66.8 | Chromie
accept Brother Carlin | Western Plaguelands 39.5 66.8 | Chromie
accept Counting Out Time #4972 | Western Plaguelands 39.5 66.8 | Chromie
do Counting Out Time #4972 | Western Plaguelands 40.8 67.1
turnin Counting Out Time #4972 | Western Plaguelands 39.5 66.8 | Chromie
accept Counting Out Time #4973 | Western Plaguelands 39.5 66.8 | Chromie
do Counting Out Time #4973 | Western Plaguelands 40.8 67.1
turnin Better Late Than Never #5021 | Western Plaguelands 38.7 55.2 | Janice's Parcel
accept Better Late Than Never #5022 | Western Plaguelands 38.7 55.2 | Janice's Parcel
turnin Clear the Way | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin Corruptor's Scourgestones #5404 | Western Plaguelands 43.0 83.6 | Argent Officer Pureheart
turnin Minion's Scourgestones #5402 | Western Plaguelands 43.0 83.6 | Argent Officer Pureheart
accept The Scourge Cauldrons #5215 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept All Along the Watchtowers #5097 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept Araj's Scarab #5803 | Western Plaguelands 42.7 83.8 | Alchemist Arbington
accept Barov Family Fortune #5343 | Western Plaguelands 43.4 83.7 | Weldon Barov
accept Chromatic Mantle of the Dawn #5521 | Western Plaguelands 42.8 83.7 | Argent Quartermaster Lightspark
accept Mantles of the Dawn #5507 | Western Plaguelands 42.8 83.7 | Argent Quartermaster Lightspark
turnin The Scourge Cauldrons #5215 | Western Plaguelands 43.0 84.5 | High Priestess MacDonnell
turnin Araj's Scarab #5803 | Western Plaguelands 42.7 83.8 | Alchemist Arbington
turnin Barov Family Fortune #5343 | Western Plaguelands 43.4 83.7 | Weldon Barov
turnin Chromatic Mantle of the Dawn #5521 | Western Plaguelands 42.8 83.7 | Argent Quartermaster Lightspark
turnin Mantles of the Dawn #5507 | Western Plaguelands 42.8 83.7 | Argent Quartermaster Lightspark
accept Target: Felstone Field #5216 | Western Plaguelands 43.0 84.5 | High Priestess MacDonnell
accept The Key to Scholomance #5505 | Western Plaguelands 42.7 83.8 | Alchemist Arbington
accept The Last Barov #5344 | Western Plaguelands 43.4 83.7 | Weldon Barov
accept Scarlet Subterfuge | Western Plaguelands 50.8 77.8 | Myranda the Hag
do All Along the Watchtowers #5097 | Western Plaguelands 42.3 66.2
turnin Counting Out Time #4973 | Western Plaguelands 39.5 66.8 | Chromie
accept The Battle of Darrowshire | Western Plaguelands 39.5 66.8 | Chromie
turnin Target: Felstone Field #5216 | Western Plaguelands 37.2 56.8 | Scourge Cauldron
accept Felstone Field Cauldron | Western Plaguelands 37.2 56.8 | Scourge Cauldron
accept Return to Chillwind Camp #5217 | Western Plaguelands 37.2 56.8 | Scourge Cauldron
do Felstone Field Cauldron | Western Plaguelands 39.3 54.9
turnin Felstone Field Cauldron | Western Plaguelands 37.2 56.8 | Scourge Cauldron
turnin Argent Dawn Commission #5401 | Western Plaguelands 43.0 83.6 | Argent Officer Pureheart
turnin The Key to Scholomance #5505 | Western Plaguelands 42.7 83.8 | Alchemist Arbington
turnin All Along the Watchtowers #5097 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin Return to Chillwind Camp #5217 | Western Plaguelands 43.0 84.5 | High Priestess MacDonnell
accept Scholomance #5533 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept Target: Dalson's Tears #5219 | Western Plaguelands 43.0 84.5 | High Priestess MacDonnell
accept Alas, Andorhal #211 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept The Eastern Plagues | Western Plaguelands 43.6 84.5 | Flint Shadowmore
turnin Scholomance #5533 | Western Plaguelands 42.7 83.8 | Alchemist Arbington
turnin Alas, Andorhal #211 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept Skeletal Fragments #5537 | Western Plaguelands 42.7 83.8 | Alchemist Arbington
accept Catalogue of the Wayward | Western Plaguelands 39.4 66.8 | Jeziba
turnin Catalogue of the Wayward | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
accept Breastplate of the Chromatic Flight | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
accept Legplates of the Chromatic Defier | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
turnin Two Halves Become One | Western Plaguelands 38.4 54.0 | Janice Felstone
do Skeletal Fragments #5537 | Western Plaguelands 39.3 54.9
turnin Dalson's Tears Cauldron | Western Plaguelands 46.2 51.9 | Scourge Cauldron
turnin Target: Dalson's Tears #5219 | Western Plaguelands 46.2 51.9 | Scourge Cauldron
accept Return to Chillwind Camp #5220 | Western Plaguelands 46.2 51.9 | Scourge Cauldron
do Breastplate of the Chromatic Flight | Western Plaguelands 62.4 57.5
do Legplates of the Chromatic Defier | Western Plaguelands 62.4 57.5
accept Meadowrun the Elder | Western Plaguelands 66.0 47.8 | Elder Meadowrun
turnin Meadowrun the Elder | Western Plaguelands 66.0 47.8 | Elder Meadowrun
accept Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Moonstrike the Elder | Western Plaguelands 69.2 73.4 | Elder Moonstrike
turnin Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
turnin Moonstrike the Elder | Western Plaguelands 69.2 73.4 | Elder Moonstrike
accept Krastinov's Bag of Horrors | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
turnin Krastinov's Bag of Horrors | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept The Lich, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
turnin Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
turnin The Lich, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept The Human, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept Of Love and Family #5848 | Western Plaguelands 65.8 75.4 | Artist Renfray
turnin Dispelling Evil | Western Plaguelands 52.0 83.3 | High Priest Thel'danis
accept Inert Scourgestones | Western Plaguelands 52.0 83.3 | High Priest Thel'danis
turnin Skeletal Fragments #5537 | Western Plaguelands 42.7 83.8 | Alchemist Arbington
turnin Return to Chillwind Camp #5220 | Western Plaguelands 43.0 84.5 | High Priestess MacDonnell
turnin Inert Scourgestones | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept Forging the Mightstone | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
accept Target: Writhing Haunt #5222 | Western Plaguelands 43.0 84.5 | High Priestess MacDonnell
accept Mold Rhymes With... #5538 | Western Plaguelands 42.7 83.8 | Alchemist Arbington
turnin Breastplate of the Chromatic Flight | Western Plaguelands 39.4 66.8 | Jeziba
turnin Legplates of the Chromatic Defier | Western Plaguelands 39.4 66.8 | Jeziba
turnin Writhing Haunt Cauldron | Western Plaguelands 53.0 65.6 | Scourge Cauldron
turnin Target: Writhing Haunt #5222 | Western Plaguelands 53.0 65.6 | Scourge Cauldron
accept Return to Chillwind Camp #5223 | Western Plaguelands 53.0 65.6 | Scourge Cauldron
turnin Return to Chillwind Camp #5223 | Western Plaguelands 43.0 84.5 | High Priestess MacDonnell
accept Target: Gahrron's Withering #5225 | Western Plaguelands 43.0 84.5 | High Priestess MacDonnell
turnin Target: Gahrron's Withering #5225 | Western Plaguelands 62.5 58.5 | Scourge Cauldron
accept Gahrron's Withering Cauldron | Western Plaguelands 62.5 58.5 | Scourge Cauldron
accept Return to Chillwind Point | Western Plaguelands 62.5 58.5 | Scourge Cauldron
do Gahrron's Withering Cauldron | Western Plaguelands 62.5 60.2
turnin Gahrron's Withering Cauldron | Western Plaguelands 62.5 58.5 | Scourge Cauldron
turnin Return to Chillwind Point | Western Plaguelands 43.0 84.5 | High Priestess MacDonnell
accept Mission Accomplished! #5238 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin Scarlet Subterfuge | Western Plaguelands 42.0 14.8 | Highlord Taelan Fordring
accept In Dreams | Western Plaguelands 42.0 14.8 | Highlord Taelan Fordring
do A Plague Upon Thee #5903 | Eastern Plaguelands 38.3 20.2
do The Eastern Plagues | Eastern Plaguelands 24.3 68.1
do The Last Barov #5344 | Tirisfal Glades 83.1 71.6
do The Human, Ras Frostwhisper | Arathi Highlands 17.9 69.4
turnin A Plague Upon Thee #5903 | Western Plaguelands 43.4 84.8 | Nathaniel Dumah
turnin The Eastern Plagues | Western Plaguelands 43.6 84.5 | Flint Shadowmore
accept A Plague Upon Thee #5904 | Western Plaguelands 43.4 84.8 | Nathaniel Dumah
accept The Blightcaller Cometh | Western Plaguelands 43.6 84.5 | Flint Shadowmore
turnin The Human, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept The Dying, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
turnin A Plague Upon Thee #5904 | Western Plaguelands 48.3 32.0 | Termite Barrel
accept A Plague Upon Thee #6389 | Western Plaguelands 48.3 32.0 | Termite Barrel
turnin The Last Barov #5344 | Western Plaguelands 43.4 83.7 | Weldon Barov
turnin Invader's Scourgestones #5403 | Western Plaguelands 43.0 83.6 | Argent Officer Pureheart
turnin Forging the Mightstone | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin Mission Accomplished! #5238 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin A Plague Upon Thee #6389 | Western Plaguelands 43.4 84.8 | Nathaniel Dumah
# Turned in outside Western Plaguelands: on your way out of the zone.
turnin Better Late Than Never #5022 | Stormwind City 57.2 48.1 | Royal Factor Bathrilor
turnin Return to the Bulwark #5234 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
turnin Little Pamela | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
turnin Glyphed Oaken Branch #4986 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
turnin Brother Carlin | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
turnin Mold Rhymes With... #5538 | Tanaris 51.5 28.8 | Krinkle Goodsteel
turnin The Battle of Darrowshire | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
turnin Of Love and Family #5848 | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin In Dreams | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin The Blightcaller Cometh | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
turnin The Dying, Ras Frostwhisper | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
]==] },
{ name = "Western Plaguelands 53-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Western Plaguelands (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Wildlife Suffers Too #4984 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
accept Return to the Bulwark #5234 | Western Plaguelands 53.0 65.6 | Scourge Cauldron
accept Writhing Haunt Cauldron | Western Plaguelands 53.0 65.6 | Scourge Cauldron
do Writhing Haunt Cauldron | Western Plaguelands 54.6 66.1
accept Little Pamela | Western Plaguelands 49.2 78.6 | Marlene Redpath
accept A Strange Historian | Western Plaguelands 49.2 78.6 | Marlene Redpath
do A Strange Historian | Western Plaguelands 49.7 76.8
accept Felstone Field Cauldron | Western Plaguelands 37.2 56.8 | Scourge Cauldron
accept Better Late Than Never #5021 | Western Plaguelands 38.4 54.0 | Janice Felstone
accept Two Halves Become One | Western Plaguelands 38.4 54.0 | Janice Felstone
do Felstone Field Cauldron | Western Plaguelands 39.3 54.9
accept Dalson's Tears Cauldron | Western Plaguelands 46.2 51.9 | Scourge Cauldron
accept Locked Away #5059 | Western Plaguelands 48.1 49.6 | Outhouse
accept Mrs. Dalson's Diary | Western Plaguelands 47.8 50.7 | Mrs. Dalson's Diary
do Locked Away #5059 | Western Plaguelands 47.7 49.9
do The Wildlife Suffers Too #4984 | Western Plaguelands 48.0 47.3
turnin Mrs. Dalson's Diary | Western Plaguelands 47.8 50.7 | Mrs. Dalson's Diary
turnin Locked Away #5059 | Western Plaguelands 48.1 49.6 | Outhouse
accept Locked Away #5060 | Western Plaguelands 47.4 49.6 | Locked Cabinet
turnin Locked Away #5060 | Western Plaguelands 47.4 49.6 | Locked Cabinet
accept A Plague Upon Thee #6390 | Western Plaguelands 48.3 32.0 | Termite Barrel
accept Unfinished Business #6004 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
do Unfinished Business #6004 | Western Plaguelands 52.8 36.6
turnin Unfinished Business #6004 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
accept Unfinished Business #6023 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
do Unfinished Business #6023 | Western Plaguelands 57.8 36.1
turnin Unfinished Business #6023 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
accept Unfinished Business #6025 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
turnin Unfinished Business #6025 | Western Plaguelands 51.9 28.1 | Kirsta Deepshadow
accept Gahrron's Withering Cauldron | Western Plaguelands 62.5 58.5 | Scourge Cauldron
do Gahrron's Withering Cauldron | Western Plaguelands 62.5 60.2
do Dalson's Tears Cauldron | Western Plaguelands 54.6 66.1
turnin The Wildlife Suffers Too #4984 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
accept The Wildlife Suffers Too #4985 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
do The Wildlife Suffers Too #4985 | Western Plaguelands 59.1 59.6
turnin Writhing Haunt Cauldron | Western Plaguelands 53.0 65.6 | Scourge Cauldron
turnin The Wildlife Suffers Too #4985 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
accept Glyphed Oaken Branch #4987 | Western Plaguelands 53.7 64.7 | Mulgris Deepriver
turnin A Strange Historian | Western Plaguelands 39.5 66.8 | Chromie
accept A Matter of Time | Western Plaguelands 39.5 66.8 | Chromie
accept The Annals of Darrowshire | Western Plaguelands 39.5 66.8 | Chromie
turnin A Matter of Time | Western Plaguelands 39.5 66.8 | Chromie
turnin The Annals of Darrowshire | Western Plaguelands 39.5 66.8 | Chromie
accept Brother Carlin | Western Plaguelands 39.5 66.8 | Chromie
accept Counting Out Time #4972 | Western Plaguelands 39.5 66.8 | Chromie
do Counting Out Time #4972 | Western Plaguelands 40.8 67.1
turnin Counting Out Time #4972 | Western Plaguelands 39.5 66.8 | Chromie
accept Counting Out Time #4973 | Western Plaguelands 39.5 66.8 | Chromie
do Counting Out Time #4973 | Western Plaguelands 40.8 67.1
turnin Better Late Than Never #5021 | Western Plaguelands 38.7 55.2 | Janice's Parcel
turnin Two Halves Become One | Western Plaguelands 38.4 54.0 | Janice Felstone
accept Better Late Than Never #5023 | Western Plaguelands 38.7 55.2 | Janice's Parcel
accept The Battle of Darrowshire | Western Plaguelands 39.5 66.8 | Chromie
accept Oculus Illusions | Western Plaguelands 50.8 77.8 | Myranda the Hag
accept Scarlet Subterfuge | Western Plaguelands 50.8 77.8 | Myranda the Hag
turnin Oculus Illusions | Western Plaguelands 50.8 77.8 | Myranda the Hag
accept Emberstrife | Western Plaguelands 50.8 77.8 | Myranda the Hag
accept Of Love and Family #5848 | Western Plaguelands 65.8 75.4 | Artist Renfray
accept Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Moonstrike the Elder | Western Plaguelands 69.2 73.4 | Elder Moonstrike
turnin Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Krastinov's Bag of Horrors | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
turnin Krastinov's Bag of Horrors | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Meadowrun the Elder | Western Plaguelands 66.0 47.8 | Elder Meadowrun
turnin Meadowrun the Elder | Western Plaguelands 66.0 47.8 | Elder Meadowrun
turnin Scarlet Subterfuge | Western Plaguelands 42.0 14.8 | Highlord Taelan Fordring
accept In Dreams | Western Plaguelands 42.0 14.8 | Highlord Taelan Fordring
turnin Dalson's Tears Cauldron | Western Plaguelands 46.2 51.9 | Scourge Cauldron
accept Return to the Bulwark #5232 | Western Plaguelands 46.2 51.9 | Scourge Cauldron
accept Breastplate of the Chromatic Flight | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
accept Catalogue of the Wayward | Western Plaguelands 39.4 66.8 | Jeziba
accept Legplates of the Chromatic Defier | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
turnin Gahrron's Withering Cauldron | Western Plaguelands 62.5 58.5 | Scourge Cauldron
do Breastplate of the Chromatic Flight | Western Plaguelands 62.4 57.5
do Legplates of the Chromatic Defier | Western Plaguelands 62.4 57.5
turnin Moonstrike the Elder | Western Plaguelands 69.2 73.4 | Elder Moonstrike
turnin Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept The Dying, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept The Human, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept The Lich, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
turnin Catalogue of the Wayward | Western Plaguelands 39.4 66.6 | Catalogue of the Wayward
turnin Counting Out Time #4973 | Western Plaguelands 39.5 66.8 | Chromie
turnin Breastplate of the Chromatic Flight | Western Plaguelands 39.4 66.8 | Jeziba
turnin Legplates of the Chromatic Defier | Western Plaguelands 39.4 66.8 | Jeziba
do The Human, Ras Frostwhisper | Arathi Highlands 17.9 69.4
turnin The Lich, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
turnin The Human, Ras Frostwhisper | Western Plaguelands 70.6 74.1 | Magistrate Marduke
accept Return to the Bulwark #5236 | Western Plaguelands 62.5 58.5 | Scourge Cauldron
turnin Felstone Field Cauldron | Western Plaguelands 37.2 56.8 | Scourge Cauldron
accept Return to the Bulwark #5230 | Western Plaguelands 37.2 56.8 | Scourge Cauldron
# Turned in outside Western Plaguelands: on your way out of the zone.
turnin Better Late Than Never #5023 | Undercity 69.8 43.2 | Royal Overseer Bauhaus
turnin Return to the Bulwark #5230 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
turnin Return to the Bulwark #5234 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
turnin Little Pamela | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
turnin A Plague Upon Thee #6390 | Tirisfal Glades 83.3 72.3 | Mickey Levine
turnin Return to the Bulwark #5232 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
turnin Glyphed Oaken Branch #4987 | Thunder Bluff 75.6 31.6 | Nara Wildmane
turnin Brother Carlin | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
turnin Return to the Bulwark #5236 | Tirisfal Glades 83.0 71.9 | Shadow Priestess Vandis
turnin The Battle of Darrowshire | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
turnin Emberstrife | Dustwallow Marsh 56.7 87.7 | Emberstrife
turnin Of Love and Family #5848 | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin In Dreams | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin The Dying, Ras Frostwhisper | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
]==] },
{ name = "Eastern Plaguelands 55-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Eastern Plaguelands (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Argent Dawn Commission #5503 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept Corruptor's Scourgestones #5508 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept Invader's Scourgestones #5509 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept Minion's Scourgestones #5510 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept Heroes of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Villains of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Snowcrown the Elder | Eastern Plaguelands 71.7 50.7 | Elder Snowcrown
accept That's Asking A Lot | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
accept Zaeldarr the Outcast | Eastern Plaguelands 69.9 53.7 | Caretaker Alen
turnin That's Asking A Lot | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
accept When Smokey Sings, I Get Violent | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
do Villains of Darrowshire | Eastern Plaguelands 44.3 41.2
accept Fragments of the Past #5246 | Eastern Plaguelands 46.5 16.0 | Aurora Skycaller
do When Smokey Sings, I Get Violent | Eastern Plaguelands 19.5 15.9
accept Augustus' Receipt Book | Eastern Plaguelands 11.4 26.4 | Augustus the Touched
do Augustus' Receipt Book | Eastern Plaguelands 14.0 24.2
accept Blood Tinged Skies | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Carrion Grubbage | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Demon Dogs | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Find Myranda | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
do Blood Tinged Skies | Eastern Plaguelands 11.8 64.2
accept Hameya's Plea | Eastern Plaguelands 22.9 73.0 | Torn Scroll
do Zaeldarr the Outcast | Eastern Plaguelands 23.1 72.6
accept Pamela's Doll | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
accept Hidden Treasures | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
do Demon Dogs | Eastern Plaguelands 38.9 74.2
turnin Pamela's Doll | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
turnin Hidden Treasures | Eastern Plaguelands 30.9 77.8 | Joseph's Chest
accept Auntie Marlene | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
accept Uncle Carlin | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
turnin Snowcrown the Elder | Eastern Plaguelands 71.7 50.7 | Elder Snowcrown
turnin Argent Dawn Commission #5503 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin Villains of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
turnin Uncle Carlin | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Defenders of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Plagued Hatchlings | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept Above and Beyond | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept Binding the Dreadnaught | Eastern Plaguelands 72.0 48.5 | Korfax
accept Bonescythe Digs | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Defenders of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
turnin Plagued Hatchlings | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Above and Beyond | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept Chromatic Mantle of the Dawn #5517 | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Cryptstalker Armor Doesn't Make Itself... | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Epic Armaments of Battle - Exalted Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin Chromatic Mantle of the Dawn #5517 | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin Epic Armaments of Battle - Exalted Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Epic Armaments of Battle - Friend of the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Epic Armaments of Battle - Honored Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin Epic Armaments of Battle - Friend of the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin Epic Armaments of Battle - Honored Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Epic Armaments of Battle - Revered Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Establishing New Outposts | Eastern Plaguelands 71.5 49.7 | Emmisary Whitebeard
turnin Epic Armaments of Battle - Revered Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Lord Maxwell Tyrosus | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin When Smokey Sings, I Get Violent | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
turnin Lord Maxwell Tyrosus | Eastern Plaguelands 71.9 48.4 | Lord Maxwell Tyrosus
accept Betina Bigglezink | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept Houses of the Holy | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin Houses of the Holy | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept Menethil's Gift #5463 | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin Menethil's Gift #5463 | Eastern Plaguelands 71.9 48.3 ?
accept Savage Flora | Eastern Plaguelands 71.4 49.4 | Rayne
turnin Betina Bigglezink | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept Dawn's Gambit | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Dawn's Gambit | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept Mantles of the Dawn #5513 | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin Mantles of the Dawn #5513 | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Shadows of Doom | Eastern Plaguelands 71.2 50.6 | Commander Thomas Helleran
turnin Shadows of Doom | Eastern Plaguelands 71.2 50.6 | Commander Thomas Helleran
accept Superior Armaments of Battle - Exalted Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin Superior Armaments of Battle - Exalted Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Superior Armaments of Battle - Friend of the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin Superior Armaments of Battle - Friend of the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Superior Armaments of Battle - Honored Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin Superior Armaments of Battle - Honored Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Superior Armaments of Battle - Revered Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin Superior Armaments of Battle - Revered Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept The Archivist | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin The Archivist | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept The Elemental Equation | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Zaeldarr the Outcast | Eastern Plaguelands 69.9 53.7 | Caretaker Alen
accept The Restless Souls #5281 | Eastern Plaguelands 69.9 53.7 | Caretaker Alen
do Carrion Grubbage | Eastern Plaguelands 57.2 21.2
do Hameya's Plea | Eastern Plaguelands 62.0 11.1
do Cryptstalker Armor Doesn't Make Itself... | Eastern Plaguelands 11.4 24.9
turnin Augustus' Receipt Book | Eastern Plaguelands 11.4 26.4 | Augustus the Touched
turnin The Restless Souls #5281 | Eastern Plaguelands 11.4 26.6 | Egan
accept The Restless Souls #5282 | Eastern Plaguelands 11.4 26.6 | Egan
turnin The Restless Souls #5282 | Eastern Plaguelands 11.4 26.6 | Egan
turnin Blood Tinged Skies | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Demon Dogs | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Carrion Grubbage | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Redemption | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Redemption | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Of Forgotten Memories | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Of Forgotten Memories | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Of Lost Honor | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept A Warning | Eastern Plaguelands 17.2 12.8 | Eris Havenfire
accept The Balance of Light and Shadow | Eastern Plaguelands 17.2 12.8 | Eris Havenfire
turnin A Warning | Eastern Plaguelands 17.2 12.8 | Eris Havenfire
turnin The Balance of Light and Shadow | Eastern Plaguelands 17.2 12.8 | Eris Havenfire
accept Anthion's Parting Words #8956 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Strange Request | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Dead Man's Plea | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
turnin Anthion's Strange Request | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Old Friend | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
turnin Anthion's Old Friend | Eastern Plaguelands 26.1 11.3 ?
do Of Lost Honor | Eastern Plaguelands 62.5 26.8
turnin Cryptstalker Armor Doesn't Make Itself... | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Crypt Fiend Parts | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Soulbound Keepsake | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept The Argent Hold | Eastern Plaguelands 71.9 48.4 | Lord Maxwell Tyrosus
turnin The Argent Hold | Eastern Plaguelands 72.0 48.4 | The Argent Hold
accept The Dread Citadel - Naxxramas #9123 | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin The Dread Citadel - Naxxramas #9123 | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Echoes of War | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
turnin Echoes of War | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
accept Belt of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
do Establishing New Outposts | Eastern Plaguelands 34.1 64.1
turnin Hameya's Plea | Eastern Plaguelands 23.6 73.8 | Mound of Dirt
accept Windrun the Elder | Eastern Plaguelands 34.1 64.1 | Elder Windrun
turnin Windrun the Elder | Eastern Plaguelands 34.1 64.1 | Elder Windrun
turnin Establishing New Outposts | Eastern Plaguelands 71.5 49.7 | Emmisary Whitebeard
accept Dreamwalker Boots | Eastern Plaguelands 71.4 49.4 | Rayne
accept Dreamwalker Girdle | Eastern Plaguelands 71.4 49.4 | Rayne
turnin Dreamwalker Boots | Eastern Plaguelands 71.4 49.4 | Rayne
turnin Dreamwalker Girdle | Eastern Plaguelands 71.4 49.4 | Rayne
accept Bindings of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
accept Bonescythe Bracers | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Bonescythe Bracers | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Bonescythe Breastplate | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Bonescythe Breastplate | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Bonescythe Gauntlets | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Bonescythe Gauntlets | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Bonescythe Helmet | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Bonescythe Helmet | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Bonescythe Legplates | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Bonescythe Legplates | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Bonescythe Pauldrons | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Bonescythe Pauldrons | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Bonescythe Sabatons | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Bonescythe Sabatons | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Bonescythe Waistguard | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Bonescythe Waistguard | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Circlet of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
turnin Circlet of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
accept Cryptstalker Boots | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
turnin Cryptstalker Boots | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Cryptstalker Girdle | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
turnin Cryptstalker Girdle | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Cryptstalker Handguards | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
turnin Cryptstalker Handguards | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Cryptstalker Headpiece | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
turnin Cryptstalker Headpiece | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Cryptstalker Legguards | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
turnin Cryptstalker Legguards | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Cryptstalker Spaulders | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
turnin Cryptstalker Spaulders | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Cryptstalker Tunic | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
turnin Cryptstalker Tunic | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Cryptstalker Wristguards | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
turnin Cryptstalker Wristguards | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Dreadnaught Bracers | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Dreadnaught Bracers | Eastern Plaguelands 72.0 48.5 | Korfax
accept Dreadnaught Breastplate | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Dreadnaught Breastplate | Eastern Plaguelands 72.0 48.5 | Korfax
accept Dreadnaught Gauntlets | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Dreadnaught Gauntlets | Eastern Plaguelands 72.0 48.5 | Korfax
accept Dreadnaught Helmet | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Dreadnaught Helmet | Eastern Plaguelands 72.0 48.5 | Korfax
accept Dreadnaught Legplates | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Dreadnaught Legplates | Eastern Plaguelands 72.0 48.5 | Korfax
accept Dreadnaught Pauldrons | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Dreadnaught Pauldrons | Eastern Plaguelands 72.0 48.5 | Korfax
accept Dreadnaught Sabatons | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Dreadnaught Sabatons | Eastern Plaguelands 72.0 48.5 | Korfax
accept Dreadnaught Waistguard | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Dreadnaught Waistguard | Eastern Plaguelands 72.0 48.5 | Korfax
accept Dreamwalker Handguards | Eastern Plaguelands 71.4 49.4 | Rayne
turnin Dreamwalker Handguards | Eastern Plaguelands 71.4 49.4 | Rayne
accept Dreamwalker Headpiece | Eastern Plaguelands 71.4 49.4 | Rayne
turnin Dreamwalker Headpiece | Eastern Plaguelands 71.4 49.4 | Rayne
accept Dreamwalker Legguards | Eastern Plaguelands 71.4 49.4 | Rayne
turnin Dreamwalker Legguards | Eastern Plaguelands 71.4 49.4 | Rayne
accept Dreamwalker Spaulders | Eastern Plaguelands 71.4 49.4 | Rayne
turnin Dreamwalker Spaulders | Eastern Plaguelands 71.4 49.4 | Rayne
accept Dreamwalker Tunic | Eastern Plaguelands 71.4 49.4 | Rayne
turnin Dreamwalker Tunic | Eastern Plaguelands 71.4 49.4 | Rayne
accept Dreamwalker Wristguards | Eastern Plaguelands 71.4 49.4 | Rayne
do Crypt Fiend Parts | Eastern Plaguelands 11.4 24.9
turnin Of Lost Honor | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Of Love and Family #5846 | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Crypt Fiend Parts | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Earthshatter Boots | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
turnin Earthshatter Boots | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
accept Earthshatter Girdle | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
turnin Earthshatter Girdle | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
accept Earthshatter Handguards | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
turnin Earthshatter Handguards | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
accept Earthshatter Headpiece | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
turnin Earthshatter Headpiece | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
accept Earthshatter Legguards | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
turnin Earthshatter Legguards | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
accept Earthshatter Spaulders | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
turnin Earthshatter Spaulders | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
accept Earthshatter Tunic | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
turnin Earthshatter Tunic | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
accept Earthshatter Wristguards | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
turnin Earthshatter Wristguards | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
accept Frostfire Belt | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
do Corruptor's Scourgestones #5508 | Western Plaguelands 48.0 67.4
do Invader's Scourgestones #5509 | Western Plaguelands 45.1 68.8
do Minion's Scourgestones #5510 | Western Plaguelands 39.3 54.9
do Bonescythe Digs | Western Plaguelands 39.3 54.9
do Heroes of Darrowshire | Western Plaguelands 42.5 19.0
turnin Corruptor's Scourgestones #5508 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin Invader's Scourgestones #5509 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin Minion's Scourgestones #5510 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin Bonescythe Digs | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Heroes of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Bone Fragments | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Frostfire Bindings | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Frostfire Circlet | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Frostfire Gloves | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Frostfire Leggings | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Frostfire Circlet | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Frostfire Gloves | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Frostfire Leggings | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Frostfire Robe | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Frostfire Sandals | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Frostfire Shoulderpads | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Frostfire Robe | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Frostfire Sandals | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Frostfire Shoulderpads | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Glacial Cloak | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Glacial Gloves | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Glacial Vest | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
do Glacial Cloak | Eastern Plaguelands 54.9 71.1
do Glacial Gloves | Eastern Plaguelands 54.9 71.1
do Glacial Vest | Eastern Plaguelands 54.9 71.1
turnin Glacial Cloak | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
turnin Glacial Gloves | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
turnin Glacial Vest | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Glacial Wrists | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Gloves of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
accept Icebane Bracers | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
turnin Gloves of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
accept Icebane Breastplate | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
do Glacial Wrists | Eastern Plaguelands 54.9 71.1
do Icebane Bracers | Eastern Plaguelands 54.9 71.1
do Icebane Breastplate | Eastern Plaguelands 54.9 71.1
turnin Glacial Wrists | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
turnin Icebane Bracers | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
turnin Icebane Breastplate | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Icebane Gauntlets | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Icy Scale Bracers | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Icy Scale Breastplate | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
do Icebane Gauntlets | Eastern Plaguelands 54.9 71.1
do Icy Scale Bracers | Eastern Plaguelands 54.9 71.1
do Icy Scale Breastplate | Eastern Plaguelands 54.9 71.1
turnin Icebane Gauntlets | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
turnin Icy Scale Bracers | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
turnin Icy Scale Breastplate | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Icy Scale Gauntlets | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Leggings of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
accept Marauders of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
turnin Leggings of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
turnin Marauders of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Plagueheart Belt | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
accept Plagueheart Bindings | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
do Icy Scale Gauntlets | Eastern Plaguelands 54.9 71.1
turnin Icy Scale Gauntlets | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Plagueheart Circlet | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
turnin Plagueheart Circlet | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
accept Plagueheart Gloves | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
turnin Plagueheart Gloves | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
accept Plagueheart Leggings | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
turnin Plagueheart Leggings | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
accept Plagueheart Robe | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
turnin Plagueheart Robe | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
accept Plagueheart Sandals | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
turnin Plagueheart Sandals | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
accept Plagueheart Shoulderpads | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
turnin Plagueheart Shoulderpads | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
accept Polar Bracers | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
do Polar Bracers | Eastern Plaguelands 54.9 71.1
turnin Polar Bracers | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Polar Gloves | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
do Polar Gloves | Eastern Plaguelands 54.9 71.1
turnin Polar Gloves | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Polar Tunic | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
do Polar Tunic | Eastern Plaguelands 54.9 71.1
turnin Polar Tunic | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Redemption Boots | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
turnin Redemption Boots | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
accept Redemption Girdle | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
turnin Redemption Girdle | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
accept Redemption Handguards | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
turnin Redemption Handguards | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
accept Redemption Headpiece | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
turnin Redemption Headpiece | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
accept Redemption Legguards | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
turnin Redemption Legguards | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
accept Redemption Spaulders | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
turnin Redemption Spaulders | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
accept Redemption Tunic | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
turnin Redemption Tunic | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
accept Redemption Wristguards | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
turnin Redemption Wristguards | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
accept Return to Chromie | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
do Fragments of the Past #5246 | Azshara 41.5 52.5
turnin Fragments of the Past #5246 | Eastern Plaguelands 46.5 16.0 | Aurora Skycaller
accept Fragments of the Past #5247 | Eastern Plaguelands 46.5 16.0 | Aurora Skycaller
turnin Fragments of the Past #5247 | Eastern Plaguelands 46.5 16.0 | Aurora Skycaller
accept Tormented By the Past | Eastern Plaguelands 46.5 16.0 | Aurora Skycaller
do Binding the Dreadnaught | Searing Gorge 40.0 48.3
turnin Binding the Dreadnaught | Eastern Plaguelands 72.0 48.5 | Korfax
accept Dark Iron Scraps | Eastern Plaguelands 72.0 48.5 | Korfax
do Savage Flora | Un'Goro Crater 65.3 26.4
do The Elemental Equation | Un'Goro Crater 45.1 48.5
turnin Savage Flora | Eastern Plaguelands 71.4 49.4 | Rayne
turnin The Elemental Equation | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Core of Elements | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Robe of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
turnin Robe of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
accept Sandals of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
turnin Sandals of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
accept Savage Fronds | Eastern Plaguelands 71.4 49.4 | Rayne
do Belt of Faith | Feralas 74.2 61.8
do Bindings of Faith | Feralas 74.2 61.8
do Dreamwalker Wristguards | Feralas 74.2 61.8
do Frostfire Belt | Feralas 74.2 61.8
do Frostfire Bindings | Feralas 74.2 61.8
do Plagueheart Belt | Feralas 74.2 61.8
do Plagueheart Bindings | Feralas 74.2 61.8
turnin Belt of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
turnin Bindings of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
turnin Dreamwalker Wristguards | Eastern Plaguelands 71.4 49.4 | Rayne
turnin Frostfire Belt | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Frostfire Bindings | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Plagueheart Belt | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
turnin Plagueheart Bindings | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
accept Shoulderpads of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
accept The Dread Citadel - Naxxramas #9122 | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept The Fate of Ramaladni | Eastern Plaguelands 72.0 48.5 | Korfax
accept The Flesh Does Not Lie | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept The Great Fras Siabi | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
accept The Ice Guard | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
accept The Only Song I Know... | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
turnin Shoulderpads of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
turnin The Fate of Ramaladni | Eastern Plaguelands 72.0 48.5 | Korfax
turnin The Flesh Does Not Lie | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin The Great Fras Siabi | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
turnin The Ice Guard | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
accept Ramaladni's Icy Grasp | Eastern Plaguelands 72.0 48.5 | Korfax
accept The Active Agent | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept The Shadow Guard | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
accept They Call Me "The Rooster" | Eastern Plaguelands 71.3 48.0 | Dispatch Commander Metz
turnin The Active Agent | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin The Shadow Guard | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
turnin They Call Me "The Rooster" | Eastern Plaguelands 71.3 48.0 | Dispatch Commander Metz
accept Craftsman's Writ | Eastern Plaguelands 71.3 48.0 | Dispatch Commander Metz
accept Under the Shadow | Eastern Plaguelands 71.2 50.6 | Commander Thomas Helleran
turnin Under the Shadow | Eastern Plaguelands 71.2 50.6 | Commander Thomas Helleran
accept Major Healing Potion #9321 | Eastern Plaguelands 71.3 50.0 | Argent Quartermaster
accept Blessed Wizard Oil #9318 | Eastern Plaguelands 71.3 50.0 | Argent Quartermaster
accept Major Mana Potion #9337 | Eastern Plaguelands 71.3 50.0 | Argent Quartermaster
turnin Major Healing Potion #9321 | Eastern Plaguelands 71.3 50.0 | Argent Quartermaster
turnin Blessed Wizard Oil #9318 | Eastern Plaguelands 71.3 50.0 | Argent Quartermaster
turnin Major Mana Potion #9337 | Eastern Plaguelands 71.3 50.0 | Argent Quartermaster
accept Tabard of the Argent Dawn #9341 | Eastern Plaguelands 71.3 50.0 | Argent Quartermaster
accept Argent Dawn Gloves #9094 | Eastern Plaguelands 71.3 50.0 | Argent Quartermaster
accept Consecrated Sharpening Stones #9317 | Eastern Plaguelands 71.3 50.0 | Argent Quartermaster
do The Only Song I Know... | Eastern Plaguelands 51.9 67.3
turnin Consecrated Sharpening Stones #9317 | Eastern Plaguelands 71.3 50.0 | Argent Quartermaster
turnin Argent Dawn Gloves #9094 | Eastern Plaguelands 71.3 50.0 | Argent Quartermaster
turnin Tabard of the Argent Dawn #9341 | Eastern Plaguelands 71.3 50.0 | Argent Quartermaster
turnin The Only Song I Know... | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
do Bone Fragments | Western Plaguelands 39.3 54.9
do Ramaladni's Icy Grasp | Western Plaguelands 45.0 52.0
do Dark Iron Scraps | Searing Gorge 40.0 48.3
do Core of Elements | Un'Goro Crater 45.1 48.5
do Savage Fronds | Un'Goro Crater 65.3 26.4
do The Dread Citadel - Naxxramas #9122 | Feralas 74.2 61.8
turnin Craftsman's Writ | Eastern Plaguelands 71.3 48.0 | Dispatch Commander Metz
turnin Bone Fragments | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Ramaladni's Icy Grasp | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Dark Iron Scraps | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Core of Elements | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Savage Fronds | Eastern Plaguelands 71.4 49.4 | Rayne
turnin The Dread Citadel - Naxxramas #9122 | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept The Dread Citadel - Naxxramas #9121 | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
do The Dread Citadel - Naxxramas #9121 | Feralas 74.2 61.8
turnin The Dread Citadel - Naxxramas #9121 | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Dead Man's Plea | Eastern Plaguelands 26.1 11.3 ?
accept Anthion's Parting Words #8954 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #8953 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #8952 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #8951 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #8955 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #8958 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #8959 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
# Turned in outside Eastern Plaguelands: on your way out of the zone.
turnin Auntie Marlene | Western Plaguelands 49.2 78.6 | Marlene Redpath
turnin Of Love and Family #5846 | Western Plaguelands 65.8 75.4 | Artist Renfray
turnin Tormented By the Past | Winterspring 56.1 44.4 | Remorseful Highborne
turnin Find Myranda | Western Plaguelands 50.8 77.8 | Myranda the Hag
turnin Anthion's Parting Words #8956 | Ironforge 43.5 52.6 | Deliana
turnin Soulbound Keepsake | Western Plaguelands 70.6 74.1 | Magistrate Marduke
turnin Return to Chromie | Western Plaguelands 39.5 66.8 | Chromie
turnin Anthion's Parting Words #8954 | Ironforge 43.5 52.6 | Deliana
turnin Anthion's Parting Words #8953 | Ironforge 43.5 52.6 | Deliana
turnin Anthion's Parting Words #8952 | Ironforge 43.5 52.6 | Deliana
turnin Anthion's Parting Words #8951 | Ironforge 43.5 52.6 | Deliana
turnin Anthion's Parting Words #8955 | Ironforge 43.5 52.6 | Deliana
turnin Anthion's Parting Words #8958 | Ironforge 43.5 52.6 | Deliana
turnin Anthion's Parting Words #8959 | Ironforge 43.5 52.6 | Deliana
]==] },
{ name = "Eastern Plaguelands 55-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Eastern Plaguelands (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Argent Dawn Commission #5503 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept Corruptor's Scourgestones #5508 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept Invader's Scourgestones #5509 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept Minion's Scourgestones #5510 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept Heroes of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Villains of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Plagued Hatchlings | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept Above and Beyond | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept Bonescythe Digs | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Chromatic Mantle of the Dawn #5517 | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Cryptstalker Armor Doesn't Make Itself... | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Epic Armaments of Battle - Exalted Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Epic Armaments of Battle - Friend of the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Epic Armaments of Battle - Honored Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Epic Armaments of Battle - Revered Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Mantles of the Dawn #5513 | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Savage Flora | Eastern Plaguelands 71.4 49.4 | Rayne
accept Shadows of Doom | Eastern Plaguelands 71.2 50.6 | Commander Thomas Helleran
turnin Plagued Hatchlings | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Above and Beyond | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin Chromatic Mantle of the Dawn #5517 | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin Epic Armaments of Battle - Exalted Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin Epic Armaments of Battle - Friend of the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin Epic Armaments of Battle - Honored Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin Epic Armaments of Battle - Revered Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin Mantles of the Dawn #5513 | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin Shadows of Doom | Eastern Plaguelands 71.2 50.6 | Commander Thomas Helleran
accept Lord Maxwell Tyrosus | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept Snowcrown the Elder | Eastern Plaguelands 71.7 50.7 | Elder Snowcrown
accept Superior Armaments of Battle - Exalted Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Superior Armaments of Battle - Friend of the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Superior Armaments of Battle - Honored Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept Superior Armaments of Battle - Revered Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
accept The Archivist | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
accept The Elemental Equation | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept The Flesh Does Not Lie | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Snowcrown the Elder | Eastern Plaguelands 71.7 50.7 | Elder Snowcrown
turnin Superior Armaments of Battle - Exalted Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin Superior Armaments of Battle - Friend of the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin Superior Armaments of Battle - Honored Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin Superior Armaments of Battle - Revered Amongst the Dawn | Eastern Plaguelands 71.8 50.2 | Quartermaster Miranda Breechlock
turnin The Archivist | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin The Flesh Does Not Lie | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept The Active Agent | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept Under the Shadow | Eastern Plaguelands 71.2 50.6 | Commander Thomas Helleran
turnin Lord Maxwell Tyrosus | Eastern Plaguelands 71.9 48.4 | Lord Maxwell Tyrosus
turnin The Active Agent | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept That's Asking A Lot | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
accept Betina Bigglezink | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept Binding the Dreadnaught | Eastern Plaguelands 72.0 48.5 | Korfax
accept Houses of the Holy | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept Menethil's Gift #5463 | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept Soulbound Keepsake | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept The Argent Hold | Eastern Plaguelands 71.9 48.4 | Lord Maxwell Tyrosus
accept The Great Fras Siabi | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
turnin That's Asking A Lot | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
turnin Houses of the Holy | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin Menethil's Gift #5463 | Eastern Plaguelands 71.9 48.3 ?
turnin The Argent Hold | Eastern Plaguelands 72.0 48.4 | The Argent Hold
turnin The Great Fras Siabi | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
accept When Smokey Sings, I Get Violent | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
accept They Call Me "The Rooster" | Eastern Plaguelands 71.3 48.0 | Dispatch Commander Metz
turnin They Call Me "The Rooster" | Eastern Plaguelands 71.3 48.0 | Dispatch Commander Metz
accept Bolstering Our Defenses | Eastern Plaguelands 70.4 47.9 | Emmisary Gormok
accept Craftsman's Writ | Eastern Plaguelands 71.3 48.0 | Dispatch Commander Metz
accept Zaeldarr the Outcast | Eastern Plaguelands 69.9 53.7 | Caretaker Alen
accept The Restless Souls #5281 | Eastern Plaguelands 69.9 53.7 | Caretaker Alen
turnin Under the Shadow | Eastern Plaguelands 71.2 50.6 | Commander Thomas Helleran
turnin Betina Bigglezink | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept Blessed Wizard Oil #9334 | Eastern Plaguelands 71.1 49.8 | Argent Outfitter
accept Consecrated Sharpening Stones #9335 | Eastern Plaguelands 71.1 49.8 | Argent Outfitter
turnin Blessed Wizard Oil #9334 | Eastern Plaguelands 71.1 49.8 | Argent Outfitter
turnin Consecrated Sharpening Stones #9335 | Eastern Plaguelands 71.1 49.8 | Argent Outfitter
accept Major Healing Potion #9336 | Eastern Plaguelands 71.1 49.8 | Argent Outfitter
accept Tabard of the Argent Dawn #9343 | Eastern Plaguelands 71.1 49.8 | Argent Outfitter
turnin Major Healing Potion #9336 | Eastern Plaguelands 71.1 49.8 | Argent Outfitter
turnin Tabard of the Argent Dawn #9343 | Eastern Plaguelands 71.1 49.8 | Argent Outfitter
accept Argent Dawn Gloves #9333 | Eastern Plaguelands 71.1 49.8 | Argent Outfitter
accept Dawn's Gambit | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
turnin Argent Dawn Gloves #9333 | Eastern Plaguelands 71.1 49.8 | Argent Outfitter
turnin Dawn's Gambit | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
accept Glacial Cloak | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Glacial Gloves | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
turnin Craftsman's Writ | Eastern Plaguelands 71.3 48.0 | Dispatch Commander Metz
accept The Dread Citadel - Naxxramas #9123 | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin The Dread Citadel - Naxxramas #9123 | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Echoes of War | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
turnin Echoes of War | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
accept Belt of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
do Glacial Cloak | Eastern Plaguelands 54.9 71.1
do Glacial Gloves | Eastern Plaguelands 54.9 71.1
do Bolstering Our Defenses | Eastern Plaguelands 34.1 64.1
do Zaeldarr the Outcast | Eastern Plaguelands 23.1 72.6
do Villains of Darrowshire | Eastern Plaguelands 44.3 41.2
turnin Bolstering Our Defenses | Eastern Plaguelands 70.4 47.9 | Emmisary Gormok
accept Bindings of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
turnin Glacial Cloak | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
turnin Glacial Gloves | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
turnin Villains of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Bonescythe Bracers | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Bonescythe Breastplate | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Bonescythe Gauntlets | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Bonescythe Bracers | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Bonescythe Breastplate | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Bonescythe Gauntlets | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Bonescythe Helmet | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Bonescythe Legplates | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Bonescythe Pauldrons | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Bonescythe Helmet | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Bonescythe Legplates | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Bonescythe Pauldrons | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Bonescythe Sabatons | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Bonescythe Waistguard | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Circlet of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
turnin Bonescythe Sabatons | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Bonescythe Waistguard | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Circlet of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
accept Cryptstalker Boots | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Cryptstalker Girdle | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Cryptstalker Handguards | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
turnin Cryptstalker Boots | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
turnin Cryptstalker Girdle | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
turnin Cryptstalker Handguards | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Cryptstalker Headpiece | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Cryptstalker Legguards | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Cryptstalker Spaulders | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
turnin Cryptstalker Headpiece | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
turnin Cryptstalker Legguards | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
turnin Cryptstalker Spaulders | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Cryptstalker Tunic | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Cryptstalker Wristguards | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Dreadnaught Bracers | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Cryptstalker Tunic | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
turnin Cryptstalker Wristguards | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
turnin Dreadnaught Bracers | Eastern Plaguelands 72.0 48.5 | Korfax
accept Dreadnaught Breastplate | Eastern Plaguelands 72.0 48.5 | Korfax
accept Dreadnaught Gauntlets | Eastern Plaguelands 72.0 48.5 | Korfax
accept Dreadnaught Helmet | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Dreadnaught Breastplate | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Dreadnaught Gauntlets | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Dreadnaught Helmet | Eastern Plaguelands 72.0 48.5 | Korfax
accept Dreadnaught Legplates | Eastern Plaguelands 72.0 48.5 | Korfax
accept Dreadnaught Pauldrons | Eastern Plaguelands 72.0 48.5 | Korfax
accept Dreadnaught Sabatons | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Dreadnaught Legplates | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Dreadnaught Pauldrons | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Dreadnaught Sabatons | Eastern Plaguelands 72.0 48.5 | Korfax
accept Dreadnaught Waistguard | Eastern Plaguelands 72.0 48.5 | Korfax
accept Dreamwalker Boots | Eastern Plaguelands 71.4 49.4 | Rayne
accept Dreamwalker Girdle | Eastern Plaguelands 71.4 49.4 | Rayne
turnin Dreadnaught Waistguard | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Dreamwalker Boots | Eastern Plaguelands 71.4 49.4 | Rayne
turnin Dreamwalker Girdle | Eastern Plaguelands 71.4 49.4 | Rayne
accept Dreamwalker Handguards | Eastern Plaguelands 71.4 49.4 | Rayne
accept Dreamwalker Headpiece | Eastern Plaguelands 71.4 49.4 | Rayne
accept Dreamwalker Legguards | Eastern Plaguelands 71.4 49.4 | Rayne
turnin Dreamwalker Handguards | Eastern Plaguelands 71.4 49.4 | Rayne
turnin Dreamwalker Headpiece | Eastern Plaguelands 71.4 49.4 | Rayne
turnin Dreamwalker Legguards | Eastern Plaguelands 71.4 49.4 | Rayne
accept Dreamwalker Spaulders | Eastern Plaguelands 71.4 49.4 | Rayne
accept Dreamwalker Tunic | Eastern Plaguelands 71.4 49.4 | Rayne
accept Dreamwalker Wristguards | Eastern Plaguelands 71.4 49.4 | Rayne
turnin Dreamwalker Spaulders | Eastern Plaguelands 71.4 49.4 | Rayne
turnin Dreamwalker Tunic | Eastern Plaguelands 71.4 49.4 | Rayne
accept Earthshatter Boots | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
accept Earthshatter Girdle | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
turnin Earthshatter Boots | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
turnin Earthshatter Girdle | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
accept Earthshatter Handguards | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
accept Earthshatter Headpiece | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
turnin Earthshatter Handguards | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
turnin Earthshatter Headpiece | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
accept Earthshatter Legguards | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
accept Earthshatter Spaulders | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
turnin Earthshatter Legguards | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
turnin Earthshatter Spaulders | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
accept Earthshatter Tunic | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
accept Earthshatter Wristguards | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
turnin Earthshatter Tunic | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
turnin Earthshatter Wristguards | Eastern Plaguelands 71.3 49.4 | Rimblat Earthshatter
accept Frostfire Belt | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Frostfire Bindings | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Zaeldarr the Outcast | Eastern Plaguelands 69.9 53.7 | Caretaker Alen
accept Frostfire Circlet | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Frostfire Circlet | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Frostfire Gloves | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Frostfire Gloves | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Frostfire Leggings | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Frostfire Leggings | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Frostfire Robe | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Frostfire Robe | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Frostfire Sandals | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Frostfire Sandals | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Frostfire Shoulderpads | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Frostfire Shoulderpads | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Glacial Vest | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
do Glacial Vest | Eastern Plaguelands 54.9 71.1
turnin Glacial Vest | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Glacial Wrists | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
do Glacial Wrists | Eastern Plaguelands 54.9 71.1
turnin Glacial Wrists | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Gloves of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
turnin Gloves of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
accept Icebane Bracers | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
do Icebane Bracers | Eastern Plaguelands 54.9 71.1
turnin Icebane Bracers | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Icebane Breastplate | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
do Icebane Breastplate | Eastern Plaguelands 54.9 71.1
turnin Icebane Breastplate | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Icebane Gauntlets | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
do Icebane Gauntlets | Eastern Plaguelands 54.9 71.1
turnin Icebane Gauntlets | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Icy Scale Bracers | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
do Icy Scale Bracers | Eastern Plaguelands 54.9 71.1
turnin Icy Scale Bracers | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Icy Scale Breastplate | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
do Icy Scale Breastplate | Eastern Plaguelands 54.9 71.1
turnin Icy Scale Breastplate | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Icy Scale Gauntlets | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
do Icy Scale Gauntlets | Eastern Plaguelands 54.9 71.1
turnin Icy Scale Gauntlets | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Leggings of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
turnin Leggings of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
accept Major Mana Potion #9320 | Eastern Plaguelands 71.1 49.8 | Argent Outfitter
turnin Major Mana Potion #9320 | Eastern Plaguelands 71.1 49.8 | Argent Outfitter
accept Plagueheart Belt | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
do When Smokey Sings, I Get Violent | Eastern Plaguelands 19.5 15.9
do Cryptstalker Armor Doesn't Make Itself... | Eastern Plaguelands 11.4 24.9
turnin The Restless Souls #5281 | Eastern Plaguelands 11.4 26.6 | Egan
accept Augustus' Receipt Book | Eastern Plaguelands 11.4 26.4 | Augustus the Touched
do Augustus' Receipt Book | Eastern Plaguelands 14.0 24.2
turnin Augustus' Receipt Book | Eastern Plaguelands 11.4 26.4 | Augustus the Touched
accept The Restless Souls #5282 | Eastern Plaguelands 11.4 26.6 | Egan
turnin The Restless Souls #5282 | Eastern Plaguelands 11.4 26.6 | Egan
accept Blood Tinged Skies | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
do Blood Tinged Skies | Eastern Plaguelands 11.8 64.2
turnin Blood Tinged Skies | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Carrion Grubbage | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
do Carrion Grubbage | Eastern Plaguelands 57.2 21.2
turnin Argent Dawn Commission #5503 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin Cryptstalker Armor Doesn't Make Itself... | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Crypt Fiend Parts | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Plagueheart Bindings | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
do Crypt Fiend Parts | Eastern Plaguelands 11.4 24.9
turnin Carrion Grubbage | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Demon Dogs | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
do Demon Dogs | Eastern Plaguelands 38.9 74.2
turnin Crypt Fiend Parts | Eastern Plaguelands 71.7 48.9 | Huntsman Leopold
accept Plagueheart Circlet | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
turnin Plagueheart Circlet | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
accept Plagueheart Gloves | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
turnin Plagueheart Gloves | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
accept Plagueheart Leggings | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
turnin Plagueheart Leggings | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
accept Plagueheart Robe | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
turnin Plagueheart Robe | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
accept Plagueheart Sandals | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
turnin Plagueheart Sandals | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
accept Plagueheart Shoulderpads | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
turnin Plagueheart Shoulderpads | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
accept Polar Bracers | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
do Polar Bracers | Eastern Plaguelands 54.9 71.1
turnin Polar Bracers | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Polar Gloves | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
do Polar Gloves | Eastern Plaguelands 54.9 71.1
turnin Polar Gloves | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Polar Tunic | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
do Polar Tunic | Eastern Plaguelands 54.9 71.1
turnin When Smokey Sings, I Get Violent | Eastern Plaguelands 70.9 48.4 | Smokey LaRue
accept Redemption Boots | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
turnin Redemption Boots | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
accept Redemption Girdle | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
turnin Redemption Girdle | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
accept Redemption Handguards | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
turnin Redemption Handguards | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
accept Redemption Headpiece | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
turnin Redemption Headpiece | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
accept Redemption Legguards | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
turnin Redemption Legguards | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
accept Redemption Spaulders | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
turnin Redemption Spaulders | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
accept Redemption Tunic | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
turnin Redemption Tunic | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
accept Redemption Wristguards | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
turnin Redemption Wristguards | Eastern Plaguelands 71.7 48.6 | Commander Eligor Dawnbringer
accept Robe of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
turnin Robe of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
accept Sandals of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
turnin Sandals of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
accept Shoulderpads of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
turnin Shoulderpads of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
accept The Dread Citadel - Naxxramas #9122 | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Demon Dogs | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Redemption | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Redemption | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Of Forgotten Memories | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Of Forgotten Memories | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Of Lost Honor | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
do Of Lost Honor | Eastern Plaguelands 62.5 26.8
turnin Of Lost Honor | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept Of Love and Family #5846 | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
do Corruptor's Scourgestones #5508 | Western Plaguelands 48.0 67.4
do Invader's Scourgestones #5509 | Western Plaguelands 45.1 68.8
do Minion's Scourgestones #5510 | Western Plaguelands 39.3 54.9
do Bonescythe Digs | Western Plaguelands 39.3 54.9
do Heroes of Darrowshire | Western Plaguelands 42.5 19.0
turnin Corruptor's Scourgestones #5508 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin Invader's Scourgestones #5509 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin Minion's Scourgestones #5510 | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin Bonescythe Digs | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Heroes of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Bone Fragments | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
accept Marauders of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept The Only Song I Know... | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
turnin Marauders of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Return to Chromie | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept The Fate of Ramaladni | Eastern Plaguelands 72.0 48.5 | Korfax
accept The Ice Guard | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
turnin The Fate of Ramaladni | Eastern Plaguelands 72.0 48.5 | Korfax
turnin The Ice Guard | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
accept Ramaladni's Icy Grasp | Eastern Plaguelands 72.0 48.5 | Korfax
accept The Shadow Guard | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
turnin The Shadow Guard | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
do The Only Song I Know... | Eastern Plaguelands 51.9 67.3
accept Windrun the Elder | Eastern Plaguelands 34.1 64.1 | Elder Windrun
turnin Windrun the Elder | Eastern Plaguelands 34.1 64.1 | Elder Windrun
accept To Kill With Purpose | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin To Kill With Purpose | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept Un-Life's Little Annoyances | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
do Un-Life's Little Annoyances | Eastern Plaguelands 46.5 42.8
turnin The Only Song I Know... | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
accept Pamela's Doll | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
turnin Pamela's Doll | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
accept Auntie Marlene | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
turnin Un-Life's Little Annoyances | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept Nathanos' Ruse | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin Nathanos' Ruse | Eastern Plaguelands 75.2 71.2 | Crusader Lord Valdelmar
accept Return to Nathanos | Eastern Plaguelands 75.2 71.2 | Crusader Lord Valdelmar
turnin Return to Nathanos | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept The Call to Command | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
do Savage Flora | Un'Goro Crater 65.3 26.4
do The Elemental Equation | Un'Goro Crater 45.1 48.5
turnin Savage Flora | Eastern Plaguelands 71.4 49.4 | Rayne
turnin The Elemental Equation | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Core of Elements | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Savage Fronds | Eastern Plaguelands 71.4 49.4 | Rayne
do Binding the Dreadnaught | Searing Gorge 40.0 48.3
turnin Binding the Dreadnaught | Eastern Plaguelands 72.0 48.5 | Korfax
accept Dark Iron Scraps | Eastern Plaguelands 72.0 48.5 | Korfax
do Belt of Faith | Feralas 74.2 61.8
do Bindings of Faith | Feralas 74.2 61.8
do Dreamwalker Wristguards | Feralas 74.2 61.8
do Frostfire Belt | Feralas 74.2 61.8
do Frostfire Bindings | Feralas 74.2 61.8
do Plagueheart Belt | Feralas 74.2 61.8
do Plagueheart Bindings | Feralas 74.2 61.8
do The Dread Citadel - Naxxramas #9122 | Feralas 74.2 61.8
turnin Belt of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
turnin Bindings of Faith | Eastern Plaguelands 71.7 48.6 | Father Inigo Montoy
turnin Dreamwalker Wristguards | Eastern Plaguelands 71.4 49.4 | Rayne
turnin Frostfire Belt | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Frostfire Bindings | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Plagueheart Belt | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
turnin Plagueheart Bindings | Eastern Plaguelands 71.6 48.6 | Mataus the Wrathcaster
turnin The Dread Citadel - Naxxramas #9122 | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept The Dread Citadel - Naxxramas #9121 | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
accept Uncle Carlin | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
accept Hidden Treasures | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
accept Hameya's Plea | Eastern Plaguelands 22.9 73.0 | Torn Scroll
accept The Corpulent One | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept The Ranger Lord's Behest | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept The Scarlet Oracle, Demetria | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin The Scarlet Oracle, Demetria | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin Hidden Treasures | Eastern Plaguelands 30.9 77.8 | Joseph's Chest
accept Find Myranda | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
accept A Warning | Eastern Plaguelands 17.2 12.8 | Eris Havenfire
accept The Balance of Light and Shadow | Eastern Plaguelands 17.2 12.8 | Eris Havenfire
turnin A Warning | Eastern Plaguelands 17.2 12.8 | Eris Havenfire
turnin The Balance of Light and Shadow | Eastern Plaguelands 17.2 12.8 | Eris Havenfire
accept Anthion's Parting Words #9022 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Strange Request | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
turnin Anthion's Strange Request | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Old Friend | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
turnin Anthion's Old Friend | Eastern Plaguelands 26.1 11.3 ?
accept Dead Man's Plea | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
do The Ranger Lord's Behest | Eastern Plaguelands 46.7 13.2
do The Corpulent One | Eastern Plaguelands 47.7 24.9
do Hameya's Plea | Eastern Plaguelands 62.0 11.1
turnin Uncle Carlin | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
accept Defenders of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
turnin The Ranger Lord's Behest | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin The Corpulent One | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept Duskwing, Oh How I Hate Thee... | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
do Duskwing, Oh How I Hate Thee... | Eastern Plaguelands 26.1 59.0
turnin Duskwing, Oh How I Hate Thee... | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
accept Ramstein | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin Ramstein | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin Hameya's Plea | Eastern Plaguelands 23.6 73.8 | Mound of Dirt
do Bone Fragments | Western Plaguelands 39.3 54.9
do Ramaladni's Icy Grasp | Western Plaguelands 45.0 52.0
do Core of Elements | Un'Goro Crater 45.1 48.5
do Savage Fronds | Un'Goro Crater 65.3 26.4
do Dark Iron Scraps | Searing Gorge 40.0 48.3
do The Dread Citadel - Naxxramas #9121 | Feralas 74.2 61.8
turnin Defenders of Darrowshire | Eastern Plaguelands 71.7 50.0 | Carlin Redpath
turnin Polar Tunic | Eastern Plaguelands 71.2 49.9 | Craftsman Wilhelm
turnin Bone Fragments | Eastern Plaguelands 71.6 48.9 | Rohan the Assassin
turnin Ramaladni's Icy Grasp | Eastern Plaguelands 72.0 48.5 | Korfax
turnin Core of Elements | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Savage Fronds | Eastern Plaguelands 71.4 49.4 | Rayne
turnin Dark Iron Scraps | Eastern Plaguelands 72.0 48.5 | Korfax
turnin The Dread Citadel - Naxxramas #9121 | Eastern Plaguelands 71.7 48.7 | Archmage Angela Dosantos
turnin Dead Man's Plea | Eastern Plaguelands 26.1 11.3 ?
accept Anthion's Parting Words #9020 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #9019 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #9018 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #9016 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #9017 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #8957 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept Anthion's Parting Words #9021 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
# Turned in outside Eastern Plaguelands: on your way out of the zone.
turnin Auntie Marlene | Western Plaguelands 49.2 78.6 | Marlene Redpath
turnin Of Love and Family #5846 | Western Plaguelands 65.8 75.4 | Artist Renfray
turnin Soulbound Keepsake | Western Plaguelands 70.6 74.1 | Magistrate Marduke
turnin Return to Chromie | Western Plaguelands 39.5 66.8 | Chromie
turnin The Call to Command | Undercity 56.2 92.2 | Varimathras
turnin Find Myranda | Western Plaguelands 50.8 77.8 | Myranda the Hag
turnin Anthion's Parting Words #9022 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #9020 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #9019 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #9018 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #9016 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #9017 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #8957 | Orgrimmar 35.0 38.3 | Mokvar
turnin Anthion's Parting Words #9021 | Orgrimmar 35.0 38.3 | Mokvar
]==] },
{ name = "Hillsbrad Foothills 31-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Hillsbrad Foothills (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Down the Coast | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
accept Soothing Turtle Bisque #555 | Hillsbrad Foothills 51.9 58.7 | Chef Jessen
accept Hints of a New Plague? #659 | Hillsbrad Foothills 50.4 59.0 | Phin Odelic
accept Crushridge Bounty | Hillsbrad Foothills 49.5 58.7 | Marshal Redpath
accept Letter to Stormpike | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
accept Preserving Knowledge | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
accept Stormpike's Deciphering | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
accept Bartolo's Yeti Fur Cloak | Hillsbrad Foothills 49.4 55.5 | Bartolo Ginsetti
accept Costly Menace | Hillsbrad Foothills 52.4 56.0 | Darren Malvew
accept Syndicate Assassins | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
accept Noble Deaths | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
do Down the Coast | Hillsbrad Foothills 42.7 70.7
turnin Down the Coast | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
accept Farren's Proof #559 | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
do Farren's Proof #559 | Hillsbrad Foothills 30.9 74.2
turnin Farren's Proof #559 | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
accept Farren's Proof #560 | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
turnin Farren's Proof #560 | Hillsbrad Foothills 49.5 58.7 | Marshal Redpath
accept Farren's Proof #561 | Hillsbrad Foothills 49.5 58.7 | Marshal Redpath
turnin Farren's Proof #561 | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
accept Stormwind Ho! | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
do Stormwind Ho! | Hillsbrad Foothills 56.9 73.8
turnin Stormwind Ho! | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
accept Reassignment | Hillsbrad Foothills 51.5 58.4 | Lieutenant Farren Orinelle
do Bartolo's Yeti Fur Cloak | Hillsbrad Foothills 46.4 30.6
turnin Bartolo's Yeti Fur Cloak | Hillsbrad Foothills 49.4 55.5 | Bartolo Ginsetti
do Soothing Turtle Bisque #555 | Alterac Mountains 72.5 68.6
do Syndicate Assassins | Alterac Mountains 57.7 67.6
do Crushridge Bounty | Alterac Mountains 45.3 37.9
do Noble Deaths | Alterac Mountains 56.1 26.1
do Costly Menace | Alterac Mountains 30.6 88.3
turnin Soothing Turtle Bisque #555 | Hillsbrad Foothills 51.9 58.7 | Chef Jessen
turnin Syndicate Assassins | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
turnin Crushridge Bounty | Hillsbrad Foothills 49.5 58.7 | Marshal Redpath
turnin Noble Deaths | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
turnin Costly Menace | Hillsbrad Foothills 52.4 56.0 | Darren Malvew
do Preserving Knowledge | Alterac Mountains 45.3 37.9
turnin Preserving Knowledge | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
accept Return to Milton | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
accept In the Name of the Light | Hillsbrad Foothills 51.5 58.4 | Raleigh the Devout
accept Baron's Demise | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
accept Crushridge Warmongers | Hillsbrad Foothills 49.5 58.7 | Marshal Redpath
accept Dark Council | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
turnin In the Name of the Light | Hillsbrad Foothills 51.5 58.4 | Raleigh the Devout
do Baron's Demise | Alterac Mountains 47.8 17.1
do Dark Council | Alterac Mountains 56.1 27.3
do Crushridge Warmongers | Alterac Mountains 34.9 53.4
turnin Baron's Demise | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
turnin Dark Council | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
turnin Crushridge Warmongers | Hillsbrad Foothills 49.5 58.7 | Marshal Redpath
accept Crashing the Wickerman Festival (PvP) | Hillsbrad Foothills 50.0 57.5 | Sergeant Hartman
accept The Power of Pine | Hillsbrad Foothills 50.0 57.5 | Sergeant Hartman
turnin Crashing the Wickerman Festival (PvP) | Hillsbrad Foothills 50.0 57.5 | Sergeant Hartman
turnin The Power of Pine | Hillsbrad Foothills 50.0 57.5 | Sergeant Hartman
accept Manna-Enriched Horse Feed | Hillsbrad Foothills 52.2 55.5 | Merideth Carlson
turnin Manna-Enriched Horse Feed | Hillsbrad Foothills 52.2 55.5 | Merideth Carlson
# Turned in outside Hillsbrad Foothills: on your way out of the zone.
turnin Reassignment | Stormwind City 75.8 36.7 | Major Samuelson
turnin Hints of a New Plague? #659 | Arathi Highlands 60.2 53.8 | Quae
turnin Letter to Stormpike | Ironforge 74.6 11.7 | Prospector Stormpike
turnin Return to Milton | Stormwind City 77.1 30.2 | Milton Sheaf
turnin Stormpike's Deciphering | Ironforge 74.6 11.7 | Prospector Stormpike
]==] },
{ name = "Hillsbrad Foothills 22-45 quests (Horde)", faction = "H", text = [==[
# Zone guide for Hillsbrad Foothills (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Hinott's Assistance #2480 | Hillsbrad Foothills 61.6 19.2 | Serge Hinott
accept The Rescue | Hillsbrad Foothills 63.2 20.7 | Krusk
accept WANTED: Syndicate Personnel | Hillsbrad Foothills 62.6 20.8 | WANTED
accept Battle of Hillsbrad #527 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept Elixir of Suffering #496 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Blood of Innocents | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
do The Rescue | Hillsbrad Foothills 75.3 41.5
do WANTED: Syndicate Personnel | Hillsbrad Foothills 78.7 41.8
do Blood of Innocents | Hillsbrad Foothills 67.9 47.2
do Battle of Hillsbrad #527 | Hillsbrad Foothills 36.4 39.8
accept Time To Strike | Hillsbrad Foothills 20.8 47.4 | Deathstalker Lesh
turnin Blood of Innocents | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Return to Thunder Bluff #1067 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
turnin Battle of Hillsbrad #527 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept Battle of Hillsbrad #528 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept Souvenirs of Death | Hillsbrad Foothills 62.1 19.7 | Deathguard Samsa
accept Dangerous! | Hillsbrad Foothills 62.6 19.7 | Dangerous!
accept Elixir of Pain #501 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
do Souvenirs of Death | Hillsbrad Foothills 67.9 47.2
do Elixir of Pain #501 | Hillsbrad Foothills 56.0 50.4
do Battle of Hillsbrad #528 | Hillsbrad Foothills 29.8 43.8
do Dangerous! | Hillsbrad Foothills 29.5 42.4
turnin Battle of Hillsbrad #528 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept Battle of Hillsbrad #529 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
turnin Elixir of Pain #501 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Elixir of Pain #502 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
do Battle of Hillsbrad #529 | Hillsbrad Foothills 32.1 44.4
turnin Elixir of Pain #502 | Hillsbrad Foothills 32.7 35.3 | Stanley
turnin Battle of Hillsbrad #529 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept Battle of Hillsbrad #532 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
do Battle of Hillsbrad #532 | Hillsbrad Foothills 29.7 41.6
turnin Battle of Hillsbrad #532 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept Battle of Hillsbrad #539 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
do Battle of Hillsbrad #539 | Hillsbrad Foothills 31.2 56.0
do Elixir of Suffering #496 | Alterac Mountains 51.8 69.1
turnin Elixir of Suffering #496 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Elixir of Suffering #499 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Elixir of Agony #509 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
do Elixir of Agony #509 | Hillsbrad Foothills 63.5 62.5
turnin Battle of Hillsbrad #539 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
turnin Elixir of Agony #509 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Elixir of Agony #513 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Elixir of Agony #517 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Battle of Hillsbrad #541 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
do Battle of Hillsbrad #541 | Hillsbrad Foothills 69.0 78.2
do Elixir of Agony #517 | Hillsbrad Foothills 72.4 79.8
turnin Battle of Hillsbrad #541 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
accept Battle of Hillsbrad #550 | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
turnin Elixir of Agony #517 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Elixir of Agony #524 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Humbert's Sword | Hillsbrad Foothills 62.8 20.2 | Deathguard Humbert
do Humbert's Sword | Hillsbrad Foothills 69.0 78.2
turnin The Rescue | Hillsbrad Foothills 63.2 20.7 | Krusk
accept Soothing Turtle Bisque #7321 | Hillsbrad Foothills 62.3 19.0 | Christoph Jeffcoat
do Soothing Turtle Bisque #7321 | Alterac Mountains 72.5 68.6
accept Helcular's Revenge #552 | Hillsbrad Foothills 63.9 19.7 | Novice Thaivand
accept Infiltration | Hillsbrad Foothills 63.2 20.7 | Krusk
do Helcular's Revenge #552 | Hillsbrad Foothills 46.4 30.6
turnin Helcular's Revenge #552 | Hillsbrad Foothills 63.9 19.7 | Novice Thaivand
accept Helcular's Revenge #553 | Hillsbrad Foothills 63.9 19.7 | Novice Thaivand
do Helcular's Revenge #553 | Hillsbrad Foothills 43.9 28.1
turnin Helcular's Revenge #553 | Hillsbrad Foothills 52.8 53.4 | Helcular's Grave
do Infiltration | Alterac Mountains 57.7 67.6
turnin Elixir of Agony #524 | Hillsbrad Foothills 62.8 18.7 | Dusty Rug
turnin Elixir of Suffering #499 | Hillsbrad Foothills 61.6 19.1 | Umpi
turnin Time To Strike | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
turnin WANTED: Syndicate Personnel | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
turnin Hinott's Assistance #2480 | Hillsbrad Foothills 61.6 19.2 | Serge Hinott
turnin Souvenirs of Death | Hillsbrad Foothills 62.1 19.7 | Deathguard Samsa
turnin Dangerous! | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
turnin Humbert's Sword | Hillsbrad Foothills 62.8 20.2 | Deathguard Humbert
turnin Infiltration | Hillsbrad Foothills 63.2 20.7 | Krusk
accept Gol'dir | Hillsbrad Foothills 63.2 20.7 | Krusk
do Gol'dir | Alterac Mountains 63.1 43.4
accept Stone Tokens | Hillsbrad Foothills 61.5 20.9 | Keeper Bel'varil
turnin Soothing Turtle Bisque #7321 | Hillsbrad Foothills 62.3 19.0 | Christoph Jeffcoat
accept The Hammer May Fall | Hillsbrad Foothills 61.9 19.6 | Tallow
accept Prison Break In | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
accept Regthar Deathgate | Hillsbrad Foothills 63.2 20.7 | Krusk
do Stone Tokens | Alterac Mountains 22.1 60.3
do Prison Break In | Alterac Mountains 19.9 86.0
do The Hammer May Fall | Arathi Highlands 32.9 50.3
turnin Stone Tokens | Hillsbrad Foothills 61.5 20.9 | Keeper Bel'varil
turnin Prison Break In | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
accept Bracers of Binding | Hillsbrad Foothills 61.5 20.9 | Keeper Bel'varil
accept Dalaran Patrols | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
do Bracers of Binding | Alterac Mountains 22.9 59.5
do Dalaran Patrols | Alterac Mountains 22.4 60.4
turnin Bracers of Binding | Hillsbrad Foothills 61.5 20.9 | Keeper Bel'varil
turnin Dalaran Patrols | Hillsbrad Foothills 61.6 20.8 | Magus Wordeen Voidglare
accept The Crown of Will #518 | Hillsbrad Foothills 62.6 20.6 | Melisara
do The Crown of Will #518 | Alterac Mountains 41.7 44.9
turnin The Crown of Will #518 | Hillsbrad Foothills 62.6 20.6 | Melisara
accept WANTED: Baron Vardus | Hillsbrad Foothills 62.6 20.8 | WANTED
accept The Crown of Will #519 | Hillsbrad Foothills 62.6 20.6 | Melisara
do WANTED: Baron Vardus | Alterac Mountains 47.8 17.1
do The Crown of Will #519 | Alterac Mountains 38.6 46.8
turnin WANTED: Baron Vardus | Hillsbrad Foothills 62.3 20.4 | High Executor Darthalia
turnin The Crown of Will #519 | Hillsbrad Foothills 62.6 20.6 | Melisara
accept Lord Aliden Perenolde | Hillsbrad Foothills 63.2 20.7 | Krusk
accept The Crown of Will #520 | Hillsbrad Foothills 62.6 20.6 | Melisara
do Lord Aliden Perenolde | Alterac Mountains 39.3 14.6
do The Crown of Will #520 | Alterac Mountains 35.7 54.2
turnin The Crown of Will #520 | Hillsbrad Foothills 62.6 20.6 | Melisara
accept The Crown of Will #521 | Hillsbrad Foothills 62.6 20.6 | Melisara
accept Undamaged Venom Sac | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
do Undamaged Venom Sac | The Hinterlands 30.7 69.7
turnin Undamaged Venom Sac | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Consult Master Gadrin | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Venom to the Undercity | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
accept Ruined Kegs | Hillsbrad Foothills 51.4 59.0 | Keg
# Turned in outside Hillsbrad Foothills: on your way out of the zone.
turnin Return to Thunder Bluff #1067 | Thunder Bluff 22.8 20.9 | Apothecary Zamah
turnin Elixir of Agony #513 | Undercity 48.8 69.3 | Master Apothecary Faranell
turnin Battle of Hillsbrad #550 | Undercity 56.2 92.2 | Varimathras
turnin Regthar Deathgate | The Barrens 45.3 28.4 | Regthar Deathgate
turnin The Hammer May Fall | Arathi Highlands 74.2 33.9 | Drum Fel
turnin Gol'dir | Alterac Mountains 60.0 43.7 | Gol'dir
turnin Lord Aliden Perenolde | Alterac Mountains 39.3 14.3 | Elysa
turnin The Crown of Will #521 | Undercity 57.6 93.8 | Sharlindra
turnin Consult Master Gadrin | Durotar 56.0 74.7 | Master Gadrin
turnin Venom to the Undercity | Undercity 48.8 69.3 | Master Apothecary Faranell
turnin Ruined Kegs | Tirisfal Glades 55.6 69.9 | Darkcaller Yanka
]==] },
{ name = "The Hinterlands 43-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for The Hinterlands (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Gryphon Master Talonaxe | The Hinterlands 11.8 46.8 | Falstad Wildhammer
turnin Gryphon Master Talonaxe | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
accept Rhapsody Shindigger | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
accept Witherbark Cages | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
accept Troll Necklace Bounty #2880 | The Hinterlands 14.8 44.6 | Fraggar Thundermantle
accept Food for Baby | The Hinterlands 14.2 43.6 | Agnar Beastamer
accept Skulk Rock Clean-up | The Hinterlands 14.8 44.6 | Fraggar Thundermantle
do Witherbark Cages | The Hinterlands 23.3 58.8
turnin Rhapsody Shindigger | The Hinterlands 26.9 48.6 | Rhapsody Shindigger
accept Rhapsody's Kalimdor Kocktail | The Hinterlands 26.9 48.6 | Rhapsody Shindigger
do Skulk Rock Clean-up | The Hinterlands 49.5 48.6
accept Highpeak the Elder | The Hinterlands 50.0 48.0 | Elder Highpeak
do Troll Necklace Bounty #2880 | The Hinterlands 47.9 63.3
do Food for Baby | The Hinterlands 68.6 52.8
turnin Troll Necklace Bounty #2880 | The Hinterlands 14.8 44.6 | Fraggar Thundermantle
turnin Food for Baby | The Hinterlands 14.2 43.6 | Agnar Beastamer
accept Troll Necklace Bounty #2881 | The Hinterlands 14.8 44.6 | Fraggar Thundermantle
accept Becoming a Parent | The Hinterlands 14.2 43.6 | Agnar Beastamer
turnin Witherbark Cages | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
accept The Altar of Zul | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
turnin The Altar of Zul | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
accept Thadius Grimshade | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
accept Saving Sharpbeak | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
do Troll Necklace Bounty #2881 | The Hinterlands 47.9 63.3
turnin Becoming a Parent | The Hinterlands 14.2 43.6 | Agnar Beastamer
turnin Skulk Rock Clean-up | The Hinterlands 14.8 44.6 | Fraggar Thundermantle
turnin Troll Necklace Bounty #2881 | The Hinterlands 14.8 44.6 | Fraggar Thundermantle
do Rhapsody's Kalimdor Kocktail | Feralas 43.1 23.9
turnin Rhapsody's Kalimdor Kocktail | The Hinterlands 26.9 48.6 | Rhapsody Shindigger
accept Rhapsody's Tale | The Hinterlands 26.9 48.6 | Rhapsody Shindigger
accept Rescue OOX-09/HL! | The Hinterlands 49.4 37.7 | Homing Robot OOX-09/HL
accept Jammal'an the Prophet | The Hinterlands 33.8 75.2 | Atal'ai Exile
turnin Jammal'an the Prophet | The Hinterlands 33.8 75.2 | Atal'ai Exile
do Saving Sharpbeak | The Hinterlands 53.4 67.1
turnin Saving Sharpbeak | The Hinterlands 9.8 44.5 | Gryphon Master Talonaxe
turnin Highpeak the Elder | The Hinterlands 50.0 48.0 | Elder Highpeak
# Turned in outside The Hinterlands: on your way out of the zone.
turnin Rhapsody's Tale | Stormwind City 69.4 40.4 | Brohann Caskbelly
turnin Thadius Grimshade | Blasted Lands 66.9 19.5 | Thadius Grimshade
turnin Rescue OOX-09/HL! | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
]==] },
{ name = "The Hinterlands 44-53 quests (Horde)", faction = "H", text = [==[
# Zone guide for The Hinterlands (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Avenging the Fallen | The Hinterlands 79.2 79.5 | Huntsman Markhor
accept Cannibalistic Cousins | The Hinterlands 78.8 78.2 | Mystic Yayo'jin
accept Hunt the Savages | The Hinterlands 79.2 79.5 | Huntsman Markhor
accept Message to the Wildhammer | The Hinterlands 79.4 79.1 | Otho Moji'ko
accept Stalking the Stalkers | The Hinterlands 79.2 79.5 | Huntsman Markhor
accept Vilebranch Hooligans | The Hinterlands 77.2 80.1 | Smith Slagtree
accept Lard Lost His Lunch | The Hinterlands 78.1 81.4 | Lard
accept Snapjaws, Mon! | The Hinterlands 80.3 81.5 | Katoom the Angler
do Snapjaws, Mon! | The Hinterlands 77.4 86.5
turnin Snapjaws, Mon! | The Hinterlands 80.3 81.5 | Katoom the Angler
accept Gammerita, Mon! | The Hinterlands 80.3 81.5 | Katoom the Angler
do Gammerita, Mon! | The Hinterlands 80.4 58.2
do Vilebranch Hooligans | The Hinterlands 71.0 48.7
do Avenging the Fallen | The Hinterlands 63.8 52.0
do Hunt the Savages | The Hinterlands 61.6 44.3
accept Rescue OOX-09/HL! | The Hinterlands 49.4 37.7 | Homing Robot OOX-09/HL
do Message to the Wildhammer | The Hinterlands 33.2 44.6
accept Rin'ji is Trapped! | The Hinterlands 30.7 46.9 | Rin'ji
accept A Sticky Situation | The Hinterlands 26.7 48.6 | Gilveradin Sunchaser
accept Venom Bottles | The Hinterlands 23.5 58.8 | Venom Bottle
accept Return to Fel'Zerul | The Hinterlands 33.8 75.2 | Atal'ai Exile
accept Jammal'an the Prophet | The Hinterlands 33.8 75.2 | Atal'ai Exile
do Stalking the Stalkers | The Hinterlands 44.0 61.8
do Cannibalistic Cousins | The Hinterlands 50.6 65.9
do A Sticky Situation | The Hinterlands 60.0 42.5
turnin Rin'ji is Trapped! | The Hinterlands 86.3 59.0 | Rin'ji's Secret
accept Rin'ji's Secret | The Hinterlands 86.3 59.0 | Rin'ji's Secret
turnin Message to the Wildhammer | The Hinterlands 79.4 79.1 | Otho Moji'ko
accept Another Message to the Wildhammer | The Hinterlands 79.4 79.1 | Otho Moji'ko
accept Separation Anxiety | The Hinterlands 79.2 79.5 | Huntsman Markhor
accept Job Opening: Guard Captain of Revantusk Village | The Hinterlands 79.1 79.0 | Call to Arms!
accept Wanted: Vile Priestess Hexx and Her Minions | The Hinterlands 79.1 79.0 | Call to Arms!
accept Dark Vessels | The Hinterlands 78.2 81.2 | Primal Torntusk
accept Kidnapped Elder Torntusk! | The Hinterlands 78.2 81.2 | Primal Torntusk
turnin Gammerita, Mon! | The Hinterlands 80.3 81.5 | Katoom the Angler
do Dark Vessels | The Hinterlands 65.3 73.4
do Job Opening: Guard Captain of Revantusk Village | The Hinterlands 63.2 73.0
turnin Kidnapped Elder Torntusk! | The Hinterlands 59.7 77.8 | Elder Torntusk
accept Recover the Key! | The Hinterlands 59.7 77.8 | Elder Torntusk
do Wanted: Vile Priestess Hexx and Her Minions | The Hinterlands 59.5 78.3
do Recover the Key! | The Hinterlands 57.3 86.6
turnin Recover the Key! | The Hinterlands 59.7 77.8 | Elder Torntusk
accept Return to Primal Torntusk | The Hinterlands 59.7 77.8 | Elder Torntusk
do Separation Anxiety | The Hinterlands 58.6 64.8
turnin Vilebranch Hooligans | The Hinterlands 77.2 80.1 | Smith Slagtree
turnin Lard Lost His Lunch | The Hinterlands 78.1 81.4 | Lard
turnin Dark Vessels | The Hinterlands 78.2 81.2 | Primal Torntusk
turnin Job Opening: Guard Captain of Revantusk Village | The Hinterlands 78.2 81.2 | Primal Torntusk
turnin Wanted: Vile Priestess Hexx and Her Minions | The Hinterlands 78.2 81.2 | Primal Torntusk
turnin Return to Primal Torntusk | The Hinterlands 78.2 81.2 | Primal Torntusk
turnin A Sticky Situation | The Hinterlands 26.7 48.6 | Gilveradin Sunchaser
accept Ripple Delivery | The Hinterlands 26.7 48.6 | Gilveradin Sunchaser
do Another Message to the Wildhammer | Hillsbrad Foothills 78.7 34.9
turnin Separation Anxiety | The Hinterlands 79.2 79.5 | Huntsman Markhor
turnin Avenging the Fallen | The Hinterlands 79.2 79.5 | Huntsman Markhor
turnin Hunt the Savages | The Hinterlands 79.2 79.5 | Huntsman Markhor
turnin Stalking the Stalkers | The Hinterlands 79.2 79.5 | Huntsman Markhor
turnin Cannibalistic Cousins | The Hinterlands 78.8 78.2 | Mystic Yayo'jin
turnin Another Message to the Wildhammer | The Hinterlands 79.4 79.1 | Otho Moji'ko
accept The Final Message to the Wildhammer | The Hinterlands 79.4 79.1 | Otho Moji'ko
turnin The Final Message to the Wildhammer | The Hinterlands 79.4 79.1 | Otho Moji'ko
turnin Jammal'an the Prophet | The Hinterlands 33.8 75.2 | Atal'ai Exile
accept Highpeak the Elder | The Hinterlands 50.0 48.0 | Elder Highpeak
turnin Highpeak the Elder | The Hinterlands 50.0 48.0 | Elder Highpeak
# Turned in outside The Hinterlands: on your way out of the zone.
turnin Venom Bottles | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
turnin Return to Fel'Zerul | Swamp of Sorrows 47.9 54.8 | Fel'zerul
turnin Rin'ji's Secret | Undercity 73.1 32.8 | Oran Snakewrithe
turnin Rescue OOX-09/HL! | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin Ripple Delivery | Orgrimmar 59.5 36.6 | Dran Droffers
]==] },
{ name = "Dun Morogh 1-55 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Dun Morogh (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Winter's Presents #8827 | Dun Morogh 53.2 35.6 | Wonderform Operator
accept Guarded Thunderbrew Barrel | Dun Morogh 47.7 52.7 | Guarded Thunder Ale Barrel
turnin Guarded Thunderbrew Barrel | Dun Morogh 47.7 52.7 | Guarded Thunder Ale Barrel
accept Distracting Jarven | Dun Morogh 47.6 52.7 | Jarven Thunderbrew
accept Beginnings | Dun Morogh 28.6 66.1 | Alamar Grimm
accept Dwarven Outfitters | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Supplies to Tannok | Dun Morogh 33.8 72.2 | Hands Springsprocket
accept The Troll Cave | Dun Morogh 25.1 75.7 | Grelin Whitebeard
do The Troll Cave | Dun Morogh 25.9 78.3
do Beginnings | Dun Morogh 29.0 82.6
accept The Boar Hunter | Dun Morogh 22.6 71.4 | Talin Keeneye
do The Boar Hunter | Dun Morogh 28.2 73.0
turnin The Troll Cave | Dun Morogh 25.1 75.7 | Grelin Whitebeard
accept The Stolen Journal | Dun Morogh 25.1 75.7 | Grelin Whitebeard
do The Stolen Journal | Dun Morogh 30.5 80.2
turnin The Stolen Journal | Dun Morogh 25.1 75.7 | Grelin Whitebeard
accept Senir's Observations #282 | Dun Morogh 25.1 75.7 | Grelin Whitebeard
turnin Senir's Observations #282 | Dun Morogh 33.5 71.8 | Mountaineer Thalos
accept Senir's Observations #420 | Dun Morogh 33.5 71.8 | Mountaineer Thalos
accept Tools for Steelgrill | Dun Morogh 46.0 51.7 | Tharek Blackstone
accept Stocking Jetsteam | Dun Morogh 49.4 48.4 | Pilot Bellowfiz
accept Bitter Rivals | Dun Morogh 30.2 45.5 | Marleth Barleybrew
accept A Refugee's Quandary | Dun Morogh 28.6 67.6 | Felix Whindlebolt
do A Refugee's Quandary | Dun Morogh 20.9 76.1
turnin Distracting Jarven | Dun Morogh 47.6 52.7 | Jarven Thunderbrew
turnin Bitter Rivals | Dun Morogh 47.7 52.7 | Unguarded Thunder Ale Barrel
accept Return to Marleth | Dun Morogh 47.7 52.7 | Unguarded Thunder Ale Barrel
turnin Return to Marleth | Dun Morogh 30.2 45.5 | Marleth Barleybrew
accept CLUCK! | Dun Morogh 67.1 3.8 | Chicken
turnin CLUCK! | Dun Morogh 67.1 3.8 | Chicken
do Dwarven Outfitters | Elwynn Forest 45.9 40.3
do Stocking Jetsteam | Elwynn Forest 25.5 82.2
turnin Dwarven Outfitters | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Consecrated Rune | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Encrypted Memorandum | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Encrypted Rune | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Etched Rune | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Glyphic Memorandum | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Hallowed Rune | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Simple Memorandum | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Simple Rune | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept Tainted Memorandum | Dun Morogh 29.9 71.2 | Sten Stoutarm
accept A New Threat | Dun Morogh 29.7 71.2 | Balir Frosthammer
accept Coldridge Valley Mail Delivery #233 | Dun Morogh 29.9 71.2 | Sten Stoutarm
do A New Threat | Dun Morogh 26.2 71.9
turnin A New Threat | Dun Morogh 29.7 71.2 | Balir Frosthammer
accept Scalding Mornbrew Delivery | Dun Morogh 25.0 76.0 | Nori Pridedrift
turnin The Boar Hunter | Dun Morogh 22.6 71.4 | Talin Keeneye
turnin Coldridge Valley Mail Delivery #233 | Dun Morogh 22.6 71.4 | Talin Keeneye
accept Coldridge Valley Mail Delivery #234 | Dun Morogh 22.6 71.4 | Talin Keeneye
turnin Tainted Memorandum | Dun Morogh 28.6 66.1 | Alamar Grimm
turnin Scalding Mornbrew Delivery | Dun Morogh 28.8 66.4 | Durnan Furcutter
accept In Favor of the Light #5626 | Dun Morogh 28.6 66.4 | Branstock Khalder
accept Bring Back the Mug | Dun Morogh 28.8 66.4 | Durnan Furcutter
turnin Coldridge Valley Mail Delivery #234 | Dun Morogh 25.1 75.7 | Grelin Whitebeard
turnin Bring Back the Mug | Dun Morogh 25.0 76.0 | Nori Pridedrift
accept The Perfect Stout | Dun Morogh 30.2 45.7 | Rejold Barleybrew
do The Perfect Stout | Dun Morogh 40.3 42.9
turnin Stocking Jetsteam | Dun Morogh 49.4 48.4 | Pilot Bellowfiz
accept Ammo for Rumbleshot | Dun Morogh 50.1 49.4 | Loslor Rudge
accept Evershine | Dun Morogh 49.4 48.4 | Pilot Bellowfiz
accept The Grizzled Den | Dun Morogh 49.6 48.6 | Pilot Stonegear
turnin In Favor of the Light #5626 | Dun Morogh 47.3 52.2 | Maxan Anvol
accept Garments of the Light #5625 | Dun Morogh 47.3 52.2 | Maxan Anvol
turnin Senir's Observations #420 | Dun Morogh 46.7 53.8 | Senir Whitebeard
accept Beer Basted Boar Ribs | Dun Morogh 46.8 52.4 | Ragnar Thunderbrew
do Garments of the Light #5625 | Dun Morogh 45.8 54.6
do Ammo for Rumbleshot | Dun Morogh 44.1 57.0
do The Grizzled Den | Dun Morogh 39.2 49.3
turnin Garments of the Light #5625 | Dun Morogh 47.3 52.2 | Maxan Anvol
turnin Tools for Steelgrill | Dun Morogh 50.4 49.1 | Beldin Steelgrill
turnin The Grizzled Den | Dun Morogh 49.6 48.6 | Pilot Stonegear
accept Operation Recombobulation | Dun Morogh 45.8 49.4 | Razzle Sprysprocket
accept Frostmane Hold | Dun Morogh 46.7 53.8 | Senir Whitebeard
accept Investigate the Scourge of Ironforge | Dun Morogh 53.0 35.0 | Lieutenant Nevell
do Operation Recombobulation | Dun Morogh 27.6 36.4
do Frostmane Hold | Dun Morogh 26.0 51.5
turnin Evershine | Dun Morogh 30.2 45.7 | Rejold Barleybrew
accept A Favor for Evershine | Dun Morogh 30.2 45.7 | Rejold Barleybrew
do A Favor for Evershine | Dun Morogh 30.6 35.1
turnin The Perfect Stout | Dun Morogh 30.2 45.7 | Rejold Barleybrew
turnin A Favor for Evershine | Dun Morogh 30.2 45.7 | Rejold Barleybrew
accept Return to Bellowfiz | Dun Morogh 30.2 45.7 | Rejold Barleybrew
accept Tundra MacGrann's Stolen Stash | Dun Morogh 34.6 51.6 | Tundra MacGrann
do Tundra MacGrann's Stolen Stash | Dun Morogh 38.5 53.9
turnin Tundra MacGrann's Stolen Stash | Dun Morogh 34.6 51.6 | Tundra MacGrann
do Beer Basted Boar Ribs | Dun Morogh 26.6 69.7
turnin Ammo for Rumbleshot | Dun Morogh 40.7 65.1 | Hegnar Rumbleshot
turnin Frostmane Hold | Dun Morogh 46.7 53.8 | Senir Whitebeard
accept The Reports | Dun Morogh 46.7 53.8 | Senir Whitebeard
turnin Return to Bellowfiz | Dun Morogh 49.4 48.4 | Pilot Bellowfiz
accept Rejold's New Brew | Dun Morogh 49.4 48.4 | Pilot Bellowfiz
turnin Operation Recombobulation | Dun Morogh 45.8 49.4 | Razzle Sprysprocket
turnin Rejold's New Brew | Dun Morogh 30.2 45.7 | Rejold Barleybrew
accept Shimmer Stout | Dun Morogh 30.2 45.7 | Rejold Barleybrew
accept Protecting the Herd | Dun Morogh 63.1 49.8 | Rudra Amberstill
do Protecting the Herd | Dun Morogh 62.6 46.0
accept Those Blasted Troggs! | Dun Morogh 69.1 56.3 | Foreman Stonebrow
accept The Public Servant | Dun Morogh 68.7 56.0 | Senator Mehr Stonehallow
do Those Blasted Troggs! | Dun Morogh 70.8 54.0
do The Public Servant | Dun Morogh 70.6 55.3
turnin Those Blasted Troggs! | Dun Morogh 69.1 56.3 | Foreman Stonebrow
turnin The Public Servant | Dun Morogh 68.7 56.0 | Senator Mehr Stonehallow
turnin Protecting the Herd | Dun Morogh 63.1 49.8 | Rudra Amberstill
accept The Lost Pilot | Dun Morogh 83.9 39.2 | Pilot Hammerfoot
turnin The Lost Pilot | Dun Morogh 79.7 36.2 | A Dwarven Corpse
accept A Pilot's Revenge | Dun Morogh 79.7 36.2 | A Dwarven Corpse
do A Pilot's Revenge | Dun Morogh 78.3 37.8
turnin A Pilot's Revenge | Dun Morogh 83.9 39.2 | Pilot Hammerfoot
turnin Shimmer Stout | Dun Morogh 86.3 48.8 | Mountaineer Barleybrew
accept Stout to Kadrell | Dun Morogh 86.3 48.8 | Mountaineer Barleybrew
do Investigate the Scourge of Ironforge | Elwynn Forest 34.0 55.6
turnin Investigate the Scourge of Ironforge | Dun Morogh 53.0 35.0 | Lieutenant Nevell
turnin Beer Basted Boar Ribs | Dun Morogh 46.8 52.4 | Ragnar Thunderbrew
turnin Supplies to Tannok | Dun Morogh 47.2 52.2 | Tannok Frosthammer
accept Desperate Prayer #5635 | Dun Morogh 47.3 52.2 | Maxan Anvol
accept Muren Stormpike | Dun Morogh 47.4 52.6 | Granis Swiftaxe
accept Returning Home #5630 | Dun Morogh 47.3 52.2 | Maxan Anvol
accept Road to Salvation | Dun Morogh 47.6 52.6 | Hogral Bakkan
accept Speak with Bink | Dun Morogh 47.5 52.1 | Magis Sparkmantle
accept Taming the Beast #6064 | Dun Morogh 45.8 53.0 | Grif Wildheart
turnin Taming the Beast #6064 | Dun Morogh 45.8 53.0 | Grif Wildheart
accept Taming the Beast #6084 | Dun Morogh 45.8 53.0 | Grif Wildheart
turnin Taming the Beast #6084 | Dun Morogh 45.8 53.0 | Grif Wildheart
accept Taming the Beast #6085 | Dun Morogh 45.8 53.0 | Grif Wildheart
turnin Taming the Beast #6085 | Dun Morogh 45.8 53.0 | Grif Wildheart
accept Training the Beast #6086 | Dun Morogh 45.8 53.0 | Grif Wildheart
turnin Hallowed Rune | Dun Morogh 28.6 66.4 | Branstock Khalder
turnin Glyphic Memorandum | Dun Morogh 28.7 66.4 | Marryk Nurribit
turnin Simple Rune | Dun Morogh 28.8 67.2 | Thran Khorman
turnin Simple Memorandum | Dun Morogh 28.8 67.2 | Thran Khorman
turnin Etched Rune | Dun Morogh 29.2 67.4 | Thorgas Grimson
turnin Encrypted Rune | Dun Morogh 28.4 67.5 | Solm Hargrin
turnin Encrypted Memorandum | Dun Morogh 28.4 67.5 | Solm Hargrin
turnin Consecrated Rune | Dun Morogh 28.8 68.3 | Bromos Grummner
turnin A Refugee's Quandary | Dun Morogh 28.6 67.6 | Felix Whindlebolt
turnin Beginnings | Dun Morogh 28.6 66.1 | Alamar Grimm
accept The Hunter's Path #6074 | Dun Morogh 29.2 67.4 | Thorgas Grimson
accept Onin's Report | Dun Morogh 25.2 44.4 | Onin MacHammar
accept Tome of Divinity #2997 | Dun Morogh 47.6 52.1 | Azar Stronghammer
accept The Tome of Divinity #1784 | Dun Morogh 78.3 58.1 | Narm Faulk
do The Tome of Divinity #1784 | Dun Morogh 77.0 60.9
accept To Hulfdan! | Dun Morogh 47.6 52.6 | Hogral Bakkan
accept Search for Incendicite | Dun Morogh 49.6 48.6 | Pilot Stonegear
accept The Test of Righteousness #1654 | Dun Morogh 52.5 36.9 | Jordan Stilwell
turnin The Test of Righteousness #1654 | Dun Morogh 52.5 36.9 | Jordan Stilwell
accept The Test of Righteousness #1806 | Dun Morogh 52.5 36.9 | Jordan Stilwell
do Search for Incendicite | Wetlands 50.0 58.8
accept Gnogaine | Dun Morogh 45.9 49.4 | Ozzie Togglevolt
turnin Gnogaine | Dun Morogh 45.9 49.4 | Ozzie Togglevolt
accept The Only Cure is More Green Glow | Dun Morogh 45.9 49.4 | Ozzie Togglevolt
turnin The Only Cure is More Green Glow | Dun Morogh 45.9 49.4 | Ozzie Togglevolt
turnin The Hunter's Path #6074 | Dun Morogh 45.8 53.0 | Grif Wildheart
accept Hurley Blackbreath | Dun Morogh 46.8 52.4 | Ragnar Thunderbrew
turnin Hurley Blackbreath | Dun Morogh 46.8 52.4 | Ragnar Thunderbrew
accept Goldwell the Elder | Dun Morogh 46.7 51.6 | Elder Goldwell
turnin Goldwell the Elder | Dun Morogh 46.7 51.6 | Elder Goldwell
accept Honoring a Hero #8149 | Dun Morogh 52.6 36.0 | Wagner Hammerstrike
turnin Search for Incendicite | Dun Morogh 49.6 48.6 | Pilot Stonegear
accept Icy Blue Mechanostrider Replacement | Dun Morogh 49.1 48.0 | Milli Featherwhistle
accept White Mechanostrider Replacement | Dun Morogh 49.1 48.0 | Milli Featherwhistle
turnin Icy Blue Mechanostrider Replacement | Dun Morogh 49.1 48.0 | Milli Featherwhistle
turnin White Mechanostrider Replacement | Dun Morogh 49.1 48.0 | Milli Featherwhistle
accept Black Ram Exchange | Dun Morogh 63.5 50.6 | Veron Amberstill
accept Frost Ram Exchange | Dun Morogh 63.5 50.6 | Veron Amberstill
turnin Black Ram Exchange | Dun Morogh 63.5 50.6 | Veron Amberstill
turnin Frost Ram Exchange | Dun Morogh 63.5 50.6 | Veron Amberstill
turnin Honoring a Hero #8149 | Dun Morogh 52.6 36.0 | Wagner Hammerstrike
turnin The Test of Righteousness #1806 | Dun Morogh 52.5 36.9 | Jordan Stilwell
accept New Year Celebrations! #8860 | Dun Morogh 53.2 35.6 | Wonderform Operator
# Turned in outside Dun Morogh: on your way out of the zone.
turnin Winter's Presents #8827 | Ironforge 33.2 65.4 | Greatfather Winter
turnin The Reports | Ironforge 39.6 57.5 | Senator Barin Redstone
turnin Stout to Kadrell | Loch Modan 34.2 47.8 | Mountaineer Kadrell
turnin Desperate Prayer #5635 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin Muren Stormpike | Ironforge 70.8 90.3 | Muren Stormpike
turnin Returning Home #5630 | Darnassus 39.5 81.2 | Priestess Alathea
turnin Road to Salvation | Ironforge 52.0 14.8 | Hulfdan Blackbeard
turnin Speak with Bink | Ironforge 27.2 8.3 | Bink
turnin Training the Beast #6086 | Ironforge 70.9 85.8 | Belia Thundergranite
turnin Onin's Report | Ironforge 52.0 14.8 | Hulfdan Blackbeard
turnin Tome of Divinity #2997 | Ironforge 27.6 12.2 | Tiza Battleforge
turnin The Tome of Divinity #1784 | Ironforge 23.5 8.3 | Muiredon Battleforge
turnin To Hulfdan! | Ironforge 52.0 14.8 | Hulfdan Blackbeard
turnin New Year Celebrations! #8860 | Stormwind City 60.4 75.3 | Innkeeper Allison
]==] },
{ name = "Searing Gorge 46-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Searing Gorge (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Curse These Fat Fingers | Searing Gorge 38.6 27.8 | Hansel Heavyhands
accept Fiery Menace! | Searing Gorge 38.6 27.8 | Hansel Heavyhands
accept Incendosaurs? Whateverosaur is More Like It | Searing Gorge 38.6 27.8 | Hansel Heavyhands
accept What the Flux? | Searing Gorge 38.8 28.5 | Master Smith Burninate
accept JOB OPPORTUNITY: Culling the Competition | Searing Gorge 37.6 26.5 | Wanted/Missing/Lost & Found
accept STOLEN: Smithing Tuyere and Lookout's Spyglass | Searing Gorge 37.6 26.5 | Wanted/Missing/Lost & Found
accept WANTED: Overseer Maltorius | Searing Gorge 37.6 26.5 | Wanted/Missing/Lost & Found
do Incendosaurs? Whateverosaur is More Like It | Searing Gorge 43.4 28.3
do What the Flux? | Searing Gorge 40.4 35.7
do WANTED: Overseer Maltorius | Searing Gorge 40.8 35.9
accept Divine Retribution | Searing Gorge 39.1 39.0 | Kalaran Windblade
do JOB OPPORTUNITY: Culling the Competition | Searing Gorge 41.0 43.8
do Curse These Fat Fingers | Searing Gorge 46.4 38.0
do STOLEN: Smithing Tuyere and Lookout's Spyglass | Searing Gorge 38.2 51.4
do Fiery Menace! | Searing Gorge 40.4 69.0
accept Shadoweaver | Searing Gorge 41.0 75.0 | Nilith Lokrav
accept Suntara Stones #3367 | Searing Gorge 63.9 61.0 | Dorius Stonetender
accept Caught! | Searing Gorge 65.6 62.2 | Wooden Outhouse
do Caught! | Searing Gorge 69.4 32.7
do Shadoweaver | Searing Gorge 59.6 25.3
turnin Suntara Stones #3367 | Searing Gorge 74.4 19.3 | Singed Letter
accept Suntara Stones #3368 | Searing Gorge 74.4 19.3 | Singed Letter
accept Prayer to Elune #3377 | Searing Gorge 29.6 26.3 | Zamael Lunthistle
turnin Prayer to Elune #3377 | Searing Gorge 29.6 26.3 | Zamael Lunthistle
accept Prayer to Elune #3378 | Searing Gorge 29.6 26.3 | Zamael Lunthistle
do Prayer to Elune #3378 | Searing Gorge 19.1 35.8
turnin Divine Retribution | Searing Gorge 39.1 39.0 | Kalaran Windblade
accept The Flawless Flame | Searing Gorge 39.1 39.0 | Kalaran Windblade
accept Release Them | Searing Gorge 41.1 25.6 | Dying Archaeologist
do Release Them | Searing Gorge 29.1 25.9
turnin Release Them | Searing Gorge 41.2 25.4 | Altar of Suntara
accept Rise, Obsidion! | Searing Gorge 41.1 25.6 | Dying Archaeologist
do Rise, Obsidion! | Searing Gorge 41.8 24.3
do The Flawless Flame | Searing Gorge 27.8 64.4
turnin Shadoweaver | Searing Gorge 41.0 75.0 | Nilith Lokrav
accept The Undermarket #3385 | Searing Gorge 41.0 75.0 | Nilith Lokrav
do The Undermarket #3385 | Searing Gorge 34.7 52.0
turnin The Flawless Flame | Searing Gorge 39.1 39.0 | Kalaran Windblade
accept Forging the Shaft | Searing Gorge 39.1 39.0 | Kalaran Windblade
do Forging the Shaft | Searing Gorge 38.2 51.4
turnin Forging the Shaft | Searing Gorge 39.1 39.0 | Kalaran Windblade
accept The Flame's Casing | Searing Gorge 39.1 39.0 | Kalaran Windblade
do The Flame's Casing | Searing Gorge 19.1 35.8
turnin The Flame's Casing | Searing Gorge 39.1 39.0 | Kalaran Windblade
accept The Torch of Retribution #3453 | Searing Gorge 39.1 39.0 | Kalaran Windblade
turnin The Torch of Retribution #3453 | Searing Gorge 39.1 39.0 | Kalaran Windblade
accept The Torch of Retribution #3454 | Searing Gorge 39.1 39.0 | Kalaran Windblade
turnin The Torch of Retribution #3454 | Searing Gorge 39.1 39.1 | Torch of Retribution
accept Squire Maltrake | Searing Gorge 39.1 39.0 | Kalaran Windblade
turnin Squire Maltrake | Searing Gorge 39.2 39.0 | Squire Maltrake
accept Set Them Ablaze! | Searing Gorge 39.2 39.0 | Squire Maltrake
do Set Them Ablaze! | Searing Gorge 35.7 60.7
turnin The Undermarket #3385 | Searing Gorge 41.0 75.0 | Nilith Lokrav
accept The Undermarket #3402 | Searing Gorge 41.0 75.0 | Nilith Lokrav
turnin Caught! | Searing Gorge 65.6 62.2 | Wooden Outhouse
accept Ledger from Tanaris | Searing Gorge 65.6 62.2 | Wooden Outhouse
do Ledger from Tanaris | Searing Gorge 65.5 62.2
turnin Set Them Ablaze! | Searing Gorge 39.2 39.0 | Squire Maltrake
accept Trinkets... | Searing Gorge 38.8 39.0 | Hoard of the Black Dragonflight
turnin Trinkets... | Searing Gorge 38.8 39.0 | Hoard of the Black Dragonflight
accept Elemental Leatherworking #5144 | Searing Gorge 63.6 76.0 | Sarah Tanner
do Elemental Leatherworking #5144 | Feralas 45.4 68.0
turnin Elemental Leatherworking #5144 | Searing Gorge 63.6 76.0 | Sarah Tanner
accept Ironband the Elder | Searing Gorge 21.5 79.0 | Elder Ironband
turnin Ironband the Elder | Searing Gorge 21.5 79.0 | Elder Ironband
turnin What the Flux? | Searing Gorge 38.8 28.5 | Master Smith Burninate
accept Gaining Acceptance | Searing Gorge 38.8 28.5 | Master Smith Burninate
accept Restoring Fiery Flux Supplies via Heavy Leather | Searing Gorge 38.8 28.5 | Master Smith Burninate
accept Restoring Fiery Flux Supplies via Iron | Searing Gorge 38.8 28.5 | Master Smith Burninate
accept Restoring Fiery Flux Supplies via Kingsblood | Searing Gorge 38.8 28.5 | Master Smith Burninate
do Restoring Fiery Flux Supplies via Iron | Searing Gorge 51.2 29.2
do Restoring Fiery Flux Supplies via Heavy Leather | Searing Gorge 49.9 39.0
do Restoring Fiery Flux Supplies via Kingsblood | Searing Gorge 49.9 39.0
turnin Gaining Acceptance | Searing Gorge 38.8 28.5 | Master Smith Burninate
turnin Fiery Menace! | Searing Gorge 38.6 27.8 | Hansel Heavyhands
turnin STOLEN: Smithing Tuyere and Lookout's Spyglass | Searing Gorge 39.0 27.5 | Taskmaster Scrange
turnin Curse These Fat Fingers | Searing Gorge 38.6 27.8 | Hansel Heavyhands
turnin WANTED: Overseer Maltorius | Searing Gorge 37.7 26.6 | Lookout Captain Lolo Longstriker
turnin JOB OPPORTUNITY: Culling the Competition | Searing Gorge 39.0 27.5 | Taskmaster Scrange
turnin Incendosaurs? Whateverosaur is More Like It | Searing Gorge 38.6 27.8 | Hansel Heavyhands
turnin Restoring Fiery Flux Supplies via Iron | Searing Gorge 38.8 28.5 | Master Smith Burninate
turnin Restoring Fiery Flux Supplies via Heavy Leather | Searing Gorge 38.8 28.5 | Master Smith Burninate
turnin Restoring Fiery Flux Supplies via Kingsblood | Searing Gorge 38.8 28.5 | Master Smith Burninate
# Turned in outside Searing Gorge: on your way out of the zone.
turnin Ledger from Tanaris | Tanaris 51.5 28.8 | Krinkle Goodsteel
turnin Suntara Stones #3368 | Ironforge 71.5 15.7 | Curator Thorius
turnin Prayer to Elune #3378 | Darnassus 38.3 81.0 | Astarii Starseeker
turnin The Undermarket #3402 | Tanaris 51.0 27.4 | Vizzklick
turnin Rise, Obsidion! | Ironforge 71.5 15.7 | Curator Thorius
]==] },
{ name = "Searing Gorge 46-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Searing Gorge (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Curse These Fat Fingers | Searing Gorge 38.6 27.8 | Hansel Heavyhands
accept Fiery Menace! | Searing Gorge 38.6 27.8 | Hansel Heavyhands
accept Incendosaurs? Whateverosaur is More Like It | Searing Gorge 38.6 27.8 | Hansel Heavyhands
accept What the Flux? | Searing Gorge 38.8 28.5 | Master Smith Burninate
accept JOB OPPORTUNITY: Culling the Competition | Searing Gorge 37.6 26.5 | Wanted/Missing/Lost & Found
accept STOLEN: Smithing Tuyere and Lookout's Spyglass | Searing Gorge 37.6 26.5 | Wanted/Missing/Lost & Found
accept WANTED: Overseer Maltorius | Searing Gorge 37.6 26.5 | Wanted/Missing/Lost & Found
do Incendosaurs? Whateverosaur is More Like It | Searing Gorge 43.4 28.3
do What the Flux? | Searing Gorge 40.4 35.7
do WANTED: Overseer Maltorius | Searing Gorge 40.8 35.9
accept Divine Retribution | Searing Gorge 39.1 39.0 | Kalaran Windblade
do JOB OPPORTUNITY: Culling the Competition | Searing Gorge 41.0 43.8
do Curse These Fat Fingers | Searing Gorge 46.4 38.0
do STOLEN: Smithing Tuyere and Lookout's Spyglass | Searing Gorge 38.2 51.4
do Fiery Menace! | Searing Gorge 40.4 69.0
accept Shadoweaver | Searing Gorge 41.0 75.0 | Nilith Lokrav
accept Caught! | Searing Gorge 65.6 62.2 | Wooden Outhouse
do Caught! | Searing Gorge 69.4 32.7
do Shadoweaver | Searing Gorge 59.6 25.3
turnin Divine Retribution | Searing Gorge 39.1 39.0 | Kalaran Windblade
accept The Flawless Flame | Searing Gorge 39.1 39.0 | Kalaran Windblade
do The Flawless Flame | Searing Gorge 27.8 64.4
turnin Shadoweaver | Searing Gorge 41.0 75.0 | Nilith Lokrav
accept The Undermarket #3385 | Searing Gorge 41.0 75.0 | Nilith Lokrav
do The Undermarket #3385 | Searing Gorge 34.7 52.0
turnin The Flawless Flame | Searing Gorge 39.1 39.0 | Kalaran Windblade
accept Forging the Shaft | Searing Gorge 39.1 39.0 | Kalaran Windblade
do Forging the Shaft | Searing Gorge 38.2 51.4
turnin Forging the Shaft | Searing Gorge 39.1 39.0 | Kalaran Windblade
accept The Flame's Casing | Searing Gorge 39.1 39.0 | Kalaran Windblade
do The Flame's Casing | Searing Gorge 19.1 35.8
turnin The Flame's Casing | Searing Gorge 39.1 39.0 | Kalaran Windblade
accept The Torch of Retribution #3453 | Searing Gorge 39.1 39.0 | Kalaran Windblade
turnin The Torch of Retribution #3453 | Searing Gorge 39.1 39.0 | Kalaran Windblade
accept The Torch of Retribution #3454 | Searing Gorge 39.1 39.0 | Kalaran Windblade
turnin The Torch of Retribution #3454 | Searing Gorge 39.1 39.1 | Torch of Retribution
accept Squire Maltrake | Searing Gorge 39.1 39.0 | Kalaran Windblade
turnin Squire Maltrake | Searing Gorge 39.2 39.0 | Squire Maltrake
accept Set Them Ablaze! | Searing Gorge 39.2 39.0 | Squire Maltrake
do Set Them Ablaze! | Searing Gorge 35.7 60.7
turnin The Undermarket #3385 | Searing Gorge 41.0 75.0 | Nilith Lokrav
accept The Undermarket #3402 | Searing Gorge 41.0 75.0 | Nilith Lokrav
turnin Caught! | Searing Gorge 65.6 62.2 | Wooden Outhouse
accept Ledger from Tanaris | Searing Gorge 65.6 62.2 | Wooden Outhouse
do Ledger from Tanaris | Searing Gorge 65.5 62.2
turnin Set Them Ablaze! | Searing Gorge 39.2 39.0 | Squire Maltrake
accept Trinkets... | Searing Gorge 38.8 39.0 | Hoard of the Black Dragonflight
turnin Trinkets... | Searing Gorge 38.8 39.0 | Hoard of the Black Dragonflight
turnin What the Flux? | Searing Gorge 38.8 28.5 | Master Smith Burninate
accept Gaining Acceptance | Searing Gorge 38.8 28.5 | Master Smith Burninate
accept Restoring Fiery Flux Supplies via Heavy Leather | Searing Gorge 38.8 28.5 | Master Smith Burninate
accept Restoring Fiery Flux Supplies via Iron | Searing Gorge 38.8 28.5 | Master Smith Burninate
accept Restoring Fiery Flux Supplies via Kingsblood | Searing Gorge 38.8 28.5 | Master Smith Burninate
do Restoring Fiery Flux Supplies via Iron | Searing Gorge 51.2 29.2
do Restoring Fiery Flux Supplies via Heavy Leather | Searing Gorge 49.9 39.0
do Restoring Fiery Flux Supplies via Kingsblood | Searing Gorge 49.9 39.0
turnin Gaining Acceptance | Searing Gorge 38.8 28.5 | Master Smith Burninate
turnin Incendosaurs? Whateverosaur is More Like It | Searing Gorge 38.6 27.8 | Hansel Heavyhands
turnin JOB OPPORTUNITY: Culling the Competition | Searing Gorge 39.0 27.5 | Taskmaster Scrange
turnin Curse These Fat Fingers | Searing Gorge 38.6 27.8 | Hansel Heavyhands
turnin WANTED: Overseer Maltorius | Searing Gorge 37.7 26.6 | Lookout Captain Lolo Longstriker
turnin STOLEN: Smithing Tuyere and Lookout's Spyglass | Searing Gorge 39.0 27.5 | Taskmaster Scrange
turnin Fiery Menace! | Searing Gorge 38.6 27.8 | Hansel Heavyhands
turnin Restoring Fiery Flux Supplies via Iron | Searing Gorge 38.8 28.5 | Master Smith Burninate
turnin Restoring Fiery Flux Supplies via Heavy Leather | Searing Gorge 38.8 28.5 | Master Smith Burninate
turnin Restoring Fiery Flux Supplies via Kingsblood | Searing Gorge 38.8 28.5 | Master Smith Burninate
accept Ironband the Elder | Searing Gorge 21.5 79.0 | Elder Ironband
turnin Ironband the Elder | Searing Gorge 21.5 79.0 | Elder Ironband
# Turned in outside Searing Gorge: on your way out of the zone.
turnin Ledger from Tanaris | Tanaris 51.5 28.8 | Krinkle Goodsteel
turnin The Undermarket #3402 | Tanaris 51.0 27.4 | Vizzklick
]==] },
{ name = "Burning Steppes 52-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Burning Steppes (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Ribbly Screwspigot | Burning Steppes 66.1 22.0 | Yuka Screwspigot
accept Tablet of the Seven | Burning Steppes 65.2 23.9 | Maxwort Uberglint
accept Broodling Essence | Burning Steppes 65.2 24.0 | Tinkee Steamboil
accept Libram of Constitution | Burning Steppes 65.0 23.6 | Mathredis Firestar
accept Libram of Resilience | Burning Steppes 65.0 23.6 | Mathredis Firestar
accept Libram of Rumination | Burning Steppes 65.0 23.6 | Mathredis Firestar
accept Libram of Tenacity | Burning Steppes 65.0 23.6 | Mathredis Firestar
accept Libram of Voracity | Burning Steppes 65.0 23.6 | Mathredis Firestar
accept The Heart of the Mountain | Burning Steppes 65.2 23.9 | Maxwort Uberglint
turnin Broodling Essence | Burning Steppes 65.2 24.0 | Tinkee Steamboil
accept Felnok Steelspring | Burning Steppes 65.2 24.0 | Tinkee Steamboil
accept Dawnstrider the Elder | Burning Steppes 64.5 24.0 | Elder Dawnstrider
do Libram of Resilience | Burning Steppes 74.6 47.2
do Libram of Rumination | Burning Steppes 74.6 47.2
do Libram of Tenacity | Burning Steppes 74.6 47.2
accept Extinguish the Firegut | Burning Steppes 84.6 68.7 | Oralius
accept Dragonkin Menace | Burning Steppes 85.8 69.0 | Helendis Riverhorn
accept The True Masters #4224 | Burning Steppes 84.7 69.0 | Marshal Maxwell
accept FIFTY! YEP! | Burning Steppes 84.6 68.7 | Oralius
accept The Good Stuff | Burning Steppes 84.6 68.7 | Oralius
turnin The True Masters #4224 | Burning Steppes 84.7 69.0 | Marshal Maxwell
accept Overmaster Pyron | Burning Steppes 85.4 70.1 | Jalinda Sprig
accept Marshal Windsor | Burning Steppes 84.7 69.0 | Marshal Maxwell
turnin Overmaster Pyron | Burning Steppes 85.4 70.1 | Jalinda Sprig
accept Incendius! | Burning Steppes 85.4 70.1 | Jalinda Sprig
do Extinguish the Firegut | Burning Steppes 80.2 42.1
do Dragonkin Menace | Burning Steppes 86.9 30.6
accept A Taste of Flame #4022 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
do FIFTY! YEP! | Burning Steppes 49.8 54.0
do Libram of Voracity | Burning Steppes 48.7 57.6
turnin Extinguish the Firegut | Burning Steppes 84.6 68.7 | Oralius
turnin Dragonkin Menace | Burning Steppes 85.8 69.0 | Helendis Riverhorn
accept Gor'tesh the Brute Lord | Burning Steppes 84.6 68.7 | Oralius
accept The True Masters #4183 | Burning Steppes 85.8 69.0 | Helendis Riverhorn
accept Stormwind Rendezvous | Burning Steppes 84.7 69.0 | Marshal Maxwell
do Gor'tesh the Brute Lord | Burning Steppes 39.3 55.3
turnin Gor'tesh the Brute Lord | Burning Steppes 84.6 68.7 | Oralius
accept Ogre Head On A Stick = Party | Burning Steppes 84.6 68.7 | Oralius
do Ogre Head On A Stick = Party | Burning Steppes 81.0 46.8
do Libram of Constitution | Western Plaguelands 39.3 54.9
do A Taste of Flame #4022 | Searing Gorge 38.6 45.1
turnin A Taste of Flame #4022 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
accept A Taste of Flame #4023 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
turnin Ribbly Screwspigot | Burning Steppes 66.1 22.0 | Yuka Screwspigot
accept En-Ay-Es-Tee-Why | Burning Steppes 65.9 21.9 | Kibler
accept Kibler's Exotic Pets | Burning Steppes 65.9 21.9 | Kibler
turnin En-Ay-Es-Tee-Why | Burning Steppes 65.9 21.9 | Kibler
turnin Kibler's Exotic Pets | Burning Steppes 65.9 21.9 | Kibler
turnin The Good Stuff | Burning Steppes 84.6 68.7 | Oralius
accept Put Her Down | Burning Steppes 85.8 69.0 | Helendis Riverhorn
accept General Drakkisath's Demise | Burning Steppes 84.7 69.0 | Marshal Maxwell
accept Maxwell's Mission | Burning Steppes 84.7 69.0 | Marshal Maxwell
turnin Maxwell's Mission | Burning Steppes 84.7 69.0 | Marshal Maxwell
accept Rumblerock the Elder | Burning Steppes 83.1 47.4 | Elder Rumblerock
turnin Rumblerock the Elder | Burning Steppes 83.1 47.4 | Elder Rumblerock
accept Mother's Milk | Burning Steppes 65.0 23.8 | Ragged John
do A Taste of Flame #4023 | Searing Gorge 38.6 45.1
turnin A Taste of Flame #4023 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
accept A Taste of Flame #4024 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
turnin A Taste of Flame #4024 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
turnin Mother's Milk | Burning Steppes 65.0 23.8 | Ragged John
turnin Dawnstrider the Elder | Burning Steppes 64.5 24.0 | Elder Dawnstrider
turnin Libram of Voracity | Burning Steppes 65.0 23.6 | Mathredis Firestar
turnin The Heart of the Mountain | Burning Steppes 65.2 23.9 | Maxwort Uberglint
turnin Tablet of the Seven | Burning Steppes 65.2 23.9 | Maxwort Uberglint
turnin Libram of Resilience | Burning Steppes 65.0 23.6 | Mathredis Firestar
turnin Libram of Rumination | Burning Steppes 65.0 23.6 | Mathredis Firestar
turnin Libram of Tenacity | Burning Steppes 65.0 23.6 | Mathredis Firestar
turnin Libram of Constitution | Burning Steppes 65.0 23.6 | Mathredis Firestar
accept Egg Freezing | Burning Steppes 65.2 24.0 | Tinkee Steamboil
turnin Egg Freezing | Burning Steppes 65.2 24.0 | Tinkee Steamboil
accept Egg Collection | Burning Steppes 65.2 24.0 | Tinkee Steamboil
turnin Egg Collection | Burning Steppes 65.2 24.0 | Tinkee Steamboil
accept Leonid Barthalomew | Burning Steppes 65.2 24.0 | Tinkee Steamboil
turnin General Drakkisath's Demise | Burning Steppes 84.7 69.0 | Marshal Maxwell
turnin Put Her Down | Burning Steppes 85.8 69.0 | Helendis Riverhorn
turnin Incendius! | Burning Steppes 85.4 70.1 | Jalinda Sprig
turnin Marshal Windsor | Burning Steppes 84.7 69.0 ?
turnin FIFTY! YEP! | Burning Steppes 84.6 68.7 | Oralius
turnin Stormwind Rendezvous | Burning Steppes 84.7 69.0 ?
turnin Ogre Head On A Stick = Party | Burning Steppes 84.6 68.7 | Oralius
accept Doomrigger's Clasp | Burning Steppes 84.8 69.1 | Mayara Brightwing
turnin Doomrigger's Clasp | Burning Steppes 84.8 69.1 | Mayara Brightwing
accept Delivery to Ridgewell | Burning Steppes 84.8 69.1 | Mayara Brightwing
accept Lord Banehollow | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
accept Rage of Blood | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
accept Wildeyes | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
accept Arcanite | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
accept Bell of Dethmoora | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
accept Doomsday Candle | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
accept Dreadsteed of Xoroth | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
accept Imp Delivery | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
accept Wheel of the Black March | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
do Doomsday Candle | Burning Steppes 90.5 37.3
turnin Imp Delivery | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
turnin Dreadsteed of Xoroth | Burning Steppes 12.7 31.6 ?
turnin Bell of Dethmoora | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
turnin Arcanite | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
turnin Wildeyes | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
turnin Doomsday Candle | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
do Rage of Blood | Winterspring 61.2 29.8
do Wheel of the Black March | Searing Gorge 62.8 62.3
turnin Rage of Blood | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
turnin Wheel of the Black March | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
# Turned in outside Burning Steppes: on your way out of the zone.
turnin Felnok Steelspring | Winterspring 61.6 38.6 | Felnok Steelspring
turnin The True Masters #4183 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
turnin Lord Banehollow | Felwood 35.9 44.4 | Lord Banehollow
turnin Leonid Barthalomew | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin Delivery to Ridgewell | Stormwind City 76.9 47.8 | Count Remington Ridgewell
]==] },
{ name = "Burning Steppes 52-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Burning Steppes (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Ribbly Screwspigot | Burning Steppes 66.1 22.0 | Yuka Screwspigot
accept Tablet of the Seven | Burning Steppes 65.2 23.9 | Maxwort Uberglint
accept Broodling Essence | Burning Steppes 65.2 24.0 | Tinkee Steamboil
accept Libram of Constitution | Burning Steppes 65.0 23.6 | Mathredis Firestar
accept Libram of Resilience | Burning Steppes 65.0 23.6 | Mathredis Firestar
accept Libram of Rumination | Burning Steppes 65.0 23.6 | Mathredis Firestar
accept Libram of Tenacity | Burning Steppes 65.0 23.6 | Mathredis Firestar
accept Libram of Voracity | Burning Steppes 65.0 23.6 | Mathredis Firestar
accept The Heart of the Mountain | Burning Steppes 65.2 23.9 | Maxwort Uberglint
turnin Broodling Essence | Burning Steppes 65.2 24.0 | Tinkee Steamboil
accept Felnok Steelspring | Burning Steppes 65.2 24.0 | Tinkee Steamboil
accept Dawnstrider the Elder | Burning Steppes 64.5 24.0 | Elder Dawnstrider
do Libram of Resilience | Burning Steppes 74.6 47.2
do Libram of Rumination | Burning Steppes 74.6 47.2
do Libram of Tenacity | Burning Steppes 74.6 47.2
accept A Taste of Flame #4022 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
accept Precarious Predicament | Burning Steppes 40.2 34.2 | Grark Lorkrub
do Libram of Voracity | Burning Steppes 48.7 57.6
do Libram of Constitution | Western Plaguelands 39.3 54.9
do A Taste of Flame #4022 | Searing Gorge 38.6 45.1
turnin A Taste of Flame #4022 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
accept A Taste of Flame #4023 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
do A Taste of Flame #4023 | Searing Gorge 38.6 45.1
turnin A Taste of Flame #4023 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
accept A Taste of Flame #4024 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
turnin A Taste of Flame #4024 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
turnin Ribbly Screwspigot | Burning Steppes 66.1 22.0 | Yuka Screwspigot
accept En-Ay-Es-Tee-Why | Burning Steppes 65.9 21.9 | Kibler
accept Kibler's Exotic Pets | Burning Steppes 65.9 21.9 | Kibler
turnin En-Ay-Es-Tee-Why | Burning Steppes 65.9 21.9 | Kibler
turnin Kibler's Exotic Pets | Burning Steppes 65.9 21.9 | Kibler
accept Mother's Milk | Burning Steppes 65.0 23.8 | Ragged John
accept Rumblerock the Elder | Burning Steppes 83.1 47.4 | Elder Rumblerock
turnin Rumblerock the Elder | Burning Steppes 83.1 47.4 | Elder Rumblerock
turnin Mother's Milk | Burning Steppes 65.0 23.8 | Ragged John
turnin Dawnstrider the Elder | Burning Steppes 64.5 24.0 | Elder Dawnstrider
turnin Libram of Tenacity | Burning Steppes 65.0 23.6 | Mathredis Firestar
turnin Libram of Rumination | Burning Steppes 65.0 23.6 | Mathredis Firestar
turnin Libram of Resilience | Burning Steppes 65.0 23.6 | Mathredis Firestar
turnin Tablet of the Seven | Burning Steppes 65.2 23.9 | Maxwort Uberglint
turnin The Heart of the Mountain | Burning Steppes 65.2 23.9 | Maxwort Uberglint
turnin Libram of Voracity | Burning Steppes 65.0 23.6 | Mathredis Firestar
turnin Libram of Constitution | Burning Steppes 65.0 23.6 | Mathredis Firestar
accept Egg Freezing | Burning Steppes 65.2 24.0 | Tinkee Steamboil
turnin Egg Freezing | Burning Steppes 65.2 24.0 | Tinkee Steamboil
accept Egg Collection | Burning Steppes 65.2 24.0 | Tinkee Steamboil
turnin Egg Collection | Burning Steppes 65.2 24.0 | Tinkee Steamboil
accept Leonid Barthalomew | Burning Steppes 65.2 24.0 | Tinkee Steamboil
accept Lord Banehollow | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
accept Rage of Blood | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
accept Wildeyes | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
accept Arcanite | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
accept Bell of Dethmoora | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
accept Doomsday Candle | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
accept Dreadsteed of Xoroth | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
accept Imp Delivery | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
accept Wheel of the Black March | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
do Doomsday Candle | Burning Steppes 90.5 37.3
turnin Imp Delivery | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
turnin Dreadsteed of Xoroth | Burning Steppes 12.7 31.6 ?
turnin Bell of Dethmoora | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
turnin Arcanite | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
turnin Wildeyes | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
turnin Doomsday Candle | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
do Rage of Blood | Winterspring 61.2 29.8
do Wheel of the Black March | Searing Gorge 62.8 62.3
turnin Rage of Blood | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
turnin Wheel of the Black March | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
# Turned in outside Burning Steppes: on your way out of the zone.
turnin Felnok Steelspring | Winterspring 61.6 38.6 | Felnok Steelspring
turnin Precarious Predicament | Badlands 5.9 47.6 | Lexlort
turnin Lord Banehollow | Felwood 35.9 44.4 | Lord Banehollow
turnin Leonid Barthalomew | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
]==] },
{ name = "Elwynn Forest 1-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Elwynn Forest (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept A Threat Within | Elwynn Forest 48.2 42.9 | Deputy Willem
turnin A Threat Within | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Kobold Camp Cleanup | Elwynn Forest 48.9 41.6 | Marshal McBride
accept The Stolen Tome | Elwynn Forest 49.9 42.6 | Drusilla La Salle
accept Eagan Peltskinner | Elwynn Forest 48.2 42.9 | Deputy Willem
accept Rest and Relaxation | Elwynn Forest 45.6 47.7 | Falkhaan Isenstrider
do The Stolen Tome | Elwynn Forest 56.7 44.0
do Kobold Camp Cleanup | Elwynn Forest 48.9 36.4
turnin Eagan Peltskinner | Elwynn Forest 48.9 40.2 | Eagan Peltskinner
turnin Kobold Camp Cleanup | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Consecrated Letter | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Encrypted Letter #3102 | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Glyphic Letter | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Hallowed Letter | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Simple Letter | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Tainted Letter | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Wolves Across the Border | Elwynn Forest 48.9 40.2 | Eagan Peltskinner
accept Investigate Echo Ridge | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Brotherhood of Thieves | Elwynn Forest 48.2 42.9 | Deputy Willem
do Wolves Across the Border | Elwynn Forest 45.9 40.3
do Investigate Echo Ridge | Elwynn Forest 51.5 38.0
do Brotherhood of Thieves | Elwynn Forest 53.2 45.6
turnin The Stolen Tome | Elwynn Forest 49.9 42.6 | Drusilla La Salle
turnin Consecrated Letter | Elwynn Forest 50.4 42.1 | Brother Sammuel
turnin Simple Letter | Elwynn Forest 50.2 42.3 | Llane Beshere
turnin Tainted Letter | Elwynn Forest 49.9 42.6 | Drusilla La Salle
turnin Investigate Echo Ridge | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Skirmish at Echo Ridge | Elwynn Forest 48.9 41.6 | Marshal McBride
do Skirmish at Echo Ridge | Elwynn Forest 47.8 31.6
turnin Encrypted Letter #3102 | Elwynn Forest 50.3 39.9 | Jorik Kerridan
turnin Glyphic Letter | Elwynn Forest 49.7 39.4 | Khelden Bremen
turnin Hallowed Letter | Elwynn Forest 49.8 39.5 | Priestess Anetta
turnin Wolves Across the Border | Elwynn Forest 48.9 40.2 | Eagan Peltskinner
turnin Brotherhood of Thieves | Elwynn Forest 48.2 42.9 | Deputy Willem
turnin Skirmish at Echo Ridge | Elwynn Forest 48.9 41.6 | Marshal McBride
accept Milly Osworth | Elwynn Forest 48.2 42.9 | Deputy Willem
accept Bounty on Garrick Padfoot | Elwynn Forest 48.2 42.9 | Deputy Willem
accept Report to Goldshire | Elwynn Forest 48.9 41.6 | Marshal McBride
do Bounty on Garrick Padfoot | Elwynn Forest 57.5 48.2
turnin Bounty on Garrick Padfoot | Elwynn Forest 48.2 42.9 | Deputy Willem
turnin Milly Osworth | Elwynn Forest 50.7 39.4 | Milly Osworth
accept Milly's Harvest | Elwynn Forest 50.7 39.4 | Milly Osworth
do Milly's Harvest | Elwynn Forest 53.6 50.4
turnin Rest and Relaxation | Elwynn Forest 43.8 65.8 | Innkeeper Farley
turnin Report to Goldshire | Elwynn Forest 42.1 65.9 | Marshal Dughan
accept Kobold Candles | Elwynn Forest 43.3 65.7 | William Pestle
accept The Fargodeep Mine | Elwynn Forest 42.1 65.9 | Marshal Dughan
turnin The Fargodeep Mine | Elwynn Forest 42.1 65.9 | Marshal Dughan
accept Gold Dust Exchange | Elwynn Forest 42.1 67.3 | Remy "Two Times"
accept The Jasperlode Mine | Elwynn Forest 42.1 65.9 | Marshal Dughan
accept Spawn of Jubjub | Elwynn Forest 43.3 70.3 | Morja
do Kobold Candles | Elwynn Forest 40.4 80.3
do Gold Dust Exchange | Elwynn Forest 40.4 80.3
accept Give Gerard a Drink | Elwynn Forest 43.1 85.5 | Gerard Tiller
turnin The Jasperlode Mine | Elwynn Forest 42.1 65.9 | Marshal Dughan
turnin Gold Dust Exchange | Elwynn Forest 42.1 67.3 | Remy "Two Times"
turnin Kobold Candles | Elwynn Forest 43.3 65.7 | William Pestle
accept Shipment to Stormwind | Elwynn Forest 43.3 65.7 | William Pestle
accept Lost Necklace | Elwynn Forest 34.5 84.2 | "Auntie" Bernice Stonefield
accept Young Lovers | Elwynn Forest 43.2 89.6 | Maybell Maclure
turnin Lost Necklace | Elwynn Forest 43.1 85.7 | Billy Maclure
accept Pie for Billy | Elwynn Forest 43.1 85.7 | Billy Maclure
do Pie for Billy | Elwynn Forest 25.5 82.2
turnin Young Lovers | Elwynn Forest 29.8 86.0 | Tommy Joe Stonefield
accept Speak with Gramma | Elwynn Forest 29.8 86.0 | Tommy Joe Stonefield
turnin Pie for Billy | Elwynn Forest 34.5 84.2 | "Auntie" Bernice Stonefield
turnin Speak with Gramma | Elwynn Forest 34.9 83.9 | Gramma Stonefield
accept Back to Billy | Elwynn Forest 34.5 84.2 | "Auntie" Bernice Stonefield
accept Note to William | Elwynn Forest 34.9 83.9 | Gramma Stonefield
turnin Back to Billy | Elwynn Forest 43.1 85.7 | Billy Maclure
accept Goldtooth | Elwynn Forest 43.1 85.7 | Billy Maclure
do Goldtooth | Elwynn Forest 41.7 78.0
turnin Goldtooth | Elwynn Forest 34.5 84.2 | "Auntie" Bernice Stonefield
accept Princess Must Die! | Elwynn Forest 34.7 84.5 | Ma Stonefield
turnin Note to William | Elwynn Forest 43.3 65.7 | William Pestle
accept Collecting Kelp | Elwynn Forest 43.3 65.7 | William Pestle
accept Westbrook Garrison Needs Help! | Elwynn Forest 42.1 65.9 | Marshal Dughan
do Collecting Kelp | Elwynn Forest 56.7 66.3
do Princess Must Die! | Elwynn Forest 69.7 79.2
accept Red Linen Goods | Elwynn Forest 79.5 68.8 | Sara Timberlain
accept A Bundle of Trouble | Elwynn Forest 81.4 66.1 | Supervisor Raelen
do A Bundle of Trouble | Elwynn Forest 80.2 60.0
turnin A Bundle of Trouble | Elwynn Forest 81.4 66.1 | Supervisor Raelen
turnin Milly's Harvest | Elwynn Forest 50.7 39.4 | Milly Osworth
accept Grape Manifest | Elwynn Forest 50.7 39.4 | Milly Osworth
accept In Favor of the Light #5623 | Elwynn Forest 49.8 39.5 | Priestess Anetta
do Give Gerard a Drink | Elwynn Forest 48.9 36.4
turnin Grape Manifest | Elwynn Forest 49.5 41.6 | Brother Neals
do Red Linen Goods | Elwynn Forest 31.0 57.5
turnin Westbrook Garrison Needs Help! | Elwynn Forest 24.2 74.4 | Deputy Rainer
accept Riverpaw Gnoll Bounty | Elwynn Forest 24.2 74.4 | Deputy Rainer
accept Wanted:  "Hogger" | Elwynn Forest 24.6 74.7 | Wanted Poster
do Riverpaw Gnoll Bounty | Elwynn Forest 26.5 86.6
do Wanted:  "Hogger" | Elwynn Forest 25.0 92.9
turnin Princess Must Die! | Elwynn Forest 34.7 84.5 | Ma Stonefield
turnin Give Gerard a Drink | Elwynn Forest 43.1 85.5 | Gerard Tiller
turnin Wanted:  "Hogger" | Elwynn Forest 42.1 65.9 | Marshal Dughan
accept A Fishy Peril | Elwynn Forest 42.1 67.3 | Remy "Two Times"
accept Manhunt | Elwynn Forest 42.1 65.9 | Marshal Dughan
turnin Collecting Kelp | Elwynn Forest 43.3 65.7 | William Pestle
turnin In Favor of the Light #5623 | Elwynn Forest 43.3 65.7 | Priestess Josetta
turnin A Fishy Peril | Elwynn Forest 42.1 65.9 | Marshal Dughan
accept Garments of the Light #5624 | Elwynn Forest 43.3 65.7 | Priestess Josetta
accept The Escape #114 | Elwynn Forest 43.3 65.7 | William Pestle
accept Further Concerns | Elwynn Forest 42.1 65.9 | Marshal Dughan
do Garments of the Light #5624 | Elwynn Forest 48.2 68.0
turnin Garments of the Light #5624 | Elwynn Forest 43.3 65.7 | Priestess Josetta
turnin Riverpaw Gnoll Bounty | Elwynn Forest 24.2 74.4 | Deputy Rainer
turnin The Escape #114 | Elwynn Forest 43.2 89.6 | Maybell Maclure
do Manhunt | Elwynn Forest 71.1 80.6
turnin Further Concerns | Elwynn Forest 74.0 72.2 | Guard Thomas
accept Bounty on Murlocs | Elwynn Forest 74.0 72.2 | Guard Thomas
accept Find the Lost Guards | Elwynn Forest 74.0 72.2 | Guard Thomas
accept Protect the Frontier | Elwynn Forest 74.0 72.2 | Guard Thomas
do Protect the Frontier | Elwynn Forest 81.1 77.2
turnin Red Linen Goods | Elwynn Forest 79.5 68.8 | Sara Timberlain
do Bounty on Murlocs | Elwynn Forest 79.6 55.2
turnin Find the Lost Guards | Elwynn Forest 72.7 60.3 | A half-eaten body
accept Discover Rolf's Fate | Elwynn Forest 72.7 60.3 | A half-eaten body
turnin Discover Rolf's Fate | Elwynn Forest 79.8 55.5 | Rolf's corpse
accept Report to Thomas | Elwynn Forest 79.8 55.5 | Rolf's corpse
turnin Protect the Frontier | Elwynn Forest 74.0 72.2 | Guard Thomas
turnin Bounty on Murlocs | Elwynn Forest 74.0 72.2 | Guard Thomas
turnin Report to Thomas | Elwynn Forest 74.0 72.2 | Guard Thomas
accept Deliver Thomas' Report | Elwynn Forest 74.0 72.2 | Guard Thomas
turnin Manhunt | Elwynn Forest 42.1 65.9 | Marshal Dughan
turnin Deliver Thomas' Report | Elwynn Forest 42.1 65.9 | Marshal Dughan
accept A Warrior's Training | Elwynn Forest 41.1 65.8 | Lyria Du Lac
accept Cloth and Leather Armor | Elwynn Forest 42.1 65.9 | Marshal Dughan
accept Desperate Prayer #5637 | Elwynn Forest 43.3 65.7 | Priestess Josetta
accept Returning Home #5628 | Elwynn Forest 43.3 65.7 | Priestess Josetta
accept Speak with Jennea | Elwynn Forest 43.2 66.2 | Zaldimar Wefhellt
accept Elmore's Task | Elwynn Forest 41.7 65.5 | Smith Argus
accept Gakin's Summons #1685 | Elwynn Forest 44.5 66.3 | Remen Marcot
accept Seek out SI: 7 | Elwynn Forest 43.9 65.9 | Keryn Sylvius
accept Dead-tooth Jack | Elwynn Forest 84.6 69.4 | Marshal Haggard
do Dead-tooth Jack | Elwynn Forest 89.3 78.9
turnin Dead-tooth Jack | Elwynn Forest 84.6 69.4 | Marshal Haggard
turnin Cloth and Leather Armor | Elwynn Forest 79.5 68.8 | Sara Timberlain
do Spawn of Jubjub | Duskwood 79.0 44.4
turnin Spawn of Jubjub | Elwynn Forest 43.3 70.3 | Morja
accept Tome of Divinity #2998 | Elwynn Forest 41.1 66.0 | Brother Wilhelm
accept The Tome of Divinity #1787 | Elwynn Forest 72.6 51.4 | Henze Faulk
do The Tome of Divinity #1787 | Elwynn Forest 72.6 46.4
accept Return to Verner | Elwynn Forest 41.7 65.5 | Smith Argus
accept SI:7 | Elwynn Forest 43.9 65.9 | Keryn Sylvius
accept A Watchful Eye | Elwynn Forest 65.2 69.7 | Theocritus
accept Ink Supplies | Elwynn Forest 49.6 40.4 | Brother Paxton
accept Return to Kristoff | Elwynn Forest 49.6 40.4 | Brother Paxton
accept The Legend of Stalvan #70 | Elwynn Forest 43.8 65.8 | Innkeeper Farley
do The Legend of Stalvan #70 | Elwynn Forest 44.3 65.8
accept The Legend of Stalvan #75 | Elwynn Forest 84.6 69.4 | Marshal Haggard
do The Legend of Stalvan #75 | Elwynn Forest 85.7 69.5
turnin The Legend of Stalvan #75 | Elwynn Forest 84.6 69.4 | Marshal Haggard
accept The Legend of Stalvan #78 | Elwynn Forest 84.6 69.4 | Marshal Haggard
accept Armor Kits | Elwynn Forest 43.6 70.8 | Chronos
accept Carnival Boots | Elwynn Forest 43.6 70.8 | Chronos
accept Carnival Jerkins | Elwynn Forest 43.6 70.8 | Chronos
accept Crocolisk Boy and the Bearded Murloc | Elwynn Forest 43.6 70.8 | Chronos
accept More Armor Kits | Elwynn Forest 43.6 70.8 | Chronos
accept The World's Largest Gnome! | Elwynn Forest 43.6 70.8 | Chronos
accept Big Black Mace | Elwynn Forest 40.5 69.9 | Kerri Hicks
accept Coarse Weightstone | Elwynn Forest 40.5 69.9 | Kerri Hicks
accept Copper Modulator | Elwynn Forest 41.7 70.7 | Rinling
accept Green Fireworks | Elwynn Forest 41.7 70.7 | Rinling
accept Green Iron Bracers | Elwynn Forest 40.5 69.9 | Kerri Hicks
accept Heavy Grinding Stone | Elwynn Forest 40.5 69.9 | Kerri Hicks
accept Mechanical Repair Kits | Elwynn Forest 41.7 70.7 | Rinling
accept More Dense Grinding Stones | Elwynn Forest 40.5 69.9 | Kerri Hicks
accept More Thorium Widgets | Elwynn Forest 41.7 70.7 | Rinling
accept Rituals of Strength | Elwynn Forest 40.5 69.9 | Kerri Hicks
accept Thorium Widget | Elwynn Forest 41.7 70.7 | Rinling
accept Whirring Bronze Gizmo | Elwynn Forest 41.7 70.7 | Rinling
turnin Big Black Mace | Elwynn Forest 40.5 69.9 | Kerri Hicks
turnin Coarse Weightstone | Elwynn Forest 40.5 69.9 | Kerri Hicks
turnin Green Fireworks | Elwynn Forest 41.7 70.7 | Rinling
turnin Green Iron Bracers | Elwynn Forest 40.5 69.9 | Kerri Hicks
turnin Heavy Grinding Stone | Elwynn Forest 40.5 69.9 | Kerri Hicks
turnin Mechanical Repair Kits | Elwynn Forest 41.7 70.7 | Rinling
turnin More Dense Grinding Stones | Elwynn Forest 40.5 69.9 | Kerri Hicks
turnin More Thorium Widgets | Elwynn Forest 41.7 70.7 | Rinling
turnin Rituals of Strength | Elwynn Forest 40.5 69.9 | Kerri Hicks
turnin Thorium Widget | Elwynn Forest 41.7 70.7 | Rinling
accept 10 Tickets - Last Month's Mutton | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept 12 Tickets - Lesser Darkmoon Prize | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept 1200 Tickets - Amulet of the Darkmoon | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept 1200 Tickets - Orb of the Darkmoon | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept 40 Tickets - Greater Darkmoon Prize | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept 5 Tickets - Darkmoon Flower | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept 5 Tickets - Minor Darkmoon Prize | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept 50 Tickets - Darkmoon Storage Box | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept 50 Tickets - Last Year's Mutton | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept Evil Bat Eyes | Elwynn Forest 40.2 69.5 | Yebb Neblegear
turnin 10 Tickets - Last Month's Mutton | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin 12 Tickets - Lesser Darkmoon Prize | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin 1200 Tickets - Amulet of the Darkmoon | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin 1200 Tickets - Orb of the Darkmoon | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin 40 Tickets - Greater Darkmoon Prize | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin 5 Tickets - Darkmoon Flower | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin 5 Tickets - Minor Darkmoon Prize | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin 50 Tickets - Darkmoon Storage Box | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin 50 Tickets - Last Year's Mutton | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept Glowing Scorpid Blood | Elwynn Forest 40.2 69.5 | Yebb Neblegear
accept More Bat Eyes | Elwynn Forest 40.2 69.5 | Yebb Neblegear
accept More Glowing Scorpid Blood | Elwynn Forest 40.2 69.5 | Yebb Neblegear
accept Small Furry Paws | Elwynn Forest 40.2 69.5 | Yebb Neblegear
accept Soft Bushy Tails | Elwynn Forest 40.2 69.5 | Yebb Neblegear
accept Torn Bear Pelts | Elwynn Forest 40.2 69.5 | Yebb Neblegear
accept Vibrant Plumes | Elwynn Forest 40.2 69.5 | Yebb Neblegear
accept Stormbrow the Elder | Elwynn Forest 40.1 62.7 | Elder Stormbrow
turnin Stormbrow the Elder | Elwynn Forest 40.1 62.7 | Elder Stormbrow
turnin Carnival Boots | Elwynn Forest 43.6 70.8 | Chronos
turnin Carnival Jerkins | Elwynn Forest 43.6 70.8 | Chronos
turnin Crocolisk Boy and the Bearded Murloc | Elwynn Forest 43.6 70.8 | Chronos
turnin The World's Largest Gnome! | Elwynn Forest 43.6 70.8 | Chronos
do Armor Kits | Tanaris 34.3 66.1
do More Armor Kits | Tanaris 34.3 66.1
do Copper Modulator | Westfall 49.0 33.8
do Whirring Bronze Gizmo | Western Plaguelands 42.5 16.1
do Evil Bat Eyes | Eastern Plaguelands 11.8 64.2
do More Bat Eyes | Eastern Plaguelands 11.8 64.2
do Glowing Scorpid Blood | Blasted Lands 52.8 38.1
do More Glowing Scorpid Blood | Blasted Lands 52.8 38.1
do Small Furry Paws | Darkshore 44.6 24.8
do Soft Bushy Tails | Badlands 49.8 46.2
do Torn Bear Pelts | Alterac Mountains 51.8 69.1
do Vibrant Plumes | The Hinterlands 33.9 63.2
turnin Armor Kits | Elwynn Forest 43.6 70.8 | Chronos
turnin More Armor Kits | Elwynn Forest 43.6 70.8 | Chronos
turnin Copper Modulator | Elwynn Forest 41.7 70.7 | Rinling
turnin Whirring Bronze Gizmo | Elwynn Forest 41.7 70.7 | Rinling
turnin Evil Bat Eyes | Elwynn Forest 40.2 69.5 | Yebb Neblegear
turnin More Bat Eyes | Elwynn Forest 40.2 69.5 | Yebb Neblegear
turnin Glowing Scorpid Blood | Elwynn Forest 40.2 69.5 | Yebb Neblegear
turnin More Glowing Scorpid Blood | Elwynn Forest 40.2 69.5 | Yebb Neblegear
turnin Small Furry Paws | Elwynn Forest 40.2 69.5 | Yebb Neblegear
turnin Soft Bushy Tails | Elwynn Forest 40.2 69.5 | Yebb Neblegear
turnin Torn Bear Pelts | Elwynn Forest 40.2 69.5 | Yebb Neblegear
turnin Vibrant Plumes | Elwynn Forest 40.2 69.5 | Yebb Neblegear
accept Palomino Exchange | Elwynn Forest 84.2 65.5 | Katie Hunter
accept White Stallion Exchange | Elwynn Forest 84.2 65.5 | Katie Hunter
turnin Palomino Exchange | Elwynn Forest 84.2 65.5 | Katie Hunter
turnin White Stallion Exchange | Elwynn Forest 84.2 65.5 | Katie Hunter
# Turned in outside Elwynn Forest: on your way out of the zone.
turnin Shipment to Stormwind | Stormwind City 63.2 74.4 | Morgan Pestle
turnin A Warrior's Training | Stormwind City 77.1 53.3 | Harry Burlguard
turnin Desperate Prayer #5637 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin Returning Home #5628 | Darnassus 39.5 81.2 | Priestess Alathea
turnin Speak with Jennea | Stormwind City 49.6 85.8 | Jennea Cannon
turnin Gakin's Summons #1685 | Stormwind City 39.2 85.2 | Gakin the Darkbinder
turnin Seek out SI: 7 | Stormwind City 78.3 70.7 | Master Mathias Shaw
turnin Tome of Divinity #2998 | Stormwind City 50.5 47.5 | Duthorian Rall
turnin The Tome of Divinity #1787 | Stormwind City 49.5 45.0 | Gazin Tenorm
turnin Elmore's Task | Stormwind City 59.7 33.8 | Grimand Elmore
turnin SI:7 | Stormwind City 78.3 71.1 | Renzik "The Shiv"
turnin Return to Verner | Redridge Mountains 25.9 47.3 | Verner Osgood
turnin A Watchful Eye | Redridge Mountains 79.4 46.8 | Old Lion Statue
turnin Ink Supplies | Redridge Mountains 27.0 48.6 | Foreman Oslow
turnin Return to Kristoff | Stormwind City 55.0 54.2 | Brother Kristoff
turnin The Legend of Stalvan #70 | Stormwind City 42.5 72.4 | Caretaker Folsom
turnin The Legend of Stalvan #78 | Duskwood 73.8 44.5 | Tavernkeep Smitts
]==] },
{ name = "Elwynn Forest 60-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Elwynn Forest (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept 10 Tickets - Last Month's Mutton | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept 12 Tickets - Lesser Darkmoon Prize | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept 1200 Tickets - Amulet of the Darkmoon | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept 1200 Tickets - Orb of the Darkmoon | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept 40 Tickets - Greater Darkmoon Prize | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept 5 Tickets - Darkmoon Flower | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept 5 Tickets - Minor Darkmoon Prize | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept 50 Tickets - Darkmoon Storage Box | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept 50 Tickets - Last Year's Mutton | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
accept Big Black Mace | Elwynn Forest 40.5 69.9 | Kerri Hicks
accept Coarse Weightstone | Elwynn Forest 40.5 69.9 | Kerri Hicks
accept Copper Modulator | Elwynn Forest 41.7 70.7 | Rinling
accept Evil Bat Eyes | Elwynn Forest 40.2 69.5 | Yebb Neblegear
accept Glowing Scorpid Blood | Elwynn Forest 40.2 69.5 | Yebb Neblegear
accept Green Fireworks | Elwynn Forest 41.7 70.7 | Rinling
accept Green Iron Bracers | Elwynn Forest 40.5 69.9 | Kerri Hicks
accept Heavy Grinding Stone | Elwynn Forest 40.5 69.9 | Kerri Hicks
accept Mechanical Repair Kits | Elwynn Forest 41.7 70.7 | Rinling
turnin 10 Tickets - Last Month's Mutton | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin 12 Tickets - Lesser Darkmoon Prize | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin 1200 Tickets - Amulet of the Darkmoon | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin 1200 Tickets - Orb of the Darkmoon | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin 40 Tickets - Greater Darkmoon Prize | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin 5 Tickets - Darkmoon Flower | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin 5 Tickets - Minor Darkmoon Prize | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin 50 Tickets - Darkmoon Storage Box | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin 50 Tickets - Last Year's Mutton | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin Big Black Mace | Elwynn Forest 40.5 69.9 | Kerri Hicks
turnin Coarse Weightstone | Elwynn Forest 40.5 69.9 | Kerri Hicks
turnin Green Iron Bracers | Elwynn Forest 40.5 69.9 | Kerri Hicks
turnin Heavy Grinding Stone | Elwynn Forest 40.5 69.9 | Kerri Hicks
turnin Mechanical Repair Kits | Elwynn Forest 41.7 70.7 | Rinling
accept More Bat Eyes | Elwynn Forest 40.2 69.5 | Yebb Neblegear
accept More Dense Grinding Stones | Elwynn Forest 40.5 69.9 | Kerri Hicks
accept More Glowing Scorpid Blood | Elwynn Forest 40.2 69.5 | Yebb Neblegear
accept More Thorium Widgets | Elwynn Forest 41.7 70.7 | Rinling
accept Rituals of Strength | Elwynn Forest 40.5 69.9 | Kerri Hicks
accept Small Furry Paws | Elwynn Forest 40.2 69.5 | Yebb Neblegear
accept Soft Bushy Tails | Elwynn Forest 40.2 69.5 | Yebb Neblegear
accept Thorium Widget | Elwynn Forest 41.7 70.7 | Rinling
accept Torn Bear Pelts | Elwynn Forest 40.2 69.5 | Yebb Neblegear
accept Vibrant Plumes | Elwynn Forest 40.2 69.5 | Yebb Neblegear
accept Whirring Bronze Gizmo | Elwynn Forest 41.7 70.7 | Rinling
accept Spawn of Jubjub | Elwynn Forest 43.3 70.3 | Morja
accept Armor Kits | Elwynn Forest 43.6 70.8 | Chronos
accept Carnival Boots | Elwynn Forest 43.6 70.8 | Chronos
accept Carnival Jerkins | Elwynn Forest 43.6 70.8 | Chronos
turnin Carnival Boots | Elwynn Forest 43.6 70.8 | Chronos
turnin Carnival Jerkins | Elwynn Forest 43.6 70.8 | Chronos
accept Crocolisk Boy and the Bearded Murloc | Elwynn Forest 43.6 70.8 | Chronos
accept More Armor Kits | Elwynn Forest 43.6 70.8 | Chronos
turnin Crocolisk Boy and the Bearded Murloc | Elwynn Forest 43.6 70.8 | Chronos
accept The World's Largest Gnome! | Elwynn Forest 43.6 70.8 | Chronos
turnin More Dense Grinding Stones | Elwynn Forest 40.5 69.9 | Kerri Hicks
turnin Rituals of Strength | Elwynn Forest 40.5 69.9 | Kerri Hicks
accept Stormbrow the Elder | Elwynn Forest 40.1 62.7 | Elder Stormbrow
turnin Stormbrow the Elder | Elwynn Forest 40.1 62.7 | Elder Stormbrow
do Copper Modulator | Westfall 49.0 33.8
do Evil Bat Eyes | Eastern Plaguelands 11.8 64.2
do More Bat Eyes | Eastern Plaguelands 11.8 64.2
do Glowing Scorpid Blood | Blasted Lands 52.8 38.1
do More Glowing Scorpid Blood | Blasted Lands 52.8 38.1
do Small Furry Paws | Darkshore 44.6 24.8
do Soft Bushy Tails | Badlands 49.8 46.2
do Torn Bear Pelts | Alterac Mountains 51.8 69.1
do Vibrant Plumes | The Hinterlands 33.9 63.2
do Whirring Bronze Gizmo | Western Plaguelands 42.5 16.1
do Spawn of Jubjub | Duskwood 79.0 44.4
do Armor Kits | Tanaris 34.3 66.1
do More Armor Kits | Tanaris 34.3 66.1
turnin Thorium Widget | Elwynn Forest 41.7 70.7 | Rinling
turnin More Thorium Widgets | Elwynn Forest 41.7 70.7 | Rinling
turnin Green Fireworks | Elwynn Forest 41.7 70.7 | Rinling
turnin Copper Modulator | Elwynn Forest 41.7 70.7 | Rinling
turnin Whirring Bronze Gizmo | Elwynn Forest 41.7 70.7 | Rinling
turnin The World's Largest Gnome! | Elwynn Forest 43.6 70.8 | Chronos
turnin Spawn of Jubjub | Elwynn Forest 43.3 70.3 | Morja
turnin Armor Kits | Elwynn Forest 43.6 70.8 | Chronos
turnin More Armor Kits | Elwynn Forest 43.6 70.8 | Chronos
turnin Evil Bat Eyes | Elwynn Forest 40.2 69.5 | Yebb Neblegear
turnin More Bat Eyes | Elwynn Forest 40.2 69.5 | Yebb Neblegear
turnin Glowing Scorpid Blood | Elwynn Forest 40.2 69.5 | Yebb Neblegear
turnin More Glowing Scorpid Blood | Elwynn Forest 40.2 69.5 | Yebb Neblegear
turnin Small Furry Paws | Elwynn Forest 40.2 69.5 | Yebb Neblegear
turnin Soft Bushy Tails | Elwynn Forest 40.2 69.5 | Yebb Neblegear
turnin Torn Bear Pelts | Elwynn Forest 40.2 69.5 | Yebb Neblegear
turnin Vibrant Plumes | Elwynn Forest 40.2 69.5 | Yebb Neblegear
]==] },
{ name = "Duskwood 20-35 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Duskwood (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Night Watch #56 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
accept Messenger to Darkshire #146 | Duskwood 71.9 46.4 | Lord Ello Ebonlocke
accept Raven Hill | Duskwood 75.3 48.8 | Elaine Carevin
accept Deliveries to Sven | Duskwood 75.3 48.8 | Elaine Carevin
accept The Hermit | Duskwood 75.3 48.8 | Elaine Carevin
do The Night Watch #56 | Duskwood 79.0 69.7
turnin The Night Watch #56 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
accept The Night Watch #57 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
accept Eight-Legged Menaces | Duskwood 45.1 67.0 | Watcher Dodds
do The Night Watch #57 | Duskwood 21.8 47.4
turnin Raven Hill | Duskwood 18.4 56.4 | Jitters
accept Jitters' Growling Gut | Duskwood 18.4 56.4 | Jitters
accept Wolves at Our Heels | Duskwood 7.7 33.2 | Lars
accept Sven's Revenge | Duskwood 7.8 34.1 | Sven Yorgen
turnin The Hermit | Duskwood 28.1 31.5 | Abercrombie
accept Supplies from Darkshire | Duskwood 28.1 31.5 | Abercrombie
do Eight-Legged Menaces | Duskwood 46.5 16.7
turnin Jitters' Growling Gut | Duskwood 73.8 43.5 | Chef Grual
accept Dusky Crab Cakes | Duskwood 73.8 43.5 | Chef Grual
accept Seasoned Wolf Kabobs | Duskwood 73.8 43.5 | Chef Grual
turnin Supplies from Darkshire | Duskwood 75.8 45.3 | Madame Eva
accept Ghost Hair Thread | Duskwood 75.8 45.3 | Madame Eva
accept The Totem of Infliction | Duskwood 75.8 45.3 | Madame Eva
accept Look To The Stars #174 | Duskwood 79.8 48.0 | Viktori Prism'Antras
turnin Ghost Hair Thread | Duskwood 82.0 59.1 | Blind Mary
accept Return the Comb | Duskwood 82.0 59.1 | Blind Mary
turnin Return the Comb | Duskwood 75.8 45.3 | Madame Eva
accept Deliver the Thread | Duskwood 75.8 45.3 | Madame Eva
turnin Eight-Legged Menaces | Duskwood 45.1 67.0 | Watcher Dodds
turnin Sven's Revenge | Duskwood 49.8 77.7 | Mound of loose dirt
accept Sven's Camp | Duskwood 49.8 77.7 | Mound of loose dirt
do Dusky Crab Cakes | Duskwood 13.9 64.8
do Wolves at Our Heels | Duskwood 12.6 66.8
do The Totem of Infliction | Duskwood 24.5 30.4
do Seasoned Wolf Kabobs | Duskwood 30.5 25.6
turnin Deliver the Thread | Duskwood 28.1 31.5 | Abercrombie
accept Zombie Juice | Duskwood 28.1 31.5 | Abercrombie
turnin Sven's Camp | Duskwood 7.8 34.1 | Sven Yorgen
accept The Shadowy Figure | Duskwood 7.8 34.1 | Sven Yorgen
turnin Dusky Crab Cakes | Duskwood 73.8 43.5 | Chef Grual
turnin Zombie Juice | Duskwood 73.8 44.5 | Tavernkeep Smitts
accept Return to Jitters | Duskwood 73.8 43.5 | Chef Grual
accept Gather Rot Blossoms | Duskwood 73.8 44.5 | Tavernkeep Smitts
accept The Legend of Stalvan #79 | Duskwood 73.8 44.5 | Tavernkeep Smitts
accept Crime and Punishment | Duskwood 71.9 47.8 | Councilman Millstipe
turnin The Legend of Stalvan #79 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
accept The Legend of Stalvan #69 | Duskwood 72.5 46.9 | Clerk Daltry
turnin The Shadowy Figure | Duskwood 75.8 45.3 | Madame Eva
accept The Shadowy Search Continues | Duskwood 75.8 45.3 | Madame Eva
turnin The Shadowy Search Continues | Duskwood 72.5 46.9 | Clerk Daltry
accept Inquire at the Inn | Duskwood 72.5 46.9 | Clerk Daltry
turnin Inquire at the Inn | Duskwood 73.8 44.5 | Tavernkeep Smitts
accept Finding the Shadowy Figure | Duskwood 73.8 44.5 | Tavernkeep Smitts
do Gather Rot Blossoms | Duskwood 16.2 42.8
turnin Return to Jitters | Duskwood 18.4 56.4 | Jitters
turnin Finding the Shadowy Figure | Duskwood 18.4 56.4 | Jitters
accept Return to Sven | Duskwood 18.4 56.4 | Jitters
turnin Return to Sven | Duskwood 7.8 34.1 | Sven Yorgen
accept Proving Your Worth | Duskwood 7.8 34.1 | Sven Yorgen
do Proving Your Worth | Duskwood 13.7 33.4
turnin Proving Your Worth | Duskwood 7.8 34.1 | Sven Yorgen
accept Seeking Wisdom | Duskwood 7.8 34.1 | Sven Yorgen
accept Morbent Fel | Duskwood 7.8 34.1 | Sven Yorgen
accept Worgen in the Woods #173 | Duskwood 75.8 47.6 | Calor
turnin Gather Rot Blossoms | Duskwood 73.8 44.5 | Tavernkeep Smitts
accept Juice Delivery | Duskwood 73.8 44.5 | Tavernkeep Smitts
do Worgen in the Woods #173 | Duskwood 65.5 69.1
turnin Worgen in the Woods #173 | Duskwood 75.8 47.6 | Calor
accept Worgen in the Woods #221 | Duskwood 75.8 47.6 | Calor
do Worgen in the Woods #221 | Duskwood 65.4 67.8
turnin Worgen in the Woods #221 | Duskwood 75.8 47.6 | Calor
accept Worgen in the Woods #222 | Duskwood 75.8 47.6 | Calor
do Worgen in the Woods #222 | Duskwood 62.6 79.8
turnin Worgen in the Woods #222 | Duskwood 75.8 47.6 | Calor
accept Worgen in the Woods #223 | Duskwood 75.8 47.6 | Calor
turnin Juice Delivery | Duskwood 28.1 31.5 | Abercrombie
accept Ghoulish Effigy | Duskwood 28.1 31.5 | Abercrombie
do Ghoulish Effigy | Duskwood 25.7 34.4
turnin Ghoulish Effigy | Duskwood 28.1 31.5 | Abercrombie
accept Ogre Thieves | Duskwood 28.1 31.5 | Abercrombie
do Ogre Thieves | Duskwood 33.4 76.4
turnin Ogre Thieves | Duskwood 28.1 31.5 | Abercrombie
accept Note to the Mayor | Duskwood 28.1 31.5 | Abercrombie
accept Digging Through the Dirt | Duskwood 28.9 30.8 | Eliza's Grave Dirt
turnin Note to the Mayor | Duskwood 71.9 46.4 | Lord Ello Ebonlocke
turnin The Night Watch #57 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
accept The Carevin Family | Duskwood 72.5 46.9 | Clerk Daltry
accept Translate Abercrombie's Note | Duskwood 71.9 46.4 | Lord Ello Ebonlocke
turnin Translate Abercrombie's Note | Duskwood 72.6 47.6 | Sirra Von'Indi
accept The Night Watch #58 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
accept Wait for Sirra to Finish | Duskwood 72.6 47.6 | Sirra Von'Indi
turnin Wait for Sirra to Finish | Duskwood 72.6 47.6 | Sirra Von'Indi
accept Translation to Ello | Duskwood 72.6 47.6 | Sirra Von'Indi
turnin Translation to Ello | Duskwood 71.9 46.4 | Lord Ello Ebonlocke
accept Bride of the Embalmer | Duskwood 71.9 46.4 | Lord Ello Ebonlocke
turnin The Carevin Family | Duskwood 75.3 49.0 | Jonathan Carevin
accept The Scythe of Elune | Duskwood 75.3 49.0 | Jonathan Carevin
do The Scythe of Elune | Duskwood 73.5 79.1
turnin Worgen in the Woods #223 | Duskwood 75.3 49.0 | Jonathan Carevin
turnin The Scythe of Elune | Duskwood 75.3 49.0 | Jonathan Carevin
accept Answered Questions | Duskwood 75.3 49.0 | Jonathan Carevin
do The Night Watch #58 | Duskwood 22.9 28.2
do Look To The Stars #174 | The Barrens 48.4 86.0
turnin Look To The Stars #174 | Duskwood 79.8 48.0 | Viktori Prism'Antras
accept Look To The Stars #175 | Duskwood 79.8 48.0 | Viktori Prism'Antras
turnin Look To The Stars #175 | Duskwood 82.0 59.1 | Blind Mary
accept Look To The Stars #177 | Duskwood 82.0 59.1 | Blind Mary
do Look To The Stars #177 | Duskwood 80.9 72.0
turnin Look To The Stars #177 | Duskwood 79.8 48.0 | Viktori Prism'Antras
accept Look To The Stars #181 | Duskwood 79.8 48.0 | Viktori Prism'Antras
do Look To The Stars #181 | Duskwood 36.8 83.9
turnin Look To The Stars #181 | Duskwood 79.8 48.0 | Viktori Prism'Antras
accept The Legend of Stalvan #66 | Duskwood 75.8 45.3 | Madame Eva
accept The Missing Diplomat #1244 | Duskwood 74.8 44.2 | Watcher Backus
turnin The Legend of Stalvan #66 | Duskwood 72.5 46.9 | Clerk Daltry
accept The Legend of Stalvan #67 | Duskwood 72.5 46.9 | Clerk Daltry
do The Missing Diplomat #1244 | Duskwood 23.9 72.1
do Morbent Fel | Duskwood 16.9 33.4
turnin Wolves at Our Heels | Duskwood 7.7 33.2 | Lars
turnin Deliveries to Sven | Duskwood 7.8 34.1 | Sven Yorgen
turnin Morbent Fel | Duskwood 7.8 34.1 | Sven Yorgen
turnin Seasoned Wolf Kabobs | Duskwood 73.8 43.5 | Chef Grual
turnin The Missing Diplomat #1244 | Duskwood 74.8 44.2 | Watcher Backus
accept The Missing Diplomat #1245 | Duskwood 74.8 44.2 | Watcher Backus
accept The Legend of Stalvan #80 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
turnin The Legend of Stalvan #80 | Duskwood 72.5 46.9 | Clerk Daltry
accept The Legend of Stalvan #97 | Duskwood 72.5 46.9 | Clerk Daltry
turnin The Legend of Stalvan #97 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
accept The Legend of Stalvan #98 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
do The Legend of Stalvan #98 | Duskwood 77.4 36.2
turnin Digging Through the Dirt | Duskwood 28.9 30.8 | Eliza's Grave Dirt
accept The Weathered Grave | Duskwood 17.7 29.1 | A Weathered Grave
turnin Bride of the Embalmer | Duskwood 71.9 46.4 | Lord Ello Ebonlocke
turnin Crime and Punishment | Duskwood 71.9 47.8 | Councilman Millstipe
turnin The Weathered Grave | Duskwood 72.6 47.6 | Sirra Von'Indi
accept Morgan Ladimore | Duskwood 72.6 47.6 | Sirra Von'Indi
turnin Morgan Ladimore | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
accept Mor'Ladim | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
do Mor'Ladim | Duskwood 16.7 37.4
turnin The Night Watch #58 | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
turnin Mor'Ladim | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
accept The Daughter Who Lived | Duskwood 73.5 46.8 | Commander Althea Ebonlocke
turnin The Daughter Who Lived | Duskwood 74.0 47.8 | Watcher Ladimore
accept A Daughter's Love | Duskwood 74.0 47.8 | Watcher Ladimore
turnin A Daughter's Love | Duskwood 17.7 29.1 | A Weathered Grave
turnin The Legend of Stalvan #98 | Duskwood 75.8 45.3 | Madame Eva
turnin The Totem of Infliction | Duskwood 75.8 45.3 | Madame Eva
accept Supplies for Nethergarde | Duskwood 75.8 46.2 | Watchmaster Sorigal
# Turned in outside Duskwood: on your way out of the zone.
turnin Messenger to Darkshire #146 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
turnin The Legend of Stalvan #69 | Elwynn Forest 43.8 65.8 | Innkeeper Farley
turnin The Legend of Stalvan #67 | Westfall 41.5 66.7 | Old Footlocker
turnin Seeking Wisdom | Stormwind City 49.9 46.0 | Bishop Farthing
turnin Answered Questions | Darnassus 61.8 39.2 | Thyn'tel Bladeweaver
turnin The Missing Diplomat #1245 | Stormwind City 66.0 74.1 | Elling Trias
turnin Supplies for Nethergarde | Blasted Lands 66.5 21.4 | Quartermaster Lungertz
]==] },
{ name = "Loch Modan 11-44 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Loch Modan (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Stormpike's Order | Loch Modan 24.8 18.4 | Mountaineer Stormpike
accept Filthy Paws | Loch Modan 24.8 18.4 | Mountaineer Stormpike
do Filthy Paws | Loch Modan 35.5 19.9
accept Rat Catching | Loch Modan 34.2 47.8 | Mountaineer Kadrell
accept Mountaineer Stormpike's Task | Loch Modan 34.2 47.8 | Mountaineer Kadrell
accept Thelsamar Blood Sausages | Loch Modan 34.8 49.3 | Vidra Hearthstove
accept Honor Students | Loch Modan 37.0 47.8 | Brock Stoneseeker
accept Resupplying the Excavation | Loch Modan 37.2 47.4 | Jern Hornhelm
turnin Honor Students | Loch Modan 33.9 51.0 | Thorgrum Borrelson
accept Ride to Ironforge | Loch Modan 33.9 51.0 | Thorgrum Borrelson
do Rat Catching | Loch Modan 35.8 26.8
turnin Filthy Paws | Loch Modan 24.8 18.4 | Mountaineer Stormpike
turnin Mountaineer Stormpike's Task | Loch Modan 24.8 18.4 | Mountaineer Stormpike
accept In Defense of the King's Lands #224 | Loch Modan 22.1 73.1 | Mountaineer Cobbleflint
accept The Trogg Threat | Loch Modan 23.2 73.7 | Captain Rugelfuss
do In Defense of the King's Lands #224 | Loch Modan 30.2 72.7
do The Trogg Threat | Loch Modan 31.6 80.8
turnin In Defense of the King's Lands #224 | Loch Modan 22.1 73.1 | Mountaineer Cobbleflint
accept In Defense of the King's Lands #237 | Loch Modan 23.5 76.4 | Mountaineer Gravelgaw
do In Defense of the King's Lands #237 | Loch Modan 28.0 86.0
turnin In Defense of the King's Lands #237 | Loch Modan 23.5 76.4 | Mountaineer Gravelgaw
accept In Defense of the King's Lands #263 | Loch Modan 23.5 74.5 | Mountaineer Wallbang
do In Defense of the King's Lands #263 | Loch Modan 35.1 91.4
turnin In Defense of the King's Lands #263 | Loch Modan 23.5 74.5 | Mountaineer Wallbang
accept In Defense of the King's Lands #217 | Loch Modan 23.2 73.7 | Captain Rugelfuss
do In Defense of the King's Lands #217 | Loch Modan 34.8 90.4
turnin The Trogg Threat | Loch Modan 23.2 73.7 | Captain Rugelfuss
turnin In Defense of the King's Lands #217 | Loch Modan 23.2 73.7 | Captain Rugelfuss
turnin Resupplying the Excavation | Loch Modan 52.2 69.3 | Huldar
accept After the Ambush | Loch Modan 52.2 69.3 | Huldar
turnin After the Ambush | Loch Modan 52.2 69.4 | Miran
accept Protecting the Shipment | Loch Modan 52.2 69.4 | Miran
accept Excavation Progress Report | Loch Modan 65.9 65.6 | Prospector Ironband
accept Crocolisk Hunting | Loch Modan 81.8 61.7 | Marek Ironheart
accept A Hunter's Boast | Loch Modan 83.5 65.5 | Daryl the Youngling
do A Hunter's Boast | Loch Modan 74.7 67.7
turnin A Hunter's Boast | Loch Modan 83.5 65.5 | Daryl the Youngling
accept A Hunter's Challenge | Loch Modan 83.5 65.5 | Daryl the Youngling
accept Bingles' Missing Supplies | Loch Modan 63.6 47.9 | Bingles Blastenheimer
do A Hunter's Challenge | Loch Modan 70.1 37.8
do Bingles' Missing Supplies | Loch Modan 51.8 24.1
turnin Bingles' Missing Supplies | Loch Modan 63.6 47.9 | Bingles Blastenheimer
turnin Excavation Progress Report | Loch Modan 37.2 47.4 | Jern Hornhelm
accept Report to Ironforge | Loch Modan 37.2 47.4 | Jern Hornhelm
turnin A Hunter's Challenge | Loch Modan 83.5 65.5 | Daryl the Youngling
do Thelsamar Blood Sausages | Westfall 33.7 31.0
do Crocolisk Hunting | Stranglethorn Vale 15.0 10.0
turnin Thelsamar Blood Sausages | Loch Modan 34.8 49.3 | Vidra Hearthstove
turnin Crocolisk Hunting | Loch Modan 81.8 61.7 | Marek Ironheart
accept Gathering Idols | Loch Modan 64.9 66.7 | Magmar Fellhew
do Gathering Idols | Loch Modan 72.7 62.0
accept Ironband's Excavation | Loch Modan 37.2 47.4 | Jern Hornhelm
accept Mercenaries | Loch Modan 34.6 44.5 | Magistrate Bluntnose
do Mercenaries | Loch Modan 69.7 25.5
accept Vyrin's Revenge #271 | Loch Modan 81.7 64.1 | Vyrin Swiftwind
do Vyrin's Revenge #271 | Loch Modan 37.9 63.4
turnin Vyrin's Revenge #271 | Loch Modan 83.5 65.5 | Daryl the Youngling
accept Vyrin's Revenge #531 | Loch Modan 83.5 65.5 | Daryl the Youngling
turnin Vyrin's Revenge #531 | Loch Modan 81.7 64.1 | Vyrin Swiftwind
accept A Dark Threat Looms #250 | Loch Modan 46.0 13.6 | Chief Engineer Hinderweir VII
turnin A Dark Threat Looms #250 | Loch Modan 56.0 13.2 | Suspicious Barrel
accept A Dark Threat Looms #199 | Loch Modan 56.0 13.2 | Suspicious Barrel
turnin A Dark Threat Looms #199 | Loch Modan 46.0 13.6 | Chief Engineer Hinderweir VII
accept A Dark Threat Looms #161 | Loch Modan 46.0 13.6 | Chief Engineer Hinderweir VII
accept A Dark Threat Looms #278 | Loch Modan 46.0 13.6 | Chief Engineer Hinderweir VII
do A Dark Threat Looms #278 | Loch Modan 74.3 34.7
turnin A Dark Threat Looms #278 | Loch Modan 46.0 13.6 | Chief Engineer Hinderweir VII
accept A Dark Threat Looms #280 | Loch Modan 46.0 13.6 | Chief Engineer Hinderweir VII
turnin A Dark Threat Looms #280 | Loch Modan 50.6 14.3 | Explosive Charge
accept A Dark Threat Looms #283 | Loch Modan 50.6 14.3 | Explosive Charge
turnin A Dark Threat Looms #283 | Loch Modan 46.0 13.6 | Chief Engineer Hinderweir VII
accept WANTED: Chok'sul | Loch Modan 37.3 46.5 | WANTED
do WANTED: Chok'sul | Loch Modan 79.6 14.7
accept Report to Mountaineer Rockgar | Loch Modan 34.2 47.8 | Mountaineer Kadrell
turnin Report to Mountaineer Rockgar | Loch Modan 25.4 10.4 | Mountaineer Rockgar
accept The Algaz Gauntlet | Loch Modan 25.4 10.4 | Mountaineer Rockgar
do The Algaz Gauntlet | Wetlands 49.9 76.1
accept Bailor's Ore Shipment | Loch Modan 36.0 44.9 | Bailor Stonehand
turnin Rat Catching | Loch Modan 34.2 47.8 | Mountaineer Kadrell
accept Stonegear's Search | Loch Modan 34.2 47.8 | Mountaineer Kadrell
do Bailor's Ore Shipment | Loch Modan 68.6 31.8
turnin Mercenaries | Loch Modan 34.6 44.5 | Magistrate Bluntnose
turnin WANTED: Chok'sul | Loch Modan 34.6 44.5 | Magistrate Bluntnose
turnin Bailor's Ore Shipment | Loch Modan 36.0 44.9 | Bailor Stonehand
turnin Ironband's Excavation | Loch Modan 64.9 66.7 | Magmar Fellhew
turnin Protecting the Shipment | Loch Modan 65.9 65.6 | Prospector Ironband
turnin Gathering Idols | Loch Modan 64.9 66.7 | Magmar Fellhew
accept Agmond's Fate | Loch Modan 65.9 65.6 | Prospector Ironband
accept Find Agmond | Loch Modan 65.9 65.6 | Prospector Ironband
do Agmond's Fate | Badlands 34.7 23.9
turnin Agmond's Fate | Loch Modan 65.9 65.6 | Prospector Ironband
accept Amulet of Secrets | Loch Modan 37.3 85.8 | Hammertoe Grez
do Amulet of Secrets | Loch Modan 38.4 94.0
turnin Amulet of Secrets | Loch Modan 37.3 85.8 | Hammertoe Grez
accept Prospect of Faith #723 | Loch Modan 37.3 85.8 | Hammertoe Grez
accept Badlands Reagent Run #2500 | Loch Modan 37.1 49.4 | Ghak Healtouch
do Badlands Reagent Run #2500 | Badlands 48.6 55.4
turnin Badlands Reagent Run #2500 | Loch Modan 37.1 49.4 | Ghak Healtouch
accept Uldaman Reagent Run #17 | Loch Modan 37.1 49.4 | Ghak Healtouch
do Uldaman Reagent Run #17 | Loch Modan 37.6 91.6
turnin Uldaman Reagent Run #17 | Loch Modan 37.1 49.4 | Ghak Healtouch
accept Badlands Reagent Run II #2501 | Loch Modan 37.1 49.4 | Ghak Healtouch
turnin Badlands Reagent Run II #2501 | Loch Modan 37.1 49.4 | Ghak Healtouch
accept Proof of Deed | Loch Modan 18.2 84.0 | Mountaineer Pebblebitty
accept Silvervein the Elder | Loch Modan 32.9 46.3 | Elder Silvervein
turnin Silvervein the Elder | Loch Modan 32.9 46.3 | Elder Silvervein
# Turned in outside Loch Modan: on your way out of the zone.
turnin Ride to Ironforge | Ironforge 51.5 26.3 | Golnir Bouldertoe
turnin Stormpike's Order | Stormwind City 64.6 37.2 | Furen Longbeard
turnin Report to Ironforge | Ironforge 74.6 11.7 | Prospector Stormpike
turnin A Dark Threat Looms #161 | Wetlands 50.0 18.2 | Ashlan Stonesmirk
turnin The Algaz Gauntlet | Wetlands 10.1 56.9 | Valstag Ironjaw
turnin Stonegear's Search | Dun Morogh 49.6 48.6 | Pilot Stonegear
turnin Find Agmond | Badlands 50.9 62.4 | Battered Dwarven Skeleton
turnin Prospect of Faith #723 | Badlands 53.4 43.4 | Prospector Ryedol
turnin Proof of Deed | Ironforge 71.5 15.7 | Curator Thorius
]==] },
{ name = "Redridge Mountains 14-54 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Redridge Mountains (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Hilary's Necklace | Redridge Mountains 24.2 53.6 | Shawn
do Hilary's Necklace | Redridge Mountains 25.9 54.2
accept A Free Lunch | Redridge Mountains 21.5 44.3 | Darcy
accept Dry Times | Redridge Mountains 21.4 44.0 | Barkeep Daniels
turnin Hilary's Necklace | Redridge Mountains 24.2 53.6 | Hilary
turnin A Free Lunch | Redridge Mountains 10.2 71.5 | Guard Parker
accept Visit the Herbalist | Redridge Mountains 10.2 71.5 | Guard Parker
accept Encroaching Gnolls | Redridge Mountains 10.2 71.5 | Guard Parker
turnin Encroaching Gnolls | Redridge Mountains 25.6 60.0 | Deputy Feldon
accept Assessing the Threat | Redridge Mountains 25.6 60.0 | Deputy Feldon
accept The Price of Shoes | Redridge Mountains 25.9 47.3 | Verner Osgood
accept Underbelly Scales | Redridge Mountains 25.9 47.3 | Verner Osgood
accept Messenger to Stormwind #120 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
accept Messenger to Westfall #143 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
accept The Defias Brotherhood #132 | Redridge Mountains 21.4 45.4 | Wiley the Black
turnin Visit the Herbalist | Redridge Mountains 16.8 46.3 | Martie Jainrose
accept Delivering Daffodils | Redridge Mountains 16.8 46.3 | Martie Jainrose
do Underbelly Scales | Redridge Mountains 37.6 29.6
do Assessing the Threat | Redridge Mountains 24.3 84.4
turnin Assessing the Threat | Redridge Mountains 25.6 60.0 | Deputy Feldon
accept The Lost Tools | Redridge Mountains 27.0 48.6 | Foreman Oslow
accept A Baying of Gnolls | Redridge Mountains 25.9 47.3 | Verner Osgood
accept Redridge Goulash | Redridge Mountains 17.6 43.8 | Chef Breanna
do Redridge Goulash | Redridge Mountains 10.6 49.3
do A Baying of Gnolls | Redridge Mountains 18.9 34.9
turnin Redridge Goulash | Redridge Mountains 17.6 43.8 | Chef Breanna
accept Alther's Mill | Redridge Mountains 23.0 52.0 | Lucius
accept Horns of Nez'ra | Redridge Mountains 23.0 52.3 | Arantir
do The Lost Tools | Redridge Mountains 36.4 54.7
do Alther's Mill | Redridge Mountains 47.0 44.7
turnin The Lost Tools | Redridge Mountains 27.0 48.6 | Foreman Oslow
accept The Everstill Bridge | Redridge Mountains 27.0 48.6 | Foreman Oslow
do The Everstill Bridge | Redridge Mountains 18.9 34.9
do Horns of Nez'ra | Redridge Mountains 25.3 9.9
accept Selling Fish | Redridge Mountains 22.6 47.4 | Dockmaster Baren
turnin Alther's Mill | Redridge Mountains 23.0 52.0 | Lucius
turnin Horns of Nez'ra | Redridge Mountains 23.0 52.3 | Arantir
do Selling Fish | Redridge Mountains 75.7 58.5
accept Messenger to Darkshire #145 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
accept Solomon's Law | Redridge Mountains 24.6 44.3 | Bailiff Conacher
accept Blackrock Menace | Redridge Mountains 28.4 49.0 | Marshal Marris
do Blackrock Menace | Redridge Mountains 25.3 9.9
turnin Blackrock Menace | Redridge Mountains 28.4 49.0 | Marshal Marris
accept Shadow Magic | Redridge Mountains 28.4 49.0 | Marshal Marris
do Shadow Magic | Redridge Mountains 64.4 54.0
do Solomon's Law | Redridge Mountains 76.2 56.5
accept An Unwelcome Guest | Redridge Mountains 16.8 46.3 | Martie Jainrose
do An Unwelcome Guest | Redridge Mountains 10.6 49.3
turnin An Unwelcome Guest | Redridge Mountains 16.8 46.3 | Martie Jainrose
accept The Rethban Gauntlet | Redridge Mountains 21.5 44.7 | Yorus Barleybrew
accept Murloc Poachers | Redridge Mountains 22.6 47.4 | Dockmaster Baren
accept Wanted: Lieutenant Fangore | Redridge Mountains 21.7 46.4 | Wanted: Lieutenant Fangore
accept Rethban Ore | Redridge Mountains 27.0 48.6 | Foreman Oslow
accept Tharil'zun | Redridge Mountains 28.4 49.0 | Marshal Marris
turnin Dry Times | Redridge Mountains 21.4 44.0 | Barkeep Daniels
turnin Delivering Daffodils | Redridge Mountains 21.5 44.3 | Darcy
turnin The Rethban Gauntlet | Redridge Mountains 21.5 44.7 | Yorus Barleybrew
accept The Shieldsmith | Redridge Mountains 21.5 44.7 | Yorus Barleybrew
do Rethban Ore | Redridge Mountains 11.0 17.1
do Wanted: Lieutenant Fangore | Redridge Mountains 75.1 37.1
accept Looking Further | Redridge Mountains 79.4 46.8 | Old Lion Statue
do Tharil'zun | Redridge Mountains 64.4 59.4
turnin Looking Further | Redridge Mountains 58.2 49.8 | An Empty Jar
turnin A Baying of Gnolls | Redridge Mountains 25.9 47.3 | Verner Osgood
accept Howling in the Hills | Redridge Mountains 25.9 47.3 | Verner Osgood
accept Blackrock Bounty | Redridge Mountains 26.4 57.8 | Guard Howe
do Howling in the Hills | Redridge Mountains 22.6 21.4
do Blackrock Bounty | Redridge Mountains 24.5 14.1
accept Missing In Action | Redridge Mountains 23.3 12.6 | Corporal Keeshan
turnin Underbelly Scales | Redridge Mountains 25.9 47.3 | Verner Osgood
turnin Howling in the Hills | Redridge Mountains 25.9 47.3 | Verner Osgood
turnin Tharil'zun | Redridge Mountains 28.4 49.0 | Marshal Marris
turnin Shadow Magic | Redridge Mountains 28.4 49.0 | Marshal Marris
turnin The Everstill Bridge | Redridge Mountains 27.0 48.6 | Foreman Oslow
turnin Missing In Action | Redridge Mountains 28.4 49.0 | Marshal Marris
turnin Blackrock Bounty | Redridge Mountains 26.4 57.8 | Guard Howe
do Murloc Poachers | Westfall 55.9 7.6
turnin Selling Fish | Redridge Mountains 22.6 47.4 | Dockmaster Baren
turnin Murloc Poachers | Redridge Mountains 22.6 47.4 | Dockmaster Baren
accept What Comes Around... | Redridge Mountains 21.2 46.6 | Guard Berton
accept Wanted: Gath'Ilzogg | Redridge Mountains 24.5 46.2 | Wanted: Gath'Ilzogg
turnin What Comes Around... | Redridge Mountains 21.2 46.6 | Guard Berton
do Wanted: Gath'Ilzogg | Redridge Mountains 64.5 55.8
accept Morganth | Redridge Mountains 79.4 46.8 | Old Lion Statue
do Morganth | Redridge Mountains 75.0 49.5
turnin Wanted: Gath'Ilzogg | Redridge Mountains 24.9 44.4 | Magistrate Solomon
turnin Solomon's Law | Redridge Mountains 24.6 44.3 | Bailiff Conacher
turnin Wanted: Lieutenant Fangore | Redridge Mountains 24.9 44.4 | Magistrate Solomon
accept The True Masters #4184 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
accept The True Masters #4223 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
# Turned in outside Redridge Mountains: on your way out of the zone.
turnin Messenger to Stormwind #120 | Stormwind City 69.2 82.7 | General Marcus Jonathan
turnin Messenger to Westfall #143 | Westfall 56.3 47.5 | Gryan Stoutmantle
turnin The Price of Shoes | Elwynn Forest 41.7 65.5 | Smith Argus
turnin The Defias Brotherhood #132 | Westfall 56.3 47.5 | Gryan Stoutmantle
turnin Messenger to Darkshire #145 | Duskwood 71.9 46.4 | Lord Ello Ebonlocke
turnin The Shieldsmith | Stormwind City 64.6 37.2 | Furen Longbeard
turnin Rethban Ore | Elwynn Forest 49.6 40.4 | Brother Paxton
turnin Morganth | Elwynn Forest 65.2 69.7 | Theocritus
turnin The True Masters #4184 | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
turnin The True Masters #4223 | Burning Steppes 84.7 69.0 | Marshal Maxwell
]==] },
{ name = "Stranglethorn Vale 31-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Stranglethorn Vale (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Supply and Demand | Stranglethorn Vale 28.3 77.6 | Drizzlik
accept Investigate the Camp | Stranglethorn Vale 26.9 77.2 | Krazek
accept Supplies to Private Thorsen | Stranglethorn Vale 26.9 77.2 | Krazek
accept Components for the Enchanted Gold Bloodrobe #4782 | Stranglethorn Vale 28.7 76.9 | Xizk Goodstitch
accept Bloodscalp Ears | Stranglethorn Vale 27.0 77.1 | Kebok
accept Singing Blue Shards | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
accept Dream Dust in the Swamp | Stranglethorn Vale 26.9 77.2 | Krazek
accept Hostile Takeover | Stranglethorn Vale 27.0 77.1 | Kebok
accept Fine Gold Thread | Stranglethorn Vale 28.7 76.9 | Xizk Goodstitch
accept The Haunted Isle | Stranglethorn Vale 26.9 77.2 | Krazek
accept "Pretty Boy" Duncan | Stranglethorn Vale 27.3 77.5 | Catelyn the Blade
turnin Investigate the Camp | Stranglethorn Vale 26.9 77.2 | Krazek
turnin The Haunted Isle | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
accept Rare Fish - Brownell's Blue Striped Racer | Stranglethorn Vale 26.8 76.5 | Fishbot 5000
accept Rare Fish - Dezian Queenfish | Stranglethorn Vale 26.8 76.5 | Fishbot 5000
accept Rare Fish - Keefer's Angelfish | Stranglethorn Vale 26.8 76.5 | Fishbot 5000
accept Apprentice Angler | Stranglethorn Vale 26.7 76.4 | Jang
accept The Stone of the Tides | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
accept The Caravan Road | Stranglethorn Vale 27.4 74.1 | Caravaneer Ruzzgot
accept Goblin Sponsorship #1181 | Stranglethorn Vale 26.4 73.6 | Wharfmaster Lozgil
do "Pretty Boy" Duncan | Stranglethorn Vale 27.4 69.4
turnin The Stone of the Tides | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
turnin Goblin Sponsorship #1181 | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
turnin "Pretty Boy" Duncan | Stranglethorn Vale 27.3 77.5 | Catelyn the Blade
accept Goblin Sponsorship #1182 | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
accept Water Elementals | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
turnin Fine Gold Thread | Stranglethorn Vale 28.7 76.9 | Xizk Goodstitch
do Rare Fish - Brownell's Blue Striped Racer | Stranglethorn Vale 34.6 32.2
do Rare Fish - Dezian Queenfish | Stranglethorn Vale 34.6 32.2
do Rare Fish - Keefer's Angelfish | Stranglethorn Vale 34.6 32.2
do Apprentice Angler | Stranglethorn Vale 34.6 32.2
do Hostile Takeover | Stranglethorn Vale 44.7 22.2
do Goblin Sponsorship #1182 | Stranglethorn Vale 43.3 20.3
do Supply and Demand | Stranglethorn Vale 39.9 14.4
accept Welcome to the Jungle | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
do Singing Blue Shards | Stranglethorn Vale 34.7 6.7
turnin Supplies to Private Thorsen | Stranglethorn Vale 38.0 3.4 | Private Thorsen
accept Jungle Secrets | Stranglethorn Vale 38.0 3.4 | Private Thorsen
accept The Second Rebellion | Stranglethorn Vale 38.0 3.3 | Sergeant Yohwa
accept Bad Medicine | Stranglethorn Vale 38.0 3.3 | Sergeant Yohwa
accept Krazek's Cookery | Stranglethorn Vale 37.7 3.3 | Corporal Kaleb
turnin Jungle Secrets | Stranglethorn Vale 38.0 3.0 | Lieutenant Doren
accept Bookie Herod | Stranglethorn Vale 38.0 3.0 | Lieutenant Doren
turnin Welcome to the Jungle | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Panther Mastery #190 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
do Panther Mastery #190 | Stranglethorn Vale 37.3 8.2
turnin Panther Mastery #190 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept Tiger Mastery #185 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
do Tiger Mastery #185 | Stranglethorn Vale 38.7 15.4
turnin Tiger Mastery #185 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
accept Panther Mastery #191 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
turnin Bookie Herod | Stranglethorn Vale 43.7 9.4 | Bookie Herod's Records
accept The Hidden Key | Stranglethorn Vale 43.7 9.4 | Bookie Herod's Records
do The Second Rebellion | Stranglethorn Vale 44.5 10.0
do Bad Medicine | Stranglethorn Vale 44.5 10.0
turnin The Hidden Key | Stranglethorn Vale 49.6 7.6 | Bookie Herod's Strongbox
accept The Spy Revealed! | Stranglethorn Vale 49.6 7.6 | Bookie Herod's Strongbox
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
turnin Special Forces | Stranglethorn Vale 38.0 3.0 | Lieutenant Doren
accept Colonel Kurzen | Stranglethorn Vale 38.0 3.0 | Lieutenant Doren
accept Tiger Mastery #186 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
do Panther Mastery #191 | Stranglethorn Vale 28.9 15.9
do Kurzen's Mystery | Stranglethorn Vale 29.5 19.1
do Bloodscalp Ears | Stranglethorn Vale 25.9 12.2
turnin Panther Mastery #191 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept Raptor Mastery #194 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin Kurzen's Mystery | Stranglethorn Vale 37.8 3.6 | Brother Nimetz
accept Troll Witchery | Stranglethorn Vale 37.8 3.6 | Brother Nimetz
do Colonel Kurzen | Stranglethorn Vale 46.8 6.5
do Tiger Mastery #186 | Stranglethorn Vale 47.4 11.4
turnin Tiger Mastery #186 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
accept Tiger Mastery #187 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
turnin Colonel Kurzen | Stranglethorn Vale 38.0 3.0 | Lieutenant Doren
accept Panther Mastery #192 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
do Tiger Mastery #187 | Stranglethorn Vale 34.0 19.4
turnin Tiger Mastery #187 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
accept Tiger Mastery #188 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
do Tiger Mastery #188 | Stranglethorn Vale 32.2 17.4
turnin Tiger Mastery #188 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
accept Chapter I | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
do Chapter I | Stranglethorn Vale 29.8 19.1
do Raptor Mastery #194 | Stranglethorn Vale 24.2 16.2
do Water Elementals | Stranglethorn Vale 19.9 24.5
turnin Chapter I | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
turnin Raptor Mastery #194 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Raptor Mastery #195 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Chapter II | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
do Raptor Mastery #195 | Stranglethorn Vale 39.3 19.1
turnin Raptor Mastery #195 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Chapter III | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
do Chapter II | Stranglethorn Vale 29.8 19.1
do Chapter III | Stranglethorn Vale 29.8 19.1
turnin Chapter II | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
turnin Chapter III | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
accept Chapter IV | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
accept The Green Hills of Stranglethorn | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
turnin The Green Hills of Stranglethorn | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
accept Raptor Mastery #196 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
do Chapter IV | Stranglethorn Vale 25.9 12.2
turnin Chapter IV | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
do Panther Mastery #192 | Stranglethorn Vale 41.3 34.8
do Troll Witchery | Stranglethorn Vale 47.2 38.6
do Raptor Mastery #196 | Stranglethorn Vale 27.3 43.4
turnin Rare Fish - Brownell's Blue Striped Racer | Stranglethorn Vale 26.8 76.5 | Fishbot 5000
turnin Rare Fish - Dezian Queenfish | Stranglethorn Vale 26.8 76.5 | Fishbot 5000
turnin Rare Fish - Keefer's Angelfish | Stranglethorn Vale 26.8 76.5 | Fishbot 5000
turnin Apprentice Angler | Stranglethorn Vale 26.7 76.4 | Jang
turnin Hostile Takeover | Stranglethorn Vale 27.0 77.1 | Kebok
turnin Goblin Sponsorship #1182 | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
turnin Supply and Demand | Stranglethorn Vale 28.3 77.6 | Drizzlik
turnin Singing Blue Shards | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin Bloodscalp Ears | Stranglethorn Vale 27.0 77.1 | Kebok
turnin Water Elementals | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
accept Some Assembly Required | Stranglethorn Vale 28.3 77.6 | Drizzlik
accept Goblin Sponsorship #1183 | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
accept Magical Analysis | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
accept Sunken Treasure #670 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
accept Scaring Shaky | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept The Bloodsail Buccaneers #595 | Stranglethorn Vale 28.1 76.2 | First Mate Crazz
accept Venture Company Mining | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
accept Skullsplitter Tusks | Stranglethorn Vale 27.0 77.1 | Kebok
accept Akiris by the Bundle #617 | Stranglethorn Vale 26.8 76.4 | Privateer Bloads
accept Fool's Stout | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
accept Zanzil's Secret | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin Krazek's Cookery | Stranglethorn Vale 26.9 77.2 | Krazek
accept Favor for Krazek | Stranglethorn Vale 26.9 77.2 | Krazek
turnin The Bloodsail Buccaneers #595 | Stranglethorn Vale 27.3 69.5 | Bloodsail Correspondence
accept The Bloodsail Buccaneers #597 | Stranglethorn Vale 27.3 69.5 | Bloodsail Correspondence
turnin The Bloodsail Buccaneers #597 | Stranglethorn Vale 28.1 76.2 | First Mate Crazz
accept The Bloodsail Buccaneers #599 | Stranglethorn Vale 28.1 76.2 | First Mate Crazz
turnin The Bloodsail Buccaneers #599 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
accept The Curse of the Tides | Stranglethorn Vale 27.3 77.5 | Catelyn the Blade
do Akiris by the Bundle #617 | Stranglethorn Vale 27.9 61.6
do Scaring Shaky | Stranglethorn Vale 34.4 62.5
do Fool's Stout | Stranglethorn Vale 38.7 56.6
do Zanzil's Secret | Stranglethorn Vale 38.7 56.6
do Venture Company Mining | Stranglethorn Vale 41.7 43.9
do Skullsplitter Tusks | Stranglethorn Vale 47.2 38.6
do Some Assembly Required | Stranglethorn Vale 41.4 20.7
turnin Panther Mastery #192 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
turnin Raptor Mastery #196 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Panther Mastery #193 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept Raptor Mastery #197 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin Troll Witchery | Stranglethorn Vale 37.8 3.6 | Brother Nimetz
accept Mai'Zoth | Stranglethorn Vale 37.8 3.6 | Brother Nimetz
do Panther Mastery #193 | Stranglethorn Vale 49.6 24.0
do Mai'Zoth | Stranglethorn Vale 52.9 27.6
turnin Panther Mastery #193 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
turnin Mai'Zoth | Stranglethorn Vale 37.8 3.6 | Brother Nimetz
do The Curse of the Tides | Stranglethorn Vale 22.7 24.1
do Raptor Mastery #197 | Stranglethorn Vale 28.7 44.8
accept Stranglethorn Fever #349 | Stranglethorn Vale 35.3 60.4 | Witch Doctor Unbagwa
turnin Scaring Shaky | Stranglethorn Vale 26.9 73.6 | "Shaky" Phillipe
accept Return to MacKinley | Stranglethorn Vale 26.9 73.6 | "Shaky" Phillipe
accept The Captain's Chest #8551 | Stranglethorn Vale 26.7 73.6 | Captain Hecklebury Smotts
turnin Akiris by the Bundle #617 | Stranglethorn Vale 26.8 76.4 | Privateer Bloads
turnin Fool's Stout | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin Zanzil's Secret | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin Venture Company Mining | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin Skullsplitter Tusks | Stranglethorn Vale 27.0 77.1 | Kebok
turnin The Curse of the Tides | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
turnin Return to MacKinley | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept Up to Snuff | Stranglethorn Vale 26.9 77.4 | Deeg
accept Akiris by the Bundle #623 | Stranglethorn Vale 26.8 76.4 | Privateer Bloads
accept The Bloodsail Buccaneers #604 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
accept Voodoo Dues | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept Zanzil's Mixture and a Fool's Stout | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
accept Stoley's Debt | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept Tran'rek | Stranglethorn Vale 26.9 77.2 | Krazek
turnin Some Assembly Required | Stranglethorn Vale 28.3 77.6 | Drizzlik
accept Excelsior | Stranglethorn Vale 28.3 77.6 | Drizzlik
do Up to Snuff | Stranglethorn Vale 32.3 71.7
do The Captain's Chest #8551 | Stranglethorn Vale 37.0 69.7
turnin The Captain's Chest #8551 | Stranglethorn Vale 26.7 73.6 | Captain Hecklebury Smotts
accept The Mithril Order | Stranglethorn Vale 28.9 75.4 | McGavan
turnin Up to Snuff | Stranglethorn Vale 26.9 77.4 | Deeg
accept Keep An Eye Out | Stranglethorn Vale 28.6 75.9 | Dizzy One-Eye
do Keep An Eye Out | Stranglethorn Vale 32.3 71.7
turnin Keep An Eye Out | Stranglethorn Vale 28.6 75.9 | Dizzy One-Eye
accept Membership Card Renewal #3647 | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin Membership Card Renewal #3647 | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
do The Bloodsail Buccaneers #604 | Stranglethorn Vale 33.8 86.2
turnin The Bloodsail Buccaneers #604 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
accept The Bloodsail Buccaneers #608 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
do The Bloodsail Buccaneers #608 | Stranglethorn Vale 32.9 88.2
turnin The Bloodsail Buccaneers #608 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
do Voodoo Dues | Stranglethorn Vale 35.3 51.3
do Excelsior | Stranglethorn Vale 29.8 25.5
do Stranglethorn Fever #349 | Stranglethorn Vale 36.6 16.8
turnin Raptor Mastery #197 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Big Game Hunter | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
do Big Game Hunter | Stranglethorn Vale 38.2 35.6
turnin The Mithril Order | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept Smelt On, Smelt Off | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept The Art of the Imbue | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept The Great Silver Deceiver | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
turnin Smelt On, Smelt Off | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept Galvan's Finest Pupil | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
turnin Big Game Hunter | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin Stranglethorn Fever #349 | Stranglethorn Vale 35.3 60.4 | Witch Doctor Unbagwa
turnin Voodoo Dues | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
turnin Excelsior | Stranglethorn Vale 28.3 77.6 | Drizzlik
accept Cracking Maury's Foot | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept Stranglethorn Fever #348 | Stranglethorn Vale 27.6 76.7 | Fin Fizracket
accept Whiskey Slim's Lost Grog | Stranglethorn Vale 27.1 77.4 | Whiskey Slim
turnin Stranglethorn Fever #348 | Stranglethorn Vale 27.6 76.7 | Fin Fizracket
do Cracking Maury's Foot | Stranglethorn Vale 51.5 28.5
turnin Cracking Maury's Foot | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
do Dream Dust in the Swamp | Swamp of Sorrows 14.3 61.3
do Favor for Krazek | Arathi Highlands 83.5 35.5
do The Art of the Imbue | Duskwood 25.1 38.2
do The Great Silver Deceiver | Badlands 9.6 93.4
do Whiskey Slim's Lost Grog | The Hinterlands 75.7 64.3
turnin Dream Dust in the Swamp | Stranglethorn Vale 26.9 77.2 | Krazek
turnin Favor for Krazek | Stranglethorn Vale 26.9 77.2 | Krazek
turnin Whiskey Slim's Lost Grog | Stranglethorn Vale 27.1 77.4 | Whiskey Slim
accept Rumors for Kravel | Stranglethorn Vale 26.9 77.2 | Krazek
accept Return to Corporal Kaleb | Stranglethorn Vale 26.9 77.2 | Krazek
turnin The Art of the Imbue | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
turnin The Great Silver Deceiver | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept Expert Blacksmith! | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
turnin Expert Blacksmith! | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
turnin Return to Corporal Kaleb | Stranglethorn Vale 37.7 3.3 | Corporal Kaleb
accept The Captain's Cutlass | Stranglethorn Vale 26.7 73.6 | Captain Hecklebury Smotts
accept An OOX of Your Own | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin An OOX of Your Own | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin The Captain's Cutlass | Stranglethorn Vale 26.7 73.6 | Sprogger
accept Facing Negolash | Stranglethorn Vale 26.7 73.6 | Sprogger
turnin Facing Negolash | Stranglethorn Vale 26.7 73.6 | Captain Hecklebury Smotts
accept Message in a Bottle #630 | Stranglethorn Vale 38.5 80.6 | Princess Poobah
do Message in a Bottle #630 | Stranglethorn Vale 41.0 83.9
turnin Message in a Bottle #630 | Stranglethorn Vale 38.5 80.6 | Princess Poobah
accept Enticing Negolash | Stranglethorn Vale 32.5 82.0 | Ruined Lifeboat
turnin Enticing Negolash | Stranglethorn Vale 32.5 82.0 | Ruined Lifeboat
accept Dressing the Part | Stranglethorn Vale 30.6 90.6 | Fleet Master Firallon
turnin Dressing the Part | Stranglethorn Vale 30.6 90.6 | Fleet Master Firallon
accept Arena Grandmaster | Stranglethorn Vale 29.6 47.4 | Short John Mithril
turnin Arena Grandmaster | Stranglethorn Vale 29.6 47.4 | Short John Mithril
accept Enchanted Azsharite Fel Weaponry | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
turnin Enchanted Azsharite Fel Weaponry | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept Return to the Blasted Lands | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept Starglade the Elder | Stranglethorn Vale 53.1 18.4 | Elder Starglade
turnin Starglade the Elder | Stranglethorn Vale 53.1 18.4 | Elder Starglade
accept Traitor to the Bloodsail | Stranglethorn Vale 31.8 70.9 | Bloodsail Traitor
accept Avast Ye, Scallywag | Stranglethorn Vale 27.4 69.4 | "Pretty Boy" Duncan
accept Winterhoof the Elder | Stranglethorn Vale 26.5 76.5 | Elder Winterhoof
turnin Winterhoof the Elder | Stranglethorn Vale 26.5 76.5 | Elder Winterhoof
turnin Avast Ye, Scallywag | Stranglethorn Vale 30.6 90.6 | Fleet Master Firallon
accept Avast Ye, Admiral! | Stranglethorn Vale 30.6 90.6 | Fleet Master Firallon
do Avast Ye, Admiral! | Stranglethorn Vale 27.2 76.9
turnin Avast Ye, Admiral! | Stranglethorn Vale 30.6 90.6 | Fleet Master Firallon
do Traitor to the Bloodsail | Duskwood 25.1 38.2
turnin Traitor to the Bloodsail | Stranglethorn Vale 31.8 70.9 | Bloodsail Traitor
accept A Bijou for Zanza | Stranglethorn Vale 14.5 15.8 | Vinchaxa
accept A Collection of Heads | Stranglethorn Vale 15.3 15.5 | Exzhal
accept Essence Mangoes | Stranglethorn Vale 15.1 16.0 | Rin'wosho the Trader
accept Gurubashi, Vilebranch, and Witherbark Coins | Stranglethorn Vale 14.5 15.8 | Vinchaxa
accept Sandfury, Skullsplitter, and Bloodscalp Coins | Stranglethorn Vale 14.5 15.8 | Vinchaxa
accept Signets of the Zandalar | Stranglethorn Vale 15.1 16.0 | Rin'wosho the Trader
accept Zanza's Potent Potables | Stranglethorn Vale 15.1 16.0 | Rin'wosho the Trader
accept Zulian, Razzashi, and Hakkari Coins | Stranglethorn Vale 14.5 15.8 | Vinchaxa
turnin A Bijou for Zanza | Stranglethorn Vale 14.5 15.8 | Vinchaxa
turnin A Collection of Heads | Stranglethorn Vale 15.3 15.5 | Exzhal
turnin Essence Mangoes | Stranglethorn Vale 15.1 16.0 | Rin'wosho the Trader
turnin Gurubashi, Vilebranch, and Witherbark Coins | Stranglethorn Vale 14.5 15.8 | Vinchaxa
turnin Sandfury, Skullsplitter, and Bloodscalp Coins | Stranglethorn Vale 14.5 15.8 | Vinchaxa
turnin Signets of the Zandalar | Stranglethorn Vale 15.1 16.0 | Rin'wosho the Trader
turnin Zanza's Potent Potables | Stranglethorn Vale 15.1 16.0 | Rin'wosho the Trader
turnin Zulian, Razzashi, and Hakkari Coins | Stranglethorn Vale 14.5 15.8 | Vinchaxa
accept Enchanted South Seas Kelp #8110 | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Kezan's Taint #8106 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Kezan's Unstoppable Taint | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Augur's Belt | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Paragons of Power: The Augur's Bracers | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Paragons of Power: The Augur's Hauberk | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Paragons of Power: The Confessor's Bindings | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Confessor's Mantle | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Confessor's Wraps | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Demoniac's Mantle | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Demoniac's Robes | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Demoniac's Wraps | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Haruspex's Belt | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Paragons of Power: The Haruspex's Bracers | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Paragons of Power: The Haruspex's Tunic | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Paragons of Power: The Illusionist's Mantle | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Illusionist's Robes | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Illusionist's Wraps | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Enchanted South Seas Kelp #8110 | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Kezan's Taint #8106 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Kezan's Unstoppable Taint | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Paragons of Power: The Augur's Belt | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Paragons of Power: The Augur's Bracers | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Paragons of Power: The Augur's Hauberk | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Paragons of Power: The Confessor's Bindings | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Paragons of Power: The Confessor's Mantle | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Paragons of Power: The Confessor's Wraps | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Paragons of Power: The Demoniac's Mantle | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Paragons of Power: The Demoniac's Robes | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Paragons of Power: The Demoniac's Wraps | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Paragons of Power: The Haruspex's Belt | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Paragons of Power: The Haruspex's Bracers | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Paragons of Power: The Haruspex's Tunic | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Paragons of Power: The Illusionist's Mantle | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Paragons of Power: The Illusionist's Robes | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Paragons of Power: The Illusionist's Wraps | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Enchanted South Seas Kelp #8111 | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Kezan's Taint #8107 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Pristine Enchanted South Seas Kelp | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept The All-Seeing Eye of Zuldazar | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept The Eye of Zuldazar #8049 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept The Jewel of Kajaro | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept The Pebble of Kajaro #8102 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Madcap's Bracers | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Paragons of Power: The Madcap's Mantle | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Paragons of Power: The Madcap's Tunic | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Paragons of Power: The Predator's Belt | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Paragons of Power: The Predator's Bracers | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Paragons of Power: The Predator's Mantle | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Paragons of Power: The Vindicator's Armguards | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept Paragons of Power: The Vindicator's Belt | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept Paragons of Power: The Vindicator's Breastplate | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept Strength of Mount Mugamba #8042 | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept The Heathen's Brand #8046 | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin Paragons of Power: The Madcap's Bracers | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Paragons of Power: The Madcap's Mantle | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Paragons of Power: The Madcap's Tunic | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Paragons of Power: The Predator's Belt | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Paragons of Power: The Predator's Bracers | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Paragons of Power: The Predator's Mantle | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Paragons of Power: The Vindicator's Armguards | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin Paragons of Power: The Vindicator's Belt | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin Paragons of Power: The Vindicator's Breastplate | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin Strength of Mount Mugamba #8042 | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin The Heathen's Brand #8046 | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept Strength of Mount Mugamba #8041 | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept The Heathen's Brand #8047 | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept The Hero's Brand | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept The Maelstrom's Tendril #8145 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept The Maelstrom's Wrath | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept The Rage of Mount Mugamba | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept Zandalarian Shadow Mastery Talisman | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Zandalarian Shadow Talisman #8142 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Paragons of Power: The Freethinker's Armguards | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept Paragons of Power: The Freethinker's Belt | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept Paragons of Power: The Freethinker's Breastplate | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin Strength of Mount Mugamba #8041 | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin The Heathen's Brand #8047 | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin The Hero's Brand | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin The Maelstrom's Tendril #8145 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin The Maelstrom's Wrath | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin The Rage of Mount Mugamba | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin Zandalarian Shadow Mastery Talisman | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Zandalarian Shadow Talisman #8142 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Paragons of Power: The Freethinker's Armguards | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin Paragons of Power: The Freethinker's Belt | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin Paragons of Power: The Freethinker's Breastplate | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept Strength of Mount Mugamba #8043 | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept The Heathen's Brand #8045 | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept The Maelstrom's Tendril #8146 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Zandalarian Shadow Talisman #8141 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Strength of Mount Mugamba #8043 | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin The Heathen's Brand #8045 | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin The Maelstrom's Tendril #8146 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Zandalarian Shadow Talisman #8141 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept The Maelstrom's Tendril #8147 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Zandalarian Shadow Talisman #8143 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin The Maelstrom's Tendril #8147 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Zandalarian Shadow Talisman #8143 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Enchanted South Seas Kelp #8111 | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Kezan's Taint #8107 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Pristine Enchanted South Seas Kelp | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin The All-Seeing Eye of Zuldazar | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin The Eye of Zuldazar #8049 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin The Jewel of Kajaro | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin The Pebble of Kajaro #8102 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Enchanted South Seas Kelp #8112 | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Kezan's Taint #8108 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept The Eye of Zuldazar #8050 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept The Pebble of Kajaro #8103 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Enchanted South Seas Kelp #8112 | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Kezan's Taint #8108 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin The Eye of Zuldazar #8050 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin The Pebble of Kajaro #8103 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept The Eye of Zuldazar #8051 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept The Pebble of Kajaro #8101 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin The Eye of Zuldazar #8051 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin The Pebble of Kajaro #8101 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Master Angler | Stranglethorn Vale 27.4 76.9 | Riggle Bassbait
do Master Angler | Stranglethorn Vale 34.6 32.2
turnin Master Angler | Stranglethorn Vale 27.4 76.9 | Riggle Bassbait
# Turned in outside Stranglethorn Vale: on your way out of the zone.
turnin The Caravan Road | Duskwood 72.5 46.9 | Clerk Daltry
turnin Components for the Enchanted Gold Bloodrobe #4782 | The Barrens 62.5 35.4 | Menara Voidrender
turnin Rumors for Kravel | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Goblin Sponsorship #1183 | Thousand Needles 80.2 75.9 | Pozzik
turnin Magical Analysis | Alterac Mountains 18.8 78.5 | Archmage Ansirem Runeweaver
turnin Sunken Treasure #670 | Arathi Highlands 32.3 81.4 | Shakes O'Breen
turnin Akiris by the Bundle #623 | Dustwallow Marsh 68.8 53.2 | Privateer Groy
turnin Zanzil's Mixture and a Fool's Stout | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Stoley's Debt | Tanaris 67.1 24.0 | Stoley
turnin Tran'rek | Tanaris 51.6 26.8 | Tran'rek
turnin Galvan's Finest Pupil | Tanaris 51.4 28.8 | Trenton Lighthammer
turnin Return to the Blasted Lands | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
]==] },
{ name = "Stranglethorn Vale 32-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Stranglethorn Vale (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Supply and Demand | Stranglethorn Vale 28.3 77.6 | Drizzlik
accept Investigate the Camp | Stranglethorn Vale 26.9 77.2 | Krazek
accept Components for the Enchanted Gold Bloodrobe #4782 | Stranglethorn Vale 28.7 76.9 | Xizk Goodstitch
accept Bloodscalp Ears | Stranglethorn Vale 27.0 77.1 | Kebok
accept Gnomer-gooooone! | Stranglethorn Vale 27.6 77.5 | Scooty
accept Singing Blue Shards | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
accept Dream Dust in the Swamp | Stranglethorn Vale 26.9 77.2 | Krazek
accept Hostile Takeover | Stranglethorn Vale 27.0 77.1 | Kebok
accept Fine Gold Thread | Stranglethorn Vale 28.7 76.9 | Xizk Goodstitch
turnin Investigate the Camp | Stranglethorn Vale 26.9 77.2 | Krazek
turnin Gnomer-gooooone! | Stranglethorn Vale 27.6 77.5 | Scooty
accept Rare Fish - Brownell's Blue Striped Racer | Stranglethorn Vale 26.8 76.5 | Fishbot 5000
accept Rare Fish - Dezian Queenfish | Stranglethorn Vale 26.8 76.5 | Fishbot 5000
accept Rare Fish - Keefer's Angelfish | Stranglethorn Vale 26.8 76.5 | Fishbot 5000
accept Apprentice Angler | Stranglethorn Vale 26.7 76.4 | Jang
accept Goblin Sponsorship #1181 | Stranglethorn Vale 26.4 73.6 | Wharfmaster Lozgil
turnin Goblin Sponsorship #1181 | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
accept Goblin Sponsorship #1182 | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
turnin Fine Gold Thread | Stranglethorn Vale 28.7 76.9 | Xizk Goodstitch
do Rare Fish - Brownell's Blue Striped Racer | Stranglethorn Vale 34.6 32.2
do Rare Fish - Dezian Queenfish | Stranglethorn Vale 34.6 32.2
do Rare Fish - Keefer's Angelfish | Stranglethorn Vale 34.6 32.2
do Apprentice Angler | Stranglethorn Vale 34.6 32.2
accept The Defense of Grom'gol #568 | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
accept Mok'thardin's Enchantment #570 | Stranglethorn Vale 32.1 29.2 | Far Seer Mok'thardin
accept Hunt for Yenniku | Stranglethorn Vale 32.2 27.7 | Nimboya
accept Bloody Bone Necklaces | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept The Vile Reef | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept Trollbane | Stranglethorn Vale 32.2 27.7 | Nimboya
accept Marg Speaks | Stranglethorn Vale 32.2 27.6 | Bubbling Cauldron
do The Vile Reef | Stranglethorn Vale 24.8 23.0
turnin The Vile Reef | Stranglethorn Vale 32.3 27.7 | Kin'weelay
do The Defense of Grom'gol #568 | Stranglethorn Vale 39.3 19.1
do Goblin Sponsorship #1182 | Stranglethorn Vale 43.3 20.3
do Hostile Takeover | Stranglethorn Vale 44.7 22.2
do Mok'thardin's Enchantment #570 | Stranglethorn Vale 46.1 26.2
do Supply and Demand | Stranglethorn Vale 39.9 14.4
accept Welcome to the Jungle | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
turnin Welcome to the Jungle | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Panther Mastery #190 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
do Panther Mastery #190 | Stranglethorn Vale 37.3 8.2
turnin Panther Mastery #190 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept Tiger Mastery #185 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
do Singing Blue Shards | Stranglethorn Vale 34.7 6.7
do Tiger Mastery #185 | Stranglethorn Vale 38.7 15.4
turnin Tiger Mastery #185 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
accept Panther Mastery #191 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
do Panther Mastery #191 | Stranglethorn Vale 28.9 15.9
do Bloodscalp Ears | Stranglethorn Vale 25.9 12.2
do Hunt for Yenniku | Stranglethorn Vale 25.9 12.2
do Bloody Bone Necklaces | Stranglethorn Vale 25.9 12.2
turnin Panther Mastery #191 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept Tiger Mastery #186 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
do Tiger Mastery #186 | Stranglethorn Vale 47.4 11.4
turnin Tiger Mastery #186 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
accept Raptor Mastery #194 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
do Raptor Mastery #194 | Stranglethorn Vale 24.2 16.2
turnin Raptor Mastery #194 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Tiger Mastery #187 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
do Tiger Mastery #187 | Stranglethorn Vale 34.0 19.4
turnin The Defense of Grom'gol #568 | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
turnin Hunt for Yenniku | Stranglethorn Vale 32.2 27.7 | Nimboya
turnin Bloody Bone Necklaces | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept Headhunting | Stranglethorn Vale 32.2 27.7 | Nimboya
accept The Defense of Grom'gol #569 | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
accept Grim Message | Stranglethorn Vale 32.2 27.7 | Nimboya
turnin Grim Message | Stranglethorn Vale 32.2 27.7 | Nimboya
accept Split Bone Necklace | Stranglethorn Vale 32.3 27.7 | Kin'weelay
turnin Mok'thardin's Enchantment #570 | Stranglethorn Vale 32.1 29.2 | Far Seer Mok'thardin
accept Mok'thardin's Enchantment #572 | Stranglethorn Vale 32.1 29.2 | Far Seer Mok'thardin
do The Defense of Grom'gol #569 | Stranglethorn Vale 35.6 30.9
turnin The Defense of Grom'gol #569 | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
do Mok'thardin's Enchantment #572 | Stranglethorn Vale 27.3 43.4
turnin Mok'thardin's Enchantment #572 | Stranglethorn Vale 32.1 29.2 | Far Seer Mok'thardin
accept Mok'thardin's Enchantment #571 | Stranglethorn Vale 32.1 29.2 | Far Seer Mok'thardin
do Split Bone Necklace | Stranglethorn Vale 47.2 38.6
turnin Split Bone Necklace | Stranglethorn Vale 32.3 27.7 | Kin'weelay
turnin Tiger Mastery #187 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
accept Raptor Mastery #195 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Tiger Mastery #188 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
accept Panther Mastery #192 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
do Tiger Mastery #188 | Stranglethorn Vale 32.2 17.4
do Raptor Mastery #195 | Stranglethorn Vale 39.3 19.1
turnin Tiger Mastery #188 | Stranglethorn Vale 35.6 10.6 | Ajeck Rouack
turnin Raptor Mastery #195 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Chapter I | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
accept Chapter II | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
do Chapter I | Stranglethorn Vale 29.8 19.1
do Chapter II | Stranglethorn Vale 29.8 19.1
turnin Chapter I | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
turnin Chapter II | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
accept Chapter III | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
accept Chapter IV | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
do Chapter IV | Stranglethorn Vale 25.9 12.2
do Headhunting | Stranglethorn Vale 20.0 11.7
do Chapter III | Stranglethorn Vale 29.8 19.1
turnin Headhunting | Stranglethorn Vale 32.2 27.7 | Nimboya
accept Bloodscalp Clan Heads | Stranglethorn Vale 32.2 27.7 | Nimboya
do Panther Mastery #192 | Stranglethorn Vale 41.3 34.8
turnin Chapter IV | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
turnin Chapter III | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
turnin Panther Mastery #192 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept Panther Mastery #193 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
accept The Green Hills of Stranglethorn | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
accept Raptor Mastery #196 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin The Green Hills of Stranglethorn | Stranglethorn Vale 35.7 10.5 | Barnil Stonepot
do Bloodscalp Clan Heads | Stranglethorn Vale 23.4 8.1
turnin Bloodscalp Clan Heads | Stranglethorn Vale 32.2 27.6 | Bubbling Cauldron
accept Speaking with Nezzliok | Stranglethorn Vale 32.2 27.6 | Bubbling Cauldron
do Speaking with Nezzliok | Stranglethorn Vale 46.1 32.3
do Panther Mastery #193 | Stranglethorn Vale 49.6 24.0
turnin Speaking with Nezzliok | Stranglethorn Vale 32.2 27.6 | Bubbling Cauldron
do Raptor Mastery #196 | Stranglethorn Vale 27.3 43.4
do Mok'thardin's Enchantment #571 | Stranglethorn Vale 34.4 62.5
turnin Rare Fish - Brownell's Blue Striped Racer | Stranglethorn Vale 26.8 76.5 | Fishbot 5000
turnin Rare Fish - Dezian Queenfish | Stranglethorn Vale 26.8 76.5 | Fishbot 5000
turnin Rare Fish - Keefer's Angelfish | Stranglethorn Vale 26.8 76.5 | Fishbot 5000
turnin Apprentice Angler | Stranglethorn Vale 26.7 76.4 | Jang
turnin Goblin Sponsorship #1182 | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
turnin Hostile Takeover | Stranglethorn Vale 27.0 77.1 | Kebok
turnin Supply and Demand | Stranglethorn Vale 28.3 77.6 | Drizzlik
turnin Singing Blue Shards | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin Bloodscalp Ears | Stranglethorn Vale 27.0 77.1 | Kebok
accept Some Assembly Required | Stranglethorn Vale 28.3 77.6 | Drizzlik
accept Goblin Sponsorship #1183 | Stranglethorn Vale 27.2 76.9 | Baron Revilgaz
accept Sunken Treasure #670 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
accept The Mithril Order | Stranglethorn Vale 28.9 75.4 | McGavan
accept Scaring Shaky | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept The Bloodsail Buccaneers #595 | Stranglethorn Vale 28.1 76.2 | First Mate Crazz
accept Venture Company Mining | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
accept Skullsplitter Tusks | Stranglethorn Vale 27.0 77.1 | Kebok
accept Akiris by the Bundle #617 | Stranglethorn Vale 26.8 76.4 | Privateer Bloads
accept Fool's Stout | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
accept Zanzil's Secret | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin The Bloodsail Buccaneers #595 | Stranglethorn Vale 27.3 69.5 | Bloodsail Correspondence
accept The Bloodsail Buccaneers #597 | Stranglethorn Vale 27.3 69.5 | Bloodsail Correspondence
turnin The Bloodsail Buccaneers #597 | Stranglethorn Vale 28.1 76.2 | First Mate Crazz
accept The Bloodsail Buccaneers #599 | Stranglethorn Vale 28.1 76.2 | First Mate Crazz
turnin The Bloodsail Buccaneers #599 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
accept Up to Snuff | Stranglethorn Vale 26.9 77.4 | Deeg
do Up to Snuff | Stranglethorn Vale 32.3 71.7
turnin Up to Snuff | Stranglethorn Vale 26.9 77.4 | Deeg
accept The Bloodsail Buccaneers #604 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
do The Bloodsail Buccaneers #604 | Stranglethorn Vale 33.8 86.2
turnin The Bloodsail Buccaneers #604 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
accept Stoley's Debt | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
do Akiris by the Bundle #617 | Stranglethorn Vale 27.9 61.6
do Scaring Shaky | Stranglethorn Vale 34.4 62.5
do Fool's Stout | Stranglethorn Vale 38.7 56.6
do Zanzil's Secret | Stranglethorn Vale 38.7 56.6
do Venture Company Mining | Stranglethorn Vale 41.7 43.9
do Skullsplitter Tusks | Stranglethorn Vale 47.2 38.6
turnin Mok'thardin's Enchantment #571 | Stranglethorn Vale 32.1 29.2 | Far Seer Mok'thardin
accept Mok'thardin's Enchantment #573 | Stranglethorn Vale 32.1 29.2 | Far Seer Mok'thardin
do Some Assembly Required | Stranglethorn Vale 41.4 20.7
turnin The Mithril Order | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept Smelt On, Smelt Off | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
turnin Smelt On, Smelt Off | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept Galvan's Finest Pupil | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
turnin Panther Mastery #193 | Stranglethorn Vale 35.6 10.6 | Sir S. J. Erlgadin
turnin Raptor Mastery #196 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Raptor Mastery #197 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Speaking with Gan'zulah | Stranglethorn Vale 32.2 27.6 | Bubbling Cauldron
do Raptor Mastery #197 | Stranglethorn Vale 28.7 44.8
do Mok'thardin's Enchantment #573 | Stranglethorn Vale 27.9 61.6
turnin Scaring Shaky | Stranglethorn Vale 26.9 73.6 | "Shaky" Phillipe
accept Return to MacKinley | Stranglethorn Vale 26.9 73.6 | "Shaky" Phillipe
turnin Akiris by the Bundle #617 | Stranglethorn Vale 26.8 76.4 | Privateer Bloads
turnin Fool's Stout | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin Zanzil's Secret | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin Venture Company Mining | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin Skullsplitter Tusks | Stranglethorn Vale 27.0 77.1 | Kebok
turnin Return to MacKinley | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept Voodoo Dues | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept Zanzil's Mixture and a Fool's Stout | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
accept Stranglethorn Fever #348 | Stranglethorn Vale 27.6 76.7 | Fin Fizracket
accept The Bloodsail Buccaneers #608 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
accept Tran'rek | Stranglethorn Vale 26.9 77.2 | Krazek
turnin Some Assembly Required | Stranglethorn Vale 28.3 77.6 | Drizzlik
turnin Stranglethorn Fever #348 | Stranglethorn Vale 27.6 76.7 | Fin Fizracket
accept Excelsior | Stranglethorn Vale 28.3 77.6 | Drizzlik
accept Keep An Eye Out | Stranglethorn Vale 28.6 75.9 | Dizzy One-Eye
accept The Pledge of Secrecy #3642 | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin The Pledge of Secrecy #3642 | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
accept Show Your Work #3643 | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin Show Your Work #3643 | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
accept The Captain's Chest #8551 | Stranglethorn Vale 26.7 73.6 | Captain Hecklebury Smotts
do Keep An Eye Out | Stranglethorn Vale 32.3 71.7
do The Captain's Chest #8551 | Stranglethorn Vale 37.0 69.7
turnin Keep An Eye Out | Stranglethorn Vale 28.6 75.9 | Dizzy One-Eye
turnin The Captain's Chest #8551 | Stranglethorn Vale 26.7 73.6 | Captain Hecklebury Smotts
accept The Captain's Cutlass | Stranglethorn Vale 26.7 73.6 | Captain Hecklebury Smotts
turnin The Captain's Cutlass | Stranglethorn Vale 26.7 73.6 | Sprogger
accept Facing Negolash | Stranglethorn Vale 26.7 73.6 | Sprogger
turnin Facing Negolash | Stranglethorn Vale 26.7 73.6 | Captain Hecklebury Smotts
accept Stranglethorn Fever #349 | Stranglethorn Vale 35.3 60.4 | Witch Doctor Unbagwa
accept Filling the Soul Gem | Stranglethorn Vale 39.0 58.4 | Yenniku
turnin Filling the Soul Gem | Stranglethorn Vale 39.0 58.4 | Yenniku
do Voodoo Dues | Stranglethorn Vale 35.3 51.3
do Speaking with Gan'zulah | Stranglethorn Vale 46.2 43.0
turnin Mok'thardin's Enchantment #573 | Stranglethorn Vale 32.1 29.2 | Far Seer Mok'thardin
do Excelsior | Stranglethorn Vale 29.8 25.5
do Stranglethorn Fever #349 | Stranglethorn Vale 36.6 16.8
accept The Art of the Imbue | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept The Great Silver Deceiver | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
turnin Raptor Mastery #197 | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Big Game Hunter | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin Speaking with Gan'zulah | Stranglethorn Vale 32.2 27.6 | Bubbling Cauldron
accept The Fate of Yenniku | Stranglethorn Vale 32.2 27.6 | Bubbling Cauldron
turnin The Fate of Yenniku | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept The Singing Crystals | Stranglethorn Vale 32.3 27.7 | Kin'weelay
do Big Game Hunter | Stranglethorn Vale 38.2 35.6
do The Singing Crystals | Stranglethorn Vale 42.7 47.8
turnin Stranglethorn Fever #349 | Stranglethorn Vale 35.3 60.4 | Witch Doctor Unbagwa
turnin Voodoo Dues | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
turnin Excelsior | Stranglethorn Vale 28.3 77.6 | Drizzlik
accept Cracking Maury's Foot | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
accept An OOX of Your Own | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
accept Whiskey Slim's Lost Grog | Stranglethorn Vale 27.1 77.4 | Whiskey Slim
turnin An OOX of Your Own | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
do The Bloodsail Buccaneers #608 | Stranglethorn Vale 32.9 88.2
turnin The Bloodsail Buccaneers #608 | Stranglethorn Vale 27.2 77.0 | Fleet Master Seahorn
do Cracking Maury's Foot | Stranglethorn Vale 51.5 28.5
turnin The Singing Crystals | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept The Mind's Eye | Stranglethorn Vale 32.3 27.7 | Kin'weelay
do The Mind's Eye | Stranglethorn Vale 52.9 27.6
turnin The Mind's Eye | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept Saving Yenniku | Stranglethorn Vale 32.3 27.7 | Kin'weelay
turnin Saving Yenniku | Stranglethorn Vale 32.2 27.7 | Nimboya
turnin Big Game Hunter | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
accept Message in a Bottle #630 | Stranglethorn Vale 38.5 80.6 | Princess Poobah
do Message in a Bottle #630 | Stranglethorn Vale 41.0 83.9
turnin Message in a Bottle #630 | Stranglethorn Vale 38.5 80.6 | Princess Poobah
turnin Cracking Maury's Foot | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
do Dream Dust in the Swamp | Swamp of Sorrows 14.3 61.3
do Marg Speaks | Dustwallow Marsh 54.2 46.1
do The Art of the Imbue | Duskwood 25.1 38.2
do The Great Silver Deceiver | Badlands 9.6 93.4
do Whiskey Slim's Lost Grog | The Hinterlands 75.7 64.3
turnin Dream Dust in the Swamp | Stranglethorn Vale 26.9 77.2 | Krazek
turnin Whiskey Slim's Lost Grog | Stranglethorn Vale 27.1 77.4 | Whiskey Slim
accept Rumors for Kravel | Stranglethorn Vale 26.9 77.2 | Krazek
turnin The Art of the Imbue | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
turnin The Great Silver Deceiver | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept Expert Blacksmith! | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
turnin Expert Blacksmith! | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept Enticing Negolash | Stranglethorn Vale 32.5 82.0 | Ruined Lifeboat
turnin Enticing Negolash | Stranglethorn Vale 32.5 82.0 | Ruined Lifeboat
accept Dressing the Part | Stranglethorn Vale 30.6 90.6 | Fleet Master Firallon
turnin Dressing the Part | Stranglethorn Vale 30.6 90.6 | Fleet Master Firallon
accept Arena Grandmaster | Stranglethorn Vale 29.6 47.4 | Short John Mithril
turnin Arena Grandmaster | Stranglethorn Vale 29.6 47.4 | Short John Mithril
accept Tribal Leatherworking #5148 | Stranglethorn Vale 36.6 34.1 | Se'Jib
turnin Tribal Leatherworking #5148 | Stranglethorn Vale 36.6 34.1 | Se'Jib
accept Enchanted Azsharite Fel Weaponry | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
turnin Enchanted Azsharite Fel Weaponry | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept Return to the Blasted Lands | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
accept Starglade the Elder | Stranglethorn Vale 53.1 18.4 | Elder Starglade
turnin Starglade the Elder | Stranglethorn Vale 53.1 18.4 | Elder Starglade
accept Traitor to the Bloodsail | Stranglethorn Vale 31.8 70.9 | Bloodsail Traitor
accept Avast Ye, Scallywag | Stranglethorn Vale 27.4 69.4 | "Pretty Boy" Duncan
accept Winterhoof the Elder | Stranglethorn Vale 26.5 76.5 | Elder Winterhoof
turnin Winterhoof the Elder | Stranglethorn Vale 26.5 76.5 | Elder Winterhoof
turnin Avast Ye, Scallywag | Stranglethorn Vale 30.6 90.6 | Fleet Master Firallon
accept Avast Ye, Admiral! | Stranglethorn Vale 30.6 90.6 | Fleet Master Firallon
do Avast Ye, Admiral! | Stranglethorn Vale 27.2 76.9
turnin Avast Ye, Admiral! | Stranglethorn Vale 30.6 90.6 | Fleet Master Firallon
do Traitor to the Bloodsail | Duskwood 25.1 38.2
turnin Traitor to the Bloodsail | Stranglethorn Vale 31.8 70.9 | Bloodsail Traitor
accept A Bijou for Zanza | Stranglethorn Vale 14.5 15.8 | Vinchaxa
accept A Collection of Heads | Stranglethorn Vale 15.3 15.5 | Exzhal
accept Essence Mangoes | Stranglethorn Vale 15.1 16.0 | Rin'wosho the Trader
accept Gurubashi, Vilebranch, and Witherbark Coins | Stranglethorn Vale 14.5 15.8 | Vinchaxa
accept Sandfury, Skullsplitter, and Bloodscalp Coins | Stranglethorn Vale 14.5 15.8 | Vinchaxa
accept Signets of the Zandalar | Stranglethorn Vale 15.1 16.0 | Rin'wosho the Trader
accept Zanza's Potent Potables | Stranglethorn Vale 15.1 16.0 | Rin'wosho the Trader
accept Zulian, Razzashi, and Hakkari Coins | Stranglethorn Vale 14.5 15.8 | Vinchaxa
turnin A Bijou for Zanza | Stranglethorn Vale 14.5 15.8 | Vinchaxa
turnin A Collection of Heads | Stranglethorn Vale 15.3 15.5 | Exzhal
turnin Essence Mangoes | Stranglethorn Vale 15.1 16.0 | Rin'wosho the Trader
turnin Gurubashi, Vilebranch, and Witherbark Coins | Stranglethorn Vale 14.5 15.8 | Vinchaxa
turnin Sandfury, Skullsplitter, and Bloodscalp Coins | Stranglethorn Vale 14.5 15.8 | Vinchaxa
turnin Signets of the Zandalar | Stranglethorn Vale 15.1 16.0 | Rin'wosho the Trader
turnin Zanza's Potent Potables | Stranglethorn Vale 15.1 16.0 | Rin'wosho the Trader
turnin Zulian, Razzashi, and Hakkari Coins | Stranglethorn Vale 14.5 15.8 | Vinchaxa
accept Enchanted South Seas Kelp #8110 | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Kezan's Taint #8106 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Kezan's Unstoppable Taint | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Augur's Belt | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Paragons of Power: The Augur's Bracers | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Paragons of Power: The Augur's Hauberk | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Paragons of Power: The Confessor's Bindings | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Confessor's Mantle | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Confessor's Wraps | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Demoniac's Mantle | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Demoniac's Robes | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Demoniac's Wraps | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Haruspex's Belt | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Paragons of Power: The Haruspex's Bracers | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Paragons of Power: The Haruspex's Tunic | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Paragons of Power: The Illusionist's Mantle | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Illusionist's Robes | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Paragons of Power: The Illusionist's Wraps | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Enchanted South Seas Kelp #8110 | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Kezan's Taint #8106 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Kezan's Unstoppable Taint | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Paragons of Power: The Augur's Belt | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Paragons of Power: The Augur's Bracers | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Paragons of Power: The Augur's Hauberk | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Paragons of Power: The Confessor's Bindings | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Paragons of Power: The Confessor's Mantle | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Paragons of Power: The Confessor's Wraps | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Paragons of Power: The Demoniac's Mantle | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Paragons of Power: The Demoniac's Robes | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Paragons of Power: The Demoniac's Wraps | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Paragons of Power: The Haruspex's Belt | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Paragons of Power: The Haruspex's Bracers | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Paragons of Power: The Haruspex's Tunic | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Paragons of Power: The Illusionist's Mantle | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Paragons of Power: The Illusionist's Robes | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Paragons of Power: The Illusionist's Wraps | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Enchanted South Seas Kelp #8111 | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Kezan's Taint #8107 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Pristine Enchanted South Seas Kelp | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept The All-Seeing Eye of Zuldazar | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept The Eye of Zuldazar #8049 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept The Jewel of Kajaro | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept The Pebble of Kajaro #8102 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept The Unmarred Vision of Voodress | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Vision of Voodress #8116 | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Paragons of Power: The Madcap's Bracers | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Paragons of Power: The Madcap's Mantle | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Paragons of Power: The Madcap's Tunic | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Paragons of Power: The Predator's Belt | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Paragons of Power: The Predator's Bracers | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Paragons of Power: The Predator's Mantle | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Paragons of Power: The Vindicator's Armguards | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept Paragons of Power: The Vindicator's Belt | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept Paragons of Power: The Vindicator's Breastplate | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin Paragons of Power: The Madcap's Bracers | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Paragons of Power: The Madcap's Mantle | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Paragons of Power: The Madcap's Tunic | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Paragons of Power: The Predator's Belt | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Paragons of Power: The Predator's Bracers | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Paragons of Power: The Predator's Mantle | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Paragons of Power: The Vindicator's Armguards | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin Paragons of Power: The Vindicator's Belt | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin Paragons of Power: The Vindicator's Breastplate | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept Strength of Mount Mugamba #8042 | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept The Maelstrom's Tendril #8145 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept The Maelstrom's Wrath | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept The Rage of Mount Mugamba | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept Zandalarian Shadow Mastery Talisman | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Zandalarian Shadow Talisman #8142 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Paragons of Power: The Freethinker's Armguards | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept Paragons of Power: The Freethinker's Belt | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept Paragons of Power: The Freethinker's Breastplate | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin Strength of Mount Mugamba #8042 | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin The Maelstrom's Tendril #8145 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin The Maelstrom's Wrath | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin The Rage of Mount Mugamba | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin Zandalarian Shadow Mastery Talisman | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Zandalarian Shadow Talisman #8142 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Paragons of Power: The Freethinker's Armguards | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin Paragons of Power: The Freethinker's Belt | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin Paragons of Power: The Freethinker's Breastplate | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept Strength of Mount Mugamba #8041 | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept The Maelstrom's Tendril #8146 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Zandalarian Shadow Talisman #8141 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Strength of Mount Mugamba #8041 | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin The Maelstrom's Tendril #8146 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Zandalarian Shadow Talisman #8141 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Strength of Mount Mugamba #8043 | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
accept The Maelstrom's Tendril #8147 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
accept Zandalarian Shadow Talisman #8143 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Strength of Mount Mugamba #8043 | Stranglethorn Vale 15.3 14.4 | Jin'rokh the Breaker
turnin The Maelstrom's Tendril #8147 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Zandalarian Shadow Talisman #8143 | Stranglethorn Vale 14.1 13.7 | Falthir the Sightless
turnin Enchanted South Seas Kelp #8111 | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Kezan's Taint #8107 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Pristine Enchanted South Seas Kelp | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin The All-Seeing Eye of Zuldazar | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin The Eye of Zuldazar #8049 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin The Jewel of Kajaro | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin The Pebble of Kajaro #8102 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin The Unmarred Vision of Voodress | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Vision of Voodress #8116 | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Enchanted South Seas Kelp #8112 | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Kezan's Taint #8108 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept The Eye of Zuldazar #8050 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept The Pebble of Kajaro #8103 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Vision of Voodress #8118 | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Enchanted South Seas Kelp #8112 | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin Kezan's Taint #8108 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin The Eye of Zuldazar #8050 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin The Pebble of Kajaro #8103 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Vision of Voodress #8118 | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept The Eye of Zuldazar #8051 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept The Pebble of Kajaro #8101 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
accept Vision of Voodress #8117 | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
turnin The Eye of Zuldazar #8051 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin The Pebble of Kajaro #8101 | Stranglethorn Vale 15.3 16.1 | Al'tabim the All-Seeing
turnin Vision of Voodress #8117 | Stranglethorn Vale 15.3 16.0 | Maywiki of Zuldazar
accept Master Angler | Stranglethorn Vale 27.4 76.9 | Riggle Bassbait
do Master Angler | Stranglethorn Vale 34.6 32.2
turnin Master Angler | Stranglethorn Vale 27.4 76.9 | Riggle Bassbait
# Turned in outside Stranglethorn Vale: on your way out of the zone.
turnin Components for the Enchanted Gold Bloodrobe #4782 | The Barrens 62.5 35.4 | Menara Voidrender
turnin Rumors for Kravel | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Trollbane | Arathi Highlands 73.8 34.0 | Zengu
turnin Goblin Sponsorship #1183 | Thousand Needles 80.2 75.9 | Pozzik
turnin Sunken Treasure #670 | Arathi Highlands 32.3 81.4 | Shakes O'Breen
turnin Marg Speaks | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
turnin Zanzil's Mixture and a Fool's Stout | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Stoley's Debt | Tanaris 67.1 24.0 | Stoley
turnin Galvan's Finest Pupil | Tanaris 51.4 28.8 | Trenton Lighthammer
turnin Tran'rek | Tanaris 51.6 26.8 | Tran'rek
turnin Return to the Blasted Lands | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
]==] },
{ name = "Swamp of Sorrows 35-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Swamp of Sorrows (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Encroaching Wildlife | Swamp of Sorrows 26.7 59.8 | Watcher Biggs
do Encroaching Wildlife | Swamp of Sorrows 30.4 38.9
accept Draenethyst Crystals | Swamp of Sorrows 26.0 31.4 | Magtoor
do Draenethyst Crystals | Swamp of Sorrows 57.4 24.9
accept Galen's Escape | Swamp of Sorrows 65.5 18.2 | Galen Goodward
turnin Galen's Escape | Swamp of Sorrows 47.8 39.8 | Galen's Strongbox
turnin Draenethyst Crystals | Swamp of Sorrows 26.0 31.4 | Magtoor
turnin Encroaching Wildlife | Swamp of Sorrows 26.7 59.8 | Watcher Biggs
accept The Lost Caravan | Swamp of Sorrows 26.7 59.8 | Watcher Biggs
do The Lost Caravan | Swamp of Sorrows 64.5 18.3
turnin The Lost Caravan | Swamp of Sorrows 26.7 59.8 | Watcher Biggs
accept Driftwood | Swamp of Sorrows 26.7 59.8 | Watcher Biggs
do Driftwood | Swamp of Sorrows 91.9 31.9
turnin Driftwood | Swamp of Sorrows 26.7 59.8 | Watcher Biggs
accept Deliver the Shipment | Swamp of Sorrows 26.7 59.8 | Watcher Biggs
accept Cortello's Riddle #625 | Swamp of Sorrows 22.9 48.2 | A Soggy Scroll
accept Warrior Kinship | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do Warrior Kinship | Blasted Lands 52.4 58.0
turnin Warrior Kinship | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept War on the Shadowsworn | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do War on the Shadowsworn | Blasted Lands 63.9 40.9
turnin War on the Shadowsworn | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept Voodoo Feathers | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept In Eranikus' Own Words | Swamp of Sorrows 13.7 71.7 | Itharius
turnin Voodoo Feathers | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept A Tale of Sorrow | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept Kirith | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin A Tale of Sorrow | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin Kirith | Swamp of Sorrows 34.3 66.1 ?
accept The Stones That Bind Us | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do The Stones That Bind Us | Blasted Lands 61.8 51.2
turnin The Stones That Bind Us | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept Heroes of Old #2702 | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin Heroes of Old #2702 | Swamp of Sorrows 34.3 66.1 ?
accept The Demon Hunter | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept Uniting the Shattered Amulet | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do Uniting the Shattered Amulet | Blasted Lands 66.7 29.2
turnin Uniting the Shattered Amulet | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept You Are Rakh'likh, Demon | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin You Are Rakh'likh, Demon | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
# Turned in outside Swamp of Sorrows: on your way out of the zone.
turnin Deliver the Shipment | Blasted Lands 66.5 21.4 | Quartermaster Lungertz
turnin Cortello's Riddle #625 | Dustwallow Marsh 31.1 66.1 | Musty Scroll
turnin In Eranikus' Own Words | Winterspring 67.8 27.4 | Umbranse the Spiritspeaker
turnin The Demon Hunter | Azshara 60.8 66.4 | Loramus Thalipedes
]==] },
{ name = "Swamp of Sorrows 35-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Swamp of Sorrows (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Cortello's Riddle #625 | Swamp of Sorrows 22.9 48.2 | A Soggy Scroll
accept Draenethyst Crystals | Swamp of Sorrows 26.0 31.4 | Magtoor
accept Lack of Surplus #698 | Swamp of Sorrows 44.7 57.2 | Dar
accept Fresh Meat | Swamp of Sorrows 44.7 57.2 | Dar
accept Neeka Bloodscar | Swamp of Sorrows 47.7 55.2 | Helgrum the Swift
accept Pool of Tears | Swamp of Sorrows 47.9 54.8 | Fel'zerul
do Lack of Surplus #698 | Swamp of Sorrows 53.6 56.0
do Pool of Tears | Swamp of Sorrows 71.9 60.5
turnin Lack of Surplus #698 | Swamp of Sorrows 81.3 81.0 | Tok'Kar
accept Lack of Surplus #699 | Swamp of Sorrows 81.3 81.0 | Tok'Kar
do Fresh Meat | Swamp of Sorrows 73.8 98.5
turnin Pool of Tears | Swamp of Sorrows 47.9 54.8 | Fel'zerul
accept The Atal'ai Exile | Swamp of Sorrows 47.9 54.8 | Fel'zerul
accept The Temple of Atal'Hakkar | Swamp of Sorrows 47.9 54.8 | Fel'zerul
do Draenethyst Crystals | Swamp of Sorrows 57.4 24.9
accept Galen's Escape | Swamp of Sorrows 65.5 18.2 | Galen Goodward
do Lack of Surplus #699 | Swamp of Sorrows 76.8 5.8
turnin Galen's Escape | Swamp of Sorrows 47.8 39.8 | Galen's Strongbox
turnin Draenethyst Crystals | Swamp of Sorrows 26.0 31.4 | Magtoor
turnin Lack of Surplus #699 | Swamp of Sorrows 81.3 81.0 | Tok'Kar
accept Threat From the Sea #1422 | Swamp of Sorrows 81.3 81.0 | Tok'Kar
turnin Threat From the Sea #1422 | Swamp of Sorrows 83.8 80.4 | Katar
accept Threat From the Sea #1426 | Swamp of Sorrows 83.8 80.4 | Katar
do Threat From the Sea #1426 | Swamp of Sorrows 62.3 81.0
turnin Threat From the Sea #1426 | Swamp of Sorrows 83.8 80.4 | Katar
accept Threat From the Sea #1427 | Swamp of Sorrows 83.8 80.4 | Katar
turnin Threat From the Sea #1427 | Swamp of Sorrows 81.3 81.0 | Tok'Kar
accept Continued Threat | Swamp of Sorrows 83.8 80.4 | Katar
do Continued Threat | Swamp of Sorrows 62.3 81.0
turnin Continued Threat | Swamp of Sorrows 83.8 80.4 | Katar
accept Fall From Grace | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin Fall From Grace | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept The Disgraced One | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin The Temple of Atal'Hakkar | Swamp of Sorrows 47.9 54.8 | Fel'zerul
turnin The Disgraced One | Swamp of Sorrows 47.8 54.9 | Dispatch Commander Ruag
accept The Missing Orders | Swamp of Sorrows 47.8 54.9 | Dispatch Commander Ruag
accept Elemental Mastery | Swamp of Sorrows 48.2 57.9 | Haromm
accept Warrior Kinship | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do Elemental Mastery | Westfall 68.6 73.5
do Warrior Kinship | Blasted Lands 52.4 58.0
turnin Warrior Kinship | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept War on the Shadowsworn | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do War on the Shadowsworn | Blasted Lands 63.9 40.9
turnin War on the Shadowsworn | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept Voodoo Feathers | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin The Missing Orders | Swamp of Sorrows 45.0 57.4 | Bengor
turnin Fresh Meat | Swamp of Sorrows 44.7 57.2 | Dar
accept The Swamp Talker | Swamp of Sorrows 45.0 57.4 | Bengor
accept In Eranikus' Own Words | Swamp of Sorrows 13.7 71.7 | Itharius
do The Swamp Talker | Swamp of Sorrows 62.6 88.1
turnin Voodoo Feathers | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin The Swamp Talker | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept A Tale of Sorrow | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin A Tale of Sorrow | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept The Stones That Bind Us | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
do The Stones That Bind Us | Blasted Lands 61.8 51.2
turnin The Stones That Bind Us | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept Heroes of Old #2702 | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin Heroes of Old #2702 | Swamp of Sorrows 34.3 66.1 ?
accept Kirith | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept The Demon Hunter | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept Uniting the Shattered Amulet | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin Kirith | Swamp of Sorrows 34.3 66.1 ?
do Uniting the Shattered Amulet | Blasted Lands 66.7 29.2
turnin Uniting the Shattered Amulet | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
accept You Are Rakh'likh, Demon | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin You Are Rakh'likh, Demon | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
# Turned in outside Swamp of Sorrows: on your way out of the zone.
turnin Neeka Bloodscar | Badlands 6.5 47.2 | Neeka Bloodscar
turnin Cortello's Riddle #625 | Dustwallow Marsh 31.1 66.1 | Musty Scroll
turnin The Atal'ai Exile | The Hinterlands 33.8 75.2 | Atal'ai Exile
turnin Elemental Mastery | Alterac Mountains 80.5 66.9 | Bath'rah the Windwatcher
turnin In Eranikus' Own Words | Winterspring 67.8 27.4 | Umbranse the Spiritspeaker
turnin The Demon Hunter | Azshara 60.8 66.4 | Loramus Thalipedes
]==] },
{ name = "Westfall 10-44 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Westfall (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The People's Militia #12 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept Patrolling Westfall | Westfall 56.4 47.6 | Captain Danuvin
accept Report to Gryan Stoutmantle | Westfall 56.0 31.2 | Farmer Saldean
accept Goretusk Liver Pie | Westfall 56.4 30.5 | Salma Saldean
accept The Killing Fields | Westfall 56.0 31.2 | Farmer Saldean
do Goretusk Liver Pie | Westfall 49.8 23.5
do The People's Militia #12 | Westfall 43.9 25.2
accept Westfall Stew #36 | Westfall 59.9 19.4 | Verna Furlbrow
accept The Forgotten Heirloom | Westfall 60.0 19.4 | Farmer Furlbrow
accept Poor Old Blanchy | Westfall 59.9 19.4 | Verna Furlbrow
do The Forgotten Heirloom | Westfall 49.3 19.3
turnin Westfall Stew #36 | Westfall 56.4 30.5 | Salma Saldean
accept Westfall Stew #38 | Westfall 56.4 30.5 | Salma Saldean
do Westfall Stew #38 | Westfall 54.8 23.2
do The Killing Fields | Westfall 38.0 47.8
do Poor Old Blanchy | Westfall 45.6 69.8
do Patrolling Westfall | Westfall 60.9 74.5
turnin The People's Militia #12 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept A Swift Message | Westfall 57.0 47.2 | Quartermaster Lewis
accept The People's Militia #13 | Westfall 56.3 47.5 | Gryan Stoutmantle
turnin A Swift Message | Westfall 56.6 52.6 | Thor
accept Continue to Stormwind | Westfall 56.6 52.6 | Thor
do The People's Militia #13 | Westfall 29.2 51.0
turnin Westfall Stew #38 | Westfall 56.4 30.5 | Salma Saldean
turnin Goretusk Liver Pie | Westfall 56.4 30.5 | Salma Saldean
turnin The Killing Fields | Westfall 56.0 31.2 | Farmer Saldean
accept Red Leather Bandanas | Westfall 54.0 53.0 | Scout Galiaan
do Red Leather Bandanas | Westfall 49.3 77.3
turnin Red Leather Bandanas | Westfall 54.0 53.0 | Scout Galiaan
turnin The Forgotten Heirloom | Westfall 60.0 19.4 | Farmer Furlbrow
turnin Poor Old Blanchy | Westfall 59.9 19.4 | Verna Furlbrow
accept Captain Sander's Hidden Treasure #138 | Westfall 25.9 47.8 | Captain's Footlocker
turnin Captain Sander's Hidden Treasure #138 | Westfall 40.5 47.8 | Broken Barrel
accept Captain Sander's Hidden Treasure #139 | Westfall 40.5 47.8 | Broken Barrel
accept Thunderbrew Lager | Westfall 44.6 80.2 | Grimbooze Thunderbrew
accept Keeper of the Flame | Westfall 30.0 86.0 | Captain Grayson
accept The Coast Isn't Clear | Westfall 30.0 86.0 | Captain Grayson
accept The Coastal Menace | Westfall 30.0 86.0 | Captain Grayson
do Thunderbrew Lager | Westfall 49.0 33.8
do Keeper of the Flame | Westfall 49.0 33.8
turnin Captain Sander's Hidden Treasure #139 | Westfall 40.6 17.0 | Old Jug
accept Captain Sander's Hidden Treasure #140 | Westfall 40.6 17.0 | Old Jug
turnin Captain Sander's Hidden Treasure #140 | Westfall 26.0 16.9 | Locked Chest
turnin The People's Militia #13 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept The People's Militia #14 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept Messenger to Westfall #144 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept The Defias Brotherhood #65 | Westfall 56.3 47.5 | Gryan Stoutmantle
do The People's Militia #14 | Westfall 46.4 78.3
accept The Defias Brotherhood #135 | Westfall 56.3 47.5 | Gryan Stoutmantle
do The Coast Isn't Clear | Westfall 28.4 70.3
do The Coastal Menace | Westfall 29.3 76.0
turnin The Coast Isn't Clear | Westfall 30.0 86.0 | Captain Grayson
turnin Keeper of the Flame | Westfall 30.0 86.0 | Captain Grayson
turnin The Coastal Menace | Westfall 30.0 86.0 | Captain Grayson
accept The Defias Brotherhood #142 | Westfall 56.3 47.5 | Gryan Stoutmantle
do The Defias Brotherhood #142 | Westfall 45.1 69.3
turnin The Defias Brotherhood #142 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept The Defias Brotherhood #155 | Westfall 55.7 47.5 | The Defias Traitor
turnin The Defias Brotherhood #155 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept Red Silk Bandanas | Westfall 56.7 47.4 | Scout Riell
accept The Defias Brotherhood #166 | Westfall 56.3 47.5 | Gryan Stoutmantle
do Red Silk Bandanas | Westfall 42.9 72.6
accept Klaven's Tower | Westfall 68.5 70.1 | Agent Kearnen
do Klaven's Tower | Westfall 70.4 73.9
accept The Tome of Valor #1651 | Westfall 41.7 89.2 | Daphne Stilwell
turnin The Tome of Valor #1651 | Westfall 41.7 89.2 | Daphne Stilwell
accept The Tome of Valor #1652 | Westfall 41.7 89.2 | Daphne Stilwell
accept The Legend of Stalvan #68 | Westfall 41.5 66.7 | Old Footlocker
turnin Thunderbrew Lager | Westfall 44.6 80.2 | Grimbooze Thunderbrew
accept Sweet Amber #48 | Westfall 44.6 80.2 | Grimbooze Thunderbrew
do Sweet Amber #48 | Stranglethorn Vale 29.0 61.9
turnin Sweet Amber #48 | Westfall 44.6 80.2 | Grimbooze Thunderbrew
accept Sweet Amber #49 | Westfall 44.6 80.2 | Grimbooze Thunderbrew
do Sweet Amber #49 | Swamp of Sorrows 62.5 23.1
turnin Sweet Amber #49 | Westfall 44.6 80.2 | Grimbooze Thunderbrew
accept Sweet Amber #50 | Westfall 44.6 80.2 | Grimbooze Thunderbrew
do Sweet Amber #50 | Badlands 9.6 93.4
turnin Sweet Amber #50 | Westfall 44.6 80.2 | Grimbooze Thunderbrew
accept Sweet Amber #51 | Westfall 44.6 80.2 | Grimbooze Thunderbrew
do Sweet Amber #51 | Feralas 55.4 67.6
turnin Sweet Amber #51 | Westfall 44.6 80.2 | Grimbooze Thunderbrew
accept Sweet Amber #53 | Westfall 44.6 80.2 | Grimbooze Thunderbrew
do Sweet Amber #53 | Searing Gorge 54.5 50.5
turnin Sweet Amber #53 | Westfall 44.6 80.2 | Grimbooze Thunderbrew
turnin Red Silk Bandanas | Westfall 56.7 47.4 | Scout Riell
turnin Patrolling Westfall | Westfall 56.4 47.6 | Captain Danuvin
turnin Report to Gryan Stoutmantle | Westfall 56.3 47.5 | Gryan Stoutmantle
turnin The People's Militia #14 | Westfall 56.3 47.5 | Gryan Stoutmantle
turnin The Defias Brotherhood #166 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept Skychaser the Elder | Westfall 56.6 47.1 | Elder Skychaser
turnin Skychaser the Elder | Westfall 56.6 47.1 | Elder Skychaser
# Turned in outside Westfall: on your way out of the zone.
turnin Continue to Stormwind | Stormwind City 77.2 61.0 | Osric Strang
turnin Messenger to Westfall #144 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
turnin The Defias Brotherhood #65 | Redridge Mountains 21.4 45.4 | Wiley the Black
turnin The Defias Brotherhood #135 | Stormwind City 78.3 70.7 | Master Mathias Shaw
turnin Klaven's Tower | Stormwind City 78.3 70.7 | Master Mathias Shaw
turnin The Tome of Valor #1652 | Stormwind City 50.5 47.5 | Duthorian Rall
turnin The Legend of Stalvan #68 | Duskwood 72.5 46.9 | Clerk Daltry
]==] },
{ name = "Wetlands 21-33 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Wetlands (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Absent Minded Prospector #943 | Wetlands 10.8 60.4 | Archaeologist Flagongut
accept Fiora Longears | Wetlands 10.0 58.0 | Red Jack Flint
accept Digging Through the Ooze | Wetlands 11.8 58.0 | Sida
accept Young Crocolisk Skins | Wetlands 8.6 55.7 | James Halloran
do The Absent Minded Prospector #943 | Wetlands 24.2 48.3
accept Daily Delivery | Wetlands 49.9 39.4 | Einar Stonegrip
do Digging Through the Ooze | Wetlands 44.3 24.7
accept A Dark Threat Looms #274 | Wetlands 50.0 18.2 | Ashlan Stonesmirk
do Young Crocolisk Skins | Wetlands 65.4 71.0
turnin Digging Through the Ooze | Wetlands 11.8 58.0 | Sida
turnin Young Crocolisk Skins | Wetlands 8.6 55.7 | James Halloran
accept Apprentice's Duties | Wetlands 8.6 55.7 | James Halloran
accept Claws from the Deep | Wetlands 8.3 58.6 | Karl Boran
accept The Greenwarden | Wetlands 10.9 59.6 | First Mate Fitzsimmons
do Claws from the Deep | Wetlands 12.2 39.1
do Apprentice's Duties | Wetlands 19.2 23.0
accept Tramping Paws | Wetlands 56.4 40.4 | Rethiel the Greenwarden
do Tramping Paws | Wetlands 60.3 73.8
turnin Tramping Paws | Wetlands 56.4 40.4 | Rethiel the Greenwarden
accept Fire Taboo | Wetlands 56.4 40.4 | Rethiel the Greenwarden
do Fire Taboo | Wetlands 45.6 34.4
turnin Fire Taboo | Wetlands 56.4 40.4 | Rethiel the Greenwarden
accept Blisters on The Land | Wetlands 56.4 40.4 | Rethiel the Greenwarden
do Blisters on The Land | Wetlands 27.4 37.1
turnin Daily Delivery | Wetlands 8.6 55.7 | James Halloran
turnin Apprentice's Duties | Wetlands 8.6 55.7 | James Halloran
turnin Claws from the Deep | Wetlands 8.3 58.6 | Karl Boran
accept Reclaiming Goods | Wetlands 8.3 58.6 | Karl Boran
accept In Search of The Excavation Team #305 | Wetlands 11.5 52.2 | Tarrel Rockweaver
turnin Reclaiming Goods | Wetlands 13.5 41.4 | Damaged Crate
accept The Search Continues | Wetlands 13.5 41.4 | Damaged Crate
turnin The Search Continues | Wetlands 13.6 38.2 | Sealed Barrel
accept Search More Hovels | Wetlands 13.6 38.2 | Sealed Barrel
turnin Search More Hovels | Wetlands 13.9 34.8 | Half-buried Barrel
accept Return the Statuette | Wetlands 13.9 34.8 | Half-buried Barrel
turnin Return the Statuette | Wetlands 8.3 58.6 | Karl Boran
turnin In Search of The Excavation Team #305 | Wetlands 38.9 52.3 | Merrin Rockweaver
accept In Search of The Excavation Team #306 | Wetlands 38.9 52.3 | Merrin Rockweaver
turnin The Greenwarden | Wetlands 56.4 40.4 | Rethiel the Greenwarden
turnin Blisters on The Land | Wetlands 56.4 40.4 | Rethiel the Greenwarden
accept Ormer's Revenge #294 | Wetlands 38.2 50.9 | Ormer Ironbraid
do Ormer's Revenge #294 | Wetlands 22.2 53.5
turnin In Search of The Excavation Team #306 | Wetlands 11.5 52.2 | Tarrel Rockweaver
turnin Ormer's Revenge #294 | Wetlands 38.2 50.9 | Ormer Ironbraid
accept Ormer's Revenge #295 | Wetlands 38.2 50.9 | Ormer Ironbraid
do Ormer's Revenge #295 | Wetlands 31.8 46.9
turnin Ormer's Revenge #295 | Wetlands 38.2 50.9 | Ormer Ironbraid
accept Ormer's Revenge #296 | Wetlands 38.2 50.9 | Ormer Ironbraid
do Ormer's Revenge #296 | Wetlands 33.3 51.5
turnin Ormer's Revenge #296 | Wetlands 38.2 50.9 | Ormer Ironbraid
accept The Third Fleet | Wetlands 10.9 59.6 | First Mate Fitzsimmons
accept Lightforge Iron | Wetlands 10.6 60.6 | Glorin Steelbrow
turnin Lightforge Iron | Wetlands 12.1 64.2 | Waterlogged Chest
accept The Lost Ingots | Wetlands 12.1 64.2 | Waterlogged Chest
do The Lost Ingots | Wetlands 25.7 17.0
turnin The Lost Ingots | Wetlands 10.6 60.6 | Glorin Steelbrow
accept Blessed Arm | Wetlands 10.6 60.6 | Glorin Steelbrow
accept Lightforge Ingots | Wetlands 10.6 60.6 | Glorin Steelbrow
do Lightforge Ingots | Wetlands 25.7 17.0
do The Third Fleet | The Barrens 49.6 84.3
turnin The Third Fleet | Wetlands 10.9 59.6 | First Mate Fitzsimmons
accept The Cursed Crew | Wetlands 10.9 59.6 | First Mate Fitzsimmons
do The Cursed Crew | Wetlands 15.0 23.7
turnin The Cursed Crew | Wetlands 10.9 59.6 | First Mate Fitzsimmons
accept Lifting the Curse | Wetlands 10.9 59.6 | First Mate Fitzsimmons
accept Report to Captain Stoutfist | Wetlands 10.1 56.9 | Valstag Ironjaw
turnin Report to Captain Stoutfist | Wetlands 9.9 57.5 | Captain Stoutfist
accept War Banners | Wetlands 9.9 57.5 | Captain Stoutfist
do Lifting the Curse | Wetlands 15.4 23.6
turnin Lifting the Curse | Wetlands 14.4 24.0 | Intrepid's Locked Strongbox
accept The Eye of Paleth | Wetlands 14.4 24.0 | Intrepid's Locked Strongbox
do War Banners | Wetlands 45.8 45.4
turnin The Eye of Paleth | Wetlands 10.6 60.6 | Glorin Steelbrow
accept Cleansing the Eye | Wetlands 10.6 60.6 | Glorin Steelbrow
accept Fall of Dun Modr | Wetlands 10.8 55.9 | Harlo Barnaby
accept Uncovering the Past | Wetlands 38.8 52.4 | Prospector Whelgar
do Uncovering the Past | Wetlands 36.2 50.0
turnin Uncovering the Past | Wetlands 38.8 52.4 | Prospector Whelgar
accept The Dark Iron War | Wetlands 49.7 18.2 | Motley Garmason
do The Dark Iron War | Wetlands 59.9 23.0
turnin The Dark Iron War | Wetlands 49.7 18.2 | Motley Garmason
accept The Fury Runs Deep | Wetlands 49.7 18.2 | Motley Garmason
turnin War Banners | Wetlands 9.9 57.5 | Captain Stoutfist
accept Nek'rosh's Gambit | Wetlands 9.9 57.5 | Captain Stoutfist
turnin Nek'rosh's Gambit | Wetlands 47.5 47.0 | Dragonmaw Catapult
accept Defeat Nek'rosh | Wetlands 47.5 47.0 | Dragonmaw Catapult
do Defeat Nek'rosh | Wetlands 53.5 54.7
turnin Defeat Nek'rosh | Wetlands 9.9 57.5 | Captain Stoutfist
accept The Thandol Span #631 | Wetlands 49.9 18.2 | Rhag Garmason
accept A Grim Task | Wetlands 49.8 18.3 | Longbraid the Grim
do A Grim Task | Wetlands 60.0 24.9
turnin The Thandol Span #631 | Wetlands 51.3 8.0 | Ebenezer Rustlocke's Corpse
accept The Thandol Span #632 | Wetlands 51.3 8.0 | Ebenezer Rustlocke's Corpse
turnin The Thandol Span #632 | Wetlands 49.9 18.2 | Rhag Garmason
accept The Thandol Span #633 | Wetlands 49.9 18.2 | Rhag Garmason
turnin Lightforge Ingots | Wetlands 10.6 60.6 | Glorin Steelbrow
turnin The Absent Minded Prospector #943 | Wetlands 10.8 60.4 | Archaeologist Flagongut
accept The Missing Diplomat #1249 | Wetlands 10.6 60.8 | Mikhail
turnin The Missing Diplomat #1249 | Wetlands 10.6 60.8 | Mikhail
accept The Missing Diplomat #1250 | Wetlands 10.5 60.3 | Tapoke "Slim" Jahn
turnin The Missing Diplomat #1250 | Wetlands 10.6 60.8 | Mikhail
accept The Missing Diplomat #1264 | Wetlands 10.6 60.8 | Mikhail
do The Thandol Span #633 | Arathi Highlands 48.8 88.0
turnin Fall of Dun Modr | Wetlands 49.8 18.3 | Longbraid the Grim
turnin The Fury Runs Deep | Wetlands 49.7 18.2 | Motley Garmason
turnin A Grim Task | Wetlands 49.8 18.3 | Longbraid the Grim
turnin The Thandol Span #633 | Wetlands 49.9 18.2 | Rhag Garmason
accept Plea To The Alliance | Wetlands 49.9 18.2 | Rhag Garmason
accept James Hyal #1302 | Wetlands 8.4 61.8 | Vincent Hyal
# Turned in outside Wetlands: on your way out of the zone.
turnin A Dark Threat Looms #274 | Loch Modan 46.0 13.6 | Chief Engineer Hinderweir VII
turnin Fiora Longears | Dustwallow Marsh 66.5 45.2 | Fiora Longears
turnin Blessed Arm | Stormwind City 59.7 33.8 | Grimand Elmore
turnin Cleansing the Eye | Stormwind City 50.3 45.5 | Archbishop Benedictus
turnin Plea To The Alliance | Arathi Highlands 45.8 47.6 | Captain Nials
turnin The Missing Diplomat #1264 | Dustwallow Marsh 68.0 48.7 | Commander Samaul
turnin James Hyal #1302 | Dustwallow Marsh 67.9 48.2 | Clerk Lendry
]==] },
{ name = "Teldrassil 1-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Teldrassil (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Emerald Dreamcatcher | Teldrassil 55.6 57.0 | Tallonkai Swiftroot
accept Dolanaar Delivery | Teldrassil 61.2 47.6 | Porthannius
accept The Balance of Nature #456 | Teldrassil 58.7 44.3 | Conservator Ilthalaine
accept The Woodland Protector #458 | Teldrassil 59.9 42.5 | Melithar Staghelm
do The Balance of Nature #456 | Teldrassil 63.4 42.1
turnin The Woodland Protector #458 | Teldrassil 57.8 45.2 | Tarindrella
turnin The Balance of Nature #456 | Teldrassil 58.7 44.3 | Conservator Ilthalaine
accept Encrypted Sigil | Teldrassil 58.7 44.3 | Conservator Ilthalaine
accept Etched Sigil | Teldrassil 58.7 44.3 | Conservator Ilthalaine
accept Hallowed Sigil | Teldrassil 58.7 44.3 | Conservator Ilthalaine
accept Simple Sigil | Teldrassil 58.7 44.3 | Conservator Ilthalaine
accept Verdant Sigil | Teldrassil 58.7 44.3 | Conservator Ilthalaine
accept The Balance of Nature #457 | Teldrassil 58.7 44.3 | Conservator Ilthalaine
accept The Woodland Protector #459 | Teldrassil 57.8 45.2 | Tarindrella
do The Woodland Protector #459 | Teldrassil 55.8 41.6
do The Balance of Nature #457 | Teldrassil 60.0 36.0
turnin Encrypted Sigil | Teldrassil 59.6 38.7 | Frahun Shadewhisper
turnin Simple Sigil | Teldrassil 59.6 38.4 | Alyissia
accept A Good Friend | Teldrassil 60.9 42.0 | Dirania Silvershine
turnin Etched Sigil | Teldrassil 58.7 40.4 | Ayanna Everstride
turnin Hallowed Sigil | Teldrassil 59.2 40.4 | Shanda
turnin Verdant Sigil | Teldrassil 58.6 40.3 | Mardant Strongoak
turnin The Woodland Protector #459 | Teldrassil 57.8 45.2 | Tarindrella
turnin The Balance of Nature #457 | Teldrassil 58.7 44.3 | Conservator Ilthalaine
accept Webwood Venom | Teldrassil 57.8 41.6 | Gilshalan Windwalker
do Webwood Venom | Teldrassil 57.7 27.4
turnin A Good Friend | Teldrassil 54.6 33.0 | Iverron
accept A Friend in Need | Teldrassil 54.6 33.0 | Iverron
turnin Webwood Venom | Teldrassil 57.8 41.6 | Gilshalan Windwalker
accept Webwood Egg | Teldrassil 57.8 41.6 | Gilshalan Windwalker
turnin A Friend in Need | Teldrassil 60.9 42.0 | Dirania Silvershine
accept Iverron's Antidote #3521 | Teldrassil 60.9 42.0 | Dirania Silvershine
do Iverron's Antidote #3521 | Teldrassil 56.3 34.6
do Webwood Egg | Teldrassil 57.0 26.5
turnin Webwood Egg | Teldrassil 57.8 41.6 | Gilshalan Windwalker
accept Tenaron's Summons | Teldrassil 57.8 41.6 | Gilshalan Windwalker
turnin Tenaron's Summons | Teldrassil 59.1 39.4 | Tenaron Stormgrip
accept Crown of the Earth #921 | Teldrassil 59.1 39.4 | Tenaron Stormgrip
turnin Crown of the Earth #921 | Teldrassil 59.1 39.4 | Tenaron Stormgrip
accept Crown of the Earth #928 | Teldrassil 59.1 39.4 | Tenaron Stormgrip
turnin Iverron's Antidote #3521 | Teldrassil 60.9 42.0 | Dirania Silvershine
accept Iverron's Antidote #3522 | Teldrassil 60.9 42.0 | Dirania Silvershine
accept Zenn's Bidding | Teldrassil 60.5 56.3 | Zenn Foulhoof
accept Denalan's Earth | Teldrassil 56.1 57.7 | Syral Bladeleaf
accept A Troubling Breeze | Teldrassil 56.0 57.3 | Athridas Bearmantle
accept Twisted Hatred | Teldrassil 55.6 57.0 | Tallonkai Swiftroot
accept Elixirs for the Bladeleafs | Teldrassil 56.1 57.7 | Syral Bladeleaf
turnin Crown of the Earth #928 | Teldrassil 56.1 61.7 | Corithras Moonrage
accept Crown of the Earth #929 | Teldrassil 56.1 61.7 | Corithras Moonrage
accept Recipe of the Kaldorei | Teldrassil 57.1 61.3 | Zarrin
turnin Denalan's Earth | Teldrassil 60.9 68.5 | Denalan
accept Timberling Seeds | Teldrassil 60.9 68.5 | Denalan
accept Timberling Sprouts | Teldrassil 60.9 68.5 | Denalan
accept Oakenscowl | Teldrassil 60.9 68.5 | Denalan
do Timberling Sprouts | Teldrassil 60.1 70.5
do Timberling Seeds | Teldrassil 54.5 69.8
do Oakenscowl | Teldrassil 53.8 75.1
accept The Sleeping Druid | Teldrassil 44.9 61.6 | Oben Rageclaw
do The Sleeping Druid | Teldrassil 37.4 67.0
turnin The Sleeping Druid | Teldrassil 44.9 61.6 | Oben Rageclaw
accept Druid of the Claw | Teldrassil 44.9 61.6 | Oben Rageclaw
do Druid of the Claw | Teldrassil 45.5 58.6
do Twisted Hatred | Teldrassil 51.2 50.8
do Zenn's Bidding | Teldrassil 45.2 42.6
turnin Iverron's Antidote #3522 | Teldrassil 54.6 33.0 | Iverron
do The Emerald Dreamcatcher | Teldrassil 68.0 59.6
turnin A Troubling Breeze | Teldrassil 66.3 58.5 | Gaerolas Talvethren
accept Gnarlpine Corruption | Teldrassil 66.3 58.5 | Gaerolas Talvethren
turnin Zenn's Bidding | Teldrassil 60.5 56.3 | Zenn Foulhoof
turnin Elixirs for the Bladeleafs | Teldrassil 56.1 57.7 | Syral Bladeleaf
turnin Twisted Hatred | Teldrassil 55.6 57.0 | Tallonkai Swiftroot
turnin The Emerald Dreamcatcher | Teldrassil 55.6 57.0 | Tallonkai Swiftroot
turnin Gnarlpine Corruption | Teldrassil 56.0 57.3 | Athridas Bearmantle
accept Seek Redemption! | Teldrassil 56.1 57.7 | Syral Bladeleaf
accept Ferocitas the Dream Eater | Teldrassil 55.6 57.0 | Tallonkai Swiftroot
accept The Relics of Wakening | Teldrassil 56.0 57.3 | Athridas Bearmantle
accept The Road to Darnassus | Teldrassil 54.6 58.5 | Moon Priestess Amara
do Seek Redemption! | Teldrassil 54.2 65.5
do The Relics of Wakening | Teldrassil 45.6 57.4
do The Road to Darnassus | Teldrassil 46.2 51.1
accept In Favor of Elune | Teldrassil 59.2 40.4 | Shanda
do Ferocitas the Dream Eater | Teldrassil 68.6 52.3
turnin Seek Redemption! | Teldrassil 60.5 56.3 | Zenn Foulhoof
turnin The Relics of Wakening | Teldrassil 56.0 57.3 | Athridas Bearmantle
turnin In Favor of Elune | Teldrassil 55.6 56.8 | Laurna Morninglight
turnin Ferocitas the Dream Eater | Teldrassil 55.6 57.0 | Tallonkai Swiftroot
accept Garments of the Moon | Teldrassil 55.6 56.8 | Laurna Morninglight
accept Ursal the Mauler | Teldrassil 56.0 57.3 | Athridas Bearmantle
do Garments of the Moon | Teldrassil 57.2 63.5
turnin Crown of the Earth #929 | Teldrassil 56.1 61.7 | Corithras Moonrage
accept Crown of the Earth #933 | Teldrassil 56.1 61.7 | Corithras Moonrage
turnin Crown of the Earth #933 | Teldrassil 56.1 61.7 | Corithras Moonrage
accept Crown of the Earth #7383 | Teldrassil 56.1 61.7 | Corithras Moonrage
turnin Crown of the Earth #7383 | Teldrassil 56.1 61.7 | Corithras Moonrage
accept Crown of the Earth #935 | Teldrassil 56.1 61.7 | Corithras Moonrage
turnin Dolanaar Delivery | Teldrassil 55.6 59.8 | Innkeeper Keldamyr
turnin The Road to Darnassus | Teldrassil 54.6 58.5 | Moon Priestess Amara
turnin Garments of the Moon | Teldrassil 55.6 56.8 | Laurna Morninglight
turnin Druid of the Claw | Teldrassil 44.9 61.6 | Oben Rageclaw
accept The Glowing Fruit | Teldrassil 42.6 76.2 | Strange Fruited Plant
do Ursal the Mauler | Teldrassil 38.8 79.8
turnin Timberling Sprouts | Teldrassil 60.9 68.5 | Denalan
turnin Timberling Seeds | Teldrassil 60.9 68.5 | Denalan
turnin Oakenscowl | Teldrassil 60.9 68.5 | Denalan
turnin The Glowing Fruit | Teldrassil 60.9 68.5 | Denalan
accept Rellian Greenspyre | Teldrassil 60.9 68.5 | Denalan
turnin Ursal the Mauler | Teldrassil 56.0 57.3 | Athridas Bearmantle
accept The Enchanted Glade | Teldrassil 38.3 34.4 | Sentinel Arynia Cloudsbreak
accept The Shimmering Frond | Teldrassil 34.6 28.8 | Strange Fronded Plant
accept Mist | Teldrassil 31.5 31.6 | Mist
do The Enchanted Glade | Teldrassil 37.9 43.7
turnin Mist | Teldrassil 38.3 34.4 | Sentinel Arynia Cloudsbreak
turnin The Enchanted Glade | Teldrassil 38.3 34.4 | Sentinel Arynia Cloudsbreak
accept Teldrassil | Teldrassil 38.3 34.4 | Sentinel Arynia Cloudsbreak
turnin The Shimmering Frond | Teldrassil 60.9 68.5 | Denalan
accept The Sprouted Fronds | Teldrassil 60.8 68.6 | Sprouted Frond
accept Planting the Heart | Teldrassil 60.9 68.5 | Denalan
turnin The Sprouted Fronds | Teldrassil 60.8 68.6 | Sprouted Frond
turnin Planting the Heart | Teldrassil 60.8 68.6 | Denalan's Planter
do Recipe of the Kaldorei | Elwynn Forest 62.0 47.9
turnin Recipe of the Kaldorei | Teldrassil 57.1 61.3 | Zarrin
accept Heeding the Call #5923 | Teldrassil 56.0 61.6 | Kal
accept Elanaria | Teldrassil 56.2 59.2 | Kyra Windblade
accept Taming the Beast #6063 | Teldrassil 56.7 59.5 | Dazalar
accept The Apple Falls | Teldrassil 56.4 60.1 | Jannok Breezesong
accept Desperate Prayer #5636 | Teldrassil 55.6 56.8 | Laurna Morninglight
accept Returning Home #5629 | Teldrassil 55.6 56.8 | Laurna Morninglight
turnin Taming the Beast #6063 | Teldrassil 56.7 59.5 | Dazalar
accept Taming the Beast #6101 | Teldrassil 56.7 59.5 | Dazalar
turnin Taming the Beast #6101 | Teldrassil 56.7 59.5 | Dazalar
accept Taming the Beast #6102 | Teldrassil 56.7 59.5 | Dazalar
turnin Taming the Beast #6102 | Teldrassil 56.7 59.5 | Dazalar
accept Training the Beast #6103 | Teldrassil 56.7 59.5 | Dazalar
accept The Hunter's Path #6072 | Teldrassil 58.7 40.4 | Ayanna Everstride
turnin The Hunter's Path #6072 | Teldrassil 56.7 59.5 | Dazalar
accept The Bounty of Teldrassil | Teldrassil 56.3 92.4 | Nessa Shadowsong
turnin The Bounty of Teldrassil | Teldrassil 58.4 94.0 | Vesprystus
accept Flight to Auberdine | Teldrassil 58.4 94.0 | Vesprystus
accept Erion Shadewhisper | Teldrassil 56.4 60.1 | Jannok Breezesong
accept Elune's Grace #5672 | Teldrassil 55.6 56.8 | Laurna Morninglight
accept Flickering Flames in Kalimdor | Teldrassil 56.5 92.2 | Festival Loremaster
accept Flickering Flames in the Eastern Kingdoms | Teldrassil 56.5 92.2 | Festival Loremaster
do Flickering Flames in Kalimdor | Ashenvale 64.8 71.6
do Flickering Flames in the Eastern Kingdoms | Hillsbrad Foothills 54.4 34.0
turnin Flickering Flames in Kalimdor | Teldrassil 56.6 91.9 | Festival Flamekeeper
turnin Flickering Flames in the Eastern Kingdoms | Teldrassil 56.6 91.9 | Festival Flamekeeper
accept Favored of Elune? | Teldrassil 55.5 92.0 | Erelas Ambersky
accept Feralas: A History | Teldrassil 55.2 91.5 | Feralas: A History
accept Return to Troyas | Teldrassil 55.4 92.2 | Daryn Lightwind
turnin Feralas: A History | Teldrassil 55.4 92.2 | Daryn Lightwind
accept The Borrower | Teldrassil 55.4 92.2 | Daryn Lightwind
do Favored of Elune? | The Hinterlands 37.3 50.2
turnin Favored of Elune? | Teldrassil 55.5 92.0 | Erelas Ambersky
accept Moontouched Wildkin | Teldrassil 55.5 92.0 | Erelas Ambersky
accept Wildkin of Elune | Teldrassil 55.5 92.0 | Erelas Ambersky
do Moontouched Wildkin | Winterspring 63.7 49.6
turnin Moontouched Wildkin | Teldrassil 55.5 92.0 | Erelas Ambersky
accept Find Ranshalla | Teldrassil 55.5 92.0 | Erelas Ambersky
accept Starfall | Teldrassil 55.4 92.2 | Daryn Lightwind
accept A Light in Dark Places #9319 | Teldrassil 56.6 91.9 | Festival Flamekeeper
accept A Thief's Reward #9365 | Teldrassil 56.5 92.2 | Festival Loremaster
accept The Festival of Fire #9367 | Teldrassil 56.5 92.2 | Festival Loremaster
accept Wild Fires in Kalimdor | Teldrassil 56.6 91.9 | Festival Flamekeeper
accept Wild Fires in the Eastern Kingdoms | Teldrassil 56.6 91.9 | Festival Flamekeeper
turnin A Light in Dark Places #9319 | Teldrassil 56.6 91.9 | Festival Flamekeeper
turnin A Thief's Reward #9365 | Teldrassil 56.5 92.2 | Festival Loremaster
accept Bladeleaf the Elder | Teldrassil 57.3 60.8 | Elder Bladeleaf
turnin Bladeleaf the Elder | Teldrassil 57.3 60.8 | Elder Bladeleaf
do The Festival of Fire #9367 | Stormwind City 49.7 72.3
do Wild Fires in Kalimdor | Azshara 41.4 43.2
do Wild Fires in the Eastern Kingdoms | Blasted Lands 54.1 31.1
turnin The Festival of Fire #9367 | Teldrassil 56.5 92.2 | Festival Loremaster
turnin Wild Fires in Kalimdor | Teldrassil 56.6 91.9 | Festival Flamekeeper
turnin Wild Fires in the Eastern Kingdoms | Teldrassil 56.6 91.9 | Festival Flamekeeper
accept Tyrande and Remulos | Teldrassil 37.6 47.9 | Forest Wisp
# Turned in outside Teldrassil: on your way out of the zone.
turnin Rellian Greenspyre | Darnassus 38.2 21.6 | Rellian Greenspyre
turnin Heeding the Call #5923 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
turnin Elanaria | Darnassus 57.3 34.6 | Elanaria
turnin The Apple Falls | Darnassus 37.0 21.9 | Syurna
turnin Desperate Prayer #5636 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin Returning Home #5629 | Darnassus 39.5 81.2 | Priestess Alathea
turnin Training the Beast #6103 | Darnassus 40.4 8.6 | Jocaste
turnin Flight to Auberdine | Darkshore 36.8 44.3 | Laird
turnin Crown of the Earth #935 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
turnin Teldrassil | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
turnin Erion Shadewhisper | Darnassus 34.5 25.9 | Erion Shadewhisper
turnin Elune's Grace #5672 | Darnassus 39.5 81.2 | Priestess Alathea
turnin Return to Troyas | Feralas 31.8 45.5 | Troyas Moonbreeze
turnin The Borrower | Tanaris 52.4 26.9 | Curgle Cranklehop
turnin Starfall | Winterspring 52.0 30.4 | Wynd Nightchaser
turnin Wildkin of Elune | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
turnin Find Ranshalla | Winterspring 63.1 59.5 | Ranshalla
turnin Tyrande and Remulos | Moonglade 36.2 41.8 | Keeper Remulos
]==] },
{ name = "Darkshore 12-24 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Darkshore (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Fall of Ameth'Aran | Darkshore 40.3 59.7 | Sentinel Tysha Moonblade
do The Fall of Ameth'Aran | Darkshore 43.3 58.7
accept Buzzbox 827 | Darkshore 37.0 44.1 | Wizbang Cranktoggle
accept Return to Nessa | Darkshore 36.8 44.3 | Laird
accept Gaffer Jacks | Darkshore 37.0 44.1 | Wizbang Cranktoggle
accept The Family and the Fishing Pole | Darkshore 36.1 44.9 | Gubber Blump
accept How Big a Threat? #984 | Darkshore 39.4 43.5 | Terenthis
accept Plagued Lands | Darkshore 38.8 43.4 | Tharnariun Treetender
accept Bashal'Aran #954 | Darkshore 37.4 40.1 | Thundris Windweaver
accept Easy Strider Living | Darkshore 37.7 40.7 | Alanndarian Nightsong
accept Tools of the Highborne | Darkshore 37.4 40.1 | Thundris Windweaver
do Buzzbox 827 | Darkshore 37.4 40.3
turnin How Big a Threat? #984 | Darkshore 39.4 43.5 | Terenthis
turnin Plagued Lands | Darkshore 38.8 43.4 | Tharnariun Treetender
accept How Big a Threat? #985 | Darkshore 39.4 43.5 | Terenthis
accept Cleansing of the Infected | Darkshore 38.8 43.4 | Tharnariun Treetender
turnin Gaffer Jacks | Darkshore 37.0 44.1 | Wizbang Cranktoggle
accept Electropellers | Darkshore 37.0 44.1 | Wizbang Cranktoggle
accept For Love Eternal | Darkshore 35.7 43.7 | Cerellean Whiteclaw
turnin Buzzbox 827 | Darkshore 36.6 46.3 | Buzzbox 827
accept Buzzbox 411 | Darkshore 36.6 46.3 | Buzzbox 827
accept Washed Ashore #3524 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
accept Thundris Windweaver | Darkshore 39.4 43.5 | Terenthis
do Washed Ashore #3524 | Darkshore 36.4 50.9
do How Big a Threat? #985 | Darkshore 39.6 56.3
turnin The Fall of Ameth'Aran | Darkshore 40.3 59.7 | Sentinel Tysha Moonblade
do Tools of the Highborne | Darkshore 41.7 59.2
do For Love Eternal | Darkshore 41.8 60.7
do Buzzbox 411 | Darkshore 30.8 59.2
accept Onu is meditating | Darkshore 43.6 76.3 | Onu
accept One Shot. One Kill. | Darkshore 45.9 90.3 | Sentinel Aynasha
turnin Washed Ashore #3524 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
accept Washed Ashore #4681 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
do Washed Ashore #4681 | Darkshore 31.8 46.3
accept The Red Crystal | Darkshore 37.7 43.4 | Sentinel Glynda Nal'Shea
accept Cave Mushrooms | Darkshore 37.3 43.6 | Barithras Moonshade
turnin The Red Crystal | Darkshore 37.7 43.4 | Sentinel Glynda Nal'Shea
accept As Water Cascades | Darkshore 37.7 43.4 | Sentinel Glynda Nal'Shea
do Cleansing of the Infected | Darkshore 44.7 33.0
do Easy Strider Living | Darkshore 45.4 27.4
do Cave Mushrooms | Darkshore 55.1 34.6
turnin Bashal'Aran #954 | Darkshore 44.2 36.3 | Asterion
accept Bashal'Aran #955 | Darkshore 44.2 36.3 | Asterion
do Bashal'Aran #955 | Darkshore 44.5 37.5
turnin Bashal'Aran #955 | Darkshore 44.2 36.3 | Asterion
accept Bashal'Aran #956 | Darkshore 44.2 36.3 | Asterion
do Bashal'Aran #956 | Darkshore 45.4 39.7
turnin Bashal'Aran #956 | Darkshore 44.2 36.3 | Asterion
accept Bashal'Aran #957 | Darkshore 44.2 36.3 | Asterion
turnin Thundris Windweaver | Darkshore 37.4 40.1 | Thundris Windweaver
accept The Cliffspring River | Darkshore 37.4 40.1 | Thundris Windweaver
accept Deep Ocean, Vast Sea | Darkshore 38.1 41.2 | Gorbold Steelhand
turnin How Big a Threat? #985 | Darkshore 39.4 43.5 | Terenthis
turnin Cleansing of the Infected | Darkshore 38.8 43.4 | Tharnariun Treetender
accept Tharnariun's Hope | Darkshore 38.8 43.4 | Tharnariun Treetender
accept The Tower of Althalaxx #965 | Darkshore 39.0 43.6 | Sentinel Elissa Starbreeze
accept A Lost Master #986 | Darkshore 39.4 43.5 | Terenthis
turnin For Love Eternal | Darkshore 35.7 43.7 | Cerellean Whiteclaw
turnin Electropellers | Darkshore 37.0 44.1 | Wizbang Cranktoggle
turnin Cave Mushrooms | Darkshore 37.3 43.6 | Barithras Moonshade
accept Onu | Darkshore 37.3 43.6 | Barithras Moonshade
turnin The Family and the Fishing Pole | Darkshore 36.1 44.9 | Gubber Blump
turnin Washed Ashore #4681 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
accept Gathering the Cure #6123 | Darkshore 37.7 40.7 | Alanndarian Nightsong
accept Beached Sea Creature #4723 | Darkshore 41.9 31.5 | Beached Sea Creature
do Deep Ocean, Vast Sea | Darkshore 38.2 28.8
accept Beached Sea Turtle #4725 | Darkshore 44.2 20.6 | Beached Sea Turtle
do A Lost Master #986 | Darkshore 60.9 13.4
turnin The Tower of Althalaxx #965 | Darkshore 55.0 24.9 | Balthule Shadowstrike
accept The Tower of Althalaxx #966 | Darkshore 55.0 24.9 | Balthule Shadowstrike
do The Tower of Althalaxx #966 | Darkshore 55.8 26.2
turnin The Tower of Althalaxx #966 | Darkshore 55.0 24.9 | Balthule Shadowstrike
accept The Tower of Althalaxx #967 | Darkshore 55.0 24.9 | Balthule Shadowstrike
do Tharnariun's Hope | Darkshore 51.5 38.3
turnin As Water Cascades | Darkshore 47.3 48.7 | Mysterious Red Crystal
accept The Fragments Within | Darkshore 47.3 48.7 | Mysterious Red Crystal
do Bashal'Aran #957 | Darkshore 42.4 61.8
accept Return to Onu | Darkshore 38.5 86.0 | Twilight Tome
accept Therylune's Escape | Darkshore 38.6 87.3 | Therylune
turnin Onu | Darkshore 43.6 76.3 | Onu
turnin Return to Onu | Darkshore 43.6 76.3 | Onu
accept The Master's Glaive | Darkshore 43.6 76.3 | Onu
accept Mathystra Relics | Darkshore 43.6 76.3 | Onu
turnin Beached Sea Creature #4723 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
turnin Beached Sea Turtle #4725 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
accept Fruit of the Sea | Darkshore 36.1 44.9 | Gubber Blump
accept WANTED: Murkdeep! | Darkshore 37.2 44.2 | WANTED: Murkdeep!
turnin The Cliffspring River | Darkshore 37.4 40.1 | Thundris Windweaver
turnin Deep Ocean, Vast Sea | Darkshore 38.1 41.2 | Gorbold Steelhand
accept The Blackwood Corrupted | Darkshore 37.4 40.1 | Thundris Windweaver
accept The Absent Minded Prospector #729 | Darkshore 37.4 41.8 | Archaeologist Hollee
turnin A Lost Master #986 | Darkshore 39.4 43.5 | Terenthis
accept A Lost Master #993 | Darkshore 39.4 43.5 | Terenthis
turnin The Blackwood Corrupted | Darkshore 37.4 40.1 | Thundris Windweaver
turnin Bashal'Aran #957 | Darkshore 44.2 36.3 | Asterion
turnin Buzzbox 411 | Darkshore 42.0 28.6 | Buzzbox 411
accept Buzzbox 323 | Darkshore 42.0 28.6 | Buzzbox 411
do Buzzbox 323 | Darkshore 44.6 24.8
accept Beached Sea Turtle #4727 | Darkshore 53.1 18.1 | Beached Sea Turtle
do Fruit of the Sea | Darkshore 52.8 17.8
accept Gyromast's Retrieval | Darkshore 56.7 13.5 | Gelkak Gyromast
do Mathystra Relics | Darkshore 60.8 23.2
turnin Buzzbox 323 | Darkshore 51.3 24.6 | Buzzbox 323
accept Buzzbox 525 | Darkshore 51.3 24.6 | Buzzbox 323
turnin Beached Sea Turtle #4727 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
turnin Fruit of the Sea | Darkshore 36.1 44.9 | Gubber Blump
accept Beached Sea Turtle #4722 | Darkshore 37.1 62.2 | Beached Sea Turtle
accept Beached Sea Creature #4728 | Darkshore 36.0 70.9 | Beached Sea Creature
turnin The Master's Glaive | Darkshore 43.6 76.3 ?
turnin Onu is meditating | Darkshore 43.6 76.3 ?
turnin Mathystra Relics | Darkshore 43.6 76.3 | Onu
accept The Sleeper Has Awakened | Darkshore 44.4 76.4 | Kerlonian Evershade
do The Sleeper Has Awakened | Darkshore 44.4 76.3
do Buzzbox 525 | Darkshore 45.0 81.4
do Gyromast's Retrieval | Darkshore 38.1 81.2
turnin Buzzbox 525 | Darkshore 41.4 80.6 | Buzzbox 525
turnin A Lost Master #993 | Darkshore 45.0 85.3 | Volcor
accept Escape Through Stealth | Darkshore 45.0 85.3 | Volcor
accept Escape Through Force | Darkshore 45.0 85.3 | Volcor
turnin The Absent Minded Prospector #729 | Darkshore 35.7 83.7 | Prospector Remtravel
accept The Absent Minded Prospector #731 | Darkshore 35.7 83.7 | Prospector Remtravel
turnin Beached Sea Turtle #4722 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
turnin Beached Sea Creature #4728 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
accept Researching the Corruption | Darkshore 38.3 43.0 | Gershala Nightwhisper
turnin The Absent Minded Prospector #731 | Darkshore 37.4 41.8 | Archaeologist Hollee
accept The Absent Minded Prospector #741 | Darkshore 37.4 41.8 | Archaeologist Hollee
accept Beached Sea Creature #4730 | Darkshore 32.7 80.8 | Beached Sea Creature
accept Beached Sea Turtle #4731 | Darkshore 31.7 83.7 | Beached Sea Turtle
do Researching the Corruption | Darkshore 30.9 92.7
turnin Beached Sea Creature #4730 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
turnin Beached Sea Turtle #4731 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
turnin Escape Through Force | Darkshore 39.4 43.5 | Terenthis
turnin Escape Through Stealth | Darkshore 39.4 43.5 | Terenthis
turnin Tharnariun's Hope | Darkshore 38.8 43.4 | Tharnariun Treetender
turnin The Fragments Within | Darkshore 37.7 43.4 | Sentinel Glynda Nal'Shea
turnin WANTED: Murkdeep! | Darkshore 37.7 43.4 | Sentinel Glynda Nal'Shea
turnin Researching the Corruption | Darkshore 38.3 43.0 | Gershala Nightwhisper
accept Beached Sea Turtle #4732 | Darkshore 31.2 85.6 | Beached Sea Turtle
accept Beached Sea Creature #4733 | Darkshore 31.3 87.4 | Beached Sea Creature
turnin Gyromast's Retrieval | Darkshore 56.7 13.5 | Gelkak Gyromast
accept Gyromast's Revenge | Darkshore 56.7 13.5 | Gelkak Gyromast
do Gyromast's Revenge | Darkshore 55.8 18.3
turnin Gyromast's Revenge | Darkshore 56.7 13.5 | Gelkak Gyromast
accept Seeking the Kor Gem | Darkshore 37.4 40.1 | Thundris Windweaver
do Seeking the Kor Gem | Darkshore 30.4 92.1
turnin Tools of the Highborne | Darkshore 37.4 40.1 | Thundris Windweaver
turnin Easy Strider Living | Darkshore 37.7 40.7 | Alanndarian Nightsong
turnin Seeking the Kor Gem | Darkshore 37.4 40.1 | Thundris Windweaver
do Gathering the Cure #6123 | Westfall 30.4 49.6
turnin Gathering the Cure #6123 | Darkshore 37.7 40.7 | Alanndarian Nightsong
accept Curing the Sick #6124 | Darkshore 37.7 40.7 | Alanndarian Nightsong
accept The Tower of Althalaxx #1143 | Darkshore 55.0 24.9 | Balthule Shadowstrike
do The Tower of Althalaxx #1143 | Darkshore 56.0 26.3
turnin The Tower of Althalaxx #1143 | Darkshore 55.0 24.9 | Balthule Shadowstrike
accept The Tower of Althalaxx #981 | Darkshore 55.0 24.9 | Balthule Shadowstrike
turnin Beached Sea Creature #4733 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
turnin Beached Sea Turtle #4732 | Darkshore 36.6 45.6 | Gwennyth Bly'Leggonde
accept Starweave the Elder | Darkshore 36.8 46.8 | Elder Starweave
turnin Starweave the Elder | Darkshore 36.8 46.8 | Elder Starweave
# Turned in outside Darkshore: on your way out of the zone.
turnin Return to Nessa | Teldrassil 56.3 92.4 | Nessa Shadowsong
turnin Curing the Sick #6124 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin One Shot. One Kill. | Ashenvale 26.6 36.7 | Sentinel Onaeya
turnin The Tower of Althalaxx #967 | Ashenvale 26.2 38.7 | Delgren the Purifier
turnin Therylune's Escape | Ashenvale 22.6 51.9 | Therysil
turnin The Sleeper Has Awakened | Ashenvale 27.3 35.6 | Liladris Moonriver
turnin The Absent Minded Prospector #741 | Darnassus 31.2 84.5 | Chief Archaeologist Greywhisker
turnin The Tower of Althalaxx #981 | Ashenvale 26.2 38.7 | Delgren the Purifier
]==] },
{ name = "Ashenvale 19-44 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Ashenvale (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Journey to Stonetalon Peak | Ashenvale 35.8 49.1 | Faldreas Goeth'Shael
accept Raene's Cleansing #991 | Ashenvale 36.6 49.6 | Raene Wolfrunner
accept Culling the Threat | Ashenvale 36.6 49.6 | Raene Wolfrunner
accept The Zoram Strand | Ashenvale 34.7 48.8 | Shindrell Swiftfire
accept On Guard in Stonetalon #1070 | Ashenvale 34.9 49.8 | Sentinel Thenysil
accept The Tower of Althalaxx #970 | Ashenvale 26.2 38.7 | Delgren the Purifier
do The Tower of Althalaxx #970 | Ashenvale 30.8 31.6
do Culling the Threat | Ashenvale 37.7 34.7
turnin The Tower of Althalaxx #970 | Ashenvale 26.2 38.7 | Delgren the Purifier
accept The Tower of Althalaxx #973 | Ashenvale 26.2 38.7 | Delgren the Purifier
turnin Raene's Cleansing #991 | Ashenvale 20.3 42.3 | Teronis' Corpse
accept Raene's Cleansing #1023 | Ashenvale 20.3 42.3 | Teronis' Corpse
do Raene's Cleansing #1023 | Ashenvale 20.0 45.1
do The Tower of Althalaxx #973 | Ashenvale 25.3 60.7
turnin Raene's Cleansing #1023 | Ashenvale 36.6 49.6 | Raene Wolfrunner
accept Raene's Cleansing #1024 | Ashenvale 36.6 49.6 | Raene Wolfrunner
accept An Aggressive Defense | Ashenvale 36.6 49.6 | Raene Wolfrunner
do An Aggressive Defense | Ashenvale 54.7 61.9
turnin The Tower of Althalaxx #973 | Ashenvale 26.2 38.7 | Delgren the Purifier
accept Supplies to Auberdine | Ashenvale 26.2 38.9 | Feero Ironhand
accept The Ancient Statuette | Ashenvale 14.8 31.3 | Talen
do The Ancient Statuette | Ashenvale 14.2 20.6
do The Zoram Strand | Ashenvale 8.3 15.2
turnin The Ancient Statuette | Ashenvale 14.8 31.3 | Talen
accept Ruuzel | Ashenvale 14.8 31.3 | Talen
accept Bathran's Hair | Ashenvale 26.4 38.6 | Orendil Broadleaf
do Bathran's Hair | Ashenvale 30.1 24.7
turnin Bathran's Hair | Ashenvale 26.4 38.6 | Orendil Broadleaf
accept Orendil's Cure | Ashenvale 26.4 38.6 | Orendil Broadleaf
turnin The Zoram Strand | Ashenvale 34.7 48.8 | Shindrell Swiftfire
accept Pridewings of Stonetalon | Ashenvale 34.7 48.8 | Shindrell Swiftfire
accept Reception from Tyrande | Ashenvale 34.9 49.8 | Sentinel Thenysil
turnin Orendil's Cure | Ashenvale 37.4 51.8 | Pelturas Whitemoon
accept Elune's Tear | Ashenvale 37.4 51.8 | Pelturas Whitemoon
do Elune's Tear | Ashenvale 46.3 45.9
turnin Elune's Tear | Ashenvale 37.4 51.8 | Pelturas Whitemoon
accept The Ruins of Stardust | Ashenvale 37.4 51.8 | Pelturas Whitemoon
do The Ruins of Stardust | Ashenvale 33.1 68.6
accept Elemental Bracers | Ashenvale 49.8 67.2 | Sentinel Velene Starstrike
turnin Elemental Bracers | Ashenvale 49.8 67.2 | Sentinel Velene Starstrike
accept Mage Summoner | Ashenvale 49.8 67.2 | Sentinel Velene Starstrike
do Ruuzel | Ashenvale 7.2 13.1
turnin Ruuzel | Ashenvale 14.8 31.3 | Talen
do Pridewings of Stonetalon | Stonetalon Mountains 54.1 43.5
do Mage Summoner | The Barrens 48.2 19.2
turnin Mage Summoner | Ashenvale 49.8 67.2 | Sentinel Velene Starstrike
turnin Raene's Cleansing #1024 | Ashenvale 53.5 46.2 | Shael'dryn
accept Raene's Cleansing #1026 | Ashenvale 53.5 46.2 | Shael'dryn
do Raene's Cleansing #1026 | Ashenvale 54.4 35.4
turnin Raene's Cleansing #1026 | Ashenvale 53.5 46.2 | Shael'dryn
accept Raene's Cleansing #1027 | Ashenvale 53.5 46.2 | Shael'dryn
turnin Raene's Cleansing #1027 | Ashenvale 53.5 46.2 | Shael'dryn
accept Raene's Cleansing #1028 | Ashenvale 53.5 46.2 | Shael'dryn
turnin Raene's Cleansing #1028 | Ashenvale 56.4 49.2 | Hidden Shrine
accept Raene's Cleansing #1055 | Ashenvale 56.4 49.2 | Hidden Shrine
turnin Raene's Cleansing #1055 | Ashenvale 53.5 46.2 | Shael'dryn
accept Raene's Cleansing #1029 | Ashenvale 53.5 46.2 | Shael'dryn
turnin Raene's Cleansing #1029 | Ashenvale 36.6 49.6 | Raene Wolfrunner
accept Raene's Cleansing #1030 | Ashenvale 36.6 49.6 | Raene Wolfrunner
accept The Tower of Althalaxx #1140 | Ashenvale 26.2 38.7 | Delgren the Purifier
do The Tower of Althalaxx #1140 | Ashenvale 66.6 57.0
turnin Raene's Cleansing #1030 | Ashenvale 50.8 75.1 | Krolg
accept Raene's Cleansing #1045 | Ashenvale 50.8 75.1 | Krolg
do Raene's Cleansing #1045 | Ashenvale 54.8 79.6
turnin Raene's Cleansing #1045 | Ashenvale 50.8 75.1 | Krolg
accept Raene's Cleansing #1046 | Ashenvale 50.8 75.1 | Krolg
turnin Culling the Threat | Ashenvale 36.6 49.6 | Raene Wolfrunner
turnin An Aggressive Defense | Ashenvale 36.6 49.6 | Raene Wolfrunner
turnin Raene's Cleansing #1046 | Ashenvale 36.6 49.6 | Raene Wolfrunner
turnin Supplies to Auberdine | Ashenvale 26.2 38.7 | Delgren the Purifier
turnin The Tower of Althalaxx #1140 | Ashenvale 26.2 38.7 | Delgren the Purifier
accept The Tower of Althalaxx #1167 | Ashenvale 26.2 38.7 | Delgren the Purifier
accept Kayneth Stillwind | Ashenvale 34.7 48.8 | Shindrell Swiftfire
turnin Kayneth Stillwind | Ashenvale 85.2 44.7 | Kayneth Stillwind
accept Forsaken Diseases | Ashenvale 85.2 44.7 | Kayneth Stillwind
do Forsaken Diseases | Ashenvale 75.3 71.9
turnin Forsaken Diseases | Ashenvale 85.2 44.7 | Kayneth Stillwind
accept Insane Druids | Ashenvale 85.2 44.7 | Kayneth Stillwind
do Insane Druids | Ashenvale 77.2 74.0
turnin Insane Druids | Ashenvale 85.2 44.7 | Kayneth Stillwind
turnin The Ruins of Stardust | Ashenvale 37.4 51.8 | Pelturas Whitemoon
accept Fallen Sky Lake | Ashenvale 37.4 51.8 | Pelturas Whitemoon
accept The Howling Vale | Ashenvale 22.2 53.0 | Sentinel Melyria Frostshadow
do The Howling Vale | Ashenvale 50.5 39.1
turnin The Howling Vale | Ashenvale 22.2 53.0 | Sentinel Melyria Frostshadow
accept Velinde Starsong | Ashenvale 22.2 53.0 | Sentinel Melyria Frostshadow
do Fallen Sky Lake | Ashenvale 66.7 82.2
turnin Fallen Sky Lake | Ashenvale 37.4 51.8 | Pelturas Whitemoon
accept Vile Satyr! Dryads in Danger! | Ashenvale 21.7 53.3 | Illiyana
turnin Vile Satyr! Dryads in Danger! | Ashenvale 78.3 44.8 | Anilia
accept The Branch of Cenarius | Ashenvale 78.3 44.8 | Anilia
do The Branch of Cenarius | Ashenvale 78.0 42.4
turnin The Branch of Cenarius | Ashenvale 21.7 53.3 | Illiyana
accept Satyr Slaying! | Ashenvale 21.7 53.3 | Illiyana
do Satyr Slaying! | Ashenvale 78.3 43.7
turnin Satyr Slaying! | Ashenvale 21.7 53.3 | Illiyana
accept Sentinel Basic Care Package | Ashenvale 61.5 83.9 | Illiyana Moonblaze
turnin Sentinel Basic Care Package | Ashenvale 61.5 83.9 | Illiyana Moonblaze
accept Sentinel Standard Care Package | Ashenvale 61.5 83.9 | Illiyana Moonblaze
turnin Sentinel Standard Care Package | Ashenvale 61.5 83.9 | Illiyana Moonblaze
accept Sentinel Advanced Care Package | Ashenvale 61.5 83.9 | Illiyana Moonblaze
turnin Sentinel Advanced Care Package | Ashenvale 61.5 83.9 | Illiyana Moonblaze
turnin Pridewings of Stonetalon | Ashenvale 34.7 48.8 | Shindrell Swiftfire
accept Riversong the Elder | Ashenvale 34.6 48.5 | Elder Riversong
turnin Riversong the Elder | Ashenvale 34.6 48.5 | Elder Riversong
# Turned in outside Ashenvale: on your way out of the zone.
turnin Journey to Stonetalon Peak | Stonetalon Mountains 37.1 8.1 | Keeper Albagorm
turnin On Guard in Stonetalon #1070 | Stonetalon Mountains 59.9 66.8 | Kaela Shadowspear
turnin Reception from Tyrande | Darnassus 39.1 81.6 | Tyrande Whisperwind
turnin The Tower of Althalaxx #1167 | Darkshore 55.0 24.9 | Balthule Shadowstrike
turnin Velinde Starsong | Darnassus 61.8 39.2 | Thyn'tel Bladeweaver
]==] },
{ name = "Ashenvale 19-30 quests (Horde)", faction = "H", text = [==[
# Zone guide for Ashenvale (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Naga at the Zoram Strand | Ashenvale 11.7 34.9 | Marukai
accept Warsong Runner Update | Ashenvale 12.2 34.2 | Warsong Runner
accept The Essence of Aku'Mai | Ashenvale 11.6 34.3 | Je'neu Sancrea
do Naga at the Zoram Strand | Ashenvale 8.3 15.2
accept Warsong Scout Update | Ashenvale 71.0 68.4 | Warsong Scout
accept Ashenvale Outrunners | Ashenvale 71.1 68.1 | Kuray'bin
do Ashenvale Outrunners | Ashenvale 71.8 74.6
do The Essence of Aku'Mai | Darkshore 32.0 92.8
accept Troll Charm | Ashenvale 11.6 34.8 | Mitsuwa
accept Allegiance to the Old Gods #6565 | Ashenvale 11.6 34.3 | Je'neu Sancrea
accept Freedom to Ruul | Ashenvale 41.5 34.5 | Ruul Snowhoof
do Troll Charm | Ashenvale 41.7 34.5
accept The Ashenvale Hunt #6383 | Ashenvale 73.8 61.5 | Senani Thunderheart
accept Warsong Outrider Update | Ashenvale 81.8 53.5 | Warsong Outrider
turnin Warsong Outrider Update | Ashenvale 81.8 53.5 | Warsong Outrider
accept Torek's Assault | Ashenvale 68.3 75.3 | Torek
accept Vorsha the Lasher | Ashenvale 12.1 34.6 | Muglash
accept Between a Rock and a Thistlefur | Ashenvale 11.9 34.5 | Karang Amakkar
accept Amongst the Ruins | Ashenvale 11.6 34.3 | Je'neu Sancrea
do Between a Rock and a Thistlefur | Ashenvale 33.5 36.6
turnin Between a Rock and a Thistlefur | Ashenvale 11.9 34.5 | Karang Amakkar
accept King of the Foulweald | Ashenvale 11.9 34.5 | Karang Amakkar
accept Satyr Horns | Ashenvale 73.1 61.5 | Pixel
do Satyr Horns | Ashenvale 78.3 43.7
accept Warsong Saw Blades | Ashenvale 73.1 61.5 | Pixel
accept Warsong Supplies | Ashenvale 71.4 67.6 | Locke Okarr
do Warsong Supplies | Ashenvale 50.0 61.3
turnin Warsong Scout Update | Ashenvale 71.0 68.4 | Warsong Scout
turnin Ashenvale Outrunners | Ashenvale 71.1 68.1 | Kuray'bin
turnin Warsong Supplies | Ashenvale 71.4 67.6 | Locke Okarr
accept Stonetalon Standstill | Ashenvale 73.7 60.0 | Mastok Wrilehiss
accept Je'neu of the Earthen Ring | Ashenvale 73.7 60.0 | Mastok Wrilehiss
do Stonetalon Standstill | Ashenvale 45.1 69.3
turnin King of the Foulweald | Ashenvale 11.9 34.5 | Karang Amakkar
turnin Allegiance to the Old Gods #6565 | Ashenvale 11.6 34.3 | Je'neu Sancrea
turnin Troll Charm | Ashenvale 11.6 34.8 | Mitsuwa
turnin Naga at the Zoram Strand | Ashenvale 11.7 34.9 | Marukai
turnin Warsong Runner Update | Ashenvale 12.2 34.2 | Warsong Runner
turnin The Essence of Aku'Mai | Ashenvale 11.6 34.3 | Je'neu Sancrea
turnin Vorsha the Lasher | Ashenvale 12.2 34.2 | Warsong Runner
turnin Amongst the Ruins | Ashenvale 11.6 34.3 | Je'neu Sancrea
turnin Je'neu of the Earthen Ring | Ashenvale 11.6 34.3 | Je'neu Sancrea
turnin Stonetalon Standstill | Ashenvale 73.7 60.0 | Mastok Wrilehiss
turnin Freedom to Ruul | Ashenvale 74.1 60.9 | Yama Snowhoof
turnin Warsong Saw Blades | Ashenvale 73.1 61.5 | Pixel
turnin Satyr Horns | Ashenvale 73.1 61.5 | Pixel
turnin Torek's Assault | Ashenvale 73.0 62.5 | Ertog Ragetusk
turnin The Ashenvale Hunt #6383 | Ashenvale 73.8 61.5 | Senani Thunderheart
accept The Hunt Completed | Ashenvale 73.8 61.5 | Senani Thunderheart
turnin The Hunt Completed | Ashenvale 73.8 61.5 | Senani Thunderheart
accept The Lost Pages | Ashenvale 70.0 71.2 | Gurda Ragescar
turnin The Lost Pages | Ashenvale 70.0 71.2 | Gurda Ragescar
accept Riversong the Elder | Ashenvale 34.6 48.5 | Elder Riversong
turnin Riversong the Elder | Ashenvale 34.6 48.5 | Elder Riversong
]==] },
{ name = "Thousand Needles 30-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Thousand Needles (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Hardened Shells | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
accept Salt Flat Venom | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
accept Hemet Nesingwary | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept Rocket Car Parts | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept Martek the Exiled | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
accept A Bump in the Road | Thousand Needles 81.6 78.0 | Trackmaster Zherin
do Salt Flat Venom | Thousand Needles 86.6 68.6
do A Bump in the Road | Thousand Needles 76.9 60.9
do Rocket Car Parts | Thousand Needles 69.9 58.9
do Hardened Shells | Thousand Needles 81.3 52.7
turnin Hardened Shells | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
accept Encrusted Tail Fins | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
accept Load Lightening | Thousand Needles 80.2 75.9 | Pozzik
turnin A Bump in the Road | Thousand Needles 81.6 78.0 | Trackmaster Zherin
do Load Lightening | Thousand Needles 88.2 66.1
turnin Load Lightening | Thousand Needles 80.2 75.9 | Pozzik
do Encrusted Tail Fins | Stranglethorn Vale 24.4 24.8
turnin Rocket Car Parts | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Salt Flat Venom | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
turnin Encrusted Tail Fins | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
accept Get the Scoop | Thousand Needles 78.3 75.7 | Magus Tirth
turnin Get the Scoop | Thousand Needles 78.3 75.7 | Magus Tirth
accept Delivery to the Gnomes | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept Wharfmaster Dizzywig #1111 | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Delivery to the Gnomes | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
accept The Rumormonger | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept Goblin Sponsorship #1178 | Thousand Needles 80.2 75.9 | Pozzik
accept The Eighteenth Pilot | Thousand Needles 80.2 75.9 | Pozzik
turnin The Eighteenth Pilot | Thousand Needles 80.3 76.1 | Razzeric
accept Rituals of Power | Thousand Needles 78.3 75.7 | Magus Tirth
accept Keeping Pace | Thousand Needles 80.2 75.9 | Pozzik
accept Razzeric's Tweaking | Thousand Needles 80.3 76.1 | Razzeric
accept Zamek's Distraction | Thousand Needles 79.8 77.0 | Zamek
turnin Zamek's Distraction | Thousand Needles 79.8 77.0 | Zamek
turnin Keeping Pace | Thousand Needles 77.2 77.4 | Rizzle's Unguarded Plans
accept Rizzle's Schematics | Thousand Needles 77.2 77.4 | Rizzle's Unguarded Plans
accept Back to Booty Bay | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Rizzle's Schematics | Thousand Needles 80.2 75.9 | Pozzik
accept Indurium Ore | Thousand Needles 80.2 75.9 | Pozzik
turnin Indurium Ore | Thousand Needles 80.2 75.9 | Pozzik
do Razzeric's Tweaking | Dustwallow Marsh 54.1 56.5
turnin Razzeric's Tweaking | Thousand Needles 80.3 76.1 | Razzeric
accept Safety First #1188 | Thousand Needles 80.3 76.1 | Razzeric
accept Get the Gnomes Drunk | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept Get the Goblins Drunk | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Get the Gnomes Drunk | Thousand Needles 77.6 76.9 | Gnome Pit Boss
accept Report Back to Fizzlebub | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Get the Goblins Drunk | Thousand Needles 79.9 76.7 | Goblin Pit Boss
accept A Short Incubation | Thousand Needles 78.4 74.7 | Quentin
turnin A Short Incubation | Thousand Needles 78.4 74.7 | Quentin
accept The Newest Member of the Family | Thousand Needles 78.4 74.7 | Quentin
accept Gahz'rilla | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
turnin Gahz'rilla | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
accept Morningdew the Elder | Thousand Needles 79.7 77.3 | Elder Morningdew
turnin Morningdew the Elder | Thousand Needles 79.7 77.3 | Elder Morningdew
accept Skyseer the Elder | Thousand Needles 45.3 50.0 | Elder Skyseer
turnin Skyseer the Elder | Thousand Needles 45.3 50.0 | Elder Skyseer
# Turned in outside Thousand Needles: on your way out of the zone.
turnin Hemet Nesingwary | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin Martek the Exiled | Badlands 42.2 52.7 | Martek the Exiled
turnin Wharfmaster Dizzywig #1111 | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
turnin The Rumormonger | Stranglethorn Vale 26.9 77.2 | Krazek
turnin Goblin Sponsorship #1178 | The Barrens 62.7 36.2 | Gazlowe
turnin Rituals of Power | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Safety First #1188 | Tanaris 51.0 27.2 | Shreev
turnin Back to Booty Bay | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin Report Back to Fizzlebub | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin The Newest Member of the Family | The Hinterlands 14.2 43.6 | Agnar Beastamer
]==] },
{ name = "Thousand Needles 26-50 quests (Horde)", faction = "H", text = [==[
# Zone guide for Thousand Needles (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Message to Freewind Post | Thousand Needles 32.2 22.2 | Brave Moonhorn
accept Protect Kanati Greycloud | Thousand Needles 21.2 32.1 | Kanati Greycloud
accept Hypercapacitor Gizmo | Thousand Needles 21.4 32.6 | Wizlo Bearingshiner
do Hypercapacitor Gizmo | Thousand Needles 22.8 24.6
turnin Message to Freewind Post | Thousand Needles 45.7 50.7 | Cliffwatcher Longhorn
accept Pacify the Centaur | Thousand Needles 45.7 50.7 | Cliffwatcher Longhorn
accept Alien Egg | Thousand Needles 44.6 50.3 | Hagar Lightninghoof
accept Wind Rider | Thousand Needles 44.9 48.9 | Elu
accept The Sacred Flame #1197 | Thousand Needles 46.1 51.7 | Rau Cliffrunner
accept Wanted - Arnak Grimtotem | Thousand Needles 46.0 50.9 | Wanted Poster - Arnak Grimtotem
do Alien Egg | Thousand Needles 56.4 50.4
accept Test of Faith | Thousand Needles 54.0 41.5 | Dorn Plainstalker
turnin Test of Faith | Thousand Needles 54.0 41.5 | Dorn Plainstalker
accept Test of Endurance | Thousand Needles 54.0 41.5 | Dorn Plainstalker
turnin Test of Endurance | Thousand Needles 54.0 41.5 | Dorn Plainstalker
accept Test of Strength | Thousand Needles 54.0 41.5 | Dorn Plainstalker
do Pacify the Centaur | Thousand Needles 44.7 36.2
do The Sacred Flame #1197 | Thousand Needles 42.0 31.5
accept Free at Last | Thousand Needles 38.0 26.4 | Lakota Windsong
do Wanted - Arnak Grimtotem | Thousand Needles 38.1 26.9
do Test of Strength | Thousand Needles 25.8 42.1
accept Homeward Bound | Thousand Needles 17.9 40.6 | Pao'ka Swiftmountain
do Wind Rider | Thousand Needles 11.1 34.5
turnin Alien Egg | Thousand Needles 44.6 50.3 | Hagar Lightninghoof
accept Serpent Wild | Thousand Needles 44.6 50.3 | Hagar Lightninghoof
turnin Pacify the Centaur | Thousand Needles 45.7 50.7 | Cliffwatcher Longhorn
accept Grimtotem Spying | Thousand Needles 45.7 50.7 | Cliffwatcher Longhorn
do Grimtotem Spying | Thousand Needles 33.8 40.0
turnin Homeward Bound | Thousand Needles 21.5 32.4 | Motega Firemane
turnin Protect Kanati Greycloud | Thousand Needles 21.2 32.1 | Kanati Greycloud
turnin Hypercapacitor Gizmo | Thousand Needles 21.4 32.6 | Wizlo Bearingshiner
turnin Serpent Wild | Thousand Needles 21.5 32.4 | Motega Firemane
accept Sacred Fire | Thousand Needles 21.5 32.4 | Motega Firemane
do Sacred Fire | Thousand Needles 36.6 38.8
turnin Test of Strength | Thousand Needles 54.0 41.5 | Dorn Plainstalker
accept Test of Lore #1152 | Thousand Needles 54.0 41.5 | Dorn Plainstalker
accept Hardened Shells | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
accept Salt Flat Venom | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
accept Hemet Nesingwary | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept Rocket Car Parts | Thousand Needles 77.8 77.3 | Kravel Koalbeard
do Salt Flat Venom | Thousand Needles 86.6 68.6
do Hardened Shells | Thousand Needles 81.3 52.7
do Rocket Car Parts | Thousand Needles 69.9 58.9
turnin Hardened Shells | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
accept Encrusted Tail Fins | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
accept Martek the Exiled | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
accept A Bump in the Road | Thousand Needles 81.6 78.0 | Trackmaster Zherin
do A Bump in the Road | Thousand Needles 76.9 60.9
turnin A Bump in the Road | Thousand Needles 81.6 78.0 | Trackmaster Zherin
accept Load Lightening | Thousand Needles 80.2 75.9 | Pozzik
do Load Lightening | Thousand Needles 88.2 66.1
do Encrusted Tail Fins | Stranglethorn Vale 24.4 24.8
accept Get the Scoop | Thousand Needles 78.3 75.7 | Magus Tirth
accept The Swarm Grows #1147 | Thousand Needles 67.6 63.9 | Moktar Krin
do The Swarm Grows #1147 | Thousand Needles 71.8 86.0
turnin The Swarm Grows #1147 | Thousand Needles 67.6 63.9 | Moktar Krin
accept Delivery to the Gnomes | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept Wharfmaster Dizzywig #1111 | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Delivery to the Gnomes | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
accept The Rumormonger | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Load Lightening | Thousand Needles 80.2 75.9 | Pozzik
accept Goblin Sponsorship #1178 | Thousand Needles 80.2 75.9 | Pozzik
accept The Eighteenth Pilot | Thousand Needles 80.2 75.9 | Pozzik
accept Family Tree | Thousand Needles 45.7 50.7 | Cliffwatcher Longhorn
turnin Rocket Car Parts | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Salt Flat Venom | Thousand Needles 78.1 77.1 | Fizzle Brassbolts
turnin Encrusted Tail Fins | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
turnin Get the Scoop | Thousand Needles 78.3 75.7 | Magus Tirth
accept Rituals of Power | Thousand Needles 78.3 75.7 | Magus Tirth
turnin The Eighteenth Pilot | Thousand Needles 80.3 76.1 | Razzeric
accept Keeping Pace | Thousand Needles 80.2 75.9 | Pozzik
accept Razzeric's Tweaking | Thousand Needles 80.3 76.1 | Razzeric
accept Zamek's Distraction | Thousand Needles 79.8 77.0 | Zamek
turnin Zamek's Distraction | Thousand Needles 79.8 77.0 | Zamek
turnin Keeping Pace | Thousand Needles 77.2 77.4 | Rizzle's Unguarded Plans
accept Rizzle's Schematics | Thousand Needles 77.2 77.4 | Rizzle's Unguarded Plans
accept Back to Booty Bay | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Rizzle's Schematics | Thousand Needles 80.2 75.9 | Pozzik
accept Indurium Ore | Thousand Needles 80.2 75.9 | Pozzik
turnin Indurium Ore | Thousand Needles 80.2 75.9 | Pozzik
do Razzeric's Tweaking | Dustwallow Marsh 54.1 56.5
turnin Razzeric's Tweaking | Thousand Needles 80.3 76.1 | Razzeric
accept Safety First #1188 | Thousand Needles 80.3 76.1 | Razzeric
accept Get the Gnomes Drunk | Thousand Needles 77.8 77.3 | Kravel Koalbeard
accept Get the Goblins Drunk | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Get the Gnomes Drunk | Thousand Needles 77.6 76.9 | Gnome Pit Boss
accept Report Back to Fizzlebub | Thousand Needles 77.8 77.3 | Kravel Koalbeard
turnin Get the Goblins Drunk | Thousand Needles 79.9 76.7 | Goblin Pit Boss
accept Gahz'rilla | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
turnin Gahz'rilla | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
accept Morningdew the Elder | Thousand Needles 79.7 77.3 | Elder Morningdew
turnin Morningdew the Elder | Thousand Needles 79.7 77.3 | Elder Morningdew
turnin Wind Rider | Thousand Needles 44.9 48.9 | Elu
turnin Wanted - Arnak Grimtotem | Thousand Needles 45.7 50.7 | Cliffwatcher Longhorn
turnin Free at Last | Thousand Needles 46.0 51.6 | Thalia Amberhide
turnin The Sacred Flame #1197 | Thousand Needles 46.1 51.7 | Rau Cliffrunner
turnin Grimtotem Spying | Thousand Needles 45.7 50.7 | Cliffwatcher Longhorn
accept Skyseer the Elder | Thousand Needles 45.3 50.0 | Elder Skyseer
turnin Skyseer the Elder | Thousand Needles 45.3 50.0 | Elder Skyseer
# Turned in outside Thousand Needles: on your way out of the zone.
turnin Sacred Fire | Thunder Bluff 69.8 30.9 | Magatha Grimtotem
turnin Test of Lore #1152 | Stonetalon Mountains 78.8 45.7 | Braug Dimspirit
turnin Hemet Nesingwary | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin Martek the Exiled | Badlands 42.2 52.7 | Martek the Exiled
turnin Family Tree | Desolace 55.4 55.8 | Nataka Longhorn
turnin Wharfmaster Dizzywig #1111 | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
turnin The Rumormonger | Stranglethorn Vale 26.9 77.2 | Krazek
turnin Goblin Sponsorship #1178 | The Barrens 62.7 36.2 | Gazlowe
turnin Rituals of Power | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Safety First #1188 | Tanaris 51.0 27.2 | Shreev
turnin Back to Booty Bay | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
turnin Report Back to Fizzlebub | Stranglethorn Vale 27.1 77.2 | Crank Fizzlebub
]==] },
{ name = "Stonetalon Mountains 21-28 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Stonetalon Mountains (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Gerenzo's Orders #1090 | Stonetalon Mountains 71.9 60.0 | Piznik
turnin Gerenzo's Orders #1090 | Stonetalon Mountains 71.9 60.0 | Piznik
accept Gerenzo's Orders #1092 | Stonetalon Mountains 71.9 60.0 | Piznik
accept Super Reaper 6000 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
accept On Guard in Stonetalon #1085 | Stonetalon Mountains 59.9 66.8 | Kaela Shadowspear
accept Covert Ops - Alpha | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
accept Covert Ops - Beta | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
turnin On Guard in Stonetalon #1085 | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
accept A Gnome's Respite | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
do Super Reaper 6000 | Stonetalon Mountains 70.0 55.9
do Covert Ops - Beta | Stonetalon Mountains 74.5 59.3
do Covert Ops - Alpha | Stonetalon Mountains 66.1 51.3
do A Gnome's Respite | Stonetalon Mountains 66.3 51.1
turnin Super Reaper 6000 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
accept Further Instructions #1094 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
accept Gerenzo Wrenchwhistle | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
turnin Covert Ops - Beta | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
turnin Covert Ops - Alpha | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
turnin A Gnome's Respite | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
accept A Scroll from Mauren | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
accept An Old Colleague | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
accept Kaela's Update | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
turnin Kaela's Update | Stonetalon Mountains 59.9 66.8 | Kaela Shadowspear
accept Enraged Spirits | Stonetalon Mountains 59.9 66.8 | Kaela Shadowspear
do Enraged Spirits | Stonetalon Mountains 34.5 59.9
do Gerenzo Wrenchwhistle | Stonetalon Mountains 64.5 40.2
turnin Gerenzo's Orders #1092 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
turnin Gerenzo Wrenchwhistle | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
accept Reclaiming the Charred Vale #1057 | Stonetalon Mountains 37.1 8.1 | Keeper Albagorm
do Reclaiming the Charred Vale #1057 | Stonetalon Mountains 30.8 65.3
turnin Reclaiming the Charred Vale #1057 | Stonetalon Mountains 37.1 8.1 | Keeper Albagorm
accept Reclaiming the Charred Vale #1059 | Stonetalon Mountains 37.1 8.1 | Keeper Albagorm
accept Wounded Ancients | Stonetalon Mountains 59.9 66.8 | Kaela Shadowspear
do Wounded Ancients | Stonetalon Mountains 34.2 67.6
turnin Enraged Spirits | Stonetalon Mountains 59.9 66.8 | Kaela Shadowspear
turnin Wounded Ancients | Stonetalon Mountains 59.9 66.8 | Kaela Shadowspear
accept Update for Sentinel Thenysil | Stonetalon Mountains 59.9 66.8 | Kaela Shadowspear
accept Castpipe's Task | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
# Turned in outside Stonetalon Mountains: on your way out of the zone.
turnin Further Instructions #1094 | The Barrens 63.0 37.2 | Sputtervalve
turnin A Scroll from Mauren | Stormwind City 53.0 86.6 | Collin Mauren
turnin An Old Colleague | Ironforge 72.1 51.9 | Lomac Gearstrip
turnin Update for Sentinel Thenysil | Ashenvale 34.9 49.8 | Sentinel Thenysil
turnin Reclaiming the Charred Vale #1059 | Feralas 89.6 46.6 | Falfindel Waywarder
turnin Castpipe's Task | Ironforge 69.8 48.1 | Master Mechanic Castpipe
]==] },
{ name = "Stonetalon Mountains 18-30 quests (Horde)", faction = "H", text = [==[
# Zone guide for Stonetalon Mountains (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Boulderslide Ravine | Stonetalon Mountains 47.2 64.0 | Mor'rogal
accept Trouble in the Deeps | Stonetalon Mountains 47.4 64.2 | Tsunaman
accept Super Reaper 6000 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
do Super Reaper 6000 | Stonetalon Mountains 70.0 55.9
accept Gerenzo's Orders #1090 | Stonetalon Mountains 71.9 60.0 | Piznik
turnin Gerenzo's Orders #1090 | Stonetalon Mountains 71.9 60.0 | Piznik
accept Gerenzo's Orders #1092 | Stonetalon Mountains 71.9 60.0 | Piznik
accept Arachnophobia | Stonetalon Mountains 59.1 75.7 | Wanted Poster: Besseleth
do Arachnophobia | Stonetalon Mountains 54.8 72.0
do Boulderslide Ravine | Stonetalon Mountains 58.2 90.8
accept Blood Feeders | Stonetalon Mountains 71.2 95.0 | Xen'Zilla
accept Report to Kadrak #6542 | Stonetalon Mountains 73.2 94.9 | Darn Talongrip
accept Protect Kaya | Stonetalon Mountains 73.5 85.6 | Kaya Flathoof
do Blood Feeders | Stonetalon Mountains 59.0 73.8
turnin Super Reaper 6000 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
accept Further Instructions #1094 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
accept Gerenzo Wrenchwhistle | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
turnin Boulderslide Ravine | Stonetalon Mountains 47.2 64.0 | Mor'rogal
accept Earthen Arise | Stonetalon Mountains 47.2 64.0 | Mor'rogal
accept Cycle of Rebirth | Stonetalon Mountains 47.5 58.4 | Tammra Windfield
do Cycle of Rebirth | Stonetalon Mountains 49.7 45.1
turnin Cycle of Rebirth | Stonetalon Mountains 47.5 58.4 | Tammra Windfield
accept New Life | Stonetalon Mountains 47.5 58.4 | Tammra Windfield
do New Life | Stonetalon Mountains 31.4 68.5
turnin New Life | Stonetalon Mountains 47.5 58.4 | Tammra Windfield
turnin Blood Feeders | Stonetalon Mountains 71.2 95.0 | Xen'Zilla
accept Ken'zigla's Draught | Stonetalon Mountains 73.2 95.1 | Ken'zigla
accept Elemental War | Stonetalon Mountains 47.4 64.2 | Tsunaman
accept Cenarius' Legacy | Stonetalon Mountains 45.9 60.4 | Braelyn Firehand
do Elemental War | Stonetalon Mountains 34.5 59.9
turnin Earthen Arise | Stonetalon Mountains 47.2 64.0 | Mor'rogal
turnin Elemental War | Stonetalon Mountains 47.4 64.2 | Tsunaman
do Cenarius' Legacy | Stonetalon Mountains 35.4 15.3
accept Harpies Threaten | Stonetalon Mountains 47.2 61.2 | Maggran Earthbinder
do Harpies Threaten | Stonetalon Mountains 30.8 65.3
turnin Harpies Threaten | Stonetalon Mountains 47.2 61.2 | Maggran Earthbinder
accept Bloodfury Bloodline | Stonetalon Mountains 47.2 61.2 | Maggran Earthbinder
do Bloodfury Bloodline | Stonetalon Mountains 30.8 61.9
accept Jin'Zil's Forest Magic | Stonetalon Mountains 74.5 97.9 | Witch Doctor Jin'Zil
do Jin'Zil's Forest Magic | Stonetalon Mountains 38.8 10.3
turnin Jin'Zil's Forest Magic | Stonetalon Mountains 74.5 97.9 | Witch Doctor Jin'Zil
do Gerenzo Wrenchwhistle | Stonetalon Mountains 64.5 40.2
turnin Gerenzo's Orders #1092 | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
turnin Gerenzo Wrenchwhistle | Stonetalon Mountains 59.0 62.6 | Ziz Fizziks
turnin Bloodfury Bloodline | Stonetalon Mountains 47.2 61.2 | Maggran Earthbinder
turnin Arachnophobia | Stonetalon Mountains 47.2 61.2 | Maggran Earthbinder
accept Calling in the Reserves | Stonetalon Mountains 47.2 61.2 | Maggran Earthbinder
turnin Cenarius' Legacy | Stonetalon Mountains 45.9 60.4 | Braelyn Firehand
accept Ordanus | Stonetalon Mountains 45.9 60.4 | Braelyn Firehand
do Ordanus | Ashenvale 62.0 51.4
turnin Ordanus | Stonetalon Mountains 45.9 60.4 | Braelyn Firehand
accept The Den | Stonetalon Mountains 45.9 60.4 | Braelyn Firehand
do The Den | Stonetalon Mountains 25.6 11.4
turnin The Den | Stonetalon Mountains 26.6 10.9 | Talon Den Hoard
accept Test of Lore #1154 | Stonetalon Mountains 78.8 45.7 | Braug Dimspirit
do Test of Lore #1154 | Ashenvale 75.6 74.4
turnin Test of Lore #1154 | Stonetalon Mountains 78.8 45.7 | Braug Dimspirit
accept Test of Lore #6627 | Stonetalon Mountains 78.8 45.7 | Braug Dimspirit
turnin Test of Lore #6627 | Stonetalon Mountains 78.8 45.7 | Braug Dimspirit
accept Test of Lore #1159 | Stonetalon Mountains 78.8 45.7 | Braug Dimspirit
# Turned in outside Stonetalon Mountains: on your way out of the zone.
turnin Protect Kaya | The Barrens 35.2 27.8 | Makaba Flathoof
turnin Report to Kadrak #6542 | The Barrens 48.1 5.4 | Kadrak
turnin Ken'zigla's Draught | The Barrens 44.6 59.3 | Grunt Logmar
turnin Further Instructions #1094 | The Barrens 63.0 37.2 | Sputtervalve
turnin Trouble in the Deeps | Ashenvale 11.6 34.3 | Je'neu Sancrea
turnin Calling in the Reserves | Thousand Needles 31.9 21.7 | Grish Longrunner
turnin Test of Lore #1159 | Undercity 57.8 65.4 | Parqual Fintallas
]==] },
{ name = "Desolace 32-48 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Desolace (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Centaur Bounty #1387 | Desolace 66.7 10.9 | Corporal Melkins
accept Reagents for Reclaimers Inc. #1458 | Desolace 66.2 9.6 | Kreldig Ungor
accept Vahlarriel's Search #1437 | Desolace 66.4 11.8 | Vahlarriel Demonslayer
accept Brutal Politics | Desolace 66.7 10.9 | Captain Pentigast
accept Strange Alliance | Desolace 66.7 10.9 | Captain Pentigast
do Reagents for Reclaimers Inc. #1458 | Desolace 73.1 11.0
turnin Reagents for Reclaimers Inc. #1458 | Desolace 66.2 9.6 | Kreldig Ungor
accept Reagents for Reclaimers Inc. #1459 | Desolace 66.2 9.6 | Kreldig Ungor
turnin Vahlarriel's Search #1437 | Desolace 56.5 17.8 | Malem Chest
accept Vahlarriel's Search #1465 | Desolace 56.5 17.8 | Malem Chest
accept Sceptre of Light | Desolace 38.9 27.2 | Azore Aldamort
accept Claim Rackmore's Treasure! | Desolace 36.1 30.4 | Rackmore's Log
do Sceptre of Light | Desolace 55.2 30.2
do Centaur Bounty #1387 | Desolace 69.4 42.5
accept Bodyguard for Hire | Desolace 66.8 58.1 | Cork Gizelton
do Reagents for Reclaimers Inc. #1459 | Desolace 64.1 57.7
accept Kodo Roundup | Desolace 60.9 61.9 | Smeed Scrabblescrew
turnin Brutal Politics | Desolace 75.0 68.2 | Warug
accept Assault on the Kolkar | Desolace 75.0 68.2 | Warug
do Assault on the Kolkar | Desolace 68.6 45.7
turnin Assault on the Kolkar | Desolace 75.0 68.2 | Warug
accept Broken Tears | Desolace 75.0 68.2 | Warug
do Broken Tears | Desolace 40.8 94.8
turnin Strange Alliance | Desolace 36.2 79.2 | Uthek the Wise
accept Raid on the Kolkar | Desolace 36.2 79.2 | Uthek the Wise
do Claim Rackmore's Treasure! | Desolace 20.5 77.7
do Raid on the Kolkar | Desolace 69.4 42.5
turnin Broken Tears | Desolace 75.0 68.2 | Warug
accept Gizmo for Warug | Desolace 75.0 68.2 | Warug
turnin Gizmo for Warug | Desolace 75.0 68.2 | Warug
accept Khan Shaka | Desolace 75.0 68.2 | Warug
do Khan Shaka | Desolace 40.5 95.5
turnin Raid on the Kolkar | Desolace 36.2 79.2 | Uthek the Wise
accept Stealing Supplies | Desolace 36.2 79.2 | Uthek the Wise
do Stealing Supplies | Desolace 72.4 78.5
turnin Stealing Supplies | Desolace 36.2 79.2 | Uthek the Wise
accept Ongeku | Desolace 36.2 79.2 | Uthek the Wise
turnin Sceptre of Light | Desolace 38.9 27.2 | Azore Aldamort
accept Book of the Ancients | Desolace 38.9 27.2 | Azore Aldamort
turnin Book of the Ancients | Desolace 38.9 27.2 | Azore Aldamort
turnin Claim Rackmore's Treasure! | Desolace 30.0 8.7 | Rackmore's Chest
turnin Reagents for Reclaimers Inc. #1459 | Desolace 66.2 9.6 | Kreldig Ungor
accept The Karnitol Shipwreck #1454 | Desolace 66.2 9.6 | Kreldig Ungor
accept Reagents for Reclaimers Inc. #1466 | Desolace 66.2 9.6 | Kreldig Ungor
turnin Vahlarriel's Search #1465 | Desolace 66.4 11.8 | Vahlarriel Demonslayer
accept Vahlarriel's Search #1438 | Desolace 66.4 11.8 | Vahlarriel Demonslayer
turnin Vahlarriel's Search #1438 | Desolace 54.9 26.1 | Dalinda Malem
accept Search for Tyranis | Desolace 54.9 26.1 | Dalinda Malem
do Search for Tyranis | Desolace 53.0 29.1
turnin Search for Tyranis | Desolace 54.9 26.1 | Dalinda Malem
accept Return to Vahlarriel | Desolace 54.9 26.1 | Dalinda Malem
accept Bone Collector | Desolace 62.3 39.0 | Bibbly F'utzbuckle
accept Gizelton Caravan | Desolace 66.7 58.6 | Rigger Gizelton
turnin Kodo Roundup | Desolace 60.9 61.9 | Smeed Scrabblescrew
turnin Bodyguard for Hire | Desolace 60.9 61.9 | Smeed Scrabblescrew
turnin Gizelton Caravan | Desolace 60.9 61.9 | Smeed Scrabblescrew
do Bone Collector | Desolace 48.9 58.8
accept Ghost-o-plasm Round Up | Desolace 47.8 61.8 | Hornizz Brimbuzzle
accept Get Me Out of Here! | Desolace 34.0 53.5 | Melizza Brimbuzzle
turnin Ghost-o-plasm Round Up | Desolace 47.8 61.8 | Hornizz Brimbuzzle
turnin Get Me Out of Here! | Desolace 47.8 61.8 | Hornizz Brimbuzzle
do Reagents for Reclaimers Inc. #1466 | Desolace 51.6 85.7
accept Down the Scarlet Path #261 | Desolace 66.5 7.9 | Brother Anton
turnin Reagents for Reclaimers Inc. #1466 | Desolace 66.2 9.6 | Kreldig Ungor
accept Reagents for Reclaimers Inc. #1467 | Desolace 66.2 9.6 | Kreldig Ungor
turnin The Karnitol Shipwreck #1454 | Desolace 36.1 30.4 | Karnitol's Chest
accept The Karnitol Shipwreck #1455 | Desolace 36.1 30.4 | Karnitol's Chest
turnin The Karnitol Shipwreck #1455 | Desolace 66.2 9.6 | Kreldig Ungor
accept The Karnitol Shipwreck #1456 | Desolace 66.2 9.6 | Kreldig Ungor
do The Karnitol Shipwreck #1456 | Desolace 28.7 12.5
turnin Return to Vahlarriel | Desolace 66.4 11.8 | Vahlarriel Demonslayer
turnin Centaur Bounty #1387 | Desolace 66.7 10.9 | Corporal Melkins
turnin The Karnitol Shipwreck #1456 | Desolace 66.2 9.6 | Kreldig Ungor
accept The Karnitol Shipwreck #1457 | Desolace 66.2 9.6 | Kreldig Ungor
do Down the Scarlet Path #261 | Desolace 63.9 87.2
turnin Down the Scarlet Path #261 | Desolace 66.5 7.9 | Brother Anton
accept Down the Scarlet Path #1052 | Desolace 66.5 7.9 | Brother Anton
do Ongeku | Swamp of Sorrows 65.1 22.0
turnin Ongeku | Desolace 36.2 79.2 | Uthek the Wise
accept Khan Jehn | Desolace 36.2 79.2 | Uthek the Wise
do Khan Jehn | Desolace 66.0 80.4
turnin Khan Jehn | Desolace 36.2 79.2 | Uthek the Wise
accept Khan Hratha #1380 | Desolace 36.2 79.2 | Uthek the Wise
turnin Khan Hratha #1380 | Desolace 36.2 79.2 | Uthek the Wise
turnin Khan Shaka | Desolace 75.0 68.2 | Warug
accept Khan Hratha #1381 | Desolace 75.0 68.2 | Warug
turnin Khan Hratha #1381 | Desolace 75.0 68.2 | Warug
accept Twisted Evils | Desolace 62.2 39.6 | Willow
accept Vyletongue Corruption #7041 | Desolace 68.5 8.9 | Talendria
turnin Vyletongue Corruption #7041 | Desolace 68.5 8.9 | Talendria
do Twisted Evils | Desolace 30.4 60.2
turnin Bone Collector | Desolace 62.3 39.0 | Bibbly F'utzbuckle
turnin Twisted Evils | Desolace 62.2 39.6 | Willow
accept The Pariah's Instructions | Desolace 50.4 86.6 | Centaur Pariah
turnin The Pariah's Instructions | Desolace 50.4 86.6 | Centaur Pariah
accept Legends of Maraudon | Desolace 32.1 64.0 | Cavindra
turnin Legends of Maraudon | Desolace 32.1 64.0 ?
accept Corruption of Earth and Seed #7065 | Desolace 63.8 10.7 | Keeper Marandis
turnin Corruption of Earth and Seed #7065 | Desolace 63.8 10.7 | Keeper Marandis
# Turned in outside Desolace: on your way out of the zone.
turnin The Karnitol Shipwreck #1457 | Ironforge 70.0 21.3 | Roetten Stonehammer
turnin Reagents for Reclaimers Inc. #1467 | Ironforge 70.0 21.3 | Roetten Stonehammer
turnin Down the Scarlet Path #1052 | Hillsbrad Foothills 51.5 58.4 | Raleigh the Devout
]==] },
{ name = "Desolace 31-48 quests (Horde)", faction = "H", text = [==[
# Zone guide for Desolace (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Alliance Relations #1433 | Desolace 52.6 54.4 | Takata Steelblade
accept Befouled by Satyr | Desolace 52.6 54.4 | Takata Steelblade
accept The Corrupter #1481 | Desolace 52.2 53.4 | Maurin Bonesplitter
accept Gelkis Alliance | Desolace 56.3 59.7 | Gurda Wildmane
accept Magram Alliance | Desolace 56.3 59.7 | Gurda Wildmane
accept Khan Dez'hepah | Desolace 56.2 59.6 | Felgur Twocuts
accept Kodo Roundup | Desolace 60.9 61.9 | Smeed Scrabblescrew
accept Bodyguard for Hire | Desolace 66.8 58.1 | Cork Gizelton
turnin Alliance Relations #1433 | Desolace 52.2 53.4 | Maurin Bonesplitter
accept The Burning of Spirits | Desolace 52.2 53.4 | Maurin Bonesplitter
turnin The Burning of Spirits | Desolace 52.2 53.4 | Maurin Bonesplitter
accept Alliance Relations #1436 | Desolace 52.6 54.4 | Takata Steelblade
do Khan Dez'hepah | Desolace 73.4 41.6
do Befouled by Satyr | Desolace 73.6 19.1
do The Corrupter #1481 | Desolace 72.6 13.2
accept Sceptre of Light | Desolace 38.9 27.2 | Azore Aldamort
accept Claim Rackmore's Treasure! | Desolace 36.1 30.4 | Rackmore's Log
do Sceptre of Light | Desolace 55.2 30.2
turnin Sceptre of Light | Desolace 38.9 27.2 | Azore Aldamort
accept Book of the Ancients | Desolace 38.9 27.2 | Azore Aldamort
turnin Book of the Ancients | Desolace 38.9 27.2 | Azore Aldamort
accept Catch of the Day | Desolace 55.4 55.8 | Nataka Longhorn
turnin Catch of the Day | Desolace 55.4 55.8 | Nataka Longhorn
turnin The Corrupter #1481 | Desolace 52.2 53.4 | Maurin Bonesplitter
accept The Corrupter #1482 | Desolace 52.2 53.4 | Maurin Bonesplitter
turnin Khan Dez'hepah | Desolace 56.2 59.6 | Felgur Twocuts
accept Centaur Bounty #1366 | Desolace 56.2 59.6 | Felgur Twocuts
do Centaur Bounty #1366 | Desolace 69.4 42.5
turnin Centaur Bounty #1366 | Desolace 56.2 59.6 | Felgur Twocuts
turnin Magram Alliance | Desolace 75.0 68.2 | Warug
accept Broken Tears | Desolace 75.0 68.2 | Warug
do Broken Tears | Desolace 40.8 94.8
turnin Gelkis Alliance | Desolace 36.2 79.2 | Uthek the Wise
accept Stealing Supplies | Desolace 36.2 79.2 | Uthek the Wise
accept Hunting in Stranglethorn | Desolace 25.0 72.3 | Roon Wildmane
accept Fish in a Bucket | Desolace 22.4 73.1 | Jinar'Zillen
accept Clam Bait | Desolace 22.6 72.0 | Mai'Lahii
accept Other Fish to Fry | Desolace 23.3 72.9 | Drulzegar Skraghook
accept Hand of Iruxos | Desolace 25.8 68.2 | Taiga Wisemane
turnin Hand of Iruxos | Desolace 25.8 68.2 | Taiga Wisemane
accept Portals of the Legion | Desolace 25.8 68.2 | Taiga Wisemane
turnin Portals of the Legion | Desolace 25.8 68.2 | Taiga Wisemane
do Claim Rackmore's Treasure! | Desolace 20.5 77.7
do Fish in a Bucket | Desolace 20.5 77.7
accept Gizelton Caravan | Desolace 66.7 58.6 | Rigger Gizelton
turnin Bodyguard for Hire | Desolace 60.9 61.9 | Smeed Scrabblescrew
turnin Kodo Roundup | Desolace 60.9 61.9 | Smeed Scrabblescrew
turnin Gizelton Caravan | Desolace 60.9 61.9 | Smeed Scrabblescrew
do Stealing Supplies | Desolace 72.4 78.5
turnin Broken Tears | Desolace 75.0 68.2 | Warug
accept Gizmo for Warug | Desolace 75.0 68.2 | Warug
turnin Gizmo for Warug | Desolace 75.0 68.2 | Warug
accept Khan Shaka | Desolace 75.0 68.2 | Warug
accept Ghost-o-plasm Round Up | Desolace 47.8 61.8 | Hornizz Brimbuzzle
accept Get Me Out of Here! | Desolace 34.0 53.5 | Melizza Brimbuzzle
turnin Ghost-o-plasm Round Up | Desolace 47.8 61.8 | Hornizz Brimbuzzle
turnin Get Me Out of Here! | Desolace 47.8 61.8 | Hornizz Brimbuzzle
accept Bone Collector | Desolace 62.3 39.0 | Bibbly F'utzbuckle
do Bone Collector | Desolace 48.9 58.8
do Clam Bait | Desolace 36.7 24.2
do Other Fish to Fry | Desolace 34.6 17.6
do The Corrupter #1482 | Desolace 33.9 10.2
turnin Claim Rackmore's Treasure! | Desolace 30.0 8.7 | Rackmore's Chest
turnin The Corrupter #1482 | Desolace 52.2 53.4 | Maurin Bonesplitter
accept The Corrupter #1484 | Desolace 52.2 53.4 | Maurin Bonesplitter
turnin The Corrupter #1484 | Desolace 52.6 54.4 | Takata Steelblade
accept The Corrupter #1488 | Desolace 52.6 54.4 | Takata Steelblade
do The Corrupter #1488 | Desolace 57.0 75.7
do Khan Shaka | Desolace 40.5 95.5
turnin Stealing Supplies | Desolace 36.2 79.2 | Uthek the Wise
accept Ongeku | Desolace 36.2 79.2 | Uthek the Wise
turnin Fish in a Bucket | Desolace 22.4 73.1 | Jinar'Zillen
turnin Clam Bait | Desolace 22.6 72.0 | Mai'Lahii
turnin Other Fish to Fry | Desolace 23.3 72.9 | Drulzegar Skraghook
turnin Befouled by Satyr | Desolace 52.6 54.4 | Takata Steelblade
turnin The Corrupter #1488 | Desolace 52.6 54.4 | Takata Steelblade
turnin Khan Shaka | Desolace 75.0 68.2 | Warug
accept Khan Hratha #1381 | Desolace 75.0 68.2 | Warug
turnin Khan Hratha #1381 | Desolace 75.0 68.2 | Warug
do Ongeku | Swamp of Sorrows 65.1 22.0
turnin Ongeku | Desolace 36.2 79.2 | Uthek the Wise
accept Khan Jehn | Desolace 36.2 79.2 | Uthek the Wise
do Khan Jehn | Desolace 66.0 80.4
turnin Khan Jehn | Desolace 36.2 79.2 | Uthek the Wise
accept Khan Hratha #1380 | Desolace 36.2 79.2 | Uthek the Wise
turnin Khan Hratha #1380 | Desolace 36.2 79.2 | Uthek the Wise
accept Vyletongue Corruption #7029 | Desolace 23.2 70.3 | Vark Battlescar
turnin Vyletongue Corruption #7029 | Desolace 23.2 70.3 | Vark Battlescar
accept Twisted Evils | Desolace 62.2 39.6 | Willow
do Twisted Evils | Desolace 30.4 60.2
turnin Bone Collector | Desolace 62.3 39.0 | Bibbly F'utzbuckle
turnin Twisted Evils | Desolace 62.2 39.6 | Willow
accept The Pariah's Instructions | Desolace 50.4 86.6 | Centaur Pariah
turnin The Pariah's Instructions | Desolace 50.4 86.6 | Centaur Pariah
accept Legends of Maraudon | Desolace 32.1 64.0 | Cavindra
turnin Legends of Maraudon | Desolace 32.1 64.0 ?
accept Corruption of Earth and Seed #7064 | Desolace 26.9 77.7 | Selendra
turnin Corruption of Earth and Seed #7064 | Desolace 26.9 77.7 | Selendra
# Turned in outside Desolace: on your way out of the zone.
turnin Hunting in Stranglethorn | Stranglethorn Vale 35.7 10.8 | Hemet Nesingwary
turnin Alliance Relations #1436 | Orgrimmar 22.6 52.6 | Keldran
]==] },
{ name = "Feralas 43-58 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Feralas (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Wild Leather Armor #2847 | Feralas 30.6 42.7 | Pratt McGrubben
accept The Mark of Quality #2821 | Feralas 30.6 42.7 | Pratt McGrubben
accept The High Wilderness | Feralas 31.8 45.6 | Angelas Moonbreeze
accept The Missing Courier #4124 | Feralas 30.4 46.2 | Latronicus Moonspear
accept The Ruins of Solarsal | Feralas 30.3 46.2 | Shandris Feathermoon
turnin The Missing Courier #4124 | Feralas 31.9 45.1 | Ginro Hearthkindle
accept The Missing Courier #4125 | Feralas 31.9 45.1 | Ginro Hearthkindle
turnin The Ruins of Solarsal | Feralas 26.3 52.3 | Solarsal Gazebo
accept Return to Feathermoon Stronghold | Feralas 26.3 52.3 | Solarsal Gazebo
turnin Return to Feathermoon Stronghold | Feralas 30.3 46.2 | Shandris Feathermoon
accept Against the Hatecrest #3130 | Feralas 30.3 46.2 | Shandris Feathermoon
turnin Against the Hatecrest #3130 | Feralas 30.4 46.2 | Latronicus Moonspear
accept Against the Hatecrest #2869 | Feralas 30.4 46.2 | Latronicus Moonspear
do Against the Hatecrest #2869 | Feralas 29.3 56.3
turnin Against the Hatecrest #2869 | Feralas 30.4 46.2 | Latronicus Moonspear
accept Against Lord Shalzaru | Feralas 30.4 46.2 | Latronicus Moonspear
do Against Lord Shalzaru | Feralas 28.5 70.5
turnin The Missing Courier #4125 | Feralas 45.4 65.0 | Wrecked Row Boat
accept Boat Wreckage | Feralas 45.4 65.0 | Wrecked Row Boat
do The Mark of Quality #2821 | Feralas 55.9 58.8
accept Rescue OOX-22/FE! | Feralas 53.4 55.7 | Homing Robot OOX-22/FE
do The High Wilderness | Feralas 59.6 64.6
accept The Crone of the Kraul | Feralas 89.6 46.6 | Falfindel Waywarder
accept Freedom for All Creatures | Feralas 65.9 45.6 | Kindal Moonweaver
turnin Freedom for All Creatures | Feralas 65.9 45.6 | Kindal Moonweaver
accept Doling Justice #2970 | Feralas 66.0 45.6 | Jer'kai Moonweaver
do Doling Justice #2970 | Feralas 69.0 40.2
turnin Doling Justice #2970 | Feralas 66.0 45.6 | Jer'kai Moonweaver
accept Doling Justice #2972 | Feralas 66.0 45.6 | Jer'kai Moonweaver
turnin Boat Wreckage | Feralas 31.9 45.1 | Ginro Hearthkindle
accept The Knife Revealed | Feralas 31.9 45.1 | Ginro Hearthkindle
accept In Search of Knowledge | Feralas 31.8 45.5 | Troyas Moonbreeze
turnin Against Lord Shalzaru | Feralas 30.4 46.2 | Latronicus Moonspear
accept Delivering the Relic | Feralas 30.4 46.2 | Latronicus Moonspear
turnin The Mark of Quality #2821 | Feralas 30.6 42.7 | Pratt McGrubben
accept Improved Quality #7733 | Feralas 30.6 42.7 | Pratt McGrubben
turnin The Knife Revealed | Feralas 32.4 43.8 | Quintis Jonespyre
accept Psychometric Reading | Feralas 32.4 43.8 | Quintis Jonespyre
turnin Psychometric Reading | Feralas 31.9 45.1 | Ginro Hearthkindle
accept The Woodpaw Gnolls | Feralas 31.9 45.1 | Ginro Hearthkindle
accept The Stave of Equinex | Feralas 31.8 45.5 | Troyas Moonbreeze
do Improved Quality #7733 | Feralas 55.0 32.5
accept To the Top | Feralas 45.8 16.5 | Marli Wishrunner
turnin To the Top | Feralas 45.8 16.5 | Marli Wishrunner
turnin The Stave of Equinex | Feralas 38.8 13.2 | Equinex Monolith
accept The Morrow Stone | Feralas 38.8 13.2 | Equinex Monolith
accept The Giant Guardian | Feralas 42.4 22.0 | Rockbiter
turnin The Giant Guardian | Feralas 38.2 10.3 | Shay Leafrunner
accept Wandering Shay | Feralas 38.2 10.3 | Shay Leafrunner
do Wandering Shay | Feralas 38.2 10.3
turnin Wandering Shay | Feralas 42.4 22.0 | Rockbiter
accept Fuel for the Zapping | Feralas 44.8 43.4 | Zorbin Fandazzle
accept Zapped Giants | Feralas 44.8 43.4 | Zorbin Fandazzle
do Fuel for the Zapping | Feralas 45.4 68.0
turnin The Woodpaw Gnolls | Feralas 73.3 56.3 | Large Leather Backpacks
accept The Writhing Deep | Feralas 73.3 56.3 | Large Leather Backpacks
turnin The Writhing Deep | Feralas 72.1 63.7 | Zukk'ash Pod
accept Freed from the Hive | Feralas 72.1 63.7 | Zukk'ash Pod
turnin The Morrow Stone | Feralas 31.8 45.5 | Troyas Moonbreeze
turnin The High Wilderness | Feralas 31.8 45.6 | Angelas Moonbreeze
turnin Freed from the Hive | Feralas 31.9 45.1 | Ginro Hearthkindle
accept A Hero's Welcome | Feralas 31.9 45.1 | Ginro Hearthkindle
turnin A Hero's Welcome | Feralas 30.3 46.2 | Shandris Feathermoon
accept Rise of the Silithid #4267 | Feralas 30.3 46.2 | Shandris Feathermoon
do Wild Leather Armor #2847 | Dustwallow Marsh 43.0 82.1
turnin Wild Leather Armor #2847 | Feralas 30.6 42.7 | Pratt McGrubben
accept Wild Leather Boots #2851 | Feralas 30.6 42.7 | Pratt McGrubben
accept Wild Leather Helmet #2850 | Feralas 30.6 42.7 | Pratt McGrubben
accept Wild Leather Leggings #2852 | Feralas 30.6 42.7 | Pratt McGrubben
accept Wild Leather Shoulders #2848 | Feralas 30.6 42.7 | Pratt McGrubben
accept Wild Leather Vest #2849 | Feralas 30.6 42.7 | Pratt McGrubben
do Wild Leather Boots #2851 | Stranglethorn Vale 29.8 19.1
do Wild Leather Helmet #2850 | Stranglethorn Vale 29.8 19.1
do Wild Leather Leggings #2852 | Stranglethorn Vale 29.8 19.1
do Wild Leather Shoulders #2848 | Stranglethorn Vale 29.8 19.1
do Wild Leather Vest #2849 | Stranglethorn Vale 29.8 19.1
turnin Wild Leather Boots #2851 | Feralas 30.6 42.7 | Pratt McGrubben
turnin Wild Leather Helmet #2850 | Feralas 30.6 42.7 | Pratt McGrubben
turnin Wild Leather Leggings #2852 | Feralas 30.6 42.7 | Pratt McGrubben
turnin Wild Leather Shoulders #2848 | Feralas 30.6 42.7 | Pratt McGrubben
turnin Wild Leather Vest #2849 | Feralas 30.6 42.7 | Pratt McGrubben
accept Master of the Wild Leather #2853 | Feralas 30.6 42.7 | Pratt McGrubben
accept Jonespyre's Request #3788 | Feralas 31.0 43.5 | Innkeeper Shyria
accept The Mystery of Morrowgrain | Feralas 32.4 43.8 | Quintis Jonespyre
accept The Sunken Temple #3445 | Feralas 31.8 45.6 | Angelas Moonbreeze
accept Haze of Evil | Feralas 45.1 25.6 | Gregan Brewspewer
accept The Videre Elixir #4041 | Feralas 45.1 25.6 | Gregan Brewspewer
do The Videre Elixir #4041 | Feralas 44.5 10.1
turnin The Videre Elixir #4041 | Feralas 45.1 25.6 | Gregan Brewspewer
accept An Orphan Looking For a Home | Feralas 65.9 45.6 | Kindal Moonweaver
turnin Fuel for the Zapping | Feralas 44.8 43.4 | Zorbin Fandazzle
turnin Zapped Giants | Feralas 44.8 43.4 | Zorbin Fandazzle
accept Again With the Zapped Giants | Feralas 44.8 43.4 | Zorbin Fandazzle
accept Refuel for the Zapping | Feralas 44.8 43.4 | Zorbin Fandazzle
turnin The Mystery of Morrowgrain | Feralas 32.4 43.8 | Quintis Jonespyre
accept Morrowgrain to Feathermoon Stronghold | Feralas 32.4 43.8 | Quintis Jonespyre
do Refuel for the Zapping | Feralas 45.4 68.0
turnin Again With the Zapped Giants | Feralas 44.8 43.4 | Zorbin Fandazzle
turnin Refuel for the Zapping | Feralas 44.8 43.4 | Zorbin Fandazzle
turnin The Crone of the Kraul | Feralas 89.6 46.6 | Falfindel Waywarder
accept Tribal Leatherworking #5143 | Feralas 89.4 46.6 | Caryssia Moonhunter
turnin Tribal Leatherworking #5143 | Feralas 89.4 46.6 | Caryssia Moonhunter
accept Pusillin and the Elder Azj'Tordin | Feralas 76.9 37.4 | Azj'Tordin
accept Grimtotem the Elder | Feralas 76.7 37.9 | Elder Grimtotem
turnin Pusillin and the Elder Azj'Tordin | Feralas 76.9 37.4 | Azj'Tordin
turnin Grimtotem the Elder | Feralas 76.7 37.9 | Elder Grimtotem
turnin Delivering the Relic | Feralas 30.1 45.1 | Vestia Moonspear
accept Lethtendris's Web #7488 | Feralas 30.4 46.2 | Latronicus Moonspear
turnin Lethtendris's Web #7488 | Feralas 30.4 46.2 | Latronicus Moonspear
turnin Improved Quality #7733 | Feralas 30.6 42.7 | Pratt McGrubben
turnin Morrowgrain to Feathermoon Stronghold | Feralas 32.4 43.8 | Quintis Jonespyre
turnin Jonespyre's Request #3788 | Feralas 32.4 43.8 | Quintis Jonespyre
accept Elven Legends #7482 | Feralas 31.6 43.4 | Scholar Runethorn
turnin Elven Legends #7482 | Feralas 31.6 43.4 | Scholar Runethorn
# Turned in outside Feralas: on your way out of the zone.
turnin Rescue OOX-22/FE! | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin Master of the Wild Leather #2853 | Darnassus 64.4 21.5 | Telonis
turnin Rise of the Silithid #4267 | Darnassus 41.8 85.6 | Gracina Spiritmight
turnin Doling Justice #2972 | Darnassus 39.1 81.6 | Tyrande Whisperwind
turnin In Search of Knowledge | Teldrassil 55.4 92.2 | Daryn Lightwind
turnin An Orphan Looking For a Home | Thousand Needles 78.4 74.7 | Quentin
turnin The Sunken Temple #3445 | Tanaris 52.7 45.9 | Marvon Rivetseeker
turnin Haze of Evil | Un'Goro Crater 42.9 9.6 | Muigin
]==] },
{ name = "Feralas 43-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Feralas (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept War on the Woodpaw | Feralas 74.9 42.5 | Hadoken Swiftstrider
accept The Ogres of Feralas #2975 | Feralas 75.8 43.6 | Rok Orhan
accept A New Cloak's Sheen | Feralas 75.9 42.7 | Krueg Skullsplitter
accept Dark Ceremony | Feralas 75.8 43.6 | Rok Orhan
accept A Strange Request | Feralas 74.4 43.4 | Witch Doctor Uzer'i
accept Wild Leather Armor #2854 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept The Mark of Quality #2822 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept Testing the Vessel | Feralas 74.4 43.4 | Witch Doctor Uzer'i
accept Gordunni Cobalt | Feralas 75.7 44.3 | Orwin Gizzmick
do War on the Woodpaw | Feralas 71.2 53.8
do A New Cloak's Sheen | Feralas 65.5 47.4
accept Rescue OOX-22/FE! | Feralas 53.4 55.7 | Homing Robot OOX-22/FE
do The Mark of Quality #2822 | Feralas 55.9 58.8
do Dark Ceremony | Feralas 62.1 73.4
turnin Testing the Vessel | Feralas 74.4 43.4 | Witch Doctor Uzer'i
turnin War on the Woodpaw | Feralas 74.9 42.5 | Hadoken Swiftstrider
turnin The Mark of Quality #2822 | Feralas 74.4 42.9 | Jangdor Swiftstrider
turnin Dark Ceremony | Feralas 75.8 43.6 | Rok Orhan
accept Alpha Strike | Feralas 74.9 42.5 | Hadoken Swiftstrider
accept Hippogryph Muisek | Feralas 74.4 43.4 | Witch Doctor Uzer'i
accept The Gordunni Orb | Feralas 75.8 43.6 | Rok Orhan
accept Improved Quality #7734 | Feralas 74.4 42.9 | Jangdor Swiftstrider
turnin Hippogryph Muisek | Feralas 74.4 43.4 | Witch Doctor Uzer'i
accept Faerie Dragon Muisek | Feralas 74.4 43.4 | Witch Doctor Uzer'i
do The Ogres of Feralas #2975 | Feralas 75.4 33.0
turnin A New Cloak's Sheen | Feralas 75.9 42.7 | Krueg Skullsplitter
turnin The Ogres of Feralas #2975 | Feralas 75.8 43.6 | Rok Orhan
accept The Ogres of Feralas #2980 | Feralas 75.8 43.6 | Rok Orhan
accept A Grim Discovery #2974 | Feralas 75.9 42.7 | Krueg Skullsplitter
do A Grim Discovery #2974 | Feralas 69.0 40.2
do Alpha Strike | Feralas 68.7 54.3
do The Ogres of Feralas #2980 | Feralas 64.0 68.6
do Improved Quality #7734 | Feralas 55.0 32.5
accept To the Top | Feralas 45.8 16.5 | Marli Wishrunner
turnin To the Top | Feralas 45.8 16.5 | Marli Wishrunner
turnin Alpha Strike | Feralas 74.9 42.5 | Hadoken Swiftstrider
accept Woodpaw Investigation | Feralas 74.9 42.5 | Hadoken Swiftstrider
turnin A Grim Discovery #2974 | Feralas 75.9 42.7 | Krueg Skullsplitter
accept A Grim Discovery #2976 | Feralas 75.9 42.7 | Krueg Skullsplitter
turnin Woodpaw Investigation | Feralas 71.6 55.9 | Woodpaw Battle Map
accept The Battle Plans | Feralas 71.6 55.9 | Woodpaw Battle Map
turnin Faerie Dragon Muisek | Feralas 74.4 43.4 | Witch Doctor Uzer'i
turnin The Battle Plans | Feralas 74.9 42.5 | Hadoken Swiftstrider
accept Zukk'ash Infestation | Feralas 74.9 42.5 | Hadoken Swiftstrider
accept Stinglasher | Feralas 74.9 42.5 | Hadoken Swiftstrider
accept Natural Materials | Feralas 74.4 43.4 | Witch Doctor Uzer'i
accept Treant Muisek | Feralas 74.4 43.4 | Witch Doctor Uzer'i
turnin Treant Muisek | Feralas 74.4 43.4 | Witch Doctor Uzer'i
accept Mountain Giant Muisek | Feralas 74.4 43.4 | Witch Doctor Uzer'i
do Stinglasher | Feralas 77.0 61.6
do Zukk'ash Infestation | Feralas 78.0 64.1
turnin Stinglasher | Feralas 74.9 42.5 | Hadoken Swiftstrider
turnin Zukk'ash Infestation | Feralas 74.9 42.5 | Hadoken Swiftstrider
accept Zukk'ash Report | Feralas 74.9 42.5 | Hadoken Swiftstrider
do Natural Materials | Feralas 44.0 23.0
turnin Mountain Giant Muisek | Feralas 74.4 43.4 | Witch Doctor Uzer'i
turnin Natural Materials | Feralas 74.4 43.4 | Witch Doctor Uzer'i
accept Weapons of Spirit | Feralas 74.4 43.4 | Witch Doctor Uzer'i
accept Fuel for the Zapping | Feralas 44.8 43.4 | Zorbin Fandazzle
accept Zapped Giants | Feralas 44.8 43.4 | Zorbin Fandazzle
do Fuel for the Zapping | Feralas 45.4 68.0
do Wild Leather Armor #2854 | Dustwallow Marsh 43.0 82.1
turnin Wild Leather Armor #2854 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept Wild Leather Helmet #2857 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept Wild Leather Leggings #2859 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept Wild Leather Shoulders #2855 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept Wild Leather Vest #2856 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept Wild Leather Boots #2858 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept Dark Heart | Feralas 76.2 43.8 | Talo Thornhoof
accept Vengeance on the Northspring | Feralas 76.2 43.8 | Talo Thornhoof
do Vengeance on the Northspring | Feralas 37.8 15.9
do Wild Leather Helmet #2857 | Stranglethorn Vale 29.8 19.1
do Wild Leather Leggings #2859 | Stranglethorn Vale 29.8 19.1
do Wild Leather Shoulders #2855 | Stranglethorn Vale 29.8 19.1
do Wild Leather Vest #2856 | Stranglethorn Vale 29.8 19.1
do Wild Leather Boots #2858 | Stranglethorn Vale 29.8 19.1
turnin Wild Leather Helmet #2857 | Feralas 74.4 42.9 | Jangdor Swiftstrider
turnin Wild Leather Leggings #2859 | Feralas 74.4 42.9 | Jangdor Swiftstrider
turnin Wild Leather Shoulders #2855 | Feralas 74.4 42.9 | Jangdor Swiftstrider
turnin Wild Leather Vest #2856 | Feralas 74.4 42.9 | Jangdor Swiftstrider
turnin Wild Leather Boots #2858 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept Master of the Wild Leather #2860 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept The Sunken Temple #3380 | Feralas 74.4 43.4 | Witch Doctor Uzer'i
accept The Strength of Corruption | Feralas 76.2 43.8 | Talo Thornhoof
accept The Videre Elixir #4041 | Feralas 45.1 25.6 | Gregan Brewspewer
do The Videre Elixir #4041 | Feralas 44.5 10.1
turnin The Videre Elixir #4041 | Feralas 45.1 25.6 | Gregan Brewspewer
do The Strength of Corruption | Felwood 56.5 21.2
turnin Fuel for the Zapping | Feralas 44.8 43.4 | Zorbin Fandazzle
turnin Zapped Giants | Feralas 44.8 43.4 | Zorbin Fandazzle
accept Again With the Zapped Giants | Feralas 44.8 43.4 | Zorbin Fandazzle
accept Refuel for the Zapping | Feralas 44.8 43.4 | Zorbin Fandazzle
do Refuel for the Zapping | Feralas 45.4 68.0
turnin Again With the Zapped Giants | Feralas 44.8 43.4 | Zorbin Fandazzle
turnin Refuel for the Zapping | Feralas 44.8 43.4 | Zorbin Fandazzle
turnin The Strength of Corruption | Feralas 76.2 43.8 | Talo Thornhoof
turnin Dark Heart | Feralas 76.2 43.8 | Talo Thornhoof
turnin Gordunni Cobalt | Feralas 75.7 44.3 | Orwin Gizzmick
turnin The Ogres of Feralas #2980 | Feralas 75.8 43.6 | Rok Orhan
turnin Vengeance on the Northspring | Feralas 76.2 43.8 | Talo Thornhoof
accept Lethtendris's Web #7489 | Feralas 76.2 43.8 | Talo Thornhoof
turnin Weapons of Spirit | Feralas 74.4 43.4 | Witch Doctor Uzer'i
turnin Improved Quality #7734 | Feralas 74.4 42.9 | Jangdor Swiftstrider
accept Elven Legends #7481 | Feralas 75.2 43.8 | Sage Korolusk
accept Pusillin and the Elder Azj'Tordin | Feralas 76.9 37.4 | Azj'Tordin
accept Grimtotem the Elder | Feralas 76.7 37.9 | Elder Grimtotem
turnin Pusillin and the Elder Azj'Tordin | Feralas 76.9 37.4 | Azj'Tordin
turnin Grimtotem the Elder | Feralas 76.7 37.9 | Elder Grimtotem
turnin Lethtendris's Web #7489 | Feralas 76.2 43.8 | Talo Thornhoof
turnin Elven Legends #7481 | Feralas 75.2 43.8 | Sage Korolusk
accept Blood of the Black Dragon Champion | Feralas 46.4 18.2 | Rexxar
accept The Testament of Rexxar | Feralas 46.4 18.2 | Rexxar
turnin Blood of the Black Dragon Champion | Feralas 46.4 18.2 | Rexxar
# Turned in outside Feralas: on your way out of the zone.
turnin A Strange Request | Orgrimmar 49.5 50.6 | Neeru Fireblade
turnin Rescue OOX-22/FE! | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin A Grim Discovery #2976 | Orgrimmar 75.2 34.2 | Belgrom Rockmaul
turnin Master of the Wild Leather #2860 | Thunder Bluff 41.5 42.6 | Una
turnin The Gordunni Orb | Orgrimmar 39.2 86.3 | Uthel'nay
turnin Zukk'ash Report | Orgrimmar 56.3 46.7 | Zilzibin Drumlore
turnin The Sunken Temple #3380 | Tanaris 52.7 45.9 | Marvon Rivetseeker
turnin The Testament of Rexxar | Western Plaguelands 50.8 77.8 | Myranda the Hag
]==] },
{ name = "Dustwallow Marsh 35-46 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Dustwallow Marsh (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Soothing Spices | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
accept The Orc Report | Dustwallow Marsh 55.4 25.9 | Loose Dirt
turnin Soothing Spices | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
accept Jarl Needs Eyes | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
accept Stinky's Escape #1222 | Dustwallow Marsh 46.9 17.5 | "Stinky" Ignatz
do Jarl Needs Eyes | Dustwallow Marsh 32.5 23.3
accept Hungry! | Dustwallow Marsh 35.2 38.3 | Mudcrush Durtfeet
accept Suspicious Hoofprints #1284 | Dustwallow Marsh 29.7 47.6 | Suspicious Hoofprint
accept The Black Shield #1253 | Dustwallow Marsh 29.6 48.6 | Black Shield
accept Lieutenant Paval Reethe #1252 | Dustwallow Marsh 29.8 48.2 | Theramore Guard Badge
accept Hidden Secrets | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Items of Power | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Mage's Wand | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Journey to Astranaar | Dustwallow Marsh 66.5 45.2 | Fiora Longears
accept Highperch Venom | Dustwallow Marsh 66.5 45.2 | Fiora Longears
accept They Call Him Smiling Jim | Dustwallow Marsh 66.2 46.1 | Guard Byron
accept Mudrock Soup and Bugs | Dustwallow Marsh 66.3 45.5 | Morgan Stern
turnin The Black Shield #1253 | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
turnin Lieutenant Paval Reethe #1252 | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
accept The Black Shield #1319 | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
accept The Missing Diplomat #1265 | Dustwallow Marsh 68.0 48.7 | Commander Samaul
accept Lieutenant Paval Reethe #1259 | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
turnin Lieutenant Paval Reethe #1259 | Dustwallow Marsh 68.0 48.1 | Adjutant Tesoran
accept Daelin's Men | Dustwallow Marsh 68.0 48.1 | Adjutant Tesoran
turnin Daelin's Men | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
accept The Deserters #1286 | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
turnin The Missing Diplomat #1265 | Dustwallow Marsh 66.4 49.3 | Archmage Tervosh
accept The Missing Diplomat #1266 | Dustwallow Marsh 66.4 49.3 | Archmage Tervosh
turnin The Black Shield #1319 | Dustwallow Marsh 64.8 50.4 | Caz Twosprocket
accept The Black Shield #1320 | Dustwallow Marsh 64.8 50.4 | Caz Twosprocket
turnin The Orc Report | Dustwallow Marsh 67.1 53.2 | Theramore Lieutenant
accept Captain Vimes | Dustwallow Marsh 67.1 53.2 | Theramore Lieutenant
accept Cleansing of the Orb of Orahil | Dustwallow Marsh 46.1 57.1 | Tabetha
accept The Infernal Orb | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Cleansing of the Orb of Orahil | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Returning the Cleansed Orb | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin The Deserters #1286 | Dustwallow Marsh 36.1 54.3 | Balos Jacken
accept The Deserters #1287 | Dustwallow Marsh 36.1 54.3 | Balos Jacken
turnin The Missing Diplomat #1266 | Dustwallow Marsh 45.2 24.6 | Private Hendel
accept The Missing Diplomat #1324 | Dustwallow Marsh 45.2 24.6 | Private Hendel
do Hungry! | Dustwallow Marsh 57.1 15.0
do Mudrock Soup and Bugs | Dustwallow Marsh 62.4 15.7
turnin Jarl Needs Eyes | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
accept Jarl Needs a Blade | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
turnin Jarl Needs a Blade | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
turnin Mudrock Soup and Bugs | Dustwallow Marsh 66.3 45.5 | Morgan Stern
accept ... and Bugs | Dustwallow Marsh 66.3 45.5 | Morgan Stern
turnin The Missing Diplomat #1324 | Dustwallow Marsh 66.4 49.3 | Archmage Tervosh
accept The Missing Diplomat #1267 | Dustwallow Marsh 66.4 49.3 | Archmage Tervosh
turnin Hungry! | Dustwallow Marsh 35.2 38.3 | Mudcrush Durtfeet
do Items of Power | Duskwood 25.1 38.2
do Highperch Venom | Thousand Needles 10.9 39.2
do The Infernal Orb | Desolace 80.3 77.0
do ... and Bugs | Swamp of Sorrows 78.9 5.3
turnin The Infernal Orb | Dustwallow Marsh 46.1 57.1 | Tabetha
accept The Exorcism | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin The Exorcism | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Power in Uldaman | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Power in Uldaman | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Mana Surges | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Mana Surges | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Celestial Power | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin The Missing Diplomat #1267 | Dustwallow Marsh 66.3 49.0 | Lady Jaina Proudmoore
accept Shadowshard Fragments #7070 | Dustwallow Marsh 66.4 49.3 | Archmage Tervosh
turnin Stinky's Escape #1222 | Dustwallow Marsh 66.3 45.5 | Morgan Stern
turnin Highperch Venom | Dustwallow Marsh 66.5 45.2 | Fiora Longears
turnin ... and Bugs | Dustwallow Marsh 66.3 45.5 | Morgan Stern
do Shadowshard Fragments #7070 | Desolace 26.6 53.4
turnin Shadowshard Fragments #7070 | Dustwallow Marsh 66.4 49.3 | Archmage Tervosh
turnin The Deserters #1287 | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
turnin Suspicious Hoofprints #1284 | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
turnin They Call Him Smiling Jim | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
turnin The Black Shield #1320 | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
turnin Captain Vimes | Dustwallow Marsh 68.2 48.6 | Captain Garran Vimes
accept Triage #6624 | Dustwallow Marsh 67.8 49.0 | Doctor Gustaf VanHowzen
turnin Triage #6624 | Dustwallow Marsh 67.8 49.0 | Doctor Gustaf VanHowzen
accept Nat Pagle, Angler Extreme | Dustwallow Marsh 58.6 60.1 | Nat Pagle
turnin Nat Pagle, Angler Extreme | Dustwallow Marsh 58.6 60.1 | Nat Pagle
turnin Celestial Power | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Items of Power | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Mage's Wand | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Tiara of the Deep | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Tiara of the Deep | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Cortello's Riddle #626 | Dustwallow Marsh 31.1 66.1 | Musty Scroll
# Turned in outside Dustwallow Marsh: on your way out of the zone.
turnin Journey to Astranaar | Ashenvale 34.7 48.8 | Shindrell Swiftfire
turnin Hidden Secrets | Thousand Needles 78.3 75.7 | Magus Tirth
turnin Returning the Cleansed Orb | The Barrens 62.5 35.4 | Menara Voidrender
turnin Cortello's Riddle #626 | The Hinterlands 80.8 46.8 | Cortello's Treasure
]==] },
{ name = "Dustwallow Marsh 35-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Dustwallow Marsh (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Soothing Spices | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
accept The Lost Report | Dustwallow Marsh 55.4 25.9 | Loose Dirt
turnin Soothing Spices | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
accept Jarl Needs Eyes | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
accept Stinky's Escape #1270 | Dustwallow Marsh 46.9 17.5 | "Stinky" Ignatz
do Jarl Needs Eyes | Dustwallow Marsh 32.5 23.3
turnin The Lost Report | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
accept Theramore Spies | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
accept Report to Zor | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
accept Hungry! | Dustwallow Marsh 35.2 38.3 | Mudcrush Durtfeet
accept Suspicious Hoofprints #1268 | Dustwallow Marsh 29.7 47.6 | Suspicious Hoofprint
accept The Black Shield #1251 | Dustwallow Marsh 29.6 48.6 | Black Shield
accept Lieutenant Paval Reethe #1269 | Dustwallow Marsh 29.8 48.2 | Theramore Guard Badge
accept Hidden Secrets | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Items of Power | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Mage's Wand | Dustwallow Marsh 46.1 57.1 | Tabetha
do Theramore Spies | Dustwallow Marsh 40.9 25.5
turnin Jarl Needs Eyes | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
accept Jarl Needs a Blade | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
accept The Severed Head | Dustwallow Marsh 55.4 25.9 | Loose Dirt
turnin Jarl Needs a Blade | Dustwallow Marsh 55.4 26.3 | "Swamp Eye" Jarl
do Hungry! | Dustwallow Marsh 57.1 15.0
turnin The Black Shield #1251 | Dustwallow Marsh 36.4 31.9 | Krog
turnin Lieutenant Paval Reethe #1269 | Dustwallow Marsh 36.4 31.9 | Krog
accept The Black Shield #1321 | Dustwallow Marsh 36.4 31.9 | Krog
accept Questioning Reethe | Dustwallow Marsh 41.0 36.7 | Ogron
turnin Hungry! | Dustwallow Marsh 35.2 38.3 | Mudcrush Durtfeet
turnin The Black Shield #1321 | Dustwallow Marsh 36.5 30.8 | Do'gol
accept The Black Shield #1322 | Dustwallow Marsh 36.5 30.8 | Do'gol
do The Black Shield #1322 | Dustwallow Marsh 32.5 23.3
turnin Theramore Spies | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
turnin The Severed Head | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
turnin The Black Shield #1322 | Dustwallow Marsh 36.5 30.8 | Do'gol
accept The Theramore Docks | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
accept The Troll Witchdoctor | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
accept The Black Shield #1323 | Dustwallow Marsh 36.5 30.8 | Do'gol
turnin The Black Shield #1323 | Dustwallow Marsh 36.4 31.9 | Krog
accept The Black Shield #1276 | Dustwallow Marsh 36.4 31.9 | Krog
accept Cleansing of the Orb of Orahil | Dustwallow Marsh 46.1 57.1 | Tabetha
accept The Infernal Orb | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Cleansing of the Orb of Orahil | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Returning the Cleansed Orb | Dustwallow Marsh 46.1 57.1 | Tabetha
do The Theramore Docks | Dustwallow Marsh 71.5 51.2
do Items of Power | Duskwood 25.1 38.2
do The Infernal Orb | Desolace 80.3 77.0
turnin The Infernal Orb | Dustwallow Marsh 46.1 57.1 | Tabetha
accept The Exorcism | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin The Exorcism | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Power in Uldaman | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Power in Uldaman | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Mana Surges | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Mana Surges | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Celestial Power | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Identifying the Brood | Dustwallow Marsh 37.2 33.1 | Draz'Zilb
accept Army of the Black Dragon | Dustwallow Marsh 37.4 31.4 | Tharg
accept Overlord Mok'Morokk's Concern | Dustwallow Marsh 36.3 31.4 | Overlord Mok'Morokk
do Overlord Mok'Morokk's Concern | Dustwallow Marsh 38.7 65.6
do Identifying the Brood | Dustwallow Marsh 51.1 74.2
do Army of the Black Dragon | Dustwallow Marsh 45.0 82.1
turnin Identifying the Brood | Dustwallow Marsh 37.2 33.1 | Draz'Zilb
accept The Brood of Onyxia #1170 | Dustwallow Marsh 37.2 33.1 | Draz'Zilb
turnin The Brood of Onyxia #1170 | Dustwallow Marsh 36.3 31.4 | Overlord Mok'Morokk
accept The Brood of Onyxia #1171 | Dustwallow Marsh 36.3 31.4 | Overlord Mok'Morokk
turnin The Brood of Onyxia #1171 | Dustwallow Marsh 37.2 33.1 | Draz'Zilb
accept The Brood of Onyxia #1172 | Dustwallow Marsh 37.2 33.1 | Draz'Zilb
do The Brood of Onyxia #1172 | Dustwallow Marsh 56.0 81.9
turnin Army of the Black Dragon | Dustwallow Marsh 37.4 31.4 | Tharg
turnin Overlord Mok'Morokk's Concern | Dustwallow Marsh 36.3 31.4 | Overlord Mok'Morokk
turnin Suspicious Hoofprints #1268 | Dustwallow Marsh 36.4 31.9 | Krog
turnin Questioning Reethe | Dustwallow Marsh 36.4 31.9 | Krog
turnin The Brood of Onyxia #1172 | Dustwallow Marsh 37.2 33.1 | Draz'Zilb
turnin The Theramore Docks | Dustwallow Marsh 35.2 30.7 | Nazeer Bloodpike
accept Challenge Overlord Mok'Morokk | Dustwallow Marsh 36.3 31.4 | Overlord Mok'Morokk
turnin Challenge Overlord Mok'Morokk | Dustwallow Marsh 37.2 33.1 | Draz'Zilb
accept Nat Pagle, Angler Extreme | Dustwallow Marsh 58.6 60.1 | Nat Pagle
turnin Nat Pagle, Angler Extreme | Dustwallow Marsh 58.6 60.1 | Nat Pagle
turnin Celestial Power | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Items of Power | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Mage's Wand | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Tiara of the Deep | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Tiara of the Deep | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Cortello's Riddle #626 | Dustwallow Marsh 31.1 66.1 | Musty Scroll
accept The Test of Skulls, Chronalis | Dustwallow Marsh 56.7 87.7 | Emberstrife
accept The Test of Skulls, Scryer | Dustwallow Marsh 56.7 87.7 | Emberstrife
accept The Test of Skulls, Somnus | Dustwallow Marsh 56.7 87.7 | Emberstrife
do The Test of Skulls, Chronalis | Tanaris 64.2 48.5
do The Test of Skulls, Scryer | Winterspring 52.7 55.9
do The Test of Skulls, Somnus | Swamp of Sorrows 74.1 68.4
turnin The Test of Skulls, Chronalis | Dustwallow Marsh 56.7 87.7 | Emberstrife
turnin The Test of Skulls, Scryer | Dustwallow Marsh 56.7 87.7 | Emberstrife
turnin The Test of Skulls, Somnus | Dustwallow Marsh 56.7 87.7 | Emberstrife
accept The Test of Skulls, Axtroz | Dustwallow Marsh 56.7 87.7 | Emberstrife
do The Test of Skulls, Axtroz | Wetlands 81.8 48.2
turnin The Test of Skulls, Axtroz | Dustwallow Marsh 56.7 87.7 | Emberstrife
accept Ascension... | Dustwallow Marsh 56.7 87.7 | Emberstrife
# Turned in outside Dustwallow Marsh: on your way out of the zone.
turnin The Troll Witchdoctor | Stranglethorn Vale 32.3 27.7 | Kin'weelay
turnin Stinky's Escape #1270 | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin The Black Shield #1276 | Thunder Bluff 54.0 80.8 | Mosarn
turnin Hidden Secrets | Thousand Needles 78.3 75.7 | Magus Tirth
turnin Report to Zor | Orgrimmar 38.9 38.4 | Zor Lonetree
turnin Returning the Cleansed Orb | The Barrens 62.5 35.4 | Menara Voidrender
turnin Cortello's Riddle #626 | The Hinterlands 80.8 46.8 | Cortello's Treasure
turnin Ascension... | Feralas 46.4 18.2 | Rexxar
]==] },
{ name = "Tanaris 45-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Tanaris (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Wastewander Justice | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept Water Pouch Bounty #1707 | Tanaris 52.5 28.4 | Spigot Operator Luglunket
accept A Good Head On Your Shoulders | Tanaris 51.4 28.8 | Trenton Lighthammer
accept Clamlette Surprise | Tanaris 52.6 28.1 | Dirge Quikcleave
accept The Mithril Kid | Tanaris 51.4 28.8 | Trenton Lighthammer
accept The World At Your Feet | Tanaris 51.4 28.8 | Trenton Lighthammer
accept Troll Temper | Tanaris 51.4 28.8 | Trenton Lighthammer
accept Divino-matic Rod | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept The Pledge of Secrecy #3638 | Tanaris 52.5 27.3 | Nixx Sprocketspring
turnin The Pledge of Secrecy #3638 | Tanaris 52.5 27.3 | Nixx Sprocketspring
accept Safety First #1189 | Tanaris 51.0 27.2 | Shreev
accept Scarab Shells | Tanaris 51.6 26.8 | Tran'rek
accept WANTED: Caliph Scorpidsting | Tanaris 51.8 27.0 | Wanted Poster
accept Handle With Care | Tanaris 52.4 26.9 | Curgle Cranklehop
accept Show Your Work #3639 | Tanaris 52.5 27.3 | Nixx Sprocketspring
accept The Super Snapper FX | Tanaris 52.4 26.9 | Curgle Cranklehop
accept Gadgetzan Water Survey | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
turnin Gadgetzan Water Survey | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
accept Noxious Lair Investigation | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
turnin Scarab Shells | Tanaris 51.6 26.8 | Tran'rek
turnin Show Your Work #3639 | Tanaris 52.5 27.3 | Nixx Sprocketspring
accept Membership Card Renewal #3644 | Tanaris 52.5 27.3 | Nixx Sprocketspring
accept The Dunemaul Compound | Tanaris 52.8 27.4 | Andi Lynn
turnin Divino-matic Rod | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
turnin Membership Card Renewal #3644 | Tanaris 52.5 27.3 | Nixx Sprocketspring
do Water Pouch Bounty #1707 | Tanaris 60.8 32.9
do Wastewander Justice | Tanaris 63.8 29.2
accept Southsea Shakedown | Tanaris 67.1 23.9 | Security Chief Bilgewhizzle
accept Stoley's Shipment | Tanaris 67.1 24.0 | Stoley
accept Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept Pirate Hats Ahoy! | Tanaris 66.6 22.3 | Haughty Modiste
accept WANTED: Andre Firebeard | Tanaris 66.8 22.3 | Wanted Poster
turnin Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
turnin The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
accept The Ancient Egg | Tanaris 67.0 22.4 | Yeh'kinya
turnin A Good Head On Your Shoulders | Tanaris 51.4 28.8 | Trenton Lighthammer
turnin The Mithril Kid | Tanaris 51.4 28.8 | Trenton Lighthammer
turnin The World At Your Feet | Tanaris 51.4 28.8 | Trenton Lighthammer
turnin Troll Temper | Tanaris 51.4 28.8 | Trenton Lighthammer
turnin Water Pouch Bounty #1707 | Tanaris 52.5 28.4 | Spigot Operator Luglunket
turnin Wastewander Justice | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept More Wastewander Justice | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept Water Pouch Bounty #1878 | Tanaris 52.5 28.4 | Spigot Operator Luglunket
accept The Thirsty Goblin | Tanaris 51.8 28.7 | Marin Noggenfogger
accept Did You Lose This? | Tanaris 51.4 28.8 | Trenton Lighthammer
accept Thistleshrub Valley | Tanaris 51.6 26.8 | Tran'rek
turnin Did You Lose This? | Tanaris 51.4 28.8 | Trenton Lighthammer
do More Wastewander Justice | Tanaris 60.8 32.9
do Water Pouch Bounty #1878 | Tanaris 60.8 32.9
do WANTED: Caliph Scorpidsting | Tanaris 61.8 38.2
accept Gahz'ridian | Tanaris 52.7 45.9 | Marvon Rivetseeker
turnin More Wastewander Justice | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
turnin Water Pouch Bounty #1878 | Tanaris 52.5 28.4 | Spigot Operator Luglunket
turnin WANTED: Caliph Scorpidsting | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
do Noxious Lair Investigation | Tanaris 34.8 45.6
do Thistleshrub Valley | Tanaris 27.5 63.4
do The Thirsty Goblin | Tanaris 30.7 67.2
accept Tooga's Quest | Tanaris 31.8 74.2 | Tooga
accept Return to Ironforge | Tanaris 37.6 81.4 | Uldum Pedestal
do The Dunemaul Compound | Tanaris 41.5 71.9
do Gahz'ridian | Tanaris 47.8 66.2
accept Rescue OOX-17/TN! | Tanaris 60.2 64.7 | Homing Robot OOX-17/TN
turnin Gahz'ridian | Tanaris 52.7 45.9 | Marvon Rivetseeker
accept The Stone Circle | Tanaris 52.7 45.9 | Marvon Rivetseeker
turnin The Thirsty Goblin | Tanaris 51.8 28.7 | Marin Noggenfogger
accept In Good Taste | Tanaris 51.8 28.7 | Marin Noggenfogger
turnin Thistleshrub Valley | Tanaris 51.6 26.8 | Tran'rek
turnin The Dunemaul Compound | Tanaris 52.8 27.4 | Andi Lynn
turnin Noxious Lair Investigation | Tanaris 50.9 27.0 | Alchemist Pestlezugg
turnin In Good Taste | Tanaris 51.1 26.9 | Sprinkle
accept The Scrimshank Redemption | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
accept Sprinkle's Secret Ingredient | Tanaris 51.1 26.9 | Sprinkle
turnin Tooga's Quest | Tanaris 66.6 25.7 | Torta
accept A Grave Situation | Tanaris 53.9 23.3 | Gaeriyan
turnin A Grave Situation | Tanaris 53.8 29.1 | A Conspicuous Gravestone
accept Linken's Sword | Tanaris 53.8 29.1 | A Conspicuous Gravestone
do Southsea Shakedown | Tanaris 72.7 48.0
do Stoley's Shipment | Tanaris 72.2 46.8
do Pirate Hats Ahoy! | Tanaris 72.7 48.0
do WANTED: Andre Firebeard | Tanaris 73.4 47.1
do The Scrimshank Redemption | Tanaris 56.0 71.2
turnin The Scrimshank Redemption | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
accept Insect Part Analysis #110 | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
turnin Insect Part Analysis #110 | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept Insect Part Analysis #113 | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept Super Sticky | Tanaris 51.6 26.8 | Tran'rek
turnin Insect Part Analysis #113 | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
accept Rise of the Silithid #162 | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
turnin Pirate Hats Ahoy! | Tanaris 66.6 22.3 | Haughty Modiste
turnin Southsea Shakedown | Tanaris 67.1 23.9 | Security Chief Bilgewhizzle
turnin Stoley's Shipment | Tanaris 67.1 24.0 | Stoley
turnin WANTED: Andre Firebeard | Tanaris 67.1 23.9 | Security Chief Bilgewhizzle
accept Deliver to MacKinley | Tanaris 67.1 24.0 | Stoley
accept Yuka Screwspigot | Tanaris 67.0 24.0 | Yorba Screwspigot
do Clamlette Surprise | Western Plaguelands 29.9 54.7
do The Ancient Egg | The Hinterlands 57.6 86.8
do Sprinkle's Secret Ingredient | The Hinterlands 41.6 58.9
do The Stone Circle | The Barrens 62.5 38.5
do Super Sticky | Un'Goro Crater 48.1 22.4
turnin Clamlette Surprise | Tanaris 52.6 28.1 | Dirge Quikcleave
turnin Sprinkle's Secret Ingredient | Tanaris 51.1 26.9 | Sprinkle
turnin Super Sticky | Tanaris 51.6 26.8 | Tran'rek
accept Delivery for Marin | Tanaris 51.1 26.9 | Sprinkle
turnin Delivery for Marin | Tanaris 51.8 28.7 | Marin Noggenfogger
accept Noggenfogger Elixir | Tanaris 51.8 28.7 | Marin Noggenfogger
turnin Noggenfogger Elixir | Tanaris 51.8 28.7 | Marin Noggenfogger
turnin The Ancient Egg | Tanaris 67.0 22.4 | Yeh'kinya
accept The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
turnin The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
accept Bungle in the Jungle | Tanaris 50.9 27.0 | Alchemist Pestlezugg
turnin The Stone Circle | Tanaris 52.7 45.9 | Marvon Rivetseeker
accept Into the Depths | Tanaris 52.7 45.9 | Marvon Rivetseeker
accept Secret of the Circle | Tanaris 52.7 45.9 | Marvon Rivetseeker
turnin Into the Depths | Tanaris 52.7 45.9 ?
turnin Secret of the Circle | Tanaris 52.7 45.9 ?
do Bungle in the Jungle | Un'Goro Crater 51.5 75.4
turnin Bungle in the Jungle | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept Pawn Captures Queen | Tanaris 50.9 27.0 | Alchemist Pestlezugg
turnin Pawn Captures Queen | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept Calm Before the Storm #4508 | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept The Lost Tablets of Mosh'aru | Tanaris 66.9 24.0 | Prospector Ironboot
do The Lost Tablets of Mosh'aru | Eastern Plaguelands 63.4 7.8
turnin The Lost Tablets of Mosh'aru | Tanaris 66.9 24.0 | Prospector Ironboot
accept The Final Tablets | Tanaris 66.9 24.0 | Prospector Ironboot
turnin The Final Tablets | Tanaris 66.9 24.0 | Prospector Ironboot
accept Confront Yeh'kinya | Tanaris 66.9 24.0 | Prospector Ironboot
turnin Confront Yeh'kinya | Tanaris 67.0 22.4 | Yeh'kinya
accept The Hand of Rastakhan | Tanaris 66.9 24.0 | Prospector Ironboot
accept Fire Plume Forged #5801 | Tanaris 51.5 28.8 | Krinkle Goodsteel
accept A Blue Light Bargain | Tanaris 51.4 28.7 | Derotain Mudsipper
turnin A Blue Light Bargain | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Imperial Plate Belt | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Imperial Plate Boots | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Imperial Plate Bracer | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Imperial Plate Chest | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Imperial Plate Helm | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Imperial Plate Leggings | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Imperial Plate Shoulders | Tanaris 51.4 28.7 | Derotain Mudsipper
turnin Imperial Plate Belt | Tanaris 51.4 28.7 | Derotain Mudsipper
turnin Imperial Plate Boots | Tanaris 51.4 28.7 | Derotain Mudsipper
turnin Imperial Plate Bracer | Tanaris 51.4 28.7 | Derotain Mudsipper
turnin Imperial Plate Chest | Tanaris 51.4 28.7 | Derotain Mudsipper
turnin Imperial Plate Helm | Tanaris 51.4 28.7 | Derotain Mudsipper
turnin Imperial Plate Leggings | Tanaris 51.4 28.7 | Derotain Mudsipper
turnin Imperial Plate Shoulders | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Dreamseer the Elder | Tanaris 51.6 27.0 | Elder Dreamseer
accept The Super Egg-O-Matic #2741 | Tanaris 52.4 27.0 | Egg-O-Matic
accept War at Sea | Tanaris 50.4 26.2 | Rumsen Fizzlebrack
turnin Dreamseer the Elder | Tanaris 51.6 27.0 | Elder Dreamseer
accept Ragetotem the Elder | Tanaris 36.0 80.1 | Elder Ragetotem
turnin Ragetotem the Elder | Tanaris 36.0 80.1 | Elder Ragetotem
do The Super Egg-O-Matic #2741 | Feralas 58.6 75.5
do War at Sea | Stranglethorn Vale 29.8 19.1
turnin The Super Egg-O-Matic #2741 | Tanaris 52.4 27.0 | Egg-O-Matic
accept A Bad Egg | Tanaris 52.4 26.9 | Curgle Cranklehop
accept The Super Egg-O-Matic #8893 | Tanaris 52.4 27.0 | Egg-O-Matic
accept A Fine Egg | Tanaris 52.4 26.9 | Curgle Cranklehop
accept An Extraordinary Egg | Tanaris 52.4 26.9 | Curgle Cranklehop
accept An Ordinary Egg | Tanaris 52.4 26.9 | Curgle Cranklehop
turnin A Bad Egg | Tanaris 52.4 26.9 | Curgle Cranklehop
turnin A Fine Egg | Tanaris 52.4 26.9 | Curgle Cranklehop
turnin An Extraordinary Egg | Tanaris 52.4 26.9 | Curgle Cranklehop
turnin An Ordinary Egg | Tanaris 52.4 26.9 | Curgle Cranklehop
turnin War at Sea | Tanaris 50.4 26.2 | Rumsen Fizzlebrack
do The Super Egg-O-Matic #8893 | Feralas 58.6 75.5
turnin The Super Egg-O-Matic #8893 | Tanaris 52.4 27.0 | Egg-O-Matic
accept The Ectoplasmic Distiller | Tanaris 52.5 27.2 | Mux Manascrambler
do The Ectoplasmic Distiller | Burning Steppes 50.3 35.2
turnin The Ectoplasmic Distiller | Tanaris 52.5 27.2 | Mux Manascrambler
accept Hunting for Ectoplasm | Tanaris 52.5 27.2 | Mux Manascrambler
do Hunting for Ectoplasm | Silithus 60.9 58.4
turnin Hunting for Ectoplasm | Tanaris 52.5 27.2 | Mux Manascrambler
accept A Portable Power Source | Tanaris 52.5 27.2 | Mux Manascrambler
do A Portable Power Source | Burning Steppes 35.4 57.8
turnin A Portable Power Source | Tanaris 52.5 27.2 | Mux Manascrambler
accept A Shifty Merchant | Tanaris 52.5 27.2 | Mux Manascrambler
turnin A Shifty Merchant | Tanaris 52.5 27.2 | Mux Manascrambler
accept Return to Deliana | Tanaris 52.5 27.2 | Mux Manascrambler
accept Dirge's Kickin' Chimaerok Chops | Tanaris 52.6 28.1 | Dirge Quikcleave
accept Return to Narain | Tanaris 52.6 28.1 | Dirge Quikcleave
accept The Isle of Dread! | Tanaris 52.6 28.1 | Dirge Quikcleave
turnin Return to Narain | Tanaris 65.2 18.6 | Narain Soothfancy
accept Decoy! | Tanaris 65.2 18.6 | Narain Soothfancy
accept Draconic for Dummies | Tanaris 65.2 18.6 | Narain Soothfancy
accept Never Ask Me About My Business | Tanaris 65.2 18.6 | Narain Soothfancy
accept Stewvul, Ex-B.F.F. | Tanaris 65.2 18.6 | Narain Soothfancy
accept The Good News and The Bad News | Tanaris 65.2 18.6 | Narain Soothfancy
accept The Only Prescription | Tanaris 65.2 18.6 | Narain Soothfancy
accept The Wrath of Neptulon | Tanaris 65.2 18.6 | Narain Soothfancy
accept Translating the Ledger | Tanaris 65.2 18.6 | Narain Soothfancy
turnin Decoy! | Tanaris 65.2 18.6 | Narain Soothfancy
turnin Draconic for Dummies | Tanaris 65.2 18.6 ?
turnin The Only Prescription | Tanaris 65.2 18.6 | Narain Soothfancy
turnin Translating the Ledger | Tanaris 65.2 18.6 | Narain Soothfancy
turnin Never Ask Me About My Business | Tanaris 52.6 28.1 | Dirge Quikcleave
turnin The Wrath of Neptulon | Tanaris 65.3 50.0 | Anachronos
accept Atiesh, Greatstaff of the Guardian #9269 | Tanaris 65.3 50.0 | Anachronos
accept Atiesh, the Befouled Greatstaff | Tanaris 65.3 50.0 | Anachronos
accept Long Forgotten Memories | Tanaris 65.3 50.0 | Anachronos
accept The Changing of Paths - Conqueror No More | Tanaris 65.3 50.0 | Anachronos
accept The Changing of Paths - Invoker No More | Tanaris 65.3 50.0 | Anachronos
accept The Changing of Paths - Protector No More | Tanaris 65.3 50.0 | Anachronos
accept The Charge of the Dragonflights | Tanaris 65.3 50.0 | Anachronos
accept The Grand Invoker | Tanaris 65.3 50.0 | Anachronos
accept The Might of Kalimdor | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Conqueror #8752 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Invoker #8760 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Protector #8747 | Tanaris 65.3 50.0 | Anachronos
accept The Protector of Kalimdor | Tanaris 65.3 50.0 | Anachronos
accept The Qiraji Conqueror | Tanaris 65.3 50.0 | Anachronos
turnin Atiesh, Greatstaff of the Guardian #9269 | Tanaris 65.3 50.0 | Anachronos
turnin Atiesh, the Befouled Greatstaff | Tanaris 65.3 50.0 | Anachronos
turnin The Changing of Paths - Conqueror No More | Tanaris 65.3 50.0 | Anachronos
turnin The Changing of Paths - Invoker No More | Tanaris 65.3 50.0 | Anachronos
turnin The Changing of Paths - Protector No More | Tanaris 65.3 50.0 | Anachronos
turnin The Charge of the Dragonflights | Tanaris 65.3 50.0 | Anachronos
turnin The Grand Invoker | Tanaris 65.3 50.0 | Anachronos
turnin The Might of Kalimdor | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Conqueror #8752 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Invoker #8760 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Protector #8747 | Tanaris 65.3 50.0 | Anachronos
turnin The Protector of Kalimdor | Tanaris 65.3 50.0 | Anachronos
turnin The Qiraji Conqueror | Tanaris 65.3 50.0 | Anachronos
accept Atiesh, Greatstaff of the Guardian #9270 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Conqueror #8753 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Invoker #8758 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Protector #8748 | Tanaris 65.3 50.0 | Anachronos
turnin Atiesh, Greatstaff of the Guardian #9270 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Conqueror #8753 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Invoker #8758 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Protector #8748 | Tanaris 65.3 50.0 | Anachronos
accept Atiesh, Greatstaff of the Guardian #9271 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Conqueror #8754 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Invoker #8757 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Protector #8749 | Tanaris 65.3 50.0 | Anachronos
turnin Atiesh, Greatstaff of the Guardian #9271 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Conqueror #8754 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Invoker #8757 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Protector #8749 | Tanaris 65.3 50.0 | Anachronos
accept Atiesh, Greatstaff of the Guardian #9257 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Conqueror #8755 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Invoker #8759 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Protector #8750 | Tanaris 65.3 50.0 | Anachronos
turnin Atiesh, Greatstaff of the Guardian #9257 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Conqueror #8755 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Invoker #8759 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Protector #8750 | Tanaris 65.3 50.0 | Anachronos
accept Love Song for Narain | Tanaris 59.4 96.0 | Meridith the Mermaiden
turnin Love Song for Narain | Tanaris 65.2 18.6 | Narain Soothfancy
do Dirge's Kickin' Chimaerok Chops | Silithus 60.9 58.4
do The Isle of Dread! | Feralas 28.2 74.5
do The Good News and The Bad News | Azshara 56.7 79.8
turnin Dirge's Kickin' Chimaerok Chops | Tanaris 52.6 28.1 | Dirge Quikcleave
turnin The Isle of Dread! | Tanaris 52.6 28.1 | Dirge Quikcleave
turnin The Good News and The Bad News | Tanaris 65.2 18.6 | Narain Soothfancy
# Turned in outside Tanaris: on your way out of the zone.
turnin Safety First #1189 | Thousand Needles 80.3 76.1 | Razzeric
turnin Deliver to MacKinley | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
turnin Handle With Care | Teldrassil 55.5 92.0 | Erelas Ambersky
turnin The Super Snapper FX | Teldrassil 55.4 92.2 | Daryn Lightwind
turnin Rescue OOX-17/TN! | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin Rise of the Silithid #162 | Darnassus 41.8 85.6 | Gracina Spiritmight
turnin Return to Ironforge | Ironforge 77.5 11.8 | Historian Karnik
turnin Linken's Sword | Un'Goro Crater 44.7 8.1 | Linken
turnin Yuka Screwspigot | Burning Steppes 66.1 22.0 | Yuka Screwspigot
turnin Calm Before the Storm #4508 | Darnassus 41.8 85.6 | Gracina Spiritmight
turnin Fire Plume Forged #5801 | Western Plaguelands 42.7 83.8 | Alchemist Arbington
turnin The Hand of Rastakhan | Stranglethorn Vale 15.0 15.1 | Molthor
turnin Return to Deliana | Ironforge 43.5 52.6 | Deliana
turnin Stewvul, Ex-B.F.F. | Silverpine Forest 46.2 86.7 | Inconspicuous Crate
turnin Long Forgotten Memories | Silithus 28.7 89.1 | Crystalline Tear
]==] },
{ name = "Tanaris 45-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Tanaris (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Wastewander Justice | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept Water Pouch Bounty #1707 | Tanaris 52.5 28.4 | Spigot Operator Luglunket
accept A Good Head On Your Shoulders | Tanaris 51.4 28.8 | Trenton Lighthammer
accept Clamlette Surprise | Tanaris 52.6 28.1 | Dirge Quikcleave
accept The Mithril Kid | Tanaris 51.4 28.8 | Trenton Lighthammer
accept The World At Your Feet | Tanaris 51.4 28.8 | Trenton Lighthammer
accept Troll Temper | Tanaris 51.4 28.8 | Trenton Lighthammer
accept Return to Apothecary Zinge | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept Slake That Thirst | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept Divino-matic Rod | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept The Pledge of Secrecy #3638 | Tanaris 52.5 27.3 | Nixx Sprocketspring
turnin The Pledge of Secrecy #3638 | Tanaris 52.5 27.3 | Nixx Sprocketspring
accept Safety First #1189 | Tanaris 51.0 27.2 | Shreev
accept Scarab Shells | Tanaris 51.6 26.8 | Tran'rek
accept WANTED: Caliph Scorpidsting | Tanaris 51.8 27.0 | Wanted Poster
accept Show Your Work #3639 | Tanaris 52.5 27.3 | Nixx Sprocketspring
accept Gadgetzan Water Survey | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
turnin Gadgetzan Water Survey | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
accept Noxious Lair Investigation | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
turnin Scarab Shells | Tanaris 51.6 26.8 | Tran'rek
turnin Show Your Work #3639 | Tanaris 52.5 27.3 | Nixx Sprocketspring
accept Membership Card Renewal #3644 | Tanaris 52.5 27.3 | Nixx Sprocketspring
accept The Dunemaul Compound | Tanaris 52.8 27.4 | Andi Lynn
turnin Divino-matic Rod | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
turnin Membership Card Renewal #3644 | Tanaris 52.5 27.3 | Nixx Sprocketspring
do Water Pouch Bounty #1707 | Tanaris 60.8 32.9
do Slake That Thirst | Tanaris 60.8 32.9
do Wastewander Justice | Tanaris 63.8 29.2
accept Southsea Shakedown | Tanaris 67.1 23.9 | Security Chief Bilgewhizzle
accept Stoley's Shipment | Tanaris 67.1 24.0 | Stoley
accept Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept Pirate Hats Ahoy! | Tanaris 66.6 22.3 | Haughty Modiste
accept WANTED: Andre Firebeard | Tanaris 66.8 22.3 | Wanted Poster
turnin Screecher Spirits | Tanaris 67.0 22.4 | Yeh'kinya
accept The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
turnin The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
accept The Ancient Egg | Tanaris 67.0 22.4 | Yeh'kinya
turnin A Good Head On Your Shoulders | Tanaris 51.4 28.8 | Trenton Lighthammer
turnin The Mithril Kid | Tanaris 51.4 28.8 | Trenton Lighthammer
turnin The World At Your Feet | Tanaris 51.4 28.8 | Trenton Lighthammer
turnin Troll Temper | Tanaris 51.4 28.8 | Trenton Lighthammer
turnin Water Pouch Bounty #1707 | Tanaris 52.5 28.4 | Spigot Operator Luglunket
turnin Slake That Thirst | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
turnin Wastewander Justice | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept More Wastewander Justice | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept Water Pouch Bounty #1878 | Tanaris 52.5 28.4 | Spigot Operator Luglunket
accept Another Power Source? | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept The Thirsty Goblin | Tanaris 51.8 28.7 | Marin Noggenfogger
accept Did You Lose This? | Tanaris 51.4 28.8 | Trenton Lighthammer
accept Thistleshrub Valley | Tanaris 51.6 26.8 | Tran'rek
turnin Did You Lose This? | Tanaris 51.4 28.8 | Trenton Lighthammer
do More Wastewander Justice | Tanaris 60.8 32.9
do Water Pouch Bounty #1878 | Tanaris 60.8 32.9
do Another Power Source? | Tanaris 60.8 32.9
do WANTED: Caliph Scorpidsting | Tanaris 61.8 38.2
accept Gahz'ridian | Tanaris 52.7 45.9 | Marvon Rivetseeker
accept The Stone Circle | Tanaris 52.7 45.9 | Marvon Rivetseeker
turnin More Wastewander Justice | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
turnin Water Pouch Bounty #1878 | Tanaris 52.5 28.4 | Spigot Operator Luglunket
turnin Another Power Source? | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
turnin WANTED: Caliph Scorpidsting | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
do Noxious Lair Investigation | Tanaris 34.8 45.6
do Thistleshrub Valley | Tanaris 27.5 63.4
do The Thirsty Goblin | Tanaris 30.7 67.2
accept Tooga's Quest | Tanaris 31.8 74.2 | Tooga
accept Return to Thunder Bluff #2967 | Tanaris 37.6 81.4 | Uldum Pedestal
do The Dunemaul Compound | Tanaris 41.5 71.9
do Gahz'ridian | Tanaris 47.8 66.2
accept Rescue OOX-17/TN! | Tanaris 60.2 64.7 | Homing Robot OOX-17/TN
turnin Gahz'ridian | Tanaris 52.7 45.9 | Marvon Rivetseeker
do Southsea Shakedown | Tanaris 72.7 48.0
do Stoley's Shipment | Tanaris 72.2 46.8
do Pirate Hats Ahoy! | Tanaris 72.7 48.0
do WANTED: Andre Firebeard | Tanaris 73.4 47.1
turnin Tooga's Quest | Tanaris 66.6 25.7 | Torta
turnin Southsea Shakedown | Tanaris 67.1 23.9 | Security Chief Bilgewhizzle
turnin Stoley's Shipment | Tanaris 67.1 24.0 | Stoley
turnin WANTED: Andre Firebeard | Tanaris 67.1 23.9 | Security Chief Bilgewhizzle
accept Deliver to MacKinley | Tanaris 67.1 24.0 | Stoley
turnin Pirate Hats Ahoy! | Tanaris 66.6 22.3 | Haughty Modiste
accept A Grave Situation | Tanaris 53.9 23.3 | Gaeriyan
turnin Noxious Lair Investigation | Tanaris 50.9 27.0 | Alchemist Pestlezugg
turnin Thistleshrub Valley | Tanaris 51.6 26.8 | Tran'rek
turnin The Dunemaul Compound | Tanaris 52.8 27.4 | Andi Lynn
accept Super Sticky | Tanaris 51.6 26.8 | Tran'rek
accept The Scrimshank Redemption | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
turnin The Thirsty Goblin | Tanaris 51.8 28.7 | Marin Noggenfogger
accept In Good Taste | Tanaris 51.8 28.7 | Marin Noggenfogger
turnin In Good Taste | Tanaris 51.1 26.9 | Sprinkle
accept Sprinkle's Secret Ingredient | Tanaris 51.1 26.9 | Sprinkle
turnin A Grave Situation | Tanaris 53.8 29.1 | A Conspicuous Gravestone
accept Linken's Sword | Tanaris 53.8 29.1 | A Conspicuous Gravestone
accept Yuka Screwspigot | Tanaris 67.0 24.0 | Yorba Screwspigot
do The Scrimshank Redemption | Tanaris 56.0 71.2
turnin The Scrimshank Redemption | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
accept Insect Part Analysis #110 | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
turnin Insect Part Analysis #110 | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept Insect Part Analysis #113 | Tanaris 50.9 27.0 | Alchemist Pestlezugg
turnin Insect Part Analysis #113 | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
accept Rise of the Silithid #32 | Tanaris 50.2 27.5 | Senior Surveyor Fizzledowser
do Clamlette Surprise | Western Plaguelands 29.9 54.7
do The Ancient Egg | The Hinterlands 57.6 86.8
do Sprinkle's Secret Ingredient | The Hinterlands 41.6 58.9
do The Stone Circle | The Barrens 62.5 38.5
do Super Sticky | Un'Goro Crater 48.1 22.4
turnin Clamlette Surprise | Tanaris 52.6 28.1 | Dirge Quikcleave
turnin Sprinkle's Secret Ingredient | Tanaris 51.1 26.9 | Sprinkle
turnin Super Sticky | Tanaris 51.6 26.8 | Tran'rek
accept Delivery for Marin | Tanaris 51.1 26.9 | Sprinkle
turnin Delivery for Marin | Tanaris 51.8 28.7 | Marin Noggenfogger
accept Noggenfogger Elixir | Tanaris 51.8 28.7 | Marin Noggenfogger
turnin Noggenfogger Elixir | Tanaris 51.8 28.7 | Marin Noggenfogger
accept Bungle in the Jungle | Tanaris 50.9 27.0 | Alchemist Pestlezugg
turnin The Ancient Egg | Tanaris 67.0 22.4 | Yeh'kinya
accept The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
turnin The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
turnin The Stone Circle | Tanaris 52.7 45.9 | Marvon Rivetseeker
accept Into the Depths | Tanaris 52.7 45.9 | Marvon Rivetseeker
accept Secret of the Circle | Tanaris 52.7 45.9 | Marvon Rivetseeker
turnin Into the Depths | Tanaris 52.7 45.9 ?
turnin Secret of the Circle | Tanaris 52.7 45.9 ?
do Bungle in the Jungle | Un'Goro Crater 51.5 75.4
turnin Bungle in the Jungle | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept Pawn Captures Queen | Tanaris 50.9 27.0 | Alchemist Pestlezugg
turnin Pawn Captures Queen | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept Calm Before the Storm #4509 | Tanaris 50.9 27.0 | Alchemist Pestlezugg
accept The Lost Tablets of Mosh'aru | Tanaris 66.9 24.0 | Prospector Ironboot
do The Lost Tablets of Mosh'aru | Eastern Plaguelands 63.4 7.8
turnin The Lost Tablets of Mosh'aru | Tanaris 66.9 24.0 | Prospector Ironboot
accept The Final Tablets | Tanaris 66.9 24.0 | Prospector Ironboot
turnin The Final Tablets | Tanaris 66.9 24.0 | Prospector Ironboot
accept Confront Yeh'kinya | Tanaris 66.9 24.0 | Prospector Ironboot
turnin Confront Yeh'kinya | Tanaris 67.0 22.4 | Yeh'kinya
accept The Hand of Rastakhan | Tanaris 66.9 24.0 | Prospector Ironboot
accept Fire Plume Forged #5802 | Tanaris 51.5 28.8 | Krinkle Goodsteel
accept A Blue Light Bargain | Tanaris 51.4 28.7 | Derotain Mudsipper
turnin A Blue Light Bargain | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Imperial Plate Belt | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Imperial Plate Boots | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Imperial Plate Bracer | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Imperial Plate Chest | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Imperial Plate Helm | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Imperial Plate Leggings | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Imperial Plate Shoulders | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Dreamseer the Elder | Tanaris 51.6 27.0 | Elder Dreamseer
accept The Super Egg-O-Matic #2741 | Tanaris 52.4 27.0 | Egg-O-Matic
accept War at Sea | Tanaris 50.4 26.2 | Rumsen Fizzlebrack
turnin Dreamseer the Elder | Tanaris 51.6 27.0 | Elder Dreamseer
turnin Imperial Plate Belt | Tanaris 51.4 28.7 | Derotain Mudsipper
turnin Imperial Plate Boots | Tanaris 51.4 28.7 | Derotain Mudsipper
turnin Imperial Plate Bracer | Tanaris 51.4 28.7 | Derotain Mudsipper
turnin Imperial Plate Chest | Tanaris 51.4 28.7 | Derotain Mudsipper
turnin Imperial Plate Helm | Tanaris 51.4 28.7 | Derotain Mudsipper
turnin Imperial Plate Leggings | Tanaris 51.4 28.7 | Derotain Mudsipper
turnin Imperial Plate Shoulders | Tanaris 51.4 28.7 | Derotain Mudsipper
accept Ragetotem the Elder | Tanaris 36.0 80.1 | Elder Ragetotem
turnin Ragetotem the Elder | Tanaris 36.0 80.1 | Elder Ragetotem
do The Super Egg-O-Matic #2741 | Feralas 58.6 75.5
do War at Sea | Stranglethorn Vale 29.8 19.1
turnin The Super Egg-O-Matic #2741 | Tanaris 52.4 27.0 | Egg-O-Matic
accept A Bad Egg | Tanaris 52.4 26.9 | Curgle Cranklehop
accept The Super Egg-O-Matic #8893 | Tanaris 52.4 27.0 | Egg-O-Matic
accept A Fine Egg | Tanaris 52.4 26.9 | Curgle Cranklehop
accept An Extraordinary Egg | Tanaris 52.4 26.9 | Curgle Cranklehop
accept An Ordinary Egg | Tanaris 52.4 26.9 | Curgle Cranklehop
turnin A Bad Egg | Tanaris 52.4 26.9 | Curgle Cranklehop
turnin A Fine Egg | Tanaris 52.4 26.9 | Curgle Cranklehop
turnin An Extraordinary Egg | Tanaris 52.4 26.9 | Curgle Cranklehop
turnin An Ordinary Egg | Tanaris 52.4 26.9 | Curgle Cranklehop
turnin War at Sea | Tanaris 50.4 26.2 | Rumsen Fizzlebrack
accept The Ectoplasmic Distiller | Tanaris 52.5 27.2 | Mux Manascrambler
do The Super Egg-O-Matic #8893 | Feralas 58.6 75.5
do The Ectoplasmic Distiller | Burning Steppes 50.3 35.2
turnin The Super Egg-O-Matic #8893 | Tanaris 52.4 27.0 | Egg-O-Matic
turnin The Ectoplasmic Distiller | Tanaris 52.5 27.2 | Mux Manascrambler
accept Hunting for Ectoplasm | Tanaris 52.5 27.2 | Mux Manascrambler
do Hunting for Ectoplasm | Silithus 60.9 58.4
turnin Hunting for Ectoplasm | Tanaris 52.5 27.2 | Mux Manascrambler
accept A Portable Power Source | Tanaris 52.5 27.2 | Mux Manascrambler
do A Portable Power Source | Burning Steppes 35.4 57.8
turnin A Portable Power Source | Tanaris 52.5 27.2 | Mux Manascrambler
accept A Shifty Merchant | Tanaris 52.5 27.2 | Mux Manascrambler
turnin A Shifty Merchant | Tanaris 52.5 27.2 | Mux Manascrambler
accept Return to Mokvar | Tanaris 52.5 27.2 | Mux Manascrambler
accept Dirge's Kickin' Chimaerok Chops | Tanaris 52.6 28.1 | Dirge Quikcleave
accept Return to Narain | Tanaris 52.6 28.1 | Dirge Quikcleave
accept The Isle of Dread! | Tanaris 52.6 28.1 | Dirge Quikcleave
turnin Return to Narain | Tanaris 65.2 18.6 | Narain Soothfancy
accept Decoy! | Tanaris 65.2 18.6 | Narain Soothfancy
accept Draconic for Dummies | Tanaris 65.2 18.6 | Narain Soothfancy
accept Never Ask Me About My Business | Tanaris 65.2 18.6 | Narain Soothfancy
accept Stewvul, Ex-B.F.F. | Tanaris 65.2 18.6 | Narain Soothfancy
accept The Good News and The Bad News | Tanaris 65.2 18.6 | Narain Soothfancy
accept The Only Prescription | Tanaris 65.2 18.6 | Narain Soothfancy
accept The Wrath of Neptulon | Tanaris 65.2 18.6 | Narain Soothfancy
accept Translating the Ledger | Tanaris 65.2 18.6 | Narain Soothfancy
turnin Decoy! | Tanaris 65.2 18.6 | Narain Soothfancy
turnin Draconic for Dummies | Tanaris 65.2 18.6 ?
turnin The Only Prescription | Tanaris 65.2 18.6 | Narain Soothfancy
turnin Translating the Ledger | Tanaris 65.2 18.6 | Narain Soothfancy
turnin Never Ask Me About My Business | Tanaris 52.6 28.1 | Dirge Quikcleave
turnin The Wrath of Neptulon | Tanaris 65.3 50.0 | Anachronos
accept Atiesh, Greatstaff of the Guardian #9269 | Tanaris 65.3 50.0 | Anachronos
accept Atiesh, the Befouled Greatstaff | Tanaris 65.3 50.0 | Anachronos
accept Long Forgotten Memories | Tanaris 65.3 50.0 | Anachronos
accept The Changing of Paths - Conqueror No More | Tanaris 65.3 50.0 | Anachronos
accept The Changing of Paths - Invoker No More | Tanaris 65.3 50.0 | Anachronos
accept The Changing of Paths - Protector No More | Tanaris 65.3 50.0 | Anachronos
accept The Charge of the Dragonflights | Tanaris 65.3 50.0 | Anachronos
accept The Grand Invoker | Tanaris 65.3 50.0 | Anachronos
accept The Might of Kalimdor | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Conqueror #8752 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Invoker #8760 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Protector #8747 | Tanaris 65.3 50.0 | Anachronos
accept The Protector of Kalimdor | Tanaris 65.3 50.0 | Anachronos
accept The Qiraji Conqueror | Tanaris 65.3 50.0 | Anachronos
turnin Atiesh, Greatstaff of the Guardian #9269 | Tanaris 65.3 50.0 | Anachronos
turnin Atiesh, the Befouled Greatstaff | Tanaris 65.3 50.0 | Anachronos
turnin The Changing of Paths - Conqueror No More | Tanaris 65.3 50.0 | Anachronos
turnin The Changing of Paths - Invoker No More | Tanaris 65.3 50.0 | Anachronos
turnin The Changing of Paths - Protector No More | Tanaris 65.3 50.0 | Anachronos
turnin The Charge of the Dragonflights | Tanaris 65.3 50.0 | Anachronos
turnin The Grand Invoker | Tanaris 65.3 50.0 | Anachronos
turnin The Might of Kalimdor | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Conqueror #8752 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Invoker #8760 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Protector #8747 | Tanaris 65.3 50.0 | Anachronos
turnin The Protector of Kalimdor | Tanaris 65.3 50.0 | Anachronos
turnin The Qiraji Conqueror | Tanaris 65.3 50.0 | Anachronos
accept Atiesh, Greatstaff of the Guardian #9270 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Conqueror #8753 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Invoker #8758 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Protector #8748 | Tanaris 65.3 50.0 | Anachronos
turnin Atiesh, Greatstaff of the Guardian #9270 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Conqueror #8753 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Invoker #8758 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Protector #8748 | Tanaris 65.3 50.0 | Anachronos
accept Atiesh, Greatstaff of the Guardian #9271 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Conqueror #8754 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Invoker #8757 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Protector #8749 | Tanaris 65.3 50.0 | Anachronos
turnin Atiesh, Greatstaff of the Guardian #9271 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Conqueror #8754 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Invoker #8757 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Protector #8749 | Tanaris 65.3 50.0 | Anachronos
accept Atiesh, Greatstaff of the Guardian #9257 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Conqueror #8755 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Invoker #8759 | Tanaris 65.3 50.0 | Anachronos
accept The Path of the Protector #8750 | Tanaris 65.3 50.0 | Anachronos
turnin Atiesh, Greatstaff of the Guardian #9257 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Conqueror #8755 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Invoker #8759 | Tanaris 65.3 50.0 | Anachronos
turnin The Path of the Protector #8750 | Tanaris 65.3 50.0 | Anachronos
accept Love Song for Narain | Tanaris 59.4 96.0 | Meridith the Mermaiden
turnin Love Song for Narain | Tanaris 65.2 18.6 | Narain Soothfancy
do Dirge's Kickin' Chimaerok Chops | Silithus 60.9 58.4
do The Isle of Dread! | Feralas 28.2 74.5
do The Good News and The Bad News | Azshara 56.7 79.8
turnin Dirge's Kickin' Chimaerok Chops | Tanaris 52.6 28.1 | Dirge Quikcleave
turnin The Isle of Dread! | Tanaris 52.6 28.1 | Dirge Quikcleave
turnin The Good News and The Bad News | Tanaris 65.2 18.6 | Narain Soothfancy
# Turned in outside Tanaris: on your way out of the zone.
turnin Safety First #1189 | Thousand Needles 80.3 76.1 | Razzeric
turnin Deliver to MacKinley | Stranglethorn Vale 27.8 77.1 | "Sea Wolf" MacKinley
turnin Return to Apothecary Zinge | Undercity 50.1 68.0 | Apothecary Zinge
turnin Rescue OOX-17/TN! | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin Rise of the Silithid #32 | Orgrimmar 56.3 46.7 | Zilzibin Drumlore
turnin Return to Thunder Bluff #2967 | Thunder Bluff 75.6 31.6 | Nara Wildmane
turnin Linken's Sword | Un'Goro Crater 44.7 8.1 | Linken
turnin Yuka Screwspigot | Burning Steppes 66.1 22.0 | Yuka Screwspigot
turnin Calm Before the Storm #4509 | Orgrimmar 56.3 46.7 | Zilzibin Drumlore
turnin Fire Plume Forged #5802 | Tirisfal Glades 83.3 69.2 | Apothecary Dithers
turnin The Hand of Rastakhan | Stranglethorn Vale 15.0 15.1 | Molthor
turnin Return to Mokvar | Orgrimmar 35.0 38.3 | Mokvar
turnin Stewvul, Ex-B.F.F. | Silverpine Forest 46.2 86.7 | Inconspicuous Crate
turnin Long Forgotten Memories | Silithus 28.7 89.1 | Crystalline Tear
]==] },
{ name = "Azshara 47-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Azshara (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Encoded Fragments | Azshara 29.2 40.2 | Archmage Xylem
accept Magic Dust | Azshara 29.2 40.2 | Archmage Xylem
accept Return Trip | Azshara 26.5 46.3 | Nyrill
accept Meeting with the Master | Azshara 28.1 50.1 | Sanath Lim-yo
turnin Meeting with the Master | Azshara 28.1 50.1 | Sanath Lim-yo
turnin Return Trip | Azshara 26.5 46.3 | Nyrill
accept Courser Antlers | Azshara 42.4 42.6 | Ogtinc
accept Of Coursers We Know | Azshara 42.4 42.6 | Ogtinc
do Magic Dust | Azshara 58.8 28.5
accept Kim'jael Indeed! | Azshara 53.4 21.8 | Kim'jael
do Encoded Fragments | Azshara 57.1 19.3
do Courser Antlers | Azshara 63.3 16.3
do Of Coursers We Know | Azshara 63.3 16.3
do Kim'jael Indeed! | Azshara 56.1 30.2
turnin Kim'jael Indeed! | Azshara 53.4 21.8 | Kim'jael
accept Kim'jael's "Missing" Equipment | Azshara 53.4 21.8 | Kim'jael
do Kim'jael's "Missing" Equipment | Azshara 48.3 49.9
accept Dragonscale Leatherworking #5141 | Azshara 37.6 65.4 | Peter Galen
accept A Land Filled with Hatred | Azshara 11.4 78.2 | Loh'atu
accept Spiritual Unrest | Azshara 11.4 78.2 | Loh'atu
do Spiritual Unrest | Azshara 16.6 69.4
do A Land Filled with Hatred | Azshara 20.4 63.7
turnin Spiritual Unrest | Azshara 11.4 78.2 | Loh'atu
turnin A Land Filled with Hatred | Azshara 11.4 78.2 | Loh'atu
turnin Magic Dust | Azshara 29.2 40.2 | Archmage Xylem
turnin Encoded Fragments | Azshara 29.2 40.2 | Archmage Xylem
accept The Azure Key | Azshara 29.2 40.2 | Archmage Xylem
accept The Siren's Coral | Azshara 29.2 40.2 | Archmage Xylem
do The Siren's Coral | Azshara 36.1 50.1
turnin Courser Antlers | Azshara 42.4 42.6 | Ogtinc
turnin Of Coursers We Know | Azshara 42.4 42.6 | Ogtinc
accept The Ichor of Undeath | Azshara 42.4 42.6 | Ogtinc
accept Wavethrashing | Azshara 42.4 42.6 | Ogtinc
turnin The Siren's Coral | Azshara 29.2 40.2 | Archmage Xylem
accept Destroy Morphaz | Azshara 29.2 40.2 | Archmage Xylem
turnin Kim'jael's "Missing" Equipment | Azshara 53.4 21.8 | Kim'jael
do Wavethrashing | Azshara 84.2 11.8
turnin Wavethrashing | Azshara 42.4 42.6 | Ogtinc
accept The Green Drake | Azshara 42.4 42.6 | Ogtinc
accept Loramus | Azshara 60.8 66.4 | Loramus Thalipedes
turnin Loramus | Azshara 60.8 66.4 | Loramus Thalipedes
accept Breaking the Ward | Azshara 60.8 66.4 | Loramus Thalipedes
turnin Breaking the Ward | Azshara 60.8 66.4 | Loramus Thalipedes
accept The Name of the Beast #3509 | Azshara 60.8 66.4 | Loramus Thalipedes
accept A Crew Under Fire | Azshara 53.1 87.8 | Captain Vanessa Beltis
turnin A Crew Under Fire | Azshara 53.1 87.8 | Captain Vanessa Beltis
turnin The Name of the Beast #3509 | Azshara 77.1 42.8 | Lord Arkkoroc
accept The Name of the Beast #3510 | Azshara 77.1 42.8 | Lord Arkkoroc
do The Name of the Beast #3510 | Azshara 56.7 44.8
turnin The Name of the Beast #3510 | Azshara 77.1 42.8 | Lord Arkkoroc
accept The Name of the Beast #3511 | Azshara 77.1 42.8 | Lord Arkkoroc
turnin The Name of the Beast #3511 | Azshara 60.8 66.4 | Loramus Thalipedes
accept Azsharite | Azshara 60.8 66.4 | Loramus Thalipedes
do Azsharite | Azshara 55.6 83.3
turnin Azsharite | Azshara 60.8 66.4 | Loramus Thalipedes
accept The Formation of Felbane | Azshara 60.8 66.4 | Loramus Thalipedes
do Dragonscale Leatherworking #5141 | Feralas 54.4 10.2
do The Ichor of Undeath | Stranglethorn Vale 41.3 57.0
turnin Dragonscale Leatherworking #5141 | Azshara 37.6 65.4 | Peter Galen
turnin The Green Drake | Azshara 42.4 42.6 | Ogtinc
turnin The Ichor of Undeath | Azshara 42.4 42.6 | Ogtinc
accept Blood of Morphaz | Azshara 42.4 42.6 | Ogtinc
accept Poisoned Water | Azshara 79.3 73.7 | Duke Hydraxis
accept Stormers and Rumblers | Azshara 79.3 73.7 | Duke Hydraxis
do Stormers and Rumblers | Silithus 22.6 19.5
accept Skygleam the Elder | Azshara 72.6 85.2 | Elder Skygleam
turnin Skygleam the Elder | Azshara 72.6 85.2 | Elder Skygleam
turnin Stormers and Rumblers | Azshara 79.3 73.7 | Duke Hydraxis
turnin Poisoned Water | Azshara 79.3 73.7 | Duke Hydraxis
accept Eye of the Emberseer | Azshara 79.3 73.7 | Duke Hydraxis
turnin Eye of the Emberseer | Azshara 79.3 73.7 | Duke Hydraxis
accept The Molten Core | Azshara 79.3 73.7 | Duke Hydraxis
turnin The Molten Core | Azshara 79.3 73.7 | Duke Hydraxis
accept A Hero's Reward | Azshara 79.3 73.7 | Duke Hydraxis
accept Agent of Hydraxis | Azshara 79.3 73.7 | Duke Hydraxis
accept Hands of the Enemy | Azshara 79.3 73.7 | Duke Hydraxis
turnin A Hero's Reward | Azshara 79.2 74.9 | Hydraxis' Coffer
turnin Agent of Hydraxis | Azshara 79.3 73.7 | Duke Hydraxis
turnin Hands of the Enemy | Azshara 79.3 73.7 | Duke Hydraxis
accept Fragmented Magic | Azshara 29.2 40.2 | Archmage Xylem
accept Warlord Krellian | Azshara 29.2 40.2 | Archmage Xylem
do Warlord Krellian | Azshara 41.0 53.0
turnin Fragmented Magic | Azshara 29.2 40.2 | Archmage Xylem
turnin Destroy Morphaz | Azshara 29.2 40.2 | Archmage Xylem
turnin Warlord Krellian | Azshara 29.2 40.2 | Archmage Xylem
# Turned in outside Azshara: on your way out of the zone.
turnin The Azure Key | Alterac Mountains 86.0 78.9 | Lord Jorach Ravenholdt
turnin Blood of Morphaz | Felwood 51.2 82.1 | Greta Mosshoof
turnin The Formation of Felbane | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
]==] },
{ name = "Azshara 52-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Azshara (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Encoded Fragments | Azshara 29.2 40.2 | Archmage Xylem
accept Magic Dust | Azshara 29.2 40.2 | Archmage Xylem
accept Return Trip | Azshara 26.5 46.3 | Nyrill
accept Meeting with the Master | Azshara 28.1 50.1 | Sanath Lim-yo
accept Stealing Knowledge | Azshara 22.6 51.4 | Jediga
accept Betrayed #3505 | Azshara 22.3 51.5 | Ag'tor Bloodfist
do Stealing Knowledge | Azshara 35.2 56.4
accept Courser Antlers | Azshara 42.4 42.6 | Ogtinc
accept Of Coursers We Know | Azshara 42.4 42.6 | Ogtinc
do Betrayed #3505 | Azshara 55.9 26.2
do Magic Dust | Azshara 58.8 28.5
accept Kim'jael Indeed! | Azshara 53.4 21.8 | Kim'jael
do Encoded Fragments | Azshara 57.1 19.3
do Courser Antlers | Azshara 63.3 16.3
do Of Coursers We Know | Azshara 63.3 16.3
do Kim'jael Indeed! | Azshara 56.1 30.2
turnin Betrayed #3505 | Azshara 59.5 31.3 | Kaldorei Tome of Summoning
accept Betrayed #3506 | Azshara 59.5 31.3 | Kaldorei Tome of Summoning
turnin Kim'jael Indeed! | Azshara 53.4 21.8 | Kim'jael
accept Kim'jael's "Missing" Equipment | Azshara 53.4 21.8 | Kim'jael
do Kim'jael's "Missing" Equipment | Azshara 48.3 49.9
turnin Courser Antlers | Azshara 42.4 42.6 | Ogtinc
turnin Of Coursers We Know | Azshara 42.4 42.6 | Ogtinc
accept The Ichor of Undeath | Azshara 42.4 42.6 | Ogtinc
accept Wavethrashing | Azshara 42.4 42.6 | Ogtinc
turnin Magic Dust | Azshara 29.2 40.2 | Archmage Xylem
turnin Encoded Fragments | Azshara 29.2 40.2 | Archmage Xylem
accept The Azure Key | Azshara 29.2 40.2 | Archmage Xylem
accept The Siren's Coral | Azshara 29.2 40.2 | Archmage Xylem
do The Siren's Coral | Azshara 36.1 50.1
turnin Meeting with the Master | Azshara 28.1 50.1 | Sanath Lim-yo
turnin Return Trip | Azshara 26.5 46.3 | Nyrill
turnin Stealing Knowledge | Azshara 22.6 51.4 | Jediga
turnin Betrayed #3506 | Azshara 22.3 51.5 | Ag'tor Bloodfist
accept Delivery to Andron Gant | Azshara 22.6 51.4 | Jediga
accept Delivery to Archmage Xylem | Azshara 22.6 51.4 | Jediga
accept Delivery to Jes'rimon | Azshara 22.6 51.4 | Jediga
accept Delivery to Magatha | Azshara 22.6 51.4 | Jediga
accept Betrayed #3507 | Azshara 22.3 51.5 | Ag'tor Bloodfist
turnin The Siren's Coral | Azshara 29.2 40.2 | Archmage Xylem
turnin Delivery to Archmage Xylem | Azshara 29.2 40.2 | Archmage Xylem
accept Destroy Morphaz | Azshara 29.2 40.2 | Archmage Xylem
accept Xylem's Payment to Jediga | Azshara 29.2 40.2 | Archmage Xylem
turnin Xylem's Payment to Jediga | Azshara 22.6 51.4 | Jediga
accept A Land Filled with Hatred | Azshara 11.4 78.2 | Loh'atu
accept Spiritual Unrest | Azshara 11.4 78.2 | Loh'atu
do Spiritual Unrest | Azshara 16.6 69.4
do A Land Filled with Hatred | Azshara 20.4 63.7
turnin Spiritual Unrest | Azshara 11.4 78.2 | Loh'atu
turnin A Land Filled with Hatred | Azshara 11.4 78.2 | Loh'atu
accept A Crew Under Fire | Azshara 53.1 87.8 | Captain Vanessa Beltis
turnin A Crew Under Fire | Azshara 53.1 87.8 | Captain Vanessa Beltis
accept Loramus | Azshara 60.8 66.4 | Loramus Thalipedes
turnin Loramus | Azshara 60.8 66.4 | Loramus Thalipedes
accept Breaking the Ward | Azshara 60.8 66.4 | Loramus Thalipedes
turnin Breaking the Ward | Azshara 60.8 66.4 | Loramus Thalipedes
accept The Name of the Beast #3509 | Azshara 60.8 66.4 | Loramus Thalipedes
turnin The Name of the Beast #3509 | Azshara 77.1 42.8 | Lord Arkkoroc
accept The Name of the Beast #3510 | Azshara 77.1 42.8 | Lord Arkkoroc
do The Name of the Beast #3510 | Azshara 56.7 44.8
turnin The Name of the Beast #3510 | Azshara 77.1 42.8 | Lord Arkkoroc
accept The Name of the Beast #3511 | Azshara 77.1 42.8 | Lord Arkkoroc
do Wavethrashing | Azshara 84.2 11.8
turnin Kim'jael's "Missing" Equipment | Azshara 53.4 21.8 | Kim'jael
turnin Wavethrashing | Azshara 42.4 42.6 | Ogtinc
accept The Green Drake | Azshara 42.4 42.6 | Ogtinc
turnin The Name of the Beast #3511 | Azshara 60.8 66.4 | Loramus Thalipedes
accept Azsharite | Azshara 60.8 66.4 | Loramus Thalipedes
do Azsharite | Azshara 55.6 83.3
turnin Azsharite | Azshara 60.8 66.4 | Loramus Thalipedes
accept The Formation of Felbane | Azshara 60.8 66.4 | Loramus Thalipedes
do The Ichor of Undeath | Stranglethorn Vale 41.3 57.0
turnin The Green Drake | Azshara 42.4 42.6 | Ogtinc
turnin The Ichor of Undeath | Azshara 42.4 42.6 | Ogtinc
accept Blood of Morphaz | Azshara 42.4 42.6 | Ogtinc
accept Poisoned Water | Azshara 79.3 73.7 | Duke Hydraxis
accept Stormers and Rumblers | Azshara 79.3 73.7 | Duke Hydraxis
accept Skygleam the Elder | Azshara 72.6 85.2 | Elder Skygleam
turnin Skygleam the Elder | Azshara 72.6 85.2 | Elder Skygleam
do Stormers and Rumblers | Silithus 22.6 19.5
turnin Poisoned Water | Azshara 79.3 73.7 | Duke Hydraxis
turnin Stormers and Rumblers | Azshara 79.3 73.7 | Duke Hydraxis
accept Eye of the Emberseer | Azshara 79.3 73.7 | Duke Hydraxis
turnin Eye of the Emberseer | Azshara 79.3 73.7 | Duke Hydraxis
accept The Molten Core | Azshara 79.3 73.7 | Duke Hydraxis
turnin The Molten Core | Azshara 79.3 73.7 | Duke Hydraxis
accept A Hero's Reward | Azshara 79.3 73.7 | Duke Hydraxis
accept Agent of Hydraxis | Azshara 79.3 73.7 | Duke Hydraxis
accept Hands of the Enemy | Azshara 79.3 73.7 | Duke Hydraxis
turnin A Hero's Reward | Azshara 79.2 74.9 | Hydraxis' Coffer
turnin Agent of Hydraxis | Azshara 79.3 73.7 | Duke Hydraxis
turnin Hands of the Enemy | Azshara 79.3 73.7 | Duke Hydraxis
accept Fragmented Magic | Azshara 29.2 40.2 | Archmage Xylem
accept Warlord Krellian | Azshara 29.2 40.2 | Archmage Xylem
do Warlord Krellian | Azshara 41.0 53.0
turnin Fragmented Magic | Azshara 29.2 40.2 | Archmage Xylem
turnin Destroy Morphaz | Azshara 29.2 40.2 | Archmage Xylem
turnin Warlord Krellian | Azshara 29.2 40.2 | Archmage Xylem
# Turned in outside Azshara: on your way out of the zone.
turnin The Azure Key | Alterac Mountains 86.0 78.9 | Lord Jorach Ravenholdt
turnin Delivery to Andron Gant | Undercity 54.8 76.3 | Andron Gant
turnin Delivery to Jes'rimon | Orgrimmar 55.5 34.1 | Jes'rimon
turnin Delivery to Magatha | Thunder Bluff 69.8 30.9 | Magatha Grimtotem
turnin Blood of Morphaz | Felwood 51.2 82.1 | Greta Mosshoof
turnin Betrayed #3507 | Orgrimmar 75.2 34.2 | Belgrom Rockmaul
turnin The Formation of Felbane | Stranglethorn Vale 50.6 20.5 | Galvan the Ancient
]==] },
{ name = "Felwood 52-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Felwood (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Corrupted Windblossom #1514 | Felwood 57.5 20.0 | Corrupted Windblossom
accept Corrupted Songflower #4114 | Felwood 62.8 21.8 | Corrupted Songflower
turnin Corrupted Songflower #4114 | Felwood 62.8 21.8 | Corrupted Songflower
accept Corrupted Whipper Root #4446 | Felwood 50.6 18.2 | Corrupted Whipper Root
accept Corrupted Songflower #4116 | Felwood 50.6 13.9 | Corrupted Songflower
accept Corrupted Night Dragon #4448 | Felwood 42.9 14.0 | Corrupted Night Dragon
turnin Corrupted Night Dragon #4448 | Felwood 42.9 14.0 | Corrupted Night Dragon
turnin Corrupted Songflower #4116 | Felwood 50.6 13.9 | Corrupted Songflower
accept Corrupted Songflower #4113 | Felwood 55.8 10.4 | Corrupted Songflower
accept Deadwood of the North | Felwood 64.8 8.1 | Nafien
do Deadwood of the North | Felwood 63.7 6.0
accept Runecloth | Felwood 65.7 2.8 | Meilosh
accept Sacred Cloth | Felwood 65.7 2.8 | Meilosh
turnin Deadwood of the North | Felwood 64.8 8.1 | Nafien
accept Feathers for Nafien | Felwood 64.8 8.1 | Nafien
accept Speak to Salfa | Felwood 64.8 8.1 | Nafien
turnin Corrupted Songflower #4113 | Felwood 55.8 10.4 | Corrupted Songflower
accept Corrupted Songflower #4118 | Felwood 56.0 10.7 | Corrupted Songflower
turnin Corrupted Songflower #4118 | Felwood 56.0 10.7 | Corrupted Songflower
accept Corrupted Songflower #4401 | Felwood 63.8 6.9 | Corrupted Songflower
turnin Corrupted Songflower #4401 | Felwood 63.8 6.9 | Corrupted Songflower
accept Corrupted Songflower #3363 | Felwood 63.9 6.1 | Corrupted Songflower
turnin Corrupted Songflower #3363 | Felwood 63.9 6.1 | Corrupted Songflower
turnin Corrupted Windblossom #1514 | Felwood 57.5 20.0 | Corrupted Windblossom
accept Corrupted Windblossom #4221 | Felwood 55.2 23.5 | Corrupted Windblossom
turnin Corrupted Windblossom #4221 | Felwood 55.2 23.5 | Corrupted Windblossom
accept Corrupted Windblossom #4467 | Felwood 55.0 22.6 | Corrupted Windblossom
turnin Corrupted Windblossom #4467 | Felwood 55.0 22.6 | Corrupted Windblossom
accept Corrupted Windblossom #4403 | Felwood 45.2 18.5 | Corrupted Windblossom
turnin Corrupted Windblossom #4403 | Felwood 45.2 18.5 | Corrupted Windblossom
accept Corrupted Windblossom #4222 | Felwood 39.1 22.5 | Corrupted Windblossom
turnin Corrupted Windblossom #4222 | Felwood 39.1 22.5 | Corrupted Windblossom
accept Corrupted Windblossom #4115 | Felwood 44.8 41.7 | Corrupted Windblossom
accept What Niby Commands | Felwood 41.4 44.8 | Niby the Almighty
accept Hot and Itchy | Felwood 41.4 45.0 | Impsy
turnin What Niby Commands | Felwood 41.4 45.0 | Impsy
accept Flawless Fel Essence | Felwood 41.4 45.0 | Impsy
accept Rescue From Jaedenar | Felwood 36.2 55.5 | Captured Arko'narin
accept Corrupted Night Dragon #4462 | Felwood 35.2 59.1 | Corrupted Night Dragon
accept Corrupted Songflower #2878 | Felwood 40.4 56.7 | Corrupted Songflower
turnin Corrupted Songflower #2878 | Felwood 40.4 56.7 | Corrupted Songflower
turnin Corrupted Night Dragon #4462 | Felwood 35.2 59.1 | Corrupted Night Dragon
accept Corrupted Songflower #4464 | Felwood 48.5 76.7 | Corrupted Songflower
turnin Rescue From Jaedenar | Felwood 51.4 82.0 | Jessir Moonbow
accept Forces of Jaedenar | Felwood 51.2 82.1 | Greta Mosshoof
accept Felbound Ancients | Felwood 51.4 81.5 | Eridan Bluewind
accept The Corruption of the Jadefire | Felwood 51.4 81.5 | Eridan Bluewind
accept Verifying the Corruption | Felwood 50.9 81.6 | Taronn Redfeather
accept Dousing the Flames of Protection | Felwood 51.2 82.1 | Greta Mosshoof
accept Silver Heart | Felwood 51.4 81.5 | Eridan Bluewind
accept To Winterspring! | Felwood 51.0 81.6 | Ivy Leafrunner
accept Retribution of the Light | Felwood 51.4 82.0 | Jessir Moonbow
accept Timbermaw Ally | Felwood 50.9 85.0 | Grazle
accept Corrupted Night Dragon #4119 | Felwood 52.4 86.1 | Corrupted Night Dragon
turnin Corrupted Night Dragon #4119 | Felwood 52.4 86.1 | Corrupted Night Dragon
accept Cleansing Felwood #4101 | Felwood 54.2 86.8 | Arathandris Silversky
do Feathers for Nafien | Felwood 49.7 88.2
do Timbermaw Ally | Felwood 49.7 88.2
turnin Timbermaw Ally | Felwood 50.9 85.0 | Grazle
accept Feathers for Grazle | Felwood 50.9 85.0 | Grazle
do Feathers for Grazle | Felwood 49.7 88.2
turnin Feathers for Grazle | Felwood 50.9 85.0 | Grazle
accept Speak to Nafien | Felwood 50.9 85.0 | Grazle
turnin Felbound Ancients | Felwood 51.4 81.5 | Eridan Bluewind
accept Purified! | Felwood 51.4 81.5 | Eridan Bluewind
turnin Corrupted Songflower #4464 | Felwood 48.5 76.7 | Corrupted Songflower
accept Corrupted Songflower #4465 | Felwood 46.2 85.5 | Corrupted Songflower
turnin Corrupted Songflower #4465 | Felwood 46.2 85.5 | Corrupted Songflower
accept Corrupted Night Dragon #4447 | Felwood 49.0 87.5 | Corrupted Night Dragon
turnin Corrupted Night Dragon #4447 | Felwood 49.0 87.5 | Corrupted Night Dragon
accept Corrupted Songflower #2523 | Felwood 52.9 89.0 | Corrupted Songflower
turnin Corrupted Songflower #2523 | Felwood 52.9 89.0 | Corrupted Songflower
do The Corruption of the Jadefire | Felwood 32.3 67.3
do Forces of Jaedenar | Felwood 38.4 61.1
do Dousing the Flames of Protection | Felwood 36.3 56.3
do Retribution of the Light | Felwood 38.3 50.5
turnin Retribution of the Light | Felwood 38.5 50.4 | Remains of Trey Lightforge
accept The Remains of Trey Lightforge | Felwood 38.5 50.4 | Remains of Trey Lightforge
turnin Corrupted Windblossom #4115 | Felwood 44.8 41.7 | Corrupted Windblossom
accept Corrupted Windblossom #4466 | Felwood 44.8 41.6 | Corrupted Windblossom
do Verifying the Corruption | Felwood 43.9 40.8
turnin Corrupted Windblossom #4466 | Felwood 44.8 41.6 | Corrupted Windblossom
accept Corrupted Windblossom #998 | Felwood 34.7 48.9 | Corrupted Windblossom
turnin Corrupted Windblossom #998 | Felwood 34.7 48.9 | Corrupted Windblossom
accept Nightwind the Elder | Felwood 37.6 53.0 | Elder Nightwind
accept Corrupted Windblossom #996 | Felwood 37.0 61.5 | Corrupted Windblossom
turnin Corrupted Windblossom #996 | Felwood 37.0 61.5 | Corrupted Windblossom
turnin Nightwind the Elder | Felwood 37.6 53.0 | Elder Nightwind
accept Corrupted Windblossom #4343 | Felwood 50.0 80.0 | Corrupted Windblossom
turnin Corrupted Windblossom #4343 | Felwood 50.0 80.0 | Corrupted Windblossom
turnin The Corruption of the Jadefire | Felwood 51.4 81.5 | Eridan Bluewind
turnin Forces of Jaedenar | Felwood 51.2 82.1 | Greta Mosshoof
turnin Dousing the Flames of Protection | Felwood 51.2 82.1 | Greta Mosshoof
accept Collection of the Corrupt Water | Felwood 51.2 82.1 | Greta Mosshoof
accept Further Corruption | Felwood 51.4 81.5 | Eridan Bluewind
accept A Final Blow | Felwood 51.2 82.1 | Greta Mosshoof
turnin Collection of the Corrupt Water | Felwood 51.2 82.1 | Greta Mosshoof
accept Seeking Spiritual Aid | Felwood 51.2 82.1 | Greta Mosshoof
do A Final Blow | Felwood 38.8 46.9
do Further Corruption | Felwood 41.7 21.7
do Silver Heart | Felwood 53.4 23.1
do Cleansing Felwood #4101 | Felwood 57.2 21.9
accept Mystery Goo | Felwood 60.2 5.8 | Deadwood Cauldron
turnin Sacred Cloth | Felwood 65.7 2.8 | Meilosh
accept The Brokering of Peace #8484 | Felwood 65.2 2.7 | Gorn One Eye
accept The Root of All Evil | Felwood 65.2 2.7 | Gorn One Eye
turnin Feathers for Nafien | Felwood 64.8 8.1 | Nafien
turnin Speak to Nafien | Felwood 64.8 8.1 | Nafien
turnin Corrupted Whipper Root #4446 | Felwood 50.6 18.2 | Corrupted Whipper Root
accept Corrupted Whipper Root #4443 | Felwood 50.6 18.3 | Corrupted Whipper Root
turnin Corrupted Whipper Root #4443 | Felwood 50.6 18.3 | Corrupted Whipper Root
accept Corrupted Whipper Root #4461 | Felwood 49.6 12.1 | Corrupted Whipper Root
turnin Corrupted Whipper Root #4461 | Felwood 49.6 12.1 | Corrupted Whipper Root
accept Corrupted Whipper Root #4444 | Felwood 49.4 12.2 | Corrupted Whipper Root
turnin Corrupted Whipper Root #4444 | Felwood 49.4 12.2 | Corrupted Whipper Root
accept Corrupted Whipper Root #4117 | Felwood 45.2 21.6 | Corrupted Whipper Root
turnin Corrupted Whipper Root #4117 | Felwood 45.2 21.6 | Corrupted Whipper Root
accept Corrupted Whipper Root #4445 | Felwood 40.6 20.4 | Corrupted Whipper Root
turnin Corrupted Whipper Root #4445 | Felwood 40.6 20.4 | Corrupted Whipper Root
turnin Verifying the Corruption | Felwood 50.9 81.6 | Taronn Redfeather
turnin The Remains of Trey Lightforge | Felwood 51.4 82.0 | Jessir Moonbow
turnin Purified! | Felwood 51.4 81.5 | Eridan Bluewind
turnin A Final Blow | Felwood 51.2 82.1 | Greta Mosshoof
turnin Further Corruption | Felwood 51.4 81.5 | Eridan Bluewind
turnin Silver Heart | Felwood 51.4 81.5 | Eridan Bluewind
accept Aquementas | Felwood 51.4 81.5 | Eridan Bluewind
turnin Cleansing Felwood #4101 | Felwood 54.2 86.8 | Arathandris Silversky
accept Salve via Disenchanting #4107 | Felwood 54.2 86.8 | Arathandris Silversky
accept Salve via Gathering #4105 | Felwood 54.2 86.8 | Arathandris Silversky
accept Salve via Hunting #4103 | Felwood 54.2 86.8 | Arathandris Silversky
accept Salve via Mining #4104 | Felwood 54.2 86.8 | Arathandris Silversky
accept Salve via Skinning #4106 | Felwood 54.2 86.8 | Arathandris Silversky
turnin Salve via Disenchanting #4107 | Felwood 54.2 86.8 | Arathandris Silversky
turnin Salve via Skinning #4106 | Felwood 54.2 86.8 | Arathandris Silversky
accept Salve via Disenchanting #4112 | Felwood 54.2 86.8 | Arathandris Silversky
accept Salve via Skinning #4111 | Felwood 54.2 86.8 | Arathandris Silversky
do Salve via Hunting #4103 | Felwood 40.0 48.1
turnin Salve via Hunting #4103 | Felwood 54.2 86.8 | Arathandris Silversky
accept Salve via Hunting #4108 | Felwood 54.2 86.8 | Arathandris Silversky
do Salve via Hunting #4108 | Felwood 40.0 48.1
accept Ulathek the Traitor | Felwood 35.9 44.4 | Lord Banehollow
do Ulathek the Traitor | Felwood 40.8 48.4
turnin Ulathek the Traitor | Felwood 35.9 44.4 | Lord Banehollow
accept Xorothian Stardust | Felwood 35.9 44.4 | Lord Banehollow
do Runecloth | Elwynn Forest 32.1 50.0
do Hot and Itchy | Blasted Lands 57.7 50.6
do Flawless Fel Essence | Azshara 66.0 16.5
do Salve via Gathering #4105 | Western Plaguelands 49.6 32.9
do Salve via Mining #4104 | Badlands 10.8 55.3
turnin The Root of All Evil | Felwood 65.2 2.7 | Gorn One Eye
turnin Runecloth | Felwood 65.7 2.8 | Meilosh
turnin Hot and Itchy | Felwood 41.4 45.0 | Impsy
turnin Flawless Fel Essence | Felwood 41.4 45.0 | Impsy
accept The Wrong Stuff | Felwood 41.4 45.0 | Impsy
accept Kroshius' Infernal Core | Felwood 41.4 45.0 | Impsy
do Kroshius' Infernal Core | Felwood 45.7 34.8
do The Wrong Stuff | Felwood 48.7 20.4
turnin Kroshius' Infernal Core | Felwood 41.4 44.8 | Niby the Almighty
turnin The Wrong Stuff | Felwood 41.4 45.0 | Impsy
accept Trolls of a Feather | Felwood 41.4 45.0 | Impsy
turnin Trolls of a Feather | Felwood 41.4 45.0 | Impsy
turnin Salve via Hunting #4108 | Felwood 54.2 86.8 | Arathandris Silversky
turnin Salve via Skinning #4111 | Felwood 54.2 86.8 | Arathandris Silversky
turnin Salve via Disenchanting #4112 | Felwood 54.2 86.8 | Arathandris Silversky
turnin Salve via Gathering #4105 | Felwood 54.2 86.8 | Arathandris Silversky
turnin Salve via Mining #4104 | Felwood 54.2 86.8 | Arathandris Silversky
accept Salve via Gathering #4110 | Felwood 54.2 86.8 | Arathandris Silversky
accept Salve via Mining #4109 | Felwood 54.2 86.8 | Arathandris Silversky
do Salve via Gathering #4110 | Western Plaguelands 49.6 32.9
do Salve via Mining #4109 | Badlands 10.8 55.3
turnin Salve via Gathering #4110 | Felwood 54.2 86.8 | Arathandris Silversky
turnin Salve via Mining #4109 | Felwood 54.2 86.8 | Arathandris Silversky
# Turned in outside Felwood: on your way out of the zone.
turnin Seeking Spiritual Aid | The Barrens 65.8 43.8 | Islen Waterseer
turnin Aquementas | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin Speak to Salfa | Winterspring 27.7 34.5 | Salfa
turnin To Winterspring! | Winterspring 52.0 30.4 | Wynd Nightchaser
turnin Mystery Goo | Winterspring 31.3 45.2 | Donova Snowden
turnin The Brokering of Peace #8484 | Ironforge 39.1 56.2 | King Magni Bronzebeard
turnin Xorothian Stardust | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
]==] },
{ name = "Felwood 51-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Felwood (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Corrupted Windblossom #1514 | Felwood 57.5 20.0 | Corrupted Windblossom
accept Corrupted Songflower #4114 | Felwood 62.8 21.8 | Corrupted Songflower
turnin Corrupted Songflower #4114 | Felwood 62.8 21.8 | Corrupted Songflower
accept Corrupted Whipper Root #4446 | Felwood 50.6 18.2 | Corrupted Whipper Root
accept Corrupted Songflower #4116 | Felwood 50.6 13.9 | Corrupted Songflower
accept Corrupted Night Dragon #4448 | Felwood 42.9 14.0 | Corrupted Night Dragon
turnin Corrupted Night Dragon #4448 | Felwood 42.9 14.0 | Corrupted Night Dragon
turnin Corrupted Songflower #4116 | Felwood 50.6 13.9 | Corrupted Songflower
accept Corrupted Songflower #4113 | Felwood 55.8 10.4 | Corrupted Songflower
accept Deadwood of the North | Felwood 64.8 8.1 | Nafien
do Deadwood of the North | Felwood 63.7 6.0
accept Runecloth | Felwood 65.7 2.8 | Meilosh
accept Sacred Cloth | Felwood 65.7 2.8 | Meilosh
turnin Deadwood of the North | Felwood 64.8 8.1 | Nafien
accept Feathers for Nafien | Felwood 64.8 8.1 | Nafien
accept Speak to Salfa | Felwood 64.8 8.1 | Nafien
turnin Corrupted Songflower #4113 | Felwood 55.8 10.4 | Corrupted Songflower
accept Corrupted Songflower #4118 | Felwood 56.0 10.7 | Corrupted Songflower
turnin Corrupted Songflower #4118 | Felwood 56.0 10.7 | Corrupted Songflower
accept Corrupted Songflower #4401 | Felwood 63.8 6.9 | Corrupted Songflower
turnin Corrupted Songflower #4401 | Felwood 63.8 6.9 | Corrupted Songflower
accept Corrupted Songflower #3363 | Felwood 63.9 6.1 | Corrupted Songflower
turnin Corrupted Songflower #3363 | Felwood 63.9 6.1 | Corrupted Songflower
turnin Corrupted Windblossom #1514 | Felwood 57.5 20.0 | Corrupted Windblossom
accept Corrupted Windblossom #4221 | Felwood 55.2 23.5 | Corrupted Windblossom
turnin Corrupted Windblossom #4221 | Felwood 55.2 23.5 | Corrupted Windblossom
accept Corrupted Windblossom #4467 | Felwood 55.0 22.6 | Corrupted Windblossom
turnin Corrupted Windblossom #4467 | Felwood 55.0 22.6 | Corrupted Windblossom
accept Corrupted Windblossom #4403 | Felwood 45.2 18.5 | Corrupted Windblossom
turnin Corrupted Windblossom #4403 | Felwood 45.2 18.5 | Corrupted Windblossom
accept Corrupted Windblossom #4222 | Felwood 39.1 22.5 | Corrupted Windblossom
turnin Corrupted Windblossom #4222 | Felwood 39.1 22.5 | Corrupted Windblossom
accept Corrupted Windblossom #4115 | Felwood 44.8 41.7 | Corrupted Windblossom
accept What Niby Commands | Felwood 41.4 44.8 | Niby the Almighty
accept Hot and Itchy | Felwood 41.4 45.0 | Impsy
turnin What Niby Commands | Felwood 41.4 45.0 | Impsy
accept Flawless Fel Essence | Felwood 41.4 45.0 | Impsy
accept A Husband's Last Battle | Felwood 34.8 52.7 | Dreka'Sur
accept Well of Corruption | Felwood 34.2 52.3 | Winna Hazzard
accept Wild Guardians #4521 | Felwood 34.7 52.8 | Trull Failbane
accept Guarding Secrets #4883 | Felwood 34.7 52.8 | Trull Failbane
accept Rescue From Jaedenar | Felwood 36.2 55.5 | Captured Arko'narin
accept Corrupted Night Dragon #4462 | Felwood 35.2 59.1 | Corrupted Night Dragon
accept Corrupted Songflower #2878 | Felwood 40.4 56.7 | Corrupted Songflower
turnin Corrupted Songflower #2878 | Felwood 40.4 56.7 | Corrupted Songflower
turnin Corrupted Night Dragon #4462 | Felwood 35.2 59.1 | Corrupted Night Dragon
turnin Well of Corruption | Felwood 34.2 52.3 | Winna Hazzard
accept Corrupted Sabers | Felwood 34.2 52.3 | Winna Hazzard
turnin Corrupted Sabers | Felwood 34.2 52.3 | Winna Hazzard
turnin Corrupted Windblossom #4115 | Felwood 44.8 41.7 | Corrupted Windblossom
accept Corrupted Windblossom #4466 | Felwood 44.8 41.6 | Corrupted Windblossom
turnin Corrupted Windblossom #4466 | Felwood 44.8 41.6 | Corrupted Windblossom
accept Corrupted Windblossom #998 | Felwood 34.7 48.9 | Corrupted Windblossom
turnin Corrupted Windblossom #998 | Felwood 34.7 48.9 | Corrupted Windblossom
accept Corrupted Windblossom #996 | Felwood 37.0 61.5 | Corrupted Windblossom
turnin Corrupted Windblossom #996 | Felwood 37.0 61.5 | Corrupted Windblossom
accept Corrupted Songflower #4464 | Felwood 48.5 76.7 | Corrupted Songflower
accept Corrupted Windblossom #4343 | Felwood 50.0 80.0 | Corrupted Windblossom
turnin Rescue From Jaedenar | Felwood 51.4 82.0 | Jessir Moonbow
accept Forces of Jaedenar | Felwood 51.2 82.1 | Greta Mosshoof
accept Verifying the Corruption | Felwood 50.9 81.6 | Taronn Redfeather
accept Dousing the Flames of Protection | Felwood 51.2 82.1 | Greta Mosshoof
accept Silver Heart | Felwood 51.4 81.5 | Eridan Bluewind
accept Retribution of the Light | Felwood 51.4 82.0 | Jessir Moonbow
accept Timbermaw Ally | Felwood 50.9 85.0 | Grazle
accept Corrupted Night Dragon #4119 | Felwood 52.4 86.1 | Corrupted Night Dragon
turnin Corrupted Night Dragon #4119 | Felwood 52.4 86.1 | Corrupted Night Dragon
accept Corrupted Night Dragon #4447 | Felwood 49.0 87.5 | Corrupted Night Dragon
do Feathers for Nafien | Felwood 49.7 88.2
do Timbermaw Ally | Felwood 49.7 88.2
turnin Corrupted Night Dragon #4447 | Felwood 49.0 87.5 | Corrupted Night Dragon
turnin Timbermaw Ally | Felwood 50.9 85.0 | Grazle
accept Feathers for Grazle | Felwood 50.9 85.0 | Grazle
accept Speak to Nafien | Felwood 50.9 85.0 | Grazle
do Feathers for Grazle | Felwood 49.7 88.2
turnin Feathers for Grazle | Felwood 50.9 85.0 | Grazle
accept Cleansing Felwood #4102 | Felwood 46.8 83.1 | Maybess Riverbreeze
turnin Corrupted Windblossom #4343 | Felwood 50.0 80.0 | Corrupted Windblossom
turnin Corrupted Songflower #4464 | Felwood 48.5 76.7 | Corrupted Songflower
accept Corrupted Songflower #4465 | Felwood 46.2 85.5 | Corrupted Songflower
turnin Corrupted Songflower #4465 | Felwood 46.2 85.5 | Corrupted Songflower
accept Corrupted Songflower #2523 | Felwood 52.9 89.0 | Corrupted Songflower
turnin Corrupted Songflower #2523 | Felwood 52.9 89.0 | Corrupted Songflower
do A Husband's Last Battle | Felwood 48.2 94.3
do Forces of Jaedenar | Felwood 38.4 61.1
do Dousing the Flames of Protection | Felwood 36.3 56.3
accept Nightwind the Elder | Felwood 37.6 53.0 | Elder Nightwind
turnin Nightwind the Elder | Felwood 37.6 53.0 | Elder Nightwind
do Retribution of the Light | Felwood 38.3 50.5
turnin Retribution of the Light | Felwood 38.5 50.4 | Remains of Trey Lightforge
accept The Remains of Trey Lightforge | Felwood 38.5 50.4 | Remains of Trey Lightforge
do Verifying the Corruption | Felwood 43.9 40.8
do Silver Heart | Felwood 53.4 23.1
do Cleansing Felwood #4102 | Felwood 57.2 21.9
accept Mystery Goo | Felwood 60.2 5.8 | Deadwood Cauldron
turnin Feathers for Nafien | Felwood 64.8 8.1 | Nafien
turnin Speak to Nafien | Felwood 64.8 8.1 | Nafien
accept The Brokering of Peace #8485 | Felwood 65.2 2.7 | Gorn One Eye
accept The Root of All Evil | Felwood 65.2 2.7 | Gorn One Eye
turnin The Root of All Evil | Felwood 65.2 2.7 | Gorn One Eye
turnin Corrupted Whipper Root #4446 | Felwood 50.6 18.2 | Corrupted Whipper Root
accept Corrupted Whipper Root #4443 | Felwood 50.6 18.3 | Corrupted Whipper Root
turnin Corrupted Whipper Root #4443 | Felwood 50.6 18.3 | Corrupted Whipper Root
accept Corrupted Whipper Root #4461 | Felwood 49.6 12.1 | Corrupted Whipper Root
turnin Corrupted Whipper Root #4461 | Felwood 49.6 12.1 | Corrupted Whipper Root
accept Corrupted Whipper Root #4444 | Felwood 49.4 12.2 | Corrupted Whipper Root
turnin Corrupted Whipper Root #4444 | Felwood 49.4 12.2 | Corrupted Whipper Root
accept Corrupted Whipper Root #4117 | Felwood 45.2 21.6 | Corrupted Whipper Root
turnin Corrupted Whipper Root #4117 | Felwood 45.2 21.6 | Corrupted Whipper Root
accept Corrupted Whipper Root #4445 | Felwood 40.6 20.4 | Corrupted Whipper Root
turnin Corrupted Whipper Root #4445 | Felwood 40.6 20.4 | Corrupted Whipper Root
turnin A Husband's Last Battle | Felwood 34.8 52.7 | Dreka'Sur
turnin Cleansing Felwood #4102 | Felwood 46.8 83.1 | Maybess Riverbreeze
accept Salve via Disenchanting #5886 | Felwood 46.8 83.1 | Maybess Riverbreeze
accept Salve via Gathering #5884 | Felwood 46.8 83.1 | Maybess Riverbreeze
accept Salve via Hunting #5882 | Felwood 46.8 83.1 | Maybess Riverbreeze
accept Salve via Mining #5883 | Felwood 46.8 83.1 | Maybess Riverbreeze
accept Salve via Skinning #5885 | Felwood 46.8 83.1 | Maybess Riverbreeze
turnin Salve via Disenchanting #5886 | Felwood 46.8 83.1 | Maybess Riverbreeze
turnin Salve via Skinning #5885 | Felwood 46.8 83.1 | Maybess Riverbreeze
accept Salve via Disenchanting #5891 | Felwood 46.8 83.1 | Maybess Riverbreeze
accept Salve via Skinning #5890 | Felwood 46.8 83.1 | Maybess Riverbreeze
turnin Forces of Jaedenar | Felwood 51.2 82.1 | Greta Mosshoof
turnin Dousing the Flames of Protection | Felwood 51.2 82.1 | Greta Mosshoof
turnin Silver Heart | Felwood 51.4 81.5 | Eridan Bluewind
accept Collection of the Corrupt Water | Felwood 51.2 82.1 | Greta Mosshoof
accept Aquementas | Felwood 51.4 81.5 | Eridan Bluewind
accept A Final Blow | Felwood 51.2 82.1 | Greta Mosshoof
turnin Collection of the Corrupt Water | Felwood 51.2 82.1 | Greta Mosshoof
accept Seeking Spiritual Aid | Felwood 51.2 82.1 | Greta Mosshoof
do Salve via Hunting #5882 | Felwood 40.0 48.1
do A Final Blow | Felwood 38.8 46.9
turnin Salve via Hunting #5882 | Felwood 46.8 83.1 | Maybess Riverbreeze
accept Salve via Hunting #5887 | Felwood 46.8 83.1 | Maybess Riverbreeze
turnin Verifying the Corruption | Felwood 50.9 81.6 | Taronn Redfeather
turnin The Remains of Trey Lightforge | Felwood 51.4 82.0 | Jessir Moonbow
turnin A Final Blow | Felwood 51.2 82.1 | Greta Mosshoof
do Salve via Hunting #5887 | Felwood 40.0 48.1
accept Ulathek the Traitor | Felwood 35.9 44.4 | Lord Banehollow
do Ulathek the Traitor | Felwood 40.8 48.4
turnin Ulathek the Traitor | Felwood 35.9 44.4 | Lord Banehollow
accept Xorothian Stardust | Felwood 35.9 44.4 | Lord Banehollow
do Runecloth | Elwynn Forest 32.1 50.0
do Hot and Itchy | Blasted Lands 57.7 50.6
do Flawless Fel Essence | Azshara 66.0 16.5
do Wild Guardians #4521 | Winterspring 61.2 29.8
do Salve via Gathering #5884 | Western Plaguelands 49.6 32.9
do Salve via Mining #5883 | Badlands 10.8 55.3
turnin Sacred Cloth | Felwood 65.7 2.8 | Meilosh
turnin Runecloth | Felwood 65.7 2.8 | Meilosh
turnin Hot and Itchy | Felwood 41.4 45.0 | Impsy
turnin Flawless Fel Essence | Felwood 41.4 45.0 | Impsy
accept The Wrong Stuff | Felwood 41.4 45.0 | Impsy
accept Kroshius' Infernal Core | Felwood 41.4 45.0 | Impsy
do Kroshius' Infernal Core | Felwood 45.7 34.8
do The Wrong Stuff | Felwood 48.7 20.4
turnin Kroshius' Infernal Core | Felwood 41.4 44.8 | Niby the Almighty
turnin The Wrong Stuff | Felwood 41.4 45.0 | Impsy
accept Trolls of a Feather | Felwood 41.4 45.0 | Impsy
turnin Trolls of a Feather | Felwood 41.4 45.0 | Impsy
turnin Wild Guardians #4521 | Felwood 34.7 52.8 | Trull Failbane
accept Wild Guardians #4741 | Felwood 34.7 52.8 | Trull Failbane
turnin Salve via Gathering #5884 | Felwood 46.8 83.1 | Maybess Riverbreeze
turnin Salve via Mining #5883 | Felwood 46.8 83.1 | Maybess Riverbreeze
accept Salve via Gathering #5889 | Felwood 46.8 83.1 | Maybess Riverbreeze
accept Salve via Mining #5888 | Felwood 46.8 83.1 | Maybess Riverbreeze
do Wild Guardians #4741 | Winterspring 65.3 57.9
do Salve via Gathering #5889 | Western Plaguelands 49.6 32.9
do Salve via Mining #5888 | Badlands 10.8 55.3
turnin Wild Guardians #4741 | Felwood 34.7 52.8 | Trull Failbane
accept Wild Guardians #4721 | Felwood 34.7 52.8 | Trull Failbane
turnin Salve via Disenchanting #5891 | Felwood 46.8 83.1 | Maybess Riverbreeze
turnin Salve via Skinning #5890 | Felwood 46.8 83.1 | Maybess Riverbreeze
turnin Salve via Hunting #5887 | Felwood 46.8 83.1 | Maybess Riverbreeze
turnin Salve via Gathering #5889 | Felwood 46.8 83.1 | Maybess Riverbreeze
turnin Salve via Mining #5888 | Felwood 46.8 83.1 | Maybess Riverbreeze
do Wild Guardians #4721 | Winterspring 63.6 19.0
turnin Wild Guardians #4721 | Felwood 34.7 52.8 | Trull Failbane
# Turned in outside Felwood: on your way out of the zone.
turnin Seeking Spiritual Aid | The Barrens 65.8 43.8 | Islen Waterseer
turnin Aquementas | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin Speak to Salfa | Winterspring 27.7 34.5 | Salfa
turnin Mystery Goo | Winterspring 31.3 45.2 | Donova Snowden
turnin Guarding Secrets #4883 | Thunder Bluff 75.6 31.6 | Nara Wildmane
turnin The Brokering of Peace #8485 | Orgrimmar 31.7 37.8 | Thrall
turnin Xorothian Stardust | Burning Steppes 12.4 31.6 | Gorzeeki Wildeyes
]==] },
{ name = "Un'Goro Crater 52-56 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Un'Goro Crater (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Shizzle's Flyer | Un'Goro Crater 44.2 11.6 | Shizzle
accept Muigin and Larion | Un'Goro Crater 42.9 9.6 | Muigin
accept Bloodpetal Sprouts | Un'Goro Crater 42.9 9.6 | Muigin
accept Beware of Pterrordax | Un'Goro Crater 43.5 8.4 | Beware of Pterrordax
accept Lost! | Un'Goro Crater 43.6 8.5 | Spraggle Frock
accept Roll the Bones | Un'Goro Crater 43.5 7.4 | Spark Nilminer
accept A Gnome's Assistance | Un'Goro Crater 44.7 8.1 | Linken
accept Alien Ecology | Un'Goro Crater 43.9 7.2 | Hol'anyee Marshal
accept Expedition Salvation | Un'Goro Crater 44.0 7.1 | Williden Marshal
accept Dadanga is Hungry! | Un'Goro Crater 43.6 7.2 | Dadanga
turnin A Gnome's Assistance | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Crystals of Power | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Linken's Adventure | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Linken's Memory | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Chasing A-Me 01 #4243 | Un'Goro Crater 46.4 13.4 | Karna Remtravel
do Crystals of Power | Un'Goro Crater 34.6 22.4
do Shizzle's Flyer | Un'Goro Crater 58.1 33.9
do Muigin and Larion | Un'Goro Crater 65.3 26.4
do Expedition Salvation | Un'Goro Crater 68.5 36.5
do Bloodpetal Sprouts | Un'Goro Crater 57.3 61.8
do Dadanga is Hungry! | Un'Goro Crater 57.3 61.8
accept It's a Secret to Everybody #3844 | Un'Goro Crater 63.0 68.6 | A Wrecked Raft
turnin It's a Secret to Everybody #3844 | Un'Goro Crater 63.1 69.1 | A Small Pack
accept It's a Secret to Everybody #3845 | Un'Goro Crater 63.1 69.1 | A Small Pack
accept Bloodpetal Poison | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Fare of Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Apes of Un'Goro | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
do The Fare of Lar'korwi | Un'Goro Crater 68.7 56.7
turnin Lost! | Un'Goro Crater 51.9 49.8 | Ringo
accept A Little Help From My Friends | Un'Goro Crater 51.9 49.8 | Ringo
do Roll the Bones | Un'Goro Crater 36.5 72.3
do Bloodpetal Poison | Un'Goro Crater 48.2 77.1
do Beware of Pterrordax | Un'Goro Crater 43.6 92.7
turnin The Fare of Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin Bloodpetal Poison | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept Toxic Test | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Scent of Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin Toxic Test | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin The Scent of Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept A Better Ingredient | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Bait for Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept Finding the Source | Un'Goro Crater 30.9 50.4 | Krakle
do Finding the Source | Un'Goro Crater 54.0 55.2
turnin Finding the Source | Un'Goro Crater 30.9 50.4 | Krakle
accept The New Springs | Un'Goro Crater 30.9 50.4 | Krakle
do The Apes of Un'Goro | Un'Goro Crater 69.0 17.6
turnin Chasing A-Me 01 #4243 | Un'Goro Crater 67.7 16.8 | A-Me 01
accept Chasing A-Me 01 #4244 | Un'Goro Crater 67.7 16.8 | A-Me 01
turnin Shizzle's Flyer | Un'Goro Crater 44.2 11.6 | Shizzle
turnin Muigin and Larion | Un'Goro Crater 42.9 9.6 | Muigin
accept A Visit to Gregan | Un'Goro Crater 42.9 9.6 | Muigin
turnin Linken's Adventure | Un'Goro Crater 44.7 8.1 | Linken
turnin It's a Secret to Everybody #3845 | Un'Goro Crater 44.7 8.1 | Linken
turnin Roll the Bones | Un'Goro Crater 43.5 7.4 | Spark Nilminer
accept It's a Secret to Everybody #3908 | Un'Goro Crater 44.7 8.1 | Linken
accept It's Dangerous to Go Alone | Un'Goro Crater 44.7 8.1 | Linken
turnin Crystals of Power | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept The Eastern Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept The Northern Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept The Western Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin The Eastern Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin The Northern Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin The Western Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Making Sense of It | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin Making Sense of It | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Crystal Charge | Un'Goro Crater 56.5 12.5 | Northern Crystal Pylon
accept Crystal Restore | Un'Goro Crater 56.5 12.5 | Northern Crystal Pylon
do Crystal Charge | Un'Goro Crater 34.6 22.4
do It's Dangerous to Go Alone | Un'Goro Crater 49.4 49.3
accept Crystal Ward | Un'Goro Crater 23.9 59.2 | Western Crystal Pylon
accept Crystal Yield | Un'Goro Crater 23.9 59.2 | Western Crystal Pylon
do Crystal Restore | Un'Goro Crater 27.5 70.2
do Crystal Ward | Un'Goro Crater 34.6 22.4
do Crystal Yield | Un'Goro Crater 34.6 22.4
turnin Dadanga is Hungry! | Un'Goro Crater 43.6 7.2 | Dadanga
turnin Expedition Salvation | Un'Goro Crater 44.0 7.1 | Williden Marshal
turnin Alien Ecology | Un'Goro Crater 43.9 7.2 | Hol'anyee Marshal
turnin Beware of Pterrordax | Un'Goro Crater 43.6 8.5 | Spraggle Frock
turnin Bloodpetal Sprouts | Un'Goro Crater 42.9 9.6 | Muigin
turnin A Little Help From My Friends | Un'Goro Crater 43.6 8.5 | Spraggle Frock
turnin It's Dangerous to Go Alone | Un'Goro Crater 44.7 8.1 | Linken
turnin Crystal Charge | Un'Goro Crater 56.5 12.5 | Northern Crystal Pylon
turnin Crystal Restore | Un'Goro Crater 56.5 12.5 | Northern Crystal Pylon
accept Crystal Force | Un'Goro Crater 77.2 50.0 | Eastern Crystal Pylon
accept Crystal Spire | Un'Goro Crater 77.2 50.0 | Eastern Crystal Pylon
turnin The Apes of Un'Goro | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Mighty U'cha | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept Thunderhorn the Elder | Un'Goro Crater 50.4 76.1 | Elder Thunderhorn
turnin Thunderhorn the Elder | Un'Goro Crater 50.4 76.1 | Elder Thunderhorn
turnin Crystal Ward | Un'Goro Crater 23.9 59.2 | Western Crystal Pylon
turnin Crystal Yield | Un'Goro Crater 23.9 59.2 | Western Crystal Pylon
do Crystal Force | Un'Goro Crater 34.6 22.4
do Crystal Spire | Un'Goro Crater 34.6 22.4
do The Mighty U'cha | Un'Goro Crater 68.1 12.6
turnin Crystal Force | Un'Goro Crater 77.2 50.0 | Eastern Crystal Pylon
turnin Crystal Spire | Un'Goro Crater 77.2 50.0 | Eastern Crystal Pylon
turnin A Better Ingredient | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin The Bait for Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin The Mighty U'cha | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
do Chasing A-Me 01 #4244 | Searing Gorge 34.7 51.9
turnin Chasing A-Me 01 #4244 | Un'Goro Crater 67.7 16.8 | A-Me 01
accept Chasing A-Me 01 #4245 | Un'Goro Crater 67.7 16.8 | A-Me 01
turnin Chasing A-Me 01 #4245 | Un'Goro Crater 46.4 13.4 | Karna Remtravel
# Turned in outside Un'Goro Crater: on your way out of the zone.
turnin A Visit to Gregan | Feralas 45.1 25.6 | Gregan Brewspewer
turnin It's a Secret to Everybody #3908 | Winterspring 31.3 45.2 | Donova Snowden
turnin Linken's Memory | Felwood 51.4 81.5 | Eridan Bluewind
turnin The New Springs | Winterspring 31.3 45.2 | Donova Snowden
]==] },
{ name = "Un'Goro Crater 52-56 quests (Horde)", faction = "H", text = [==[
# Zone guide for Un'Goro Crater (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Shizzle's Flyer | Un'Goro Crater 44.2 11.6 | Shizzle
accept Chasing A-Me 01 #4243 | Un'Goro Crater 46.4 13.4 | Karna Remtravel
accept A Gnome's Assistance | Un'Goro Crater 44.7 8.1 | Linken
accept Larion and Muigin | Un'Goro Crater 45.5 8.7 | Larion
accept Bloodpetal Zapper | Un'Goro Crater 45.5 8.7 | Larion
accept Roll the Bones | Un'Goro Crater 43.5 7.4 | Spark Nilminer
accept Alien Ecology | Un'Goro Crater 43.9 7.2 | Hol'anyee Marshal
accept Expedition Salvation | Un'Goro Crater 44.0 7.1 | Williden Marshal
accept Beware of Pterrordax | Un'Goro Crater 43.5 8.4 | Beware of Pterrordax
accept Dadanga is Hungry! | Un'Goro Crater 43.6 7.2 | Dadanga
accept Lost! | Un'Goro Crater 43.6 8.5 | Spraggle Frock
turnin A Gnome's Assistance | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Crystals of Power | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Linken's Adventure | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Linken's Memory | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin Linken's Adventure | Un'Goro Crater 44.7 8.1 | Linken
accept It's Dangerous to Go Alone | Un'Goro Crater 44.7 8.1 | Linken
do Crystals of Power | Un'Goro Crater 34.6 22.4
do Shizzle's Flyer | Un'Goro Crater 58.1 33.9
do Expedition Salvation | Un'Goro Crater 68.5 36.5
do Larion and Muigin | Un'Goro Crater 75.0 44.7
do Bloodpetal Zapper | Un'Goro Crater 57.3 61.8
do Dadanga is Hungry! | Un'Goro Crater 57.3 61.8
accept It's a Secret to Everybody #3844 | Un'Goro Crater 63.0 68.6 | A Wrecked Raft
turnin It's a Secret to Everybody #3844 | Un'Goro Crater 63.1 69.1 | A Small Pack
accept It's a Secret to Everybody #3845 | Un'Goro Crater 63.1 69.1 | A Small Pack
accept Bloodpetal Poison | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Fare of Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Apes of Un'Goro | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
do The Fare of Lar'korwi | Un'Goro Crater 68.7 56.7
do It's Dangerous to Go Alone | Un'Goro Crater 49.4 49.3
turnin Lost! | Un'Goro Crater 51.9 49.8 | Ringo
accept A Little Help From My Friends | Un'Goro Crater 51.9 49.8 | Ringo
accept Finding the Source | Un'Goro Crater 30.9 50.4 | Krakle
do Roll the Bones | Un'Goro Crater 36.5 72.3
do Bloodpetal Poison | Un'Goro Crater 48.2 77.1
do Beware of Pterrordax | Un'Goro Crater 43.6 92.7
turnin The Fare of Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin Bloodpetal Poison | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept Toxic Test | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Scent of Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin Toxic Test | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin The Scent of Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept A Better Ingredient | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Bait for Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
do Finding the Source | Un'Goro Crater 54.0 55.2
turnin Finding the Source | Un'Goro Crater 30.9 50.4 | Krakle
accept The New Springs | Un'Goro Crater 30.9 50.4 | Krakle
do The Apes of Un'Goro | Un'Goro Crater 69.0 17.6
turnin Chasing A-Me 01 #4243 | Un'Goro Crater 67.7 16.8 | A-Me 01
accept Chasing A-Me 01 #4244 | Un'Goro Crater 67.7 16.8 | A-Me 01
turnin Larion and Muigin | Un'Goro Crater 45.5 8.7 | Larion
turnin Bloodpetal Zapper | Un'Goro Crater 45.5 8.7 | Larion
turnin Alien Ecology | Un'Goro Crater 43.9 7.2 | Hol'anyee Marshal
turnin It's a Secret to Everybody #3845 | Un'Goro Crater 44.7 8.1 | Linken
turnin It's Dangerous to Go Alone | Un'Goro Crater 44.7 8.1 | Linken
accept It's a Secret to Everybody #3908 | Un'Goro Crater 44.7 8.1 | Linken
accept Marvon's Workshop | Un'Goro Crater 45.5 8.7 | Larion
turnin Expedition Salvation | Un'Goro Crater 44.0 7.1 | Williden Marshal
turnin Dadanga is Hungry! | Un'Goro Crater 43.6 7.2 | Dadanga
turnin A Little Help From My Friends | Un'Goro Crater 43.6 8.5 | Spraggle Frock
turnin Roll the Bones | Un'Goro Crater 43.5 7.4 | Spark Nilminer
turnin Beware of Pterrordax | Un'Goro Crater 43.6 8.5 | Spraggle Frock
turnin Shizzle's Flyer | Un'Goro Crater 44.2 11.6 | Shizzle
turnin Crystals of Power | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept The Eastern Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept The Northern Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept The Western Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin The Eastern Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin The Northern Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin The Western Pylon | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Making Sense of It | Un'Goro Crater 41.9 2.7 | J.D. Collie
turnin Making Sense of It | Un'Goro Crater 41.9 2.7 | J.D. Collie
accept Crystal Charge | Un'Goro Crater 56.5 12.5 | Northern Crystal Pylon
accept Crystal Restore | Un'Goro Crater 56.5 12.5 | Northern Crystal Pylon
do Crystal Charge | Un'Goro Crater 34.6 22.4
accept Crystal Force | Un'Goro Crater 77.2 50.0 | Eastern Crystal Pylon
accept Crystal Spire | Un'Goro Crater 77.2 50.0 | Eastern Crystal Pylon
turnin The Apes of Un'Goro | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept The Mighty U'cha | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
do Crystal Restore | Un'Goro Crater 27.5 70.2
accept Crystal Ward | Un'Goro Crater 23.9 59.2 | Western Crystal Pylon
accept Crystal Yield | Un'Goro Crater 23.9 59.2 | Western Crystal Pylon
do Crystal Force | Un'Goro Crater 34.6 22.4
do Crystal Spire | Un'Goro Crater 34.6 22.4
do Crystal Ward | Un'Goro Crater 34.6 22.4
do Crystal Yield | Un'Goro Crater 34.6 22.4
turnin Crystal Charge | Un'Goro Crater 56.5 12.5 | Northern Crystal Pylon
turnin Crystal Restore | Un'Goro Crater 56.5 12.5 | Northern Crystal Pylon
do The Mighty U'cha | Un'Goro Crater 68.1 12.6
turnin Crystal Force | Un'Goro Crater 77.2 50.0 | Eastern Crystal Pylon
turnin Crystal Spire | Un'Goro Crater 77.2 50.0 | Eastern Crystal Pylon
turnin A Better Ingredient | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin The Bait for Lar'korwi | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin The Mighty U'cha | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
accept Thunderhorn the Elder | Un'Goro Crater 50.4 76.1 | Elder Thunderhorn
turnin Thunderhorn the Elder | Un'Goro Crater 50.4 76.1 | Elder Thunderhorn
turnin Crystal Ward | Un'Goro Crater 23.9 59.2 | Western Crystal Pylon
turnin Crystal Yield | Un'Goro Crater 23.9 59.2 | Western Crystal Pylon
do Chasing A-Me 01 #4244 | Searing Gorge 34.7 51.9
turnin Chasing A-Me 01 #4244 | Un'Goro Crater 67.7 16.8 | A-Me 01
accept Chasing A-Me 01 #4245 | Un'Goro Crater 67.7 16.8 | A-Me 01
turnin Chasing A-Me 01 #4245 | Un'Goro Crater 46.4 13.4 | Karna Remtravel
# Turned in outside Un'Goro Crater: on your way out of the zone.
turnin It's a Secret to Everybody #3908 | Winterspring 31.3 45.2 | Donova Snowden
turnin Marvon's Workshop | The Barrens 62.4 38.7 | Liv Rizzlefix
turnin Linken's Memory | Felwood 51.4 81.5 | Eridan Bluewind
turnin The New Springs | Winterspring 31.3 45.2 | Donova Snowden
]==] },
{ name = "Moonglade 10-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Moonglade (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Great Bear Spirit #5929 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Great Bear Spirit #5929 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Back to Darnassus | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Power over Poison #6125 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept The Principal Source #6122 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Trial of the Lake #29 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Trial of the Lake #29 | Moonglade 36.5 40.1 | Tajarri
accept Trial of the Sea Lion #272 | Moonglade 36.5 40.1 | Tajarri
turnin Trial of the Sea Lion #272 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Aquatic Form #5061 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Festival Dumplings | Moonglade 53.6 35.3 | Valadar Starsong
accept Uncovering Past Secrets | Moonglade 44.9 35.6 | Umber
turnin Uncovering Past Secrets | Moonglade 51.7 45.1 | Rabine Saturna
accept Wasteland | Moonglade 51.7 45.1 | Rabine Saturna
accept Under the Chitin Was... | Moonglade 44.9 35.6 | Umber
turnin Under the Chitin Was... | Moonglade 44.9 35.6 | Umber
turnin Festival Dumplings | Moonglade 53.6 35.3 | Valadar Starsong
accept Cluster Launcher | Moonglade 53.8 35.3 | Fariel Starsong
accept Cluster Rockets | Moonglade 53.8 35.3 | Fariel Starsong
accept Elune's Blessing | Moonglade 53.6 35.3 | Valadar Starsong
accept Elune's Candle | Moonglade 53.6 35.3 | Valadar Starsong
accept Festive Lunar Dresses | Moonglade 53.6 35.3 | Valadar Starsong
accept Festive Lunar Pant Suits | Moonglade 53.6 35.3 | Valadar Starsong
accept Festive Recipes | Moonglade 53.8 35.3 | Fariel Starsong
accept Firework Launcher | Moonglade 53.8 35.3 | Fariel Starsong
accept Large Cluster Rockets | Moonglade 53.8 35.3 | Fariel Starsong
accept Large Rockets | Moonglade 53.8 35.3 | Fariel Starsong
accept Small Rockets | Moonglade 53.8 35.3 | Fariel Starsong
turnin Cluster Launcher | Moonglade 53.8 35.3 | Fariel Starsong
turnin Cluster Rockets | Moonglade 53.8 35.3 | Fariel Starsong
turnin Elune's Blessing | Moonglade 53.6 35.3 | Valadar Starsong
turnin Elune's Candle | Moonglade 53.6 35.3 | Valadar Starsong
turnin Festive Lunar Dresses | Moonglade 53.6 35.3 | Valadar Starsong
turnin Festive Lunar Pant Suits | Moonglade 53.6 35.3 | Valadar Starsong
turnin Festive Recipes | Moonglade 53.8 35.3 | Fariel Starsong
turnin Firework Launcher | Moonglade 53.8 35.3 | Fariel Starsong
turnin Large Cluster Rockets | Moonglade 53.8 35.3 | Fariel Starsong
turnin Large Rockets | Moonglade 53.8 35.3 | Fariel Starsong
turnin Small Rockets | Moonglade 53.8 35.3 | Fariel Starsong
accept A Reliquary of Purity | Moonglade 51.7 45.1 | Rabine Saturna
do A Reliquary of Purity | Silithus 63.2 55.4
turnin A Reliquary of Purity | Moonglade 51.7 45.1 | Rabine Saturna
accept Shards of the Felvine | Moonglade 51.7 45.1 | Rabine Saturna
turnin Shards of the Felvine | Moonglade 51.7 45.1 | Rabine Saturna
accept The Champion Returns | Moonglade 36.2 41.8 | Keeper Remulos
accept The Nightmare Manifests | Moonglade 36.2 41.8 | Keeper Remulos
accept The Nightmare's Corruption | Moonglade 36.2 41.8 | Keeper Remulos
accept Waking Legends | Moonglade 36.2 41.8 | Keeper Remulos
turnin The Nightmare Manifests | Moonglade 36.2 41.8 | Keeper Remulos
turnin Waking Legends | Moonglade 36.2 41.8 | Keeper Remulos
do The Nightmare's Corruption | Feralas 54.4 10.2
turnin The Nightmare's Corruption | Moonglade 36.2 41.8 | Keeper Remulos
# Turned in outside Moonglade: on your way out of the zone.
turnin Back to Darnassus | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
turnin Power over Poison #6125 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
turnin The Principal Source #6122 | Darkshore 37.7 40.7 | Alanndarian Nightsong
turnin Aquatic Form #5061 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
turnin Wasteland | Silithus 81.9 18.9 | Layo Starstrike
turnin The Champion Returns | Tanaris 65.3 50.0 | Anachronos
]==] },
{ name = "Moonglade 10-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Moonglade (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Great Bear Spirit #5930 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Great Bear Spirit #5930 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Back to Thunder Bluff | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Power over Poison #6130 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept The Principal Source #6127 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Trial of the Lake #28 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Trial of the Lake #28 | Moonglade 36.5 40.1 | Tajarri
accept Trial of the Sea Lion #30 | Moonglade 36.5 40.1 | Tajarri
turnin Trial of the Sea Lion #30 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Aquatic Form #31 | Moonglade 56.2 30.6 | Dendrite Starblaze
accept Festival Dumplings | Moonglade 53.6 35.3 | Valadar Starsong
accept Uncovering Past Secrets | Moonglade 44.9 35.6 | Umber
turnin Uncovering Past Secrets | Moonglade 51.7 45.1 | Rabine Saturna
accept Wasteland | Moonglade 51.7 45.1 | Rabine Saturna
accept Under the Chitin Was... | Moonglade 44.9 35.6 | Umber
turnin Under the Chitin Was... | Moonglade 44.9 35.6 | Umber
turnin Festival Dumplings | Moonglade 53.6 35.3 | Valadar Starsong
accept Cluster Launcher | Moonglade 53.8 35.3 | Fariel Starsong
accept Cluster Rockets | Moonglade 53.8 35.3 | Fariel Starsong
accept Elune's Blessing | Moonglade 53.6 35.3 | Valadar Starsong
accept Elune's Candle | Moonglade 53.6 35.3 | Valadar Starsong
accept Festive Lunar Dresses | Moonglade 53.6 35.3 | Valadar Starsong
accept Festive Lunar Pant Suits | Moonglade 53.6 35.3 | Valadar Starsong
accept Festive Recipes | Moonglade 53.8 35.3 | Fariel Starsong
accept Firework Launcher | Moonglade 53.8 35.3 | Fariel Starsong
accept Large Cluster Rockets | Moonglade 53.8 35.3 | Fariel Starsong
accept Large Rockets | Moonglade 53.8 35.3 | Fariel Starsong
accept Small Rockets | Moonglade 53.8 35.3 | Fariel Starsong
turnin Cluster Launcher | Moonglade 53.8 35.3 | Fariel Starsong
turnin Cluster Rockets | Moonglade 53.8 35.3 | Fariel Starsong
turnin Elune's Blessing | Moonglade 53.6 35.3 | Valadar Starsong
turnin Elune's Candle | Moonglade 53.6 35.3 | Valadar Starsong
turnin Festive Lunar Dresses | Moonglade 53.6 35.3 | Valadar Starsong
turnin Festive Lunar Pant Suits | Moonglade 53.6 35.3 | Valadar Starsong
turnin Festive Recipes | Moonglade 53.8 35.3 | Fariel Starsong
turnin Firework Launcher | Moonglade 53.8 35.3 | Fariel Starsong
turnin Large Cluster Rockets | Moonglade 53.8 35.3 | Fariel Starsong
turnin Large Rockets | Moonglade 53.8 35.3 | Fariel Starsong
turnin Small Rockets | Moonglade 53.8 35.3 | Fariel Starsong
accept A Reliquary of Purity | Moonglade 51.7 45.1 | Rabine Saturna
do A Reliquary of Purity | Silithus 63.2 55.4
turnin A Reliquary of Purity | Moonglade 51.7 45.1 | Rabine Saturna
accept Shards of the Felvine | Moonglade 51.7 45.1 | Rabine Saturna
turnin Shards of the Felvine | Moonglade 51.7 45.1 | Rabine Saturna
accept The Champion Returns | Moonglade 36.2 41.8 | Keeper Remulos
accept The Nightmare Manifests | Moonglade 36.2 41.8 | Keeper Remulos
accept The Nightmare's Corruption | Moonglade 36.2 41.8 | Keeper Remulos
accept Waking Legends | Moonglade 36.2 41.8 | Keeper Remulos
turnin The Nightmare Manifests | Moonglade 36.2 41.8 | Keeper Remulos
turnin Waking Legends | Moonglade 36.2 41.8 | Keeper Remulos
do The Nightmare's Corruption | Feralas 54.4 10.2
turnin The Nightmare's Corruption | Moonglade 36.2 41.8 | Keeper Remulos
# Turned in outside Moonglade: on your way out of the zone.
turnin Back to Thunder Bluff | Thunder Bluff 76.5 27.2 | Turak Runetotem
turnin Power over Poison #6130 | Thunder Bluff 76.5 27.2 | Turak Runetotem
turnin The Principal Source #6127 | The Barrens 52.3 31.9 | Tonga Runetotem
turnin Aquatic Form #31 | Thunder Bluff 76.5 27.2 | Turak Runetotem
turnin Wasteland | Silithus 81.9 18.9 | Layo Starstrike
turnin The Champion Returns | Tanaris 65.3 50.0 | Anachronos
]==] },
{ name = "Silithus 57-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Silithus (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Primestone the Elder | Silithus 21.1 10.5 | Elder Primestone
turnin Primestone the Elder | Silithus 21.1 10.5 | Elder Primestone
accept Report to Marshal Bluewall | Silithus 50.7 34.7 | Rifleman Torrig
accept The Twilight Mystery | Silithus 49.7 37.5 | Geologist Larksbane
accept Bladesing the Elder | Silithus 49.0 37.7 | Elder Bladesing
accept Secrets of the Colossus - Ashi | Silithus 49.5 37.3 | Colossus Researcher Nestor
accept Secrets of the Colossus - Regal | Silithus 49.6 37.3 | Colossus Researcher Eazel
accept Secrets of the Colossus - Zora | Silithus 49.5 37.4 | Colossus Researcher Sophia
accept Deadly Desert Venom | Silithus 51.6 38.6 | Beetix Ficklespragg
accept Securing the Supply Lines | Silithus 51.2 38.3 | Windcaller Proudhorn
accept Desert Recipe | Silithus 51.9 39.2 | Calandrath
accept Wanted - Deathclasp, Terror of the Sands | Silithus 51.4 38.3 | Wanted Poster: Deathclasp
turnin Bladesing the Elder | Silithus 49.0 37.7 | Elder Bladesing
do Deadly Desert Venom | Silithus 68.5 42.7
accept The Spirits of Southwind | Silithus 81.9 18.9 | Layo Starstrike
do The Spirits of Southwind | Silithus 64.6 54.2
turnin Deadly Desert Venom | Silithus 51.6 38.6 | Beetix Ficklespragg
accept Noggle's Last Hope | Silithus 51.6 38.6 | Beetix Ficklespragg
turnin Desert Recipe | Silithus 37.9 45.3 | Sandy Cookbook
accept Sharing the Knowledge | Silithus 37.9 45.3 | Sandy Cookbook
turnin Report to Marshal Bluewall | Silithus 33.3 51.1 | Marshal Bluewall
accept Scouring the Desert #9419 | Silithus 33.3 51.1 | Marshal Bluewall
do Scouring the Desert #9419 | Silithus 33.0 50.8
turnin Scouring the Desert #9419 | Silithus 33.3 51.1 | Marshal Bluewall
do Noggle's Last Hope | Silithus 47.7 69.8
do Wanted - Deathclasp, Terror of the Sands | Silithus 45.1 92.3
turnin Sharing the Knowledge | Silithus 51.9 39.2 | Calandrath
turnin Noggle's Last Hope | Silithus 51.6 38.6 | Beetix Ficklespragg
accept Kitchen Assistance | Silithus 51.9 39.2 | Calandrath
accept Noggle's Lost Satchel | Silithus 51.6 38.5 | Noggle Ficklespragg
turnin Kitchen Assistance | Silithus 51.9 39.2 | Calandrath
turnin Wanted - Deathclasp, Terror of the Sands | Silithus 50.8 33.6 | Vish Kozus
accept Secret Communication | Silithus 48.6 37.8 | Bor Wildmane
do Secret Communication | Silithus 25.1 34.0
do The Twilight Mystery | Silithus 22.0 14.5
do Securing the Supply Lines | Silithus 36.5 15.9
turnin Secret Communication | Silithus 48.6 37.8 | Bor Wildmane
turnin The Twilight Mystery | Silithus 49.7 37.5 | Geologist Larksbane
accept The Deserter | Silithus 49.7 37.5 | Geologist Larksbane
accept Encrypted Twilight Texts | Silithus 48.6 37.8 | Bor Wildmane
turnin Securing the Supply Lines | Silithus 51.2 38.3 | Windcaller Proudhorn
accept Stepping Up Security | Silithus 51.2 38.3 | Windcaller Proudhorn
do Encrypted Twilight Texts | Silithus 25.1 34.0
do Stepping Up Security | Silithus 20.0 47.3
turnin Encrypted Twilight Texts | Silithus 48.6 37.8 | Bor Wildmane
turnin Stepping Up Security | Silithus 51.2 38.3 | Windcaller Proudhorn
turnin The Deserter | Silithus 67.2 69.8 | Hermit Ortell
accept The Twilight Lexicon | Silithus 67.2 69.8 | Hermit Ortell
do Noggle's Lost Satchel | Silithus 44.6 91.4
turnin Noggle's Lost Satchel | Silithus 51.6 38.5 | Noggle Ficklespragg
accept A Humble Offering | Silithus 52.0 38.2 | Aurel Goldleaf
turnin A Humble Offering | Silithus 52.0 38.2 | Aurel Goldleaf
do The Twilight Lexicon | Silithus 26.4 36.6
turnin The Twilight Lexicon | Silithus 67.2 69.8 | Hermit Ortell
accept True Believers | Silithus 67.2 69.8 | Hermit Ortell
accept A Terrible Purpose | Silithus 67.2 69.8 | Hermit Ortell
turnin A Terrible Purpose | Silithus 49.2 34.2 | Commander Mar'alith
do True Believers | Silithus 25.1 34.0
turnin True Believers | Silithus 67.2 69.8 | Hermit Ortell
accept Still Believing | Silithus 67.2 69.8 | Hermit Ortell
do Still Believing | Silithus 25.1 34.0
turnin Still Believing | Silithus 67.2 69.8 | Hermit Ortell
turnin The Spirits of Southwind | Silithus 81.9 18.9 | Layo Starstrike
accept Hive in the Tower | Silithus 81.9 18.9 | Layo Starstrike
turnin Hive in the Tower | Silithus 81.9 18.9 | Layo Starstrike
accept Umber, Archivist | Silithus 81.9 18.9 | Layo Starstrike
accept Band of Unending Life | Silithus 52.0 38.2 | Windcaller Yessendra
accept Band of Vaulted Secrets | Silithus 52.0 38.2 | Windcaller Yessendra
accept Band of Veiled Shadows | Silithus 52.0 38.2 | Windcaller Yessendra
accept Blade of Eternal Justice | Silithus 51.1 38.9 | Warden Haro
accept Blade of Vaulted Secrets | Silithus 51.1 38.9 | Warden Haro
accept Bor Wildmane | Silithus 52.0 38.2 | Aurel Goldleaf
accept Bor Wishes to Speak | Silithus 52.0 38.2 | Aurel Goldleaf
accept Cape of Eternal Justice | Silithus 51.8 39.5 | Keyl Swiftclaw
accept Champion's Battlegear | Silithus 51.2 38.9 | Vargus
accept Cloak of Unending Life | Silithus 51.8 39.5 | Keyl Swiftclaw
accept Cloak of Veiled Shadows | Silithus 51.8 39.5 | Keyl Swiftclaw
accept Cloak of the Unseen Path | Silithus 51.8 39.5 | Keyl Swiftclaw
accept Dagger of Veiled Shadows | Silithus 51.1 38.9 | Warden Haro
accept Drape of Unyielding Strength | Silithus 51.8 39.5 | Keyl Swiftclaw
accept Drape of Vaulted Secrets | Silithus 51.8 39.5 | Keyl Swiftclaw
accept Dukes of the Council | Silithus 52.0 38.2 | Aurel Goldleaf
accept Gavel of Infinite Wisdom | Silithus 51.1 38.9 | Warden Haro
accept Kris of Unspoken Names | Silithus 51.1 38.9 | Warden Haro
turnin Band of Unending Life | Silithus 52.0 38.2 | Windcaller Yessendra
turnin Band of Vaulted Secrets | Silithus 52.0 38.2 | Windcaller Yessendra
turnin Band of Veiled Shadows | Silithus 52.0 38.2 | Windcaller Yessendra
turnin Blade of Eternal Justice | Silithus 51.1 38.9 | Warden Haro
turnin Blade of Vaulted Secrets | Silithus 51.1 38.9 | Warden Haro
turnin Cape of Eternal Justice | Silithus 51.8 39.5 | Keyl Swiftclaw
turnin Champion's Battlegear | Silithus 51.2 38.9 | Vargus
turnin Cloak of Unending Life | Silithus 51.8 39.5 | Keyl Swiftclaw
turnin Cloak of Veiled Shadows | Silithus 51.8 39.5 | Keyl Swiftclaw
turnin Cloak of the Unseen Path | Silithus 51.8 39.5 | Keyl Swiftclaw
turnin Dagger of Veiled Shadows | Silithus 51.1 38.9 | Warden Haro
turnin Drape of Unyielding Strength | Silithus 51.8 39.5 | Keyl Swiftclaw
turnin Drape of Vaulted Secrets | Silithus 51.8 39.5 | Keyl Swiftclaw
turnin Dukes of the Council | Silithus 52.0 38.2 | Aurel Goldleaf
turnin Gavel of Infinite Wisdom | Silithus 51.1 38.9 | Warden Haro
turnin Kris of Unspoken Names | Silithus 51.1 38.9 | Warden Haro
accept Lords of the Council | Silithus 52.0 38.2 | Aurel Goldleaf
accept Mace of Unending Life | Silithus 51.1 38.9 | Warden Haro
accept Medallion of Station | Silithus 52.0 38.2 | Aurel Goldleaf
accept Ring of Eternal Justice | Silithus 52.0 38.2 | Windcaller Yessendra
accept Ring of Infinite Wisdom | Silithus 52.0 38.2 | Windcaller Yessendra
accept Ring of Unspoken Names | Silithus 52.0 38.2 | Windcaller Yessendra
accept Scythe of the Unseen Path | Silithus 51.1 38.9 | Warden Haro
accept Shroud of Infinite Wisdom | Silithus 51.8 39.5 | Keyl Swiftclaw
accept Shroud of Unspoken Names | Silithus 51.8 39.5 | Keyl Swiftclaw
accept Sickle of Unyielding Strength | Silithus 51.1 38.9 | Warden Haro
accept Signet of Unyielding Strength | Silithus 52.0 38.2 | Windcaller Yessendra
accept Signet of the Unseen Path | Silithus 52.0 38.2 | Windcaller Yessendra
accept Stalwart's Battlegear | Silithus 51.2 38.9 | Vargus
accept The Perfect Poison | Silithus 52.1 39.1 | Dirk Thunderwood
accept Twilight Ring of Lordship | Silithus 52.0 38.2 | Aurel Goldleaf
accept Veteran's Battlegear | Silithus 51.2 38.9 | Vargus
turnin Lords of the Council | Silithus 52.0 38.2 | Aurel Goldleaf
turnin Mace of Unending Life | Silithus 51.1 38.9 | Warden Haro
turnin Medallion of Station | Silithus 52.0 38.2 | Aurel Goldleaf
turnin Ring of Eternal Justice | Silithus 52.0 38.2 | Windcaller Yessendra
turnin Ring of Infinite Wisdom | Silithus 52.0 38.2 | Windcaller Yessendra
turnin Ring of Unspoken Names | Silithus 52.0 38.2 | Windcaller Yessendra
turnin Scythe of the Unseen Path | Silithus 51.1 38.9 | Warden Haro
turnin Shroud of Infinite Wisdom | Silithus 51.8 39.5 | Keyl Swiftclaw
turnin Shroud of Unspoken Names | Silithus 51.8 39.5 | Keyl Swiftclaw
turnin Sickle of Unyielding Strength | Silithus 51.1 38.9 | Warden Haro
turnin Signet of Unyielding Strength | Silithus 52.0 38.2 | Windcaller Yessendra
turnin Signet of the Unseen Path | Silithus 52.0 38.2 | Windcaller Yessendra
turnin Stalwart's Battlegear | Silithus 51.2 38.9 | Vargus
turnin The Perfect Poison | Silithus 52.1 39.1 | Dirk Thunderwood
turnin Twilight Ring of Lordship | Silithus 52.0 38.2 | Aurel Goldleaf
turnin Veteran's Battlegear | Silithus 51.2 38.9 | Vargus
accept Volunteer's Battlegear | Silithus 51.2 38.9 | Vargus
turnin Bor Wildmane | Silithus 48.6 37.8 | Bor Wildmane
turnin Bor Wishes to Speak | Silithus 48.6 37.8 | Bor Wildmane
accept Abyssal Contacts | Silithus 48.6 37.8 | Bor Wildmane
accept Abyssal Crests | Silithus 48.6 37.8 | Bor Wildmane
accept Abyssal Scepters | Silithus 48.6 37.8 | Bor Wildmane
accept Abyssal Signets | Silithus 48.6 37.8 | Bor Wildmane
accept Allegiance to Cenarion Circle | Silithus 50.0 36.4 | Windcaller Kaldon
accept Anachronos | Silithus 49.4 36.4 | Baristolth of the Shifting Sands
accept Armaments of War #8378 | Silithus 49.7 37.5 | Geologist Larksbane
accept Aurel Goldleaf | Silithus 48.6 37.9 | Huum Wildmane
accept Cenarion Battlegear | Silithus 50.0 36.4 | Windcaller Kaldon
accept Field Duty #8507 | Silithus 50.0 36.4 | Windcaller Kaldon
accept Goldleaf's Discovery | Silithus 48.6 37.9 | Huum Wildmane
accept Only One May Rise | Silithus 49.4 36.4 | Baristolth of the Shifting Sands
accept Scepter of the Council | Silithus 48.6 37.8 | Bor Wildmane
accept Signet of the Dukes | Silithus 48.6 37.8 | Bor Wildmane
accept The Calling | Silithus 49.7 37.5 | Geologist Larksbane
accept The Hand of the Righteous | Silithus 49.4 36.4 | Baristolth of the Shifting Sands
accept The Path of the Righteous | Silithus 49.4 36.4 | Baristolth of the Shifting Sands
turnin Abyssal Contacts | Silithus 48.6 37.8 | Bor Wildmane
turnin Abyssal Crests | Silithus 48.6 37.8 | Bor Wildmane
turnin Abyssal Scepters | Silithus 48.6 37.8 | Bor Wildmane
turnin Abyssal Signets | Silithus 48.6 37.8 | Bor Wildmane
turnin Allegiance to Cenarion Circle | Silithus 50.0 36.4 | Windcaller Kaldon
turnin Armaments of War #8378 | Silithus 49.7 37.5 | Geologist Larksbane
turnin Field Duty #8507 | Silithus 50.0 36.4 | Windcaller Kaldon
turnin Only One May Rise | Silithus 49.4 36.4 | Baristolth of the Shifting Sands
turnin Scepter of the Council | Silithus 48.6 37.8 | Bor Wildmane
turnin Signet of the Dukes | Silithus 48.6 37.8 | Bor Wildmane
turnin The Calling | Silithus 49.7 37.5 | Geologist Larksbane
accept Armaments of War #8376 | Silithus 49.7 37.5 | Geologist Larksbane
accept Twilight Geolords | Silithus 48.6 37.9 | Huum Wildmane
accept Vyral the Vile | Silithus 48.6 37.9 | Huum Wildmane
accept What Tomorrow Brings | Silithus 49.4 36.4 | Baristolth of the Shifting Sands
accept Dearest Natalia | Silithus 49.2 34.2 | Commander Mar'alith
accept Into The Maw of Madness | Silithus 49.2 34.2 | Commander Mar'alith
do The Hand of the Righteous | Silithus 45.7 26.8
do The Path of the Righteous | Silithus 45.7 26.8
turnin Into The Maw of Madness | Silithus 49.2 34.2 | Commander Mar'alith
turnin Armaments of War #8376 | Silithus 49.7 37.5 | Geologist Larksbane
turnin What Tomorrow Brings | Silithus 49.4 36.4 | Baristolth of the Shifting Sands
turnin The Hand of the Righteous | Silithus 49.4 36.4 | Baristolth of the Shifting Sands
turnin The Path of the Righteous | Silithus 49.4 36.4 | Baristolth of the Shifting Sands
accept Armaments of War #8377 | Silithus 49.7 37.5 | Geologist Larksbane
turnin Armaments of War #8377 | Silithus 49.7 37.5 | Geologist Larksbane
accept Armaments of War #8379 | Silithus 49.7 37.5 | Geologist Larksbane
turnin Armaments of War #8379 | Silithus 49.7 37.5 | Geologist Larksbane
accept Armaments of War #8316 | Silithus 49.7 37.5 | Geologist Larksbane
turnin Armaments of War #8316 | Silithus 49.7 37.5 | Geologist Larksbane
accept Armaments of War #8381 | Silithus 49.7 37.5 | Geologist Larksbane
turnin Armaments of War #8381 | Silithus 49.7 37.5 | Geologist Larksbane
accept Armaments of War #8382 | Silithus 49.7 37.5 | Geologist Larksbane
turnin Armaments of War #8382 | Silithus 49.7 37.5 | Geologist Larksbane
turnin Volunteer's Battlegear | Silithus 51.2 38.9 | Vargus
turnin Aurel Goldleaf | Silithus 52.0 38.2 | Aurel Goldleaf
turnin Cenarion Battlegear | Silithus 51.2 38.9 | Vargus
turnin Goldleaf's Discovery | Silithus 52.0 38.2 | Aurel Goldleaf
do Twilight Geolords | Silithus 24.8 38.5
accept Thunderaan the Windseeker | Silithus 21.7 8.6 | Highlord Demitrian
turnin Thunderaan the Windseeker | Silithus 21.7 8.6 | Highlord Demitrian
turnin Twilight Geolords | Silithus 48.6 37.9 | Huum Wildmane
do Vyral the Vile | Silithus 72.4 15.6
turnin Vyral the Vile | Silithus 48.6 37.9 | Huum Wildmane
accept Breaking the Code | Silithus 40.8 88.9 | Frankal Stonebridge
accept Glyph Chasing | Silithus 41.3 88.4 | Rutgar Glyphshaper
accept Unraveling the Mystery | Silithus 41.3 88.4 | Rutgar Glyphshaper
do Dearest Natalia | Silithus 40.6 89.2
turnin Glyph Chasing | Silithus 41.3 88.4 | Rutgar Glyphshaper
accept A Pawn on the Eternal Board | Silithus 28.7 89.1 | Crystalline Tear
accept Treasure of the Timeless One | Silithus 25.9 91.0 | Jonathan the Revelator
turnin Treasure of the Timeless One | Silithus 25.9 91.0 | Jonathan the Revelator
do Breaking the Code | Silithus 24.1 61.7
turnin Breaking the Code | Silithus 40.8 88.9 | Frankal Stonebridge
turnin Unraveling the Mystery | Silithus 49.7 37.5 | Geologist Larksbane
turnin Dearest Natalia | Silithus 49.2 34.2 | Commander Mar'alith
# Turned in outside Silithus: on your way out of the zone.
turnin Umber, Archivist | Moonglade 44.9 35.6 | Umber
turnin Secrets of the Colossus - Ashi | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin Secrets of the Colossus - Regal | Searing Gorge 38.1 27.0 | Overseer Oilfist
turnin Secrets of the Colossus - Zora | Eastern Plaguelands 71.9 48.4 | Lord Maxwell Tyrosus
turnin Anachronos | Tanaris 65.3 50.0 | Anachronos
turnin A Pawn on the Eternal Board | Tanaris 65.3 50.0 | Anachronos
]==] },
{ name = "Silithus 57-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Silithus (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The Twilight Mystery | Silithus 49.7 37.5 | Geologist Larksbane
accept Bladesing the Elder | Silithus 49.0 37.7 | Elder Bladesing
accept Report to General Kirika | Silithus 49.0 36.7 | Scout Bloodfist
accept Secrets of the Colossus - Ashi | Silithus 49.5 37.3 | Colossus Researcher Nestor
accept Secrets of the Colossus - Regal | Silithus 49.6 37.3 | Colossus Researcher Eazel
accept Secrets of the Colossus - Zora | Silithus 49.5 37.4 | Colossus Researcher Sophia
accept Deadly Desert Venom | Silithus 51.6 38.6 | Beetix Ficklespragg
accept Securing the Supply Lines | Silithus 51.2 38.3 | Windcaller Proudhorn
accept Desert Recipe | Silithus 51.9 39.2 | Calandrath
accept Wanted - Deathclasp, Terror of the Sands | Silithus 51.4 38.3 | Wanted Poster: Deathclasp
turnin Bladesing the Elder | Silithus 49.0 37.7 | Elder Bladesing
do Deadly Desert Venom | Silithus 68.5 42.7
accept The Spirits of Southwind | Silithus 81.9 18.9 | Layo Starstrike
do The Spirits of Southwind | Silithus 64.6 54.2
turnin Report to General Kirika | Silithus 50.8 69.5 | General Kirika
accept Scouring the Desert #9422 | Silithus 50.8 69.5 | General Kirika
do Scouring the Desert #9422 | Silithus 50.9 69.3
turnin Scouring the Desert #9422 | Silithus 50.8 69.5 | General Kirika
do Wanted - Deathclasp, Terror of the Sands | Silithus 45.1 92.3
turnin Desert Recipe | Silithus 37.9 45.3 | Sandy Cookbook
accept Sharing the Knowledge | Silithus 37.9 45.3 | Sandy Cookbook
turnin Deadly Desert Venom | Silithus 51.6 38.6 | Beetix Ficklespragg
turnin Sharing the Knowledge | Silithus 51.9 39.2 | Calandrath
accept Kitchen Assistance | Silithus 51.9 39.2 | Calandrath
accept Noggle's Last Hope | Silithus 51.6 38.6 | Beetix Ficklespragg
turnin Kitchen Assistance | Silithus 51.9 39.2 | Calandrath
turnin Wanted - Deathclasp, Terror of the Sands | Silithus 50.8 33.6 | Vish Kozus
do Securing the Supply Lines | Silithus 36.5 15.9
do The Twilight Mystery | Silithus 22.0 14.5
accept Primestone the Elder | Silithus 21.1 10.5 | Elder Primestone
turnin Primestone the Elder | Silithus 21.1 10.5 | Elder Primestone
turnin The Twilight Mystery | Silithus 49.7 37.5 | Geologist Larksbane
accept The Deserter | Silithus 49.7 37.5 | Geologist Larksbane
accept Secret Communication | Silithus 48.6 37.8 | Bor Wildmane
turnin Securing the Supply Lines | Silithus 51.2 38.3 | Windcaller Proudhorn
accept Stepping Up Security | Silithus 51.2 38.3 | Windcaller Proudhorn
do Secret Communication | Silithus 25.1 34.0
do Stepping Up Security | Silithus 20.0 47.3
do Noggle's Last Hope | Silithus 47.7 69.8
turnin The Deserter | Silithus 67.2 69.8 | Hermit Ortell
accept The Twilight Lexicon | Silithus 67.2 69.8 | Hermit Ortell
turnin Stepping Up Security | Silithus 51.2 38.3 | Windcaller Proudhorn
turnin Noggle's Last Hope | Silithus 51.6 38.6 | Beetix Ficklespragg
accept Noggle's Lost Satchel | Silithus 51.6 38.5 | Noggle Ficklespragg
turnin Secret Communication | Silithus 48.6 37.8 | Bor Wildmane
accept Encrypted Twilight Texts | Silithus 48.6 37.8 | Bor Wildmane
do The Twilight Lexicon | Silithus 26.4 36.6
do Encrypted Twilight Texts | Silithus 25.1 34.0
turnin Encrypted Twilight Texts | Silithus 48.6 37.8 | Bor Wildmane
accept A Humble Offering | Silithus 52.0 38.2 | Aurel Goldleaf
turnin A Humble Offering | Silithus 52.0 38.2 | Aurel Goldleaf
turnin The Twilight Lexicon | Silithus 67.2 69.8 | Hermit Ortell
accept True Believers | Silithus 67.2 69.8 | Hermit Ortell
accept A Terrible Purpose | Silithus 67.2 69.8 | Hermit Ortell
do Noggle's Lost Satchel | Silithus 44.6 91.4
do True Believers | Silithus 25.1 34.0
turnin A Terrible Purpose | Silithus 49.2 34.2 | Commander Mar'alith
turnin Noggle's Lost Satchel | Silithus 51.6 38.5 | Noggle Ficklespragg
turnin True Believers | Silithus 67.2 69.8 | Hermit Ortell
accept Still Believing | Silithus 67.2 69.8 | Hermit Ortell
do Still Believing | Silithus 25.1 34.0
turnin Still Believing | Silithus 67.2 69.8 | Hermit Ortell
turnin The Spirits of Southwind | Silithus 81.9 18.9 | Layo Starstrike
accept Hive in the Tower | Silithus 81.9 18.9 | Layo Starstrike
turnin Hive in the Tower | Silithus 81.9 18.9 | Layo Starstrike
accept Umber, Archivist | Silithus 81.9 18.9 | Layo Starstrike
accept Band of Unending Life | Silithus 52.0 38.2 | Windcaller Yessendra
accept Band of Vaulted Secrets | Silithus 52.0 38.2 | Windcaller Yessendra
accept Band of Veiled Shadows | Silithus 52.0 38.2 | Windcaller Yessendra
accept Blade of Vaulted Secrets | Silithus 51.1 38.9 | Warden Haro
accept Bor Wildmane | Silithus 52.0 38.2 | Aurel Goldleaf
accept Bor Wishes to Speak | Silithus 52.0 38.2 | Aurel Goldleaf
accept Champion's Battlegear | Silithus 51.2 38.9 | Vargus
accept Cloak of Unending Life | Silithus 51.8 39.5 | Keyl Swiftclaw
accept Cloak of Veiled Shadows | Silithus 51.8 39.5 | Keyl Swiftclaw
accept Cloak of the Gathering Storm | Silithus 51.8 39.5 | Keyl Swiftclaw
accept Cloak of the Unseen Path | Silithus 51.8 39.5 | Keyl Swiftclaw
accept Dagger of Veiled Shadows | Silithus 51.1 38.9 | Warden Haro
accept Drape of Unyielding Strength | Silithus 51.8 39.5 | Keyl Swiftclaw
accept Drape of Vaulted Secrets | Silithus 51.8 39.5 | Keyl Swiftclaw
accept Dukes of the Council | Silithus 52.0 38.2 | Aurel Goldleaf
accept Gavel of Infinite Wisdom | Silithus 51.1 38.9 | Warden Haro
accept Hammer of the Gathering Storm | Silithus 51.1 38.9 | Warden Haro
accept Kris of Unspoken Names | Silithus 51.1 38.9 | Warden Haro
turnin Band of Unending Life | Silithus 52.0 38.2 | Windcaller Yessendra
turnin Band of Vaulted Secrets | Silithus 52.0 38.2 | Windcaller Yessendra
turnin Band of Veiled Shadows | Silithus 52.0 38.2 | Windcaller Yessendra
turnin Blade of Vaulted Secrets | Silithus 51.1 38.9 | Warden Haro
turnin Champion's Battlegear | Silithus 51.2 38.9 | Vargus
turnin Cloak of Unending Life | Silithus 51.8 39.5 | Keyl Swiftclaw
turnin Cloak of Veiled Shadows | Silithus 51.8 39.5 | Keyl Swiftclaw
turnin Cloak of the Gathering Storm | Silithus 51.8 39.5 | Keyl Swiftclaw
turnin Cloak of the Unseen Path | Silithus 51.8 39.5 | Keyl Swiftclaw
turnin Dagger of Veiled Shadows | Silithus 51.1 38.9 | Warden Haro
turnin Drape of Unyielding Strength | Silithus 51.8 39.5 | Keyl Swiftclaw
turnin Drape of Vaulted Secrets | Silithus 51.8 39.5 | Keyl Swiftclaw
turnin Dukes of the Council | Silithus 52.0 38.2 | Aurel Goldleaf
turnin Gavel of Infinite Wisdom | Silithus 51.1 38.9 | Warden Haro
turnin Hammer of the Gathering Storm | Silithus 51.1 38.9 | Warden Haro
turnin Kris of Unspoken Names | Silithus 51.1 38.9 | Warden Haro
accept Lords of the Council | Silithus 52.0 38.2 | Aurel Goldleaf
accept Mace of Unending Life | Silithus 51.1 38.9 | Warden Haro
accept Medallion of Station | Silithus 52.0 38.2 | Aurel Goldleaf
accept Ring of Infinite Wisdom | Silithus 52.0 38.2 | Windcaller Yessendra
accept Ring of Unspoken Names | Silithus 52.0 38.2 | Windcaller Yessendra
accept Ring of the Gathering Storm | Silithus 52.0 38.2 | Windcaller Yessendra
accept Scythe of the Unseen Path | Silithus 51.1 38.9 | Warden Haro
accept Shroud of Infinite Wisdom | Silithus 51.8 39.5 | Keyl Swiftclaw
accept Shroud of Unspoken Names | Silithus 51.8 39.5 | Keyl Swiftclaw
accept Sickle of Unyielding Strength | Silithus 51.1 38.9 | Warden Haro
accept Signet of Unyielding Strength | Silithus 52.0 38.2 | Windcaller Yessendra
accept Signet of the Unseen Path | Silithus 52.0 38.2 | Windcaller Yessendra
accept Stalwart's Battlegear | Silithus 51.2 38.9 | Vargus
accept The Perfect Poison | Silithus 52.1 39.1 | Dirk Thunderwood
accept Twilight Ring of Lordship | Silithus 52.0 38.2 | Aurel Goldleaf
accept Veteran's Battlegear | Silithus 51.2 38.9 | Vargus
turnin Lords of the Council | Silithus 52.0 38.2 | Aurel Goldleaf
turnin Mace of Unending Life | Silithus 51.1 38.9 | Warden Haro
turnin Medallion of Station | Silithus 52.0 38.2 | Aurel Goldleaf
turnin Ring of Infinite Wisdom | Silithus 52.0 38.2 | Windcaller Yessendra
turnin Ring of Unspoken Names | Silithus 52.0 38.2 | Windcaller Yessendra
turnin Ring of the Gathering Storm | Silithus 52.0 38.2 | Windcaller Yessendra
turnin Scythe of the Unseen Path | Silithus 51.1 38.9 | Warden Haro
turnin Shroud of Infinite Wisdom | Silithus 51.8 39.5 | Keyl Swiftclaw
turnin Shroud of Unspoken Names | Silithus 51.8 39.5 | Keyl Swiftclaw
turnin Sickle of Unyielding Strength | Silithus 51.1 38.9 | Warden Haro
turnin Signet of Unyielding Strength | Silithus 52.0 38.2 | Windcaller Yessendra
turnin Signet of the Unseen Path | Silithus 52.0 38.2 | Windcaller Yessendra
turnin Stalwart's Battlegear | Silithus 51.2 38.9 | Vargus
turnin The Perfect Poison | Silithus 52.1 39.1 | Dirk Thunderwood
turnin Twilight Ring of Lordship | Silithus 52.0 38.2 | Aurel Goldleaf
turnin Veteran's Battlegear | Silithus 51.2 38.9 | Vargus
accept Volunteer's Battlegear | Silithus 51.2 38.9 | Vargus
turnin Bor Wildmane | Silithus 48.6 37.8 | Bor Wildmane
turnin Bor Wishes to Speak | Silithus 48.6 37.8 | Bor Wildmane
accept Abyssal Contacts | Silithus 48.6 37.8 | Bor Wildmane
accept Abyssal Crests | Silithus 48.6 37.8 | Bor Wildmane
accept Abyssal Scepters | Silithus 48.6 37.8 | Bor Wildmane
accept Abyssal Signets | Silithus 48.6 37.8 | Bor Wildmane
accept Allegiance to Cenarion Circle | Silithus 50.0 36.4 | Windcaller Kaldon
accept Anachronos | Silithus 49.4 36.4 | Baristolth of the Shifting Sands
accept Armaments of War #8378 | Silithus 49.7 37.5 | Geologist Larksbane
accept Aurel Goldleaf | Silithus 48.6 37.9 | Huum Wildmane
accept Cenarion Battlegear | Silithus 50.0 36.4 | Windcaller Kaldon
accept Field Duty #8731 | Silithus 50.0 36.4 | Windcaller Kaldon
accept Goldleaf's Discovery | Silithus 48.6 37.9 | Huum Wildmane
accept Only One May Rise | Silithus 49.4 36.4 | Baristolth of the Shifting Sands
accept Scepter of the Council | Silithus 48.6 37.8 | Bor Wildmane
accept Signet of the Dukes | Silithus 48.6 37.8 | Bor Wildmane
accept The Calling | Silithus 49.7 37.5 | Geologist Larksbane
accept The Hand of the Righteous | Silithus 49.4 36.4 | Baristolth of the Shifting Sands
accept The Path of the Righteous | Silithus 49.4 36.4 | Baristolth of the Shifting Sands
turnin Abyssal Contacts | Silithus 48.6 37.8 | Bor Wildmane
turnin Abyssal Crests | Silithus 48.6 37.8 | Bor Wildmane
turnin Abyssal Scepters | Silithus 48.6 37.8 | Bor Wildmane
turnin Abyssal Signets | Silithus 48.6 37.8 | Bor Wildmane
turnin Allegiance to Cenarion Circle | Silithus 50.0 36.4 | Windcaller Kaldon
turnin Armaments of War #8378 | Silithus 49.7 37.5 | Geologist Larksbane
turnin Field Duty #8731 | Silithus 50.0 36.4 | Windcaller Kaldon
turnin Only One May Rise | Silithus 49.4 36.4 | Baristolth of the Shifting Sands
turnin Scepter of the Council | Silithus 48.6 37.8 | Bor Wildmane
turnin Signet of the Dukes | Silithus 48.6 37.8 | Bor Wildmane
turnin The Calling | Silithus 49.7 37.5 | Geologist Larksbane
accept Armaments of War #8377 | Silithus 49.7 37.5 | Geologist Larksbane
accept Twilight Geolords | Silithus 48.6 37.9 | Huum Wildmane
accept Vyral the Vile | Silithus 48.6 37.9 | Huum Wildmane
accept What Tomorrow Brings | Silithus 49.4 36.4 | Baristolth of the Shifting Sands
accept Dearest Natalia | Silithus 49.2 34.2 | Commander Mar'alith
accept Into The Maw of Madness | Silithus 49.2 34.2 | Commander Mar'alith
do The Hand of the Righteous | Silithus 45.7 26.8
do The Path of the Righteous | Silithus 45.7 26.8
turnin Into The Maw of Madness | Silithus 49.2 34.2 | Commander Mar'alith
turnin Armaments of War #8377 | Silithus 49.7 37.5 | Geologist Larksbane
turnin What Tomorrow Brings | Silithus 49.4 36.4 | Baristolth of the Shifting Sands
turnin The Hand of the Righteous | Silithus 49.4 36.4 | Baristolth of the Shifting Sands
turnin The Path of the Righteous | Silithus 49.4 36.4 | Baristolth of the Shifting Sands
accept Armaments of War #8379 | Silithus 49.7 37.5 | Geologist Larksbane
turnin Armaments of War #8379 | Silithus 49.7 37.5 | Geologist Larksbane
accept Armaments of War #8316 | Silithus 49.7 37.5 | Geologist Larksbane
turnin Armaments of War #8316 | Silithus 49.7 37.5 | Geologist Larksbane
accept Armaments of War #8380 | Silithus 49.7 37.5 | Geologist Larksbane
turnin Armaments of War #8380 | Silithus 49.7 37.5 | Geologist Larksbane
accept Armaments of War #8381 | Silithus 49.7 37.5 | Geologist Larksbane
turnin Armaments of War #8381 | Silithus 49.7 37.5 | Geologist Larksbane
accept Armaments of War #8382 | Silithus 49.7 37.5 | Geologist Larksbane
turnin Armaments of War #8382 | Silithus 49.7 37.5 | Geologist Larksbane
turnin Volunteer's Battlegear | Silithus 51.2 38.9 | Vargus
turnin Aurel Goldleaf | Silithus 52.0 38.2 | Aurel Goldleaf
turnin Cenarion Battlegear | Silithus 51.2 38.9 | Vargus
turnin Goldleaf's Discovery | Silithus 52.0 38.2 | Aurel Goldleaf
do Twilight Geolords | Silithus 24.8 38.5
accept Thunderaan the Windseeker | Silithus 21.7 8.6 | Highlord Demitrian
turnin Thunderaan the Windseeker | Silithus 21.7 8.6 | Highlord Demitrian
turnin Twilight Geolords | Silithus 48.6 37.9 | Huum Wildmane
accept Field Duty Papers | Silithus 52.2 68.4 | Krug Skullsplit
turnin Field Duty Papers | Silithus 52.2 68.4 | Krug Skullsplit
accept Breaking the Code | Silithus 40.8 88.9 | Frankal Stonebridge
accept Glyph Chasing | Silithus 41.3 88.4 | Rutgar Glyphshaper
accept Unraveling the Mystery | Silithus 41.3 88.4 | Rutgar Glyphshaper
do Dearest Natalia | Silithus 40.6 89.2
turnin Glyph Chasing | Silithus 41.3 88.4 | Rutgar Glyphshaper
accept A Pawn on the Eternal Board | Silithus 28.7 89.1 | Crystalline Tear
accept Treasure of the Timeless One | Silithus 25.9 91.0 | Jonathan the Revelator
turnin Treasure of the Timeless One | Silithus 25.9 91.0 | Jonathan the Revelator
do Breaking the Code | Silithus 24.1 61.7
turnin Breaking the Code | Silithus 40.8 88.9 | Frankal Stonebridge
turnin Unraveling the Mystery | Silithus 49.7 37.5 | Geologist Larksbane
turnin Dearest Natalia | Silithus 49.2 34.2 | Commander Mar'alith
do Vyral the Vile | Silithus 72.4 15.6
turnin Vyral the Vile | Silithus 48.6 37.9 | Huum Wildmane
# Turned in outside Silithus: on your way out of the zone.
turnin Umber, Archivist | Moonglade 44.9 35.6 | Umber
turnin Secrets of the Colossus - Ashi | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin Secrets of the Colossus - Regal | Searing Gorge 38.1 27.0 | Overseer Oilfist
turnin Secrets of the Colossus - Zora | Eastern Plaguelands 71.9 48.4 | Lord Maxwell Tyrosus
turnin Anachronos | Tanaris 65.3 50.0 | Anachronos
turnin A Pawn on the Eternal Board | Tanaris 65.3 50.0 | Anachronos
]==] },
{ name = "Winterspring 52-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Winterspring (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Duke Nicholas Zverenhoff | Winterspring 61.4 39.0 | Gregor Greystone
accept The Everlook Report #6028 | Winterspring 61.4 39.0 | Gregor Greystone
accept Chillwind Horns | Winterspring 61.6 38.6 | Felnok Steelspring
accept Sister Pamela | Winterspring 61.3 39.0 | Jessica Redpath
accept Are We There, Yeti? #3783 | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Trouble in Winterspring! | Winterspring 60.7 38.2 | Meggi Peppinrocker
do Are We There, Yeti? #3783 | Winterspring 49.0 46.8
turnin Trouble in Winterspring! | Winterspring 31.3 45.2 | Donova Snowden
accept The Videre Elixir #3909 | Winterspring 31.3 45.2 | Donova Snowden
accept Falling to Corruption | Winterspring 31.3 45.2 | Donova Snowden
accept Strange Sources | Winterspring 31.3 45.2 | Donova Snowden
accept Threat of the Winterfall | Winterspring 31.3 45.2 | Donova Snowden
accept Toxic Horrors | Winterspring 31.3 45.2 | Donova Snowden
accept Words of the High Chief | Winterspring 31.3 45.2 | Donova Snowden
do Threat of the Winterfall | Winterspring 30.9 36.7
turnin The Videre Elixir #3909 | Winterspring 31.3 45.2 | Donova Snowden
turnin Threat of the Winterfall | Winterspring 31.3 45.2 | Donova Snowden
accept Meet at the Grave | Winterspring 31.3 45.2 | Donova Snowden
accept The Ruins of Kel'Theril | Winterspring 52.0 30.4 | Wynd Nightchaser
accept Enraged Wildkin #4861 | Winterspring 52.1 30.4 | Jaron Stoneshaper
turnin The Ruins of Kel'Theril | Winterspring 52.1 30.4 | Jaron Stoneshaper
accept Troubled Spirits of Kel'Theril | Winterspring 52.1 30.4 | Jaron Stoneshaper
do Troubled Spirits of Kel'Theril | Winterspring 55.1 43.0
do Chillwind Horns | Winterspring 68.5 52.8
turnin Enraged Wildkin #4861 | Winterspring 59.0 59.8 | Damaged Crate
accept Enraged Wildkin #4863 | Winterspring 59.0 59.8 | Damaged Crate
turnin Enraged Wildkin #4863 | Winterspring 61.4 60.7 | Jaron's Wagon
accept Enraged Wildkin #4864 | Winterspring 61.4 60.7 | Jaron's Wagon
do Enraged Wildkin #4864 | Winterspring 61.4 60.7
accept Remorseful Highborne | Winterspring 56.1 44.4 | Remorseful Highborne
accept Brightspear the Elder | Winterspring 55.6 43.6 | Elder Brightspear
turnin Brightspear the Elder | Winterspring 55.6 43.6 | Elder Brightspear
turnin Are We There, Yeti? #3783 | Winterspring 60.9 37.6 | Umi Rumplesnicker
turnin Chillwind Horns | Winterspring 61.6 38.6 | Felnok Steelspring
accept Return to Tinkee | Winterspring 61.6 38.6 | Felnok Steelspring
accept Are We There, Yeti? #977 | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Corruption | Winterspring 61.3 37.2 | Seril Scourgebane
accept Past Endeavors | Winterspring 61.9 38.4 | Storm Shadowhoof
accept Stonespire the Elder | Winterspring 61.4 37.8 | Elder Stonespire
do Are We There, Yeti? #977 | Winterspring 70.2 38.8
turnin Stonespire the Elder | Winterspring 61.4 37.8 | Elder Stonespire
turnin Are We There, Yeti? #977 | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Are We There, Yeti? #5163 | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Snakestone of the Shadow Huntress | Winterspring 61.3 37.1 | Kilram
accept Sweet Serenity | Winterspring 61.3 37.1 | Lilith the Lithe
do Are We There, Yeti? #5163 | Winterspring 61.5 38.6
turnin Snakestone of the Shadow Huntress | Winterspring 61.3 37.1 | Kilram
turnin Sweet Serenity | Winterspring 61.3 37.1 | Lilith the Lithe
turnin Are We There, Yeti? #5163 | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept A Little Luck | Winterspring 61.1 38.4 | Harlo Wigglesworth
accept A Yeti of Your Own | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Fiery Plate Gauntlets | Winterspring 61.0 38.8 | Malyfous Darkhammer
accept Luck Be With You | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
turnin A Little Luck | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
turnin A Yeti of Your Own | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Making Amends | Winterspring 59.8 39.7 | Bronn Fitzwrench
accept Drakefire Amulet | Winterspring 54.6 51.2 | Haleh
turnin Drakefire Amulet | Winterspring 54.6 51.2 | Haleh
accept Guardians of the Altar | Winterspring 63.1 59.5 | Ranshalla
do Luck Be With You | Winterspring 65.7 69.3
accept Lorax's Tale | Winterspring 63.8 73.8 | Lorax
turnin Lorax's Tale | Winterspring 63.8 73.8 | Lorax
accept The Demon Forge | Winterspring 63.8 73.8 | Lorax
turnin The Demon Forge | Winterspring 63.8 73.8 | Lorax
turnin Past Endeavors | Winterspring 61.9 38.4 | Storm Shadowhoof
turnin Corruption | Winterspring 61.3 37.2 | Seril Scourgebane
turnin Luck Be With You | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Cache of Mau'ari | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
turnin Cache of Mau'ari | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Chillwind E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Frostmaul E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Frostsaber E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Ice Thistle E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
do Ice Thistle E'ko | Winterspring 67.5 41.8
turnin Ice Thistle E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Shardtooth E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
do Shardtooth E'ko | Winterspring 69.0 48.3
do Chillwind E'ko | Winterspring 68.5 52.8
turnin Shardtooth E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
turnin Chillwind E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Wildkin E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Winterfall E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
do Winterfall E'ko | Winterspring 65.2 37.8
turnin Winterfall E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Leggings of Arcana | Winterspring 61.0 38.8 | Malyfous's Catalogue
turnin Leggings of Arcana | Winterspring 61.0 38.8 | Malyfous Darkhammer
accept Breastplate of Bloodthirst | Winterspring 61.0 38.8 | Malyfous's Catalogue
turnin Breastplate of Bloodthirst | Winterspring 61.0 38.8 | Malyfous Darkhammer
accept Cap of the Scarlet Savant | Winterspring 61.0 38.8 | Malyfous's Catalogue
do Wildkin E'ko | Winterspring 61.2 29.8
turnin Enraged Wildkin #4864 | Winterspring 52.1 30.4 | Jaron Stoneshaper
turnin Remorseful Highborne | Winterspring 52.0 30.4 | Wynd Nightchaser
accept The Crystal of Zin-Malor | Winterspring 52.0 30.4 | Wynd Nightchaser
turnin Wildkin E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Enraged Wildkin #6604 | Winterspring 61.1 38.4 | Harlo Wigglesworth
turnin Enraged Wildkin #6604 | Winterspring 52.1 30.4 | Jaron Stoneshaper
do Frostsaber E'ko | Winterspring 54.6 10.7
accept Frostsaber Provisions | Winterspring 49.9 9.8 | Rivern Frostwind
accept Rampaging Giants | Winterspring 49.9 9.8 | Rivern Frostwind
turnin Frostsaber E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
do Frostsaber Provisions | Winterspring 69.0 48.3
accept Wrath of the Blue Flight #5161 | Winterspring 54.6 51.2 | Haleh
turnin Wrath of the Blue Flight #5161 | Winterspring 54.6 51.2 | Haleh
accept Wrath of the Blue Flight #5162 | Winterspring 54.6 51.2 | Haleh
do Frostmaul E'ko | Winterspring 65.7 69.3
do Rampaging Giants | Winterspring 65.7 69.3
turnin Frostsaber Provisions | Winterspring 49.9 9.8 | Rivern Frostwind
turnin Rampaging Giants | Winterspring 49.9 9.8 | Rivern Frostwind
accept Winterfall Intrusion | Winterspring 49.9 9.8 | Rivern Frostwind
accept Winterfall Activity | Winterspring 27.7 34.5 | Salfa
do Winterfall Intrusion | Winterspring 67.5 39.8
do Winterfall Activity | Winterspring 67.5 39.8
turnin Winterfall Intrusion | Winterspring 49.9 9.8 | Rivern Frostwind
turnin Winterfall Activity | Winterspring 27.7 34.5 | Salfa
accept Beads for Salfa | Winterspring 27.7 34.5 | Salfa
do Beads for Salfa | Winterspring 65.2 37.8
turnin Beads for Salfa | Winterspring 27.7 34.5 | Salfa
do Toxic Horrors | Felwood 49.1 26.6
do Fiery Plate Gauntlets | Un'Goro Crater 49.4 47.8
do Making Amends | Arathi Highlands 25.6 28.5
do Cap of the Scarlet Savant | Feralas 74.2 61.8
turnin Toxic Horrors | Winterspring 31.3 45.2 | Donova Snowden
accept Winterfall Runners | Winterspring 31.3 45.2 | Donova Snowden
turnin Making Amends | Winterspring 59.8 39.7 | Bronn Fitzwrench
do Winterfall Runners | Felwood 60.2 5.8
turnin Winterfall Runners | Winterspring 31.3 45.2 | Donova Snowden
accept High Chief Winterfall | Winterspring 31.3 45.2 | Donova Snowden
do High Chief Winterfall | Winterspring 69.6 38.3
turnin Strange Sources | Winterspring 31.3 45.2 | Donova Snowden
turnin High Chief Winterfall | Winterspring 31.3 45.2 | Donova Snowden
turnin Cap of the Scarlet Savant | Winterspring 61.0 38.8 | Malyfous Darkhammer
turnin Fiery Plate Gauntlets | Winterspring 61.0 38.8 | Malyfous Darkhammer
turnin Frostmaul E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Tinkee Steamboil | Winterspring 61.6 38.6 | Felnok Steelspring
# Turned in outside Winterspring: on your way out of the zone.
turnin Duke Nicholas Zverenhoff | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin The Everlook Report #6028 | Western Plaguelands 43.0 83.6 | Argent Officer Pureheart
turnin Meet at the Grave | Tanaris 53.9 23.3 | Gaeriyan
turnin Return to Tinkee | Burning Steppes 65.2 24.0 | Tinkee Steamboil
turnin Sister Pamela | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
turnin Falling to Corruption | Felwood 60.2 5.8 | Deadwood Cauldron
turnin Troubled Spirits of Kel'Theril | Eastern Plaguelands 46.5 16.0 | Aurora Skycaller
turnin The Crystal of Zin-Malor | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
turnin Words of the High Chief | Felwood 51.1 81.8 | Kelek Skykeeper
turnin Guardians of the Altar | Teldrassil 55.5 92.0 | Erelas Ambersky
turnin Wrath of the Blue Flight #5162 | Western Plaguelands 39.4 66.8 | Jeziba
turnin Tinkee Steamboil | Burning Steppes 65.2 24.0 | Tinkee Steamboil
]==] },
{ name = "Winterspring 52-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Winterspring (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Duke Nicholas Zverenhoff | Winterspring 61.4 39.0 | Gregor Greystone
accept The Everlook Report #6029 | Winterspring 61.4 39.0 | Gregor Greystone
accept A Strange One | Winterspring 61.1 38.4 | Harlo Wigglesworth
accept Chillwind Horns | Winterspring 61.6 38.6 | Felnok Steelspring
accept Sister Pamela | Winterspring 61.3 39.0 | Jessica Redpath
accept Are We There, Yeti? #3783 | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Trouble in Winterspring! | Winterspring 60.7 38.2 | Meggi Peppinrocker
do Are We There, Yeti? #3783 | Winterspring 49.0 46.8
turnin Trouble in Winterspring! | Winterspring 31.3 45.2 | Donova Snowden
accept The Videre Elixir #3909 | Winterspring 31.3 45.2 | Donova Snowden
accept Falling to Corruption | Winterspring 31.3 45.2 | Donova Snowden
accept Strange Sources | Winterspring 31.3 45.2 | Donova Snowden
accept Threat of the Winterfall | Winterspring 31.3 45.2 | Donova Snowden
accept Toxic Horrors | Winterspring 31.3 45.2 | Donova Snowden
accept Words of the High Chief | Winterspring 31.3 45.2 | Donova Snowden
do Threat of the Winterfall | Winterspring 30.9 36.7
turnin The Videre Elixir #3909 | Winterspring 31.3 45.2 | Donova Snowden
turnin Threat of the Winterfall | Winterspring 31.3 45.2 | Donova Snowden
accept Meet at the Grave | Winterspring 31.3 45.2 | Donova Snowden
turnin Are We There, Yeti? #3783 | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Ursius of the Shardtooth | Winterspring 61.9 38.4 | Storm Shadowhoof
accept Are We There, Yeti? #977 | Winterspring 60.9 37.6 | Umi Rumplesnicker
do Are We There, Yeti? #977 | Winterspring 70.2 38.8
do Chillwind Horns | Winterspring 68.5 52.8
turnin Are We There, Yeti? #977 | Winterspring 60.9 37.6 | Umi Rumplesnicker
turnin Chillwind Horns | Winterspring 61.6 38.6 | Felnok Steelspring
accept Return to Tinkee | Winterspring 61.6 38.6 | Felnok Steelspring
accept Are We There, Yeti? #5163 | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Corruption | Winterspring 61.3 37.2 | Seril Scourgebane
accept Stonespire the Elder | Winterspring 61.4 37.8 | Elder Stonespire
do Are We There, Yeti? #5163 | Winterspring 61.5 38.6
accept Snakestone of the Shadow Huntress | Winterspring 61.3 37.1 | Kilram
accept Sweet Serenity | Winterspring 61.3 37.1 | Lilith the Lithe
do Ursius of the Shardtooth | Winterspring 64.0 24.1
turnin Ursius of the Shardtooth | Winterspring 61.9 38.4 | Storm Shadowhoof
accept Brumeran of the Chillwind | Winterspring 61.9 38.4 | Storm Shadowhoof
do Brumeran of the Chillwind | Winterspring 62.5 57.9
turnin Are We There, Yeti? #5163 | Winterspring 60.9 37.6 | Umi Rumplesnicker
turnin Brumeran of the Chillwind | Winterspring 61.9 38.4 | Storm Shadowhoof
accept Shy-Rotam | Winterspring 61.9 38.4 | Storm Shadowhoof
turnin Shy-Rotam | Winterspring 61.9 38.4 | Storm Shadowhoof
accept Past Endeavors | Winterspring 61.9 38.4 | Storm Shadowhoof
accept A Little Luck | Winterspring 61.1 38.4 | Harlo Wigglesworth
accept A Yeti of Your Own | Winterspring 60.9 37.6 | Umi Rumplesnicker
accept Fiery Plate Gauntlets | Winterspring 61.0 38.8 | Malyfous Darkhammer
accept Luck Be With You | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
do Luck Be With You | Winterspring 65.7 69.3
turnin Stonespire the Elder | Winterspring 61.4 37.8 | Elder Stonespire
turnin Corruption | Winterspring 61.3 37.2 | Seril Scourgebane
turnin Luck Be With You | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Cache of Mau'ari | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Making Amends | Winterspring 59.8 39.7 | Bronn Fitzwrench
accept Brightspear the Elder | Winterspring 55.6 43.6 | Elder Brightspear
turnin Brightspear the Elder | Winterspring 55.6 43.6 | Elder Brightspear
turnin Snakestone of the Shadow Huntress | Winterspring 61.3 37.1 | Kilram
turnin Sweet Serenity | Winterspring 61.3 37.1 | Lilith the Lithe
turnin Past Endeavors | Winterspring 61.9 38.4 | Storm Shadowhoof
turnin A Little Luck | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
turnin A Yeti of Your Own | Winterspring 60.9 37.6 | Umi Rumplesnicker
turnin Cache of Mau'ari | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Chillwind E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Frostmaul E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Frostsaber E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Ice Thistle E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Shardtooth E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Wildkin E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Winterfall E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
do Winterfall E'ko | Winterspring 65.2 37.8
do Ice Thistle E'ko | Winterspring 67.5 41.8
do Wildkin E'ko | Winterspring 61.2 29.8
turnin Wildkin E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
do Shardtooth E'ko | Winterspring 69.0 48.3
do Chillwind E'ko | Winterspring 68.5 52.8
do Frostmaul E'ko | Winterspring 65.7 69.3
accept Lorax's Tale | Winterspring 63.8 73.8 | Lorax
turnin Lorax's Tale | Winterspring 63.8 73.8 | Lorax
accept The Demon Forge | Winterspring 63.8 73.8 | Lorax
turnin The Demon Forge | Winterspring 63.8 73.8 | Lorax
turnin Chillwind E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
turnin Frostmaul E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Leggings of Arcana | Winterspring 61.0 38.8 | Malyfous's Catalogue
accept Breastplate of Bloodthirst | Winterspring 61.0 38.8 | Malyfous's Catalogue
accept Cap of the Scarlet Savant | Winterspring 61.0 38.8 | Malyfous's Catalogue
turnin Leggings of Arcana | Winterspring 61.0 38.8 | Malyfous Darkhammer
turnin Breastplate of Bloodthirst | Winterspring 61.0 38.8 | Malyfous Darkhammer
accept Wrath of the Blue Flight #5161 | Winterspring 54.6 51.2 | Haleh
turnin Wrath of the Blue Flight #5161 | Winterspring 54.6 51.2 | Haleh
accept Wrath of the Blue Flight #5162 | Winterspring 54.6 51.2 | Haleh
accept Winterfall Activity | Winterspring 27.7 34.5 | Salfa
do Frostsaber E'ko | Winterspring 54.6 10.7
do Winterfall Activity | Winterspring 67.5 39.8
turnin Winterfall Activity | Winterspring 27.7 34.5 | Salfa
accept Beads for Salfa | Winterspring 27.7 34.5 | Salfa
do Beads for Salfa | Winterspring 65.2 37.8
turnin Beads for Salfa | Winterspring 27.7 34.5 | Salfa
do Toxic Horrors | Felwood 49.1 26.6
do Fiery Plate Gauntlets | Un'Goro Crater 49.4 47.8
do Making Amends | Arathi Highlands 25.6 28.5
do Cap of the Scarlet Savant | Feralas 74.2 61.8
turnin Toxic Horrors | Winterspring 31.3 45.2 | Donova Snowden
accept Winterfall Runners | Winterspring 31.3 45.2 | Donova Snowden
turnin Making Amends | Winterspring 59.8 39.7 | Bronn Fitzwrench
do Winterfall Runners | Felwood 60.2 5.8
turnin Winterfall Runners | Winterspring 31.3 45.2 | Donova Snowden
accept High Chief Winterfall | Winterspring 31.3 45.2 | Donova Snowden
do High Chief Winterfall | Winterspring 69.6 38.3
turnin Strange Sources | Winterspring 31.3 45.2 | Donova Snowden
turnin High Chief Winterfall | Winterspring 31.3 45.2 | Donova Snowden
turnin Cap of the Scarlet Savant | Winterspring 61.0 38.8 | Malyfous Darkhammer
turnin Fiery Plate Gauntlets | Winterspring 61.0 38.8 | Malyfous Darkhammer
turnin Shardtooth E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
turnin Ice Thistle E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
turnin Winterfall E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
turnin Frostsaber E'ko | Winterspring 61.9 38.3 | Witch Doctor Mau'ari
accept Tinkee Steamboil | Winterspring 61.6 38.6 | Felnok Steelspring
# Turned in outside Winterspring: on your way out of the zone.
turnin Duke Nicholas Zverenhoff | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
turnin The Everlook Report #6029 | Tirisfal Glades 83.2 68.4 | Argent Officer Garush
turnin Meet at the Grave | Tanaris 53.9 23.3 | Gaeriyan
turnin A Strange One | Felwood 34.2 52.3 | Winna Hazzard
turnin Return to Tinkee | Burning Steppes 65.2 24.0 | Tinkee Steamboil
turnin Sister Pamela | Eastern Plaguelands 31.2 78.0 | Pamela Redpath
turnin Falling to Corruption | Felwood 60.2 5.8 | Deadwood Cauldron
turnin Words of the High Chief | Felwood 51.1 81.8 | Kelek Skykeeper
turnin Wrath of the Blue Flight #5162 | Western Plaguelands 39.4 66.8 | Jeziba
turnin Tinkee Steamboil | Burning Steppes 65.2 24.0 | Tinkee Steamboil
]==] },
{ name = "Stormwind City 10-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Stormwind City (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Stormwind Library | Stormwind City 75.0 30.1 | Donyal Tovald
turnin Stormwind Library | Stormwind City 75.0 30.1 | Donyal Tovald
accept Harlan Needs a Resupply | Stormwind City 62.3 68.0 | Harlan Bagley
turnin Harlan Needs a Resupply | Stormwind City 58.1 67.5 | Rema Schneider
accept Package for Thurman | Stormwind City 58.1 67.5 | Rema Schneider
accept Wine Shop Advert | Stormwind City 63.8 73.6 | Renato Gallina
accept Investigate the Scourge of Stormwind | Stormwind City 69.0 82.8 | Lieutenant Orrin
turnin Wine Shop Advert | Stormwind City 60.3 76.8 | Suzetta Gallina
turnin Package for Thurman | Stormwind City 52.6 83.4 | Thurman Schneider
do Investigate the Scourge of Stormwind | Elwynn Forest 34.0 55.6
turnin Investigate the Scourge of Stormwind | Stormwind City 69.0 82.8 | Lieutenant Orrin
accept Snatch and Grab | Stormwind City 78.3 70.7 | Master Mathias Shaw
accept Dungar Longdrink | Stormwind City 77.2 61.0 | Osric Strang
accept Bartleby the Drunk | Stormwind City 77.1 53.3 | Harry Burlguard
turnin Bartleby the Drunk | Stormwind City 76.8 52.6 | Bartleby
accept Beat Bartleby | Stormwind City 76.8 52.6 | Bartleby
turnin Beat Bartleby | Stormwind City 76.8 52.6 | Bartleby
accept Bartleby's Mug | Stormwind City 76.8 52.6 | Bartleby
turnin Bartleby's Mug | Stormwind City 77.1 53.3 | Harry Burlguard
accept Marshal Haggard | Stormwind City 77.1 53.3 | Harry Burlguard
accept The Hunter's Path #6722 | Stormwind City 67.4 36.2 | Einris Brightspear
accept Stormpike's Delivery | Stormwind City 59.7 33.8 | Grimand Elmore
accept Humble Beginnings | Stormwind City 57.7 47.9 | Baros Alexston
accept Returning Home #5631 | Stormwind City 49.5 45.2 | Brother Joshua
accept Desperate Prayer #5638 | Stormwind City 35.7 63.2 | Nara Meideros
accept Surena Caledon | Stormwind City 39.2 85.2 | Gakin the Darkbinder
accept Mirror Lake | Stormwind City 49.6 85.8 | Jennea Cannon
turnin Mirror Lake | Stormwind City 49.6 85.8 | Jennea Cannon
turnin Dungar Longdrink | Stormwind City 71.0 72.5 | Dungar Longdrink
accept Return to Lewis | Stormwind City 71.0 72.5 | Dungar Longdrink
turnin Desperate Prayer #5638 | Stormwind City 49.5 44.6 | High Priestess Laurena
do Snatch and Grab | Elwynn Forest 48.1 87.0
do Surena Caledon | Elwynn Forest 71.0 80.8
do Humble Beginnings | Westfall 36.2 54.5
turnin Snatch and Grab | Stormwind City 78.3 70.7 | Master Mathias Shaw
turnin Humble Beginnings | Stormwind City 57.7 47.9 | Baros Alexston
turnin Surena Caledon | Stormwind City 39.2 85.2 | Gakin the Darkbinder
accept The Binding #1689 | Stormwind City 39.2 85.2 | Gakin the Darkbinder
turnin The Binding #1689 | Stormwind City 39.2 85.2 | Gakin the Darkbinder
accept Returning Home #5632 | Stormwind City 35.7 63.2 | Nara Meideros
accept Tome of Divinity #3000 | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept The Symbol of Life #1790 | Stormwind City 50.5 47.5 | Duthorian Rall
accept The Tome of Divinity #1643 | Stormwind City 50.5 47.5 | Duthorian Rall
turnin The Symbol of Life #1790 | Stormwind City 50.5 47.5 | Duthorian Rall
accept The Hunter's Path #6076 | Stormwind City 67.4 36.2 | Einris Brightspear
turnin The Tome of Divinity #1643 | Stormwind City 63.8 72.2 | Stephanie Turner
accept The Tome of Divinity #1644 | Stormwind City 63.8 72.2 | Stephanie Turner
do The Tome of Divinity #1644 | Duskwood 25.1 38.2
turnin The Tome of Divinity #1644 | Stormwind City 63.8 72.2 | Stephanie Turner
accept The Tome of Divinity #1780 | Stormwind City 63.8 72.2 | Stephanie Turner
turnin The Tome of Divinity #1780 | Stormwind City 50.5 47.5 | Duthorian Rall
accept The Tome of Divinity #1641 | Stormwind City 50.5 47.5 | Duthorian Rall
turnin The Tome of Divinity #1641 | Stormwind City 50.5 47.5 | Duthorian Rall
accept The Tome of Divinity #1781 | Stormwind City 50.5 47.5 | Duthorian Rall
turnin The Tome of Divinity #1781 | Stormwind City 49.5 45.0 | Gazin Tenorm
accept The Tome of Divinity #1786 | Stormwind City 49.5 45.0 | Gazin Tenorm
accept Collecting Memories | Stormwind City 70.3 40.8 | Wilder Thistlenettle
accept The Defias Brotherhood #141 | Stormwind City 78.3 70.7 | Master Mathias Shaw
accept Messenger to Stormwind #121 | Stormwind City 69.2 82.7 | General Marcus Jonathan
do The Tome of Divinity #1786 | Elwynn Forest 72.6 51.4
do Collecting Memories | Westfall 40.7 81.8
turnin Collecting Memories | Stormwind City 70.3 40.8 | Wilder Thistlenettle
accept Oh Brother. . . | Stormwind City 70.3 40.8 | Wilder Thistlenettle
accept Underground Assault | Stormwind City 62.6 34.1 | Shoni the Shilent
turnin Underground Assault | Stormwind City 62.6 34.1 | Shoni the Shilent
accept The Tome of Divinity #1788 | Stormwind City 49.5 45.0 | Gazin Tenorm
turnin The Tome of Divinity #1788 | Stormwind City 50.5 47.5 | Duthorian Rall
accept Redridge Rendezvous | Stormwind City 78.3 71.1 | Renzik "The Shiv"
accept Investigate the Blue Recluse | Stormwind City 49.6 85.8 | Jennea Cannon
do Oh Brother. . . | Westfall 42.2 82.6
do Investigate the Blue Recluse | Undercity 85.7 9.9
turnin Oh Brother. . . | Stormwind City 70.3 40.8 | Wilder Thistlenettle
turnin Investigate the Blue Recluse | Stormwind City 49.6 85.8 | Jennea Cannon
accept Gathering Materials #1921 | Stormwind City 49.6 85.8 | Jennea Cannon
do Gathering Materials #1921 | Duskwood 25.1 38.2
turnin Gathering Materials #1921 | Stormwind City 51.8 83.5 | Wynne Larson
accept Manaweave Robe | Stormwind City 51.8 83.5 | Wynne Larson
turnin Manaweave Robe | Stormwind City 51.8 83.5 | Wynne Larson
accept Devils in Westfall | Stormwind City 53.0 86.6 | Collin Mauren
accept Bazil Thredd | Stormwind City 57.7 47.9 | Baros Alexston
turnin Bazil Thredd | Stormwind City 51.5 69.4 | Warden Thelwater
do Devils in Westfall | Westfall 68.6 73.5
turnin Devils in Westfall | Stormwind City 53.0 86.6 | Collin Mauren
accept Special Delivery for Gaxim | Stormwind City 53.0 86.6 | Collin Mauren
accept The Corruption Abroad | Stormwind City 36.2 67.6 | Argos Nightwhisper
accept Devourer of Souls #1716 | Stormwind City 39.2 85.2 | Gakin the Darkbinder
accept The Binding #1739 | Stormwind City 39.2 85.2 | Gakin the Darkbinder
turnin The Binding #1739 | Stormwind City 39.2 85.2 | Gakin the Darkbinder
accept Speaking of Fortitude | Stormwind City 55.0 54.2 | Brother Kristoff
accept The Tome of Valor #1793 | Stormwind City 50.5 47.5 | Duthorian Rall
accept The Test of Righteousness #1653 | Stormwind City 50.5 47.5 | Duthorian Rall
accept Tinkmaster Overspark | Stormwind City 51.0 48.4 | Brother Sarno
accept A Lack of Fear #5641 | Stormwind City 49.5 44.6 | High Priestess Laurena
accept Arcane Feedback #5676 | Stormwind City 49.5 45.2 | Brother Joshua
accept Elune's Grace #5673 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin Arcane Feedback #5676 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin The Tome of Valor #1793 | Stormwind City 50.5 47.5 | Duthorian Rall
accept The Tome of Valor #1650 | Stormwind City 50.5 47.5 | Duthorian Rall
accept Yorus Barleybrew | Stormwind City 80.6 59.9 | Wu Shen
accept Mathias and the Defias | Stormwind City 78.3 70.7 | Master Mathias Shaw
accept The Touch of Zanzil #2607 | Stormwind City 78.3 70.7 | Master Mathias Shaw
turnin The Touch of Zanzil #2607 | Stormwind City 80.1 69.9 | Doc Mixilpixil
accept The Touch of Zanzil #2608 | Stormwind City 80.1 69.9 | Doc Mixilpixil
turnin The Touch of Zanzil #2608 | Stormwind City 80.1 69.9 | Doc Mixilpixil
accept The Touch of Zanzil #2609 | Stormwind City 80.1 69.9 | Doc Mixilpixil
turnin Speaking of Fortitude | Stormwind City 77.1 30.2 | Milton Sheaf
accept Brother Paxton | Stormwind City 77.1 30.2 | Milton Sheaf
do The Touch of Zanzil #2609 | The Barrens 48.4 86.0
turnin The Touch of Zanzil #2609 | Stormwind City 80.1 69.9 | Doc Mixilpixil
accept The Color of Blood | Stormwind City 73.8 54.6 | Nikova Raskol
turnin The Color of Blood | Stormwind City 73.8 54.6 | Nikova Raskol
accept Fire Hardened Mail | Stormwind City 64.6 37.2 | Furen Longbeard
accept Quell The Uprising | Stormwind City 51.5 69.4 | Warden Thelwater
accept The Stockade Riots | Stormwind City 51.5 69.4 | Warden Thelwater
accept The Legend of Stalvan #72 | Stormwind City 42.5 72.4 | Caretaker Folsom
turnin The Legend of Stalvan #72 | Stormwind City 42.5 72.0 | Sealed Crate
accept The Legend of Stalvan #74 | Stormwind City 42.5 72.0 | Sealed Crate
accept Retrieval for Mauren | Stormwind City 53.0 86.6 | Collin Mauren
turnin Quell The Uprising | Stormwind City 51.5 69.4 | Warden Thelwater
turnin The Stockade Riots | Stormwind City 51.5 69.4 | Warden Thelwater
accept The Curious Visitor | Stormwind City 51.5 69.4 | Warden Thelwater
turnin The Curious Visitor | Stormwind City 57.7 47.9 | Baros Alexston
accept Shadow of the Past | Stormwind City 57.7 47.9 | Baros Alexston
turnin Shadow of the Past | Stormwind City 78.3 70.7 | Master Mathias Shaw
accept Look to an Old Friend | Stormwind City 78.3 70.7 | Master Mathias Shaw
turnin Look to an Old Friend | Stormwind City 66.0 74.1 | Elling Trias
accept Infiltrating the Castle | Stormwind City 66.0 74.1 | Elling Trias
accept The Doomed Fleet | Stormwind City 49.9 46.0 | Bishop Farthing
accept Armed and Ready | Stormwind City 59.7 33.8 | Grimand Elmore
turnin Infiltrating the Castle | Stormwind City 73.2 35.6 | Tyrion
accept Items of Some Consequence | Stormwind City 73.2 35.6 | Tyrion
do Fire Hardened Mail | Wetlands 50.0 58.8
do Retrieval for Mauren | Stonetalon Mountains 32.0 68.7
do Items of Some Consequence | Duskwood 25.1 38.2
turnin Fire Hardened Mail | Stormwind City 64.6 37.2 | Furen Longbeard
accept Furen's Armor | Stormwind City 64.6 37.2 | Furen Longbeard
accept Grimand Elmore | Stormwind City 64.6 37.2 | Furen Longbeard
accept Klockmort Spannerspan | Stormwind City 64.6 37.2 | Furen Longbeard
accept Mathiel | Stormwind City 64.6 37.2 | Furen Longbeard
turnin Furen's Armor | Stormwind City 64.6 37.2 | Furen Longbeard
turnin Grimand Elmore | Stormwind City 59.7 33.8 | Grimand Elmore
accept Burning Blood | Stormwind City 59.7 33.8 | Grimand Elmore
turnin Items of Some Consequence | Stormwind City 73.2 35.6 | Tyrion
accept The Attack! | Stormwind City 73.2 35.6 | Tyrion
do The Attack! | Stormwind City 76.4 29.1
accept Gyrodrillmatic Excavationators | Stormwind City 62.6 34.1 | Shoni the Shilent
turnin The Attack! | Stormwind City 66.0 74.1 | Elling Trias
accept The Head of the Beast | Stormwind City 66.0 74.1 | Elling Trias
turnin The Head of the Beast | Stormwind City 78.3 70.7 | Master Mathias Shaw
accept Brotherhood's End | Stormwind City 78.3 70.7 | Master Mathias Shaw
turnin Retrieval for Mauren | Stormwind City 53.0 86.6 | Collin Mauren
accept High Sorcerer Andromath | Stormwind City 49.6 85.8 | Jennea Cannon
accept A Noble Brew #335 | Stormwind City 40.1 85.3 | Zardeth of the Black Claw
turnin High Sorcerer Andromath | Stormwind City 48.7 87.6 | High Sorcerer Andromath
accept Ur's Treatise on Shadow Magic | Stormwind City 48.7 87.6 | High Sorcerer Andromath
turnin Brotherhood's End | Stormwind City 57.7 47.9 | Baros Alexston
accept An Audience with the King | Stormwind City 57.7 47.9 | Baros Alexston
turnin An Audience with the King | Stormwind City 80.1 38.2 | Lady Katrana Prestor
do Burning Blood | Duskwood 65.4 67.8
do A Noble Brew #335 | Duskwood 78.4 36.0
do Gyrodrillmatic Excavationators | Dun Morogh 21.8 33.1
do Ur's Treatise on Shadow Magic | Redridge Mountains 73.8 47.6
turnin Burning Blood | Stormwind City 59.7 33.8 | Grimand Elmore
accept Grimand's Armor | Stormwind City 59.7 33.8 | Grimand Elmore
turnin Grimand's Armor | Stormwind City 59.7 33.8 | Grimand Elmore
turnin Gyrodrillmatic Excavationators | Stormwind City 62.6 34.1 | Shoni the Shilent
turnin Ur's Treatise on Shadow Magic | Stormwind City 48.7 87.6 | High Sorcerer Andromath
accept Pristine Spider Silk | Stormwind City 48.7 87.6 | High Sorcerer Andromath
turnin A Noble Brew #335 | Stormwind City 40.1 85.3 | Zardeth of the Black Claw
accept A Noble Brew #336 | Stormwind City 40.1 85.3 | Zardeth of the Black Claw
turnin A Noble Brew #336 | Stormwind City 77.9 49.0 | Lord Baurles K. Wishock
accept You Have Served Us Well | Stormwind City 40.1 85.3 | Zardeth of the Black Claw
turnin You Have Served Us Well | Stormwind City 40.2 85.3 | Zggi
do Pristine Spider Silk | Duskwood 21.5 46.3
turnin Pristine Spider Silk | Stormwind City 51.8 83.5 | Wynne Larson
accept Astral Knot Garment | Stormwind City 51.8 83.5 | Wynne Larson
turnin Astral Knot Garment | Stormwind City 51.8 83.5 | Wynne Larson
accept The Missing Diplomat #1246 | Stormwind City 66.0 74.1 | Elling Trias
turnin The Missing Diplomat #1246 | Stormwind City 74.3 59.2 | Dashel Stonefist
accept The Missing Diplomat #1447 | Stormwind City 74.3 59.2 | Dashel Stonefist
turnin The Missing Diplomat #1447 | Stormwind City 74.3 59.2 | Dashel Stonefist
accept The Missing Diplomat #1247 | Stormwind City 74.3 59.2 | Dashel Stonefist
turnin The Missing Diplomat #1247 | Stormwind City 66.0 74.1 | Elling Trias
accept The Missing Diplomat #1248 | Stormwind City 66.0 74.1 | Elling Trias
accept Malin's Request #690 | Stormwind City 50.5 87.5 | Archmage Malin
accept Seeking Strahad #1798 | Stormwind City 39.2 85.2 | Gakin the Darkbinder
accept The Missing Diplomat #1274 | Stormwind City 49.6 44.5 | Thomas
turnin The Missing Diplomat #1274 | Stormwind City 80.2 44.1 | Bishop DeLavey
accept The Missing Diplomat #1241 | Stormwind City 80.2 44.1 | Bishop DeLavey
turnin The Missing Diplomat #1241 | Stormwind City 76.3 85.1 | Jorgen
accept The Missing Diplomat #1242 | Stormwind City 76.3 85.1 | Jorgen
turnin The Missing Diplomat #1242 | Stormwind City 66.0 74.1 | Elling Trias
accept The Missing Diplomat #1243 | Stormwind City 66.0 74.1 | Elling Trias
accept James Hyal #1301 | Stormwind City 51.1 95.5 | Connor Rivers
accept In Search of Menara Voidrender #4738 | Stormwind City 39.2 85.0 | Demisette Cloyce
accept Feast at the Blue Recluse | Stormwind City 51.8 93.6 | Angus Stern
turnin Feast at the Blue Recluse | Stormwind City 51.8 93.6 | Angus Stern
accept Morgan Stern | Stormwind City 51.8 93.6 | Angus Stern
accept Journey to the Marsh | Stormwind City 49.6 85.8 | Jennea Cannon
accept Southshore | Stormwind City 77.1 30.2 | Milton Sheaf
accept Brother Anton | Stormwind City 52.6 43.2 | Brother Crowley
accept The Perenolde Tiara | Stormwind City 76.9 47.8 | Count Remington Ridgewell
accept A Meal Served Cold | Stormwind City 51.8 93.6 | Angus Stern
do The Perenolde Tiara | Alterac Mountains 35.6 54.4
do A Meal Served Cold | Stranglethorn Vale 28.7 40.9
turnin The Perenolde Tiara | Stormwind City 76.9 47.8 | Count Remington Ridgewell
turnin A Meal Served Cold | Stormwind City 51.8 93.6 | Angus Stern
accept Mazen's Behest #1363 | Stormwind City 51.8 74.2 | Mazen Mac'Nadir
turnin Mazen's Behest #1363 | Stormwind City 51.4 73.8 | Acolyte Dellis
accept Mazen's Behest #1364 | Stormwind City 51.4 73.8 | Acolyte Dellis
do Mazen's Behest #1364 | Swamp of Sorrows 14.4 34.7
accept In Search of The Temple | Stormwind City 69.4 40.4 | Brohann Caskbelly
turnin In Search of The Temple | Stormwind City 69.4 40.4 | Brohann Caskbelly
accept To The Hinterlands | Stormwind City 69.4 40.4 | Brohann Caskbelly
accept Bring the Light | Stormwind City 50.3 45.5 | Archbishop Benedictus
turnin Bring the Light | Stormwind City 50.3 45.5 | Archbishop Benedictus
accept The Tome of Nobility #1661 | Stormwind City 50.5 47.5 | Duthorian Rall
turnin The Tome of Nobility #1661 | Stormwind City 50.5 47.5 | Duthorian Rall
accept The Tome of Nobility #4485 | Stormwind City 49.6 49.8 | Arthur the Faithful
turnin The Tome of Nobility #4485 | Stormwind City 50.5 47.5 | Duthorian Rall
accept The Origins of Smithing | Stormwind City 62.8 36.8 | Hank the Hammer
turnin The Origins of Smithing | Stormwind City 62.8 36.8 | Hank the Hammer
accept In Search of Galvan | Stormwind City 62.8 36.8 | Hank the Hammer
accept Vital Supplies | Stormwind City 48.7 87.6 | High Sorcerer Andromath
accept Summon Felsteed #4488 | Stormwind City 39.2 85.0 | Demisette Cloyce
accept Gnome Engineering #3630 | Stormwind City 62.1 30.3 | Lilliam Sparkspindle
accept Goblin Engineering #4181 | Stormwind City 62.1 30.3 | Lilliam Sparkspindle
accept Into The Temple of Atal'Hakkar | Stormwind City 69.4 40.4 | Brohann Caskbelly
do Into The Temple of Atal'Hakkar | Swamp of Sorrows 76.2 43.8
turnin Into The Temple of Atal'Hakkar | Stormwind City 69.4 40.4 | Brohann Caskbelly
accept Assisting Arch Druid Staghelm #3789 | Stormwind City 60.4 75.3 | Innkeeper Allison
accept Jonespyre's Request #3787 | Stormwind City 54.3 84.1 | Tannysa
accept The True Masters #4185 | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
turnin The True Masters #4185 | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
accept The True Masters #4186 | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
accept Good Natured Emma | Stormwind City 57.2 48.1 | Royal Factor Bathrilor
accept Cenarion Aid | Stormwind City 49.5 44.6 | High Priestess Laurena
accept Chillwind Point | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
turnin Good Natured Emma | Stormwind City 60.2 57.0 | Ol' Emma
accept Good Luck Charm | Stormwind City 60.2 57.0 | Ol' Emma
accept Light's Hope Chapel | Stormwind City 62.2 72.3 | Argent Recruiter
accept A Call to Arms: The Plaguelands! #5066 | Stormwind City 56.4 74.1 | Crier Goodman
accept An Imp's Request | Stormwind City 39.2 85.0 | Demisette Cloyce
do An Imp's Request | Blasted Lands 57.7 50.6
accept The New Frontier #1015 | Stormwind City 56.4 74.1 | Crier Goodman
accept Feathermoon Stronghold | Stormwind City 56.4 74.1 | Crier Goodman
accept Flexing for Nougat #8356 | Stormwind City 60.4 75.3 | Innkeeper Allison
accept One Commendation Signet #8830 | Stormwind City 62.4 74.5 | Officer Maloof
accept Ten Commendation Signets #8831 | Stormwind City 62.4 74.5 | Officer Maloof
accept The Alliance Needs Your Help! #8796 | Stormwind City 61.5 70.6 | Master Sergeant Maclure
accept Dearest Colara, #8897 | Stormwind City 63.8 70.6 | Lieutenant Jocryn Heldric
turnin One Commendation Signet #8830 | Stormwind City 62.4 74.5 | Officer Maloof
turnin Ten Commendation Signets #8831 | Stormwind City 62.4 74.5 | Officer Maloof
turnin Dearest Colara, #8897 | Stormwind City 61.7 75.5 | Colara Dean
accept Dangerous Love #8903 | Stormwind City 61.9 75.0 | Aristan Mottar
turnin Dangerous Love #8903 | Stormwind City 61.9 75.0 | Aristan Mottar
accept Aristan's Hunch | Stormwind City 61.9 75.0 | Aristan Mottar
accept A Donation of Mageweave #7794 | Stormwind City 53.9 81.7 | Clavicus Knavingham
accept A Donation of Silk #7793 | Stormwind City 53.9 81.7 | Clavicus Knavingham
accept A Donation of Wool #7791 | Stormwind City 53.9 81.7 | Clavicus Knavingham
turnin Flexing for Nougat #8356 | Stormwind City 60.4 75.3 | Innkeeper Allison
turnin Aristan's Hunch | Stormwind City 63.2 74.4 | Morgan Pestle
accept Morgan's Discovery | Stormwind City 63.2 74.4 | Morgan Pestle
turnin Morgan's Discovery | Stormwind City 61.9 75.0 | Aristan Mottar
accept Tracing the Source #9026 | Stormwind City 61.9 75.0 | Aristan Mottar
turnin Tracing the Source #9026 | Stormwind City 60.4 75.3 | Innkeeper Allison
accept Tracing the Source #9027 | Stormwind City 60.4 75.3 | Innkeeper Allison
accept Children's Week #1468 | Stormwind City 56.3 54.0 | Orphan Matron Nightingale
accept Hallow's End Treats for Jesper! | Stormwind City 56.5 51.8 | Jesper
turnin Hallow's End Treats for Jesper! | Stormwind City 56.5 51.8 | Jesper
turnin Children's Week #1468 | Stormwind City 56.3 54.0 ?
turnin Tracing the Source #9027 | Stormwind City 50.8 60.1 | Evert Sorisam
accept The Source Revealed #9028 | Stormwind City 50.8 60.1 | Evert Sorisam
accept The Lunar Festival #8872 | Stormwind City 37.1 64.7 | Lunar Festival Emissary
accept Hammershout the Elder | Stormwind City 36.3 66.1 | Elder Hammershout
turnin Hammershout the Elder | Stormwind City 36.3 66.1 | Elder Hammershout
accept Mayara Brightwing | Stormwind City 76.9 47.8 | Count Remington Ridgewell
accept Order Must Be Restored | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
accept The Dragon's Eye | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
accept The First and the Last | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
turnin The First and the Last | Stormwind City 78.3 70.7 | Master Mathias Shaw
accept Honor the Dead | Stormwind City 78.3 70.7 | Master Mathias Shaw
turnin Honor the Dead | Stormwind City 78.3 70.7 | Master Mathias Shaw
accept Flint Shadowmore | Stormwind City 78.3 70.7 | Master Mathias Shaw
do A Donation of Mageweave #7794 | Hillsbrad Foothills 45.2 28.3
do A Donation of Silk #7793 | Duskwood 25.1 38.2
do A Donation of Wool #7791 | Duskwood 25.1 38.2
do Order Must Be Restored | Eastern Plaguelands 22.2 63.5
turnin A Donation of Mageweave #7794 | Stormwind City 53.9 81.7 | Clavicus Knavingham
turnin A Donation of Silk #7793 | Stormwind City 53.9 81.7 | Clavicus Knavingham
turnin A Donation of Wool #7791 | Stormwind City 53.9 81.7 | Clavicus Knavingham
accept A Donation of Runecloth #7795 | Stormwind City 53.9 81.7 | Clavicus Knavingham
turnin Order Must Be Restored | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
do A Donation of Runecloth #7795 | Elwynn Forest 32.1 50.0
turnin A Donation of Runecloth #7795 | Stormwind City 53.9 81.7 | Clavicus Knavingham
accept Additional Runecloth #7796 | Stormwind City 53.9 81.7 | Clavicus Knavingham
do Additional Runecloth #7796 | Elwynn Forest 32.1 50.0
turnin Additional Runecloth #7796 | Stormwind City 53.9 81.7 | Clavicus Knavingham
accept The Journey Has Just Begun #7497 | Stormwind City 67.2 85.5 | Major Mattingly
turnin The Journey Has Just Begun #7497 | Stormwind City 67.2 85.5 | Major Mattingly
accept Mor'zul Bloodbringer | Stormwind City 39.5 84.5 | Spackle Thornberry
accept The Lunar Festival #8870 | Stormwind City 37.1 64.7 | Lunar Festival Emissary
accept Again Into the Great Ossuary | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept Ancient Equine Spirit | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept Emphasis on Sacrifice | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept Exorcising Terrordale | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept Judgment and Redemption | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept The Divination Scryer | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept The Work of Grimand Elmore | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
accept Lord Grayson Shadowbreaker | Stormwind City 50.5 47.5 | Duthorian Rall
turnin Again Into the Great Ossuary | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
turnin Ancient Equine Spirit | Stormwind City 48.4 50.2 ?
turnin Exorcising Terrordale | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
turnin Judgment and Redemption | Stormwind City 48.4 50.2 ?
turnin Lord Grayson Shadowbreaker | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
turnin The Work of Grimand Elmore | Stormwind City 59.7 33.8 | Grimand Elmore
accept Collection of Goods | Stormwind City 59.7 33.8 | Grimand Elmore
accept Grimand's Finest Work | Stormwind City 59.7 33.8 | Grimand Elmore
accept Celebrating Good Times | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
accept The Lord of Blackrock #7782 | Stormwind City 80.2 38.4 | Highlord Bolvar Fordragon
turnin Grimand's Finest Work | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
turnin The Lord of Blackrock #7782 | Stormwind City 71.5 80.4 | Field Marshal Afrasiabi
turnin Celebrating Good Times | Stormwind City 67.2 85.5 | Major Mattingly
do The Divination Scryer | Western Plaguelands 43.8 63.1
do Collection of Goods | Western Plaguelands 45.8 67.2
turnin The Divination Scryer | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
turnin Collection of Goods | Stormwind City 59.7 33.8 | Grimand Elmore
accept The Lunar Festival #8871 | Stormwind City 37.1 64.7 | Lunar Festival Emissary
# Turned in outside Stormwind City: on your way out of the zone.
turnin Marshal Haggard | Elwynn Forest 84.6 69.4 | Marshal Haggard
turnin The Hunter's Path #6722 | Teldrassil 56.7 59.5 | Dazalar
turnin Returning Home #5631 | Darnassus 39.5 81.2 | Priestess Alathea
turnin Return to Lewis | Westfall 57.0 47.2 | Quartermaster Lewis
turnin Returning Home #5632 | Darnassus 39.5 81.2 | Priestess Alathea
turnin The Hunter's Path #6076 | Dun Morogh 45.8 53.0 | Grif Wildheart
turnin Tome of Divinity #3000 | Ironforge 27.6 12.2 | Tiza Battleforge
turnin The Tome of Divinity #1786 | Elwynn Forest 72.6 51.4 | Henze Faulk
turnin Messenger to Stormwind #121 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
turnin Stormpike's Delivery | Loch Modan 24.8 18.4 | Mountaineer Stormpike
turnin Redridge Rendezvous | Redridge Mountains 23.0 52.0 | Lucius
turnin The Defias Brotherhood #141 | Westfall 56.3 47.5 | Gryan Stoutmantle
turnin Devourer of Souls #1716 | The Barrens 49.3 57.1 | Takar the Seer
turnin A Lack of Fear #5641 | Ironforge 24.7 8.2 | High Priest Rohan
turnin Elune's Grace #5673 | Darnassus 39.5 81.2 | Priestess Alathea
turnin Yorus Barleybrew | Redridge Mountains 21.5 44.7 | Yorus Barleybrew
turnin Mathias and the Defias | Westfall 68.5 70.1 | Agent Kearnen
turnin Special Delivery for Gaxim | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
turnin The Test of Righteousness #1653 | Dun Morogh 52.5 36.9 | Jordan Stilwell
turnin The Tome of Valor #1650 | Westfall 41.7 89.2 | Daphne Stilwell
turnin The Corruption Abroad | Darkshore 38.3 43.0 | Gershala Nightwhisper
turnin Brother Paxton | Elwynn Forest 49.6 40.4 | Brother Paxton
turnin Tinkmaster Overspark | Ironforge 69.6 50.3 | Tinkmaster Overspark
turnin The Legend of Stalvan #74 | Elwynn Forest 84.6 69.4 | Marshal Haggard
turnin Klockmort Spannerspan | Ironforge 67.9 46.1 | Klockmort Spannerspan
turnin Mathiel | Darnassus 59.5 45.4 | Mathiel
turnin The Missing Diplomat #1243 | Duskwood 74.8 44.2 | Watcher Backus
turnin The Doomed Fleet | Wetlands 10.6 60.6 | Glorin Steelbrow
turnin Armed and Ready | Duskwood 7.8 34.1 | Sven Yorgen
turnin Seeking Strahad #1798 | The Barrens 62.6 35.5 | Strahad Farsan
turnin In Search of Menara Voidrender #4738 | The Barrens 62.5 35.4 | Menara Voidrender
turnin Malin's Request #690 | Arathi Highlands 46.6 47.0 | Skuerto
turnin The Missing Diplomat #1248 | Wetlands 10.6 60.8 | Mikhail
turnin James Hyal #1301 | Wetlands 8.4 61.8 | Vincent Hyal
turnin Morgan Stern | Dustwallow Marsh 66.3 45.5 | Morgan Stern
turnin Journey to the Marsh | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Southshore | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
turnin Brother Anton | Desolace 66.5 7.9 | Brother Anton
turnin In Search of Galvan | Stranglethorn Vale 28.9 75.4 | McGavan
turnin Summon Felsteed #4488 | The Barrens 62.6 35.5 | Strahad Farsan
turnin Mazen's Behest #1364 | Blasted Lands 67.6 19.2 | Watcher Mahar Ba
turnin To The Hinterlands | The Hinterlands 11.8 46.8 | Falstad Wildhammer
turnin Vital Supplies | Duskwood 75.8 46.2 | Watchmaster Sorigal
turnin Gnome Engineering #3630 | Ironforge 69.6 50.3 | Tinkmaster Overspark
turnin Goblin Engineering #4181 | Tanaris 52.5 27.3 | Nixx Sprocketspring
turnin Assisting Arch Druid Staghelm #3789 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
turnin Jonespyre's Request #3787 | Feralas 32.4 43.8 | Quintis Jonespyre
turnin Light's Hope Chapel | Eastern Plaguelands 71.2 50.6 | Keeper of the Rolls
turnin A Call to Arms: The Plaguelands! #5066 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin Cenarion Aid | Azshara 42.4 42.6 | Ogtinc
turnin Chillwind Point | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin Good Luck Charm | Western Plaguelands 38.4 54.0 | Janice Felstone
turnin An Imp's Request | Felwood 41.4 45.0 | Impsy
turnin The True Masters #4186 | Redridge Mountains 24.9 44.4 | Magistrate Solomon
turnin The New Frontier #1015 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
turnin Feathermoon Stronghold | Feralas 30.4 46.2 | Latronicus Moonspear
turnin Mor'zul Bloodbringer | Burning Steppes 12.7 31.6 | Mor'zul Bloodbringer
turnin The Alliance Needs Your Help! #8796 | Ironforge 61.0 73.8 | Field Marshal Snowfall
turnin The Source Revealed #9028 | Alterac Mountains 89.5 75.5 | Apothecary Staffron Lerent
turnin The Lunar Festival #8872 | Undercity 65.6 36.0 | Lunar Festival Harbinger
turnin Mayara Brightwing | Burning Steppes 84.8 69.1 | Mayara Brightwing
turnin The Dragon's Eye | Winterspring 54.6 51.2 | Haleh
turnin Flint Shadowmore | Western Plaguelands 43.6 84.5 | Flint Shadowmore
turnin The Lunar Festival #8870 | Undercity 65.6 36.0 | Lunar Festival Harbinger
turnin Emphasis on Sacrifice | Ironforge 24.7 8.2 | High Priest Rohan
turnin The Lunar Festival #8871 | Undercity 65.6 36.0 | Lunar Festival Harbinger
]==] },
{ name = "Orgrimmar 31-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Orgrimmar (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept In Search of Menara Voidrender #4737 | Orgrimmar 48.5 45.4 | Zevrost
accept Knowledge of the Orb of Orahil #4967 | Orgrimmar 48.5 45.4 | Zevrost
accept A Simple Request | Orgrimmar 43.9 54.6 | Ormok
accept Investigate the Scourge of Orgrimmar | Orgrimmar 51.6 81.4 | Lieutenant Dagel
do Investigate the Scourge of Orgrimmar | Elwynn Forest 34.0 55.6
turnin Investigate the Scourge of Orgrimmar | Orgrimmar 51.6 81.4 | Lieutenant Dagel
accept Could I get a Fishing Flier? #8229 | Orgrimmar 53.2 70.6 | Grinkle
turnin Could I get a Fishing Flier? #8229 | Orgrimmar 53.2 70.6 | Grinkle
accept The Horde Needs Heavy Leather! | Orgrimmar 35.6 73.3 | Skinner Jamani
accept The Horde Needs Rugged Leather! | Orgrimmar 35.2 72.5 | Doctor Serratus
turnin The Horde Needs Rugged Leather! | Orgrimmar 35.2 72.5 | Doctor Serratus
accept The Horde Needs More Rugged Leather! | Orgrimmar 35.2 72.5 | Doctor Serratus
accept The Horde Needs Thick Leather! | Orgrimmar 34.1 72.8 | Sergeant Umala
accept The Horde Needs Peacebloom! #8549 | Orgrimmar 33.2 70.4 | Herbalist Proudfeather
accept The Horde Needs Purple Lotus! | Orgrimmar 32.9 68.5 | Apothecary Jezel
accept The Horde Needs Copper Bars! | Orgrimmar 31.6 66.7 | Miner Cromwell
accept The Horde Needs Mithril Bars! | Orgrimmar 31.3 66.1 | Senior Sergeant T'kelah
turnin The Horde Needs Mithril Bars! | Orgrimmar 31.3 66.1 | Senior Sergeant T'kelah
accept The Horde Needs More Mithril Bars! | Orgrimmar 31.3 66.1 | Senior Sergeant T'kelah
accept The Horde Needs Tin Bars! | Orgrimmar 31.2 65.0 | Grunt Maug
accept The Horde Needs Baked Salmon! | Orgrimmar 28.8 68.4 | Chief Sharpclaw
accept The Horde Needs Lean Wolf Steaks! | Orgrimmar 28.8 67.4 | Bloodguard Rawtar
turnin The Horde Needs Baked Salmon! | Orgrimmar 28.8 68.4 | Chief Sharpclaw
accept The Horde Needs More Baked Salmon! | Orgrimmar 28.8 68.4 | Chief Sharpclaw
accept The Horde Needs Spotted Yellowtail! | Orgrimmar 29.1 68.9 | Fisherman Lin'do
accept The Horde Needs Wool Bandages! | Orgrimmar 31.0 74.2 | Healer Longrunner
turnin The Horde Needs Wool Bandages! | Orgrimmar 31.0 74.2 | Healer Longrunner
accept The Horde Needs More Wool Bandages! | Orgrimmar 31.0 74.2 | Healer Longrunner
turnin The Horde Needs Copper Bars! | Orgrimmar 31.6 66.7 | Miner Cromwell
accept The Horde Needs More Copper Bars! | Orgrimmar 31.6 66.7 | Miner Cromwell
accept The Horde Needs Firebloom! | Orgrimmar 33.4 69.3 | Batrider Pele'keiki
accept The Horde Needs Mageweave Bandages! | Orgrimmar 31.2 75.1 | Lady Callow
turnin The Horde Needs Mageweave Bandages! | Orgrimmar 31.2 75.1 | Lady Callow
accept The Horde Needs More Mageweave Bandages! | Orgrimmar 31.2 75.1 | Lady Callow
turnin The Horde Needs Lean Wolf Steaks! | Orgrimmar 28.8 67.4 | Bloodguard Rawtar
accept The Horde Needs More Lean Wolf Steaks! | Orgrimmar 28.8 67.4 | Bloodguard Rawtar
turnin The Horde Needs More Mithril Bars! | Orgrimmar 31.3 66.1 | Senior Sergeant T'kelah
turnin The Horde Needs More Copper Bars! | Orgrimmar 31.6 66.7 | Miner Cromwell
turnin The Horde Needs Tin Bars! | Orgrimmar 31.2 65.0 | Grunt Maug
accept The Horde Needs More Tin Bars! | Orgrimmar 31.2 65.0 | Grunt Maug
turnin The Horde Needs More Tin Bars! | Orgrimmar 31.2 65.0 | Grunt Maug
accept Darkhorn the Elder | Orgrimmar 41.1 33.8 | Elder Darkhorn
turnin Darkhorn the Elder | Orgrimmar 41.1 33.8 | Elder Darkhorn
do The Horde Needs Heavy Leather! | The Barrens 39.2 11.8
do The Horde Needs Thick Leather! | Dustwallow Marsh 43.0 82.1
do The Horde Needs Peacebloom! #8549 | Westfall 49.0 33.8
do The Horde Needs Purple Lotus! | Stranglethorn Vale 29.8 19.1
do The Horde Needs Spotted Yellowtail! | The Hinterlands 28.0 58.0
do The Horde Needs Firebloom! | Badlands 45.4 81.4
turnin The Horde Needs Heavy Leather! | Orgrimmar 35.6 73.3 | Skinner Jamani
accept The Horde Needs More Heavy Leather! | Orgrimmar 35.6 73.3 | Skinner Jamani
turnin The Horde Needs Thick Leather! | Orgrimmar 34.1 72.8 | Sergeant Umala
accept The Horde Needs More Thick Leather! | Orgrimmar 34.1 72.8 | Sergeant Umala
turnin The Horde Needs Peacebloom! #8549 | Orgrimmar 33.2 70.4 | Herbalist Proudfeather
turnin The Horde Needs Firebloom! | Orgrimmar 33.4 69.3 | Batrider Pele'keiki
accept The Horde Needs More Firebloom! | Orgrimmar 33.4 69.3 | Batrider Pele'keiki
accept The Horde Needs Peacebloom! #8550 | Orgrimmar 33.2 70.4 | Herbalist Proudfeather
turnin The Horde Needs More Wool Bandages! | Orgrimmar 31.0 74.2 | Healer Longrunner
turnin The Horde Needs More Mageweave Bandages! | Orgrimmar 31.2 75.1 | Lady Callow
accept The Horde Needs Runecloth Bandages! | Orgrimmar 31.6 75.8 | Stoneguard Clayhoof
turnin The Horde Needs Runecloth Bandages! | Orgrimmar 31.6 75.8 | Stoneguard Clayhoof
accept The Horde Needs More Runecloth Bandages! | Orgrimmar 31.6 75.8 | Stoneguard Clayhoof
turnin The Horde Needs More Runecloth Bandages! | Orgrimmar 31.6 75.8 | Stoneguard Clayhoof
turnin The Horde Needs Spotted Yellowtail! | Orgrimmar 29.1 68.9 | Fisherman Lin'do
accept The Horde Needs More Spotted Yellowtail! | Orgrimmar 29.1 68.9 | Fisherman Lin'do
turnin The Horde Needs Purple Lotus! | Orgrimmar 32.9 68.5 | Apothecary Jezel
accept The Horde Needs More Purple Lotus! | Orgrimmar 32.9 68.5 | Apothecary Jezel
do The Horde Needs More Heavy Leather! | The Barrens 39.2 11.8
do The Horde Needs More Thick Leather! | Dustwallow Marsh 43.0 82.1
do The Horde Needs More Firebloom! | Badlands 45.4 81.4
do The Horde Needs Peacebloom! #8550 | Westfall 49.0 33.8
do The Horde Needs More Spotted Yellowtail! | The Hinterlands 28.0 58.0
do The Horde Needs More Purple Lotus! | Stranglethorn Vale 29.8 19.1
turnin The Horde Needs More Rugged Leather! | Orgrimmar 35.2 72.5 | Doctor Serratus
turnin The Horde Needs More Heavy Leather! | Orgrimmar 35.6 73.3 | Skinner Jamani
turnin The Horde Needs More Thick Leather! | Orgrimmar 34.1 72.8 | Sergeant Umala
turnin The Horde Needs More Firebloom! | Orgrimmar 33.4 69.3 | Batrider Pele'keiki
turnin The Horde Needs Peacebloom! #8550 | Orgrimmar 33.2 70.4 | Herbalist Proudfeather
turnin The Horde Needs More Purple Lotus! | Orgrimmar 32.9 68.5 | Apothecary Jezel
turnin The Horde Needs More Lean Wolf Steaks! | Orgrimmar 28.8 67.4 | Bloodguard Rawtar
turnin The Horde Needs More Baked Salmon! | Orgrimmar 28.8 68.4 | Chief Sharpclaw
turnin The Horde Needs More Spotted Yellowtail! | Orgrimmar 29.1 68.9 | Fisherman Lin'do
# Turned in outside Orgrimmar: on your way out of the zone.
turnin In Search of Menara Voidrender #4737 | The Barrens 62.5 35.4 | Menara Voidrender
turnin Knowledge of the Orb of Orahil #4967 | The Barrens 62.5 35.4 | Menara Voidrender
turnin A Simple Request | Alterac Mountains 86.0 78.9 | Lord Jorach Ravenholdt
]==] },
{ name = "Orgrimmar 10-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Orgrimmar (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept The New Horde | Orgrimmar 34.3 39.4 | Eitrigg
accept Hidden Enemies #5726 | Orgrimmar 31.7 37.8 | Thrall
accept Call of Fire #1522 | Orgrimmar 38.0 37.7 | Searn Firewarder
accept Creature of the Void #1501 | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
accept Ak'Zeloth | Orgrimmar 49.5 50.6 | Neeru Fireblade
accept Slaying the Beast | Orgrimmar 49.5 50.6 | Neeru Fireblade
accept Finding the Antidote | Orgrimmar 47.2 53.6 | Kor'ghan
accept The Shattered Hand #1963 | Orgrimmar 42.7 53.6 | Therzok
turnin Slaying the Beast | Orgrimmar 49.5 50.6 | Neeru Fireblade
accept Doras the Wind Rider Master | Orgrimmar 54.1 68.4 | Innkeeper Gryshka
accept Investigate the Scourge of Orgrimmar | Orgrimmar 51.6 81.4 | Lieutenant Dagel
accept Speak with Un'thuwa | Orgrimmar 39.2 86.3 | Uthel'nay
accept Hex of Weakness #5652 | Orgrimmar 35.6 87.8 | Ur'kyo
accept Touch of Weakness #5662 | Orgrimmar 35.6 87.8 | Ur'kyo
turnin Hex of Weakness #5652 | Orgrimmar 35.6 87.8 | Ur'kyo
turnin Doras the Wind Rider Master | Orgrimmar 45.1 63.9 | Doras
accept Return to the Crossroads. | Orgrimmar 45.1 63.9 | Doras
accept The Hunter's Path #6070 | Orgrimmar 68.0 17.8 | Sian'dur
do Hidden Enemies #5726 | Durotar 51.6 10.2
do Creature of the Void #1501 | Durotar 51.6 9.8
do Finding the Antidote | Durotar 56.9 14.6
do The Shattered Hand #1963 | The Barrens 63.1 44.3
do Investigate the Scourge of Orgrimmar | Elwynn Forest 34.0 55.6
turnin Hidden Enemies #5726 | Orgrimmar 31.7 37.8 | Thrall
accept Hidden Enemies #5727 | Orgrimmar 31.7 37.8 | Thrall
turnin Hidden Enemies #5727 | Orgrimmar 31.7 37.8 | Thrall
accept Hidden Enemies #5728 | Orgrimmar 31.7 37.8 | Thrall
turnin Hidden Enemies #5728 | Orgrimmar 31.7 37.8 | Thrall
accept Hidden Enemies #5729 | Orgrimmar 31.7 37.8 | Thrall
turnin Creature of the Void #1501 | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
accept The Binding #1504 | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
turnin The Binding #1504 | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
turnin Hidden Enemies #5729 | Orgrimmar 49.5 50.6 | Neeru Fireblade
accept Hidden Enemies #5730 | Orgrimmar 49.5 50.6 | Neeru Fireblade
turnin Finding the Antidote | Orgrimmar 47.2 53.6 | Kor'ghan
turnin The Shattered Hand #1963 | Orgrimmar 42.7 53.6 | Therzok
accept The Shattered Hand #1858 | Orgrimmar 42.7 53.6 | Therzok
turnin The Shattered Hand #1858 | Orgrimmar 42.7 53.6 | Therzok
accept The Spirits of Stonetalon | Orgrimmar 38.9 38.4 | Zor Lonetree
turnin Hidden Enemies #5730 | Orgrimmar 31.7 37.8 | Thrall
turnin Investigate the Scourge of Orgrimmar | Orgrimmar 51.6 81.4 | Lieutenant Dagel
accept Report to Anastasia | Orgrimmar 39.2 86.3 | Uthel'nay
accept Five Signets for War Supplies #8851 | Orgrimmar 34.9 74.9 | Warlord Gorchuk
turnin Five Signets for War Supplies #8851 | Orgrimmar 34.9 74.9 ?
accept Samophlange Manual | Orgrimmar 76.5 24.4 | Rilli Greasygob
turnin Samophlange Manual | Orgrimmar 76.5 24.4 | Rilli Greasygob
accept The Hunter's Path #6069 | Orgrimmar 68.0 17.8 | Sian'dur
accept Zando'zan | Orgrimmar 43.0 53.7 | Shenthul
turnin Zando'zan | Orgrimmar 42.7 53.0 | Zando'zan
accept Wrenix of Ratchet | Orgrimmar 42.7 53.0 | Zando'zan
accept The Shattered Salute | Orgrimmar 43.0 53.7 | Shenthul
accept Hinott's Assistance #2479 | Orgrimmar 43.0 53.7 | Shenthul
accept Devourer of Souls #1507 | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
accept The Binding #1513 | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
turnin The Binding #1513 | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
turnin Devourer of Souls #1507 | Orgrimmar 47.1 46.4 | Cazul
accept Blind Cazul | Orgrimmar 47.1 46.4 | Cazul
accept Call of Water #1528 | Orgrimmar 38.0 37.7 | Searn Firewarder
turnin The Shattered Salute | Orgrimmar 43.0 53.7 | Shenthul
accept Deep Cover | Orgrimmar 43.0 53.7 | Shenthul
turnin Blind Cazul | Orgrimmar 37.0 59.4 | Zankaja
accept News of Dogran #1509 | Orgrimmar 37.0 59.4 | Zankaja
accept The Ashenvale Hunt #235 | Orgrimmar 37.6 75.4 | Warcaller Gorlach
accept Devouring Plague #5644 | Orgrimmar 35.7 86.9 | Zayus
accept Shadowguard #5680 | Orgrimmar 35.7 86.9 | Zayus
turnin Shadowguard #5680 | Orgrimmar 35.6 87.8 | Ur'kyo
accept Speak with Ruga | Orgrimmar 80.4 32.4 | Sorek
accept Ten Signets for War Supplies #8852 | Orgrimmar 34.9 74.9 | Warlord Gorchuk
turnin Ten Signets for War Supplies #8852 | Orgrimmar 34.9 74.9 ?
accept Waters of Xavian | Orgrimmar 38.4 86.1 | Deino
turnin Waters of Xavian | Orgrimmar 38.4 86.1 | Deino
accept Laughing Sisters | Orgrimmar 38.4 86.1 | Deino
do Laughing Sisters | Ashenvale 58.0 58.4
accept The Swarm Grows #1146 | Orgrimmar 75.2 34.2 | Belgrom Rockmaul
accept Alliance Relations #1431 | Orgrimmar 51.3 45.9 | Craven Drok
accept Seeking Strahad #2996 | Orgrimmar 48.2 45.3 | Gan'rul Bloodeye
accept Call of Air #1531 | Orgrimmar 38.0 37.7 | Searn Firewarder
turnin Alliance Relations #1431 | Orgrimmar 22.6 52.6 | Keldran
accept Alliance Relations #1432 | Orgrimmar 22.6 52.6 | Keldran
accept Chief Engineer Scooty | Orgrimmar 75.5 25.4 | Sovik
accept Nogg's Ring Redo | Orgrimmar 76.0 25.4 | Nogg
accept Rig Wars | Orgrimmar 76.0 25.4 | Nogg
turnin Rig Wars | Orgrimmar 76.0 25.4 | Nogg
do Nogg's Ring Redo | Duskwood 25.1 38.2
turnin Nogg's Ring Redo | Orgrimmar 76.0 25.4 | Nogg
accept Barbaric Battlements | Orgrimmar 79.2 22.4 | Orokk Omosh
do Barbaric Battlements | Duskwood 65.4 67.8
turnin Barbaric Battlements | Orgrimmar 79.2 22.4 | Orokk Omosh
accept On Iron Pauldrons | Orgrimmar 79.2 22.4 | Orokk Omosh
turnin On Iron Pauldrons | Orgrimmar 79.2 22.4 | Orokk Omosh
accept Trampled Under Foot | Orgrimmar 79.2 22.4 | Orokk Omosh
turnin Trampled Under Foot | Orgrimmar 79.2 22.4 | Orokk Omosh
accept Horns of Frenzy | Orgrimmar 79.2 22.4 | Orokk Omosh
turnin Horns of Frenzy | Orgrimmar 79.2 22.4 | Orokk Omosh
accept Joys of Omosh | Orgrimmar 79.2 22.4 | Orokk Omosh
turnin Joys of Omosh | Orgrimmar 79.2 22.4 | Orokk Omosh
accept Fifteen Signets for War Supplies #8853 | Orgrimmar 34.9 74.9 | Warlord Gorchuk
turnin Fifteen Signets for War Supplies #8853 | Orgrimmar 34.9 74.9 ?
accept Necklace Recovery | Orgrimmar 59.5 36.6 | Dran Droffers
do Necklace Recovery | Badlands 41.1 15.3
turnin Necklace Recovery | Orgrimmar 59.5 36.6 | Dran Droffers
accept Necklace Recovery, Take 2 | Orgrimmar 59.5 36.6 | Dran Droffers
turnin Necklace Recovery, Take 2 | Orgrimmar 59.5 36.6 ?
accept Shadowshard Fragments #7068 | Orgrimmar 39.2 86.3 | Uthel'nay
do Shadowshard Fragments #7068 | Desolace 26.6 53.4
turnin Shadowshard Fragments #7068 | Orgrimmar 39.2 86.3 | Uthel'nay
accept A Threat in Feralas | Orgrimmar 75.2 34.2 | Belgrom Rockmaul
accept The Art of the Armorsmith #5301 | Orgrimmar 79.8 24.1 | Okothos Ironrager
accept The Old Ways | Orgrimmar 80.9 23.3 | Aturk the Anvil
accept The Way of the Weaponsmith #5302 | Orgrimmar 79.4 23.7 | Borgosh Corebender
turnin The Art of the Armorsmith #5301 | Orgrimmar 79.8 24.1 | Okothos Ironrager
turnin The Old Ways | Orgrimmar 80.9 23.3 | Aturk the Anvil
turnin The Way of the Weaponsmith #5302 | Orgrimmar 79.4 23.7 | Borgosh Corebender
accept Booty Bay or Bust! | Orgrimmar 80.4 23.5 | Ox
accept You Too Good. | Orgrimmar 69.8 29.2 | Lumak
accept Necklace Recovery, Take 3 | Orgrimmar 59.5 36.6 | Dran Droffers
accept Summon Felsteed #3631 | Orgrimmar 48.5 45.4 | Zevrost
accept Return to Witch Doctor Uzer'i | Orgrimmar 49.5 50.6 | Neeru Fireblade
accept To Gadgetzan You Go! | Orgrimmar 57.4 54.0 | Zamja
accept Service to the Horde | Orgrimmar 38.9 38.4 | Zor Lonetree
turnin Service to the Horde | Orgrimmar 38.9 38.4 | Zor Lonetree
accept Horde Trauma | Orgrimmar 34.2 84.6 | Arnok
accept Ripple Recovery #649 | Orgrimmar 59.5 36.6 | Dran Droffers
turnin Ripple Recovery #649 | Orgrimmar 59.6 36.9 | Malton Droffers
accept Ripple Recovery #650 | Orgrimmar 59.6 36.9 | Malton Droffers
accept Twenty Signets for War Supplies #8854 | Orgrimmar 34.9 74.9 | Warlord Gorchuk
turnin Twenty Signets for War Supplies #8854 | Orgrimmar 34.9 74.9 ?
accept Assisting Arch Druid Runetotem #936 | Orgrimmar 54.1 68.4 | Innkeeper Gryshka
accept Bone-Bladed Weapons | Orgrimmar 55.5 34.1 | Jes'rimon
accept Jes'rimon's Payment to Jediga | Orgrimmar 55.5 34.1 | Jes'rimon
do Bone-Bladed Weapons | Un'Goro Crater 61.4 75.8
turnin Bone-Bladed Weapons | Orgrimmar 55.5 34.1 | Jes'rimon
accept Betrayed #3504 | Orgrimmar 75.2 34.2 | Belgrom Rockmaul
accept The Eastern Kingdom | Orgrimmar 31.7 37.8 | Thrall
turnin The Eastern Kingdom | Orgrimmar 31.7 37.8 | Thrall
accept A Simple Request | Orgrimmar 43.9 54.6 | Ormok
accept March of the Silithid #4494 | Orgrimmar 56.3 46.7 | Zilzibin Drumlore
accept Calm Before the Storm #4511 | Orgrimmar 56.3 46.7 | Zilzibin Drumlore
turnin Calm Before the Storm #4511 | Orgrimmar 49.6 69.1 | Karus
accept A Call to Arms: The Plaguelands! #5093 | Orgrimmar 37.6 75.4 | Warcaller Gorlach
accept The New Frontier #1018 | Orgrimmar 37.6 75.4 | Warcaller Gorlach
accept Camp Mojache | Orgrimmar 37.6 75.4 | Warcaller Gorlach
accept Taking Back Silithus #8276 | Orgrimmar 47.6 65.8 | Cenarion Emissary Blackhoof
accept The Royal Rescue | Orgrimmar 31.7 37.8 | Thrall
accept For The Horde! | Orgrimmar 31.7 37.8 | Thrall
turnin The Royal Rescue | Orgrimmar 31.7 37.8 ?
turnin For The Horde! | Orgrimmar 31.7 37.8 | Thrall
accept What the Wind Carries | Orgrimmar 31.7 37.8 | Thrall
turnin What the Wind Carries | Orgrimmar 31.7 37.8 | Thrall
accept The Champion of the Horde | Orgrimmar 31.7 37.8 | Thrall
accept Darkhorn the Elder | Orgrimmar 41.1 33.8 | Elder Darkhorn
turnin Darkhorn the Elder | Orgrimmar 41.1 33.8 | Elder Darkhorn
accept A Donation of Mageweave #7831 | Orgrimmar 63.6 51.2 | Rashona Straglash
accept A Donation of Silk #7827 | Orgrimmar 63.6 51.2 | Rashona Straglash
accept A Donation of Wool #7826 | Orgrimmar 63.6 51.2 | Rashona Straglash
accept A Smokywood Pastures Thank You! #6984 | Orgrimmar 53.3 66.5 | Kaymard Copperpinch
accept Great-father Winter is Here! #6961 | Orgrimmar 53.3 66.5 | Kaymard Copperpinch
accept Metzen the Reindeer #8746 | Orgrimmar 53.3 66.5 | Kaymard Copperpinch
accept Stolen Winter Veil Treats #6963 | Orgrimmar 53.3 66.5 | Kaymard Copperpinch
accept The Darkmoon Faire #7926 | Orgrimmar 52.9 66.6 | Kruban Darkblade
accept The Horde Needs Your Help! #8794 | Orgrimmar 51.6 66.4 | Senior Sergeant Kai'jin
accept The Reason for the Season #6964 | Orgrimmar 50.8 65.3 | Furmund
turnin A Smokywood Pastures Thank You! #6984 | Orgrimmar 52.5 69.2 | Great-father Winter
turnin Great-father Winter is Here! #6961 | Orgrimmar 52.5 69.2 | Great-father Winter
accept Treats for Great-father Winter | Orgrimmar 52.5 69.2 | Great-father Winter
accept Dearest Elenia, #8900 | Orgrimmar 51.3 70.2 | Orok Deathbane
accept In Defense of Frostwolf | Orgrimmar 49.6 71.2 | Frostwolf Ambassador Rokhstrom
accept Flexing for Nougat #8359 | Orgrimmar 54.1 68.4 | Innkeeper Gryshka
turnin Flexing for Nougat #8359 | Orgrimmar 54.1 68.4 | Innkeeper Gryshka
accept The Horde Needs Heavy Leather! | Orgrimmar 35.6 73.3 | Skinner Jamani
accept The Horde Needs Rugged Leather! | Orgrimmar 35.2 72.5 | Doctor Serratus
turnin The Horde Needs Rugged Leather! | Orgrimmar 35.2 72.5 | Doctor Serratus
accept The Horde Needs More Rugged Leather! | Orgrimmar 35.2 72.5 | Doctor Serratus
accept The Horde Needs Thick Leather! | Orgrimmar 34.1 72.8 | Sergeant Umala
accept One Commendation Signet #8818 | Orgrimmar 33.0 71.6 | Thunder Bluff Commendation Officer
accept Ten Commendation Signets #8825 | Orgrimmar 33.0 71.6 | Thunder Bluff Commendation Officer
accept The Horde Needs Peacebloom! #8549 | Orgrimmar 33.2 70.4 | Herbalist Proudfeather
turnin The Horde Needs More Rugged Leather! | Orgrimmar 35.2 72.5 | Doctor Serratus
turnin The Horde Needs Your Help! #8794 | Orgrimmar 34.9 74.9 | Warlord Gorchuk
accept Thirty Signets for War Supplies #8855 | Orgrimmar 34.9 74.9 | Warlord Gorchuk
turnin Thirty Signets for War Supplies #8855 | Orgrimmar 34.9 74.9 ?
accept The Horde Needs Mageweave Bandages! | Orgrimmar 31.2 75.1 | Lady Callow
accept The Horde Needs Wool Bandages! | Orgrimmar 31.0 74.2 | Healer Longrunner
turnin The Horde Needs Mageweave Bandages! | Orgrimmar 31.2 75.1 | Lady Callow
turnin The Horde Needs Wool Bandages! | Orgrimmar 31.0 74.2 | Healer Longrunner
accept The Horde Needs More Mageweave Bandages! | Orgrimmar 31.2 75.1 | Lady Callow
accept The Horde Needs More Wool Bandages! | Orgrimmar 31.0 74.2 | Healer Longrunner
turnin The Horde Needs More Mageweave Bandages! | Orgrimmar 31.2 75.1 | Lady Callow
turnin The Horde Needs More Wool Bandages! | Orgrimmar 31.0 74.2 | Healer Longrunner
accept The Horde Needs Firebloom! | Orgrimmar 33.4 69.3 | Batrider Pele'keiki
accept The Horde Needs Purple Lotus! | Orgrimmar 32.9 68.5 | Apothecary Jezel
turnin The Reason for the Season #6964 | Orgrimmar 38.7 35.9 | Sagorne Creststrider
accept Material Assistance | Orgrimmar 38.7 35.9 | Sagorne Creststrider
turnin One Commendation Signet #8818 | Orgrimmar 46.3 35.1 | Officer Vu'Shalay
accept One Commendation Signet #8844 | Orgrimmar 46.3 35.1 | Officer Vu'Shalay
turnin One Commendation Signet #8844 | Orgrimmar 46.3 35.1 | Officer Vu'Shalay
accept The Feast of Winter Veil #7061 | Orgrimmar 38.7 35.9 | Sagorne Creststrider
do A Donation of Mageweave #7831 | Hillsbrad Foothills 45.2 28.3
turnin A Donation of Mageweave #7831 | Orgrimmar 63.6 51.2 | Rashona Straglash
accept Children's Week #172 | Orgrimmar 70.7 25.2 | Orphan Matron Battlewail
turnin Children's Week #172 | Orgrimmar 70.7 25.2 ?
accept Hallow's End Treats for Spoops! | Orgrimmar 71.4 22.8 | Spoops
turnin Hallow's End Treats for Spoops! | Orgrimmar 71.4 22.8 | Spoops
accept A Fair Trade | Orgrimmar 75.0 23.1 | Bounty Hunter Kolark
turnin A Fair Trade | Orgrimmar 75.0 23.1 | Bounty Hunter Kolark
accept An Earnest Proposition #8920 | Orgrimmar 35.0 38.3 | Mokvar
do A Donation of Silk #7827 | Duskwood 25.1 38.2
do A Donation of Wool #7826 | Duskwood 25.1 38.2
turnin A Donation of Silk #7827 | Orgrimmar 63.6 51.2 | Rashona Straglash
turnin A Donation of Wool #7826 | Orgrimmar 63.6 51.2 | Rashona Straglash
accept A Donation of Runecloth #7824 | Orgrimmar 63.6 51.2 | Rashona Straglash
accept Bodley's Unfortunate Fate #9032 | Orgrimmar 35.0 38.3 | Mokvar
turnin Bodley's Unfortunate Fate #9032 | Orgrimmar 35.0 38.3 ?
accept Just Compensation #8939 | Orgrimmar 35.0 38.3 | Mokvar
turnin Just Compensation #8939 | Orgrimmar 35.0 38.3 | Mokvar
accept In Search of Anthion #8930 | Orgrimmar 35.0 38.3 | Mokvar
do Metzen the Reindeer #8746 | Badlands 41.1 15.3
do The Horde Needs Firebloom! | Badlands 45.4 81.4
turnin Metzen the Reindeer #8746 | Orgrimmar 53.3 66.5 | Kaymard Copperpinch
accept The Hero of the Day #8799 | Orgrimmar 53.3 66.5 | Kaymard Copperpinch
turnin The Horde Needs Firebloom! | Orgrimmar 33.4 69.3 | Batrider Pele'keiki
accept The Horde Needs More Firebloom! | Orgrimmar 33.4 69.3 | Batrider Pele'keiki
do Treats for Great-father Winter | Westfall 46.6 19.6
do The Horde Needs Peacebloom! #8549 | Westfall 49.0 33.8
turnin Treats for Great-father Winter | Orgrimmar 52.5 69.2 | Great-father Winter
turnin The Horde Needs Peacebloom! #8549 | Orgrimmar 33.2 70.4 | Herbalist Proudfeather
accept The Horde Needs Peacebloom! #8550 | Orgrimmar 33.2 70.4 | Herbalist Proudfeather
accept One Commendation Signet #8816 | Orgrimmar 30.0 70.1 | Darkspear Commendation Officer
do The Horde Needs Heavy Leather! | The Barrens 39.2 11.8
turnin The Horde Needs Heavy Leather! | Orgrimmar 35.6 73.3 | Skinner Jamani
accept The Horde Needs More Heavy Leather! | Orgrimmar 35.6 73.3 | Skinner Jamani
do The Horde Needs Thick Leather! | Dustwallow Marsh 43.0 82.1
turnin The Horde Needs Thick Leather! | Orgrimmar 34.1 72.8 | Sergeant Umala
accept The Horde Needs More Thick Leather! | Orgrimmar 34.1 72.8 | Sergeant Umala
do The Horde Needs Purple Lotus! | Stranglethorn Vale 29.8 19.1
turnin The Horde Needs Purple Lotus! | Orgrimmar 32.9 68.5 | Apothecary Jezel
accept The Horde Needs More Purple Lotus! | Orgrimmar 32.9 68.5 | Apothecary Jezel
do Material Assistance | Western Plaguelands 43.8 63.1
turnin Material Assistance | Orgrimmar 38.7 35.9 | Sagorne Creststrider
accept The Darkreaver Menace | Orgrimmar 38.7 35.9 | Sagorne Creststrider
turnin The Darkreaver Menace | Orgrimmar 38.7 35.9 | Sagorne Creststrider
accept Just Compensation #8940 | Orgrimmar 35.0 38.3 | Mokvar
turnin Just Compensation #8940 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #8941 | Orgrimmar 35.0 38.3 | Mokvar
turnin Just Compensation #8941 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #8942 | Orgrimmar 35.0 38.3 | Mokvar
turnin Just Compensation #8942 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #8943 | Orgrimmar 35.0 38.3 | Mokvar
turnin Just Compensation #8943 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #8944 | Orgrimmar 35.0 38.3 | Mokvar
turnin Just Compensation #8944 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #8938 | Orgrimmar 35.0 38.3 | Mokvar
turnin Just Compensation #8938 | Orgrimmar 35.0 38.3 | Mokvar
accept Just Compensation #8927 | Orgrimmar 35.0 38.3 | Mokvar
turnin Just Compensation #8927 | Orgrimmar 35.0 38.3 | Mokvar
accept Saving the Best for Last #9014 | Orgrimmar 35.0 38.3 | Mokvar
turnin Saving the Best for Last #9014 | Orgrimmar 35.0 38.3 | Mokvar
accept Saving the Best for Last #9013 | Orgrimmar 35.0 38.3 | Mokvar
turnin Saving the Best for Last #9013 | Orgrimmar 35.0 38.3 | Mokvar
accept Saving the Best for Last #9012 | Orgrimmar 35.0 38.3 | Mokvar
turnin Saving the Best for Last #9012 | Orgrimmar 35.0 38.3 | Mokvar
accept Saving the Best for Last #9011 | Orgrimmar 35.0 38.3 | Mokvar
turnin Saving the Best for Last #9011 | Orgrimmar 35.0 38.3 | Mokvar
accept Saving the Best for Last #9010 | Orgrimmar 35.0 38.3 | Mokvar
turnin Saving the Best for Last #9010 | Orgrimmar 35.0 38.3 | Mokvar
accept Saving the Best for Last #9008 | Orgrimmar 35.0 38.3 | Mokvar
turnin Saving the Best for Last #9008 | Orgrimmar 35.0 38.3 | Mokvar
accept Saving the Best for Last #9007 | Orgrimmar 35.0 38.3 | Mokvar
turnin Saving the Best for Last #9007 | Orgrimmar 35.0 38.3 | Mokvar
accept Saving the Best for Last #9009 | Orgrimmar 35.0 38.3 | Mokvar
turnin Saving the Best for Last #9009 | Orgrimmar 35.0 38.3 | Mokvar
accept For All To See | Orgrimmar 31.7 37.8 | Thrall
turnin For All To See | Orgrimmar 51.7 75.5 | Overlord Runthak
accept The Journey Has Just Begun #7493 | Orgrimmar 51.7 75.5 | Overlord Runthak
turnin The Journey Has Just Begun #7493 | Orgrimmar 51.7 75.5 | Overlord Runthak
accept A Donation of Mageweave #7835 | Orgrimmar 37.7 87.9 | Vehena
do An Earnest Proposition #8920 | Silithus 36.7 51.1
turnin An Earnest Proposition #8920 | Orgrimmar 35.0 38.3 | Mokvar
accept A Supernatural Device #8923 | Orgrimmar 35.0 38.3 | Mokvar
do A Donation of Runecloth #7824 | Elwynn Forest 32.1 50.0
turnin A Donation of Runecloth #7824 | Orgrimmar 63.6 51.2 | Rashona Straglash
accept Additional Runecloth #7832 | Orgrimmar 63.6 51.2 | Rashona Straglash
do The Hero of the Day #8799 | Badlands 45.4 81.4
do The Horde Needs More Firebloom! | Badlands 45.4 81.4
turnin The Horde Needs More Firebloom! | Orgrimmar 33.4 69.3 | Batrider Pele'keiki
accept The Horde Needs Copper Bars! | Orgrimmar 31.6 66.7 | Miner Cromwell
turnin The Horde Needs Copper Bars! | Orgrimmar 31.6 66.7 | Miner Cromwell
accept The Horde Needs Mithril Bars! | Orgrimmar 31.3 66.1 | Senior Sergeant T'kelah
turnin The Horde Needs Mithril Bars! | Orgrimmar 31.3 66.1 | Senior Sergeant T'kelah
accept The Horde Needs More Copper Bars! | Orgrimmar 31.6 66.7 | Miner Cromwell
turnin The Horde Needs More Copper Bars! | Orgrimmar 31.6 66.7 | Miner Cromwell
accept The Horde Needs More Mithril Bars! | Orgrimmar 31.3 66.1 | Senior Sergeant T'kelah
turnin The Horde Needs More Mithril Bars! | Orgrimmar 31.3 66.1 | Senior Sergeant T'kelah
accept The Horde Needs Tin Bars! | Orgrimmar 31.2 65.0 | Grunt Maug
turnin The Horde Needs Tin Bars! | Orgrimmar 31.2 65.0 | Grunt Maug
accept The Horde Needs More Tin Bars! | Orgrimmar 31.2 65.0 | Grunt Maug
turnin The Horde Needs More Tin Bars! | Orgrimmar 31.2 65.0 | Grunt Maug
accept The Horde Needs Baked Salmon! | Orgrimmar 28.8 68.4 | Chief Sharpclaw
turnin The Horde Needs Baked Salmon! | Orgrimmar 28.8 68.4 | Chief Sharpclaw
accept The Horde Needs Lean Wolf Steaks! | Orgrimmar 28.8 67.4 | Bloodguard Rawtar
turnin The Horde Needs Lean Wolf Steaks! | Orgrimmar 28.8 67.4 | Bloodguard Rawtar
accept The Horde Needs More Baked Salmon! | Orgrimmar 28.8 68.4 | Chief Sharpclaw
turnin The Horde Needs More Baked Salmon! | Orgrimmar 28.8 68.4 | Chief Sharpclaw
accept The Horde Needs More Lean Wolf Steaks! | Orgrimmar 28.8 67.4 | Bloodguard Rawtar
turnin The Horde Needs More Lean Wolf Steaks! | Orgrimmar 28.8 67.4 | Bloodguard Rawtar
accept The Horde Needs Spotted Yellowtail! | Orgrimmar 29.1 68.9 | Fisherman Lin'do
do The Horde Needs Peacebloom! #8550 | Westfall 49.0 33.8
turnin The Horde Needs Peacebloom! #8550 | Orgrimmar 33.2 70.4 | Herbalist Proudfeather
accept The Horde Needs Runecloth Bandages! | Orgrimmar 31.6 75.8 | Stoneguard Clayhoof
turnin The Horde Needs Runecloth Bandages! | Orgrimmar 31.6 75.8 | Stoneguard Clayhoof
accept The Horde Needs More Runecloth Bandages! | Orgrimmar 31.6 75.8 | Stoneguard Clayhoof
turnin The Horde Needs More Runecloth Bandages! | Orgrimmar 31.6 75.8 | Stoneguard Clayhoof
accept A Donation of Silk #7834 | Orgrimmar 37.7 87.9 | Vehena
do The Horde Needs More Heavy Leather! | The Barrens 39.2 11.8
turnin The Horde Needs More Heavy Leather! | Orgrimmar 35.6 73.3 | Skinner Jamani
accept A Donation of Wool #7833 | Orgrimmar 37.7 87.9 | Vehena
do The Horde Needs More Thick Leather! | Dustwallow Marsh 43.0 82.1
turnin The Horde Needs More Thick Leather! | Orgrimmar 34.1 72.8 | Sergeant Umala
accept An Earnest Proposition #8919 | Orgrimmar 35.0 38.3 | Mokvar
do The Horde Needs More Purple Lotus! | Stranglethorn Vale 29.8 19.1
turnin The Horde Needs More Purple Lotus! | Orgrimmar 32.9 68.5 | Apothecary Jezel
accept The Lord of Blackrock #7784 | Orgrimmar 31.7 37.8 | Thrall
turnin The Lord of Blackrock #7784 | Orgrimmar 51.0 75.7 | High Overlord Saurfang
accept Wolf Swapping - Arctic Wolf | Orgrimmar 69.4 12.2 | Ogunaro Wolfrunner
turnin Wolf Swapping - Arctic Wolf | Orgrimmar 69.4 12.2 | Ogunaro Wolfrunner
accept Wolf Swapping - Red Wolf | Orgrimmar 69.4 12.2 | Ogunaro Wolfrunner
turnin Wolf Swapping - Red Wolf | Orgrimmar 69.4 12.2 | Ogunaro Wolfrunner
do A Donation of Mageweave #7835 | Hillsbrad Foothills 45.2 28.3
turnin A Donation of Mageweave #7835 | Orgrimmar 37.7 87.9 | Vehena
do Additional Runecloth #7832 | Elwynn Forest 32.1 50.0
do The Horde Needs Spotted Yellowtail! | The Hinterlands 28.0 58.0
do A Donation of Silk #7834 | Duskwood 25.1 38.2
do A Donation of Wool #7833 | Duskwood 25.1 38.2
do An Earnest Proposition #8919 | Silithus 36.7 51.1
turnin Additional Runecloth #7832 | Orgrimmar 63.6 51.2 | Rashona Straglash
turnin An Earnest Proposition #8919 | Orgrimmar 35.0 38.3 | Mokvar
accept An Earnest Proposition #8918 | Orgrimmar 35.0 38.3 | Mokvar
turnin The Horde Needs Spotted Yellowtail! | Orgrimmar 29.1 68.9 | Fisherman Lin'do
accept The Horde Needs More Spotted Yellowtail! | Orgrimmar 29.1 68.9 | Fisherman Lin'do
turnin A Donation of Silk #7834 | Orgrimmar 37.7 87.9 | Vehena
turnin A Donation of Wool #7833 | Orgrimmar 37.7 87.9 | Vehena
accept A Donation of Runecloth #7836 | Orgrimmar 37.7 87.9 | Vehena
do An Earnest Proposition #8918 | Silithus 36.7 51.1
do The Horde Needs More Spotted Yellowtail! | The Hinterlands 28.0 58.0
do A Donation of Runecloth #7836 | Elwynn Forest 32.1 50.0
turnin An Earnest Proposition #8918 | Orgrimmar 35.0 38.3 | Mokvar
accept An Earnest Proposition #8914 | Orgrimmar 35.0 38.3 | Mokvar
turnin The Horde Needs More Spotted Yellowtail! | Orgrimmar 29.1 68.9 | Fisherman Lin'do
turnin A Donation of Runecloth #7836 | Orgrimmar 37.7 87.9 | Vehena
accept Additional Runecloth #7837 | Orgrimmar 37.7 87.9 | Vehena
do An Earnest Proposition #8914 | Silithus 36.7 51.1
do Additional Runecloth #7837 | Elwynn Forest 32.1 50.0
turnin An Earnest Proposition #8914 | Orgrimmar 35.0 38.3 | Mokvar
accept An Earnest Proposition #8913 | Orgrimmar 35.0 38.3 | Mokvar
turnin Additional Runecloth #7837 | Orgrimmar 37.7 87.9 | Vehena
do An Earnest Proposition #8913 | Silithus 36.7 51.1
turnin An Earnest Proposition #8913 | Orgrimmar 35.0 38.3 | Mokvar
accept An Earnest Proposition #8915 | Orgrimmar 35.0 38.3 | Mokvar
do An Earnest Proposition #8915 | Silithus 36.7 51.1
turnin An Earnest Proposition #8915 | Orgrimmar 35.0 38.3 | Mokvar
accept An Earnest Proposition #8916 | Orgrimmar 35.0 38.3 | Mokvar
do An Earnest Proposition #8916 | Silithus 36.7 51.1
turnin An Earnest Proposition #8916 | Orgrimmar 35.0 38.3 | Mokvar
accept An Earnest Proposition #8917 | Orgrimmar 35.0 38.3 | Mokvar
do An Earnest Proposition #8917 | Silithus 36.7 51.1
turnin An Earnest Proposition #8917 | Orgrimmar 35.0 38.3 | Mokvar
accept One Commendation Signet #8832 | Orgrimmar 42.5 38.7 | Officer Redblade
accept Ten Commendation Signets #8833 | Orgrimmar 42.5 38.7 | Officer Redblade
turnin One Commendation Signet #8832 | Orgrimmar 42.5 38.7 | Officer Redblade
turnin Ten Commendation Signets #8833 | Orgrimmar 42.5 38.7 | Officer Redblade
accept Ten Commendation Signets #8845 | Orgrimmar 46.3 35.1 | Officer Vu'Shalay
turnin Ten Commendation Signets #8845 | Orgrimmar 46.3 35.1 | Officer Vu'Shalay
accept One Commendation Signet #8817 | Orgrimmar 30.4 65.6 | Undercity Commendation Officer
accept Ten Commendation Signets #8826 | Orgrimmar 30.4 65.6 | Undercity Commendation Officer
turnin Ten Commendation Signets #8826 | Orgrimmar 46.3 35.1 | Officer Vu'Shalay
accept Ten Commendation Signets #8824 | Orgrimmar 30.0 70.1 | Darkspear Commendation Officer
accept One Commendation Signet #8815 | Orgrimmar 30.8 73.7 | Orgrimmar Commendation Officer
accept Ten Commendation Signets #8823 | Orgrimmar 30.8 73.7 | Orgrimmar Commendation Officer
turnin One Commendation Signet #8815 | Orgrimmar 42.5 38.7 | Officer Redblade
turnin Ten Commendation Signets #8823 | Orgrimmar 42.5 38.7 | Officer Redblade
# Turned in outside Orgrimmar: on your way out of the zone.
turnin The New Horde | Durotar 42.1 68.3 | Gornek
turnin Call of Fire #1522 | The Barrens 56.0 19.9 | Kranal Fiss
turnin Speak with Un'thuwa | Durotar 56.3 75.1 | Un'Thuwa
turnin Touch of Weakness #5662 | Undercity 49.3 17.1 | Aelthalyste
turnin Return to the Crossroads. | The Barrens 52.6 29.8 | Zargh
turnin The Hunter's Path #6070 | Durotar 51.8 43.5 | Thotar
turnin The Hunter's Path #6069 | Durotar 51.8 43.5 | Thotar
turnin Ak'Zeloth | The Barrens 62.3 20.1 | Ak'Zeloth
turnin Report to Anastasia | Undercity 85.1 10.0 | Anastasia Hartwell
turnin Wrenix of Ratchet | The Barrens 63.1 36.3 | Wrenix the Wretched
turnin The Spirits of Stonetalon | The Barrens 35.3 27.9 | Seereth Stonebreak
turnin Call of Water #1528 | The Barrens 65.8 43.8 | Islen Waterseer
turnin Deep Cover | The Barrens 55.4 5.6 | Taskmaster Fizzule
turnin News of Dogran #1509 | The Barrens 51.9 30.3 | Gazrog
turnin The Ashenvale Hunt #235 | Ashenvale 73.8 61.5 | Senani Thunderheart
turnin Devouring Plague #5644 | Undercity 49.3 17.1 | Aelthalyste
turnin Speak with Ruga | The Barrens 44.7 59.4 | Ruga Ragetotem
turnin Hinott's Assistance #2479 | Hillsbrad Foothills 61.6 19.2 | Serge Hinott
turnin Laughing Sisters | The Barrens 52.2 31.7 | Kil'hala
turnin Seeking Strahad #2996 | The Barrens 62.6 35.5 | Strahad Farsan
turnin Call of Air #1531 | Thousand Needles 53.5 42.6 | Prate Cloudseer
turnin Alliance Relations #1432 | Desolace 52.6 54.4 | Takata Steelblade
turnin The Swarm Grows #1146 | Thousand Needles 67.6 63.9 | Moktar Krin
turnin Chief Engineer Scooty | Stranglethorn Vale 27.6 77.5 | Scooty
turnin Booty Bay or Bust! | Stranglethorn Vale 28.9 75.4 | McGavan
turnin Summon Felsteed #3631 | The Barrens 62.6 35.5 | Strahad Farsan
turnin A Threat in Feralas | Feralas 75.8 43.6 | Rok Orhan
turnin Necklace Recovery, Take 3 | Badlands 2.4 46.1 | Jarkal Mossmeld
turnin You Too Good. | Dustwallow Marsh 58.6 60.1 | Nat Pagle
turnin Return to Witch Doctor Uzer'i | Feralas 74.4 43.4 | Witch Doctor Uzer'i
turnin To Gadgetzan You Go! | Tanaris 52.6 28.1 | Dirge Quikcleave
turnin Horde Trauma | Arathi Highlands 73.4 36.9 | Doctor Gregory Victor
turnin Ripple Recovery #650 | The Hinterlands 26.7 48.6 | Gilveradin Sunchaser
turnin Assisting Arch Druid Runetotem #936 | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
turnin A Call to Arms: The Plaguelands! #5093 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
turnin Jes'rimon's Payment to Jediga | Azshara 22.6 51.4 | Jediga
turnin A Simple Request | Alterac Mountains 86.0 78.9 | Lord Jorach Ravenholdt
turnin Betrayed #3504 | Azshara 22.3 51.5 | Ag'tor Bloodfist
turnin March of the Silithid #4494 | Tanaris 50.9 27.0 | Alchemist Pestlezugg
turnin The New Frontier #1018 | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
turnin Taking Back Silithus #8276 | Silithus 51.2 38.3 | Windcaller Proudhorn
turnin Camp Mojache | Feralas 76.2 43.8 | Talo Thornhoof
turnin The Champion of the Horde | Feralas 46.4 18.2 | Rexxar
turnin Stolen Winter Veil Treats #6963 | Alterac Mountains 35.4 72.5 | Strange Snowman
turnin The Darkmoon Faire #7926 | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin Dearest Elenia, #8900 | Undercity 66.9 45.2 | Elenia Haydon
turnin In Defense of Frostwolf | Alterac Mountains 62.3 58.9 | Warmaster Laggrond
turnin Ten Commendation Signets #8825 | Thunder Bluff 42.4 57.0 | Officer Thunderstrider
turnin The Feast of Winter Veil #7061 | Thunder Bluff 60.3 51.7 | Cairne Bloodhoof
turnin In Search of Anthion #8930 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
turnin One Commendation Signet #8816 | Undercity 61.9 45.3 | Officer Gothena
turnin A Supernatural Device #8923 | Tanaris 52.5 27.2 | Mux Manascrambler
turnin The Hero of the Day #8799 | Undercity 67.3 38.0 | Holly Preserver
turnin One Commendation Signet #8817 | Thunder Bluff 42.4 57.0 | Officer Thunderstrider
turnin Ten Commendation Signets #8824 | Undercity 61.9 45.3 | Officer Gothena
]==] },
{ name = "Ironforge 10-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Ironforge (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Supplying the Front | Ironforge 48.6 42.5 | Tormus Deepforge
accept Gearing Redridge | Ironforge 48.6 42.5 | Tormus Deepforge
accept Gryth Thurden | Ironforge 51.5 26.3 | Golnir Bouldertoe
accept Simple Subterfugin' | Ironforge 52.0 14.8 | Hulfdan Blackbeard
accept The Slaughtered Lamb | Ironforge 47.6 9.3 | Lago Blackwrench
accept Mage-tastic Gizmonitor | Ironforge 27.2 8.3 | Bink
accept Desperate Prayer #5639 | Ironforge 24.7 8.2 | High Priest Rohan
accept Returning Home #5633 | Ironforge 24.4 9.2 | Braenna Flintcrag
accept Powder to Ironband | Ironforge 74.6 11.7 | Prospector Stormpike
turnin Gryth Thurden | Ironforge 55.5 47.7 | Gryth Thurden
accept Return to Brock | Ironforge 55.5 47.7 | Gryth Thurden
accept A Carefully Wrapped Present | Ironforge 33.9 65.7 | Carefully Wrapped Present
accept A Gently Shaken Gift #8788 | Ironforge 33.5 65.6 | Gently Shaken Gift
accept A Festive Gift | Ironforge 34.0 65.9 | Festive Gift
turnin A Carefully Wrapped Present | Ironforge 33.9 65.7 | Carefully Wrapped Present
turnin A Gently Shaken Gift #8788 | Ironforge 33.5 65.6 | Gently Shaken Gift
turnin A Festive Gift | Ironforge 34.0 65.9 | Festive Gift
accept A Gently Shaken Gift #8767 | Ironforge 33.5 65.6 | Gently Shaken Gift
turnin A Gently Shaken Gift #8767 | Ironforge 33.5 65.6 | Gently Shaken Gift
accept The Hunter's Path #6721 | Ironforge 69.9 82.9 | Regnus Thundergranite
accept Vejrek | Ironforge 70.8 90.3 | Muren Stormpike
do Mage-tastic Gizmonitor | Dun Morogh 27.7 36.4
do Vejrek | Dun Morogh 27.8 58.0
turnin Mage-tastic Gizmonitor | Ironforge 27.2 8.3 | Bink
turnin Vejrek | Ironforge 70.8 90.3 | Muren Stormpike
accept Tormus Deepforge | Ironforge 70.8 90.3 | Muren Stormpike
turnin Tormus Deepforge | Ironforge 48.6 42.5 | Tormus Deepforge
accept Ironband's Compound | Ironforge 48.6 42.5 | Tormus Deepforge
do Ironband's Compound | Dun Morogh 78.0 62.2
turnin Ironband's Compound | Ironforge 48.6 42.5 | Tormus Deepforge
accept Grey Iron Weapons | Ironforge 48.6 42.5 | Tormus Deepforge
turnin Grey Iron Weapons | Ironforge 48.6 42.5 | Tormus Deepforge
accept Find Bingles | Ironforge 69.2 50.6 | Gnoarn
accept The Symbol of Life #1789 | Ironforge 27.6 12.2 | Tiza Battleforge
accept The Tome of Divinity #1645 | Ironforge 27.6 12.2 | Tiza Battleforge
accept Tome of Divinity #3681 | Ironforge 23.1 6.1 | Brandur Ironhammer
turnin The Symbol of Life #1789 | Ironforge 27.6 12.2 | Tiza Battleforge
turnin The Tome of Divinity #1645 | Ironforge 27.6 12.2 | Tiza Battleforge
accept The Tome of Divinity #1647 | Ironforge 27.6 12.2 | Tiza Battleforge
turnin The Tome of Divinity #1647 | Ironforge 23.3 61.9 | John Turner
accept The Tome of Divinity #1648 | Ironforge 23.3 61.9 | John Turner
do The Tome of Divinity #1648 | Duskwood 25.1 38.2
turnin The Tome of Divinity #1648 | Ironforge 23.3 61.9 | John Turner
accept The Tome of Divinity #1778 | Ironforge 23.3 61.9 | John Turner
turnin The Tome of Divinity #1778 | Ironforge 27.6 12.2 | Tiza Battleforge
accept The Tome of Divinity #1779 | Ironforge 27.6 12.2 | Tiza Battleforge
turnin The Tome of Divinity #1779 | Ironforge 23.5 8.3 | Muiredon Battleforge
accept The Tome of Divinity #1783 | Ironforge 23.5 8.3 | Muiredon Battleforge
do The Tome of Divinity #1783 | Dun Morogh 78.3 58.1
accept Report to Jennea | Ironforge 27.2 8.6 | Dink
accept The Tome of Divinity #1785 | Ironforge 23.5 8.3 | Muiredon Battleforge
accept Tome of Divinity #2999 | Ironforge 23.1 6.1 | Brandur Ironhammer
turnin The Tome of Divinity #1785 | Ironforge 27.6 12.2 | Tiza Battleforge
turnin Tome of Divinity #2999 | Ironforge 27.6 12.2 | Tiza Battleforge
accept Speak with Shoni | Ironforge 69.2 50.6 | Gnoarn
accept Five Signets for War Supplies #8846 | Ironforge 61.0 73.8 | Field Marshal Snowfall
turnin Five Signets for War Supplies #8846 | Ironforge 61.0 73.8 | Field Marshal Snowfall
accept The Hunter's Path #6075 | Ironforge 69.9 82.9 | Regnus Thundergranite
accept Kingly Shakedown | Ironforge 52.0 14.8 | Hulfdan Blackbeard
accept Ineptitude + Chemicals = Fun #1073 | Ironforge 72.1 51.9 | Lomac Gearstrip
do Ineptitude + Chemicals = Fun #1073 | Westfall 46.6 19.6
turnin Ineptitude + Chemicals = Fun #1073 | Ironforge 72.1 51.9 | Lomac Gearstrip
accept Ineptitude + Chemicals = Fun #1074 | Ironforge 72.1 51.9 | Lomac Gearstrip
accept Knowledge in the Deeps | Ironforge 50.8 5.6 | Gerrig Bonegrip
do Knowledge in the Deeps | Thousand Needles 33.8 40.0
turnin Knowledge in the Deeps | Ironforge 50.8 5.6 | Gerrig Bonegrip
accept Gakin's Summons #1717 | Ironforge 47.6 9.3 | Lago Blackwrench
accept A Lack of Fear #5645 | Ironforge 25.2 10.8 | Toldren Deepiron
turnin A Lack of Fear #5645 | Ironforge 24.7 8.2 | High Priest Rohan
accept Arcane Feedback #5677 | Ironforge 24.7 8.2 | High Priest Rohan
accept Elune's Grace #5675 | Ironforge 24.7 8.2 | High Priest Rohan
accept The Tome of Valor #1794 | Ironforge 23.1 6.1 | Brandur Ironhammer
turnin The Tome of Valor #1794 | Ironforge 23.1 6.1 | Brandur Ironhammer
accept A Gaily Wrapped Present | Ironforge 33.8 66.4 | Gaily Wrapped Present
turnin A Gaily Wrapped Present | Ironforge 33.8 66.4 | Gaily Wrapped Present
accept Save Techbot's Brain! | Ironforge 69.6 50.3 | Tinkmaster Overspark
accept The Day After | Ironforge 69.2 50.6 | Gnoarn
do Save Techbot's Brain! | Dun Morogh 19.8 31.9
turnin Save Techbot's Brain! | Ironforge 69.6 50.3 | Tinkmaster Overspark
accept Iron Coral | Ironforge 67.9 46.1 | Klockmort Spannerspan
accept Essential Artificials | Ironforge 67.9 46.1 | Klockmort Spannerspan
turnin Essential Artificials | Ironforge 67.9 46.1 | Klockmort Spannerspan
accept Ten Signets for War Supplies #8847 | Ironforge 61.0 73.8 | Field Marshal Snowfall
turnin Ten Signets for War Supplies #8847 | Ironforge 61.0 73.8 ?
do Iron Coral | Wetlands 10.8 65.9
turnin Iron Coral | Ironforge 67.9 46.1 | Klockmort Spannerspan
accept Klockmort's Creation | Ironforge 67.9 46.1 | Klockmort Spannerspan
turnin Klockmort's Creation | Ironforge 67.9 46.1 | Klockmort Spannerspan
accept Data Rescue | Ironforge 69.8 48.1 | Master Mechanic Castpipe
turnin Data Rescue | Ironforge 69.8 48.1 | Master Mechanic Castpipe
accept Sara Balloo's Plea | Ironforge 63.5 67.3 | Sara Balloo
turnin Sara Balloo's Plea | Ironforge 39.1 56.2 | King Magni Bronzebeard
accept A King's Tribute #686 | Ironforge 39.1 56.2 | King Magni Bronzebeard
turnin A King's Tribute #686 | Ironforge 39.0 88.0 | Grand Mason Marblesten
accept A King's Tribute #689 | Ironforge 39.0 88.0 | Grand Mason Marblesten
do A King's Tribute #689 | Hillsbrad Foothills 45.2 28.3
turnin A King's Tribute #689 | Ironforge 39.0 88.0 | Grand Mason Marblesten
accept A King's Tribute #700 | Ironforge 39.0 88.0 | Grand Mason Marblesten
turnin A King's Tribute #700 | Ironforge 39.1 56.2 | King Magni Bronzebeard
accept The Brassbolts Brothers #1179 | Ironforge 72.7 94.0 | Pilot Longbeard
accept Reclaimers' Business in Desolace | Ironforge 70.0 21.3 | Roetten Stonehammer
accept Further Mysteries | Ironforge 74.6 11.7 | Prospector Stormpike
accept Tome of the Cabal #1802 | Ironforge 74.2 9.4 | Krom Stoutarm
do Tome of the Cabal #1802 | Hillsbrad Foothills 27.8 72.8
turnin Tome of the Cabal #1802 | Ironforge 74.2 9.4 | Krom Stoutarm
accept Tome of the Cabal #1804 | Ironforge 74.2 9.4 | Krom Stoutarm
accept Gnome Improvement | Ironforge 36.4 3.6 | Talvash del Kissel
accept The Grand Betrayal | Ironforge 68.8 49.0 | High Tinker Mekkatorque
turnin The Grand Betrayal | Ironforge 68.8 49.0 | High Tinker Mekkatorque
do Tome of the Cabal #1804 | Wetlands 49.6 46.4
do Gnome Improvement | Duskwood 25.1 38.2
turnin Gnome Improvement | Ironforge 36.4 3.6 | Talvash del Kissel
accept Ironband Wants You! | Ironforge 74.6 11.7 | Prospector Stormpike
accept Mythology of the Titans | Ironforge 75.0 12.5 | Librarian Mae Paledust
turnin Mythology of the Titans | Ironforge 75.0 12.5 | Librarian Mae Paledust
accept Fifteen Signets for War Supplies #8848 | Ironforge 61.0 73.8 | Field Marshal Snowfall
turnin Fifteen Signets for War Supplies #8848 | Ironforge 61.0 73.8 ?
accept Knowledge of the Orb of Orahil #4965 | Ironforge 50.4 5.7 | Briarthorn
accept Theldurin the Lost | Ironforge 50.8 5.6 | Gerrig Bonegrip
accept The Lost Dwarves | Ironforge 74.6 11.7 | Prospector Stormpike
accept Passing Word of a Threat #725 | Ironforge 77.5 11.8 | Historian Karnik
turnin Passing Word of a Threat #725 | Ironforge 77.3 9.7 | Advisor Belgrum
accept Passing Word of a Threat #726 | Ironforge 77.3 9.7 | Advisor Belgrum
turnin Passing Word of a Threat #726 | Ironforge 77.5 11.8 | Historian Karnik
turnin The Lost Dwarves | Ironforge 74.6 11.7 ?
accept Lore for a Price | Ironforge 36.4 3.6 | Talvash del Kissel
accept Replacement Phial | Ironforge 36.4 3.6 | Talvash del Kissel
turnin Lore for a Price | Ironforge 36.4 3.6 | Talvash del Kissel
accept Back to Uldaman | Ironforge 36.4 3.6 | Talvash del Kissel
turnin Back to Uldaman | Ironforge 36.4 3.6 ?
do Replacement Phial | Stranglethorn Vale 22.3 13.1
turnin Replacement Phial | Ironforge 36.4 3.6 | Talvash del Kissel
accept Restoring the Necklace #2361 | Ironforge 36.4 3.6 | Talvash del Kissel
turnin Restoring the Necklace #2361 | Ironforge 36.4 3.6 | Talvash del Kissel
accept Reclaimed Treasures #1360 | Ironforge 74.2 9.4 | Krom Stoutarm
do Reclaimed Treasures #1360 | Badlands 35.6 23.5
turnin Reclaimed Treasures #1360 | Ironforge 74.2 9.4 | Krom Stoutarm
accept An Ambassador of Evil | Ironforge 77.5 11.8 | Historian Karnik
accept The Star, the Hand and the Heart #735 | Ironforge 50.8 5.6 | Gerrig Bonegrip
do An Ambassador of Evil | Badlands 42.1 28.9
do The Star, the Hand and the Heart #735 | Alterac Mountains 35.6 54.4
turnin An Ambassador of Evil | Ironforge 77.3 9.7 | Advisor Belgrum
accept The Lost Tablets of Will | Ironforge 77.3 9.7 | Advisor Belgrum
turnin The Lost Tablets of Will | Ironforge 77.3 9.7 | Advisor Belgrum
turnin The Star, the Hand and the Heart #735 | Ironforge 50.8 5.6 | Gerrig Bonegrip
accept Forbidden Knowledge | Ironforge 50.8 5.6 | Gerrig Bonegrip
accept Summon Felsteed #4487 | Ironforge 50.4 5.7 | Briarthorn
accept The Tome of Nobility #4486 | Ironforge 23.1 6.1 | Brandur Ironhammer
accept The Art of the Armorsmith #5283 | Ironforge 50.0 42.8 | Grumnus Steelshaper
accept The Way of the Weaponsmith #5284 | Ironforge 50.3 43.6 | Ironus Coldsteel
turnin The Art of the Armorsmith #5283 | Ironforge 50.0 42.8 | Grumnus Steelshaper
turnin The Way of the Weaponsmith #5284 | Ironforge 50.3 43.6 | Ironus Coldsteel
accept I Know A Guy... | Ironforge 60.1 36.4 | Daryl Riknussun
accept Alliance Trauma | Ironforge 55.1 58.3 | Nissa Firestone
accept A Ticking Present | Ironforge 33.9 66.7 | Ticking Present
turnin A Ticking Present | Ironforge 33.9 66.7 | Ticking Present
accept I Got Nothin' Left! | Ironforge 48.1 6.9 | Grimnur Stonebrand
accept The Brassbolts Brothers #2769 | Ironforge 67.9 46.1 | Klockmort Spannerspan
accept Gnome Engineering #3632 | Ironforge 68.5 43.5 | Springspindle Fizzlegear
accept Goblin Engineering #3629 | Ironforge 68.5 43.5 | Springspindle Fizzlegear
turnin Gnome Engineering #3632 | Ironforge 69.6 50.3 | Tinkmaster Overspark
accept The Pledge of Secrecy #3640 | Ironforge 69.6 50.3 | Tinkmaster Overspark
turnin The Pledge of Secrecy #3640 | Ironforge 69.6 50.3 | Tinkmaster Overspark
accept Show Your Work #3641 | Ironforge 69.6 50.3 | Tinkmaster Overspark
turnin Show Your Work #3641 | Ironforge 69.6 50.3 | Tinkmaster Overspark
accept Membership Card Renewal #3645 | Ironforge 69.6 50.3 | Tinkmaster Overspark
turnin Membership Card Renewal #3645 | Ironforge 69.6 50.3 | Tinkmaster Overspark
accept The Platinum Discs #2439 | Ironforge 69.9 18.6 | High Explorer Magellas
accept At Last! | Ironforge 71.5 15.7 | Curator Thorius
turnin The Platinum Discs #2439 | Ironforge 33.9 59.2 | Dinita Stonemantle
accept Twenty Signets for War Supplies #8849 | Ironforge 61.0 73.8 | Field Marshal Snowfall
turnin Twenty Signets for War Supplies #8849 | Ironforge 61.0 73.8 ?
accept Portents of Uldum #2963 | Ironforge 69.9 18.6 | High Explorer Magellas
turnin Portents of Uldum #2963 | Ironforge 77.5 11.8 | Historian Karnik
accept A Future Task #2964 | Ironforge 77.5 11.8 | Historian Karnik
accept Seeing What Happens #2946 | Ironforge 77.5 11.8 | Historian Karnik
accept Passing the Burden | Ironforge 77.5 11.8 | Historian Karnik
turnin A Future Task #2964 | Ironforge 69.9 18.6 | High Explorer Magellas
turnin Passing the Burden | Ironforge 31.0 4.8 | Tymor
accept An Easy Pickup | Ironforge 31.0 4.8 | Tymor
accept Arcane Runes | Ironforge 31.0 4.8 | Tymor
turnin An Easy Pickup | Ironforge 70.9 94.6 | Xiggs Fuselighter
accept Signal for Pickup #3451 | Ironforge 70.9 94.6 | Xiggs Fuselighter
turnin Signal for Pickup #3451 | Ironforge 70.9 94.6 | Xiggs Fuselighter
accept Signal for Pickup #3483 | Ironforge 70.9 94.6 | Xiggs Fuselighter
turnin Signal for Pickup #3483 | Ironforge 70.9 94.6 | Xiggs Fuselighter
do Arcane Runes | Azshara 36.9 53.2
turnin Arcane Runes | Ironforge 31.0 4.8 ?
accept Assisting Arch Druid Staghelm #3790 | Ironforge 18.2 51.4 | Innkeeper Firebrew
accept A Little Slime Goes a Long Way #4512 | Ironforge 75.8 23.4 | Laris Geardawdle
turnin A Little Slime Goes a Long Way #4512 | Ironforge 75.8 23.4 | Laris Geardawdle
accept A Little Slime Goes a Long Way #4513 | Ironforge 75.8 23.4 | Laris Geardawdle
turnin A Little Slime Goes a Long Way #4513 | Ironforge 75.8 23.4 | Laris Geardawdle
accept The Smoldering Ruins of Thaurissan #3702 | Ironforge 38.4 55.3 | Royal Historian Archesonus
turnin The Smoldering Ruins of Thaurissan #3702 | Ironforge 38.4 55.3 | Royal Historian Archesonus
accept The Smoldering Ruins of Thaurissan #3701 | Ironforge 38.4 55.3 | Royal Historian Archesonus
accept A Call to Arms: The Plaguelands! #5090 | Ironforge 55.9 81.4 | Courier Hammerfall
do The Smoldering Ruins of Thaurissan #3701 | Burning Steppes 60.3 35.1
turnin The Smoldering Ruins of Thaurissan #3701 | Ironforge 38.4 55.3 | Royal Historian Archesonus
accept Dwarven Justice | Ironforge 71.5 15.7 | Curator Thorius
accept Taking Back Silithus #8275 | Ironforge 58.5 47.3 | Cenarion Emissary Jademoon
accept The New Frontier #1019 | Ironforge 55.9 81.4 | Courier Hammerfall
accept Kharan Mighthammer | Ironforge 39.1 56.2 | King Magni Bronzebeard
accept The Fate of the Kingdom | Ironforge 39.1 56.2 | King Magni Bronzebeard
turnin Kharan Mighthammer | Ironforge 39.1 56.2 ?
turnin The Fate of the Kingdom | Ironforge 39.1 56.2 ?
accept The Reason for the Season #7062 | Ironforge 30.3 59.4 | Goli Krumn
accept The Sovereign Imperative | Ironforge 32.2 63.3 | Lieutenant Rotimer
accept Dearest Colara, #8898 | Ironforge 32.6 66.2 | Tormek Stoneriver
accept Treats for Greatfather Winter | Ironforge 33.2 65.4 | Greatfather Winter
accept A Smokywood Pastures Thank You! #7045 | Ironforge 33.7 67.2 | Wulmort Jinglepocket
accept Metzen the Reindeer #8762 | Ironforge 33.7 67.2 | Wulmort Jinglepocket
accept Stolen Winter Veil Treats #7042 | Ironforge 33.7 67.2 | Wulmort Jinglepocket
accept The Alliance Needs Your Help! #8795 | Ironforge 27.5 73.3 | Master Sergeant Fizzlebolt
accept The Darkmoon Faire #7905 | Ironforge 31.6 78.4 | Melnan Darkstone
turnin A Smokywood Pastures Thank You! #7045 | Ironforge 33.2 65.4 | Greatfather Winter
accept Arrows Are For Sissies | Ironforge 19.6 51.8 | Artilleryman Sheldonore
accept Chicken Clucking for a Mint #8353 | Ironforge 18.2 51.4 | Innkeeper Firebrew
turnin Arrows Are For Sissies | Ironforge 19.6 51.8 | Artilleryman Sheldonore
turnin Chicken Clucking for a Mint #8353 | Ironforge 18.2 51.4 | Innkeeper Firebrew
accept A Donation of Mageweave #7804 | Ironforge 43.2 31.6 | Mistina Steelshield
accept A Donation of Silk #7803 | Ironforge 43.2 31.6 | Mistina Steelshield
accept A Donation of Wool #7802 | Ironforge 43.2 31.6 | Mistina Steelshield
accept Bronzebeard the Elder | Ironforge 29.2 17.0 | Elder Bronzebeard
turnin Bronzebeard the Elder | Ironforge 29.2 17.0 | Elder Bronzebeard
accept Incoming Gumdrop #8355 | Ironforge 36.4 3.6 | Talvash del Kissel
turnin Incoming Gumdrop #8355 | Ironforge 36.4 3.6 | Talvash del Kissel
turnin The Reason for the Season #7062 | Ironforge 77.5 11.8 | Historian Karnik
accept The Feast of Winter Veil #7063 | Ironforge 77.5 11.8 | Historian Karnik
accept The Alliance Needs Iron Bars! | Ironforge 65.0 65.4 | Corporal Carnes
accept The Alliance Needs Copper Bars! | Ironforge 64.4 67.3 | Sergeant Stonebrow
accept The Alliance Needs Thorium Bars! | Ironforge 63.9 68.4 | Dame Twinbraid
turnin The Alliance Needs Thorium Bars! | Ironforge 63.9 68.4 | Dame Twinbraid
accept One Commendation Signet #8814 | Ironforge 63.3 69.3 | Stormwind Commendation Officer
accept Ten Commendation Signets #8822 | Ironforge 63.3 69.3 | Stormwind Commendation Officer
accept The Alliance Needs More Thorium Bars! | Ironforge 63.9 68.4 | Dame Twinbraid
turnin The Alliance Needs Your Help! #8795 | Ironforge 61.0 73.8 | Field Marshal Snowfall
accept Thirty Signets for War Supplies #8850 | Ironforge 61.0 73.8 | Field Marshal Snowfall
accept The Alliance Needs Medium Leather! | Ironforge 58.5 75.2 | Private Porter
accept The Alliance Needs Thick Leather! | Ironforge 59.0 75.9 | Marta Finespindle
turnin Thirty Signets for War Supplies #8850 | Ironforge 61.0 73.8 ?
accept The Alliance Needs Light Leather! #8511 | Ironforge 57.6 76.4 | Bonnie Stoneflayer
turnin The Alliance Needs Light Leather! #8511 | Ironforge 57.6 76.4 | Bonnie Stoneflayer
accept The Alliance Needs Light Leather! #8512 | Ironforge 57.6 76.4 | Bonnie Stoneflayer
turnin The Alliance Needs Light Leather! #8512 | Ironforge 57.6 76.4 | Bonnie Stoneflayer
accept The Alliance Needs Linen Bandages! | Ironforge 55.4 76.3 | Sentinel Silversky
turnin The Alliance Needs Linen Bandages! | Ironforge 55.4 76.3 | Sentinel Silversky
accept The Alliance Needs More Linen Bandages! | Ironforge 55.4 76.3 | Sentinel Silversky
turnin The Alliance Needs More Linen Bandages! | Ironforge 55.4 76.3 | Sentinel Silversky
accept The Alliance Needs Silk Bandages! | Ironforge 55.1 77.7 | Nurse Stonefield
turnin The Alliance Needs Silk Bandages! | Ironforge 55.1 77.7 | Nurse Stonefield
accept The Alliance Needs More Silk Bandages! | Ironforge 55.1 77.7 | Nurse Stonefield
turnin The Alliance Needs More Silk Bandages! | Ironforge 55.1 77.7 | Nurse Stonefield
accept The Alliance Needs Runecloth Bandages! | Ironforge 54.2 77.8 | Keeper Moonshade
turnin The Alliance Needs Runecloth Bandages! | Ironforge 54.2 77.8 | Keeper Moonshade
accept The Alliance Needs More Runecloth Bandages! | Ironforge 54.2 77.8 | Keeper Moonshade
turnin The Alliance Needs More Runecloth Bandages! | Ironforge 54.2 77.8 | Keeper Moonshade
turnin The Alliance Needs Copper Bars! | Ironforge 64.4 67.3 | Sergeant Stonebrow
turnin The Alliance Needs More Thorium Bars! | Ironforge 63.9 68.4 | Dame Twinbraid
accept The Alliance Needs More Copper Bars! | Ironforge 64.4 67.3 | Sergeant Stonebrow
accept The Alliance Needs Rainbow Fin Albacore! | Ironforge 71.0 69.9 | Slicky Gastronome
accept The Alliance Needs Roast Raptor! | Ironforge 71.4 70.4 | Sarah Sadwhistle
turnin The Alliance Needs Rainbow Fin Albacore! | Ironforge 71.0 69.9 | Slicky Gastronome
turnin The Alliance Needs Roast Raptor! | Ironforge 71.4 70.4 | Sarah Sadwhistle
accept The Alliance Needs More Rainbow Fin Albacore! | Ironforge 71.0 69.9 | Slicky Gastronome
accept The Alliance Needs More Roast Raptor! | Ironforge 71.4 70.4 | Sarah Sadwhistle
turnin The Alliance Needs More Rainbow Fin Albacore! | Ironforge 71.0 69.9 | Slicky Gastronome
turnin The Alliance Needs More Roast Raptor! | Ironforge 71.4 70.4 | Sarah Sadwhistle
accept The Alliance Needs Spotted Yellowtail! | Ironforge 71.5 69.1 | Huntress Swiftriver
accept The Alliance Needs Arthas' Tears! | Ironforge 70.9 71.8 | Sergeant Major Germaine
turnin The Alliance Needs More Copper Bars! | Ironforge 64.4 67.3 | Sergeant Stonebrow
turnin The Alliance Needs Iron Bars! | Ironforge 65.0 65.4 | Corporal Carnes
accept The Alliance Needs More Iron Bars! | Ironforge 65.0 65.4 | Corporal Carnes
turnin The Alliance Needs More Iron Bars! | Ironforge 65.0 65.4 | Corporal Carnes
accept The Alliance Needs Purple Lotus! | Ironforge 71.9 71.3 | Master Nightsong
accept The Alliance Needs Stranglekelp! | Ironforge 70.9 72.6 | Private Draxlegauge
turnin One Commendation Signet #8814 | Ironforge 69.7 46.0 | Officer Porterhouse
turnin Ten Commendation Signets #8822 | Ironforge 69.7 46.0 | Officer Porterhouse
accept One Commendation Signet #8838 | Ironforge 69.7 46.0 | Officer Porterhouse
accept Ten Commendation Signets #8839 | Ironforge 69.7 46.0 | Officer Porterhouse
turnin One Commendation Signet #8838 | Ironforge 69.7 46.0 | Officer Porterhouse
turnin Ten Commendation Signets #8839 | Ironforge 69.7 46.0 | Officer Porterhouse
accept One Commendation Signet #8811 | Ironforge 61.2 69.4 | Darnassus Commendation Officer
accept Ten Commendation Signets #8819 | Ironforge 61.2 69.4 | Darnassus Commendation Officer
turnin The Feast of Winter Veil #7063 | Ironforge 39.1 56.2 | King Magni Bronzebeard
accept An Earnest Proposition #8908 | Ironforge 43.5 52.6 | Deliana
do Treats for Greatfather Winter | Westfall 46.6 19.6
do The Alliance Needs Stranglekelp! | Westfall 28.4 70.3
turnin Treats for Greatfather Winter | Ironforge 33.2 65.4 | Greatfather Winter
accept Bodley's Unfortunate Fate #8960 | Ironforge 43.5 52.6 | Deliana
turnin Bodley's Unfortunate Fate #8960 | Ironforge 43.5 52.6 ?
accept Just Compensation #8937 | Ironforge 43.5 52.6 | Deliana
turnin Just Compensation #8937 | Ironforge 43.5 52.6 | Deliana
accept In Search of Anthion #8929 | Ironforge 43.5 52.6 | Deliana
turnin The Alliance Needs Stranglekelp! | Ironforge 70.9 72.6 | Private Draxlegauge
accept The Alliance Needs More Stranglekelp! | Ironforge 70.9 72.6 | Private Draxlegauge
do Metzen the Reindeer #8762 | Badlands 41.1 15.3
turnin Metzen the Reindeer #8762 | Ironforge 33.7 67.2 | Wulmort Jinglepocket
accept The Hero of the Day #8763 | Ironforge 33.7 67.2 | Wulmort Jinglepocket
do A Donation of Mageweave #7804 | Hillsbrad Foothills 45.2 28.3
turnin A Donation of Mageweave #7804 | Ironforge 43.2 31.6 | Mistina Steelshield
accept Just Compensation #8936 | Ironforge 43.5 52.6 | Deliana
turnin Just Compensation #8936 | Ironforge 43.5 52.6 | Deliana
accept Just Compensation #8932 | Ironforge 43.5 52.6 | Deliana
turnin Just Compensation #8932 | Ironforge 43.5 52.6 | Deliana
accept Just Compensation #8926 | Ironforge 43.5 52.6 | Deliana
turnin Just Compensation #8926 | Ironforge 43.5 52.6 | Deliana
accept Just Compensation #8931 | Ironforge 43.5 52.6 | Deliana
turnin Just Compensation #8931 | Ironforge 43.5 52.6 | Deliana
accept Just Compensation #8933 | Ironforge 43.5 52.6 | Deliana
turnin Just Compensation #8933 | Ironforge 43.5 52.6 | Deliana
accept Just Compensation #8934 | Ironforge 43.5 52.6 | Deliana
turnin Just Compensation #8934 | Ironforge 43.5 52.6 | Deliana
accept Just Compensation #8935 | Ironforge 43.5 52.6 | Deliana
turnin Just Compensation #8935 | Ironforge 43.5 52.6 | Deliana
accept Saving the Best for Last #9005 | Ironforge 43.5 52.6 | Deliana
turnin Saving the Best for Last #9005 | Ironforge 43.5 52.6 | Deliana
accept Saving the Best for Last #9001 | Ironforge 43.5 52.6 | Deliana
turnin Saving the Best for Last #9001 | Ironforge 43.5 52.6 | Deliana
accept Saving the Best for Last #9002 | Ironforge 43.5 52.6 | Deliana
turnin Saving the Best for Last #9002 | Ironforge 43.5 52.6 | Deliana
accept Saving the Best for Last #9006 | Ironforge 43.5 52.6 | Deliana
turnin Saving the Best for Last #9006 | Ironforge 43.5 52.6 | Deliana
accept Saving the Best for Last #9004 | Ironforge 43.5 52.6 | Deliana
turnin Saving the Best for Last #9004 | Ironforge 43.5 52.6 | Deliana
accept Saving the Best for Last #9003 | Ironforge 43.5 52.6 | Deliana
turnin Saving the Best for Last #9003 | Ironforge 43.5 52.6 | Deliana
accept Saving the Best for Last #9000 | Ironforge 43.5 52.6 | Deliana
turnin Saving the Best for Last #9000 | Ironforge 43.5 52.6 | Deliana
accept Saving the Best for Last #8999 | Ironforge 43.5 52.6 | Deliana
turnin Saving the Best for Last #8999 | Ironforge 43.5 52.6 | Deliana
accept A Donation of Mageweave #7809 | Ironforge 74.1 48.2 | Bubulo Acerbus
do A Donation of Silk #7803 | Duskwood 25.1 38.2
do A Donation of Wool #7802 | Duskwood 25.1 38.2
turnin A Donation of Silk #7803 | Ironforge 43.2 31.6 | Mistina Steelshield
turnin A Donation of Wool #7802 | Ironforge 43.2 31.6 | Mistina Steelshield
accept A Donation of Runecloth #7805 | Ironforge 43.2 31.6 | Mistina Steelshield
accept To Show Due Judgment | Ironforge 24.7 8.2 | High Priest Rohan
do The Alliance Needs Medium Leather! | The Barrens 39.2 11.8
turnin The Alliance Needs Medium Leather! | Ironforge 58.5 75.2 | Private Porter
accept The Alliance Needs More Medium Leather! | Ironforge 58.5 75.2 | Private Porter
do The Alliance Needs Thick Leather! | Dustwallow Marsh 43.0 82.1
turnin The Alliance Needs Thick Leather! | Ironforge 59.0 75.9 | Marta Finespindle
accept The Alliance Needs More Thick Leather! | Ironforge 59.0 75.9 | Marta Finespindle
do The Alliance Needs Spotted Yellowtail! | The Hinterlands 28.0 58.0
turnin The Alliance Needs Spotted Yellowtail! | Ironforge 71.5 69.1 | Huntress Swiftriver
accept The Alliance Needs More Spotted Yellowtail! | Ironforge 71.5 69.1 | Huntress Swiftriver
do The Alliance Needs Arthas' Tears! | Western Plaguelands 45.8 67.2
turnin The Alliance Needs Arthas' Tears! | Ironforge 70.9 71.8 | Sergeant Major Germaine
accept The Alliance Needs More Arthas' Tears! | Ironforge 70.9 71.8 | Sergeant Major Germaine
do The Alliance Needs Purple Lotus! | Stranglethorn Vale 29.8 19.1
turnin The Alliance Needs Purple Lotus! | Ironforge 71.9 71.3 | Master Nightsong
accept The Alliance Needs More Purple Lotus! | Ironforge 71.9 71.3 | Master Nightsong
do An Earnest Proposition #8908 | Winterspring 54.6 10.7
turnin An Earnest Proposition #8908 | Ironforge 43.5 52.6 | Deliana
accept A Supernatural Device #8922 | Ironforge 43.5 52.6 | Deliana
do The Alliance Needs More Stranglekelp! | Westfall 28.4 70.3
turnin The Alliance Needs More Stranglekelp! | Ironforge 70.9 72.6 | Private Draxlegauge
accept A Donation of Silk #7808 | Ironforge 74.1 48.2 | Bubulo Acerbus
do The Hero of the Day #8763 | Badlands 45.4 81.4
do A Donation of Mageweave #7809 | Hillsbrad Foothills 45.2 28.3
turnin A Donation of Mageweave #7809 | Ironforge 74.1 48.2 | Bubulo Acerbus
accept A Donation of Wool #7807 | Ironforge 74.1 48.2 | Bubulo Acerbus
do A Donation of Runecloth #7805 | Elwynn Forest 32.1 50.0
turnin A Donation of Runecloth #7805 | Ironforge 43.2 31.6 | Mistina Steelshield
accept Additional Runecloth #7806 | Ironforge 43.2 31.6 | Mistina Steelshield
do The Alliance Needs More Medium Leather! | The Barrens 39.2 11.8
turnin The Alliance Needs More Medium Leather! | Ironforge 58.5 75.2 | Private Porter
accept An Earnest Proposition #8910 | Ironforge 43.5 52.6 | Deliana
do The Alliance Needs More Thick Leather! | Dustwallow Marsh 43.0 82.1
turnin The Alliance Needs More Thick Leather! | Ironforge 59.0 75.9 | Marta Finespindle
do The Alliance Needs More Spotted Yellowtail! | The Hinterlands 28.0 58.0
turnin The Alliance Needs More Spotted Yellowtail! | Ironforge 71.5 69.1 | Huntress Swiftriver
do The Alliance Needs More Arthas' Tears! | Western Plaguelands 45.8 67.2
do The Alliance Needs More Purple Lotus! | Stranglethorn Vale 29.8 19.1
do A Donation of Silk #7808 | Duskwood 25.1 38.2
do A Donation of Wool #7807 | Duskwood 25.1 38.2
do Additional Runecloth #7806 | Elwynn Forest 32.1 50.0
do An Earnest Proposition #8910 | Winterspring 54.6 10.7
turnin The Alliance Needs More Arthas' Tears! | Ironforge 70.9 71.8 | Sergeant Major Germaine
turnin The Alliance Needs More Purple Lotus! | Ironforge 71.9 71.3 | Master Nightsong
turnin A Donation of Silk #7808 | Ironforge 74.1 48.2 | Bubulo Acerbus
turnin A Donation of Wool #7807 | Ironforge 74.1 48.2 | Bubulo Acerbus
accept A Donation of Runecloth #7811 | Ironforge 74.1 48.2 | Bubulo Acerbus
turnin An Earnest Proposition #8910 | Ironforge 43.5 52.6 | Deliana
accept An Earnest Proposition #8911 | Ironforge 43.5 52.6 | Deliana
turnin Additional Runecloth #7806 | Ironforge 43.2 31.6 | Mistina Steelshield
do A Donation of Runecloth #7811 | Elwynn Forest 32.1 50.0
do An Earnest Proposition #8911 | Winterspring 54.6 10.7
turnin A Donation of Runecloth #7811 | Ironforge 74.1 48.2 | Bubulo Acerbus
accept Additional Runecloth #7812 | Ironforge 74.1 48.2 | Bubulo Acerbus
turnin An Earnest Proposition #8911 | Ironforge 43.5 52.6 | Deliana
accept An Earnest Proposition #8909 | Ironforge 43.5 52.6 | Deliana
do Additional Runecloth #7812 | Elwynn Forest 32.1 50.0
do An Earnest Proposition #8909 | Winterspring 54.6 10.7
turnin Additional Runecloth #7812 | Ironforge 74.1 48.2 | Bubulo Acerbus
turnin An Earnest Proposition #8909 | Ironforge 43.5 52.6 | Deliana
accept An Earnest Proposition #8907 | Ironforge 43.5 52.6 | Deliana
do An Earnest Proposition #8907 | Winterspring 54.6 10.7
turnin An Earnest Proposition #8907 | Ironforge 43.5 52.6 | Deliana
accept An Earnest Proposition #8906 | Ironforge 43.5 52.6 | Deliana
do An Earnest Proposition #8906 | Winterspring 54.6 10.7
turnin An Earnest Proposition #8906 | Ironforge 43.5 52.6 | Deliana
accept An Earnest Proposition #8905 | Ironforge 43.5 52.6 | Deliana
do An Earnest Proposition #8905 | Winterspring 54.6 10.7
turnin An Earnest Proposition #8905 | Ironforge 43.5 52.6 | Deliana
accept An Earnest Proposition #8912 | Ironforge 43.5 52.6 | Deliana
do An Earnest Proposition #8912 | Winterspring 54.6 10.7
turnin An Earnest Proposition #8912 | Ironforge 43.5 52.6 | Deliana
accept One Commendation Signet #8834 | Ironforge 43.2 46.5 | Officer Ironbeard
accept Ten Commendation Signets #8835 | Ironforge 43.2 46.5 | Officer Ironbeard
turnin One Commendation Signet #8834 | Ironforge 43.2 46.5 | Officer Ironbeard
turnin Ten Commendation Signets #8835 | Ironforge 43.2 46.5 | Officer Ironbeard
accept One Commendation Signet #8812 | Ironforge 58.6 72.6 | Gnomeregan Commendation Officer
accept Ten Commendation Signets #8820 | Ironforge 58.6 72.6 | Gnomeregan Commendation Officer
turnin One Commendation Signet #8812 | Ironforge 43.2 46.5 | Officer Ironbeard
turnin Ten Commendation Signets #8820 | Ironforge 43.2 46.5 | Officer Ironbeard
accept One Commendation Signet #8813 | Ironforge 61.1 77.0 | Ironforge Commendation Officer
accept Ten Commendation Signets #8821 | Ironforge 61.1 77.0 | Ironforge Commendation Officer
# Turned in outside Ironforge: on your way out of the zone.
turnin Simple Subterfugin' | Dun Morogh 25.2 44.4 | Onin MacHammar
turnin The Slaughtered Lamb | Stormwind City 39.2 85.2 | Gakin the Darkbinder
turnin Desperate Prayer #5639 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin Returning Home #5633 | Darnassus 39.5 81.2 | Priestess Alathea
turnin Return to Brock | Loch Modan 37.0 47.8 | Brock Stoneseeker
turnin The Hunter's Path #6721 | Teldrassil 56.7 59.5 | Dazalar
turnin The Hunter's Path #6075 | Dun Morogh 45.8 53.0 | Grif Wildheart
turnin Supplying the Front | Loch Modan 23.7 74.3 | Thorvald Deepforge
turnin Tome of Divinity #3681 | Stormwind City 50.5 47.5 | Duthorian Rall
turnin The Tome of Divinity #1783 | Dun Morogh 78.3 58.1 | Narm Faulk
turnin Powder to Ironband | Loch Modan 37.2 47.4 | Jern Hornhelm
turnin Find Bingles | Loch Modan 63.6 47.9 | Bingles Blastenheimer
turnin Report to Jennea | Stormwind City 49.6 85.8 | Jennea Cannon
turnin Speak with Shoni | Stormwind City 62.6 34.1 | Shoni the Shilent
turnin Gearing Redridge | Redridge Mountains 25.9 47.3 | Verner Osgood
turnin Kingly Shakedown | Stormwind City 78.3 71.1 | Renzik "The Shiv"
turnin Gakin's Summons #1717 | Stormwind City 39.2 85.2 | Gakin the Darkbinder
turnin Arcane Feedback #5677 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin Elune's Grace #5675 | Darnassus 39.5 81.2 | Priestess Alathea
turnin Ineptitude + Chemicals = Fun #1074 | Stonetalon Mountains 59.5 67.2 | Gaxim Rustfizzle
turnin The Day After | Dun Morogh 45.9 49.4 | Ozzie Togglevolt
turnin The Brassbolts Brothers #1179 | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
turnin Tome of the Cabal #1804 | The Barrens 62.6 35.5 | Strahad Farsan
turnin Reclaimers' Business in Desolace | Desolace 66.2 9.6 | Kreldig Ungor
turnin Further Mysteries | Hillsbrad Foothills 48.1 59.1 | Magistrate Henry Maleb
turnin Knowledge of the Orb of Orahil #4965 | The Barrens 62.5 35.4 | Menara Voidrender
turnin Ironband Wants You! | Loch Modan 65.9 65.6 | Prospector Ironband
turnin Theldurin the Lost | Badlands 51.4 76.9 | Theldurin the Lost
turnin Forbidden Knowledge | Badlands 51.4 76.9 | Theldurin the Lost
turnin Summon Felsteed #4487 | The Barrens 62.6 35.5 | Strahad Farsan
turnin The Tome of Nobility #4486 | Stormwind City 50.5 47.5 | Duthorian Rall
turnin I Know A Guy... | Tanaris 52.6 28.1 | Dirge Quikcleave
turnin Alliance Trauma | Dustwallow Marsh 67.8 49.0 | Doctor Gustaf VanHowzen
turnin I Got Nothin' Left! | Dustwallow Marsh 58.6 60.1 | Nat Pagle
turnin The Brassbolts Brothers #2769 | Thousand Needles 78.1 77.1 | Wizzle Brassbolts
turnin Goblin Engineering #3629 | Tanaris 52.5 27.3 | Nixx Sprocketspring
turnin At Last! | Loch Modan 18.2 84.0 | Mountaineer Pebblebitty
turnin Seeing What Happens #2946 | Tanaris 37.6 81.4 | Uldum Pedestal
turnin Assisting Arch Druid Staghelm #3790 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
turnin A Call to Arms: The Plaguelands! #5090 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin Dwarven Justice | Searing Gorge 41.1 25.6 | Dying Archaeologist
turnin Taking Back Silithus #8275 | Silithus 51.2 38.3 | Windcaller Proudhorn
turnin The New Frontier #1019 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
turnin The Sovereign Imperative | Alterac Mountains 39.5 81.2 | Lieutenant Haggerdin
turnin Dearest Colara, #8898 | Stormwind City 61.7 75.5 | Colara Dean
turnin Stolen Winter Veil Treats #7042 | Alterac Mountains 37.3 71.2 | The Abominable Greench
turnin The Darkmoon Faire #7905 | Elwynn Forest 41.5 68.9 | Gelvas Grimegate
turnin One Commendation Signet #8811 | Stormwind City 62.4 74.5 | Officer Maloof
turnin Ten Commendation Signets #8819 | Stormwind City 62.4 74.5 | Officer Maloof
turnin In Search of Anthion #8929 | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
turnin To Show Due Judgment | Stormwind City 48.4 50.2 | Lord Grayson Shadowbreaker
turnin A Supernatural Device #8922 | Tanaris 52.5 27.2 | Mux Manascrambler
turnin The Hero of the Day #8763 | Undercity 67.3 38.0 | Holly Preserver
turnin One Commendation Signet #8813 | Darnassus 38.2 38.6 | Officer Lunalight
turnin Ten Commendation Signets #8821 | Darnassus 38.2 38.6 | Officer Lunalight
]==] },
{ name = "Ironforge 1-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Ironforge (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept A Carefully Wrapped Present | Ironforge 33.9 65.7 | Carefully Wrapped Present
accept A Gently Shaken Gift #8788 | Ironforge 33.5 65.6 | Gently Shaken Gift
accept A Festive Gift | Ironforge 34.0 65.9 | Festive Gift
turnin A Gently Shaken Gift #8788 | Ironforge 33.5 65.6 | Gently Shaken Gift
accept A Gently Shaken Gift #8767 | Ironforge 33.5 65.6 | Gently Shaken Gift
accept A Gaily Wrapped Present | Ironforge 33.8 66.4 | Gaily Wrapped Present
accept In Search of Menara Voidrender #4736 | Ironforge 50.4 5.7 | Briarthorn
accept Forbidden Knowledge | Ironforge 50.8 5.6 | Gerrig Bonegrip
accept Theldurin the Lost | Ironforge 50.8 5.6 | Gerrig Bonegrip
turnin A Gaily Wrapped Present | Ironforge 33.8 66.4 | Gaily Wrapped Present
turnin A Gently Shaken Gift #8767 | Ironforge 33.5 65.6 | Gently Shaken Gift
turnin A Festive Gift | Ironforge 34.0 65.9 | Festive Gift
turnin A Carefully Wrapped Present | Ironforge 33.9 65.7 | Carefully Wrapped Present
accept A Ticking Present | Ironforge 33.9 66.7 | Ticking Present
turnin A Ticking Present | Ironforge 33.9 66.7 | Ticking Present
accept Membership Card Renewal #3645 | Ironforge 69.6 50.3 | Tinkmaster Overspark
turnin Membership Card Renewal #3645 | Ironforge 69.6 50.3 | Tinkmaster Overspark
accept The Alliance Needs Iron Bars! | Ironforge 65.0 65.4 | Corporal Carnes
accept The Alliance Needs Copper Bars! | Ironforge 64.4 67.3 | Sergeant Stonebrow
accept The Alliance Needs Thorium Bars! | Ironforge 63.9 68.4 | Dame Twinbraid
accept The Alliance Needs Rainbow Fin Albacore! | Ironforge 71.0 69.9 | Slicky Gastronome
accept The Alliance Needs Roast Raptor! | Ironforge 71.4 70.4 | Sarah Sadwhistle
accept The Alliance Needs Spotted Yellowtail! | Ironforge 71.5 69.1 | Huntress Swiftriver
turnin The Alliance Needs Roast Raptor! | Ironforge 71.4 70.4 | Sarah Sadwhistle
accept The Alliance Needs Arthas' Tears! | Ironforge 70.9 71.8 | Sergeant Major Germaine
accept The Alliance Needs More Roast Raptor! | Ironforge 71.4 70.4 | Sarah Sadwhistle
accept The Alliance Needs Purple Lotus! | Ironforge 71.9 71.3 | Master Nightsong
accept The Alliance Needs Stranglekelp! | Ironforge 70.9 72.6 | Private Draxlegauge
turnin The Alliance Needs Rainbow Fin Albacore! | Ironforge 71.0 69.9 | Slicky Gastronome
accept The Alliance Needs More Rainbow Fin Albacore! | Ironforge 71.0 69.9 | Slicky Gastronome
accept The Alliance Needs Light Leather! #8511 | Ironforge 57.6 76.4 | Bonnie Stoneflayer
accept The Alliance Needs Medium Leather! | Ironforge 58.5 75.2 | Private Porter
accept The Alliance Needs Thick Leather! | Ironforge 59.0 75.9 | Marta Finespindle
accept The Alliance Needs Linen Bandages! | Ironforge 55.4 76.3 | Sentinel Silversky
accept The Alliance Needs Silk Bandages! | Ironforge 55.1 77.7 | Nurse Stonefield
turnin The Alliance Needs Silk Bandages! | Ironforge 55.1 77.7 | Nurse Stonefield
accept The Alliance Needs More Silk Bandages! | Ironforge 55.1 77.7 | Nurse Stonefield
accept The Alliance Needs Runecloth Bandages! | Ironforge 54.2 77.8 | Keeper Moonshade
turnin The Alliance Needs More Silk Bandages! | Ironforge 55.1 77.7 | Nurse Stonefield
turnin The Alliance Needs Runecloth Bandages! | Ironforge 54.2 77.8 | Keeper Moonshade
accept The Alliance Needs More Runecloth Bandages! | Ironforge 54.2 77.8 | Keeper Moonshade
turnin The Alliance Needs More Runecloth Bandages! | Ironforge 54.2 77.8 | Keeper Moonshade
turnin The Alliance Needs Linen Bandages! | Ironforge 55.4 76.3 | Sentinel Silversky
accept The Alliance Needs More Linen Bandages! | Ironforge 55.4 76.3 | Sentinel Silversky
turnin The Alliance Needs More Linen Bandages! | Ironforge 55.4 76.3 | Sentinel Silversky
turnin The Alliance Needs Light Leather! #8511 | Ironforge 57.6 76.4 | Bonnie Stoneflayer
accept The Alliance Needs Light Leather! #8512 | Ironforge 57.6 76.4 | Bonnie Stoneflayer
turnin The Alliance Needs Copper Bars! | Ironforge 64.4 67.3 | Sergeant Stonebrow
turnin The Alliance Needs Thorium Bars! | Ironforge 63.9 68.4 | Dame Twinbraid
accept The Alliance Needs More Copper Bars! | Ironforge 64.4 67.3 | Sergeant Stonebrow
turnin The Alliance Needs More Copper Bars! | Ironforge 64.4 67.3 | Sergeant Stonebrow
turnin The Alliance Needs Iron Bars! | Ironforge 65.0 65.4 | Corporal Carnes
accept The Alliance Needs More Iron Bars! | Ironforge 65.0 65.4 | Corporal Carnes
turnin The Alliance Needs More Iron Bars! | Ironforge 65.0 65.4 | Corporal Carnes
accept Could I get a Fishing Flier? #8228 | Ironforge 28.2 75.0 | Barrus
accept The Alliance Needs Your Help! #8795 | Ironforge 27.5 73.3 | Master Sergeant Fizzlebolt
turnin Could I get a Fishing Flier? #8228 | Ironforge 28.2 75.0 | Barrus
turnin The Alliance Needs Your Help! #8795 | Ironforge 61.0 73.8 | Field Marshal Snowfall
accept Bronzebeard the Elder | Ironforge 29.2 17.0 | Elder Bronzebeard
turnin Bronzebeard the Elder | Ironforge 29.2 17.0 | Elder Bronzebeard
do The Alliance Needs Spotted Yellowtail! | The Hinterlands 28.0 58.0
do The Alliance Needs Arthas' Tears! | Western Plaguelands 45.8 67.2
do The Alliance Needs Purple Lotus! | Stranglethorn Vale 29.8 19.1
do The Alliance Needs Stranglekelp! | Westfall 28.4 70.3
do The Alliance Needs Medium Leather! | The Barrens 39.2 11.8
do The Alliance Needs Thick Leather! | Dustwallow Marsh 43.0 82.1
turnin The Alliance Needs Spotted Yellowtail! | Ironforge 71.5 69.1 | Huntress Swiftriver
accept The Alliance Needs More Spotted Yellowtail! | Ironforge 71.5 69.1 | Huntress Swiftriver
turnin The Alliance Needs Arthas' Tears! | Ironforge 70.9 71.8 | Sergeant Major Germaine
turnin The Alliance Needs Purple Lotus! | Ironforge 71.9 71.3 | Master Nightsong
accept The Alliance Needs More Arthas' Tears! | Ironforge 70.9 71.8 | Sergeant Major Germaine
accept The Alliance Needs More Purple Lotus! | Ironforge 71.9 71.3 | Master Nightsong
turnin The Alliance Needs Stranglekelp! | Ironforge 70.9 72.6 | Private Draxlegauge
accept The Alliance Needs More Stranglekelp! | Ironforge 70.9 72.6 | Private Draxlegauge
turnin The Alliance Needs Medium Leather! | Ironforge 58.5 75.2 | Private Porter
turnin The Alliance Needs Thick Leather! | Ironforge 59.0 75.9 | Marta Finespindle
accept The Alliance Needs More Medium Leather! | Ironforge 58.5 75.2 | Private Porter
accept The Alliance Needs More Thick Leather! | Ironforge 59.0 75.9 | Marta Finespindle
do The Alliance Needs More Spotted Yellowtail! | The Hinterlands 28.0 58.0
do The Alliance Needs More Arthas' Tears! | Western Plaguelands 45.8 67.2
do The Alliance Needs More Purple Lotus! | Stranglethorn Vale 29.8 19.1
do The Alliance Needs More Stranglekelp! | Westfall 28.4 70.3
do The Alliance Needs More Medium Leather! | The Barrens 39.2 11.8
do The Alliance Needs More Thick Leather! | Dustwallow Marsh 43.0 82.1
turnin The Alliance Needs More Roast Raptor! | Ironforge 71.4 70.4 | Sarah Sadwhistle
turnin The Alliance Needs More Rainbow Fin Albacore! | Ironforge 71.0 69.9 | Slicky Gastronome
turnin The Alliance Needs More Spotted Yellowtail! | Ironforge 71.5 69.1 | Huntress Swiftriver
turnin The Alliance Needs More Arthas' Tears! | Ironforge 70.9 71.8 | Sergeant Major Germaine
turnin The Alliance Needs More Purple Lotus! | Ironforge 71.9 71.3 | Master Nightsong
turnin The Alliance Needs More Stranglekelp! | Ironforge 70.9 72.6 | Private Draxlegauge
turnin The Alliance Needs More Medium Leather! | Ironforge 58.5 75.2 | Private Porter
turnin The Alliance Needs Light Leather! #8512 | Ironforge 57.6 76.4 | Bonnie Stoneflayer
turnin The Alliance Needs More Thick Leather! | Ironforge 59.0 75.9 | Marta Finespindle
# Turned in outside Ironforge: on your way out of the zone.
turnin In Search of Menara Voidrender #4736 | The Barrens 62.5 35.4 | Menara Voidrender
turnin Forbidden Knowledge | Badlands 51.4 76.9 | Theldurin the Lost
turnin Theldurin the Lost | Badlands 51.4 76.9 | Theldurin the Lost
]==] },
{ name = "Thunder Bluff 10-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Thunder Bluff (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Investigate the Scourge of Thunder Bluff | Thunder Bluff 31.1 71.4 | Lieutenant Lisande
accept Preparation for Ceremony | Thunder Bluff 37.8 59.6 | Eyahn Eagletalon
accept Gathering Leather | Thunder Bluff 44.4 44.7 | Veren Tallstrider
turnin Gathering Leather | Thunder Bluff 44.4 44.7 | Veren Tallstrider
accept Kodo Hide Bag | Thunder Bluff 44.4 44.7 | Veren Tallstrider
turnin Kodo Hide Bag | Thunder Bluff 44.4 44.7 | Veren Tallstrider
do Investigate the Scourge of Thunder Bluff | Elwynn Forest 34.0 55.6
do Preparation for Ceremony | Mulgore 37.8 22.3
turnin Investigate the Scourge of Thunder Bluff | Thunder Bluff 31.1 71.4 | Lieutenant Lisande
turnin Preparation for Ceremony | Thunder Bluff 37.8 59.6 | Eyahn Eagletalon
accept Rites of the Earthmother #776 | Thunder Bluff 60.3 51.7 | Cairne Bloodhoof
do Rites of the Earthmother #776 | Mulgore 51.2 24.8
turnin Rites of the Earthmother #776 | Thunder Bluff 60.3 51.7 | Cairne Bloodhoof
accept Tal the Wind Rider Master | Thunder Bluff 45.8 55.8 | Ahanu
accept Heeding the Call #5928 | Thunder Bluff 45.8 64.7 | Innkeeper Pala
accept Sergra Darkthorn | Thunder Bluff 61.5 80.9 | Melor Stonehoof
accept The Hunter's Path #6065 | Thunder Bluff 58.5 88.3 | Kary Thunderhorn
turnin Tal the Wind Rider Master | Thunder Bluff 47.0 49.8 | Tal
accept Return to Jahan | Thunder Bluff 47.0 49.8 | Tal
turnin Heeding the Call #5928 | Thunder Bluff 76.5 27.2 | Turak Runetotem
accept Body and Heart #6002 | Thunder Bluff 76.5 27.2 | Turak Runetotem
accept Moonglade #5922 | Thunder Bluff 76.5 27.2 | Turak Runetotem
accept The Barrens Oases | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
accept Testing an Enemy's Strength | Thunder Bluff 70.1 29.5 | Rahauro
accept Searching for the Lost Satchel | Thunder Bluff 70.1 29.5 | Rahauro
turnin Testing an Enemy's Strength | Thunder Bluff 70.1 29.5 | Rahauro
turnin Searching for the Lost Satchel | Thunder Bluff 70.1 29.5 ?
turnin Body and Heart #6002 | Thunder Bluff 76.5 27.2 | Turak Runetotem
accept Touch of Weakness #5661 | Thunder Bluff 25.3 15.3 | Miles Welsh
accept Call of Fire #1523 | Thunder Bluff 22.0 18.8 | Beram Skychaser
accept Until Death Do Us Part | Thunder Bluff 28.9 26.4 | Clarice Foster
accept Nara Wildmane | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
turnin Nara Wildmane | Thunder Bluff 75.6 31.6 | Nara Wildmane
accept Forsaken Aid | Thunder Bluff 69.8 30.9 | Magatha Grimtotem
turnin Forsaken Aid | Thunder Bluff 22.8 20.9 | Apothecary Zamah
accept Journey to Tarren Mill | Thunder Bluff 22.8 20.9 | Apothecary Zamah
accept Serpentbloom | Thunder Bluff 22.8 20.9 | Apothecary Zamah
accept Lessons Anew #6126 | Thunder Bluff 76.5 27.2 | Turak Runetotem
do Serpentbloom | The Barrens 49.1 33.5
turnin Serpentbloom | Thunder Bluff 22.8 20.9 | Apothecary Zamah
accept A Lesson to Learn #26 | Thunder Bluff 76.5 27.2 | Turak Runetotem
accept Leaders of the Fang | Thunder Bluff 75.6 31.6 | Nara Wildmane
turnin Leaders of the Fang | Thunder Bluff 75.6 31.6 | Nara Wildmane
accept The Flying Machine Airport | Thunder Bluff 22.8 20.9 | Apothecary Zamah
turnin The Flying Machine Airport | Thunder Bluff 22.8 20.9 | Apothecary Zamah
accept Call of Water #1529 | Thunder Bluff 25.2 20.5 | Xanis Flameweaver
accept Devouring Plague #5646 | Thunder Bluff 25.6 20.7 | Father Cobb
accept Shadowguard #5642 | Thunder Bluff 25.3 15.3 | Miles Welsh
accept The Ashenvale Hunt #742 | Thunder Bluff 44.3 58.8 | Bluff Runner Windstrider
accept The Sacred Flame #1195 | Thunder Bluff 55.0 51.4 | Zangen Stonehoof
turnin The Sacred Flame #1195 | Thunder Bluff 55.0 51.4 | Zangen Stonehoof
accept Arikara | Thunder Bluff 69.8 30.9 | Magatha Grimtotem
accept The Sacred Flame #1196 | Thunder Bluff 55.0 51.4 | Zangen Stonehoof
accept Chimaeric Horn | Thunder Bluff 39.0 56.0 | Orm Stonehoof
accept Steelsnap | Thunder Bluff 61.5 80.9 | Melor Stonehoof
do Chimaeric Horn | Stonetalon Mountains 33.6 74.7
do Steelsnap | Thousand Needles 17.8 19.8
turnin Chimaeric Horn | Thunder Bluff 39.0 56.0 | Orm Stonehoof
accept Brutal Helm | Thunder Bluff 39.0 56.0 | Orm Stonehoof
turnin Brutal Helm | Thunder Bluff 39.0 56.0 | Orm Stonehoof
turnin Steelsnap | Thunder Bluff 61.5 80.9 | Melor Stonehoof
accept A Vengeful Fate | Thunder Bluff 36.0 59.9 | Auld Stonespire
turnin A Vengeful Fate | Thunder Bluff 36.0 59.9 | Auld Stonespire
accept The Islander | Thunder Bluff 57.2 87.4 | Torm Ragetotem
accept Call of Air #1532 | Thunder Bluff 25.2 20.5 | Xanis Flameweaver
accept Frostmaw | Thunder Bluff 61.5 80.9 | Melor Stonehoof
turnin Frostmaw | Thunder Bluff 61.5 80.9 | Melor Stonehoof
accept Compendium of the Fallen | Thunder Bluff 34.4 46.9 | Sage Truthseeker
turnin Compendium of the Fallen | Thunder Bluff 34.4 46.9 | Sage Truthseeker
accept Deadmire | Thunder Bluff 61.5 80.9 | Melor Stonehoof
do Deadmire | Dustwallow Marsh 48.8 56.8
turnin Deadmire | Thunder Bluff 61.5 80.9 | Melor Stonehoof
accept Tabetha's Task | Thunder Bluff 25.7 14.2 | Ursyn Ghull
accept The Platinum Discs #2440 | Thunder Bluff 34.4 46.9 | Sage Truthseeker
turnin The Platinum Discs #2440 | Thunder Bluff 46.6 33.2 | Bena Winterhoof
accept Portents of Uldum #2965 | Thunder Bluff 34.4 46.9 | Sage Truthseeker
turnin Portents of Uldum #2965 | Thunder Bluff 75.6 31.6 | Nara Wildmane
accept A Future Task #2968 | Thunder Bluff 75.6 31.6 | Nara Wildmane
accept Seeing What Happens #2966 | Thunder Bluff 75.6 31.6 | Nara Wildmane
turnin A Future Task #2968 | Thunder Bluff 34.4 46.9 | Sage Truthseeker
accept Assisting Arch Druid Runetotem #3762 | Thunder Bluff 45.8 64.7 | Innkeeper Pala
turnin Assisting Arch Druid Runetotem #3762 | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
accept Un'Goro Soil #3761 | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
do Un'Goro Soil #3761 | Un'Goro Crater 57.3 61.8
turnin Un'Goro Soil #3761 | Thunder Bluff 77.5 22.0 | Ghede
accept Morrowgrain Research #3782 | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
accept Magatha's Payment to Jediga | Thunder Bluff 69.8 30.9 | Magatha Grimtotem
turnin Morrowgrain Research #3782 | Thunder Bluff 71.1 34.2 | Bashana Runetotem
accept Morrowgrain Research #3786 | Thunder Bluff 71.1 34.2 | Bashana Runetotem
turnin Morrowgrain Research #3786 | Thunder Bluff 71.1 34.2 | Bashana Runetotem
accept Torwa Pathfinder | Thunder Bluff 76.5 27.2 | Turak Runetotem
accept A Call to Arms: The Plaguelands! #5095 | Thunder Bluff 44.3 58.8 | Bluff Runner Windstrider
accept A Troubled Spirit | Thunder Bluff 57.2 87.4 | Torm Ragetotem
accept The Hunter's Charm | Thunder Bluff 58.5 88.3 | Kary Thunderhorn
accept Magecraft | Thunder Bluff 25.2 21.0 | Thurston Xane
accept Morrowgrain to Thunder Bluff | Thunder Bluff 71.1 34.2 | Bashana Runetotem
turnin Morrowgrain to Thunder Bluff | Thunder Bluff 71.1 34.2 | Bashana Runetotem
accept Rabine Saturna #1123 | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
accept The New Frontier #1000 | Thunder Bluff 44.3 58.8 | Bluff Runner Windstrider
accept Dearest Elenia, #8901 | Thunder Bluff 44.8 60.1 | Temma of the Wells
turnin The New Frontier #1000 | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
accept Proudhorn the Elder | Thunder Bluff 73.0 23.4 | Elder Proudhorn
turnin Proudhorn the Elder | Thunder Bluff 73.0 23.4 | Elder Proudhorn
accept A Donation of Mageweave #7822 | Thunder Bluff 43.0 42.7 | Rumstag Proudstrider
accept A Donation of Silk #7821 | Thunder Bluff 43.0 42.7 | Rumstag Proudstrider
accept A Donation of Wool #7820 | Thunder Bluff 43.0 42.7 | Rumstag Proudstrider
accept The Horde Needs Your Help! #8792 | Thunder Bluff 39.9 51.6 | Senior Sergeant Taiga
accept One Commendation Signet #8842 | Thunder Bluff 42.4 57.0 | Officer Thunderstrider
accept Ten Commendation Signets #8843 | Thunder Bluff 42.4 57.0 | Officer Thunderstrider
accept Dancing for Marzipan #8360 | Thunder Bluff 45.8 64.7 | Innkeeper Pala
turnin Dancing for Marzipan #8360 | Thunder Bluff 45.8 64.7 | Innkeeper Pala
turnin One Commendation Signet #8842 | Thunder Bluff 42.4 57.0 | Officer Thunderstrider
turnin Ten Commendation Signets #8843 | Thunder Bluff 42.4 57.0 | Officer Thunderstrider
do A Donation of Mageweave #7822 | Hillsbrad Foothills 45.2 28.3
do A Donation of Silk #7821 | Duskwood 25.1 38.2
do A Donation of Wool #7820 | Duskwood 25.1 38.2
turnin A Donation of Mageweave #7822 | Thunder Bluff 43.0 42.7 | Rumstag Proudstrider
turnin A Donation of Silk #7821 | Thunder Bluff 43.0 42.7 | Rumstag Proudstrider
turnin A Donation of Wool #7820 | Thunder Bluff 43.0 42.7 | Rumstag Proudstrider
accept A Donation of Runecloth #7823 | Thunder Bluff 43.0 42.7 | Rumstag Proudstrider
do A Donation of Runecloth #7823 | Elwynn Forest 32.1 50.0
turnin A Donation of Runecloth #7823 | Thunder Bluff 43.0 42.7 | Rumstag Proudstrider
accept Additional Runecloth #7825 | Thunder Bluff 43.0 42.7 | Rumstag Proudstrider
do Additional Runecloth #7825 | Elwynn Forest 32.1 50.0
turnin Additional Runecloth #7825 | Thunder Bluff 43.0 42.7 | Rumstag Proudstrider
# Turned in outside Thunder Bluff: on your way out of the zone.
turnin Sergra Darkthorn | The Barrens 52.2 31.0 | Sergra Darkthorn
turnin The Hunter's Path #6065 | Mulgore 46.9 59.6 | Yaw Sharpmane
turnin Return to Jahan | The Barrens 51.2 29.0 | Jahan Hawkwing
turnin Moonglade #5922 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin The Barrens Oases | The Barrens 52.3 31.9 | Tonga Runetotem
turnin Touch of Weakness #5661 | Undercity 49.3 17.1 | Aelthalyste
turnin Call of Fire #1523 | The Barrens 56.0 19.9 | Kranal Fiss
turnin Lessons Anew #6126 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Until Death Do Us Part | Silverpine Forest 44.2 42.7 | Yuriv's Tombstone
turnin A Lesson to Learn #26 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Journey to Tarren Mill | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
turnin Call of Water #1529 | The Barrens 65.8 43.8 | Islen Waterseer
turnin Devouring Plague #5646 | Undercity 49.3 17.1 | Aelthalyste
turnin Shadowguard #5642 | Orgrimmar 35.6 87.8 | Ur'kyo
turnin The Ashenvale Hunt #742 | Ashenvale 73.8 61.5 | Senani Thunderheart
turnin Arikara | Thousand Needles 21.5 32.4 | Motega Firemane
turnin The Sacred Flame #1196 | Thousand Needles 46.1 51.7 | Rau Cliffrunner
turnin The Islander | The Barrens 68.6 49.2 | Klannoc Macleod
turnin Call of Air #1532 | Thousand Needles 53.5 42.6 | Prate Cloudseer
turnin Tabetha's Task | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Seeing What Happens #2966 | Tanaris 37.6 81.4 | Uldum Pedestal
turnin A Call to Arms: The Plaguelands! #5095 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
turnin A Troubled Spirit | Swamp of Sorrows 34.3 66.1 | Fallen Hero of the Horde
turnin Magatha's Payment to Jediga | Azshara 22.6 51.4 | Jediga
turnin Torwa Pathfinder | Un'Goro Crater 71.6 76.0 | Torwa Pathfinder
turnin The Hunter's Charm | Azshara 42.4 42.6 | Ogtinc
turnin Magecraft | Azshara 28.1 50.1 | Sanath Lim-yo
turnin Rabine Saturna #1123 | Moonglade 51.7 45.1 | Rabine Saturna
turnin Dearest Elenia, #8901 | Undercity 66.9 45.2 | Elenia Haydon
turnin The Horde Needs Your Help! #8792 | Orgrimmar 34.9 74.9 | Warlord Gorchuk
]==] },
{ name = "Darnassus 9-60 quests (Alliance)", faction = "A", text = [==[
# Zone guide for Darnassus (Alliance): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Tumors | Darnassus 38.2 21.6 | Rellian Greenspyre
accept Grove of the Ancients | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
accept The Temple of the Moon | Darnassus 28.9 45.8 | Sister Aquinne
turnin The Temple of the Moon | Darnassus 36.6 85.9 | Priestess A'moora
accept Tears of the Moon | Darnassus 36.6 85.9 | Priestess A'moora
accept Investigate the Scourge of Darnassus | Darnassus 77.8 42.4 | Lieutenant Beitha
do Tumors | Teldrassil 41.9 33.9
do Tears of the Moon | Teldrassil 47.5 26.0
do Investigate the Scourge of Darnassus | Elwynn Forest 34.0 55.6
turnin Tumors | Darnassus 38.2 21.6 | Rellian Greenspyre
accept Return to Denalan | Darnassus 38.2 21.6 | Rellian Greenspyre
turnin Investigate the Scourge of Darnassus | Darnassus 77.8 42.4 | Lieutenant Beitha
turnin Tears of the Moon | Darnassus 36.6 85.9 | Priestess A'moora
accept Sathrah's Sacrifice | Darnassus 36.6 85.9 | Priestess A'moora
turnin Sathrah's Sacrifice | Darnassus 36.6 85.9 | Priestess A'moora
accept Desperate Prayer #5634 | Darnassus 40.4 88.7 | Lariia
accept Stars of Elune | Darnassus 39.5 81.2 | Priestess Alathea
turnin Stars of Elune | Darnassus 39.5 81.2 | Priestess Alathea
accept Nessa Shadowsong | Darnassus 70.7 45.4 | Mydrannul
accept Vorlus Vilehoof | Darnassus 57.3 34.6 | Elanaria
accept Destiny Calls | Darnassus 37.0 21.9 | Syurna
turnin Destiny Calls | Darnassus 37.0 21.9 | Syurna
accept Body and Heart #6001 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
accept Heeding the Call #5925 | Darnassus 34.8 7.4 | Denatharion
accept Moonglade #5921 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
accept The Hunter's Path #6071 | Darnassus 40.4 8.6 | Jocaste
turnin Body and Heart #6001 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
turnin Heeding the Call #5925 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
accept Heeding the Call #5924 | Darnassus 33.5 8.4 | Fylerian Nightwing
turnin Heeding the Call #5924 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
do Vorlus Vilehoof | Teldrassil 47.2 63.6
turnin Vorlus Vilehoof | Darnassus 57.3 34.6 | Elanaria
accept The Shade of Elura | Darnassus 57.3 34.6 | Elanaria
do The Shade of Elura | Darkshore 31.7 46.0
turnin The Shade of Elura | Darnassus 57.3 34.6 | Elanaria
accept Smith Mathiel | Darnassus 57.3 34.6 | Elanaria
turnin Smith Mathiel | Darnassus 59.5 45.4 | Mathiel
accept Weapons of Elunite | Darnassus 59.5 45.4 | Mathiel
turnin Weapons of Elunite | Darnassus 59.5 45.4 | Mathiel
accept The Hunter's Path #6073 | Darnassus 42.2 7.3 | Dorion
accept Moonglow Vest | Darnassus 64.4 22.2 | Lotherias
turnin Moonglow Vest | Darnassus 64.4 22.2 | Lotherias
accept Lessons Anew #6121 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
accept Trouble In Darkshore? | Darnassus 31.2 84.5 | Chief Archaeologist Greywhisker
accept The Absent Minded Prospector #942 | Darnassus 31.2 84.5 | Chief Archaeologist Greywhisker
accept Erion's Behest | Darnassus 34.5 25.9 | Erion Shadewhisper
accept A Lesson to Learn #27 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
accept In Search of Thaelrid | Darnassus 55.4 25.0 | Dawnwatcher Shaedlass
turnin In Search of Thaelrid | Darnassus 55.4 25.0 ?
accept Twilight Falls | Darnassus 55.2 24.0 | Argent Guard Manados
turnin Twilight Falls | Darnassus 55.2 24.0 | Argent Guard Manados
accept Elune's Grace #5674 | Darnassus 38.3 81.0 | Astarii Starseeker
accept A Lack of Fear #5647 | Darnassus 40.4 88.7 | Lariia
turnin Elune's Grace #5674 | Darnassus 39.5 81.2 | Priestess Alathea
accept Klockmort's Essentials | Darnassus 59.5 45.4 | Mathiel
accept Sunscorched Shells | Darnassus 59.5 45.4 | Mathiel
accept Velinde's Effects | Darnassus 61.8 39.2 | Thyn'tel Bladeweaver
do Velinde's Effects | Darnassus 62.3 83.3
turnin Velinde's Effects | Darnassus 61.8 39.2 | Thyn'tel Bladeweaver
accept The Barrens Port | Darnassus 61.8 39.2 | Thyn'tel Bladeweaver
do Sunscorched Shells | Thousand Needles 13.5 37.0
turnin Sunscorched Shells | Darnassus 59.5 45.4 | Mathiel
accept Mathiel's Armor | Darnassus 59.5 45.4 | Mathiel
turnin Mathiel's Armor | Darnassus 59.5 45.4 | Mathiel
accept Assisting Arch Druid Staghelm #3763 | Darnassus 67.4 15.6 | Innkeeper Saelienne
turnin Assisting Arch Druid Staghelm #3763 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
accept Un'Goro Soil #3764 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
do Un'Goro Soil #3764 | Un'Goro Crater 57.3 61.8
turnin Un'Goro Soil #3764 | Darnassus 31.5 8.2 | Jenal
accept Morrowgrain Research #3781 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
turnin Morrowgrain Research #3781 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
accept Morrowgrain Research #3785 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
turnin Morrowgrain Research #3785 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
accept A Call to Arms: The Plaguelands! #5091 | Darnassus 47.8 82.0 | Herald Moonstalker
accept March of the Silithid #4493 | Darnassus 41.8 85.6 | Gracina Spiritmight
accept Calm Before the Storm #4510 | Darnassus 41.8 85.6 | Gracina Spiritmight
turnin Calm Before the Storm #4510 | Darnassus 39.4 42.4 | Idriana
accept Morrowgrain to Darnassus | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
turnin Morrowgrain to Darnassus | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
accept The New Frontier #6761 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
turnin The New Frontier #6761 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
accept Rabine Saturna #6762 | Darnassus 35.4 8.4 | Mathrengyl Bearwalker
accept The New Frontier #1047 | Darnassus 47.8 82.0 | Herald Moonstalker
turnin The New Frontier #1047 | Darnassus 34.8 9.3 | Arch Druid Fandral Staghelm
accept Bladeswift the Elder | Darnassus 33.5 14.3 | Elder Bladeswift
turnin Bladeswift the Elder | Darnassus 33.5 14.3 | Elder Bladeswift
accept One Commendation Signet #8836 | Darnassus 38.2 38.6 | Officer Lunalight
accept Ten Commendation Signets #8837 | Darnassus 38.2 38.6 | Officer Lunalight
accept Dearest Colara, #8899 | Darnassus 42.0 42.3 | Aldris Fourclouds
accept The Alliance Needs Your Help! #8797 | Darnassus 41.9 41.5 | Master Sergeant Moonshadow
turnin One Commendation Signet #8836 | Darnassus 38.2 38.6 | Officer Lunalight
turnin Ten Commendation Signets #8837 | Darnassus 38.2 38.6 | Officer Lunalight
accept A Donation of Mageweave #7799 | Darnassus 64.0 23.0 | Raedon Duskstriker
accept A Donation of Silk #7798 | Darnassus 64.0 23.0 | Raedon Duskstriker
accept A Donation of Wool #7792 | Darnassus 64.0 23.0 | Raedon Duskstriker
accept Dancing for Marzipan #8357 | Darnassus 67.4 15.6 | Innkeeper Saelienne
turnin Dancing for Marzipan #8357 | Darnassus 67.4 15.6 | Innkeeper Saelienne
do A Donation of Mageweave #7799 | Hillsbrad Foothills 45.2 28.3
do A Donation of Silk #7798 | Duskwood 25.1 38.2
do A Donation of Wool #7792 | Duskwood 25.1 38.2
turnin A Donation of Mageweave #7799 | Darnassus 64.0 23.0 | Raedon Duskstriker
turnin A Donation of Silk #7798 | Darnassus 64.0 23.0 | Raedon Duskstriker
turnin A Donation of Wool #7792 | Darnassus 64.0 23.0 | Raedon Duskstriker
accept A Donation of Runecloth #7800 | Darnassus 64.0 23.0 | Raedon Duskstriker
do A Donation of Runecloth #7800 | Elwynn Forest 32.1 50.0
turnin A Donation of Runecloth #7800 | Darnassus 64.0 23.0 | Raedon Duskstriker
accept Additional Runecloth #7801 | Darnassus 64.0 23.0 | Raedon Duskstriker
do Additional Runecloth #7801 | Elwynn Forest 32.1 50.0
turnin Additional Runecloth #7801 | Darnassus 64.0 23.0 | Raedon Duskstriker
accept Frostsaber Replacement | Darnassus 38.3 15.4 | Lelanai
accept Nightsaber Replacement | Darnassus 38.3 15.4 | Lelanai
turnin Frostsaber Replacement | Darnassus 38.3 15.4 | Lelanai
turnin Nightsaber Replacement | Darnassus 38.3 15.4 | Lelanai
# Turned in outside Darnassus: on your way out of the zone.
turnin Return to Denalan | Teldrassil 60.9 68.5 | Denalan
turnin Desperate Prayer #5634 | Stormwind City 49.5 44.6 | High Priestess Laurena
turnin Nessa Shadowsong | Teldrassil 56.3 92.4 | Nessa Shadowsong
turnin Moonglade #5921 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin The Hunter's Path #6071 | Teldrassil 56.7 59.5 | Dazalar
turnin The Hunter's Path #6073 | Teldrassil 56.7 59.5 | Dazalar
turnin Grove of the Ancients | Darkshore 43.6 76.3 | Onu
turnin Lessons Anew #6121 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin Trouble In Darkshore? | Darkshore 37.4 41.8 | Archaeologist Hollee
turnin Erion's Behest | Stormwind City 78.3 71.1 | Renzik "The Shiv"
turnin A Lesson to Learn #27 | Moonglade 56.2 30.6 | Dendrite Starblaze
turnin The Absent Minded Prospector #942 | Wetlands 10.8 60.4 | Archaeologist Flagongut
turnin A Lack of Fear #5647 | Ironforge 24.7 8.2 | High Priest Rohan
turnin Klockmort's Essentials | Ironforge 67.9 46.1 | Klockmort Spannerspan
turnin The Barrens Port | The Barrens 63.4 38.4 | Wharfmaster Dizzywig
turnin A Call to Arms: The Plaguelands! #5091 | Western Plaguelands 42.7 84.0 | Commander Ashlam Valorfist
turnin March of the Silithid #4493 | Tanaris 50.9 27.0 | Alchemist Pestlezugg
turnin Rabine Saturna #6762 | Moonglade 51.7 45.1 | Rabine Saturna
turnin Dearest Colara, #8899 | Stormwind City 61.7 75.5 | Colara Dean
turnin The Alliance Needs Your Help! #8797 | Ironforge 61.0 73.8 | Field Marshal Snowfall
]==] },
{ name = "Undercity 10-60 quests (Horde)", faction = "H", text = [==[
# Zone guide for Undercity (Horde): pick up quests, do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Quest data: derived from QuestieDB (GPL v3). Our own ordering.
accept Sample for Helbrim | Undercity 50.1 68.0 | Apothecary Zinge
accept A Recipe For Death #450 | Undercity 48.8 69.3 | Master Apothecary Faranell
accept The Power to Destroy... | Undercity 56.2 92.2 | Varimathras
turnin The Power to Destroy... | Undercity 56.2 92.2 | Varimathras
accept The Deathstalkers #1886 | Undercity 83.5 69.1 | Mennet Carkad
accept Michael Garrett | Undercity 61.5 41.8 | Gordon Wendham
turnin Michael Garrett | Undercity 63.2 48.6 | Michael Garrett
accept Return to Podrig | Undercity 63.2 48.6 | Michael Garrett
accept Investigate the Scourge of the Undercity | Undercity 66.0 22.0 | Lieutenant Rukag
accept Hex of Weakness #5656 | Undercity 49.1 14.6 | Father Lankester
accept Touch of Weakness #5658 | Undercity 49.1 14.6 | Father Lankester
turnin Touch of Weakness #5658 | Undercity 49.3 17.1 | Aelthalyste
accept The Lich's Identity | Undercity 84.1 17.4 | Bethor Iceshard
accept Thule Ravenclaw | Undercity 84.1 17.4 | Bethor Iceshard
accept The Balnir Farmstead | Undercity 85.1 10.0 | Anastasia Hartwell
accept Creature of the Void #1473 | Undercity 85.1 26.0 | Carendin Halgar
do A Recipe For Death #450 | Silverpine Forest 43.0 73.2
do The Deathstalkers #1886 | Silverpine Forest 49.7 32.2
do Investigate the Scourge of the Undercity | Elwynn Forest 34.0 55.6
do The Lich's Identity | Tirisfal Glades 68.0 42.1
do The Balnir Farmstead | Tirisfal Glades 77.6 61.8
do Creature of the Void #1473 | Tirisfal Glades 51.1 67.6
turnin The Deathstalkers #1886 | Undercity 83.5 69.1 | Mennet Carkad
accept The Deathstalkers #1898 | Undercity 83.5 69.1 | Mennet Carkad
turnin The Deathstalkers #1898 | Undercity 54.8 76.3 | Andron Gant
accept The Deathstalkers #1899 | Undercity 54.8 76.3 | Andron Gant
do The Deathstalkers #1899 | Undercity 55.4 77.0
turnin The Deathstalkers #1899 | Undercity 83.5 69.1 | Mennet Carkad
accept The Deathstalkers #1978 | Undercity 83.5 69.1 | Mennet Carkad
turnin The Deathstalkers #1978 | Undercity 56.2 92.2 | Varimathras
turnin Investigate the Scourge of the Undercity | Undercity 66.0 22.0 | Lieutenant Rukag
turnin The Lich's Identity | Undercity 84.1 17.4 | Bethor Iceshard
accept Return the Book | Undercity 84.1 17.4 | Bethor Iceshard
turnin The Balnir Farmstead | Undercity 85.1 10.0 | Anastasia Hartwell
turnin Creature of the Void #1473 | Undercity 85.1 26.0 | Carendin Halgar
accept The Binding #1471 | Undercity 85.1 26.0 | Carendin Halgar
turnin The Binding #1471 | Undercity 85.1 26.0 | Carendin Halgar
accept Investigate the Alchemist Shop | Undercity 85.1 10.0 | Anastasia Hartwell
do Investigate the Alchemist Shop | Undercity 85.7 9.9
turnin Investigate the Alchemist Shop | Undercity 85.1 10.0 | Anastasia Hartwell
accept Gathering Materials #1961 | Undercity 85.1 10.0 | Anastasia Hartwell
accept A Husband's Revenge | Undercity 62.0 42.8 | Raleigh Andrean
do Gathering Materials #1961 | Duskwood 25.1 38.2
do A Husband's Revenge | Silverpine Forest 44.6 84.7
turnin Gathering Materials #1961 | Undercity 70.8 30.7 | Josef Gregorian
accept Spellfire Robes | Undercity 70.8 30.7 | Josef Gregorian
turnin Spellfire Robes | Undercity 70.8 30.7 | Josef Gregorian
turnin A Husband's Revenge | Undercity 62.0 42.8 | Raleigh Andrean
accept Fenwick Thatros | Undercity 83.5 69.1 | Mennet Carkad
accept Find the Shattered Hand | Undercity 83.5 69.1 | Mennet Carkad
do Fenwick Thatros | Silverpine Forest 59.6 33.9
turnin Fenwick Thatros | Undercity 83.5 69.1 | Mennet Carkad
accept Tools of the Trade | Undercity 83.5 69.1 | Mennet Carkad
do Tools of the Trade | Silverpine Forest 63.7 65.2
turnin Tools of the Trade | Undercity 83.5 69.1 | Mennet Carkad
accept Devourer of Souls #1472 | Undercity 85.1 26.0 | Carendin Halgar
turnin Devourer of Souls #1472 | Undercity 84.8 14.8 | Godrick Farsan
accept Hearts of the Pure | Undercity 84.8 14.8 | Godrick Farsan
accept Devouring Plague #5679 | Undercity 49.1 14.6 | Father Lankester
accept Shadowguard #5643 | Undercity 49.1 14.6 | Father Lankester
turnin Devouring Plague #5679 | Undercity 49.3 17.1 | Aelthalyste
do Hearts of the Pure | Silverpine Forest 47.6 85.6
turnin Hearts of the Pure | Undercity 85.1 26.0 | Carendin Halgar
accept The Binding #1474 | Undercity 85.1 26.0 | Carendin Halgar
turnin The Binding #1474 | Undercity 85.1 26.0 | Carendin Halgar
accept The Book of Ur | Undercity 53.7 54.5 | Keeper Bel'dugur
turnin The Book of Ur | Undercity 53.7 54.5 | Keeper Bel'dugur
accept Elixir of Agony #515 | Undercity 48.8 69.3 | Master Apothecary Faranell
accept Dragonmaw Shinbones | Undercity 62.1 39.1 | Velora Nitely
turnin Dragonmaw Shinbones | Undercity 62.1 39.1 | Velora Nitely
accept Brutal Legguards | Undercity 62.1 39.1 | Velora Nitely
turnin Brutal Legguards | Undercity 62.1 39.1 | Velora Nitely
do Elixir of Agony #515 | Hillsbrad Foothills 30.9 74.2
accept Speak with Deino | Undercity 85.1 10.0 | Anastasia Hartwell
accept Seeking Strahad #3001 | Undercity 85.1 26.0 | Carendin Halgar
accept Tome of the Cabal #1803 | Undercity 75.9 37.9 | Jorah Annison
accept Going, Going, Guano! | Undercity 48.8 69.3 | Master Apothecary Faranell
turnin Going, Going, Guano! | Undercity 48.8 69.3 | Master Apothecary Faranell
accept Hearts of Zeal | Undercity 48.8 69.3 | Master Apothecary Faranell
turnin Hearts of Zeal | Undercity 48.8 69.3 | Master Apothecary Faranell
do Tome of the Cabal #1803 | Hillsbrad Foothills 27.8 72.8
turnin Tome of the Cabal #1803 | Undercity 75.9 37.9 | Jorah Annison
accept Tome of the Cabal #1805 | Undercity 75.9 37.9 | Jorah Annison
do Tome of the Cabal #1805 | Wetlands 49.6 46.4
accept Test of Lore #1160 | Undercity 57.8 65.4 | Parqual Fintallas
turnin Test of Lore #1160 | Undercity 57.8 65.4 | Parqual Fintallas
accept Test of Lore #6628 | Undercity 57.8 65.4 | Parqual Fintallas
turnin Test of Lore #6628 | Undercity 57.8 65.4 | Parqual Fintallas
accept Final Passage | Undercity 57.8 65.4 | Parqual Fintallas
accept To Steal From Thieves | Undercity 63.8 49.4 | Genavie Callow
accept In Search of Menara Voidrender #4739 | Undercity 86.2 15.9 | Kaal Soulreaper
accept An Unholy Alliance #6521 | Undercity 56.2 92.2 | Varimathras
do To Steal From Thieves | Arathi Highlands 56.4 36.1
do An Unholy Alliance #6521 | The Barrens 47.8 90.7
turnin To Steal From Thieves | Undercity 63.8 49.4 | Genavie Callow
turnin An Unholy Alliance #6521 | Undercity 56.2 92.2 | Varimathras
accept The Crown of Will #495 | Undercity 57.6 93.8 | Sharlindra
accept Knowledge of the Orb of Orahil #4969 | Undercity 86.2 15.9 | Kaal Soulreaper
accept Return to the Marsh | Undercity 85.1 10.0 | Anastasia Hartwell
accept Bring the End | Undercity 74.0 33.3 | Andrew Brownell
turnin Bring the End | Undercity 74.0 33.3 | Andrew Brownell
accept Into The Scarlet Monastery | Undercity 56.2 92.2 | Varimathras
turnin Into The Scarlet Monastery | Undercity 56.2 92.2 | Varimathras
accept Reclaimed Treasures #2342 | Undercity 62.3 48.6 | Patrick Garrett
do Reclaimed Treasures #2342 | Loch Modan 33.9 93.0
turnin Reclaimed Treasures #2342 | Undercity 62.3 48.6 | Patrick Garrett
accept The Star, the Hand and the Heart #736 | Undercity 53.7 54.5 | Keeper Bel'dugur
do The Star, the Hand and the Heart #736 | Alterac Mountains 35.6 54.4
turnin The Star, the Hand and the Heart #736 | Undercity 53.7 54.5 | Keeper Bel'dugur
accept Summon Felsteed #4489 | Undercity 86.2 15.9 | Kaal Soulreaper
accept Errand for Apothecary Zinge #232 | Undercity 50.1 68.0 | Apothecary Zinge
turnin Errand for Apothecary Zinge #232 | Undercity 58.6 54.7 | Alessandro Luca
accept Errand for Apothecary Zinge #238 | Undercity 58.6 54.7 | Alessandro Luca
turnin Errand for Apothecary Zinge #238 | Undercity 50.1 68.0 | Apothecary Zinge
accept Into the Field | Undercity 50.1 68.0 | Apothecary Zinge
accept Gnome Engineering #3635 | Undercity 75.3 73.1 | Graham Van Talen
accept Goblin Engineering #3526 | Undercity 75.3 73.1 | Graham Van Talen
accept Lines of Communication | Undercity 73.1 32.8 | Oran Snakewrithe
accept Oran's Gratitude | Undercity 73.1 32.8 | Oran Snakewrithe
turnin Oran's Gratitude | Undercity 73.1 32.8 | Oran Snakewrithe
do Lines of Communication | The Hinterlands 32.0 46.8
turnin Lines of Communication | Undercity 73.1 32.8 | Oran Snakewrithe
accept Assisting Arch Druid Runetotem #3784 | Undercity 67.7 37.9 | Innkeeper Norman
accept Seeping Corruption #3568 | Undercity 48.7 71.4 | Chemist Cuely
accept Andron's Payment to Jediga | Undercity 54.8 76.3 | Andron Gant
turnin Seeping Corruption #3568 | Undercity 48.7 71.4 | Chemist Cuely
accept Seeping Corruption #3569 | Undercity 48.7 71.4 | Chemist Cuely
turnin Seeping Corruption #3569 | Undercity 49.0 70.8 | Thersa Windsong
accept Seeping Corruption #3570 | Undercity 48.7 71.4 | Chemist Cuely
accept A Sample of Slime... | Undercity 47.4 73.4 | Chemist Fuely
accept Testing for Corruption - Felwood | Undercity 47.8 73.5 | Testing Equipment
accept Testing for Impurities - Un'Goro Crater | Undercity 47.7 73.6 | Testing Equipment
turnin A Sample of Slime... | Undercity 47.4 73.4 | Chemist Fuely
turnin Seeping Corruption #3570 | Undercity 48.7 71.4 | Chemist Cuely
do Testing for Corruption - Felwood | Felwood 40.0 48.1
do Testing for Impurities - Un'Goro Crater | Un'Goro Crater 61.8 25.4
turnin Testing for Corruption - Felwood | Undercity 47.8 73.5 | Testing Equipment
turnin Testing for Impurities - Un'Goro Crater | Undercity 47.7 73.6 | Testing Equipment
accept A Call to Arms: The Plaguelands! #5094 | Undercity 63.9 44.1 | Harbinger Balthazad
accept The Jeremiah Blues | Undercity 69.8 43.2 | Royal Overseer Bauhaus
turnin The Jeremiah Blues | Undercity 67.6 44.2 | Jeremiah Payson
accept Vivian Lagrave | Undercity 50.1 68.0 | Apothecary Zinge
accept ... and a Batch of Ooze | Undercity 47.4 73.4 | Chemist Fuely
turnin ... and a Batch of Ooze | Undercity 47.4 73.4 | Chemist Fuely
accept Melding of Influences | Undercity 47.4 73.4 | Chemist Fuely
turnin Melding of Influences | Undercity 47.4 73.4 | Chemist Fuely
accept The Champion of the Banshee Queen | Undercity 58.0 91.8 | Lady Sylvanas Windrunner
accept The New Frontier #1004 | Undercity 63.9 44.1 | Harbinger Balthazad
accept One Commendation Signet #8840 | Undercity 61.9 45.3 | Officer Gothena
accept Ten Commendation Signets #8841 | Undercity 61.9 45.3 | Officer Gothena
accept The Horde Needs Your Help! #8793 | Undercity 62.6 47.7 | Senior Sergeant Grimsford
accept Dangerous Love #8904 | Undercity 66.7 44.7 | Fenstad Argyle
accept Chicken Clucking for a Mint #8354 | Undercity 67.7 37.9 | Innkeeper Norman
accept Great-father Winter is Here! #7024 | Undercity 68.2 38.9 | Nardstrum Copperpinch
turnin Chicken Clucking for a Mint #8354 | Undercity 67.7 37.9 | Innkeeper Norman
accept A Thief's Reward #9339 | Undercity 66.5 37.8 | Festival Talespinner
accept Darkcore the Elder | Undercity 66.6 38.2 | Elder Darkcore
accept The Festival of Fire #9368 | Undercity 66.5 37.8 | Festival Talespinner
accept The Lunar Festival #8873 | Undercity 66.0 37.5 | Lunar Festival Herald
turnin The Lunar Festival #8873 | Undercity 65.6 36.0 | Lunar Festival Harbinger
accept Lunar Fireworks | Undercity 65.6 36.0 | Lunar Festival Harbinger
do Lunar Fireworks | Undercity 66.0 36.9
turnin A Thief's Reward #9339 | Undercity 66.5 37.8 | Festival Talespinner
turnin Darkcore the Elder | Undercity 66.6 38.2 | Elder Darkcore
accept The Lunar Festival #8875 | Undercity 66.0 37.5 | Lunar Festival Herald
accept A Donation of Mageweave #7817 | Undercity 71.7 29.2 | Ralston Farnsley
accept A Donation of Silk #7814 | Undercity 71.7 29.2 | Ralston Farnsley
accept A Donation of Wool #7813 | Undercity 71.7 29.2 | Ralston Farnsley
turnin Lunar Fireworks | Undercity 65.6 36.0 | Lunar Festival Harbinger
turnin The Lunar Festival #8875 | Undercity 65.6 36.0 | Lunar Festival Harbinger
accept Valadar Starsong | Undercity 65.6 36.0 | Lunar Festival Harbinger
accept The Lunar Festival #8874 | Undercity 66.0 37.5 | Lunar Festival Herald
turnin The Lunar Festival #8874 | Undercity 65.6 36.0 | Lunar Festival Harbinger
turnin Dangerous Love #8904 | Undercity 66.7 44.7 | Fenstad Argyle
accept Fenstad's Hunch | Undercity 66.7 44.7 | Fenstad Argyle
turnin One Commendation Signet #8840 | Undercity 61.9 45.3 | Officer Gothena
turnin Ten Commendation Signets #8841 | Undercity 61.9 45.3 | Officer Gothena
turnin Fenstad's Hunch | Undercity 50.1 68.0 | Apothecary Zinge
accept Vivian Lagrave and the Darkstone Tablet | Undercity 50.1 68.0 | Apothecary Zinge
accept Zinge's Assessment | Undercity 50.1 68.0 | Apothecary Zinge
accept Gift Giving #8981 | Undercity 55.2 90.0 | Kwee Q. Peddlefeet
accept The Crimson Courier | Undercity 56.2 92.2 | Varimathras
turnin Gift Giving #8981 | Undercity 55.2 90.0 | Kwee Q. Peddlefeet
turnin Zinge's Assessment | Undercity 66.7 44.7 | Fenstad Argyle
accept Tracing the Source #8982 | Undercity 66.7 44.7 | Fenstad Argyle
turnin Tracing the Source #8982 | Undercity 67.7 37.9 | Innkeeper Norman
accept Tracing the Source #8983 | Undercity 67.7 37.9 | Innkeeper Norman
turnin Tracing the Source #8983 | Undercity 71.3 28.3 | Mara Rennick
accept The Source Revealed #8984 | Undercity 71.3 28.3 | Mara Rennick
do The Festival of Fire #9368 | Orgrimmar 42.1 34.3
do A Donation of Mageweave #7817 | Hillsbrad Foothills 45.2 28.3
do A Donation of Silk #7814 | Duskwood 25.1 38.2
do A Donation of Wool #7813 | Duskwood 25.1 38.2
do The Crimson Courier | Eastern Plaguelands 51.4 30.6
turnin The Festival of Fire #9368 | Undercity 66.5 37.8 | Festival Talespinner
turnin A Donation of Mageweave #7817 | Undercity 71.7 29.2 | Ralston Farnsley
turnin A Donation of Silk #7814 | Undercity 71.7 29.2 | Ralston Farnsley
turnin A Donation of Wool #7813 | Undercity 71.7 29.2 | Ralston Farnsley
accept A Donation of Runecloth #7818 | Undercity 71.7 29.2 | Ralston Farnsley
do A Donation of Runecloth #7818 | Elwynn Forest 32.1 50.0
turnin A Donation of Runecloth #7818 | Undercity 71.7 29.2 | Ralston Farnsley
accept Additional Runecloth #7819 | Undercity 71.7 29.2 | Ralston Farnsley
do Additional Runecloth #7819 | Elwynn Forest 32.1 50.0
turnin Additional Runecloth #7819 | Undercity 71.7 29.2 | Ralston Farnsley
# Turned in outside Undercity: on your way out of the zone.
turnin Return the Book | Tirisfal Glades 68.2 41.9 | Gunther Arcanus
turnin Return to Podrig | Silverpine Forest 43.4 41.7 | Deathguard Podrig
turnin Hex of Weakness #5656 | Orgrimmar 35.6 87.8 | Ur'kyo
turnin Sample for Helbrim | The Barrens 51.4 30.2 | Apothecary Helbrim
turnin A Recipe For Death #450 | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
turnin Thule Ravenclaw | Silverpine Forest 42.8 40.9 | Apothecary Renferrel
turnin Find the Shattered Hand | Orgrimmar 43.0 53.7 | Shenthul
turnin Shadowguard #5643 | Orgrimmar 35.6 87.8 | Ur'kyo
turnin Speak with Deino | Orgrimmar 38.4 86.1 | Deino
turnin Elixir of Agony #515 | Hillsbrad Foothills 61.4 19.1 | Apothecary Lydon
turnin Seeking Strahad #3001 | The Barrens 62.6 35.5 | Strahad Farsan
turnin Tome of the Cabal #1805 | The Barrens 62.6 35.5 | Strahad Farsan
turnin In Search of Menara Voidrender #4739 | The Barrens 62.5 35.4 | Menara Voidrender
turnin Knowledge of the Orb of Orahil #4969 | The Barrens 62.5 35.4 | Menara Voidrender
turnin Final Passage | Thousand Needles 54.0 41.5 | Dorn Plainstalker
turnin The Crown of Will #495 | Hillsbrad Foothills 62.6 20.6 | Melisara
turnin Return to the Marsh | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Summon Felsteed #4489 | The Barrens 62.6 35.5 | Strahad Farsan
turnin Into the Field | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
turnin Gnome Engineering #3635 | Stranglethorn Vale 28.4 76.4 | Oglethorpe Obnoticus
turnin Goblin Engineering #3526 | Tanaris 52.5 27.3 | Nixx Sprocketspring
turnin Assisting Arch Druid Runetotem #3784 | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
turnin A Call to Arms: The Plaguelands! #5094 | Tirisfal Glades 83.1 68.9 | High Executor Derrington
turnin Andron's Payment to Jediga | Azshara 22.6 51.4 | Jediga
turnin Vivian Lagrave | Badlands 2.9 47.8 | Shadowmage Vivian Lagrave
turnin The New Frontier #1004 | Thunder Bluff 78.6 28.6 | Arch Druid Hamuul Runetotem
turnin The Champion of the Banshee Queen | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
turnin The Horde Needs Your Help! #8793 | Orgrimmar 34.9 74.9 | Warlord Gorchuk
turnin Great-father Winter is Here! #7024 | Ironforge 33.2 65.4 | Greatfather Winter
turnin Valadar Starsong | Moonglade 53.6 35.3 | Valadar Starsong
turnin Vivian Lagrave and the Darkstone Tablet | Badlands 2.9 47.8 | Shadowmage Vivian Lagrave
turnin The Source Revealed #8984 | Alterac Mountains 89.5 75.5 | Apothecary Staffron Lerent
turnin The Crimson Courier | Eastern Plaguelands 22.2 63.5 | Nathanos Blightcaller
]==] },
{ name = "Hall of Thanes quests 9-10 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Hall of Thanes (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
goto Ironforge 39.4 55.8 | Hall of Thanes entrance
# Not placed (no giver position known): Important Heirlooms; The Restless Dead; Old Ironforge Incursion; The Treaty of Understanding; An Ancient Grudge
]==] },
{ name = "Hall of Thanes quests 9-10 (Horde)", faction = "H", text = [==[
# Dungeon guide for Hall of Thanes (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
goto Ironforge 39.4 55.8 | Hall of Thanes entrance
# Not placed (no giver position known): The Restless Dead; An Ancient Grudge
]==] },
{ name = "Ruins of Lordaeron quests 16-16 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Ruins of Lordaeron (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
goto Tirisfal Glades 71.6 11.4 | Ruins of Lordaeron entrance
# Not placed (no giver position known): Abominable Creatures; Crest of Lordaeron; Bloodied Insignia; Remember That I Love You
]==] },
{ name = "Ruins of Lordaeron quests 16-16 (Horde)", faction = "H", text = [==[
# Dungeon guide for Ruins of Lordaeron (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
goto Tirisfal Glades 71.6 11.4 | Ruins of Lordaeron entrance
# Not placed (no giver position known): Crest of Lordaeron; The Wrath of Rath'mael; A Frightened Request; Light's Justice; The New Plague; Unending Torment
]==] },
{ name = "Excavation Site quests 24-24 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Excavation Site (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Songblade Search | Redridge Mountains 25.8 46.4 | Dorin Songblade
accept Lost in the Thicket Things | Wetlands 11.9 58.8 | Caitlin Grassman
accept Highland Hides | Wetlands 8.6 55.7 | James Halloran
do Songblade Search | Redridge Mountains 25.8 46.4 ?
do Lost in the Thicket Things | Wetlands 11.9 58.8 ?
do Highland Hides | Wetlands 8.6 55.7 ?
turnin Songblade Search | Redridge Mountains 25.8 46.4 ?
turnin Lost in the Thicket Things | Wetlands 11.9 58.8 ?
turnin Highland Hides | Wetlands 8.6 55.7 ?
# Not placed (no giver position known): Horrors in the Highland; Lost Relic Carry
]==] },
{ name = "Excavation Site quests 24-24 (Horde)", faction = "H", text = [==[
# Dungeon guide for Excavation Site (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Changing Tastes | Orgrimmar 57.2 53.3 | Borstan
do Changing Tastes | Orgrimmar 57.2 53.3 ?
turnin Changing Tastes | Orgrimmar 57.2 53.3 ?
# Not placed (no giver position known): Open the Maw; Elder Knowledge
]==] },
{ name = "City of Dalaran quests 24-24 (Alliance)", faction = "A", text = [==[
# Dungeon guide for City of Dalaran (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Power Overwhelming | Stormwind City 48.7 87.6 | High Sorcerer Andromath
accept A Green Sample | Stormwind City 31.5 62.6 | Shylamiir
goto Alterac Mountains 8.0 61.0 | City of Dalaran entrance
do Power Overwhelming | Alterac Mountains 8.0 61.0 ?
do A Green Sample | Alterac Mountains 8.0 61.0 ?
turnin Power Overwhelming | Stormwind City 48.7 87.6 ?
turnin A Green Sample | Stormwind City 31.5 62.6 ?
# Not placed (no giver position known): An Alarming Request; Heart of Disruption; Starving Arcane
]==] },
{ name = "City of Dalaran quests 24-24 (Horde)", faction = "H", text = [==[
# Dungeon guide for City of Dalaran (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept The Grave Knight | Hillsbrad Foothills 62.6 20.6 | Melisara
accept Source of Power | Undercity 46.6 74.1 | Doctor Martin Felben
goto Alterac Mountains 8.0 61.0 | City of Dalaran entrance
do The Grave Knight | Alterac Mountains 8.0 61.0 ?
do Source of Power | Alterac Mountains 8.0 61.0 ?
turnin The Grave Knight | Hillsbrad Foothills 62.6 20.6 ?
turnin Source of Power | Undercity 46.6 74.1 ?
# Not placed (no giver position known): Heart of Disruption; Key to the City; Opportunistic Education
]==] },
{ name = "The Drowned City quests 30-34 (Alliance)", faction = "A", text = [==[
# Dungeon guide for The Drowned City (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Magics of the Drowned City | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
accept Take Two With Water | Hillsbrad Foothills 50.6 57.1 | Loremaster Dibbs
accept Shady Saltseers | Stranglethorn Vale 26.9 77.2 | Krazek
accept The Saltseer Captain | Stranglethorn Vale 26.9 77.2 | Krazek
goto Stranglethorn Vale 21.0 28.0 | The Drowned City entrance
do Magics of the Drowned City | Stranglethorn Vale 21.0 28.0 ?
do Take Two With Water | Stranglethorn Vale 21.0 28.0 ?
do Shady Saltseers | Stranglethorn Vale 21.0 28.0 ?
do The Saltseer Captain | Stranglethorn Vale 21.0 28.0 ?
turnin Magics of the Drowned City | Hillsbrad Foothills 50.6 57.1 ?
turnin Take Two With Water | Hillsbrad Foothills 50.6 57.1 ?
turnin Shady Saltseers | Stranglethorn Vale 26.9 77.2 ?
turnin The Saltseer Captain | Stranglethorn Vale 26.9 77.2 ?
# Not placed (no giver position known): Ancient Gurubashi Secrets
]==] },
{ name = "The Drowned City quests 30-34 (Horde)", faction = "H", text = [==[
# Dungeon guide for The Drowned City (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept The Only Good Brinescale... | Stranglethorn Vale 32.2 28.9 | Commander Aggro'gosh
accept The Drowned City | Stranglethorn Vale 32.3 27.7 | Kin'weelay
accept Shady Saltseers | Stranglethorn Vale 26.9 77.2 | Krazek
accept The Saltseer Captain | Stranglethorn Vale 26.9 77.2 | Krazek
goto Stranglethorn Vale 21.0 28.0 | The Drowned City entrance
do The Only Good Brinescale... | Stranglethorn Vale 21.0 28.0 ?
do The Drowned City | Stranglethorn Vale 21.0 28.0 ?
do Shady Saltseers | Stranglethorn Vale 21.0 28.0 ?
do The Saltseer Captain | Stranglethorn Vale 21.0 28.0 ?
turnin The Only Good Brinescale... | Stranglethorn Vale 32.2 28.9 ?
turnin The Drowned City | Stranglethorn Vale 32.3 27.7 ?
turnin Shady Saltseers | Stranglethorn Vale 26.9 77.2 ?
turnin The Saltseer Captain | Stranglethorn Vale 26.9 77.2 ?
# Not placed (no giver position known): Ancient Gurubashi Idol
]==] },
{ name = "Blackmaw Hold quests 45-45 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Blackmaw Hold (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Claws that Rend, Tusks that Gore | Azshara 42.4 42.6 | Ogtinc
do Claws that Rend, Tusks that Gore | Azshara 42.4 42.6 ?
turnin Claws that Rend, Tusks that Gore | Azshara 42.4 42.6 ?
# Not placed (no giver position known): Get to the Roots of It; Blackmaw Magic; Blackmaw Pouches; A Lost Memento; The Twin Bears; Blackmaw Reclamation
]==] },
{ name = "Blackmaw Hold quests 45-45 (Horde)", faction = "H", text = [==[
# Dungeon guide for Blackmaw Hold (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Claws that Rend, Tusks that Gore | Azshara 42.4 42.6 | Ogtinc
do Claws that Rend, Tusks that Gore | Azshara 42.4 42.6 ?
turnin Claws that Rend, Tusks that Gore | Azshara 42.4 42.6 ?
# Not placed (no giver position known): Blackmaw Pouches; A Lost Memento; The Twin Bears; Blackmaw Reclamation; Get to the Roots of It; Blackmaw Magic; The Reliquary of Tyr
]==] },
{ name = "Shaper's Terrace quests 55-55 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Shaper's Terrace (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Mapping the Way Forward | Ironforge 71.5 15.7 | Curator Thorius
accept Panic at the Digsite | Ironforge 71.5 15.7 | Curator Thorius
do Mapping the Way Forward | Ironforge 71.5 15.7 ?
do Panic at the Digsite | Ironforge 71.5 15.7 ?
turnin Mapping the Way Forward | Ironforge 71.5 15.7 ?
turnin Panic at the Digsite | Ironforge 71.5 15.7 ?
# Not placed (no giver position known): Digestible Research
]==] },
{ name = "Shaper's Terrace quests 55-55 (Horde)", faction = "H", text = [==[
# Dungeon guide for Shaper's Terrace (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Essence of Seeping Slimes | Undercity 47.4 73.4 | Chemist Fuely
accept The Dark Crystal | Undercity 48.8 69.3 | Master Apothecary Faranell
do Essence of Seeping Slimes | Undercity 47.4 73.4 ?
do The Dark Crystal | Undercity 48.8 69.3 ?
turnin Essence of Seeping Slimes | Undercity 47.4 73.4 ?
turnin The Dark Crystal | Undercity 48.8 69.3 ?
# Not placed (no giver position known): Crystalline Elements
]==] },
{ name = "Ragefire Chasm quests 15-16 (Horde)", faction = "H", text = [==[
# Dungeon guide for Ragefire Chasm (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Testing an Enemy's Strength | Thunder Bluff 70.1 29.5 | Rahauro
accept Searching for the Lost Satchel | Thunder Bluff 70.1 29.5 | Rahauro
accept Hidden Enemies #5730 | Orgrimmar 49.5 50.6 | Neeru Fireblade
accept Slaying the Beast | Orgrimmar 49.5 50.6 | Neeru Fireblade
accept The Power to Destroy... | Undercity 56.2 92.2 | Varimathras
do Testing an Enemy's Strength | Thunder Bluff 70.1 29.5 ?
do Searching for the Lost Satchel | Thunder Bluff 70.1 29.5 ?
do Hidden Enemies #5730 | Orgrimmar 49.5 50.6 ?
do Slaying the Beast | Orgrimmar 49.5 50.6 ?
do The Power to Destroy... | Undercity 56.2 92.2 ?
turnin Testing an Enemy's Strength | Thunder Bluff 70.1 29.5 | Rahauro
turnin Searching for the Lost Satchel | Thunder Bluff 70.1 29.5 ?
turnin Hidden Enemies #5730 | Orgrimmar 31.7 37.8 | Thrall
turnin Slaying the Beast | Orgrimmar 49.5 50.6 | Neeru Fireblade
turnin The Power to Destroy... | Undercity 56.2 92.2 | Varimathras
]==] },
{ name = "Wailing Caverns quests 17-18 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Wailing Caverns (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Deviate Hides | The Barrens 46.0 35.7 | Nalpak
accept Smart Drinks | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Trouble at the Docks | The Barrens 63.1 37.6 | Crane Operator Bigglefuzz
goto The Barrens 46.0 36.0 | Wailing Caverns entrance
do Deviate Hides | The Barrens 46.0 36.0 ?
do Smart Drinks | The Barrens 46.0 36.0 ?
do Trouble at the Docks | The Barrens 46.0 36.0 ?
turnin Deviate Hides | The Barrens 46.0 35.7 | Nalpak
turnin Smart Drinks | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin Trouble at the Docks | The Barrens 63.1 37.6 | Crane Operator Bigglefuzz
# Not placed (no giver position known): Leaders of the Fang; The Glowing Shard; Serpentbloom
]==] },
{ name = "Wailing Caverns quests 17-22 (Horde)", faction = "H", text = [==[
# Dungeon guide for Wailing Caverns (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Deviate Hides | The Barrens 46.0 35.7 | Nalpak
accept Smart Drinks | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Trouble at the Docks | The Barrens 63.1 37.6 | Crane Operator Bigglefuzz
accept Serpentbloom | Thunder Bluff 22.8 20.9 | Apothecary Zamah
accept Leaders of the Fang | Thunder Bluff 75.6 31.6 | Nara Wildmane
goto The Barrens 46.0 36.0 | Wailing Caverns entrance
do Deviate Hides | The Barrens 46.0 36.0 ?
do Smart Drinks | The Barrens 46.0 36.0 ?
do Trouble at the Docks | The Barrens 46.0 36.0 ?
do Serpentbloom | The Barrens 46.0 36.0 ?
do Leaders of the Fang | The Barrens 46.0 36.0 ?
turnin Deviate Hides | The Barrens 46.0 35.7 | Nalpak
turnin Smart Drinks | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin Trouble at the Docks | The Barrens 63.1 37.6 | Crane Operator Bigglefuzz
turnin Serpentbloom | Thunder Bluff 22.8 20.9 | Apothecary Zamah
turnin Leaders of the Fang | Thunder Bluff 75.6 31.6 | Nara Wildmane
# Not placed (no giver position known): The Glowing Shard
]==] },
{ name = "The Deadmines quests 17-22 (Alliance)", faction = "A", text = [==[
# Dungeon guide for The Deadmines (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Red Silk Bandanas | Westfall 56.7 47.4 | Scout Riell
accept The Defias Brotherhood #166 | Westfall 56.3 47.5 | Gryan Stoutmantle
accept Collecting Memories | Stormwind City 70.3 40.8 | Wilder Thistlenettle
accept Underground Assault | Stormwind City 62.6 34.1 | Shoni the Shilent
goto Westfall 43.0 73.0 | The Deadmines entrance
do Red Silk Bandanas | Westfall 43.0 73.0 ?
do The Defias Brotherhood #166 | Westfall 43.0 73.0 ?
do Collecting Memories | Westfall 43.0 73.0 ?
do Underground Assault | Westfall 43.0 73.0 ?
turnin Red Silk Bandanas | Westfall 56.7 47.4 | Scout Riell
turnin The Defias Brotherhood #166 | Westfall 56.3 47.5 | Gryan Stoutmantle
turnin Collecting Memories | Stormwind City 70.3 40.8 | Wilder Thistlenettle
turnin Underground Assault | Stormwind City 62.6 34.1 | Shoni the Shilent
# Not placed (no giver position known): Oh Brother...
]==] },
{ name = "The Deadmines quests 0-0 (Horde)", faction = "H", text = [==[
# Dungeon guide for The Deadmines (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
goto Westfall 43.0 73.0 | The Deadmines entrance
# Not placed (no giver position known): The Defias Brotherhood; Underground Assault; Collecting Memories; Red Silk Bandanas; Oh Brother...
]==] },
{ name = "Shadowfang Keep quests 25-25 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Shadowfang Keep (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept The Orb of Soran'ruk | The Barrens 49.3 57.2 | Doan Karhan
goto Silverpine Forest 44.0 67.0 | Shadowfang Keep entrance
do The Orb of Soran'ruk | Silverpine Forest 44.0 67.0 ?
turnin The Orb of Soran'ruk | The Barrens 49.3 57.2 | Doan Karhan
# Not placed (no giver position known): Arugal Must Die; Deathstalkers in Shadowfang; The Book of Ur; Doom Weed
]==] },
{ name = "Shadowfang Keep quests 6-27 (Horde)", faction = "H", text = [==[
# Dungeon guide for Shadowfang Keep (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Doom Weed | Tirisfal Glades 57.4 48.8 | Junior Apothecary Holland
accept The Orb of Soran'ruk | The Barrens 49.3 57.2 | Doan Karhan
accept Deathstalkers in Shadowfang | Silverpine Forest 43.4 40.9 | High Executor Hadrec
accept Arugal Must Die | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
accept The Book of Ur | Undercity 53.7 54.5 | Keeper Bel'dugur
goto Silverpine Forest 44.0 67.0 | Shadowfang Keep entrance
do Doom Weed | Silverpine Forest 44.0 67.0 ?
do The Orb of Soran'ruk | Silverpine Forest 44.0 67.0 ?
do Deathstalkers in Shadowfang | Silverpine Forest 44.0 67.0 ?
do Arugal Must Die | Silverpine Forest 44.0 67.0 ?
do The Book of Ur | Silverpine Forest 44.0 67.0 ?
turnin Doom Weed | Tirisfal Glades 57.4 48.8 | Junior Apothecary Holland
turnin The Orb of Soran'ruk | The Barrens 49.3 57.2 | Doan Karhan
turnin Deathstalkers in Shadowfang | Silverpine Forest 43.4 40.9 ?
turnin Arugal Must Die | Silverpine Forest 44.2 39.8 | Dalar Dawnweaver
turnin The Book of Ur | Undercity 53.7 54.5 | Keeper Bel'dugur
]==] },
{ name = "Blackfathom Deeps quests 23-25 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Blackfathom Deeps (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Knowledge in the Deeps | Ironforge 50.8 5.6 | Gerrig Bonegrip
accept Researching the Corruption | Darkshore 38.3 43.0 | Gershala Nightwhisper
accept In Search of Thaelrid | Darnassus 55.4 25.0 | Dawnwatcher Shaedlass
accept Twilight Falls | Darnassus 55.2 24.0 | Argent Guard Manados
goto Ashenvale 14.0 14.0 | Blackfathom Deeps entrance
do Knowledge in the Deeps | Ashenvale 14.0 14.0 ?
do Researching the Corruption | Ashenvale 14.0 14.0 ?
do In Search of Thaelrid | Ashenvale 14.0 14.0 ?
do Twilight Falls | Ashenvale 14.0 14.0 ?
turnin Knowledge in the Deeps | Ironforge 50.8 5.6 | Gerrig Bonegrip
turnin Researching the Corruption | Darkshore 38.3 43.0 | Gershala Nightwhisper
turnin In Search of Thaelrid | Darnassus 55.4 25.0 ?
turnin Twilight Falls | Darnassus 55.2 24.0 | Argent Guard Manados
# Not placed (no giver position known): Allegiance to the Old Gods
]==] },
{ name = "Blackfathom Deeps quests 26-26 (Horde)", faction = "H", text = [==[
# Dungeon guide for Blackfathom Deeps (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Allegiance to the Old Gods #6565 | Ashenvale 11.6 34.3 | Je'neu Sancrea
goto Ashenvale 14.0 14.0 | Blackfathom Deeps entrance
do Allegiance to the Old Gods #6565 | Ashenvale 14.0 14.0 ?
turnin Allegiance to the Old Gods #6565 | Ashenvale 11.6 34.3 | Je'neu Sancrea
# Not placed (no giver position known): Twilight Falls; In Search of Thaelrid; Knowledge in the Deeps; Researching the Corruption
]==] },
{ name = "The Stockade quests 25-26 (Alliance)", faction = "A", text = [==[
# Dungeon guide for The Stockade (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept What Comes Around... | Redridge Mountains 21.2 46.6 | Guard Berton
accept Crime and Punishment | Duskwood 71.9 47.8 | Councilman Millstipe
accept The Color of Blood | Stormwind City 73.8 54.6 | Nikova Raskol
accept Quell The Uprising | Stormwind City 51.5 69.4 | Warden Thelwater
goto Stormwind City 41.0 58.0 | The Stockade entrance
do What Comes Around... | Stormwind City 41.0 58.0 ?
do Crime and Punishment | Stormwind City 41.0 58.0 ?
do The Color of Blood | Stormwind City 41.0 58.0 ?
do Quell The Uprising | Stormwind City 41.0 58.0 ?
turnin What Comes Around... | Redridge Mountains 21.2 46.6 | Guard Berton
turnin Crime and Punishment | Duskwood 71.9 47.8 | Councilman Millstipe
turnin The Color of Blood | Stormwind City 73.8 54.6 | Nikova Raskol
turnin Quell The Uprising | Stormwind City 51.5 69.4 | Warden Thelwater
]==] },
{ name = "The Stockade quests 0-0 (Horde)", faction = "H", text = [==[
# Dungeon guide for The Stockade (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
goto Stormwind City 41.0 58.0 | The Stockade entrance
# Not placed (no giver position known): The Color of Blood; Quell The Uprising; What Comes Around...; Crime and Punishment
]==] },
{ name = "Gnomeregan quests 26-35 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Gnomeregan (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Tinkmaster Overspark | Stormwind City 51.0 48.4 | Brother Sarno
accept Save Techbot's Brain! | Ironforge 69.6 50.3 | Tinkmaster Overspark
accept Data Rescue | Ironforge 69.8 48.1 | Master Mechanic Castpipe
accept Essential Artificials | Ironforge 67.9 46.1 | Klockmort Spannerspan
accept The Grand Betrayal | Ironforge 68.8 49.0 | High Tinker Mekkatorque
goto Dun Morogh 24.0 38.0 | Gnomeregan entrance
do Tinkmaster Overspark | Dun Morogh 24.0 38.0 ?
do Save Techbot's Brain! | Dun Morogh 24.0 38.0 ?
do Data Rescue | Dun Morogh 24.0 38.0 ?
do Essential Artificials | Dun Morogh 24.0 38.0 ?
do The Grand Betrayal | Dun Morogh 24.0 38.0 ?
turnin Tinkmaster Overspark | Ironforge 69.6 50.3 | Tinkmaster Overspark
turnin Save Techbot's Brain! | Ironforge 69.6 50.3 | Tinkmaster Overspark
turnin Data Rescue | Ironforge 69.8 48.1 | Master Mechanic Castpipe
turnin Essential Artificials | Ironforge 67.9 46.1 | Klockmort Spannerspan
turnin The Grand Betrayal | Ironforge 68.8 49.0 | High Tinker Mekkatorque
# Not placed (no giver position known): Rig Wars
]==] },
{ name = "Gnomeregan quests 35-35 (Horde)", faction = "H", text = [==[
# Dungeon guide for Gnomeregan (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Rig Wars | Orgrimmar 76.0 25.4 | Nogg
goto Dun Morogh 24.0 38.0 | Gnomeregan entrance
do Rig Wars | Dun Morogh 24.0 38.0 ?
turnin Rig Wars | Orgrimmar 76.0 25.4 | Nogg
# Not placed (no giver position known): The Grand Betrayal; Data Rescue; Essential Artificials; Tinkmaster Overspark; Save Techbot's Brain!
]==] },
{ name = "Razorfen Kraul quests 26-26 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Razorfen Kraul (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Blueleaf Tubers | The Barrens 62.4 37.6 | Mebok Mizzyrix
do Blueleaf Tubers | The Barrens 62.4 37.6 ?
turnin Blueleaf Tubers | The Barrens 62.4 37.6 | Mebok Mizzyrix
# Not placed (no giver position known): Going, Going, Guano!; Willix the Importer; Mortality Wanes; A Vengeful Fate; Agamaggan's Charge
]==] },
{ name = "Razorfen Kraul quests 26-34 (Horde)", faction = "H", text = [==[
# Dungeon guide for Razorfen Kraul (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Blueleaf Tubers | The Barrens 62.4 37.6 | Mebok Mizzyrix
accept Going, Going, Guano! | Undercity 48.8 69.3 | Master Apothecary Faranell
accept A Vengeful Fate | Thunder Bluff 36.0 59.9 | Auld Stonespire
do Blueleaf Tubers | The Barrens 62.4 37.6 ?
do Going, Going, Guano! | Undercity 48.8 69.3 ?
do A Vengeful Fate | Thunder Bluff 36.0 59.9 ?
turnin Blueleaf Tubers | The Barrens 62.4 37.6 | Mebok Mizzyrix
turnin Going, Going, Guano! | Undercity 48.8 69.3 | Master Apothecary Faranell
turnin A Vengeful Fate | Thunder Bluff 36.0 59.9 | Auld Stonespire
# Not placed (no giver position known): Willix the Importer; Mortality Wanes; Agamaggan's Charge
]==] },
{ name = "Scarlet Monastery quests 38-40 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Scarlet Monastery (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Mythology of the Titans | Ironforge 75.0 12.5 | Librarian Mae Paledust
accept Brother Anton | Stormwind City 52.6 43.2 | Brother Crowley
accept In the Name of the Light | Hillsbrad Foothills 51.5 58.4 | Raleigh the Devout
accept Down the Scarlet Path #1052 | Desolace 66.5 7.9 | Brother Anton
goto Tirisfal Glades 85.0 32.0 | Scarlet Monastery entrance
do Mythology of the Titans | Tirisfal Glades 85.0 32.0 ?
do Brother Anton | Tirisfal Glades 85.0 32.0 ?
do In the Name of the Light | Tirisfal Glades 85.0 32.0 ?
do Down the Scarlet Path #1052 | Tirisfal Glades 85.0 32.0 ?
turnin Mythology of the Titans | Ironforge 75.0 12.5 | Librarian Mae Paledust
turnin Brother Anton | Desolace 66.5 7.9 | Brother Anton
turnin In the Name of the Light | Hillsbrad Foothills 51.5 58.4 | Raleigh the Devout
turnin Down the Scarlet Path #1052 | Hillsbrad Foothills 51.5 58.4 | Raleigh the Devout
# Not placed (no giver position known): Compendium of the Fallen; Vorrel's Revenge
]==] },
{ name = "Scarlet Monastery quests 38-38 (Horde)", faction = "H", text = [==[
# Dungeon guide for Scarlet Monastery (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Compendium of the Fallen | Thunder Bluff 34.4 46.9 | Sage Truthseeker
goto Tirisfal Glades 85.0 32.0 | Scarlet Monastery entrance
do Compendium of the Fallen | Tirisfal Glades 85.0 32.0 ?
turnin Compendium of the Fallen | Thunder Bluff 34.4 46.9 | Sage Truthseeker
# Not placed (no giver position known): In the Name of the Light; Mythology of the Titans; Brother Anton; Down the Scarlet Path; Vorrel's Revenge
]==] },
{ name = "Razorfen Downs quests 42-42 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Razorfen Downs (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Bring the Light | Stormwind City 50.3 45.5 | Archbishop Benedictus
do Bring the Light | Stormwind City 50.3 45.5 ?
turnin Bring the Light | Stormwind City 50.3 45.5 | Archbishop Benedictus
# Not placed (no giver position known): Bring the End; The Dead Heroes; Agamaggan's Blood
]==] },
{ name = "Razorfen Downs quests 42-42 (Horde)", faction = "H", text = [==[
# Dungeon guide for Razorfen Downs (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Bring the End | Undercity 74.0 33.3 | Andrew Brownell
do Bring the End | Undercity 74.0 33.3 ?
turnin Bring the End | Undercity 74.0 33.3 | Andrew Brownell
# Not placed (no giver position known): Bring the Light; The Dead Heroes; Agamaggan's Blood
]==] },
{ name = "Uldaman quests 36-43 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Uldaman (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Power Stones | Badlands 42.4 52.9 | Rigglefuzz
accept Solution to Doom | Badlands 51.4 76.9 | Theldurin the Lost
accept The Lost Dwarves | Ironforge 74.6 11.7 | Prospector Stormpike
accept Reclaimed Treasures #1360 | Ironforge 74.2 9.4 | Krom Stoutarm
goto Badlands 42.0 12.0 | Uldaman entrance
do Power Stones | Badlands 42.0 12.0 ?
do Solution to Doom | Badlands 42.0 12.0 ?
do The Lost Dwarves | Badlands 42.0 12.0 ?
do Reclaimed Treasures #1360 | Badlands 42.0 12.0 ?
turnin Power Stones | Badlands 42.4 52.9 | Rigglefuzz
turnin Solution to Doom | Badlands 51.4 76.9 | Theldurin the Lost
turnin The Lost Dwarves | Ironforge 74.6 11.7 ?
turnin Reclaimed Treasures #1360 | Ironforge 74.2 9.4 | Krom Stoutarm
# Not placed (no giver position known): The Hidden Chamber
]==] },
{ name = "Uldaman quests 36-43 (Horde)", faction = "H", text = [==[
# Dungeon guide for Uldaman (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Power Stones | Badlands 42.4 52.9 | Rigglefuzz
accept Solution to Doom | Badlands 51.4 76.9 | Theldurin the Lost
accept Reclaimed Treasures #2342 | Undercity 62.3 48.6 | Patrick Garrett
goto Badlands 42.0 12.0 | Uldaman entrance
do Power Stones | Badlands 42.0 12.0 ?
do Solution to Doom | Badlands 42.0 12.0 ?
do Reclaimed Treasures #2342 | Badlands 42.0 12.0 ?
turnin Power Stones | Badlands 42.4 52.9 | Rigglefuzz
turnin Solution to Doom | Badlands 51.4 76.9 | Theldurin the Lost
turnin Reclaimed Treasures #2342 | Undercity 62.3 48.6 | Patrick Garrett
# Not placed (no giver position known): The Lost Dwarves; The Hidden Chamber
]==] },
{ name = "Zul'Farrak quests 45-47 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Zul'Farrak (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Troll Temper | Tanaris 51.4 28.8 | Trenton Lighthammer
accept Divino-matic Rod | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
accept Tiara of the Deep | Dustwallow Marsh 46.1 57.1 | Tabetha
accept Nekrum's Medallion | Blasted Lands 66.9 19.5 | Thadius Grimshade
goto Tanaris 39.0 21.0 | Zul'Farrak entrance
do Troll Temper | Tanaris 39.0 21.0 ?
do Divino-matic Rod | Tanaris 39.0 21.0 ?
do The Prophecy of Mosh'aru | Tanaris 39.0 21.0 ?
do Tiara of the Deep | Tanaris 39.0 21.0 ?
do Nekrum's Medallion | Tanaris 39.0 21.0 ?
turnin Troll Temper | Tanaris 51.4 28.8 | Trenton Lighthammer
turnin Divino-matic Rod | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
turnin The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
turnin Tiara of the Deep | Dustwallow Marsh 46.1 57.1 | Tabetha
turnin Nekrum's Medallion | Blasted Lands 66.9 19.5 | Thadius Grimshade
]==] },
{ name = "Zul'Farrak quests 45-47 (Horde)", faction = "H", text = [==[
# Dungeon guide for Zul'Farrak (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Troll Temper | Tanaris 51.4 28.8 | Trenton Lighthammer
accept Divino-matic Rod | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
accept The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
accept Tiara of the Deep | Dustwallow Marsh 46.1 57.1 | Tabetha
goto Tanaris 39.0 21.0 | Zul'Farrak entrance
do Troll Temper | Tanaris 39.0 21.0 ?
do Divino-matic Rod | Tanaris 39.0 21.0 ?
do The Prophecy of Mosh'aru | Tanaris 39.0 21.0 ?
do Tiara of the Deep | Tanaris 39.0 21.0 ?
turnin Troll Temper | Tanaris 51.4 28.8 | Trenton Lighthammer
turnin Divino-matic Rod | Tanaris 52.5 28.5 | Chief Engineer Bilgewhizzle
turnin The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
turnin Tiara of the Deep | Dustwallow Marsh 46.1 57.1 | Tabetha
# Not placed (no giver position known): Nekrum's Medallion
]==] },
{ name = "Maraudon quests 42-51 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Maraudon (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Shadowshard Fragments #7070 | Dustwallow Marsh 66.4 49.3 | Archmage Tervosh
accept Vyletongue Corruption #7041 | Desolace 68.5 8.9 | Talendria
accept The Pariah's Instructions | Desolace 50.4 86.6 | Centaur Pariah
accept Corruption of Earth and Seed #7065 | Desolace 63.8 10.7 | Keeper Marandis
goto Desolace 29.0 62.0 | Maraudon entrance
do Shadowshard Fragments #7070 | Desolace 29.0 62.0 ?
do Vyletongue Corruption #7041 | Desolace 29.0 62.0 ?
do The Pariah's Instructions | Desolace 29.0 62.0 ?
do Corruption of Earth and Seed #7065 | Desolace 29.0 62.0 ?
turnin Shadowshard Fragments #7070 | Dustwallow Marsh 66.4 49.3 | Archmage Tervosh
turnin Vyletongue Corruption #7041 | Desolace 68.5 8.9 | Talendria
turnin The Pariah's Instructions | Desolace 50.4 86.6 | Centaur Pariah
turnin Corruption of Earth and Seed #7065 | Desolace 63.8 10.7 | Keeper Marandis
# Not placed (no giver position known): Seed of Life
]==] },
{ name = "Maraudon quests 42-51 (Horde)", faction = "H", text = [==[
# Dungeon guide for Maraudon (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Shadowshard Fragments #7068 | Orgrimmar 39.2 86.3 | Uthel'nay
accept Vyletongue Corruption #7029 | Desolace 23.2 70.3 | Vark Battlescar
accept The Pariah's Instructions | Desolace 50.4 86.6 | Centaur Pariah
accept Corruption of Earth and Seed #7064 | Desolace 26.9 77.7 | Selendra
goto Desolace 29.0 62.0 | Maraudon entrance
do Shadowshard Fragments #7068 | Desolace 29.0 62.0 ?
do Vyletongue Corruption #7029 | Desolace 29.0 62.0 ?
do The Pariah's Instructions | Desolace 29.0 62.0 ?
do Corruption of Earth and Seed #7064 | Desolace 29.0 62.0 ?
turnin Shadowshard Fragments #7068 | Orgrimmar 39.2 86.3 | Uthel'nay
turnin Vyletongue Corruption #7029 | Desolace 23.2 70.3 | Vark Battlescar
turnin The Pariah's Instructions | Desolace 50.4 86.6 | Centaur Pariah
turnin Corruption of Earth and Seed #7064 | Desolace 26.9 77.7 | Selendra
# Not placed (no giver position known): Seed of Life
]==] },
{ name = "The Temple of Atal'Hakkar quests 47-53 (Alliance)", faction = "A", text = [==[
# Dungeon guide for The Temple of Atal'Hakkar (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
accept The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
accept Into the Depths | Tanaris 52.7 45.9 | Marvon Rivetseeker
accept Haze of Evil | Feralas 45.1 25.6 | Gregan Brewspewer
accept Jammal'an the Prophet | The Hinterlands 33.8 75.2 | Atal'ai Exile
goto Swamp of Sorrows 70.0 54.0 | The Temple of Atal'Hakkar entrance
do The Prophecy of Mosh'aru | Swamp of Sorrows 70.0 54.0 ?
do The God Hakkar | Swamp of Sorrows 70.0 54.0 ?
do Into the Depths | Swamp of Sorrows 70.0 54.0 ?
do Haze of Evil | Swamp of Sorrows 70.0 54.0 ?
do Jammal'an the Prophet | Swamp of Sorrows 70.0 54.0 ?
turnin The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
turnin The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
turnin Into the Depths | Tanaris 52.7 45.9 ?
turnin Haze of Evil | Un'Goro Crater 42.9 9.6 | Muigin
turnin Jammal'an the Prophet | The Hinterlands 33.8 75.2 | Atal'ai Exile
]==] },
{ name = "The Temple of Atal'Hakkar quests 47-53 (Horde)", faction = "H", text = [==[
# Dungeon guide for The Temple of Atal'Hakkar (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
accept The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
accept Into the Depths | Tanaris 52.7 45.9 | Marvon Rivetseeker
accept Jammal'an the Prophet | The Hinterlands 33.8 75.2 | Atal'ai Exile
goto Swamp of Sorrows 70.0 54.0 | The Temple of Atal'Hakkar entrance
do The Prophecy of Mosh'aru | Swamp of Sorrows 70.0 54.0 ?
do The God Hakkar | Swamp of Sorrows 70.0 54.0 ?
do Into the Depths | Swamp of Sorrows 70.0 54.0 ?
do Jammal'an the Prophet | Swamp of Sorrows 70.0 54.0 ?
turnin The Prophecy of Mosh'aru | Tanaris 67.0 22.4 | Yeh'kinya
turnin The God Hakkar | Tanaris 67.0 22.4 | Yeh'kinya
turnin Into the Depths | Tanaris 52.7 45.9 ?
turnin Jammal'an the Prophet | The Hinterlands 33.8 75.2 | Atal'ai Exile
# Not placed (no giver position known): Haze of Evil
]==] },
{ name = "Blackrock Depths quests 58-58 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Blackrock Depths (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept A Taste of Flame #4024 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
goto Searing Gorge 35.0 84.0 | Blackrock Depths entrance
do A Taste of Flame #4024 | Searing Gorge 35.0 84.0 ?
turnin A Taste of Flame #4024 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
# Not placed (no giver position known): The Challenge; The Love Potion; A Crumpled Up Note; The Princess Saved?; Dark Iron Legacy
]==] },
{ name = "Blackrock Depths quests 58-58 (Horde)", faction = "H", text = [==[
# Dungeon guide for Blackrock Depths (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept A Taste of Flame #4024 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
goto Searing Gorge 35.0 84.0 | Blackrock Depths entrance
do A Taste of Flame #4024 | Searing Gorge 35.0 84.0 ?
turnin A Taste of Flame #4024 | Burning Steppes 95.1 31.6 | Cyrus Therepentous
# Not placed (no giver position known): The Challenge; The Love Potion; A Crumpled Up Note; The Princess Saved?; Dark Iron Legacy
]==] },
{ name = "Dire Maul quests 60-60 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Dire Maul (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Elven Legends #7482 | Feralas 31.6 43.4 | Scholar Runethorn
goto Feralas 59.0 44.0 | Dire Maul entrance
do Elven Legends #7482 | Feralas 59.0 44.0 ?
turnin Elven Legends #7482 | Feralas 31.6 43.4 | Scholar Runethorn
# Not placed (no giver position known): Libram of Focus; Libram of Rapidity; Falrin's Vendetta; The Instigator's Enchantment
]==] },
{ name = "Dire Maul quests 60-60 (Horde)", faction = "H", text = [==[
# Dungeon guide for Dire Maul (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Elven Legends #7481 | Feralas 75.2 43.8 | Sage Korolusk
goto Feralas 59.0 44.0 | Dire Maul entrance
do Elven Legends #7481 | Feralas 59.0 44.0 ?
turnin Elven Legends #7481 | Feralas 75.2 43.8 | Sage Korolusk
# Not placed (no giver position known): Libram of Focus; Libram of Rapidity; Falrin's Vendetta; The Instigator's Enchantment
]==] },
{ name = "Scholomance quests 60-60 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Scholomance (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Barov Family Fortune #5343 | Western Plaguelands 43.4 83.7 | Weldon Barov
accept Dawn's Gambit | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
goto Western Plaguelands 69.0 73.0 | Scholomance entrance
do Doctor Theolen Krastinov, the Butcher | Western Plaguelands 69.0 73.0 ?
do Kirtonos the Herald | Western Plaguelands 69.0 73.0 ?
do Barov Family Fortune #5343 | Western Plaguelands 69.0 73.0 ?
do Dawn's Gambit | Western Plaguelands 69.0 73.0 ?
turnin Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
turnin Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
turnin Barov Family Fortune #5343 | Western Plaguelands 43.4 83.7 | Weldon Barov
turnin Dawn's Gambit | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
# Not placed (no giver position known): Viewing Room
]==] },
{ name = "Scholomance quests 60-60 (Horde)", faction = "H", text = [==[
# Dungeon guide for Scholomance (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Barov Family Fortune #5341 | Tirisfal Glades 83.1 71.6 | Alexi Barov
accept Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
accept Dawn's Gambit | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
goto Western Plaguelands 69.0 73.0 | Scholomance entrance
do Barov Family Fortune #5341 | Western Plaguelands 69.0 73.0 ?
do Doctor Theolen Krastinov, the Butcher | Western Plaguelands 69.0 73.0 ?
do Kirtonos the Herald | Western Plaguelands 69.0 73.0 ?
do Dawn's Gambit | Western Plaguelands 69.0 73.0 ?
turnin Barov Family Fortune #5341 | Tirisfal Glades 83.1 71.6 | Alexi Barov
turnin Doctor Theolen Krastinov, the Butcher | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
turnin Kirtonos the Herald | Western Plaguelands 70.2 73.7 | Eva Sarkhoff
turnin Dawn's Gambit | Eastern Plaguelands 71.7 49.9 | Betina Bigglezink
# Not placed (no giver position known): Viewing Room
]==] },
{ name = "Stratholme quests 60-60 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Stratholme (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Of Love and Family #5848 | Western Plaguelands 65.8 75.4 | Artist Renfray
accept Dead Man's Plea | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept The Restless Souls #5282 | Eastern Plaguelands 11.4 26.6 | Egan
accept Houses of the Holy | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept The Archivist | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
goto Eastern Plaguelands 31.0 14.0 | Stratholme entrance
do Of Love and Family #5848 | Eastern Plaguelands 31.0 14.0 ?
do Dead Man's Plea | Eastern Plaguelands 31.0 14.0 ?
do The Restless Souls #5282 | Eastern Plaguelands 31.0 14.0 ?
do Houses of the Holy | Eastern Plaguelands 31.0 14.0 ?
do The Archivist | Eastern Plaguelands 31.0 14.0 ?
turnin Of Love and Family #5848 | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Dead Man's Plea | Eastern Plaguelands 26.1 11.3 ?
turnin The Restless Souls #5282 | Eastern Plaguelands 11.4 26.6 | Egan
turnin Houses of the Holy | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin The Archivist | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
]==] },
{ name = "Stratholme quests 60-60 (Horde)", faction = "H", text = [==[
# Dungeon guide for Stratholme (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Of Love and Family #5848 | Western Plaguelands 65.8 75.4 | Artist Renfray
accept Dead Man's Plea | Eastern Plaguelands 26.1 11.3 | Anthion Harmon
accept The Restless Souls #5282 | Eastern Plaguelands 11.4 26.6 | Egan
accept Houses of the Holy | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
accept The Archivist | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
goto Eastern Plaguelands 31.0 14.0 | Stratholme entrance
do Of Love and Family #5848 | Eastern Plaguelands 31.0 14.0 ?
do Dead Man's Plea | Eastern Plaguelands 31.0 14.0 ?
do The Restless Souls #5282 | Eastern Plaguelands 31.0 14.0 ?
do Houses of the Holy | Eastern Plaguelands 31.0 14.0 ?
do The Archivist | Eastern Plaguelands 31.0 14.0 ?
turnin Of Love and Family #5848 | Eastern Plaguelands 5.2 35.6 | Tirion Fordring
turnin Dead Man's Plea | Eastern Plaguelands 26.1 11.3 ?
turnin The Restless Souls #5282 | Eastern Plaguelands 11.4 26.6 | Egan
turnin Houses of the Holy | Eastern Plaguelands 71.9 48.3 | Leonid Barthalomew the Revered
turnin The Archivist | Eastern Plaguelands 71.6 50.1 | Duke Nicholas Zverenhoff
]==] },
{ name = "Upper Blackrock Spire quests 54-60 (Alliance)", faction = "A", text = [==[
# Dungeon guide for Upper Blackrock Spire (Alliance): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Dragonkin Menace | Burning Steppes 85.8 69.0 | Helendis Riverhorn
accept General Drakkisath's Demise | Burning Steppes 84.7 69.0 | Marshal Maxwell
do Dragonkin Menace | Burning Steppes 85.8 69.0 ?
do General Drakkisath's Demise | Burning Steppes 84.7 69.0 ?
turnin Dragonkin Menace | Burning Steppes 85.8 69.0 | Helendis Riverhorn
turnin General Drakkisath's Demise | Burning Steppes 84.7 69.0 | Marshal Maxwell
# Not placed (no giver position known): Warlord's Command; Seal of Ascension
]==] },
{ name = "Upper Blackrock Spire quests 60-60 (Horde)", faction = "H", text = [==[
# Dungeon guide for Upper Blackrock Spire (Horde): pick up its quests, go in and do them, turn them in.
# '?' = about here: the arrow follows the game's quest marker for that step.
# Giver data: QuestieDB (GPL v3) and community guides. Unverified.
accept Warlord's Command | Badlands 5.8 47.5 | Warlord Goretooth
accept For The Horde! | Orgrimmar 31.7 37.8 | Thrall
do Warlord's Command | Badlands 5.8 47.5 ?
do For The Horde! | Orgrimmar 31.7 37.8 ?
turnin Warlord's Command | Badlands 5.8 47.5 | Warlord Goretooth
turnin For The Horde! | Orgrimmar 31.7 37.8 | Thrall
# Not placed (no giver position known): General Drakkisath's Demise; Seal of Ascension; Dragonkin Menace
]==] },
}
