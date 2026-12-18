-- General guides for every spec that has no Forever guide yet.
-- These follow standard Classic-era play. Forever changes some spells and talents, so each one is
-- marked general = true and the coach says so. A pasted Forever guide in Guides.lua always wins.
-- Only spells you actually know are ever mentioned in live hints.
local FC = ForeverCoach
local G = FC.Guides

local SRC = "General Classic-era guide (not from Forever's own guides; some Forever spells and talents differ)"

local function add(key, guide)
  if G[key] then return end   -- never replace a Forever guide
  guide.src = guide.src or SRC
  guide.general = true
  G[key] = guide
end

-- ------------------------------------------------------------ Warrior
add("WARRIOR|Arms", {
  role = "dps",
  stance = "Battle Stance",
  prebuff = { { "Battle Shout" } },
  ready = { "Mortal Strike" },
  dump = { spell = "Heroic Strike", at = 60, keep = "Mortal Strike" },
  defensives = { "Intimidating Shout" },
  tips = {
    "Priority: Mortal Strike on cooldown, Overpower whenever the target dodges, Execute below 20% health, Heroic Strike only with spare Rage.",
    "Keep Battle Shout up all the time. It is cheap and affects your whole group.",
    "Use Sweeping Strikes before you hit two or more enemies, then Cleave or Whirlwind for AoE.",
    "Charge in to start the fight with Rage, and Hamstring targets that run.",
    "Rend helps on long fights against targets that can bleed, but skip it on short pulls.",
    "Death Wish (if talented) and Recklessness are your burst cooldowns: line them up with Execute or a big pull.",
  },
})

add("WARRIOR|Fury", {
  role = "dps",
  stance = "Berserker Stance",
  prebuff = { { "Battle Shout" } },
  ready = { "Bloodthirst", "Whirlwind" },
  dump = { spell = "Heroic Strike", at = 50, keep = "Bloodthirst / Whirlwind" },
  defensives = { "Intimidating Shout" },
  tips = {
    "Priority: Bloodthirst on cooldown, Whirlwind on cooldown, Execute below 20% health, Heroic Strike with spare Rage to avoid capping.",
    "Dual wield: your offhand misses a lot without Hit, so Hit is worth more for you than almost anything else.",
    "Keep Battle Shout up. Bloodrage gives free Rage at the start of a fight.",
    "Death Wish and Recklessness are your burst cooldowns. Use them with Execute or on big pulls, and watch your threat.",
    "AoE: Whirlwind and Cleave (with spare Rage) when two or more enemies are in front of you.",
    "Berserker Rage gives Rage and fear immunity: use it when you're about to be feared.",
  },
})

-- ------------------------------------------------------------ Paladin
add("PALADIN|Holy", {
  role = "healer",
  prebuff = {
    { "Blessing of Wisdom", "Blessing of Kings", "Blessing of Light", "Blessing of Might", "Blessing of Salvation", "Greater Blessing of Wisdom", "Greater Blessing of Kings" },
    { "Devotion Aura", "Concentration Aura", "Retribution Aura" },
  },
  defensives = { "Divine Shield", "Lay on Hands", "Divine Protection" },
  lowmana = 20,
  tips = {
    "Heal mostly with Flash of Light: it is cheap and efficient. Use Holy Light (a lower rank if the target isn't badly hurt) for big hits.",
    "Divine Favor before a big Holy Light guarantees a crit. Holy Shock (if talented) is your instant emergency heal.",
    "Judge Seal of Wisdom or Seal of Light on bosses only if your group asks for it. Otherwise stay out of melee and keep healing.",
    "Cleanse poison, disease and magic off your group between heals.",
    "Divine Shield or Divine Protection when you pull threat. Lay on Hands is your full-health emergency button.",
    "Mana is everything: stop casting for 5 seconds when you can, and drink after each pull.",
  },
})

add("PALADIN|Retribution", {
  role = "dps",
  prebuff = {
    { "Seal of Command", "Seal of Righteousness", "Seal of the Crusader", "Seal of Wisdom", "Seal of Light", "Seal of Justice" },
    { "Blessing of Might", "Blessing of Kings", "Blessing of Wisdom", "Greater Blessing of Might", "Greater Blessing of Kings" },
    { "Retribution Aura", "Sanctity Aura", "Devotion Aura" },
  },
  ready = { "Judgement" },
  manaGate = { Judgement = 20 },
  defensives = { "Divine Shield", "Lay on Hands", "Divine Protection" },
  lowmana = 15,
  tips = {
    "Keep a Seal up at all times. Seal of Command is best with a slow two-handed weapon; Seal of Righteousness is fine while leveling.",
    "Judge your Seal when Judgement is ready, then put the Seal straight back on.",
    "Open with Seal of the Crusader and judge it if no other Paladin is covering it.",
    "Exorcism on Undead and Demons, and Hammer of Wrath below 20% health, are strong finishers.",
    "Consecration is good AoE but costs a lot of mana: use it on packs, not single targets.",
    "Watch your mana. Seal of Wisdom or a drink between pulls keeps you going while leveling.",
  },
})

-- ------------------------------------------------------------ Rogue
local ROGUE_TIPS = {
  "Build combo points, then spend them: keep Slice and Dice up and finish with Eviscerate at 5 points.",
  "Don't sit at full Energy: you waste regeneration. Spend it before it caps.",
  "Apply poisons to both weapons before every pull (Instant Poison is a solid default).",
  "Kick interrupts casters. Gouge and Sap give you time to bandage or reset a bad pull.",
  "Evasion when a melee mob is hurting you. Vanish drops threat completely in groups.",
  "AoE: Blade Flurry (Combat) hits a second target. Otherwise focus one enemy at a time.",
}
local function rogue(extraReady, extraTips)
  local tips = {}
  for _, t in ipairs(extraTips) do table.insert(tips, t) end
  for _, t in ipairs(ROGUE_TIPS) do table.insert(tips, t) end
  return {
    role = "dps",
    ready = extraReady,
    defensives = { "Evasion", "Vanish" },
    overcap = { at = 90, msg = "Energy is nearly full. Spend it now so none is wasted." },
    tips = tips,
  }
end
add("ROGUE|Combat", rogue({ "Adrenaline Rush" }, {
  "Priority: Slice and Dice up, Sinister Strike to build, Eviscerate at 5 combo points.",
  "Adrenaline Rush is your main burst cooldown: use it whenever it's ready on fights that last.",
}))
add("ROGUE|Assassination", rogue({ "Cold Blood" }, {
  "Priority: Slice and Dice up, Sinister Strike (or Backstab from behind with a dagger), Eviscerate at 5 combo points.",
  "Cold Blood guarantees a crit: use it right before a 5-point Eviscerate.",
}))
add("ROGUE|Subtlety", rogue({ "Ghostly Strike" }, {
  "Open from Stealth with Ambush (dagger) or Cheap Shot, then Backstab from behind or Sinister Strike.",
  "Ghostly Strike builds a combo point and adds dodge: use it on cooldown when solo.",
  "Preparation (if talented) resets Vanish and Evasion: save it for emergencies.",
}))

-- ------------------------------------------------------------ Priest
local PRIEST_BUFFS = { { "Power Word: Fortitude", "Prayer of Fortitude" }, { "Inner Fire" } }
add("PRIEST|Holy", {
  role = "healer",
  prebuff = PRIEST_BUFFS,
  ready = {},
  defensives = { "Power Word: Shield", "Desperate Prayer", "Fade" },
  lowmana = 20,
  tips = {
    "Heal with Greater Heal or Heal (a lower rank if the damage is light), and Flash Heal only when someone is about to die: it costs a lot of mana.",
    "Renew on the tank between big heals. Prayer of Healing when several group members are hurt.",
    "Power Word: Shield the tank before the pull, but watch the Weakened Soul timer.",
    "Fade when an enemy comes after you, and Psychic Scream if several do (careful near other packs).",
    "Inner Focus makes your next spell free: use it on an expensive heal.",
    "Stop casting for 5 seconds when the group is healthy so your mana regenerates faster.",
  },
})
add("PRIEST|Discipline", {
  role = "healer",
  prebuff = PRIEST_BUFFS,
  ready = { "Power Infusion" },
  defensives = { "Power Word: Shield", "Desperate Prayer", "Fade" },
  lowmana = 20,
  tips = {
    "Power Word: Shield absorbs damage before it lands: shield the tank and anyone taking spikes.",
    "Heal with Heal or Greater Heal, and Renew on the tank. Flash Heal only in emergencies.",
    "Power Infusion speeds up a damage dealer's or healer's spells: give it to a caster during big damage.",
    "Inner Focus makes your next spell free: use it on Greater Heal or Prayer of Healing.",
    "Fade when you pull threat. Dispel Magic removes harmful magic from friends.",
  },
})
add("PRIEST|Shadow", {
  role = "dps",
  prebuff = PRIEST_BUFFS,
  ready = { "Mind Blast" },
  dots = { { spell = "Shadow Word: Pain" }, { spell = "Vampiric Embrace" } },
  defensives = { "Power Word: Shield", "Psychic Scream", "Desperate Prayer" },
  lowmana = 15,
  tips = {
    "Priority: Shadow Word: Pain up, Mind Blast on cooldown, Mind Flay to fill. Vampiric Embrace heals you and your group.",
    "Be in Shadowform for the damage bonus (and less physical damage taken).",
    "While leveling, Power Word: Shield yourself before the pull and wand the target at low health to save mana.",
    "Shadow Word: Pain on several mobs is good AoE pressure; Psychic Scream if they reach you.",
    "Fade drops threat in groups. Silence (if talented) stops casters.",
  },
})

-- ------------------------------------------------------------ Shaman
add("SHAMAN|Elemental", {
  role = "dps",
  prebuff = { { "Lightning Shield" } },
  ready = { "Elemental Mastery" },
  dots = { { spell = "Flame Shock" } },
  lowmana = 15,
  tips = {
    "Priority: Lightning Bolt as your main spell, Flame Shock on targets that live long enough, Earth Shock to interrupt or finish.",
    "Elemental Mastery makes your next spell a free crit: use it on Chain Lightning or Lightning Bolt.",
    "Chain Lightning is your AoE and a strong burst spell, but it costs a lot of mana.",
    "Drop Searing Totem or Magma Totem (AoE) for extra damage, and a Grounding or Tremor Totem when the fight needs it.",
    "Watch mana: drop a Mana Spring Totem and use lower ranks of Lightning Bolt on weak targets.",
  },
})
add("SHAMAN|Enhancement", {
  role = "dps",
  prebuff = { { "Lightning Shield" } },
  ready = { "Stormstrike" },
  dots = { { spell = "Flame Shock" } },
  lowmana = 15,
  tips = {
    "Use a slow two-handed weapon with Windfury Weapon (or Rockbiter while low level).",
    "Priority: Stormstrike on cooldown, then Earth Shock (more damage after Stormstrike) or Flame Shock.",
    "Strength of Earth and Windfury or Grace of Air totems boost your damage a lot. Drop them before the pull.",
    "Keep Lightning Shield up. Healing Wave between pulls saves downtime.",
    "AoE: Magma Totem and Fire Nova Totem when several enemies are close.",
  },
})
add("SHAMAN|Restoration", {
  role = "healer",
  manaSpell = { spell = "Mana Tide Totem", at = 50 },
  defensives = { "Nature's Swiftness" },
  lowmana = 20,
  tips = {
    "Chain Heal is your best heal when several people are hurt. Lesser Healing Wave is fast for emergencies; Healing Wave (lower ranks) is efficient.",
    "Nature's Swiftness makes your next heal instant: save it for when someone is about to die.",
    "Keep Mana Spring Totem down and use Mana Tide Totem when your mana is half gone.",
    "Purge enemy buffs and Cure Poison or Cure Disease on your group between heals.",
    "Tremor Totem against fear, Grounding Totem against a big enemy spell.",
  },
})

-- ------------------------------------------------------------ Mage
local MAGE_BUFFS = { { "Arcane Intellect", "Arcane Brilliance" }, { "Mage Armor", "Ice Armor", "Frost Armor" } }
local MAGE_DEF = { "Ice Block", "Ice Barrier", "Frost Nova", "Mana Shield" }
add("MAGE|Frost", {
  role = "dps",
  prebuff = MAGE_BUFFS,
  defensives = MAGE_DEF,
  manaSpell = { spell = "Evocation", at = 15 },
  tips = {
    "Frostbolt is your main spell. Frost Nova, then step back and keep casting while the target is frozen.",
    "Ice Barrier before the pull (if talented), Ice Block when you are about to die.",
    "AoE: Frost Nova, then Blizzard or Cone of Cold. Arcane Explosion when they reach you.",
    "Cold Snap resets your Frost cooldowns: Frost Nova and Ice Block again in an emergency.",
    "Use Evocation when mana is low and a mana gem before that. Conjure food and water to save money and downtime.",
  },
})
add("MAGE|Fire", {
  role = "dps",
  prebuff = MAGE_BUFFS,
  ready = { "Combustion" },
  defensives = MAGE_DEF,
  manaSpell = { spell = "Evocation", at = 15 },
  tips = {
    "Fireball is your main spell. Fire Blast and Scorch are instant or quick finishers.",
    "Combustion makes your next fire spells crit more: use it at the start of a fight or on a big pull.",
    "On long fights, a few Scorches first stack Fire Vulnerability on the target for more damage.",
    "AoE: Flamestrike, Blast Wave (if talented), and Arcane Explosion up close.",
    "Fire builds threat fast in groups: stop casting for a moment if you're near the top of the threat meter.",
  },
})
add("MAGE|Arcane", {
  role = "dps",
  prebuff = MAGE_BUFFS,
  ready = { "Arcane Power", "Presence of Mind" },
  defensives = MAGE_DEF,
  manaSpell = { spell = "Evocation", at = 15 },
  tips = {
    "Frostbolt or Fireball is still your main spell. Arcane Missiles is a strong extra.",
    "Arcane Power and Presence of Mind are burst cooldowns: use them together on a big spell.",
    "Arcane Explosion is excellent AoE when enemies are close.",
    "Watch mana: Arcane Power raises the cost of everything. Use Evocation and mana gems.",
    "Counterspell interrupts and locks out enemy casters.",
  },
})

-- ------------------------------------------------------------ Warlock
local LOCK_BUFFS = { { "Demon Armor", "Demon Skin" } }
local LOCK_DEF = { "Death Coil", "Howl of Terror", "Fear" }
add("WARLOCK|Affliction", {
  role = "dps",
  needPet = true,
  prebuff = LOCK_BUFFS,
  dots = { { spell = "Corruption" }, { spell = "Curse of Agony" }, { spell = "Siphon Life" } },
  defensives = LOCK_DEF,
  manaSpell = { spell = "Life Tap", at = 20 },
  tips = {
    "Keep Corruption, Curse of Agony and Siphon Life on the target, then Shadow Bolt or Drain Life to fill.",
    "Use Life Tap for mana, then Drain Life or a Healthstone to get the health back.",
    "Drain Soul as a target dies to get Soul Shards.",
    "AoE: put Corruption and Curse of Agony on several targets, then Rain of Fire or Hellfire (Hellfire hurts you too).",
    "Your pet tanks while leveling: let it get threat before you start.",
  },
})
add("WARLOCK|Demonology", {
  role = "dps",
  needPet = true,
  prebuff = LOCK_BUFFS,
  dots = { { spell = "Corruption" }, { spell = "Curse of Agony" } },
  defensives = LOCK_DEF,
  manaSpell = { spell = "Life Tap", at = 20 },
  tips = {
    "Keep your demon out at all times: it is a big part of your damage and your safety.",
    "Corruption and Curse of Agony up, then Shadow Bolt. Health Funnel keeps your demon alive.",
    "Soul Link (if talented) shares damage with your pet, and Demonic Sacrifice trades your pet for a strong buff in raids.",
    "Use Life Tap for mana. Fel Domination lets you summon a new demon fast.",
    "Fear one target at a time, or Howl of Terror when several reach you.",
  },
})
add("WARLOCK|Destruction", {
  role = "dps",
  needPet = true,
  prebuff = LOCK_BUFFS,
  ready = { "Conflagrate" },
  dots = { { spell = "Immolate" } },
  defensives = LOCK_DEF,
  manaSpell = { spell = "Life Tap", at = 20 },
  tips = {
    "Shadow Bolt is your main spell. Immolate on targets that live long, then Conflagrate (if talented) for burst.",
    "Shadowburn finishes a target fast at low health.",
    "Your curse comes first if you're assigned one in a group.",
    "Destruction builds threat quickly: watch the meter in groups.",
    "AoE: Rain of Fire or Hellfire. Use Life Tap for mana and Drain Life to recover health.",
  },
})

-- ------------------------------------------------------------ Druid
add("DRUID|Restoration", {
  role = "healer",
  prebuff = { { "Mark of the Wild", "Gift of the Wild" } },
  manaSpell = { spell = "Innervate", at = 30 },
  defensives = { "Nature's Swiftness", "Barkskin" },
  lowmana = 20,
  tips = {
    "Rejuvenation on the tank, Healing Touch (lower ranks for small damage) for big hits, Regrowth for quick heals.",
    "Swiftmend (if talented) instantly heals using your Rejuvenation or Regrowth: save it for emergencies.",
    "Nature's Swiftness plus Healing Touch is your instant emergency heal.",
    "Innervate yourself when mana is low, or give it to another healer who needs it more.",
    "Tranquility heals everyone near you on group-wide damage. Remove Curse and Abolish Poison between heals.",
  },
})

-- ------------------------------------------------------------ before talents (levels 1-9)
G["WARRIOR|*"] = { general = true, src = SRC, prebuff = { { "Battle Shout" } }, dump = { spell = "Heroic Strike", at = 50, keep = "your next ability" },
  tips = { "Charge in, keep Battle Shout up, Rend on longer fights, Heroic Strike with spare Rage.", "Get your first talent points at level 10." } }
G["PALADIN|*"] = { general = true, src = SRC, prebuff = { { "Seal of Righteousness" }, { "Devotion Aura" } }, ready = { "Judgement" },
  tips = { "Keep a Seal up, judge it when Judgement is ready, then put the Seal back.", "Heal yourself with Holy Light between pulls instead of eating." } }
G["HUNTER|*"] = { general = true, src = SRC, dots = { { spell = "Serpent Sting" }, { spell = "Hunter's Mark" } },
  tips = { "Hunter's Mark, Serpent Sting, then Auto Shot and Arcane Shot.", "At level 10 you get a pet quest: your pet will do much of your damage." } }
G["ROGUE|*"] = { general = true, src = SRC, overcap = { at = 90, msg = "Energy is nearly full. Spend it now so none is wasted." },
  tips = { "Sinister Strike to build combo points, Eviscerate at 3-5 points.", "Open from Stealth when you can." } }
G["PRIEST|*"] = { general = true, src = SRC, prebuff = PRIEST_BUFFS, dots = { { spell = "Shadow Word: Pain" } },
  tips = { "Shield yourself, Shadow Word: Pain, Smite or Mind Blast, then wand the target to save mana.", "Drink between pulls." } }
G["SHAMAN|*"] = { general = true, src = SRC, prebuff = { { "Lightning Shield" } },
  tips = { "Lightning Bolt to pull, then melee with Rockbiter Weapon and Earth Shock.", "Healing Wave between pulls." } }
G["MAGE|*"] = { general = true, src = SRC, prebuff = MAGE_BUFFS,
  tips = { "Frostbolt or Fireball, Fire Blast as a finisher, Frost Nova if they reach you.", "Conjure water and food to save money." } }
G["WARLOCK|*"] = { general = true, src = SRC, needPet = true, prebuff = LOCK_BUFFS, dots = { { spell = "Corruption" }, { spell = "Immolate" } },
  tips = { "Let your Imp or Voidwalker start the fight, then Corruption, Immolate and Shadow Bolt.", "Life Tap for mana, eat to recover health." } }
G["DRUID|*"] = { general = true, src = SRC, prebuff = { { "Mark of the Wild" }, { "Thorns" } }, dots = { { spell = "Moonfire" } },
  tips = { "Wrath to pull, Moonfire, then Wrath again. Rejuvenation or Healing Touch when hurt.", "At level 10 you can learn Bear Form." } }

-- ------------------------------------------------------------ why a spell matters (live hints)
local WHY = FC.WHY or {}
local more = {
  ["Mortal Strike"] = "your biggest hit", Bloodthirst = "your biggest hit", Whirlwind = "hits up to 4 enemies",
  ["Battle Shout"] = "more attack power for your group",
  ["Adrenaline Rush"] = "doubles your energy regeneration", ["Cold Blood"] = "a guaranteed crit", ["Ghostly Strike"] = "damage and extra dodge",
  ["Mind Blast"] = "your strongest direct shadow damage", ["Shadow Word: Pain"] = "damage over time", ["Vampiric Embrace"] = "heals your group as you deal damage",
  ["Power Infusion"] = "faster, cheaper spells",
  Stormstrike = "big hit and more nature damage taken", ["Flame Shock"] = "damage over time", ["Elemental Mastery"] = "a free guaranteed crit",
  Combustion = "more fire crits", ["Arcane Power"] = "much more spell damage", ["Presence of Mind"] = "an instant cast",
  Corruption = "damage over time", ["Curse of Agony"] = "damage over time", ["Siphon Life"] = "damage that heals you", Immolate = "damage over time and Conflagrate",
  Conflagrate = "a big instant hit",
}
for k, v in pairs(more) do if not WHY[k] then WHY[k] = v end end

-- ------------------------------------------------------------ race, professions, consumables (general)
FC.ClassExtras = {
  WARRIOR = { consumable = { "Strength and Agility elixirs, a Health Potion, and food that adds Strength or Stamina.", "Bandages save a lot of downtime: First Aid is worth training on every class." },
    profession = { "Mining with Blacksmithing or Engineering, or two gathering professions for gold while leveling." } },
  PALADIN = { consumable = { "Mana potions and Intellect or Strength elixirs, depending on what you heal or hit with." },
    profession = { "Mining with Blacksmithing for weapons, or Herbalism with Alchemy for potions." } },
  HUNTER = { consumable = { "Agility elixirs, plenty of arrows or bullets, and food for your pet." },
    profession = { "Skinning with Leatherworking (your own armor and quivers), or Engineering for scopes and ammo." } },
  ROGUE = { consumable = { "Poisons on both weapons, Agility elixirs, and Health Potions or bandages." },
    profession = { "Skinning with Leatherworking, or Engineering for explosives and gadgets." } },
  PRIEST = { consumable = { "Mana potions, Intellect or Spirit food, and a wand from Enchanting or a quest." },
    profession = { "Tailoring with Enchanting: your own cloth gear, wands and enchants." } },
  SHAMAN = { consumable = { "Mana potions, plus Strength/Agility (Enhancement) or Intellect (Elemental/Restoration) elixirs." },
    profession = { "Herbalism with Alchemy, or Mining with Engineering." } },
  MAGE = { consumable = { "Conjure your own food and water. Mana potions and spell damage elixirs for hard fights." },
    profession = { "Tailoring with Enchanting: cloth gear, wands and enchants." } },
  WARLOCK = { consumable = { "Healthstones and Soulstones (made by you), mana potions, and spell damage elixirs." },
    profession = { "Tailoring with Enchanting: cloth gear, wands and enchants." } },
  DRUID = { consumable = { "Mana potions, and elixirs for your form: Agility and Strength in Cat or Bear, Intellect for caster forms." },
    profession = { "Herbalism (it works in travel forms on some servers) with Alchemy, or Skinning with Leatherworking." } },
}
