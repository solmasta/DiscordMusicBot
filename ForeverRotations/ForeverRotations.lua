-- Forever Rotations: builds ONE normal game macro from a preset and
-- puts it on your cursor. No hidden buttons, no secure code - the macro
-- is plain /castsequence + /cast lines, so nothing here can get out of sync.

local _, WF = ...
local MACRO_NAME = "WFRotation"
local MAX = 255 -- the game cuts macros at 255 characters

local function say(msg) print("|cff33ccffForever Rotations|r: " .. msg) end

-- Presets: each is a list of macro lines. castsequence advances only when the
-- cast succeeds, so it waits for Energy by itself.
-- MODIFIER KEYS: every rotation uses the same layout, so the keys always mean the same thing.
--   Shift = AoE / bleed   (cat: Rake            bear: Swipe)
--   Alt   = debuff / spend (cat: Rip             bear: Demoralizing Roar)
--   Ctrl  = bite / taunt   (cat: Ferocious Bite  bear: Growl)
-- A plain press (no key) runs the rotation. A press with a key does that one move instead
-- (the rotation lines are guarded with [nomod]).
--
-- PROFILES: Uptime = keep bleeds/debuffs rolling, Threat = highest threat (tank),
-- High Damage = most damage per press.
-- Only abilities listed in Forever's published Feral Druid guides are used. A macro cannot
-- read combo points, so cat loops count casts (a dodged Claw can leave you at 4 points; loops
-- restart when combat ends or you change target). Macros are capped at 255 characters.
-- Shifting Power, Faerie Fire and trinkets are left out: caster-form spells can shift you out
-- of Cat Form.
local PRESETS = {
    ------------------------------------------------------------------ CAT
    -- UPTIME: a short 4-cast loop (Rake, 2 Claw, Rip at 3 combo points) so both bleeds come
    -- around often enough to stay up (stress-tested ~75-100% Rake, ~85-98% Rip uptime at
    -- 10-20 energy/s with assumed Rake 9s / Rip 12s, vs ~30-57% for the long loop).
    { name = "Druid - Feral Cat UPTIME (Rip at 3 combo, front+rear)", group = "cat", profile = "Uptime",
      title = "Feral Cat - Uptime", desc = "Rake, Claw, Claw, Rip at 3 combo. Keeps both bleeds up.",
      icon = "Rake", tooltip = false, track = { "Rake", "Rip" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast [mod:shift] Rake",
        "/cast [mod:alt] Rip",
        "/cast [mod:ctrl] Ferocious Bite",
        "/castsequence [nomod] reset=combat/target Rake, Claw, Claw, Rip",
    } },
    -- ALL-IN-ONE (no modifier keys): just press. Optimised by simulation over 10 / 15 / 20
    -- energy per second (assumed Rake 9s, Rip 12s, 8% miss): of six loops tried, this short one
    -- gave the highest Rake and Rip uptime at every energy level while spending combo points
    -- about as fast as the long loops (see PR notes). Works from the front or the back (Claw).
    { name = "Druid - Feral Cat ALL-IN-ONE (no mods)", group = "cat", profile = "All-in-One",
      title = "Feral Cat - All-in-One", desc = "No keys needed. Rake, Claw, Claw, Rip: best uptime.",
      icon = "Rake", tooltip = false, track = { "Rake", "Rip" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/castsequence reset=combat/target Rake, Claw, Claw, Rip",
    } },
    -- HIGH DAMAGE: spend at 5 combo points, ONE Rip per loop (no clipping) and Ferocious Bite
    -- as the second spender: Rake(1cp) + 4 Claw = 5 -> Rip, then 5 Claw = 5 -> Bite.
    -- 12 casts per loop; when Energy is the limit the bleeds are down part of the time.
    { name = "Druid - Feral Cat ONE BUTTON (Rip at 5 combo, front+rear)", group = "cat", profile = "High Damage",
      title = "Feral Cat - High Damage", desc = "Rake, 4 Claw, Rip, 5 Claw, Bite. Spends at 5 combo.",
      icon = "Rake", tooltip = false, track = { "Rake", "Rip" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast [mod:shift] Rake",
        "/cast [mod:alt] Rip",
        "/cast [mod:ctrl] Ferocious Bite",
        "/castsequence [nomod] reset=combat/target Rake, Claw, Claw, Claw, Claw, Rip, Claw, Claw, Claw, Claw, Claw, Ferocious Bite",
    } },
    -- FRONT + REAR (you choose when to spend): plain press = Shred from behind, Claw from the
    -- front (a failed Shred falls through to Claw); the modifier keys do the spending.
    { name = "Druid - Feral Cat FRONT+REAR (Shift=Rake Alt=Rip Ctrl=Bite)", group = "cat", profile = "Manual",
      title = "Feral Cat - Front + Rear", desc = "Shred or Claw. Shift Rake, Alt Rip, Ctrl Bite.",
      icon = "Shred", track = { "Rake", "Rip" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast [mod:shift] Rake",
        "/cast [mod:alt] Rip",
        "/cast [mod:ctrl] Ferocious Bite",
        "/cast [nomod] Shred",
        "/cast [nomod] Claw",
    } },
    ------------------------------------------------------------------ BEAR
    -- From the Forever Feral Druid Tank guide: Primal Bite whenever available; keep 5 Lacerate
    -- stacks and fill with Lacerate (Swipe only against bleed-immune targets); Maul only to
    -- dump spare Rage (over 35). Every plain press below casts Primal Bite first. WARNING: a
    -- macro cannot read Rage, so the rotations that include Maul spend Rage on it every press,
    -- which can leave too little for Primal Bite when Rage is low (off-tanking, light hitters).
    -- Use the All-in-One (no Maul) rotation then. The guide's Maul thresholds are over 35 Rage on a
    -- single target and over 50 in AoE; Challenging Roar (for mobs chasing other players) is not
    -- in any macro.
    -- ALL-IN-ONE (no modifier keys): just press. Primal Bite whenever it is ready (the guide's
    -- top priority), then Lacerate, Lacerate, Swipe on repeat: two Lacerates in three keeps the
    -- bleed stacked on one target and Swipe hits everything else nearby. Maul is NOT in this
    -- one: the guide says to Maul only with spare Rage (over 35) so it never starves Primal
    -- Bite, and a macro cannot read Rage, so the no-keys version leaves it out.
    -- (Bear numbers are not simulated: no rage or Lacerate data for Forever.)
    { name = "Druid - Bear Tank ALL-IN-ONE (no mods)", group = "bear", profile = "All-in-One",
      title = "Bear Tank - All-in-One", desc = "No keys. Primal Bite, Lacerate, Lacerate, Swipe.",
      icon = "Lacerate", tooltip = false, track = { "Lacerate", "Demoralizing Roar" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast Primal Bite",
        "/castsequence reset=combat/target Lacerate, Lacerate, Swipe",
    } },
    -- UPTIME: Maul + Lacerate on every press keeps the Lacerate bleed refreshed and fully
    -- stacked. Plain press = Maul (next-swing rage dump, off the global cooldown) then Lacerate.
    { name = "Druid - Bear Tank (Shift=Swipe Ctrl=Growl Alt=Dem. Roar)", group = "bear", profile = "Uptime",
      title = "Bear Tank - Uptime", desc = "Guide single target: Primal Bite, Maul, Lacerate.",
      icon = "Maul", track = { "Lacerate", "Demoralizing Roar" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast [mod:ctrl] Growl",
        "/cast [mod:alt] Demoralizing Roar",
        "/cast [mod:shift] Swipe",
        "/cast [nomod] Primal Bite",
        "/cast [nomod] Maul",
        "/cast [nomod] Lacerate",
    } },
    -- THREAT: Maul every swing, then Lacerate x5 to stack the bleed and Swipe x2 for AoE
    -- threat, repeating. (Enrage is left out on purpose: it is off the global cooldown, so a
    -- trailing "/cast Enrage" fires whenever ready, not only when you are out of rage.)
    { name = "Druid - Bear Tank MAX THREAT", group = "bear", profile = "Threat",
      title = "Bear Tank - Threat", desc = "Primal Bite, Maul, Lacerate x4 + Swipe.",
      icon = "Lacerate", tooltip = false, track = { "Lacerate", "Demoralizing Roar" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast [mod:ctrl] Growl",
        "/cast [mod:alt] Demoralizing Roar",
        "/cast [mod:shift] Swipe",
        "/cast [nomod] Primal Bite",
        "/cast [nomod] Maul",
        "/castsequence [nomod] reset=combat/target Lacerate, Lacerate, Lacerate, Lacerate, Swipe",
    } },
    -- AoE (guide AoE priority): Primal Bite whenever available, Swipe for AoE damage and threat,
    -- Lacerate kept on your target, Maul to dump spare Rage (the guide says over 50 in AoE; a
    -- macro cannot read Rage, so see the Rage warning above). Loop: Lacerate, then 3 Swipes.
    { name = "Druid - Bear Tank AOE", group = "bear", profile = "AoE",
      title = "Bear Tank - AoE", desc = "Primal Bite, Maul, then Lacerate + 3 Swipes.",
      icon = "Swipe", tooltip = false, track = { "Lacerate", "Demoralizing Roar" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast [mod:ctrl] Growl",
        "/cast [mod:alt] Demoralizing Roar",
        "/cast [mod:shift] Swipe",
        "/cast [nomod] Primal Bite",
        "/cast [nomod] Maul",
        "/castsequence [nomod] reset=combat/target Lacerate, Swipe, Swipe, Swipe",
    } },
    -- HIGH DAMAGE: Maul and Swipe on every press (Swipe is the bear's main damage and hits
    -- everything nearby); Lacerate only when Swipe cannot be cast.
    { name = "Druid - Bear Tank HIGH DAMAGE", group = "bear", profile = "High Damage",
      title = "Bear Tank - High Damage", desc = "Primal Bite, Maul, Swipe; Lacerate when out of Swipe.",
      icon = "Swipe", track = { "Lacerate", "Demoralizing Roar" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast [mod:ctrl] Growl",
        "/cast [mod:alt] Demoralizing Roar",
        "/cast [nomod] Primal Bite",
        "/cast [nomod] Maul",
        "/cast [mod:shift][nomod] Swipe",
        "/cast [nomod] Lacerate",
    } },
    -- ONE BUTTON (single target + AoE, balanced): a macro cannot count enemies, so the plain
    -- press alternates Lacerate (single-target threat, stacks) and Swipe (hits every enemy).
    { name = "Druid - Bear Tank ONE BUTTON (single + AoE)", group = "bear", profile = "Balanced",
      title = "Bear Tank - One Button", desc = "Primal Bite, Maul, then Lacerate / Swipe.",
      icon = "Maul", track = { "Lacerate", "Demoralizing Roar" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast [mod:ctrl] Growl",
        "/cast [mod:alt] Demoralizing Roar",
        "/cast [mod:shift] Swipe",
        "/cast [nomod] Primal Bite",
        "/cast [nomod] Maul",
        "/castsequence [nomod] reset=combat/target Lacerate, Swipe",
    } },
    ------------------------------------------------------------------ BALANCE
    -- From the Forever Balance Druid guide: pull with Wrath, apply Insect Swarm and Moonfire,
    -- then cycle one Wrath into two Starfire (each Wrath that LANDS banks two Eclipse charges
    -- and both Starfires spend them). Moonfire (15s) and Insect Swarm (14s) fit about two
    -- Wrath/Starfire cycles, so the loop below refreshes both DoTs every 8 casts. A macro
    -- cannot see a missed Wrath (no Eclipse charges), so a miss shifts the cycle; the loop
    -- restarts when combat ends or you change target. No Faerie Fire (the guide has one druid
    -- hold it) and no Moonkin Form cast (shift yourself). Modifier keys on Balance:
    --   Shift = Insect Swarm   Alt = Moonfire   Ctrl = Starfire
    { name = "Druid - Balance ALL-IN-ONE (no mods)", group = "balance", profile = "All-in-One",
      title = "Balance - All-in-One", desc = "No keys. Wrath, both DoTs, Starfire x2, repeat.",
      icon = "Wrath", tooltip = false, track = { "Insect Swarm", "Moonfire" }, lines = {
        "/targetenemy [noharm][dead]",
        "/castsequence reset=combat/target Wrath, Insect Swarm, Moonfire, Starfire, Starfire, Wrath, Starfire, Starfire",
    } },
    { name = "Druid - Balance UPTIME", group = "balance", profile = "Uptime",
      title = "Balance - Uptime", desc = "Same loop. Shift Swarm, Alt Moonfire, Ctrl Starfire.",
      icon = "Wrath", tooltip = false, track = { "Insect Swarm", "Moonfire" }, lines = {
        "/targetenemy [noharm][dead]",
        "/cast [mod:shift] Insect Swarm",
        "/cast [mod:alt] Moonfire",
        "/cast [mod:ctrl] Starfire",
        "/castsequence [nomod] reset=combat/target Wrath, Insect Swarm, Moonfire, Starfire, Starfire, Wrath, Starfire, Starfire",
    } },
    -- AOE (guide AoE tab): with five or more enemies, or on trash that dies before DoTs finish,
    -- channel Hurricane. Plain press = Hurricane at your MOUSE POINTER ([@cursor]; keep the cursor
    -- over the pack), and it will not re-cast while Hurricane is already channelling, so extra
    -- presses cannot cancel it. For up to four enemies the guide spreads Insect Swarm then
    -- Moonfire on each target and attacks one main target: use the keys for that (Tab to a target,
    -- Shift = Insect Swarm, Alt = Moonfire) and the Balance Uptime rotation on the main target.
    -- A macro cannot count enemies or track which target has your DoTs.
    { name = "Druid - Balance AOE", group = "balance", profile = "AoE",
      title = "Balance - AoE", desc = "Hurricane at your cursor. 5+ enemies or trash.",
      icon = "Hurricane", tooltip = false, track = { "Insect Swarm", "Moonfire" }, lines = {
        "/targetenemy [noharm][dead]",
        "/cast [mod:shift] Insect Swarm",
        "/cast [mod:alt] Moonfire",
        "/cast [mod:ctrl] Starfire",
        "/cast [nomod,nochanneling:Hurricane,@cursor] Hurricane",
    } },
    -- MANA SAVER: the guide says Moonfire is your most expensive spell and that chain-casting
    -- Wrath is the answer to running low on mana. Insect Swarm, then Wrath only (about 14s of
    -- Wrath per Swarm); Moonfire is left to the Alt key. Use it while waiting on a rune, potion
    -- or Innervate.
    { name = "Druid - Balance MANA SAVER", group = "balance", profile = "Mana Saver",
      title = "Balance - Mana Saver", desc = "Insect Swarm, then Wrath. For when mana runs low.",
      icon = "Wrath", tooltip = false, track = { "Insect Swarm", "Moonfire" }, lines = {
        "/targetenemy [noharm][dead]",
        "/cast [mod:shift] Insect Swarm",
        "/cast [mod:alt] Moonfire",
        "/cast [mod:ctrl] Starfire",
        "/castsequence [nomod] reset=combat/target Insect Swarm, Wrath, Wrath, Wrath, Wrath, Wrath, Wrath, Wrath",
    } },
    ------------------------------------------------------------------ ROGUE (Combat)
    -- From the Forever Combat Rogue guide: keep Slice and Dice up at all times, build with Sinister
    -- Strike (standard deep Combat; Backstab needs you behind the target), dump spare combo points
    -- into Eviscerate, use Shank on cooldown for the free Energy. A macro cannot read combo points
    -- or buff timers, so the loops count casts. Simulated (assumed SnD 9s +3s per extra point,
    -- 10 / 15 / 20 energy per second) Slice and Dice uptime:
    --   SS,SS,SS,SnD            87 / 96 / 97%   (Uptime preset; spend with the Ctrl key)
    --   SS,SS,SnD,SS,SS,Evisc   48 / 73 / 94%   (All-in-One and High Damage)
    --   SS,SnD,SS,SS,SS,SS,Evi  33 / 44 / 54%   (my first loop: dropped)
    -- Modifier keys on Rogue:  Shift = Blade Flurry   Alt = Slice and Dice   Ctrl = Eviscerate
    -- Not in any macro (press yourself): Kick, Kidney Shot, Gouge, Vanish, Garrote, Cold Blood
    -- (guide: on your first 5-point Eviscerate), potions and Thistle Tea. Macros are capped at 255
    -- characters, so the longer rotations leave out the targeting / Shank lines.
    { name = "Rogue - Combat ALL-IN-ONE (no mods)", group = "rogue", profile = "All-in-One",
      title = "Combat - All-in-One", desc = "No keys. Shank on cooldown; builds, SnD, Eviscerate.",
      icon = "Sinister Strike", track = { "buff:Slice and Dice" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast Shank",
        "/castsequence reset=combat/target Sinister Strike, Sinister Strike, Slice and Dice, Sinister Strike, Sinister Strike, Eviscerate",
    } },
    { name = "Rogue - Combat UPTIME", group = "rogue", profile = "Uptime",
      title = "Combat - Uptime", desc = "Max Slice and Dice uptime. Shift BF, Alt SnD, Ctrl Evisc.",
      icon = "Slice and Dice", track = { "buff:Slice and Dice" }, lines = {
        "/targetenemy [noharm][dead]",
        "/cast [mod:shift] Blade Flurry; [mod:alt] Slice and Dice; [mod:ctrl] Eviscerate",
        "/cast [nomod] Shank",
        "/castsequence [nomod] reset=combat/target Sinister Strike, Sinister Strike, Sinister Strike, Slice and Dice",
    } },
    -- HIGH DAMAGE: the All-in-One loop (it spends combo points on Eviscerate) and Adrenaline Rush as
    -- soon as it is ready in combat (off the global cooldown). No targeting or Shank line (length).
    { name = "Rogue - Combat HIGH DAMAGE", group = "rogue", profile = "High Damage",
      title = "Combat - High Damage", desc = "Builds, SnD, Eviscerate + Adrenaline Rush on cooldown.",
      icon = "Adrenaline Rush", track = { "buff:Slice and Dice" }, lines = {
        "/cast [mod:shift] Blade Flurry; [mod:alt] Slice and Dice; [mod:ctrl] Eviscerate",
        "/cast [combat] Adrenaline Rush",
        "/castsequence [nomod] reset=combat/target Sinister Strike, Sinister Strike, Slice and Dice, Sinister Strike, Sinister Strike, Eviscerate",
    } },
    ------------------------------------------------------------------ ROGUE (Assassination)
    -- From the Forever Assassination Rogue guide: build with Mutilate, keep Slice and Dice up
    -- at all times, Eviscerate at 4+ combo points, Shank on cooldown (free Energy, more poison),
    -- Cold Blood on a full 5-point Eviscerate. A macro cannot read combo points or buff timers,
    -- so the loops count casts. Simulated (assumed: Mutilate +2 points, SnD 9s +3s per extra
    -- point, 10 / 15 / 20 energy per second) Slice and Dice uptime and Eviscerate points per second:
    --   Mut,Mut,SnD                    95 / 97 / 97%   0.00 pt/s  (Uptime preset; spend with Ctrl)
    --   Mut,Mut,SnD,Mut,Mut,Evisc      58 / 85 / 95%   0.13 / 0.19 / 0.25  (All-in-One)
    --   Mut,SnD,Mut,Mut,Evi,Mut,Mut,Evi  30 / 45 / 53% but 0.18 / 0.26 / 0.33: more Eviscerate
    -- costs Slice and Dice uptime, which the guide ranks first, so there is no separate
    -- High Damage rotation. Modifier keys on Assassination:
    --   Shift = Cold Blood   Alt = Slice and Dice   Ctrl = Eviscerate
    --   (Shift + Ctrl together = Cold Blood then Eviscerate, the guide's Cold Blood use)
    -- Not in any macro: Vanish + Garrote opener, Kick, Kidney Shot, Gouge, potions, Thistle Tea.
    { name = "Rogue - Assassination ALL-IN-ONE (no mods)", group = "assassination", profile = "All-in-One",
      title = "Assassination - All-in-One", desc = "No keys. Shank on cooldown; Mutilate, SnD, Eviscerate.",
      icon = "Mutilate", track = { "buff:Slice and Dice" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast Shank",
        "/castsequence reset=combat/target Mutilate, Mutilate, Slice and Dice, Mutilate, Mutilate, Eviscerate",
    } },
    { name = "Rogue - Assassination UPTIME", group = "assassination", profile = "Uptime",
      title = "Assassination - Uptime", desc = "Max Slice and Dice. Shift Cold Blood, Alt SnD, Ctrl Evisc.",
      icon = "Slice and Dice", track = { "buff:Slice and Dice" }, lines = {
        "/targetenemy [noharm][dead]",
        "/cast [mod:shift] Cold Blood",
        "/cast [mod:alt] Slice and Dice; [mod:ctrl] Eviscerate",
        "/cast [nomod] Shank",
        "/castsequence [nomod] reset=combat/target Mutilate, Mutilate, Slice and Dice",
    } },
}

local function build(p)
    -- No #showtooltip line: for a spell this character has not learned it shows the "?" icon
    -- on the action bar. The macro's own icon (set in applyPreset) is used instead.
    local body = {}
    for _, l in ipairs(p.lines) do body[#body + 1] = l end
    local text = table.concat(body, "\n")
    return text
end

local function iconFor(name)
    if C_Spell and C_Spell.GetSpellInfo then
        local i = C_Spell.GetSpellInfo(name)
        if i and i.iconID then return i.iconID end
    end
    if GetSpellInfo then
        local _, _, ic = GetSpellInfo(name)
        if ic then return ic end
    end
    return 134400
end

-- iconFor() only finds spells this character has learned. For everything shown to the player
-- (rotation cards, macro icon, minimap, timers) fall back to a fixed icon for the spell, then
-- to a form icon, so nothing shows the "?" icon just because a spell is not learned yet.
local SPELL_ICONS = {
    ["Rake"] = "Ability_Druid_Disembowel", ["Rip"] = "Ability_GhoulFrenzy",
    ["Shred"] = "Spell_Shadow_VampiricAura", ["Claw"] = "Ability_Druid_Rake",
    ["Ferocious Bite"] = "Ability_Druid_FerociousBite", ["Maul"] = "Ability_Druid_Maul",
    ["Swipe"] = "INV_Misc_MonsterClaw_03", ["Lacerate"] = "Ability_Druid_Lacerate",
    ["Growl"] = "Ability_Physical_Taunt", ["Demoralizing Roar"] = "Ability_Druid_DemoralizingRoar",
    ["Wrath"] = "Spell_Nature_AbolishMagic", ["Starfire"] = "Spell_Arcane_StarFire",
    ["Moonfire"] = "Spell_Nature_StarFall", ["Insect Swarm"] = "Spell_Nature_InsectSwarm",
    ["Hurricane"] = "Spell_Nature_Cyclone", ["Faerie Fire"] = "Spell_Nature_FaerieFire",
    ["Sinister Strike"] = "Spell_Shadow_RitualOfSacrifice", ["Slice and Dice"] = "Ability_Rogue_SliceDice",
    ["Eviscerate"] = "Ability_Rogue_Eviscerate", ["Blade Flurry"] = "Ability_Warrior_PunishingBlow",
    ["Adrenaline Rush"] = "Spell_Shadow_ShadowWordDominate",
    ["Mutilate"] = "Ability_Rogue_ShadowStrikes", ["Cold Blood"] = "Spell_Ice_Lament",
}
local GROUP_ICONS = {
    cat = "Ability_Druid_CatForm", bear = "Ability_Racial_BearForm", balance = "Spell_Nature_ForceOfNature",
    rogue = "Ability_BackStab", assassination = "Ability_Rogue_ShadowStrikes",
}
local function iconOrFallback(name, group)
    local id = iconFor(name or "")
    if id ~= 134400 then return id end
    local path = SPELL_ICONS[name or ""] or GROUP_ICONS[group or ""]
    if path then return "Interface\\Icons\\" .. path end
    return 134400
end

-- Create or update the macro, then put it on the cursor.
local function applyPreset(p, pickup, quiet)
    if InCombatLockdown() then say("can't edit macros in combat.") return false end
    local text = build(p)
    if #text > MAX then
        say(("|cffff5555too long:|r %d characters (limit %d). Macro not changed."):format(#text, MAX))
        return false
    end
    local icon = iconOrFallback(p.icon or "", p.group)
    local idx = GetMacroIndexByName(MACRO_NAME)
    if idx == 0 then
        local ok = pcall(CreateMacro, MACRO_NAME, icon, text, true)
        if not ok then ok = pcall(CreateMacro, MACRO_NAME, icon, text, false) end
        if not ok then say("couldn't create the macro (macro slots full?).") return false end
    else
        EditMacro(idx, MACRO_NAME, icon, text) -- name passed explicitly so no client renames it
    end
    ForeverRotationsDB.last = p.name
    ForeverRotationsDB.lastText = text -- what we wrote, to tell later if you edited the macro yourself
    if not quiet then
        say(("macro '%s' set to: %s (%d chars)"):format(MACRO_NAME, p.name, #text))
    end
    if pickup then
        PickupMacro(GetMacroIndexByName(MACRO_NAME))
        say("it's on your cursor: click an action bar slot.")
    end
    if WF.setTracked then WF.setTracked(p.track) end
    if WF.refreshUI then WF.refreshUI() end
    return true
end

local function pickupMacro()
    local idx = GetMacroIndexByName(MACRO_NAME)
    if idx == 0 then say("no macro yet: open /forever and click a rotation.") return false end
    if InCombatLockdown() then say("can't pick up macros in combat.") return false end
    PickupMacro(idx)
    say("macro on your cursor: click a slot on an action bar that does not change with forms.")
    return true
end

-- Shared with UI.lua
WF.presets, WF.build, WF.applyPreset = PRESETS, build, applyPreset
WF.pickup, WF.iconFor, WF.say = pickupMacro, iconFor, say
WF.iconOrFallback = iconOrFallback
WF.macroName = MACRO_NAME


-- "Fast response": a held key never repeats a macro in WoW (one key press = one macro run),
-- so the way to get quick cycles is to make each press register as early as possible:
-- cast on key DOWN, and a 400 ms spell queue so a press made just before the global
-- cooldown ends is queued instead of dropped. Both are normal game options.
local function setFast(on)
    if InCombatLockdown() then say("can't change game options in combat.") return false end
    local db = ForeverRotationsDB
    if on then
        if not db.fastPrev then
            db.fastPrev = { kd = GetCVar("ActionButtonUseKeyDown"), sq = GetCVar("SpellQueueWindow") }
        end
        pcall(SetCVar, "ActionButtonUseKeyDown", 1)
        pcall(SetCVar, "SpellQueueWindow", 400)
    else
        local prev = db.fastPrev
        if prev then -- only restore values we actually saved; never guess defaults
            if prev.kd then pcall(SetCVar, "ActionButtonUseKeyDown", prev.kd) end
            if prev.sq then pcall(SetCVar, "SpellQueueWindow", prev.sq) end
        end
        db.fastPrev = nil
    end
    db.fast = on and true or false
    say("fast response " .. (on and "ON (cast on key down, 400 ms spell queue)" or "OFF (previous settings restored)") .. ".")
    if WF.refreshUI then WF.refreshUI() end
    return true
end
WF.setFast = setFast
WF.fastOn = function() return ForeverRotationsDB and ForeverRotationsDB.fast end

local function find(q)
    local n = tonumber(q)
    if n and PRESETS[n] then return PRESETS[n] end
    q = q:lower()
    for _, p in ipairs(PRESETS) do
        if p.name:lower():find(q, 1, true) then return p end
    end
end

local function help()
    say("commands (/forever or /wf):")
    print("  (nothing)            - open the window")
    print("  list                 - show presets")
    print("  <number or name>     - set the macro to that preset and pick it up")
    print("  macro                - pick the macro up again")
    print("  show                 - print the macro text")
    print("  try <spell>          - make the macro a single /cast <spell> (for testing)")
    print("  minimap              - show/hide the minimap button")
    print("  fast [off]           - quicker cycles: cast on key down + 400 ms spell queue")
    print("  bleeds [on|off]      - show/hide the Rake/Rip/Faerie Fire/Lacerate timers")
end

local _, PLAYER_CLASS = UnitClass("player")
WF.playerClass = PLAYER_CLASS
WF.supported = (PLAYER_CLASS == "DRUID" or PLAYER_CLASS == "ROGUE")

SLASH_FOREVERROTATIONS1, SLASH_FOREVERROTATIONS2 = "/forever", "/wf"
SlashCmdList.FOREVERROTATIONS = function(input)
    if not WF.supported then
        say("these rotations are for Druids and Rogues only, so there is nothing to set up on this character.")
        return
    end
    local cmd, rest = (input or ""):match("^(%S*)%s*(.-)$")
    local lc = cmd:lower()
    if lc == "" or lc == "ui" then
        if WF.toggleUI then WF.toggleUI() end
    elseif lc == "help" then
        help()
    elseif lc == "list" then
        for i, p in ipairs(PRESETS) do print(("  %d. %s"):format(i, p.name)) end
    elseif lc == "macro" then
        pickupMacro()
    elseif lc == "minimap" then
        ForeverRotationsDB.minimapHidden = not ForeverRotationsDB.minimapHidden
        if WF.updateMinimap then WF.updateMinimap() end
        say("minimap button " .. (ForeverRotationsDB.minimapHidden and "hidden" or "shown") .. ".")
    elseif lc == "fast" then
        setFast(rest ~= "off")
    elseif lc == "bleeds" then
        if WF.toggleBleeds then WF.toggleBleeds(rest == "on" and true or (rest == "off" and false or nil)) end
        say("bleed timers " .. ((WF.bleedsShown and WF.bleedsShown()) and "shown (drag to move)" or "hidden") .. ".")
    elseif lc == "show" then
        local idx = GetMacroIndexByName(MACRO_NAME)
        if idx == 0 then say("no macro yet.") else
            local _, _, body = GetMacroInfo(idx)
            print(body)
        end
    elseif lc == "try" then
        if rest == "" then say("usage: /forever try <spell name>") return end
        applyPreset({ name = "Test: " .. rest, icon = rest, lines = { "/cast " .. rest } }, true)
    else
        local p = find(input)
        if p then applyPreset(p, true) else say("no preset matches '" .. input .. "'; try /forever list") end
    end
end

local f = CreateFrame("Frame")
f:RegisterEvent("ADDON_LOADED")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:SetScript("OnEvent", function(_, event, name)
    if event == "ADDON_LOADED" and name == "ForeverRotations" then
        ForeverRotationsDB = ForeverRotationsDB or {}
        if not WF.supported then return end -- Druid / Rogue only: no minimap button, timers or chat line
        if WF.initUI then WF.initUI() end
        if WF.initBleeds then WF.initBleeds() end
        say("loaded. Click the minimap button or type /forever.")
    elseif not WF.supported then
        return
    elseif event == "PLAYER_ENTERING_WORLD" and ForeverRotationsDB and ForeverRotationsDB.fast
        and not InCombatLockdown() then
        -- keep the fast-response game options in place (the game can reset them)
        if GetCVar("SpellQueueWindow") ~= "400" then pcall(SetCVar, "SpellQueueWindow", 400) end
        if GetCVar("ActionButtonUseKeyDown") ~= "1" then pcall(SetCVar, "ActionButtonUseKeyDown", 1) end
    end
    if WF.supported and event == "PLAYER_ENTERING_WORLD" and ForeverRotationsDB and ForeverRotationsDB.last
        and not InCombatLockdown() then
        -- Keep the macro in step with the installed addon version, silently, but only
        -- if you have not edited it yourself (its text still matches what we wrote).
        local idx = GetMacroIndexByName(MACRO_NAME)
        if idx ~= 0 then
            local _, _, body = GetMacroInfo(idx)
            if body == ForeverRotationsDB.lastText then
                for _, p in ipairs(PRESETS) do
                    if p.name == ForeverRotationsDB.last and build(p) ~= body then applyPreset(p, false, true) end
                end
            end
        end
    end
end)
