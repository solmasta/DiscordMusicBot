-- Preset sequences, keyed by class token. Each is a complete sequence:
--   fn       sequential | priority | reverse | random
--   reset    combat | target | combat/target
--   pre      commands run once when the sequence starts
--   keypress commands run on every press, before the step
--   post     commands run each time a loop completes
--   steps    one per entry; ";;" puts several commands in one step. In a
--            single step, commands run top to bottom and the first one that
--            casts wins, so "A ;; B ;; C" works as a priority list.
-- Spell names are Retail-style; edit them in the editor if your client differs.
local function chain(...) return table.concat({ ... }, " ;; ") end

-- Every press: target the nearest enemy if you have none (macro-native, safe in combat) and pop trinkets in combat.
-- (Cat has no interrupt/AoE/cooldown abilities in Forever other than Shifting Power.)
-- Hold ALT when the HUD says FINISH (target under 20%) to cast Ferocious Bite first.
local CAT_KEYPRESS = chain("/targetenemy [noharm][dead]", "/cast [mod:alt,harm] Ferocious Bite", "/use [combat] 13", "/use [combat] 14")

-- Builder: Shred from behind, Claw from the front.
local CAT_BUILD = chain("Shred", "Claw")

WoWForeverPresets = {
    WARRIOR = {
        { name = "Arms", fn = "sequential", reset = "combat/target", pre = "/cast [nostance:1] Battle Stance",
          keypress = "/startattack", post = "",
          steps = { chain("Execute", "Mortal Strike", "Overpower", "Slam") } },
        { name = "Fury", fn = "sequential", reset = "combat/target", pre = "", keypress = "/startattack", post = "",
          steps = { chain("Execute", "Rampage", "Bloodthirst", "Raging Blow", "Whirlwind") } },
    },
    PALADIN = {
        { name = "Retribution", fn = "sequential", reset = "combat/target", pre = "", keypress = "/startattack", post = "",
          steps = { chain("Hammer of Wrath", "Blade of Justice", "Judgment", "Crusader Strike") } },
    },
    HUNTER = {
        { name = "Beast Mastery", fn = "sequential", reset = "combat/target", pre = "/cast [nopet] Call Pet 1",
          keypress = "/petattack", post = "",
          steps = { chain("Kill Command", "Barbed Shot", "Cobra Shot") } },
    },
    ROGUE = {
        { name = "Outlaw", fn = "sequential", reset = "combat/target", pre = "/cast [nostealth] Stealth",
          keypress = "/startattack", post = "",
          steps = { chain("Between the Eyes", "Dispatch", "Pistol Shot", "Sinister Strike") } },
    },
    PRIEST = {
        { name = "Shadow", fn = "sequential", reset = "combat/target", pre = "/cast [noform] !Shadowform",
          keypress = "", post = "",
          steps = { chain("Shadow Word: Death", "Mind Blast", "Mind Flay") } },
    },
    DEATHKNIGHT = {
        { name = "Frost", fn = "sequential", reset = "combat/target", pre = "", keypress = "/startattack", post = "",
          steps = { chain("Frost Strike", "Obliterate", "Howling Blast") } },
    },
    SHAMAN = {
        { name = "Elemental", fn = "sequential", reset = "combat/target", pre = "", keypress = "", post = "",
          steps = { chain("Lava Burst", "Earth Shock", "Lightning Bolt") } },
    },
    MAGE = {
        { name = "Frost", fn = "sequential", reset = "combat/target", pre = "", keypress = "", post = "",
          steps = { chain("Ice Lance", "Frostbolt") } },
        { name = "Fire", fn = "sequential", reset = "combat/target", pre = "", keypress = "", post = "",
          steps = { chain("Pyroblast", "Fire Blast", "Fireball") } },
    },
    WARLOCK = {
        { name = "Affliction", fn = "sequential", reset = "combat/target", pre = "/cast [nopet] Summon Imp",
          keypress = "", post = "",
          steps = { "Agony", "Corruption", "Unstable Affliction", "Shadow Bolt", "Shadow Bolt" } },
        { name = "Destruction", fn = "sequential", reset = "combat/target", pre = "/cast [nopet] Summon Imp",
          keypress = "", post = "",
          steps = { chain("Conflagrate", "Chaos Bolt", "Incinerate") } },
    },
    MONK = {
        { name = "Windwalker", fn = "sequential", reset = "combat/target", pre = "", keypress = "/startattack", post = "",
          steps = { chain("Rising Sun Kick", "Fists of Fury", "Blackout Kick", "Tiger Palm") } },
    },
    DRUID = {
        { name = "Balance", fn = "sequential", reset = "combat/target", pre = "/cast [noform:{Moonkin Form}] !Moonkin Form",
          keypress = "", post = "",
          steps = { chain("Starsurge", "Wrath") } },
        -- WoW: Forever Feral (guide, patch 1.60.1), using only abilities the guide lists
        -- for cat: Rake, Rip, Shred, Claw, Faerie Fire, Shifting Power. Rip is cast at
        -- 3 combo points by press count (Rake + 2 builders, or 3 builders; macros can't
        -- read combo points, so use /forever reset if a failed cast drifts the count).
        { name = "Feral Cat (Forever)", fn = "sequential", reset = "combat/target",
          pre = "/cast [noform:{Cat Form}] !Cat Form", keypress = CAT_KEYPRESS, post = "",
          steps = {
              chain("[combat] Faerie Fire (Feral)", CAT_BUILD),
              chain("Rake", CAT_BUILD),
              CAT_BUILD, CAT_BUILD,
              chain("Rip", CAT_BUILD),
              CAT_BUILD, CAT_BUILD, CAT_BUILD,
              chain("Rip", CAT_BUILD),
              chain("Shifting Power", CAT_BUILD),
          } },
    },
    DEMONHUNTER = {
        { name = "Havoc", fn = "sequential", reset = "combat/target", pre = "", keypress = "/startattack", post = "",
          steps = { chain("Eye Beam", "Blade Dance", "Chaos Strike", "Demon's Bite") } },
    },
    EVOKER = {
        { name = "Devastation", fn = "sequential", reset = "combat/target", pre = "", keypress = "", post = "",
          steps = { chain("Eternity Surge", "Disintegrate", "Living Flame") } },
    },
}

-- Forms, stances and pets must be re-checked on EVERY press, not once at the start,
-- or the sequence keeps casting in the wrong form after you shapeshift out and back.
-- So each preset's "pre" line is folded into the front of its "keypress" block
-- (the [noform]/[nopet] conditions make it a no-op when already correct).
for _, list in pairs(WoWForeverPresets) do
    for _, p in ipairs(list) do
        if p.pre and p.pre ~= "" then
            p.keypress = (p.keypress and p.keypress ~= "") and (p.pre .. " ;; " .. p.keypress) or p.pre
            p.pre = ""
        end
    end
end
