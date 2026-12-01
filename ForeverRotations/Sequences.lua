-- Forever Rotations sequence engine (GSE-style).
--
-- A sequence has one or more VERSIONS (default, world, dungeon, raid, pvp); the version for
-- where you are is picked automatically when you zone or join a group. Each version has:
--   step        sequential (1,2,3,...) or priority (1, 1-2, 1-2-3, ...)
--   keypress    lines run on every press, before the step
--   keyrelease  lines run on every press, after the step
--   pre         lines run once, on the first press of the sequence
--   post        lines run each time the sequence finishes a full loop
--   steps       one macro per step; each press runs the next step
-- Each press can be up to 255 characters (the game's macro limit), but the sequence itself can
-- have as many steps as you like.
--
-- How it runs: the WFRotation macro becomes "/click ForeverRotationsSeq". That hidden button is a
-- secure action button; a secure snippet picks the next step's text on every press. Nothing
-- here can cast in combat by itself: you press the key, the game runs one macro.
local _, WF = ...

local BUTTON = "ForeverRotationsSeq"
local MAX = 255
local VERSION_ORDER = { "default", "world", "dungeon", "raid", "pvp" }
local VALID_VERSION = { default = true, world = true, dungeon = true, raid = true, pvp = true }

WF.seqButtonName = BUTTON

local function db() return ForeverRotationsDB end
local function trim(s) return (s or ""):match("^%s*(.-)%s*$") end

----------------------------------------------------------------------
-- Text helpers
----------------------------------------------------------------------
-- A block is lines separated by newlines or ";;". Bare spell names become "/cast Name".
local function normBlock(text)
    if type(text) == "table" then text = table.concat(text, "\n") end
    local t = (text or ""):gsub(";;", "\n")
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

WF.normBlock = normBlock

local function seg(t)
    local b = normBlock(t)
    return b ~= "" and (b .. "\n") or ""
end

local function oneLine(t)
    if type(t) == "table" then t = table.concat(t, "\n") end
    return (trim(t or ""):gsub("\n", " ;; "))
end

----------------------------------------------------------------------
-- Sequences from built-in rotations and from the player's own
----------------------------------------------------------------------
-- A built-in rotation is one macro, so it becomes a one-step sequence: same behaviour as before.
local function toSequence(p)
    if p.versions then return p end
    if not p._seq then
        p._seq = {
            name = p.name, title = p.title, desc = p.desc, icon = p.icon, group = p.group, speed = p.speed,
            track = p.track, builtin = true,
            versions = { default = { fn = "sequential", keypress = "", keyrelease = "", pre = "", post = "",
                steps = { table.concat(p.lines or {}, "\n") } } },
        }
    end
    return p._seq
end
WF.toSequence = toSequence

function WF.allPresets()
    local list = {}
    for _, p in ipairs(WF.presets) do list[#list + 1] = p end
    local custom = db() and db().custom or {}
    local names = {}
    for name in pairs(custom) do names[#names + 1] = name end
    table.sort(names)
    for _, n in ipairs(names) do list[#list + 1] = custom[n] end
    return list
end

function WF.engineGSE()
    return not (db() and db().engine == "macro")
end

----------------------------------------------------------------------
-- Context (which version to use)
----------------------------------------------------------------------
local function currentContext()
    local _, t = IsInInstance()
    if t == "raid" then return "raid" end
    if t == "party" then return "dungeon" end
    if t == "pvp" or t == "arena" then return "pvp" end
    return "world"
end

local function pickVersion(seq)
    local c = currentContext()
    if seq.versions[c] then return c, seq.versions[c] end
    if seq.versions.default then return "default", seq.versions.default end
    for _, k in ipairs(VERSION_ORDER) do
        if seq.versions[k] then return k, seq.versions[k] end
    end
end

local function compile(v)
    local kp, kr = seg(v.keypress), seg(v.keyrelease)
    local pre, post = seg(v.pre), seg(v.post)
    local steps, longest = {}, 0
    for _, s in ipairs(v.steps or {}) do
        local body = normBlock(s)
        if body ~= "" then
            local text = kp .. body .. "\n" .. kr
            steps[#steps + 1] = text
            longest = math.max(longest, #pre + #text + #post)
        end
    end
    return steps, pre, post, longest
end

-- Longest single press (characters) of the version that would be used right now.
function WF.seqLongest(p)
    local _, v = pickVersion(toSequence(p))
    if not v then return 0 end
    local _, _, _, longest = compile(v)
    return longest
end

-- Longest press for a single version table (used by the form editor's live meter).
function WF.seqVersionLongest(v)
    local _, _, _, longest = compile(v)
    return longest
end

-- A deep copy of any rotation as an editable sequence of your own.
function WF.seqCopy(p)
    local src = toSequence(p)
    local c = { name = src.name, title = src.title, desc = src.desc, icon = src.icon, group = src.group,
        howto = src.howto or p.howto, speed = src.speed or p.speed, track = src.track, custom = true, versions = {} }
    for k, v in pairs(src.versions) do
        local steps = {}
        for i, st in ipairs(v.steps or {}) do steps[i] = oneLine(st) end
        c.versions[k] = { fn = v.fn or "sequential", keypress = oneLine(v.keypress), keyrelease = oneLine(v.keyrelease),
            pre = oneLine(v.pre), post = oneLine(v.post), steps = steps }
    end
    return c
end

----------------------------------------------------------------------
-- The secure button
----------------------------------------------------------------------
-- One press can reach the button as a down click, an up click, or both, and the game's secure
-- button only runs its macro on the one that matches "cast on key down" (ActionButtonUseKeyDown).
-- So the snippet builds the step on exactly that click ("kd" attribute, 1 = down, 0 = up) and
-- blanks the other one. If that setting cannot be read ("kd" unset), it falls back to: handle the
-- first click of a pair, blank a trailing up click.
local SNIPPET = [=[
    local kd = self:GetAttribute("kd")
    if kd ~= nil then
        local isDown = down and true or false
        if (kd == 1) ~= isDown then
            self:SetAttribute("macrotext", "")
            return
        end
    elseif down then
        self:SetAttribute("pendingup", 1)
    elseif (self:GetAttribute("pendingup") or 0) == 1 then
        self:SetAttribute("pendingup", 0)
        self:SetAttribute("macrotext", "")
        return
    end
    local n = #macros
    if n == 0 then
        self:SetAttribute("macrotext", "")
        return
    end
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
    if fn == "priority" then
        if step >= limit then
            limit = limit % n + 1
            nextstep = 1
            wrapped = (limit == 1)
        else
            nextstep = step + 1
        end
    else
        nextstep = step % n + 1
        wrapped = (step == n)
    end
    self:SetAttribute("step", nextstep)
    self:SetAttribute("limit", limit)
    local tail = ""
    if wrapped then tail = post end
    self:SetAttribute("macrotext", head .. text .. tail)
]=]

-- Every sequence button: the main one (the active rotation, used by WFRotation and the key
-- binding) plus one per rotation you picked up as its own action-bar macro.
local buttons = {}

local function newSeqButton(name)
    local b = CreateFrame("Button", name, UIParent, "SecureActionButtonTemplate,SecureHandlerBaseTemplate")
    b:SetAttribute("type", "macro")
    b:SetAttribute("step", 1)
    b:SetAttribute("limit", 1)
    b:SetAttribute("started", 0)
    b:SetAttribute("pendingup", 0)
    b:SetSize(1, 1)
    b:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", 0, 0)
    b:SetAlpha(0)
    b:EnableMouse(false)
    b:RegisterForClicks("AnyUp", "AnyDown")
    pcall(b.Execute, b, [=[ macros = newtable(); pre = ""; post = ""; fn = "sequential" ]=])
    pcall(SecureHandlerWrapScript, b, "OnClick", b, SNIPPET)
    b:HookScript("PostClick", function(self, mouse, down)
        -- the timer box follows the rotation you actually press (display only)
        if self.wfPreset and (self:GetAttribute("macrotext") or "") ~= "" and WF.setTracked then
            WF.setTracked(self.wfPreset.track, self.wfPreset)
        end
        if db() and db().debug then
            local m = self:GetAttribute("macrotext") or ""
            print(("|cff33ccffFR|r %s: %s click -> next step %s, %d chars"):format(self:GetName(),
                down and "down" or "up", tostring(self:GetAttribute("step")), #m))
        end
    end)
    local ok, v = pcall(GetCVarBool, "ActionButtonUseKeyDown")
    if ok and v ~= nil then b:SetAttribute("kd", v and 1 or 0) end
    buttons[#buttons + 1] = b
    return b
end

local btn = newSeqButton(BUTTON)

-- Keep every button's "kd" attribute in step with the game's cast-on-key-down option.
local function updateKeyDown()
    if InCombatLockdown() then return end
    local ok, v = pcall(GetCVarBool, "ActionButtonUseKeyDown")
    for _, b in ipairs(buttons) do
        if ok and v ~= nil then b:SetAttribute("kd", v and 1 or 0) else b:SetAttribute("kd", nil) end
    end
end
WF.seqUpdateKeyDown = updateKeyDown

local function resetButton(b)
    b:SetAttribute("step", 1)
    b:SetAttribute("limit", 1)
    b:SetAttribute("started", 0)
    b:SetAttribute("pendingup", 0)
end

local function resetSteps()
    if InCombatLockdown() then return end
    for _, b in ipairs(buttons) do resetButton(b) end
end

local function esc(s) return "[=======[" .. s .. "]=======]" end

-- Load a rotation into one button. Returns ok, error, context, steps, longest.
local function loadButton(b, p)
    local seq = toSequence(p)
    local ctx, v = pickVersion(seq)
    if not v or not v.steps or #v.steps == 0 then return false, "this sequence has no steps." end
    local steps, pre, post, longest = compile(v)
    if longest > MAX then
        return false, ("a press can build %d characters; the limit is %d. Shorten the longest step."):format(longest, MAX)
    end
    b:Execute("macros = newtable()")
    for i, t in ipairs(steps) do b:Execute("macros[" .. i .. "] = " .. esc(t)) end
    b:Execute(("pre, post = %s, %s"):format(esc(pre), esc(post)))
    b:Execute(('fn = "%s"'):format(v.fn == "priority" and "priority" or "sequential"))
    b.wfPreset = p
    resetButton(b)
    return true, nil, ctx, #steps, longest
end

-- The active rotation (WFRotation macro and key binding).
function WF.seqLoad(p)
    if InCombatLockdown() then
        WF.seqPending = p
        return false, "in combat: it will load when combat ends."
    end
    local ok, err, ctx, n, longest = loadButton(btn, p)
    if not ok then return false, err end
    WF.seqPending = nil
    WF.seqState = { name = toSequence(p).name, context = ctx, steps = n, longest = longest }
    return true
end

-- A rotation's own button, for its own action-bar macro (several rotations on different slots).
local slotButtons, slotContext, slotPending = {}, {}, {}

function WF.slotButtonName(p)
    db().slotIds = db().slotIds or {}
    local id = db().slotIds[p.name]
    if not id then
        id = (db().slotNext or 0) + 1
        db().slotNext = id
        db().slotIds[p.name] = id
    end
    return "ForeverRotationsSlot" .. id
end

function WF.slotLoad(p)
    if InCombatLockdown() then
        slotPending[p.name] = p
        return false, "in combat: it will load when combat ends."
    end
    local name = WF.slotButtonName(p)
    local b = slotButtons[name]
    if not b then
        b = _G[name] or newSeqButton(name)
        slotButtons[name] = b
    end
    local ok, err, ctx = loadButton(b, p)
    if ok then slotContext[p.name] = ctx; slotPending[p.name] = nil end
    return ok, err
end

----------------------------------------------------------------------
-- Text format (editor, import and export)
----------------------------------------------------------------------
function WF.seqSerialize(p)
    local seq = toSequence(p)
    local out = { "name: " .. (seq.name or "") }
    if seq.title and seq.title ~= seq.name then out[#out + 1] = "title: " .. seq.title end
    if seq.group then out[#out + 1] = "group: " .. seq.group end
    if seq.icon then out[#out + 1] = "icon: " .. seq.icon end
    if seq.desc then out[#out + 1] = "desc: " .. seq.desc end
    for _, k in ipairs(VERSION_ORDER) do
        local v = seq.versions[k]
        if v then
            out[#out + 1] = ""
            out[#out + 1] = "version: " .. k
            out[#out + 1] = "step: " .. (v.fn or "sequential")
            out[#out + 1] = "keypress: " .. oneLine(v.keypress)
            out[#out + 1] = "keyrelease: " .. oneLine(v.keyrelease)
            out[#out + 1] = "pre: " .. oneLine(v.pre)
            out[#out + 1] = "post: " .. oneLine(v.post)
            out[#out + 1] = "steps:"
            for _, s in ipairs(v.steps) do out[#out + 1] = oneLine(s) end
        end
    end
    return table.concat(out, "\n")
end

local KEYS = { name = true, title = true, group = true, icon = true, desc = true, version = true,
    step = true, keypress = true, keyrelease = true, pre = true, post = true, steps = true }

function WF.seqParse(text)
    local seq = { versions = {}, custom = true }
    local cur, inSteps
    local function ver(name)
        name = name or "default"
        seq.versions[name] = seq.versions[name] or
            { fn = "sequential", keypress = "", keyrelease = "", pre = "", post = "", steps = {} }
        cur = seq.versions[name]
        return cur
    end
    for line in ((text or "") .. "\n"):gmatch("(.-)\n") do
        local l = trim(line)
        local k, v = l:match("^(%a+)%s*:%s*(.*)$")
        k = k and k:lower()
        if k and KEYS[k] then
            inSteps = false
            if k == "name" or k == "title" or k == "icon" or k == "desc" then
                seq[k] = v
            elseif k == "group" then
                seq.group = v:lower()
            elseif k == "version" then
                v = v:lower()
                if not VALID_VERSION[v] then return nil, "version must be default, world, dungeon, raid or pvp" end
                ver(v)
            elseif k == "step" then
                v = v:lower()
                if v ~= "sequential" and v ~= "priority" then return nil, "step must be sequential or priority" end
                local target = cur or ver()
                target.fn = v
            elseif k == "steps" then
                if not cur then ver() end
                inSteps = true
            else
                local target = cur or ver()
                target[k] = v
            end
        elseif inSteps and l ~= "" then
            cur.steps[#cur.steps + 1] = l
        elseif l ~= "" then
            return nil, "can't read this line: " .. l
        end
    end
    if not seq.name or seq.name == "" then return nil, "add a 'name:' line" end
    if not next(seq.versions) then return nil, "add a 'steps:' section" end
    for k, v in pairs(seq.versions) do
        if #v.steps == 0 then return nil, "version '" .. k .. "' has no steps" end
    end
    if not seq.versions.default then
        for _, k in ipairs(VERSION_ORDER) do
            if seq.versions[k] then seq.versions.default = seq.versions[k] break end
        end
    end
    if not seq.title or seq.title == "" then seq.title = seq.name end
    seq.desc = seq.desc or "Your sequence."
    return seq
end

-- Save a parsed sequence as one of the player's own. Returns the saved sequence.
function WF.seqSave(seq)
    for _, p in ipairs(WF.presets) do
        if p.name == seq.name then seq.name = seq.name .. " (mine)" break end
    end
    db().custom = db().custom or {}
    db().custom[seq.name] = seq
    return seq
end

function WF.seqDelete(name)
    if db().custom then db().custom[name] = nil end
end

----------------------------------------------------------------------
-- Events: reset on combat end / target change, switch version on zone or group change
----------------------------------------------------------------------
local function lastPreset()
    for _, p in ipairs(WF.allPresets()) do
        if p.name == db().last then return p end
    end
end

local function presetByName(name)
    for _, p in ipairs(WF.allPresets()) do
        if p.name == name then return p end
    end
end

-- Load (or re-load, when the zone type changed) the active rotation and every rotation that has
-- its own action-bar macro. Rotation buttons must exist before their macros are pressed, so this
-- also runs on login.
local function reloadIfContextChanged(force)
    if not WF.supported or not db() or not WF.engineGSE() then return end
    local p = lastPreset()
    if p then
        local ctx = pickVersion(toSequence(p))
        if force or not WF.seqState or WF.seqState.name ~= p.name or WF.seqState.context ~= ctx then
            local ok = WF.seqLoad(p)
            if ok and WF.refreshUI then WF.refreshUI() end
        end
    end
    for name in pairs(db().slots or {}) do
        local sp = presetByName(name)
        if sp then
            local ctx = pickVersion(toSequence(sp))
            if force or slotPending[name] or slotContext[name] ~= ctx then WF.slotLoad(sp) end
        end
    end
end
WF.seqEnsureLoaded = reloadIfContextChanged

local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_REGEN_ENABLED")
f:RegisterEvent("PLAYER_TARGET_CHANGED")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:RegisterEvent("ZONE_CHANGED_NEW_AREA")
f:RegisterEvent("GROUP_ROSTER_UPDATE")
f:RegisterEvent("CVAR_UPDATE")
f:SetScript("OnEvent", function(_, event, arg1)
    if event == "CVAR_UPDATE" then
        if tostring(arg1):lower() == "actionbuttonusekeydown" then updateKeyDown() end
        return
    end
    if not WF.supported or not db() then return end
    if event == "PLAYER_ENTERING_WORLD" then updateKeyDown() end
    if event == "PLAYER_REGEN_ENABLED" then
        updateKeyDown()
        if WF.seqPending then WF.seqLoad(WF.seqPending) end
        for _, sp in pairs(slotPending) do WF.slotLoad(sp) end
        resetSteps()
        reloadIfContextChanged()
    elseif event == "PLAYER_TARGET_CHANGED" then
        resetSteps() -- only takes effect out of combat
    elseif not InCombatLockdown() then
        reloadIfContextChanged(event == "PLAYER_ENTERING_WORLD")
    end
end)

----------------------------------------------------------------------
-- Diagnostics
----------------------------------------------------------------------
function WF.seqDiag()
    local s = WF.seqState
    WF.say(("engine: %s | loaded: %s | version: %s | steps: %s | longest press: %s"):format(
        WF.engineGSE() and "GSE-style" or "plain macro", s and s.name or "none", s and s.context or "-",
        s and s.steps or "-", s and s.longest or "-"))
    print(("  button: step=%s started=%s keydown=%s pendingup=%s"):format(tostring(btn:GetAttribute("step")),
        tostring(btn:GetAttribute("started")), tostring(btn:GetAttribute("kd")), tostring(btn:GetAttribute("pendingup"))))
    print("  last press macro text: " .. (btn:GetAttribute("macrotext") or "(none yet)"))
    for name, mname in pairs(db().slots or {}) do
        print(("  own macro '%s' -> %s, loaded version: %s"):format(mname, name, tostring(slotContext[name] or "not loaded")))
    end
end
