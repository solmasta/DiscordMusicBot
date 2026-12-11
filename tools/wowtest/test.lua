-- Drives the real addon (loaded into the WoW stand-in, wowmock.lua) like a player would and
-- records every Lua error and every failed check. Run through tools/wowtest/run.py.
local RESULT = { fails = {}, notes = {} }
local function fail(msg) RESULT.fails[#RESULT.fails + 1] = msg end
local function note(msg) RESULT.notes[#RESULT.notes + 1] = msg end
local function check(cond, msg) if not cond then fail(msg) end; return cond end
local function try(label, fn, ...)
    local args, n = { ... }, select("#", ...)
    local ok, e = xpcall(function() return fn(unpack(args, 1, n)) end, debug.traceback) -- Lua 5.1 xpcall takes no args
    if not ok then fail(label .. ": " .. tostring(e)) end
    return ok
end

local ROOT, CLASS, PROFILE, LEVELLING = ARGS.root, ARGS.class, ARGS.profile, ARGS.levelling
MOCK.class = CLASS
MOCK.version = ARGS.version
local WF = {}

-- spells named in a line of macro text (without conditions, reset=, ! and the () spelling)
local function spellsIn(line, out)
    local cmd, rest = line:match("^%s*/(%a+)%s*(.*)$")
    if not cmd then return out end
    cmd = cmd:lower()
    if cmd ~= "cast" and cmd ~= "castsequence" then return out end
    for clause in (rest .. ";"):gmatch("([^;]*);") do
        clause = clause:gsub("%[[^%]]*%]", ""):gsub("^%s*reset=%S+", "")
        for item in (clause .. ","):gmatch("([^,]*),") do
            for alt in (item .. "|"):gmatch("([^|]*)|") do
                local n = alt:gsub("^%s+", ""):gsub("%s+$", ""):gsub("^!", ""):gsub("%(%)$", "")
                if n ~= "" and n:lower() ~= "null" then out[#out + 1] = n end
            end
        end
    end
    return out
end

-- 1. load the four files in .toc order
for _, f in ipairs({ "ForeverRotations.lua", "Sequences.lua", "UI.lua", "Bleeds.lua" }) do
    MOCK.loadFile(ROOT .. "/ForeverRotations/" .. f, WF)
end
if #MOCK.errors > 0 then return RESULT end

local GC = WF.GROUP_CLASS or {}
local mine = {}
for _, p in ipairs(WF.presets or {}) do if GC[p.group] == CLASS then mine[#mine + 1] = p end end
note(("%d rotations for %s"):format(#mine, CLASS))
-- every built-in rotation goes on the bar as plain macro text: the hidden /click step button does
-- not work on the Forever client (4.47), so no built-in may need it
for _, p in ipairs(mine) do
    check(WF.plainMacro(p) ~= nil, p.name .. ": needs the /click step button (not a plain macro)")
    -- 4.67: Faerie Fire and Shifting Power have Forever cooldowns the game client does not know:
    -- during the cooldown the cast is sent, refused by the server, and no later line of the macro
    -- runs on that press. As a /cast line no other cast may come after them (inside a loop is fine).
    -- Feral Charge too (4.72: a refused charge before the attacks left only the target).
    for li, line in ipairs(p.lines or {}) do
        local castAfter = false
        for lj = li + 1, #p.lines do if p.lines[lj]:match("^/cast") then castAfter = true end end
        if line:match("^/cast ") and (line:find("Faerie Fire", 1, true) or line:find("Shifting Power", 1, true)
                or line:find("Feral Charge", 1, true)) and castAfter then
            check(false, p.name .. ": '" .. line .. "' blocks the lines after it while on cooldown")
        end
    end
    -- 4.64: a castsequence "reset=<seconds>" timer starts again on every press, so a key pressed
    -- steadily never reaches it: it must also reset on target or combat, or the step never returns
    for _, line in ipairs(p.lines or {}) do
        local reset = line:match("^/castsequence.-reset=(%S+)")
        if reset and reset:find("%d") and not reset:find("target") and not reset:find("combat") then
            check(false, p.name .. ": reset=" .. reset .. " never resets while the key is pressed: " .. line)
        end
    end
end

-- the spellbook: everything the class's rotations use (max) or that minus later spells (levelling)
local all, seen = {}, {}
local function addLines(lines)
    for _, l in ipairs(lines or {}) do
        for _, n in ipairs(spellsIn(l, {})) do if not seen[n] then seen[n] = true; all[#all + 1] = n end end
    end
end
for _, p in ipairs(mine) do
    addLines(p.lines)
    if p.gse then addLines(p.gse.keypress); addLines(p.gse.keyrelease or {}); for _, st in ipairs(p.gse.steps) do addLines(st) end end
end
local skip = {}
if PROFILE == "levelling" then for _, n in ipairs(LEVELLING or {}) do skip[n] = true end end
local learned, learnedSet = {}, {}
for _, n in ipairs(all) do if not skip[n] then learned[#learned + 1] = n; learnedSet[n] = true end end
MOCK.learned = learned

-- a class the addon does not support: it must stay completely silent
if not WF.supported then
    MOCK.fire("ADDON_LOADED", "ForeverRotations")
    MOCK.fire("PLAYER_ENTERING_WORLD", true, false)
    MOCK.fire("SPELLS_CHANGED")
    check(_G.ForeverRotationsMinimapButton == nil, "unsupported class: a minimap button was created")
    check(#MOCK.macros == 0, "unsupported class: a macro was created")
    for _, c in ipairs({ "", "help", "ui", "list" }) do try("/forever " .. c, SlashCmdList.FOREVERROTATIONS, c) end
    note("unsupported class: stays silent")
    return RESULT
end

-- 2. login. Druid: log in with saved data from before 4.53, when Bear Tank STEPS was selected and
-- two rotations that were later removed had their own macros on the bars.
local MIGRATE = CLASS == "DRUID" and PROFILE == "max"
if MIGRATE then
    _G.ForeverRotationsDB = { last = "Druid - Bear Tank STEPS", lastText = "/old steps",
        slots = { ["Druid - Bear Tank STEPS"] = "FR Bear Steps", ["Druid - Feral Cat BEHIND (Shred)"] = "FR Cat Behind" } }
    table.insert(MOCK.macros, { name = "WFRotation", icon = 1, body = "/old steps" })
    table.insert(MOCK.macros, { name = "FR Bear Steps", icon = 1, body = "/old a" })
    table.insert(MOCK.macros, { name = "FR Cat Behind", icon = 1, body = "/old b" })
end
MOCK.fire("ADDON_LOADED", "ForeverRotations")
MOCK.fire("PLAYER_LOGIN")
MOCK.fire("PLAYER_ENTERING_WORLD", true, false)
MOCK.fire("SPELLS_CHANGED")
if MIGRATE then
    local db = _G.ForeverRotationsDB
    check(db.last == "Druid - Bear Tank ALL-IN-ONE (no mods)", "migration: selected rotation not moved: " .. tostring(db.last))
    check(db.slots["Druid - Bear Tank STEPS"] == nil and db.slots["Druid - Feral Cat BEHIND (Shred)"] == nil,
        "migration: a removed rotation is still tracked")
    for _, n in ipairs({ "Druid - Bear Tank ALL-IN-ONE (no mods)", "Druid - Feral Cat ANYWHERE" }) do
        local m = db.slots[n]
        local i = m and GetMacroIndexByName(m) or 0
        check(i ~= 0, "migration: no bar macro for " .. n)
        if i ~= 0 then
            local _, _, body = GetMacroInfo(i)
            check(body ~= "/old a" and body ~= "/old b" and body ~= "", "migration: bar macro for " .. n .. " not rewritten")
        end
    end
    check(GetMacroIndexByName("FR Bear Steps") == 0 and GetMacroIndexByName("FR Cat Behind") == 0,
        "migration: an old macro name is still there (should be renamed in its bar spot)")
    local i = GetMacroIndexByName("WFRotation")
    check(i ~= 0 and select(3, GetMacroInfo(i)) ~= "/old steps", "migration: the main macro was not rewritten")
    note("migration from removed rotations: selection, main macro and 2 bar macros moved")
end
local mm = _G.ForeverRotationsMinimapButton
check(mm ~= nil, "minimap button was not created")
if mm then check(mm:IsShown(), "minimap button is hidden") end
check(_G.ForeverRotationsSeq ~= nil, "rotation button ForeverRotationsSeq missing")

-- checks on what a press actually ran
local function checkRan(label, from, presetHasTarget)
    local ran, target = 0, false
    for i = from + 1, #MOCK.executed do
        local t = MOCK.executed[i].text or ""
        if t ~= "" then ran = ran + 1 end
        if t:find("/targetenemy") then target = true end
        check(not t:find("%[learned:") and not t:find("%[unlearned:"), label .. ": a [learned:]/[unlearned:] marker reached the game: " .. t)
        for line in (t .. "\n"):gmatch("(.-)\n") do
            check(not line:find("|", 1, true) or line:find("^%s*%-%-"), label .. ": an A|B alternative reached the game: " .. line)
            for _, n in ipairs(spellsIn(line, {})) do
                if PROFILE == "levelling" and not learnedSet[n] and skip[n] then
                    fail(label .. ": cast line for unlearned spell " .. n .. " reached the game")
                end
            end
        end
    end
    if presetHasTarget then check(target, label .. ": no /targetenemy ran (the macro would not pick a target)") end
    return ran
end
local function hasTarget(p)
    -- a /targetenemy that only exists while a spell is unlearned does not count at max level
    local function t(l) return l:find("/targetenemy") and not l:find("%[unlearned:") end
    for _, l in ipairs(p.lines or {}) do if t(l) then return true end end
    if p.gse then for _, l in ipairs(p.gse.keypress) do if t(l) then return true end end end
    return false
end

-- 3. the window: click every rotation row of this class, press its macro
try("open window", WF.toggleUI)
local rows = {}
for _, f in ipairs(MOCK.frames) do if f.preset and f.__scripts.OnClick then rows[#rows + 1] = f end end
local clicked = 0
MOCK.target = "mob"
for _, r in ipairs(rows) do
    local p = r.preset
    if GC[p.group] == CLASS then
        clicked = clicked + 1
        r:Click("LeftButton", false)
        local i = GetMacroIndexByName(WF.macroName or "WFRotation")
        if check(i ~= 0, p.name .. ": WFRotation macro not created") then
            local _, _, body = GetMacroInfo(i)
            local want = WF.plainMacro(p) or WF.clickLine(WF.seqButtonName)
            check(body == want, p.name .. ": WFRotation is '" .. tostring(body) .. "', expected '" .. want .. "'")
        end
        -- the window's macro meter counts what goes into the game, never the raw text with the
        -- addon's markers (4.69: it showed 266 / 255 for a 228-character macro)
        for _, f in ipairs(MOCK.frames) do
            local n = f.__kind == "FontString" and f.__text and tonumber(f.__text:match("^longest press (%d+) / 255$"))
            if n then
                check(n <= 255, ("%s: the window shows %d / 255"):format(p.name, n))
                local pm = WF.plainMacro(p)
                if pm then check(n == #pm, ("%s: the window shows %d / 255, the game macro has %d"):format(p.name, n, #pm)) end
            end
        end
        local before = #MOCK.executed
        for _ = 1, 12 do MOCK.pressMacro(WF.macroName or "WFRotation") end
        local ran = checkRan(p.name .. " (action slot)", before, hasTarget(p))
        check(ran >= 6, ("%s: only %d of 12 presses ran anything"):format(p.name, ran))
        -- its own macro on another slot
        local nmac = #MOCK.macros
        try(p.name .. " pick up", WF.pickupRotation, p)
        local mname = ForeverRotationsDB.slots and ForeverRotationsDB.slots[p.name]
        local si = mname and GetMacroIndexByName(mname) or 0
        if check(si ~= 0, p.name .. ": its own FR macro was not created") then
            local _, _, sbody = GetMacroInfo(si)
            local swant = WF.plainMacro(p) or WF.clickLine(WF.slotButtonName(p))
            check(sbody == swant, p.name .. ": FR macro is '" .. tostring(sbody) .. "', expected '" .. swant .. "'")
            local b2 = #MOCK.executed
            for _ = 1, 6 do MOCK.pressMacro(mname) end
            check(checkRan(p.name .. " (own macro)", b2, hasTarget(p)) >= 3, p.name .. ": its own macro ran nothing")
        end
    end
end
check(clicked == #mine, ("window lists %d of %d %s rotations"):format(clicked, #mine, CLASS))
note(("clicked %d rotations, %d presses ran"):format(clicked, #MOCK.executed))

-- 4. key binding: 1 runs the rotation, Clear gives it back to Action Button 1
try("bind 1", WF.bindKey, "1")
local act = GetBindingAction("1")
check(act == "CLICK ForeverRotationsSeq:LeftButton" or act == "MACRO WFRotation", "1 was not bound to the rotation: " .. act)
local b3 = #MOCK.executed
MOCK.pressKey("1")
check(checkRan("key 1", b3, false) >= 1, "pressing the bound key ran nothing")
try("clear keys", WF.clearKeys)
check(GetBindingAction("1") == "ACTIONBUTTON1", "Clear left 1 as '" .. GetBindingAction("1") .. "', expected ACTIONBUTTON1")
try("bind F", WF.bindKey, "F"); try("bind G", WF.bindKey, "G")
check(GetBindingAction("F") == "", "rebinding to G did not give F back (F is '" .. GetBindingAction("F") .. "')")
try("clear keys 2", WF.clearKeys)

-- 5. cast-on-key-down off and on again: /click macros rewritten, presses still work
local stepRow
for _, r in ipairs(rows) do if GC[r.preset.group] == CLASS and not WF.plainMacro(r.preset) then stepRow = r end end
if stepRow then
    stepRow:Click()
    SetCVar("ActionButtonUseKeyDown", "0")
    local _, _, body0 = GetMacroInfo(GetMacroIndexByName("WFRotation"))
    check(body0 == "/click ForeverRotationsSeq", "with key-down off WFRotation is '" .. tostring(body0) .. "'")
    local b4 = #MOCK.executed; MOCK.pressMacro("WFRotation")
    check(checkRan("key-up mode", b4, false) >= 1, "with key-down off the macro ran nothing")
    SetCVar("ActionButtonUseKeyDown", "1")
    local _, _, body1 = GetMacroInfo(GetMacroIndexByName("WFRotation"))
    check(body1 == "/click ForeverRotationsSeq LeftButton 1", "with key-down on WFRotation is '" .. tostring(body1) .. "'")
    note("step-sequence rotation tested with key-down off/on: " .. stepRow.preset.name)
end
-- an old plain "/click ForeverRotationsSeq" macro (the 4.46 bug) is replaced at the next login
EditMacro(GetMacroIndexByName("WFRotation"), "WFRotation", nil, "/click ForeverRotationsSeq")
local b5 = #MOCK.executed; MOCK.pressMacro("WFRotation")
check(#MOCK.executed == b5 or MOCK.executed[#MOCK.executed].text == "", "test stand-in: a key-up /click should do nothing in key-down mode")
MOCK.fire("PLAYER_ENTERING_WORLD", false, true)
local _, _, body2 = GetMacroInfo(GetMacroIndexByName("WFRotation"))
local act2
for _, q in ipairs(WF.allPresets()) do if q.name == ForeverRotationsDB.last then act2 = q end end
local want2 = act2 and (WF.plainMacro(act2) or WF.clickLine(WF.seqButtonName)) or "?"
check(body2 == want2, "an old '/click ForeverRotationsSeq' macro was not fixed at login: " .. tostring(body2))
local b7 = #MOCK.executed; MOCK.pressMacro("WFRotation")
check(checkRan("after login fix", b7, false) >= 1, "after the login fix the macro still runs nothing")

-- 6. learning a spell rebuilds the rotations (druid levelling: learn Lacerate, Bear uses it)
if CLASS == "DRUID" and PROFILE == "levelling" then
    table.insert(MOCK.learned, "Lacerate")
    MOCK.fire("SPELLS_CHANGED")
    for _, r in ipairs(rows) do if r.preset.name == "Druid - Bear Tank ALL-IN-ONE (no mods)" then r:Click() end end
    local b6 = #MOCK.executed
    for _ = 1, 30 do MOCK.pressMacro("WFRotation") end
    local sawLac = false
    for i = b6 + 1, #MOCK.executed do if (MOCK.executed[i].text or ""):find("Lacerate") then sawLac = true end end
    check(sawLac, "after learning Lacerate, Bear Tank - Single Target still has no Lacerate")
end

-- 7. every slash command
for _, c in ipairs({ "", "help", "ui", "ui", "list", "macro", "show", "debug", "debug", "diag", "keys", "version",
    "minimap", "minimap", "minimap reset", "minimap info", "minimap free", "minimap free", "bleeds", "bleeds",
    "fast", "fast off", "engine", "bind H", "keys", "unbind", "try Wrath", "bars", "spell faerie", "spell", "1" }) do
    try("/forever " .. c, SlashCmdList.FOREVERROTATIONS, c)
end
check(mm == nil or mm:IsShown(), "minimap button hidden after the minimap commands")

-- 8. window buttons
local function clickText(t)
    for _, f in ipairs(MOCK.frames) do
        if f.__text == t and f.__scripts.OnClick and f.__kind == "Button" then f:Click("LeftButton", false); return true end
    end
    return false
end
if not WF.toggleUI then fail("no window") else
    for _, t in ipairs({ "Customize", "Cancel", "Export", "Close", "New", "Cancel", "Import", "Close", "Pick up macro",
        "Clear", "Undo" }) do
        try("window button " .. t, clickText, t)
    end
end

-- 8b. window details: fits a 768-high screen, Delete only for your own rotations, the minimap
-- tooltip names your own sequence too
do
    local win = _G.ForeverRotationsUI
    check(win and win.__h <= 700, "window is taller than 700 (does not fit a 768-high screen)")
    local del
    for _, f in ipairs(MOCK.frames) do if f.__text == "Delete" and f.__kind == "Button" then del = f end end
    if rows[1] then rows[1]:Click() end
    check(del and del.__enabled == false, "Delete is enabled with a built-in rotation selected")
    local copy = WF.seqCopy(mine[1]); copy.name = "My Test Seq"; copy.title = "My Test Seq"
    try("save own sequence", WF.seqSave, copy)
    try("rebuild list", WF.rebuildList)
    local own
    for _, f in ipairs(MOCK.frames) do if f.preset and f.preset.name == "My Test Seq" and f.__shown then own = f end end
    if check(own, "own sequence is not in the list") then
        own:Click()
        check(del and del.__enabled == true, "Delete is disabled with your own rotation selected")
        local lines, mm = {}, _G.ForeverRotationsMinimapButton
        local add = GameTooltip.AddLine
        GameTooltip.AddLine = function(_, t) lines[#lines + 1] = t end
        if mm and mm.__scripts.OnEnter then mm.__scripts.OnEnter(mm) end
        GameTooltip.AddLine = add
        check(table.concat(lines, "\n"):find("Rotation: My Test Seq", 1, true),
            "minimap tooltip does not name your own sequence: " .. table.concat(lines, " | "))
    end
    WF.seqDelete("My Test Seq")
    if ForeverRotationsDB.slots then ForeverRotationsDB.slots["My Test Seq"] = nil end
    try("rebuild list", WF.rebuildList)
    if rows[1] then rows[1]:Click() end
end

-- 8c. druid: a rotation macro on the Cat bar (73-84) is copied to the same button of the Prowl bar
-- (85-96), because Prowl switches the main bar; not in combat, not other macros
if CLASS == "DRUID" then
    MOCK.cursor = nil
    local wf = GetMacroIndexByName(WF.macroName or "WFRotation")
    table.insert(MOCK.macros, { name = "MyOwnMacro", icon = 1, body = "/dance" })
    local own = #MOCK.macros
    MOCK.actions[75] = { "macro", wf }
    MOCK.actions[87] = { "spell", 9005 }
    MOCK.actions[76] = { "macro", own }
    MOCK.fire("ACTIONBAR_SLOT_CHANGED", 75)
    local a87 = MOCK.actions[87]
    check(a87 and a87[1] == "macro" and a87[2] == wf, "WFRotation on Cat bar button 3 was not copied to the Prowl bar")
    check(MOCK.actions[88] == nil, "another macro was copied to the Prowl bar")
    check(MOCK.cursor == nil, "Prowl bar copy left something on the cursor")
    MOCK.combat = true
    MOCK.actions[77] = { "macro", wf }
    MOCK.fire("ACTIONBAR_SLOT_CHANGED", 77)
    check(MOCK.actions[89] == nil, "Prowl bar copied in combat")
    MOCK.combat = false
    MOCK.fire("PLAYER_REGEN_ENABLED")
    check(MOCK.actions[89] and MOCK.actions[89][2] == wf, "Prowl bar copy did not happen after combat")
    -- going into Prowl (the bar switches) also checks, in case the slot event was missed
    local own2 = ForeverRotationsDB.slots and next(ForeverRotationsDB.slots) and
        GetMacroIndexByName(select(2, next(ForeverRotationsDB.slots))) or 0
    if own2 ~= 0 then
        MOCK.actions[78] = { "macro", own2 }
        MOCK.fire("UPDATE_BONUS_ACTIONBAR")
        check(MOCK.actions[90] and MOCK.actions[90][2] == own2, "a rotation's own FR macro was not copied to the Prowl bar")
    end
    MOCK.actions[75], MOCK.actions[76], MOCK.actions[77], MOCK.actions[87], MOCK.actions[89] = nil, nil, nil, nil, nil
    MOCK.actions[78], MOCK.actions[90] = nil, nil
end

-- 8d. a spellbook name spelled a little differently still counts as learned
if CLASS == "DRUID" then
    local i
    for k, n in ipairs(MOCK.learned) do if n == "Faerie Fire (Feral)" then i = k end end
    if i then
        MOCK.learned[i] = "faerie fire(Feral)"
        WF.invalidateSpellbook()
        check(WF.knowsSpell("Faerie Fire (Feral)()"), "Faerie Fire (Feral) not recognised when the spellbook spells it 'faerie fire(Feral)'")
        local found = WF.spellbookFind("faerie")
        check(#found >= 1, "/forever spell faerie found nothing")
        MOCK.learned[i] = "Faerie Fire (Feral)"
        WF.invalidateSpellbook()
    end
end

-- 8e. Faerie Fire: the Feral one once learned, else the normal one (usable in every form on Forever)
if CLASS == "DRUID" then
    local cat
    for _, p in ipairs(mine) do if p.name == "Druid - Feral Cat ANYWHERE" then cat = p end end
    local i
    for k, n in ipairs(MOCK.learned) do if n == "Faerie Fire (Feral)" then i = k end end
    if cat and i then
        local m1 = WF.plainMacro(cat) or ""
        check(m1:find("Faerie Fire (Feral)()", 1, true), "Cat macro without Faerie Fire (Feral) although it is learned")
        table.remove(MOCK.learned, i)
        local hasPlain = false
        for _, n in ipairs(MOCK.learned) do if n == "Faerie Fire" then hasPlain = true end end
        if not hasPlain then table.insert(MOCK.learned, "Faerie Fire") end
        WF.invalidateSpellbook()
        local m2 = WF.plainMacro(cat) or ""
        check(m2:find(", Faerie Fire,", 1, true) and not m2:find("(Feral)", 1, true),
            "Cat macro does not use the normal Faerie Fire when the Feral one is not learned: " .. m2)
        table.insert(MOCK.learned, i, "Faerie Fire (Feral)")
        WF.invalidateSpellbook()
    end
end

-- 9. combat: picking a rotation in combat waits, combat end loads it
MOCK.combat = true
if rows[1] then try("click in combat", function() rows[1]:Click() end) end
MOCK.combat = false
MOCK.fire("PLAYER_REGEN_ENABLED")

-- 10. the timer box exists
check(_G.ForeverRotationsBleeds ~= nil, "timer box (ForeverRotationsBleeds) missing")

-- 11. login before the spellbook has loaded (4.76, you: "cat only works when I shapeshift out then
-- back in"). Until the spellbook is readable the name lookups answer "known" for every spell, so a
-- macro written then keeps spells you have not learned (Faerie Fire (Feral)) and the loop stops at
-- that step for good. No SPELLS_CHANGED comes until you shapeshift. The addon must rebuild by itself.
if CLASS == "DRUID" and PROFILE == "levelling" then
    local cat
    for _, p in ipairs(mine) do if p.name == "Druid - Feral Cat ANYWHERE" then cat = p end end
    if cat then
        WF.applyPreset(cat, false, true)
        local idx = GetMacroIndexByName("WFRotation")
        local good = WF.plainMacro(cat)
        check(good and not good:find("(Feral)", 1, true), "levelling Cat macro uses Faerie Fire (Feral): " .. tostring(good))
        EditMacro(idx, "WFRotation", nil, "/old cat")
        ForeverRotationsDB.lastText = "/old cat"
        local saved = MOCK.learned
        MOCK.learned = {}
        WF.invalidateSpellbook()
        MOCK.fire("PLAYER_ENTERING_WORLD", false, true)
        local _, _, early = GetMacroInfo(idx)
        MOCK.learned = saved -- the spellbook arrives, without any event
        if MOCK.update then MOCK.update(30) end
        local _, _, late = GetMacroInfo(idx)
        check(late == good, ("login before the spellbook loaded: the Cat macro was not rebuilt without a shapeshift"
            .. "\n  written at login: %s\n  30 s later: %s\n  wanted: %s"):format(tostring(early), tostring(late), tostring(good)))
        note("login before the spellbook loaded: Cat macro rebuilt by itself")
    end
end

return RESULT
