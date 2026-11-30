-- WoW Forever (simple version): builds ONE normal game macro from a preset and
-- puts it on your cursor / a key. No hidden buttons, no secure code - the macro
-- is plain /castsequence + /cast lines, so nothing here can get out of sync.

local MACRO_NAME = "WFRotation"
local MAX = 255 -- the game cuts macros at 255 characters

local function say(msg) print("|cff33ccffWoW Forever|r: " .. msg) end

-- {Form Name} -> that form's number for THIS character (Cat Form is 2 or 3...)
local function formIndex(name)
    local n = GetNumShapeshiftForms and GetNumShapeshiftForms() or 0
    for i = 1, n do
        for _, v in ipairs({ GetShapeshiftFormInfo(i) }) do
            if v == name then return i end
            if type(v) == "number" then
                local sn = (C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(v)) or (GetSpellInfo and GetSpellInfo(v))
                if sn == name then return i end
            end
        end
    end
    if name == "Cat Form" and n > 0 then return n <= 2 and 2 or 3 end
    return 3
end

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
    -- Minimal = only the spell sequence (use this to test: if you still leave cat form
    -- with it, one of Rake/Shred/Claw/Rip is the cause; if not, an extra line is).
    { name = "Druid - Feral Cat MINIMAL (behind target)", icon = "Rake", lines = cat("Shred", false) },
    { name = "Druid - Feral Cat MINIMAL (in front)",      icon = "Rake", lines = cat("Claw", false) },
    { name = "Druid - Feral Cat FULL (behind target)", icon = "Rake", lines = cat("Shred", true) },
    { name = "Druid - Feral Cat FULL (in front)",      icon = "Rake", lines = cat("Claw", true) },
    { name = "Druid - Balance", icon = "Wrath", lines = {
        "/cast [noform:{Moonkin Form}] !Moonkin Form", "/cast Starsurge", "/cast Wrath" } },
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
        "/cast [noform] !Shadowform", "/cast Shadow Word: Death", "/cast Mind Blast", "/cast Mind Flay" } },
    { name = "Mage - Frost", icon = "Frostbolt", lines = { "/cast Ice Lance", "/cast Frostbolt" } },
    { name = "Mage - Fire", icon = "Fireball", lines = { "/cast Pyroblast", "/cast Fire Blast", "/cast Fireball" } },
    { name = "Warlock - Affliction", icon = "Shadow Bolt", lines = {
        "/cast [nopet] Summon Imp",
        "/castsequence reset=combat/target Agony, Corruption, Unstable Affliction, Shadow Bolt, Shadow Bolt" } },
    { name = "Warlock - Destruction", icon = "Incinerate", lines = {
        "/cast [nopet] Summon Imp", "/cast Conflagrate", "/cast Chaos Bolt", "/cast Incinerate" } },
    { name = "Shaman - Elemental", icon = "Lightning Bolt", lines = {
        "/cast Lava Burst", "/cast Earth Shock", "/cast Lightning Bolt" } },
    { name = "Death Knight - Frost", icon = "Obliterate", lines = {
        "/startattack", "/cast Frost Strike", "/cast Obliterate", "/cast Howling Blast" } },
    { name = "Monk - Windwalker", icon = "Tiger Palm", lines = {
        "/startattack", "/cast Rising Sun Kick", "/cast Fists of Fury", "/cast Blackout Kick", "/cast Tiger Palm" } },
}

local function build(p)
    local body = {}
    if p.icon then body[1] = "#showtooltip " .. p.icon end
    for _, l in ipairs(p.lines) do body[#body + 1] = l end
    local text = table.concat(body, "\n")
    text = text:gsub("{(.-)}", function(n) return tostring(formIndex(n)) end)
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
local function applyPreset(p, pickup)
    if InCombatLockdown() then say("can't edit macros in combat.") return end
    local text = build(p)
    if #text > MAX then
        say(("|cffff5555too long:|r %d characters (limit %d). Macro not changed."):format(#text, MAX))
        return
    end
    local icon = iconFor(p.icon or "")
    local idx = GetMacroIndexByName(MACRO_NAME)
    if idx == 0 then
        local ok = pcall(CreateMacro, MACRO_NAME, icon, text, true)
        if not ok then ok = pcall(CreateMacro, MACRO_NAME, icon, text, false) end
        if not ok then say("couldn't create the macro (macro slots full?).") return end
    else
        EditMacro(idx, nil, icon, text)
    end
    WoWForeverDB.last = p.name
    say(("macro '%s' set to: %s (%d chars)"):format(MACRO_NAME, p.name, #text))
    if pickup then
        PickupMacro(GetMacroIndexByName(MACRO_NAME))
        say("it's on your cursor: click an action bar slot, or use /forever bind <key>.")
    end
end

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
    print("  list                 - show presets")
    print("  <number or name>     - set the macro to that preset and pick it up")
    print("  macro                - pick the macro up again")
    print("  show                 - print the macro text")
    print("  try <spell>          - make the macro a single /cast <spell> (for testing)")
    print("  bind <key>           - bind a key to the macro (e.g. /forever bind F)")
end

SLASH_WOWFOREVER1, SLASH_WOWFOREVER2 = "/forever", "/wf"
SlashCmdList.WOWFOREVER = function(input)
    local cmd, rest = (input or ""):match("^(%S*)%s*(.-)$")
    local lc = cmd:lower()
    if lc == "" or lc == "help" then
        help()
    elseif lc == "list" then
        for i, p in ipairs(PRESETS) do print(("  %d. %s"):format(i, p.name)) end
    elseif lc == "macro" then
        local idx = GetMacroIndexByName(MACRO_NAME)
        if idx == 0 then say("no macro yet: choose a preset first (/forever list).") else PickupMacro(idx) end
    elseif lc == "show" then
        local idx = GetMacroIndexByName(MACRO_NAME)
        if idx == 0 then say("no macro yet.") else
            local _, _, body = GetMacroInfo(idx)
            print(body)
        end
    elseif lc == "try" then
        -- one-spell test macro: /forever try Rake
        if rest == "" then say("usage: /forever try <spell name>") return end
        applyPreset({ name = "Test: " .. rest, icon = rest, lines = { "/cast " .. rest } }, true)
    elseif lc == "bind" then
        if InCombatLockdown() then say("can't change bindings in combat.") return end
        if rest == "" then say("usage: /forever bind F") return end
        if GetMacroIndexByName(MACRO_NAME) == 0 then say("choose a preset first (/forever list).") return end
        if SetBinding(rest:upper(), "MACRO " .. MACRO_NAME) then
            SaveBindings(GetCurrentBindingSet())
            say(rest:upper() .. " now runs the rotation (works in every form; no action bar needed).")
        else
            say("couldn't bind '" .. rest .. "'.")
        end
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
        say("loaded. /forever list, then /forever <number>.")
    elseif event == "PLAYER_ENTERING_WORLD" and WoWForeverDB and WoWForeverDB.last
        and not InCombatLockdown() and GetMacroIndexByName(MACRO_NAME) ~= 0 then
        -- keep the macro text in step with the installed addon version
        for _, p in ipairs(PRESETS) do
            if p.name == WoWForeverDB.last then applyPreset(p, false) end
        end
    end
end)
