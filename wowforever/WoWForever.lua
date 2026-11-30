-- WoW Forever: GSE-style sequence builder.
-- A sequence has: PreMacro (runs once at the start), KeyPress / KeyRelease lines
-- (run on every press), a list of steps, a step function (sequential, priority,
-- reverse priority, random) and a PostMacro (runs when a loop completes).
-- Press the secure button (or /click WoWForeverRotation) to advance one step.

local _, WF = ...
local ADDON = "WoW Forever"
local BUTTON_NAME = "WoWForeverRotation"
local FUNCS = { sequential = true, priority = true, reverse = true, random = true }

-- Key Bindings menu entry (Bindings.xml): bind a key straight to the rotation button.
BINDING_HEADER_WOWFOREVER = "WoW Forever"
_G["BINDING_NAME_CLICK WoWForeverRotation:LeftButton"] = "Rotation (next step)"

local db

local function say(msg) print("|cff33ccff" .. ADDON .. "|r: " .. msg) end
local function trim(s) return (s or ""):match("^%s*(.-)%s*$") end

----------------------------------------------------------------------
-- Sequence data helpers
----------------------------------------------------------------------
local function newSeq(name)
    return { name = name or "My Sequence", fn = "sequential", reset = "combat/target",
             pre = "", post = "", keypress = "", keyrelease = "", steps = {} }
end

local function copySeq(s)
    local c = newSeq(s.name)
    for _, k in ipairs({ "fn", "reset", "pre", "post", "keypress", "keyrelease" }) do c[k] = s[k] end
    for i, v in ipairs(s.steps or {}) do c.steps[i] = v end
    return c
end

local function fillDefaults(s)
    local d = newSeq(s.name)
    for k, v in pairs(d) do if s[k] == nil then s[k] = v end end
    if not FUNCS[s.fn] then s.fn = "sequential" end
    return s
end

-- Shapeshift form numbers depend on which forms you have learned (e.g. Cat Form is
-- 3 only if you know Aquatic Form, otherwise 2). A wrong number makes
-- "[noform:N] Cat Form" fire while already in cat, which CANCELS the form.
-- So {Form Name} in any macro text is replaced by the real form number.
local function spellNameById(id)
    if type(id) ~= "number" then return nil end
    if C_Spell and C_Spell.GetSpellName then
        local n = C_Spell.GetSpellName(id)
        if n then return n end
    end
    if GetSpellInfo then return (GetSpellInfo(id)) end
end

-- Resolution order: your manual override (/forever form Cat Form=2), the client's
-- form list (matched by name or spell id, whatever order the client returns them in),
-- then a guess from how many forms you know.
local function formIndex(name)
    local ov = WoWForeverDB and WoWForeverDB.forms and WoWForeverDB.forms[name]
    if ov then return ov end
    local n = GetNumShapeshiftForms and GetNumShapeshiftForms() or 0
    if GetShapeshiftFormInfo then
        for i = 1, n do
            local r = { GetShapeshiftFormInfo(i) }
            for _, v in ipairs(r) do
                if v == name or spellNameById(v) == name then return i end
            end
        end
    end
    if name == "Cat Form" and n > 0 then return n <= 2 and 2 or 3 end
    return nil
end

local function expandForms(text)
    return (text:gsub("{(.-)}", function(n) return tostring(formIndex(n) or 3) end))
end
WF.formIndex = formIndex

-- A line becomes a macro command; bare spell names get "/cast " in front.
-- ";;" inside a line separates several commands.
local function normBlock(text)
    local t = expandForms(text or ""):gsub(";;", "\n")
    local out = {}
    for part in t:gmatch("[^\n]+") do
        part = trim(part)
        if part ~= "" then
            local c = part:sub(1, 1)
            out[#out + 1] = (c == "/" or c == "#") and part or ("/cast " .. part)
        end
    end
    return table.concat(out, "\n")
end

local function compile(seq)
    local steps = {}
    for _, line in ipairs(seq.steps) do
        local b = normBlock(line)
        if b ~= "" then steps[#steps + 1] = b end
    end
    local function seg(t) local b = normBlock(t); return b ~= "" and (b .. "\n") or "" end
    return steps, seg(seq.pre), seg(seq.post), seg(seq.keypress), seg(seq.keyrelease)
end

-- Text form used by the editor and for import/export.
local function serialize(seq)
    local lines = {
        "name: " .. seq.name,
        "step: " .. seq.fn,
        "reset: " .. seq.reset,
        "pre: " .. seq.pre,
        "keypress: " .. seq.keypress,
        "keyrelease: " .. seq.keyrelease,
        "post: " .. seq.post,
        "steps:",
    }
    for _, s in ipairs(seq.steps) do lines[#lines + 1] = s end
    return table.concat(lines, "\n")
end

local function parse(text)
    local seq = newSeq("Imported")
    local inSteps = false
    for line in ((text or "") .. "\n"):gmatch("(.-)\n") do
        line = trim(line)
        if inSteps then
            if line ~= "" then seq.steps[#seq.steps + 1] = line end
        elseif line:lower() == "steps:" then
            inSteps = true
        elseif line ~= "" then
            local k, v = line:match("^(%w+)%s*:%s*(.*)$")
            if not k then return nil, "can't read line: " .. line end
            k = k:lower()
            if k == "name" then
                if v ~= "" then seq.name = v end
            elseif k == "step" then
                v = v:lower()
                if not FUNCS[v] then return nil, "step must be sequential, priority, reverse or random" end
                seq.fn = v
            elseif k == "reset" then
                seq.reset = v
            elseif k == "pre" or k == "post" or k == "keypress" or k == "keyrelease" then
                seq[k] = v
            else
                return nil, "unknown field: " .. k
            end
        end
    end
    if #seq.steps == 0 then return nil, "no steps (put them under a 'steps:' line)" end
    return seq
end

----------------------------------------------------------------------
-- Secure button: advances the sequence one step per click
----------------------------------------------------------------------
local btn = CreateFrame("Button", BUTTON_NAME, UIParent, "SecureActionButtonTemplate,SecureHandlerStateTemplate")
btn:SetAttribute("type", "macro")
btn:SetAttribute("step", 1)
btn:SetAttribute("limit", 1)
btn:SetAttribute("started", 0)

local SNIPPET = [=[
    if button == "RightButton" then self:SetAttribute("macrotext", "") return end
    local n = #macros
    if n == 0 then
        self:SetAttribute("gen", -1)
        self:SetAttribute("why", "no steps loaded in the secure environment")
        self:SetAttribute("macrotext", "")
        return
    end
    self:SetAttribute("why", "ok")
    self:SetAttribute("gen", envgen or 0)
    local step = self:GetAttribute("step") or 1
    local limit = self:GetAttribute("limit") or 1
    if step > n then step = 1 end
    if limit > n then limit = 1 end
    local head = ""
    if (self:GetAttribute("started") or 0) ~= 1 then
        head = pre
        self:SetAttribute("started", 1)
    end
    local text = macros[step]
    local nextstep = 1
    local wrapped = false
    if fn == "random" then
        nextstep = random(1, n)
    elseif fn == "priority" then
        if step >= limit then
            limit = limit % n + 1
            nextstep = 1
            wrapped = (limit == 1)
        else
            nextstep = step + 1
        end
    elseif fn == "reverse" then
        if step == 1 then
            limit = limit % n + 1
            nextstep = limit
            wrapped = (limit == 1)
        else
            nextstep = step - 1
        end
    else
        nextstep = step % n + 1
        wrapped = (step == n)
    end
    self:SetAttribute("step", nextstep)
    self:SetAttribute("limit", limit)
    local tail = ""
    if wrapped then tail = post end
    self:SetAttribute("macrotext", head .. kpress .. text .. "\n" .. krelease .. tail)
]=]

pcall(btn.Execute, btn, [=[ macros = newtable(); pre = ""; post = ""; kpress = ""; krelease = ""; fn = "sequential"; resetcombat = 1 ]=])
SecureHandlerWrapScript(btn, "OnClick", btn, SNIPPET)
btn:SetAttribute("_onstate-combat", [=[
    if newstate == "0" and resetcombat == 1 then
        self:SetAttribute("step", 1)
        self:SetAttribute("limit", 1)
        self:SetAttribute("started", 0)
    end
]=])
RegisterStateDriver(btn, "combat", "[combat] 1; 0")

-- Exactly one click type is registered, so each press runs the snippet exactly once
-- (no filtering inside the snippet that could swallow a click). A CLICK key binding
-- delivers both down and up, so either choice works for it; /click macros follow the
-- game's cast-on-key-down setting, so match that. Unreadable setting -> key down.
local function updateClicks()
    local useDown = true
    if GetCVarBool then
        local ok, v = pcall(GetCVarBool, "ActionButtonUseKeyDown")
        if ok and v ~= nil then useDown = v and true or false end
    end
    btn:RegisterForClicks(useDown and "AnyDown" or "AnyUp")
    btn.wfClicks = useDown and "AnyDown" or "AnyUp"
end

local function resetSteps()
    if InCombatLockdown() then return end
    btn:SetAttribute("step", 1)
    btn:SetAttribute("limit", 1)
    btn:SetAttribute("started", 0)
end

-- Helper called from macros ("/run WFT()"): keeps a live hostile target.
-- (Kept for old macros; presets now use /targetenemy, which is safe in combat.)
function WFT()
    if not UnitCanAttack("player", "target") or UnitIsDead("target") then
        pcall(TargetNearestEnemy)
    end
end

local MAX_MACRO = 255 -- the game truncates macro text longer than this

local function esc(s) return "[=======[" .. s .. "]=======]" end

local function pushToEnv(seq, keepSteps)
    local steps, pre, post, kp, kr = compile(seq)
    local longest = 0
    for _, st in ipairs(steps) do
        longest = math.max(longest, #pre + #kp + #st + 1 + #kr + #post)
    end
    if longest > MAX_MACRO then
        say(("|cffff5555warning:|r a press can build %d characters; the game cuts macros at %d. Shorten pre/keypress/post or the longest step."):format(longest, MAX_MACRO))
    end
    btn:Execute("macros = newtable()")
    for i, s in ipairs(steps) do btn:Execute("macros[" .. i .. "] = " .. esc(s)) end
    WF.gen = (WF.gen or 0) + 1
    btn:Execute(("pre, post, kpress, krelease = %s, %s, %s, %s"):format(esc(pre), esc(post), esc(kp), esc(kr)))
    btn:Execute(('fn = "%s"'):format(seq.fn))
    btn:Execute("resetcombat = " .. ((seq.reset or ""):find("combat") and 1 or 0))
    btn:Execute("envgen = " .. WF.gen)
    if not keepSteps then resetSteps() end
end

-- /forever debug: print what each press did (button, down/up, step, macro size).
btn:HookScript("PostClick", function(self, mouse, down)
    -- Self-heal: if the secure side does not hold the sequence we last sent
    -- (it was empty or stale), re-send it as soon as we are out of combat.
    if db and mouse ~= "RightButton" and not InCombatLockdown()
        and self:GetAttribute("gen") ~= (WF.gen or 0) then
        print("|cff33ccffWF|r the macro was out of sync (" .. tostring(self:GetAttribute("why")) .. "); re-synced - press again.")
        WF.apply(true)
    end
    if db and db.debug then
        local m = self:GetAttribute("macrotext") or ""
        print(("|cff33ccffWF|r click %s %s -> next step %s, macro %d chars (%s)"):format(
            tostring(mouse), down and "down" or "up", tostring(self:GetAttribute("step")), #m,
            tostring(self:GetAttribute("why"))))
    end
end)

local pending = false
local function apply(keepSteps)
    if InCombatLockdown() then
        pending = true
        say("in combat; will apply when combat ends.")
        return false
    end
    pushToEnv(db.active, keepSteps)
    pending = false
    if WF.refreshUI then WF.refreshUI(false) end
    return true
end

----------------------------------------------------------------------
-- Public API (used by UI.lua and the slash commands)
----------------------------------------------------------------------
local function setSeq(seq, save)
    db.active = fillDefaults(seq)
    if save then db.library[seq.name] = copySeq(seq) end
    apply()
    if WF.refreshUI then WF.refreshUI(true) end
end

local function presetToSeq(label, p)
    local s = newSeq(label)
    for _, k in ipairs({ "fn", "reset", "pre", "post", "keypress", "keyrelease" }) do
        if p[k] then s[k] = p[k] end
    end
    for i, step in ipairs(p.steps) do s.steps[i] = step end
    return fillDefaults(s)
end

local function presetList(all)
    local list = {}
    local _, class = UnitClass("player")
    local classes = {}
    if all then
        for c in pairs(WoWForeverPresets) do classes[#classes + 1] = c end
        table.sort(classes)
    else
        classes[1] = class
    end
    for _, c in ipairs(classes) do
        for _, p in ipairs(WoWForeverPresets[c] or {}) do
            list[#list + 1] = { class = c, preset = p, label = c:sub(1, 1) .. c:sub(2):lower() .. " " .. p.name }
        end
    end
    return list
end

local function loadPreset(entry)
    setSeq(presetToSeq(entry.label, entry.preset), false)
    say("loaded preset: " .. entry.label)
end

local function findPreset(query)
    local mine, all = presetList(false), presetList(true)
    local n = tonumber(query)
    if n and mine[n] then return mine[n] end
    query = query:lower()
    for _, e in ipairs(mine) do if e.label:lower():find(query, 1, true) then return e end end
    for _, e in ipairs(all) do if e.label:lower():find(query, 1, true) then return e end end
end

local function libraryNames()
    local t = {}
    for k in pairs(db.library) do t[#t + 1] = k end
    table.sort(t)
    return t
end

-- Full re-sync without /reload: click mode, secure environment, step state.
local function refreshAll()
    if InCombatLockdown() then
        pending = true
        say("in combat; will refresh when combat ends.")
        return
    end
    updateClicks()
    if apply() then say("refreshed: sequence re-synced, no /reload needed.") end
end

WF.say, WF.apply, WF.button, WF.refreshAll = say, apply, btn, refreshAll
WF.getSeq = function() return db.active end
WF.getDB = function() return db end
WF.setSeq, WF.serialize, WF.parse = setSeq, serialize, parse
WF.presetList, WF.loadPreset = presetList, loadPreset
WF.libraryNames = libraryNames
WF.loadSaved = function(name) if db.library[name] then setSeq(copySeq(db.library[name]), false) return true end end
WF.deleteSaved = function(name) db.library[name] = nil end

----------------------------------------------------------------------
-- Slash commands
----------------------------------------------------------------------
local MACRO_NAME = "WFRotation"
local function pickupMacro()
    if InCombatLockdown() then say("can't create macros in combat.") return end
    local icon, spell = 134400, nil
    if WF.spellIcon then icon, spell = WF.spellIcon() end
    icon = icon or 134400
    -- #showtooltip keeps the icon in step with the spell even if the client
    -- ignores the icon passed in.
    local body = (spell and ("#showtooltip " .. spell .. "\n") or "") .. "/click " .. BUTTON_NAME
    local idx = GetMacroIndexByName(MACRO_NAME)
    if idx == 0 then
        local ok = pcall(CreateMacro, MACRO_NAME, icon, body, true)
        if not ok then ok = pcall(CreateMacro, MACRO_NAME, icon, body, false) end
        if not ok then say("couldn't create the macro (are your macro slots full?).") return end
        idx = GetMacroIndexByName(MACRO_NAME)
    else
        EditMacro(idx, nil, icon, body)
    end
    if idx == 0 then say("couldn't find the macro after creating it.") return end
    PickupMacro(idx)
    say("macro '" .. MACRO_NAME .. "' is on your cursor: click an action bar slot to drop it.")
end
WF.pickupMacro = pickupMacro

local function show()
    local s = db.active
    say(("%s  [%s, %d step(s), reset %s]"):format(s.name, s.fn, #s.steps, s.reset))
    print(serialize(s))
end

local function help()
    say("commands (/forever or /wf):")
    print("  ui                  - open the editor window")
    print("  presets [all] / preset <# or name> - list / load presets")
    print("  set A, B, C         - each spell becomes one step")
    print("  add <spell> / remove <n> / clear")
    print("  step sequential|priority|reverse|random")
    print("  hud [on|off]        - target health / combo / energy readout")
    print("  finish <percent>    - health % that lights the FINISH prompt (default 20)")
    print("  vars                - print the watched values")
    print("  refresh             - re-sync the macro/sequence (use instead of /reload)")
    print("  sound on|off        - FINISH alert sound")
    print("  diag                - dump button/macro/form state (send this when it breaks)")
    print("  form Cat Form=2     - force a form number (if the auto-detect is wrong); form clear")
    print("  forms               - show shapeshift form numbers (Cat Form etc.)")
    print("  debug               - print every press (click type, step, macro size)")
    print("  last                - print the macro text from the last press (debug)")
    print("  macro               - pick up an action-bar macro to drop on a bar")
    print("  reset               - restart the sequence now")
    print("  save [name] / list / load <name> / delete <name>")
    print("  show                - print the active sequence")
    print("  Bind: macro containing  /click " .. BUTTON_NAME)
end

SLASH_WOWFOREVER1, SLASH_WOWFOREVER2 = "/forever", "/wf"
SlashCmdList.WOWFOREVER = function(input)
    local cmd, rest = (input or ""):match("^(%S*)%s*(.-)$")
    cmd = cmd:lower()
    local s = db.active
    if cmd == "ui" then
        WF.toggleUI() return
    elseif cmd == "diag" then
        say("diagnostics (send me this):")
        print(("  button: shown=%s alpha=%s width=%s type=%s"):format(
            tostring(btn:IsShown()), tostring(btn:GetAlpha()), tostring(btn:GetWidth()), tostring(btn:GetAttribute("type"))))
        print(("  state: step=%s started=%s registered=%s last=%s"):format(
            tostring(btn:GetAttribute("step")), tostring(btn:GetAttribute("started")),
            tostring(btn.wfClicks), tostring(btn:GetAttribute("why"))))
        local k1, k2 = GetBindingKey("CLICK " .. BUTTON_NAME .. ":LeftButton")
        print("  keybind: " .. tostring(k1) .. " / " .. tostring(k2))
        print(("  form: current=%s catIndex=%s knownForms=%s"):format(
            tostring(GetShapeshiftForm and GetShapeshiftForm()), tostring(formIndex("Cat Form")),
            tostring(GetNumShapeshiftForms and GetNumShapeshiftForms())))
        print("  bar macro index: " .. tostring(GetMacroIndexByName and GetMacroIndexByName(MACRO_NAME)))
        print("  in combat: " .. tostring(InCombatLockdown()) .. ", pending apply: " .. tostring(pending))
        local m = btn:GetAttribute("macrotext")
        print("  macrotext (" .. (m and #m or 0) .. " chars):")
        print(m or "  (none yet - press once)")
        return
    elseif cmd == "form" then
        local name, num = rest:match("^(.-)%s*=%s*(%d+)$")
        db.forms = db.forms or {}
        if rest == "clear" then
            db.forms = {}
            say("form overrides cleared.")
        elseif name and name ~= "" then
            db.forms[name] = tonumber(num)
            say(("%s is now form %s."):format(name, num))
        else
            say("usage: /forever form Cat Form=2   (or: /forever form clear)")
            return
        end
        apply(true)
        return
    elseif cmd == "forms" then
        local n = GetNumShapeshiftForms and GetNumShapeshiftForms() or 0
        say("shapeshift forms known: " .. n .. ", current form number: " .. tostring(GetShapeshiftForm and GetShapeshiftForm() or "?"))
        for _, name in ipairs({ "Cat Form", "Bear Form", "Dire Bear Form", "Moonkin Form" }) do
            print(("  %s -> form %s"):format(name, tostring(formIndex(name))))
        end
        return
    elseif cmd == "debug" then
        if rest == "on" then db.debug = true
        elseif rest == "off" then db.debug = false
        else db.debug = not db.debug end
        say("debug " .. (db.debug and "on: each press prints its click type and step" or "off"))
        return
    elseif cmd == "refresh" or cmd == "reload" then
        refreshAll() return
    elseif cmd == "last" then
        say("macro text built on the last press:")
        local m = btn:GetAttribute("macrotext")
        print(m or "(none yet - press the button once)")
        if m then say(#m .. " characters (limit " .. MAX_MACRO .. ")") end
        return
    elseif cmd == "macro" then
        pickupMacro() return
    elseif cmd == "presets" then
        for i, e in ipairs(presetList(rest == "all")) do print(("  %d. %s"):format(i, e.label)) end
        return
    elseif cmd == "preset" then
        local e = findPreset(rest)
        if e then loadPreset(e) else say("no such preset; try /forever presets") end
        return
    elseif cmd == "set" then
        s.steps = {}
        for part in rest:gmatch("[^,]+") do
            part = trim(part)
            if part ~= "" then s.steps[#s.steps + 1] = part end
        end
    elseif cmd == "add" and rest ~= "" then
        s.steps[#s.steps + 1] = rest
    elseif cmd == "remove" then
        local n = tonumber(rest)
        if n and s.steps[n] then table.remove(s.steps, n) else say("bad position.") return end
    elseif cmd == "clear" then
        s.steps = {}
    elseif cmd == "step" and FUNCS[rest:lower()] then
        s.fn = rest:lower()
    elseif cmd == "reset" then
        resetSteps() say("sequence reset.") return
    elseif cmd == "save" then
        if rest ~= "" then s.name = rest end
        db.library[s.name] = copySeq(s)
        say("saved as '" .. s.name .. "'.")
        if WF.refreshUI then WF.refreshUI(true) end
        return
    elseif cmd == "list" then
        for _, n in ipairs(libraryNames()) do print("  " .. n) end
        return
    elseif cmd == "load" then
        if not WF.loadSaved(rest) then say("no saved sequence named '" .. rest .. "'.") end
        return
    elseif cmd == "delete" then
        WF.deleteSaved(rest) say("deleted '" .. rest .. "'.")
        if WF.refreshUI then WF.refreshUI(false) end
        return
    elseif cmd == "show" or cmd == "" then
        show() return
    elseif WF.hudCommand and WF.hudCommand(cmd, rest) then
        return
    else
        help() return
    end
    apply()
    show()
end

----------------------------------------------------------------------
-- Events
----------------------------------------------------------------------
local function init()
    WoWForeverDB = WoWForeverDB or {}
    db = WoWForeverDB
    db.library = db.library or {}
    if not db.active then
        local s = newSeq("My Sequence")
        if db.spells and #db.spells > 0 then -- migrate from the old version
            if db.mode == "sequence" then
                for i, sp in ipairs(db.spells) do s.steps[i] = sp end
            else
                local parts = {}
                for _, sp in ipairs(db.spells) do parts[#parts + 1] = "/cast " .. sp end
                s.steps[1] = table.concat(parts, " ;; ")
            end
        end
        db.active = s
    end
    db.spells, db.mode, db.reset = nil, nil, nil
    db.debug = false -- debug never persists across sessions
    fillDefaults(db.active)
    updateClicks()
    apply()
    if WF.initUI then WF.initUI() end
    if WF.initHUD then WF.initHUD() end
    say("loaded. Type /forever ui to open the editor.")
end

local f = CreateFrame("Frame")
f:RegisterEvent("ADDON_LOADED")
f:RegisterEvent("PLAYER_REGEN_ENABLED")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:RegisterEvent("UPDATE_SHAPESHIFT_FORMS")
f:RegisterEvent("UPDATE_SHAPESHIFT_FORM")
f:RegisterEvent("PLAYER_TARGET_CHANGED")
f:RegisterEvent("CVAR_UPDATE")
f:SetScript("OnEvent", function(_, event, arg1)
    if event == "ADDON_LOADED" then
        if arg1 == "WoWForever" then init() end
    elseif not db then
        return
    elseif event == "PLAYER_REGEN_ENABLED" then
        -- always re-sync after combat so the macro can't stay stale (keeps the step)
        if pending then apply() else apply(true) end
    elseif event == "UPDATE_SHAPESHIFT_FORM" then
        if db.debug then say("shapeshift: now form " .. tostring(GetShapeshiftForm and GetShapeshiftForm())) end
    elseif event == "UPDATE_SHAPESHIFT_FORMS" then
        -- learned a form/spell: recompute form numbers (debounced, out of combat only)
        if not WF.resyncQueued then
            WF.resyncQueued = true
            local function go()
                WF.resyncQueued = false
                if not InCombatLockdown() then apply(true) end
            end
            if C_Timer and C_Timer.After then C_Timer.After(1, go) else go() end
        end
    elseif event == "PLAYER_ENTERING_WORLD" then
        if not InCombatLockdown() then updateClicks(); apply(true) end
    elseif event == "PLAYER_TARGET_CHANGED" then
        if not InCombatLockdown() and (db.active.reset or ""):find("target") then resetSteps() end
    elseif event == "CVAR_UPDATE" then
        if tostring(arg1):lower() == "actionbuttonusekeydown" and not InCombatLockdown() then updateClicks() end
    end
end)
