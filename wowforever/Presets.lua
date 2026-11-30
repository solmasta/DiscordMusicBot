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

local CAT_KEYPRESS = chain(
    "/run WFT()",
    "/cast [mod:shift,harm] Skull Bash",
    "/use [combat] 13", "/use [combat] 14",
    "/cast [combat] Berserk", "/cast [combat] Tiger's Fury")

-- Builder: Swipe while Ctrl is held (AoE), otherwise Shred, or Claw from the front.
local CAT_BUILD = chain("[mod:ctrl] Swipe (Cat)", "[mod:ctrl] Swipe", "Shred", "Claw")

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
        { name = "Shadow", fn = "sequential", reset = "combat/target", pre = "/cast [noform] Shadowform",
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
        { name = "Balance", fn = "sequential", reset = "combat/target", pre = "/cast [noform:5] Moonkin Form",
          keypress = "", post = "",
          steps = { chain("Starsurge", "Wrath") } },
        -- WoW: Forever Feral (guide, patch 1.60.1). One all-in-one cat preset.
        -- HOLD CTRL while pressing for AoE: the builder becomes Swipe and Thrash replaces
        -- Rake. Release for single target. Every press: retarget the closest enemy if you
        -- have no live hostile target, auto-attack, and fire trinkets, Berserk and
        -- Tiger's Fury when ready in combat, and Skull Bash (interrupt) while Shift is held. Macros can't read combo points, so the
        -- finishers at 3 points (Rip) count presses (3 builders = 3 points); /forever reset
        -- if a failed cast drifts the count. Mangle (Cat) is a bleed-boosting builder; Rake/Mangle
        -- also give combo points, so Rip lands on the 5th press after a Rip.
        { name = "Feral Cat - ST + AoE (Forever)", fn = "sequential", reset = "combat/target",
          pre = "/cast [noform:3] Cat Form", keypress = CAT_KEYPRESS, post = "",
          steps = {
              chain("[combat] Faerie Fire (Feral)", "Shred", "Claw"),
              chain("[mod:ctrl] Thrash", "Rake", CAT_BUILD),
              chain("Mangle (Cat)", CAT_BUILD),
              CAT_BUILD,
              chain("Rip", CAT_BUILD),
              CAT_BUILD, CAT_BUILD,
              chain("Mangle (Cat)", CAT_BUILD),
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
