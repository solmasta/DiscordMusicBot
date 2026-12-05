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

local function oneLine(t)
    if type(t) == "table" then t = table.concat(t, "\n") end
    return (trim(t or ""):gsub("\n", " ;; "))
end

----------------------------------------------------------------------
-- Skip spells this character has not learned
----------------------------------------------------------------------
-- A line for a spell you have not learned yet (Primal Bite at a low level, a talent you did not
-- take) can stall the whole macro, so unlearned spells are taken out of a rotation before it is
-- loaded, and it is rebuilt as soon as you learn something. Spells on cooldown need nothing:
-- a /cast on cooldown just fails and the next line runs.
-- What this character has learned, read from the spellbook itself. Asking the game about a spell
-- by name is not enough: some clients answer for spells you have not learned yet (4.35: Lacerate
-- at a low level), so the rotation kept a spell you did not have and stopped on it. Spells the
-- spellbook lists as "not learned yet" (future spells) do not count.
local book, bookCount, bookAll -- name -> true; nil = not read yet / needs re-reading

-- 4.61: names are also matched without spaces and capitals ("Faerie Fire (Feral)" = "Faerie
-- Fire(Feral)" = "faerie fire (feral)"), in case this client spells a name a little differently.
local function norm(name) return (tostring(name):lower():gsub("%s+", "")) end

local function readBook()
    local names, n, all = {}, 0, {}
    local function add(name, isFuture)
        if name then all[#all + 1] = { name = name, future = isFuture and true or false } end
        if name and not isFuture then
            if not names[name] then n = n + 1 end
            names[name] = true
            names["~" .. norm(name)] = true
        end
    end
    -- newer clients
    if C_SpellBook and C_SpellBook.GetNumSpellBookSkillLines and C_SpellBook.GetSpellBookItemInfo then
        local okN, lines = pcall(C_SpellBook.GetNumSpellBookSkillLines)
        local bank = Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player
        local future = Enum and Enum.SpellBookItemType and Enum.SpellBookItemType.FutureSpell
        if okN and lines and bank then
            for i = 1, lines do
                local okL, info = pcall(C_SpellBook.GetSpellBookSkillLineInfo, i)
                if okL and info then
                    local first = (info.itemIndexOffset or 0) + 1
                    for idx = first, first + (info.numSpellBookItems or 0) - 1 do
                        local okI, item = pcall(C_SpellBook.GetSpellBookItemInfo, idx, bank)
                        if okI and item then add(item.name, future and item.itemType == future) end
                    end
                end
            end
        end
    end
    -- classic clients
    if n == 0 and GetNumSpellTabs and GetSpellTabInfo then
        local okT, tabs = pcall(GetNumSpellTabs)
        local bookType = BOOKTYPE_SPELL or "spell"
        for t = 1, (okT and tabs) or 0 do
            local okI, _, _, offset, count = pcall(GetSpellTabInfo, t)
            if okI and offset and count then
                for idx = offset + 1, offset + count do
                    local name
                    if GetSpellBookItemName then
                        local okN, nm = pcall(GetSpellBookItemName, idx, bookType)
                        if okN then name = nm end
                    end
                    if not name and GetSpellName then
                        local okN, nm = pcall(GetSpellName, idx, bookType)
                        if okN then name = nm end
                    end
                    local isFuture = false
                    if GetSpellBookItemInfo then
                        local okS, kind = pcall(GetSpellBookItemInfo, idx, bookType)
                        isFuture = okS and kind == "FUTURESPELL"
                    end
                    add(name, isFuture)
                end
            end
        end
    end
    bookAll = all
    return names, n
end

-- /forever spell <text>: every spellbook entry whose name contains the text, and whether the
-- addon counts it as learned (for "I have it but the rotation leaves it out").
function WF.spellbookFind(text)
    book, bookCount = readBook()
    local out, want = {}, norm(text or "")
    for _, e in ipairs(bookAll or {}) do
        if norm(e.name):find(want, 1, true) then out[#out + 1] = e end
    end
    return out, bookCount or 0
end

-- Forget the cached spellbook (learning a spell, talents, login); read again on the next check.
function WF.invalidateSpellbook() book, bookCount = nil, nil end

-- Number of spells read from the spellbook (for /forever diag); 0 = could not read it.
function WF.spellbookCount()
    if not book then book, bookCount = readBook() end
    return bookCount or 0
end

local function knows(name)
    name = trim(name)
    if name == "" or name:lower() == "null" then return true end
    -- "Faerie Fire (Feral)()": the trailing () is how Classic macros spell a name that contains
    -- brackets (otherwise "(Feral)" is read as a rank). Look the spell up without it.
    name = name:gsub("%(%)$", ""):gsub("^!", "") -- "!Prowl": the ! only means "do not toggle off"
    if not book then book, bookCount = readBook() end
    if bookCount and bookCount > 0 then
        return book[name] == true or book["~" .. norm(name)] == true
    end
    book = nil -- spellbook not readable yet (very early at login): ask the game by name instead
    local id
    if C_Spell and C_Spell.GetSpellInfo then
        local ok, info = pcall(C_Spell.GetSpellInfo, name)
        if ok and info then id = info.spellID or true else return false end
    elseif GetSpellInfo then
        local ok, n, _, _, _, _, _, sid = pcall(GetSpellInfo, name)
        if ok and n then id = sid or true else return false end
    else
        return true
    end
    if type(id) == "number" then
        local checks = { IsPlayerSpell, IsSpellKnown, C_SpellBook and C_SpellBook.IsSpellKnown }
        local any = false
        for _, fn in ipairs(checks) do
            if type(fn) == "function" then
                any = true
                local ok, yes = pcall(fn, id)
                if ok and yes then return true end
            end
        end
        if any then return false end
    end
    return true
end
WF.knowsSpell = knows -- /forever spell

-- "[a][b] Name" -> "[a][b] ", "Name"
local function splitCond(text)
    local cond = ""
    text = trim(text)
    while text:sub(1, 1) == "[" do
        local e = text:find("]", 1, true)
        if not e then break end
        cond = cond .. text:sub(1, e)
        text = trim(text:sub(e + 1))
    end
    return cond, text
end

-- Levelling fallbacks: a line with [unlearned:Spell] is kept only while you have NOT learned
-- that spell, and the marker is removed (the game would not understand it). Example:
-- "/cast [unlearned:Lacerate] Maul" fills with Maul until Lacerate is learned.
-- [learned:Spell] is the opposite: the line is kept only once you HAVE learned that spell.
local function fallbackLine(line)
    local need = line:match("%[unlearned:([^%]]+)%]")
    if need then
        if knows(need) then return nil end
        line = line:gsub("%[unlearned:[^%]]+%]", "")
    end
    local have = line:match("%[learned:([^%]]+)%]")
    if have then
        if not knows(have) then return nil end
        line = line:gsub("%[learned:[^%]]+%]", "")
    end
    if not need and not have then return line end
    line = line:gsub("%s+", " ")
    return trim(line:gsub("^(/%a+)%s*", "%1 "))
end

-- Alternatives: "Mutilate|Sinister Strike" uses the first spell you have learned (the game
-- only ever sees that one name). If none are learned the first name is returned (and skipped).
local function pickAlt(name, unknown)
    if not name:find("|", 1, true) then return name end
    if not book then book, bookCount = readBook() end
    if not (bookCount and bookCount > 0) then
        -- 4.76: spellbook not readable yet (login). The name lookups then answer "known" for every
        -- spell, so the first name could be one you have not learned (Faerie Fire (Feral)) and a
        -- castsequence would stop at it for good. Use the basic spell (the last name) until the
        -- spellbook loads; the addon rebuilds the macro then (WF.watchSpellbook).
        book = nil
        local last
        for alt in (name .. "|"):gmatch("([^|]*)|") do
            alt = trim(alt)
            if alt ~= "" then last = alt end
        end
        return last or ""
    end
    local first, missing = nil, {}
    for alt in (name .. "|"):gmatch("([^|]*)|") do
        alt = trim(alt)
        if alt ~= "" then
            first = first or alt
            if knows(alt) then
                if #missing > 0 then unknown[missing[1] .. " (using " .. alt .. ")"] = true end
                return alt
            end
            missing[#missing + 1] = alt
        end
    end
    return first or ""
end

local function filterLine(line, unknown)
    line = fallbackLine(line)
    if not line then return nil end
    local cmd, rest = line:match("^(/%a+)%s*(.*)$")
    if not cmd then return line end
    cmd = cmd:lower()
    if cmd == "/cast" then
        local keep = {}
        for clause in (rest .. ";"):gmatch("([^;]*);") do
            local cond, name = splitCond(clause)
            name = pickAlt(name, unknown)
            if name == "" or knows(name) then keep[#keep + 1] = (cond ~= "" and (cond .. " ") or "") .. name
            else unknown[(name:gsub("%(%)$", ""))] = true end
        end
        if #keep == 0 then return nil end
        return "/cast " .. table.concat(keep, "; ")
    elseif cmd == "/castsequence" then
        local cond, body = splitCond(rest)
        local reset = ""
        local r, after = body:match("^(reset=%S+)%s+(.*)$")
        if r then reset, body = r .. " ", after end
        local list, real = {}, 0
        for item in (body .. ","):gmatch("([^,]*),") do
            item = pickAlt(trim(item), unknown)
            if item ~= "" then
                if item:lower() == "null" then list[#list + 1] = item
                elseif knows(item) then list[#list + 1] = item; real = real + 1
                else unknown[(item:gsub("%(%)$", ""))] = true end
            end
        end
        if real == 0 then return nil end
        return "/castsequence " .. (cond ~= "" and (cond .. " ") or "") .. reset .. table.concat(list, ", ")
    end
    return line
end

-- Returns the text without unlearned spells, and a table of the names taken out. If none of
-- the spells are known (spell data not loaded yet at login) the text is left as it is.
-- strict: always filter, even if no spell in this text is known. Used for one block of a step
-- sequence once the whole sequence has shown that spell data is loaded (a block can hold only
-- spells you have not learned yet, e.g. Enrage + Primal Bite while levelling).
function WF.filterKnown(text, strict)
    local unknown, out, anyKnown, anySpell = {}, {}, false, false
    for line in ((text or "") .. "\n"):gmatch("(.-)\n") do
        local cmd = line:match("^%s*(/%a+)")
        if cmd and (cmd:lower() == "/cast" or cmd:lower() == "/castsequence") then anySpell = true end
        local f = filterLine(trim(line), unknown)
        if f then
            out[#out + 1] = f
            if f:match("^/cast") then anyKnown = true end
        end
    end
    if anySpell and not anyKnown and not strict then
        -- spell data not loaded yet: keep the text, but never pass a fallback marker to the game
        local raw = {}
        for line in ((text or "") .. "\n"):gmatch("(.-)\n") do
            if not line:find("[unlearned:", 1, true) then
                raw[#raw + 1] = (line:gsub("%[learned:[^%]]+%]%s*", ""):gsub("|[^,;]*", ""))
            end
        end
        return table.concat(raw, "\n"), {}
    end
    return table.concat(out, "\n"), unknown
end

-- Names of the spells in a rotation this character has not learned (for the window).
function WF.unlearnedSpells(p)
    local names, seen = {}, {}
    local seq = p.versions and p or nil
    local texts = {}
    if seq then
        for _, v in pairs(seq.versions) do
            for _, k in ipairs({ "keypress", "keyrelease", "pre", "post" }) do texts[#texts + 1] = normBlock(v[k]) end
            for _, st in ipairs(v.steps or {}) do texts[#texts + 1] = normBlock(st) end
        end
    else
        texts[1] = table.concat(p.lines or {}, "\n")
    end
    for _, t in ipairs(texts) do
        local _, unk = WF.filterKnown(t)
        for n in pairs(unk) do if not seen[n] then seen[n] = true; names[#names + 1] = n end end
    end
    table.sort(names)
    return names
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

-- The step (GSE-style) engine is always used. The old plain-macro option is gone (4.45): it only
-- rewrote your rotation macros and dropped the steps of the step rotations.
function WF.engineGSE()
    return true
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

local function compile(v, onlyKnown)
    -- Decide "spell data loaded" once for the whole sequence, then filter every block strictly:
    -- deciding it per block let a block of only unlearned spells through (4.52 audit).
    local strict = false
    if onlyKnown then
        local all = { normBlock(v.keypress), normBlock(v.keyrelease), normBlock(v.pre), normBlock(v.post) }
        for _, s in ipairs(v.steps or {}) do all[#all + 1] = normBlock(s) end
        local whole = table.concat(all, "\n")
        local kept = WF.filterKnown(whole, true)
        strict = kept:find("/cast", 1, true) ~= nil or not whole:find("/cast", 1, true)
    end
    local function f(t) return onlyKnown and (WF.filterKnown(t, strict)) or t end
    local function fseg(t) local b = f(normBlock(t)); return b ~= "" and (b .. "\n") or "" end
    local kp, kr = fseg(v.keypress), fseg(v.keyrelease)
    local pre, post = fseg(v.pre), fseg(v.post)
    local steps, longest = {}, 0
    for _, s in ipairs(v.steps or {}) do
        local body = f(normBlock(s))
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
    local _, _, _, longest = compile(v, true)
    return longest
end

-- Longest press for a single version table (used by the form editor's live meter).
function WF.seqVersionLongest(v)
    local _, _, _, longest = compile(v, true)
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
    local steps, pre, post, longest = compile(v, true)
    if #steps == 0 then steps, pre, post, longest = compile(v) end -- nothing learned: load it as written
    if longest > MAX then
        return false, ("a press can build %d characters; the limit is %d. Shorten the longest step."):format(longest, MAX)
    end
    b:Execute("macros = newtable()")
    for i, t in ipairs(steps) do b:Execute("macros[" .. i .. "] = " .. esc(t)) end
    b:Execute(("pre, post = %s, %s"):format(esc(pre), esc(post)))
    b:Execute(('fn = "%s"'):format(v.fn == "priority" and "priority" or "sequential"))
    b.wfPreset = p
    b.wfSteps = steps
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
WF.listen(f, "PLAYER_REGEN_ENABLED", "PLAYER_TARGET_CHANGED", "PLAYER_ENTERING_WORLD", "ZONE_CHANGED_NEW_AREA",
    "GROUP_ROSTER_UPDATE", "CVAR_UPDATE")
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
    if btn.wfPreset then
        local skipped = WF.unlearnedSpells(btn.wfPreset)
        print("  skipped (not learned): " .. (#skipped > 0 and table.concat(skipped, ", ") or "none"))
        print("  spells read from your spellbook: " .. WF.spellbookCount())
        for i, st in ipairs(btn.wfSteps or {}) do
            print(("  loaded step %d: %s"):format(i, (st:gsub("\n", " | "))))
        end
    end
    for name, mname in pairs(db().slots or {}) do
        print(("  own macro '%s' -> %s, loaded version: %s"):format(mname, name, tostring(slotContext[name] or "not loaded")))
    end
end
