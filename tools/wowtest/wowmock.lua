-- A stand-in for the parts of the WoW API that Forever Rotations uses, so the REAL addon code can
-- be loaded and driven outside the game (tools/wowtest/run.py). It deliberately copies the client
-- behaviours that broke the addon in game:
--   * RegisterEvent errors on events the client does not have (LEARNED_SPELL_IN_TAB)
--   * C_Spell.GetSpellInfo / GetSpellInfo / IsPlayerSpell answer "yes" even for unlearned spells;
--     only the spellbook (GetSpellTabInfo / GetSpellBookItemName) tells the truth
--   * a secure action button runs its macro only on the click that matches "cast on key down":
--     a plain "/click Button" (key up) does nothing while ActionButtonUseKeyDown is on
--   * EditMacro / CreateMacro bodies over 255 characters are reported
MOCK = { errors = {}, prints = {}, executed = {}, popups = {}, frames = {}, macros = {}, bindings = {},
    cvars = { ActionButtonUseKeyDown = "1", SpellQueueWindow = "400" }, combat = false, time = 1000,
    learned = {}, class = "DRUID", target = nil, version = "?" }

local KNOWN_EVENTS = {}
for _, e in ipairs({ "ADDON_LOADED", "PLAYER_LOGIN", "PLAYER_ENTERING_WORLD", "PLAYER_REGEN_ENABLED",
    "PLAYER_REGEN_DISABLED", "PLAYER_TARGET_CHANGED", "ZONE_CHANGED_NEW_AREA", "GROUP_ROSTER_UPDATE",
    "CVAR_UPDATE", "SPELLS_CHANGED", "UI_SCALE_CHANGED", "UNIT_AURA", "UNIT_HEALTH", "BAG_UPDATE",
    "PLAYER_TALENT_UPDATE", "CHARACTER_POINTS_CHANGED", "UPDATE_BINDINGS", "UPDATE_MACROS",
    "ACTIONBAR_SLOT_CHANGED", "UPDATE_BONUS_ACTIONBAR" }) do
    KNOWN_EVENTS[e] = true
end

local function err(msg) MOCK.errors[#MOCK.errors + 1] = msg end
MOCK.err = err
function print(...)
    local t = {}
    for i = 1, select("#", ...) do t[#t + 1] = tostring((select(i, ...))) end
    MOCK.prints[#MOCK.prints + 1] = table.concat(t, " ")
end

-- ------------------------------------------------------------------ frames
local Methods = {}
local FrameMT = { __index = function(t, k)
    local m = Methods[k]
    if m then return m end
    if type(k) == "string" and k:match("^[A-Z]") then return function() end end -- any other widget method: no-op
    return nil
end }

local function newObj(kind, name, parent, template)
    local o = { __kind = kind, __name = name, __parent = parent, __scripts = {}, __hooks = {}, __attrs = {},
        __shown = true, __w = 0, __h = 0, __events = {}, __level = 1, __strata = "MEDIUM", __template = template or "",
        __wrap = {} }
    setmetatable(o, FrameMT)
    MOCK.frames[#MOCK.frames + 1] = o
    if name and name ~= "" then _G[name] = o end
    local tpl = template or ""
    if tpl:find("BasicFrameTemplate") then
        o.TitleText = newObj("FontString", nil, o); o.TitleText.__font = "GameFontNormal"; o.TitleText.__role = "title"
        o.CloseButton = newObj("Button", nil, o); o.CloseButton.__role = "close"
    end
    if tpl:find("ScrollFrameTemplate") then o.ScrollBar = newObj("Slider", nil, o) end
    if tpl:find("CheckButton") then o.Text = newObj("FontString", nil, o) end
    return o
end
MOCK.newObj = newObj

function Methods:SetSize(w, h) self.__w, self.__h = w or 0, h or 0 end
function Methods:SetWidth(w) self.__w = w or 0 end
function Methods:SetHeight(h) self.__h = h or 0 end
function Methods:GetWidth() return self.__w end
function Methods:GetHeight() return self.__h end
function Methods:GetSize() return self.__w, self.__h end
function Methods:GetCenter() return self.__cx or 500, self.__cy or 400 end
function Methods:Show() self.__shown = true; local s = self.__scripts.OnShow; if s then s(self) end end
function Methods:Hide() local was = self.__shown; self.__shown = false; local s = self.__scripts.OnHide; if s and was then s(self) end end
function Methods:SetShown(v) if v then self:Show() else self:Hide() end end
function Methods:IsShown() return self.__shown end
function Methods:IsVisible()
    local o = self
    while o do if o.__shown == false then return false end; o = o.__parent end
    return true
end
function Methods:SetText(t) self.__text = t end
function Methods:GetText() return self.__text or "" end
function Methods:SetFormattedText(f, ...) self.__text = string.format(f, ...) end
function Methods:SetChecked(v) self.__checked = v and true or false end
function Methods:GetChecked() return self.__checked end
function Methods:SetEnabled(v) self.__enabled = v end
function Methods:IsEnabled() return self.__enabled ~= false end
function Methods:Enable() self.__enabled = true end
function Methods:Disable() self.__enabled = false end
function Methods:SetScript(name, fn) self.__scripts[name] = fn end
function Methods:GetScript(name) return self.__scripts[name] end
function Methods:HookScript(name, fn) self.__hooks[name] = self.__hooks[name] or {}; table.insert(self.__hooks[name], fn) end
function Methods:SetAttribute(k, v) self.__attrs[k] = v end
function Methods:GetAttribute(k) return self.__attrs[k] end
function Methods:GetName() return self.__name end
function Methods:GetParent() return self.__parent end
function Methods:SetParent(p) self.__parent = p end
function Methods:GetObjectType() return self.__kind end
function Methods:SetFrameLevel(l) self.__level = l end
function Methods:GetFrameLevel() return self.__level end
function Methods:SetFrameStrata(s) self.__strata = s end
function Methods:GetFrameStrata() return self.__strata end
function Methods:GetEffectiveScale() return 1 end
function Methods:GetScale() return 1 end
function Methods:GetEffectiveAlpha() return 1 end
function Methods:GetAlpha() return 1 end
-- layout is recorded (every anchor point, sizes, fonts, colours) so tools/wowtest/render.py can draw
-- the real window from the addon's own code
function Methods:SetPoint(...)
    self.__point = self.__point or { ... }
    self.__points = self.__points or {}
    table.insert(self.__points, { ... })
end
function Methods:ClearAllPoints() self.__point, self.__points = nil, nil end
function Methods:SetAllPoints(rel) self.__points = { { "ALLPOINTS", rel or self.__parent } } end
function Methods:GetPoint() local p = self.__point or {}; return p[1], p[2], p[3], p[4], p[5] end
function Methods:GetNumPoints() return self.__points and #self.__points or 0 end
function Methods:CreateTexture(name, layer) local o = newObj("Texture", name, self); o.__layer = layer; return o end
function Methods:CreateFontString(name, layer, font) local o = newObj("FontString", name, self); o.__font = font; return o end
function Methods:SetFontObject(f) self.__fontObj = f end
function Methods:SetColorTexture(r, g, b, a) self.__color = { r, g, b, a or 1 } end
function Methods:SetTexture(t) self.__tex = t end
function Methods:SetTextColor(r, g, b) self.__textColor = { r, g, b } end
function Methods:SetWordWrap(v) self.__wordwrap = v end
function Methods:SetJustifyH(v) self.__justifyH = v end
function Methods:SetJustifyV(v) self.__justifyV = v end
function Methods:SetSpacing(v) self.__spacing = v end
function Methods:SetScrollChild(c) self.__scrollChild = c; c.__scrollParent = self end
function Methods:CreateAnimationGroup() return newObj("AnimationGroup", nil, self) end
function Methods:RegisterEvent(e)
    if not KNOWN_EVENTS[e] then
        error("Frame:RegisterEvent(): Attempt to register unknown event \"" .. tostring(e) .. "\"", 2)
    end
    self.__events[e] = true
end
function Methods:UnregisterEvent(e) self.__events[e] = nil end
function Methods:UnregisterAllEvents() self.__events = {} end
function Methods:IsEventRegistered(e) return self.__events[e] == true end
function Methods:SetMultiLine() end

-- secure frames: Execute runs code in the frame's restricted environment
local function senv(self)
    if not self.__env then
        self.__env = setmetatable({ newtable = function(...) return { ... } end }, { __index = {
            table = table, math = math, string = string, tostring = tostring, tonumber = tonumber, ipairs = ipairs,
            pairs = pairs, select = select, type = type, strsub = string.sub, strlen = string.len, format = string.format,
        } })
    end
    return self.__env
end
function Methods:Execute(code)
    local f, e = loadstring(code)
    if not f then error("Execute: " .. tostring(e), 2) end
    setfenv(f, senv(self)); f()
end
local function handle(frame)
    return { GetAttribute = function(_, k) return frame.__attrs[k] end,
             SetAttribute = function(_, k, v) frame.__attrs[k] = v end,
             GetName = function() return frame.__name end }
end
function SecureHandlerWrapScript(frame, script, header, pre, post)
    frame.__wrap[script] = pre
end
function SecureHandlerExecute(frame, code) frame:Execute(code) end

local runMacro
local function stringToBoolean(s)
    s = tostring(s or ""):lower()
    return s == "1" or s == "true" or s == "yes" or s == "t"
end
function Methods:Click(button, down)
    button = button or "LeftButton"
    down = down and true or false
    if self.__template:find("SecureActionButtonTemplate") then
        local pre = self.__wrap.OnClick
        if pre then
            local f, e = loadstring("local self, button, down = ...\n" .. pre)
            if not f then err("snippet compile: " .. tostring(e)) return end
            setfenv(f, senv(self))
            local ok, e2 = pcall(f, handle(self), button, down)
            if not ok then err("snippet: " .. tostring(e2)) end
        end
        local kd = MOCK.cvars.ActionButtonUseKeyDown == "1"
        local runs = (down and kd) or ((not down) and not kd)
        if runs and self.__attrs.type == "macro" then
            local text = self.__attrs.macrotext or ""
            MOCK.executed[#MOCK.executed + 1] = { button = self.__name, text = text }
            if #text > 255 then err(("%s ran a %d-character macro (limit 255)"):format(tostring(self.__name), #text)) end
            runMacro(text, 1)
        end
        for _, h in ipairs(self.__hooks.PostClick or {}) do
            local ok, e = pcall(h, self, button, down); if not ok then err("PostClick: " .. tostring(e)) end
        end
    else
        local s = self.__scripts.OnClick
        if s then local ok, e = pcall(s, self, button, down); if not ok then err("OnClick: " .. tostring(e)) end end
        for _, h in ipairs(self.__hooks.OnClick or {}) do pcall(h, self, button, down) end
    end
end

-- run a macro body the way the game does, as far as these tests need: /click presses buttons
runMacro = function(body, depth)
    if depth > 5 then return end
    for line in ((body or "") .. "\n"):gmatch("(.-)\n") do
        local name, mb, d = line:match("^%s*/click%s+(%S+)%s*(%S*)%s*(%S*)")
        if name then
            local b = _G[name]
            if b and b.Click then b:Click(mb ~= "" and mb or "LeftButton", stringToBoolean(d))
            else err("macro clicks missing button " .. name) end
        end
    end
end
MOCK.runMacro = runMacro

function CreateFrame(kind, name, parent, template) return newObj(kind, name, parent, template) end

-- ------------------------------------------------------------------ events
function MOCK.fire(event, ...)
    for _, f in ipairs(MOCK.frames) do
        if f.__events[event] and f.__scripts.OnEvent then
            local ok, e = pcall(f.__scripts.OnEvent, f, event, ...)
            if not ok then err(event .. " handler: " .. tostring(e)) end
        end
    end
end

-- time passing: runs every shown frame's OnUpdate, 0.1 s at a time
function MOCK.update(seconds)
    for _ = 1, math.floor(seconds / 0.1 + 0.5) do
        MOCK.time = MOCK.time + 0.1
        for _, f in ipairs(MOCK.frames) do
            local s = f.__scripts.OnUpdate
            if s and f.__shown ~= false then
                local ok, e = pcall(s, f, 0.1)
                if not ok then err("OnUpdate: " .. tostring(e)) end
            end
        end
    end
end

-- ------------------------------------------------------------------ globals
UIParent = newObj("Frame", "UIParent"); UIParent:SetSize(1920, 1080)
Minimap = newObj("Frame", "Minimap", UIParent); Minimap:SetSize(140, 140)
GameTooltip = newObj("GameTooltip", "GameTooltip", UIParent)
function GameTooltip_Hide() end
ChatFontNormal = {}
RAID_CLASS_COLORS = setmetatable({}, { __index = function() return { r = 1, g = 1, b = 1 } end })
StaticPopupDialogs = {}
function StaticPopup_Show(which, a, b, data) MOCK.popups[#MOCK.popups + 1] = which; return newObj("Frame") end
UISpecialFrames = {}
tinsert, tremove = table.insert, table.remove
strmatch, strfind, strsub, strlen, strlower, strupper, format = string.match, string.find, string.sub, string.len,
    string.lower, string.upper, string.format
SlashCmdList = {}
YES, NO = "Yes", "No"
BOOKTYPE_SPELL = "spell"
function hooksecurefunc() end
function GetTime() MOCK.time = MOCK.time + 0.3; return MOCK.time end
function InCombatLockdown() return MOCK.combat end
function IsInInstance() return false, "none" end
function GetCursorPosition() return 0, 0 end
function IsShiftKeyDown() return false end
function IsControlKeyDown() return false end
function IsAltKeyDown() return false end
local CLASSNAMES = { DRUID = "Druid", ROGUE = "Rogue", HUNTER = "Hunter", WARRIOR = "Warrior", PALADIN = "Paladin",
    WARLOCK = "Warlock", SHAMAN = "Shaman", MAGE = "Mage", PRIEST = "Priest", DEATHKNIGHT = "Death Knight" }
function UnitClass() return CLASSNAMES[MOCK.class] or MOCK.class, MOCK.class end
function UnitExists(u) return u == "player" or (u == "target" and MOCK.target ~= nil) end
function UnitCanAttack(a, u) return u == "target" and MOCK.target ~= nil end
function UnitIsDead() return false end
function UnitBuff() return nil end
function UnitDebuff() return nil end
AuraUtil = { FindAuraByName = function() return nil end }
C_AddOns = { GetAddOnMetadata = function(_, field) if field == "Version" then return MOCK.version end end }

-- cvars
function GetCVar(k) return MOCK.cvars[k] end
function GetCVarBool(k) local v = MOCK.cvars[k]; return v == "1" or v == 1 or v == true end
function SetCVar(k, v)
    MOCK.cvars[k] = tostring(v == true and 1 or v == false and 0 or v)
    MOCK.fire("CVAR_UPDATE", k, MOCK.cvars[k])
    return true
end

-- spells: the name lookups "lie" (answer for anything), the spellbook tells the truth
local function spellid(name) local h = 0; for i = 1, #name do h = (h * 31 + name:byte(i)) % 100000 end; return 10000 + h end
C_Spell = { GetSpellInfo = function(name) return { name = name, spellID = spellid(tostring(name)), iconID = 136000 + spellid(tostring(name)) % 1000 } end }
function GetSpellInfo(name) return name, nil, 136000, 0, 0, 0, spellid(tostring(name)) end
function IsPlayerSpell() return true end
function IsSpellKnown() return true end
function GetNumSpellTabs() return 1 end
function GetSpellTabInfo(i) if i == 1 then return "General", nil, 0, #MOCK.learned end end
function GetSpellBookItemName(i) return MOCK.learned[i] end
function GetSpellBookItemInfo(i) if MOCK.learned[i] then return "SPELL", spellid(MOCK.learned[i]) end end

-- macros
local function checkLen(body, where) if #(body or "") > 255 then err(("%s: macro body %d characters (limit 255)"):format(where, #body)) end end
function GetNumMacros() return #MOCK.macros, 0 end
function GetMacroIndexByName(name) for i, m in ipairs(MOCK.macros) do if m.name == name then return i end end; return 0 end
function GetMacroInfo(i) local m = MOCK.macros[i]; if m then return m.name, m.icon, m.body end end
function CreateMacro(name, icon, body, per)
    if #name > 16 then err("CreateMacro: name over 16 characters: " .. name) end
    checkLen(body, "CreateMacro " .. name)
    table.insert(MOCK.macros, { name = name, icon = icon, body = body }); return #MOCK.macros
end
function EditMacro(i, name, icon, body)
    local m = MOCK.macros[i]
    if not m then err("EditMacro: no macro " .. tostring(i)) return end
    checkLen(body, "EditMacro " .. tostring(name or m.name))
    if name then m.name = name end; if icon then m.icon = icon end; if body then m.body = body end
    return i
end
function PickupMacro(i) MOCK.cursor = i end
-- action slots hold { "macro", index } (or { "spell", id }); the cursor holds a macro index
MOCK.actions = {}
-- like newer clients: for a macro, GetActionInfo gives the macro's current spell (not the macro);
-- GetActionText gives the macro's name
function GetActionInfo(slot)
    local a = MOCK.actions[slot]
    if not a then return nil end
    if a[1] == "macro" then return "macro", 90000 + a[2], "spell" end
    return a[1], a[2]
end
function GetActionText(slot)
    local a = MOCK.actions[slot]
    if a and a[1] == "macro" and MOCK.macros[a[2]] then return MOCK.macros[a[2]].name end
end
function GetCursorInfo() if MOCK.cursor then return "macro", MOCK.cursor end end
function ClearCursor() MOCK.cursor = nil end
function PlaceAction(slot)
    if MOCK.combat then err("PlaceAction in combat") return end
    if not MOCK.cursor then return end
    local old = MOCK.actions[slot]
    MOCK.actions[slot] = { "macro", MOCK.cursor }
    MOCK.cursor = (old and old[1] == "macro") and old[2] or nil
end
function MOCK.pressMacro(name)
    local i = GetMacroIndexByName(name)
    if i == 0 then err("no macro named " .. name) return end
    local body = MOCK.macros[i].body or ""
    if not body:find("/click") then
        -- a plain macro: the game runs its lines directly
        MOCK.executed[#MOCK.executed + 1] = { button = "macro:" .. name, text = body }
        if #body > 255 then err(name .. ": macro body over 255 characters") end
        return
    end
    runMacro(body, 1)
end

-- key bindings (default layout: 1-0 - = are action buttons 1-12)
local DEF = { "1", "2", "3", "4", "5", "6", "7", "8", "9", "0", "-", "=" }
for n, k in ipairs(DEF) do MOCK.bindings[k] = "ACTIONBUTTON" .. n end
function SetBinding(key, action) MOCK.bindings[key] = action; return true end
function GetBindingAction(key) return MOCK.bindings[key] or "" end
function GetBindingKey(action)
    local keys = {}
    for k, a in pairs(MOCK.bindings) do if a == action then keys[#keys + 1] = k end end
    table.sort(keys); return unpack(keys)
end
function SaveBindings() end
function GetCurrentBindingSet() return 1 end
function MOCK.pressKey(key)
    local a = MOCK.bindings[key] or ""
    local mname = a:match("^MACRO (.+)$")
    if mname then MOCK.pressMacro(mname) return "macro" end
    local bname, mb = a:match("^CLICK ([^:]+):(%S+)$")
    if bname then
        local b = _G[bname]
        if b then b:Click(mb, true); b:Click(mb, false) else err("binding clicks missing button " .. bname) end
        return "click"
    end
    return a
end

-- load an addon file like the game does: chunk(addonName, addonTable)
function MOCK.loadFile(path, ns)
    local fh = io.open(path, "r")
    if not fh then err("cannot open " .. path) return end
    local src = fh:read("*a"); fh:close()
    local f, e = loadstring(src, "@" .. path)
    if not f then err("syntax: " .. tostring(e)) return end
    local ok, e2 = xpcall(function() f("ForeverRotations", ns) end, debug.traceback)
    if not ok then err("loading " .. path .. ": " .. tostring(e2)) end
end
