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
        -- WoW: Forever Feral (guide, patch 1.60.1). Macros can't read bleed timers
        -- or Clearcasting, so uptime is approximated by the loop: Rake, 4 filler,
        -- Rip, 4 filler, Shifting Power. Shred falls back to Claw from the front.
        { name = "Feral (Forever)", fn = "sequential", reset = "combat/target",
          pre = "/cast [noform:3] Cat Form", keypress = "/targetenemy [noharm][dead] ;; /startattack", post = "",
          steps = {
              "Rake",
              chain("Shred", "Claw"), chain("Shred", "Claw"), chain("Shred", "Claw"), chain("Shred", "Claw"),
              "Rip",
              chain("Shred", "Claw"), chain("Shred", "Claw"), chain("Shred", "Claw"), chain("Shred", "Claw"),
              "Shifting Power",
          } },
        -- Auto-targets the closest enemy. Each Shred/Claw adds 1 combo point, so
        -- 3 fillers then Ferocious Bite = finisher at 3 combo points (macros can't
        -- read combo points, so this counts presses; use "Restart sequence" if a
        -- cast fails and the count drifts).
        { name = "Feral filler + finisher (Forever)", fn = "sequential", reset = "combat/target",
          pre = "/cast [noform:3] Cat Form", keypress = "/targetenemy [noharm][dead] ;; /startattack", post = "",
          steps = {
              chain("Shred", "Claw"), chain("Shred", "Claw"), chain("Shred", "Claw"),
              chain("Ferocious Bite", "Shred", "Claw"),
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
