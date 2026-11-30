-- Forever Rotations: builds ONE normal game macro from a preset and
-- puts it on your cursor / a key. No hidden buttons, no secure code - the macro
-- is plain /castsequence + /cast lines, so nothing here can get out of sync.

local _, WF = ...
local MACRO_NAME = "WFRotation"
local MAX = 255 -- the game cuts macros at 255 characters

local function say(msg) print("|cff33ccffForever Rotations|r: " .. msg) end

-- Presets: each is a list of macro lines. castsequence advances only when the
-- cast succeeds, so it waits for Energy by itself.
local PRESETS = {
    -- UPTIME version: a short 4-cast loop (Rake, 2 Claw, Rip at 3 combo points) so both
    -- bleeds come around often enough to stay up. Stress-tested at 10 / 15 / 20 energy per
    -- second with assumed Rake 9s / Rip 12s: ~75-100% Rake and ~85-98% Rip uptime, versus
    -- ~30-57% for the 12-cast one-button loop. Trade-off: Rip is cast at 3 combo points.
    { name = "Druid - Feral Cat UPTIME (Rip at 3 combo, front+rear)", icon = "Rake", tooltip = false, track = { "Rake", "Rip", "Faerie Fire" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/use [combat] 13",
        "/use [combat] 14",
        "/castsequence reset=combat/target Rake, Claw, Claw, Rip",
        "/cast [harm,combat] Shifting Power",
        "/cast [harm,combat] Faerie Fire",
    } },
    -- ONE BUTTON, no modifier keys, front or back (Claw works everywhere), built for
    -- constant uptime: auto-attack always on, trinkets on cooldown, and ONE Rip per
    -- loop (no clipping) with Ferocious Bite as the second 5-point spender:
    --   Rake(1cp) + 4 Claw = 5 -> Rip, then 5 Claw = 5 -> Ferocious Bite, repeat.
    -- A loop is 12 casts. When Energy is the limit that takes far longer than a bleed
    -- lasts, so Rake/Rip are down for part of it; use UPTIME if uptime matters more.
    -- A macro can't read combo points or debuff timers, so this counts casts: a
    -- dodged Claw can leave you at 4 (resets on combat end / target change).
    -- When the next step can't be cast yet (usually low Energy) it falls through to
    -- Shifting Power (+40 Energy), then Faerie Fire as a free filler: no idle GCDs.
    -- (No #showtooltip line, to stay under the 255-character limit.)
    { name = "Druid - Feral Cat ONE BUTTON (Rip at 5 combo, front+rear)", icon = "Rake", tooltip = false, track = { "Rake", "Rip", "Faerie Fire" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/use [combat] 13",
        "/use [combat] 14",
        "/castsequence reset=combat/target Rake, Claw, Claw, Claw, Claw, Rip, Claw, Claw, Claw, Claw, Claw, Ferocious Bite",
        "/cast [harm,combat] Shifting Power",
        "/cast [harm,combat] Faerie Fire",
    } },
    -- Works from the front AND the back: the game itself picks Shred (behind) or Claw
    -- (front) because a failed Shred falls through to Claw. A macro can't see combo
    -- points, so you choose when to spend them: hold a key while pressing.
    --   no key = builder (Shred/Claw)   Shift = Rake   Alt = Rip   Ctrl = Ferocious Bite
    { name = "Druid - Feral Cat FRONT+REAR (Shift=Rake Alt=Rip Ctrl=Bite)", icon = "Shred", track = { "Rake", "Rip", "Faerie Fire" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/use [combat] 13",
        "/use [combat] 14",
        "/cast [mod:alt,harm] Rip",
        "/cast [mod:ctrl,harm] Ferocious Bite",
        "/cast [mod:shift,harm] Rake",
        "/cast [harm] Shred",
        "/cast [harm] Claw",
    } },
    -- Bear tank, using only the Bear Form abilities in the Forever guide: Growl,
    -- Demoralizing Roar, Lacerate, Maul, Swipe. Shift into Bear/Dire Bear yourself.
    -- Plain press = Maul (rage dump on your next swing, off the global cooldown) then
    -- Lacerate (stacking bleed, good single-target threat). Hold a key to change it:
    --   Shift = Swipe (AoE threat)   Ctrl = Growl (taunt)   Alt = Demoralizing Roar
    { name = "Druid - Bear Tank (Shift=Swipe Ctrl=Growl Alt=Dem. Roar)", icon = "Maul", track = { "Lacerate", "Demoralizing Roar" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast [mod:alt] Demoralizing Roar",
        "/cast [mod:ctrl,harm] Growl",
        "/cast [mod:shift,harm] Swipe",
        "/cast [harm] Maul",
        "/cast [harm,nomod] Lacerate",
    } },
    -- Bear tank ONE BUTTON for single target and AoE: a macro can't count enemies, so
    -- the plain press alternates Lacerate (single-target threat, stacks) and Swipe (hits
    -- every nearby enemy). Maul (next-swing rage dump) rides along. Ctrl = Growl, Alt =
    -- Demoralizing Roar if you want them; those skip the rotation for that press.
    { name = "Druid - Bear Tank ONE BUTTON (single + AoE)", icon = "Maul", track = { "Lacerate", "Demoralizing Roar" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast [mod:ctrl,harm] Growl",
        "/cast [mod:alt] Demoralizing Roar",
        "/cast [harm,nomod] Maul",
        "/castsequence [nomod,harm] reset=combat/target Lacerate, Swipe",
    } },
    -- Bear tank MAX THREAT, one button, single target + AoE: Maul on every swing, then a
    -- loop that stacks Lacerate to 5 and follows with two Swipes (AoE threat), repeating so
    -- the bleed stays refreshed. Ctrl = Growl, Alt = Demoralizing Roar.
    -- (Enrage is deliberately NOT here: it is off the global cooldown, so a trailing
    -- "/cast Enrage" fires whenever it is ready, not only when you are out of rage.)
    { name = "Druid - Bear Tank MAX THREAT", icon = "Lacerate", track = { "Lacerate", "Demoralizing Roar" }, lines = {
        "/targetenemy [noharm][dead]",
        "/startattack",
        "/cast [mod:ctrl] Growl",
        "/cast [mod:alt] Demoralizing Roar",
        "/cast [nomod] Maul",
        "/castsequence [nomod] reset=combat/target Lacerate, Lacerate, Lacerate, Lacerate, Lacerate, Swipe, Swipe",
    } },
}

local function build(p)
    local body = {}
    if p.icon and p.tooltip ~= false then body[1] = "#showtooltip " .. p.icon end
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
        EditMacro(idx, MACRO_NAME, icon, text) -- name passed explicitly so no client renames it
    end
    ForeverRotationsDB.last = p.name
    ForeverRotationsDB.lastText = text -- what we wrote, to tell later if you edited the macro yourself
    if not quiet then
        say(("macro '%s' set to: %s (%d chars)"):format(MACRO_NAME, p.name, #text))
    end
    if pickup then
        PickupMacro(GetMacroIndexByName(MACRO_NAME))
        say("it's on your cursor: click an action bar slot, or use /forever bind <key>.")
    end
    if WF.setTracked then WF.setTracked(p.track) end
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
    print("  bind <key>           - bind a key to the macro (e.g. /forever bind F)")
    print("  minimap              - show/hide the minimap button")
    print("  fast [off]           - quicker cycles: cast on key down + 400 ms spell queue")
    print("  bleeds [on|off]      - show/hide the Rake/Rip/Faerie Fire/Lacerate timers")
end

local _, PLAYER_CLASS = UnitClass("player")
WF.isDruid = (PLAYER_CLASS == "DRUID")

SLASH_FOREVERROTATIONS1, SLASH_FOREVERROTATIONS2 = "/forever", "/wf"
SlashCmdList.FOREVERROTATIONS = function(input)
    if not WF.isDruid then
        say("these rotations are for Druids only, so there is nothing to set up on this character.")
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
    if event == "ADDON_LOADED" and name == "ForeverRotations" then
        ForeverRotationsDB = ForeverRotationsDB or {}
        if not WF.isDruid then return end -- Druid-only: no minimap button, timers or chat line
        if WF.initUI then WF.initUI() end
        if WF.initBleeds then WF.initBleeds() end
        say("loaded. Click the minimap button or type /forever.")
    elseif not WF.isDruid then
        return
    elseif event == "PLAYER_ENTERING_WORLD" and ForeverRotationsDB and ForeverRotationsDB.fast
        and not InCombatLockdown() then
        -- keep the fast-response game options in place (the game can reset them)
        if GetCVar("SpellQueueWindow") ~= "400" then pcall(SetCVar, "SpellQueueWindow", 400) end
        if GetCVar("ActionButtonUseKeyDown") ~= "1" then pcall(SetCVar, "ActionButtonUseKeyDown", 1) end
    end
    if WF.isDruid and event == "PLAYER_ENTERING_WORLD" and ForeverRotationsDB and ForeverRotationsDB.last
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
