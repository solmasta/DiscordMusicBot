-- Preset rotations, keyed by class token. These are simple starting points
-- (spell names are Retail names); edit them with /forever after loading.
-- mode "priority": first castable spell wins each press.
-- mode "sequence": steps through the list one press at a time.
WoWForeverPresets = {
    WARRIOR = {
        { name = "Arms",  mode = "priority", spells = { "Execute", "Mortal Strike", "Overpower", "Slam" } },
        { name = "Fury",  mode = "priority", spells = { "Execute", "Rampage", "Bloodthirst", "Raging Blow", "Whirlwind" } },
    },
    PALADIN = {
        { name = "Retribution", mode = "priority", spells = { "Hammer of Wrath", "Blade of Justice", "Judgment", "Crusader Strike" } },
    },
    HUNTER = {
        { name = "Beast Mastery", mode = "priority", spells = { "Kill Command", "Barbed Shot", "Cobra Shot" } },
    },
    ROGUE = {
        { name = "Outlaw", mode = "priority", spells = { "Between the Eyes", "Dispatch", "Pistol Shot", "Sinister Strike" } },
    },
    PRIEST = {
        { name = "Shadow", mode = "priority", spells = { "Shadow Word: Death", "Mind Blast", "Mind Flay" } },
    },
    DEATHKNIGHT = {
        { name = "Frost", mode = "priority", spells = { "Frost Strike", "Obliterate", "Howling Blast" } },
    },
    SHAMAN = {
        { name = "Elemental", mode = "priority", spells = { "Lava Burst", "Earth Shock", "Lightning Bolt" } },
    },
    MAGE = {
        { name = "Frost", mode = "priority", spells = { "Ice Lance", "Frostbolt" } },
        { name = "Fire",  mode = "priority", spells = { "Pyroblast", "Fire Blast", "Fireball" } },
    },
    WARLOCK = {
        { name = "Affliction", mode = "sequence", spells = { "Agony", "Corruption", "Unstable Affliction", "Shadow Bolt", "Shadow Bolt" } },
        { name = "Destruction", mode = "priority", spells = { "Conflagrate", "Chaos Bolt", "Incinerate" } },
    },
    MONK = {
        { name = "Windwalker", mode = "priority", spells = { "Rising Sun Kick", "Fists of Fury", "Blackout Kick", "Tiger Palm" } },
    },
    DRUID = {
        { name = "Balance", mode = "priority", spells = { "Starsurge", "Wrath" } },
    },
    DEMONHUNTER = {
        { name = "Havoc", mode = "priority", spells = { "Eye Beam", "Blade Dance", "Chaos Strike", "Demon's Bite" } },
    },
    EVOKER = {
        { name = "Devastation", mode = "priority", spells = { "Eternity Surge", "Disintegrate", "Living Flame" } },
    },
}
