-- WoW Forever (simple version): builds ONE normal game macro from a preset and
-- puts it on your cursor / a key. No hidden buttons, no secure code - the macro
-- is plain /castsequence + /cast lines, so nothing here can get out of sync.

local _, WF = ...
local MACRO_NAME = "WFRotation"
local MAX = 255 -- the game cuts macros at 255 characters

local function say(msg) print("|cff33ccffWoW Forever|r: " .. msg) end

-- Presets: each is a list of macro lines. castsequence advances only when the
-- cast succeeds, so it waits for Energy by itself.
local CAT_COMMON = {
    "/targetenemy [noharm][dead]",
    "/use [combat] 13",
    "/use [combat] 14",
    "/cast [mod:alt,harm] Ferocious Bite",
}
local function cat(builder, full)
    local l = {}
    if full then for _, x in ipairs(CAT_COMMON) do l[#l + 1] = x end end
    l[#l + 1] = ("/castsequence reset=combat/target Rake, %s, %s, Rip, %s, %s, %s, Rip")
        :format(builder, builder, builder, builder, builder)
    return l
end

local PRESETS = {
    -- ONE BUTTON, no modifier keys, works from the front or the back (Claw works
    -- everywhere). Rake gives a combo point, so Rake + 4 Claws = 5, then Rip; after
    -- Rip, 5 Claws = 5, then Rip. A macro can't read combo points, so this counts
    -- successful casts: a dodged/missed Claw can leave you at 4 (it resets when
    -- combat ends or you change target). When the next step can't be cast yet (usually
    -- low Energy) the macro falls through to Shifting Power (+40 Energy), then Faerie
    -- Feral as a free filler, so no press is wasted waiting for Energy.
    { name = "Druid - Feral Cat ONE BUTTON (Rip at 5 combo, front+rear)", icon = "Rake", lines = {
        "/targetenemy [noharm][dead]",
        "/use [combat] 13",
        "/use [combat] 14",
        "/castsequence reset=combat/target Rake, Claw, Claw, Claw, Claw, Rip, Claw, Claw, Claw, Claw, Claw, Rip",
        "/cast [harm,combat] Shifting Power",
        "/cast [harm,combat] Faerie Fire",
    } },
    -- Works from the front AND the back: the game itself picks Shred (behind) or Claw
    -- (front) because a failed Shred falls through to Claw. A macro can't see combo
    -- points, so you choose when to spend them: hold a key while pressing.
    --   no key = builder (Shred/Claw)   Shift = Rake   Alt = Rip   Ctrl = Ferocious Bite
    { name = "Druid - Feral Cat FRONT+REAR (Shift=Rake Alt=Rip Ctrl=Bite)", icon = "Shred", lines = {
        "/targetenemy [noharm][dead]",
        "/use [combat] 13",
        "/use [combat] 14",
        "/cast [mod:alt,harm] Rip",
        "/cast [mod:ctrl,harm] Ferocious Bite",
        "/cast [mod:shift,harm] Rake",
        "/cast [harm] Shred",
        "/cast [harm] Claw",
    } },
    -- Minimal = only the spell sequence (use this to test: if you still leave cat form
    -- with it, one of Rake/Shred/Claw/Rip is the cause; if not, an extra line is).
    { name = "Druid - Feral Cat MINIMAL (behind target)", icon = "Rake", lines = cat("Shred", false) },
    { name = "Druid - Feral Cat MINIMAL (in front)",      icon = "Rake", lines = cat("Claw", false) },
    { name = "Druid - Feral Cat FULL (behind target)", icon = "Rake", lines = cat("Shred", true) },
    { name = "Druid - Feral Cat FULL (in front)",      icon = "Rake", lines = cat("Claw", true) },
    { name = "Druid - Balance", icon = "Wrath", lines = {
        "/cast Starsurge", "/cast Wrath" } },
    { name = "Warrior - Arms", icon = "Mortal Strike", lines = {
        "/startattack", "/cast Execute", "/cast Mortal Strike", "/cast Overpower", "/cast Slam" } },
    { name = "Warrior - Fury", icon = "Bloodthirst", lines = {
        "/startattack", "/cast Execute", "/cast Rampage", "/cast Bloodthirst", "/cast Raging Blow", "/cast Whirlwind" } },
    { name = "Paladin - Retribution", icon = "Judgment", lines = {
        "/startattack", "/cast Hammer of Wrath", "/cast Blade of Justice", "/cast Judgment", "/cast Crusader Strike" } },
    { name = "Hunter - Beast Mastery", icon = "Kill Command", lines = {
        "/cast [nopet] Call Pet 1", "/petattack", "/cast Kill Command", "/cast Barbed Shot", "/cast Cobra Shot" } },
    { name = "Rogue - Outlaw", icon = "Sinister Strike", lines = {
        "/startattack", "/cast Between the Eyes", "/cast Dispatch", "/cast Pistol Shot", "/cast Sinister Strike" } },
    { name = "Priest - Shadow", icon = "Mind Blast", lines = {
        "/cast Shadow Word: Death", "/cast Mind Blast", "/cast Mind Flay" } },
    { name = "Mage - Frost", icon = "Frostbolt", lines = { "/cast Ice Lance", "/cast Frostbolt" } },
    { name = "Mage - Fire", icon = "Fireball", lines = { "/cast Pyroblast", "/cast Fire Blast", "/cast Fireball" } },
    { name = "Warlock - Affliction", icon = "Shadow Bolt", lines = {
        "/cast [nopet] Summon Imp",
        "/castsequence reset=combat/target Agony, Corruption, Unstable Affliction, Shadow Bolt, Shadow Bolt" } },
    { name = "Warlock - Destruction", icon = "Incinerate", lines = {
        "/cast [nopet] Summon Imp", "/cast Conflagrate", "/cast Chaos Bolt", "/cast Incinerate" } },
    { name = "Shaman - Elemental", icon = "Lightning Bolt", lines = {
        "/cast Lava Burst", "/cast Earth Shock", "/cast Lightning Bolt" } },
}

local function build(p)
    local body = {}
    if p.icon then body[1] = "#showtooltip " .. p.icon end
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

-- Create or update the macro, then put it on the cursor.
local function applyPreset(p, pickup, quiet)
    if InCombatLockdown() then say("can't edit macros in combat.") return false end
    local text = build(p)
    if #text > MAX then
        say(("|cffff5555too long:|r %d characters (limit %d). Macro not changed."):format(#text, MAX))
        return false
    end
    local icon = iconFor(p.icon or "")
    local idx = GetMacroIndexByName(MACRO_NAME)
    if idx == 0 then
        local ok = pcall(CreateMacro, MACRO_NAME, icon, text, true)
        if not ok then ok = pcall(CreateMacro, MACRO_NAME, icon, text, false) end
        if not ok then say("couldn't create the macro (macro slots full?).") return false end
    else
        EditMacro(idx, nil, icon, text)
    end
    WoWForeverDB.last = p.name
    WoWForeverDB.lastText = text -- what we wrote, to tell later if you edited the macro yourself
    if not quiet then
        say(("macro '%s' set to: %s (%d chars)"):format(MACRO_NAME, p.name, #text))
    end
    if pickup then
        PickupMacro(GetMacroIndexByName(MACRO_NAME))
        say("it's on your cursor: click an action bar slot, or use /forever bind <key>.")
    end
    if WF.refreshUI then WF.refreshUI() end
    return true
end

local function pickupMacro()
    local idx = GetMacroIndexByName(MACRO_NAME)
    if idx == 0 then say("no macro yet: choose a preset and click Apply (or /forever list).") return false end
    if InCombatLockdown() then say("can't pick up macros in combat.") return false end
    PickupMacro(idx)
    say("macro on your cursor: click a slot on an action bar that does not change with forms.")
    return true
end

local function bindKey(key)
    if InCombatLockdown() then say("can't change bindings in combat.") return false end
    key = (key or ""):upper():gsub("%s+", "")
    if key == "" then say("type a key first, e.g. F") return false end
    if GetMacroIndexByName(MACRO_NAME) == 0 then say("choose a preset and click Apply first.") return false end
    if SetBinding(key, "MACRO " .. MACRO_NAME) then
        SaveBindings(GetCurrentBindingSet())
        say(key .. " now runs the rotation (works in every form; no action bar needed).")
        if WF.refreshUI then WF.refreshUI() end
        return true
    end
    say("couldn't bind '" .. key .. "'.")
    return false
end

-- Shared with UI.lua
WF.presets, WF.build, WF.applyPreset = PRESETS, build, applyPreset
WF.pickup, WF.bindKey, WF.iconFor, WF.say = pickupMacro, bindKey, iconFor, say
WF.macroName = MACRO_NAME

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
    print("  bind <key>           - bind a key to the macro (e.g. /forever bind F)")
    print("  minimap              - show/hide the minimap button")
end

SLASH_WOWFOREVER1, SLASH_WOWFOREVER2 = "/forever", "/wf"
SlashCmdList.WOWFOREVER = function(input)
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
        WoWForeverDB.minimapHidden = not WoWForeverDB.minimapHidden
        if WF.updateMinimap then WF.updateMinimap() end
        say("minimap button " .. (WoWForeverDB.minimapHidden and "hidden" or "shown") .. ".")
    elseif lc == "show" then
        local idx = GetMacroIndexByName(MACRO_NAME)
        if idx == 0 then say("no macro yet.") else
            local _, _, body = GetMacroInfo(idx)
            print(body)
        end
    elseif lc == "try" then
        if rest == "" then say("usage: /forever try <spell name>") return end
        applyPreset({ name = "Test: " .. rest, icon = rest, lines = { "/cast " .. rest } }, true)
    elseif lc == "bind" then
        bindKey(rest)
    else
        local p = find(input)
        if p then applyPreset(p, true) else say("no preset matches '" .. input .. "'; try /forever list") end
    end
end

local f = CreateFrame("Frame")
f:RegisterEvent("ADDON_LOADED")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:SetScript("OnEvent", function(_, event, name)
    if event == "ADDON_LOADED" and name == "WoWForever" then
        WoWForeverDB = WoWForeverDB or {}
        if WF.initUI then WF.initUI() end
        say("loaded. Click the minimap button or type /forever.")
    elseif event == "PLAYER_ENTERING_WORLD" and WoWForeverDB and WoWForeverDB.last
        and not InCombatLockdown() then
        -- Keep the macro in step with the installed addon version, silently, but only
        -- if you have not edited it yourself (its text still matches what we wrote).
        local idx = GetMacroIndexByName(MACRO_NAME)
        if idx ~= 0 then
            local _, _, body = GetMacroInfo(idx)
            if body == WoWForeverDB.lastText then
                for _, p in ipairs(PRESETS) do
                    if p.name == WoWForeverDB.last and build(p) ~= body then applyPreset(p, false, true) end
                end
            end
        end
    end
end)
