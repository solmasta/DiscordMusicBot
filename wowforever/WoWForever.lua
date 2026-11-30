-- WoW Forever: rotation macro helper.
-- Keeps a spell list, builds a macro from it, and exposes a secure button
-- you can press from any macro with:  /click WoWForeverRotation
-- Slash: /forever (or /wf)

local ADDON = "WoW Forever"
local BUTTON_NAME = "WoWForeverRotation"

local defaults = {
    mode = "priority",   -- "priority": first castable spell wins each press
                         -- "sequence": step through spells one press at a time
    spells = {},         -- ordered list of spell names (optionally with [conditions])
    reset = "combat/target", -- castsequence reset rule
}

local db
local btn = CreateFrame("Button", BUTTON_NAME, UIParent, "SecureActionButtonTemplate")
btn:RegisterForClicks("AnyUp", "AnyDown")
btn:SetAttribute("type", "macro")

local function say(msg)
    print("|cff33ccff" .. ADDON .. "|r: " .. msg)
end

local function buildMacro()
    if #db.spells == 0 then return "" end
    if db.mode == "sequence" then
        return "#showtooltip\n/castsequence reset=" .. db.reset .. " " .. table.concat(db.spells, ", ")
    end
    local lines = { "#showtooltip" }
    for _, s in ipairs(db.spells) do
        lines[#lines + 1] = "/cast " .. s
    end
    return table.concat(lines, "\n")
end

local pending = false
local function apply()
    if InCombatLockdown() then
        pending = true
        say("in combat; will apply when combat ends.")
        return
    end
    btn:SetAttribute("macrotext", buildMacro())
    pending = false
end

local function show()
    say("mode = " .. db.mode .. ", " .. #db.spells .. " spell(s)")
    for i, s in ipairs(db.spells) do print(("  %d. %s"):format(i, s)) end
    local m = buildMacro()
    if m ~= "" then
        say("macro text (paste into a macro, or use /click " .. BUTTON_NAME .. "):")
        print(m)
    end
end

local function help()
    say("commands:")
    print("  /forever set Spell A, Spell B, [@focus] Spell C  - replace list")
    print("  /forever add <spell>      - append a spell")
    print("  /forever remove <number>  - remove by position")
    print("  /forever clear            - empty the list")
    print("  /forever mode priority|sequence")
    print("  /forever reset <rule>     - castsequence reset (e.g. combat/target)")
    print("  /forever show             - list spells and the generated macro")
    print("  Bind with a macro:  /click " .. BUTTON_NAME)
end

local function parseList(str)
    local out = {}
    for part in str:gmatch("[^,]+") do
        part = part:match("^%s*(.-)%s*$")
        if part ~= "" then out[#out + 1] = part end
    end
    return out
end

SLASH_WOWFOREVER1, SLASH_WOWFOREVER2 = "/forever", "/wf"
SlashCmdList.WOWFOREVER = function(input)
    local cmd, rest = (input or ""):match("^(%S*)%s*(.-)$")
    cmd = cmd:lower()
    if cmd == "set" then
        db.spells = parseList(rest)
    elseif cmd == "add" and rest ~= "" then
        db.spells[#db.spells + 1] = rest
    elseif cmd == "remove" then
        local n = tonumber(rest)
        if n and db.spells[n] then table.remove(db.spells, n) else say("bad position.") return end
    elseif cmd == "clear" then
        db.spells = {}
    elseif cmd == "mode" and (rest == "priority" or rest == "sequence") then
        db.mode = rest
    elseif cmd == "reset" and rest ~= "" then
        db.reset = rest
    elseif cmd == "show" or cmd == "" then
        show() return
    else
        help() return
    end
    apply()
    show()
end

local f = CreateFrame("Frame")
f:RegisterEvent("ADDON_LOADED")
f:RegisterEvent("PLAYER_REGEN_ENABLED")
f:SetScript("OnEvent", function(_, event, name)
    if event == "ADDON_LOADED" and name == "WoWForever" then
        WoWForeverDB = WoWForeverDB or {}
        db = WoWForeverDB
        for k, v in pairs(defaults) do
            if db[k] == nil then db[k] = type(v) == "table" and {} or v end
        end
        apply()
        say("loaded. Type /forever for help.")
    elseif event == "PLAYER_REGEN_ENABLED" and pending then
        apply()
    end
end)
