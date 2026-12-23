-- A fake WoW client for stress-testing QUESTright outside the game (Lua 5.1, via lupa).
-- Only proves the addon's own logic runs without Lua errors and how fast; it is not the
-- real game API, so in-game testing is still needed.

MOCK = { now = 1000, timers = {}, frames = {}, buttons = {}, events = {}, log = {}, errors = {},
         unknown = {}, prints = {}, apiStyle = "classic" }

local function logError(where, err)
    local key = where .. ": " .. tostring(err)
    MOCK.errors[key] = (MOCK.errors[key] or 0) + 1
end
function MOCK.safe(where, fn, ...)
    local args, n = { ... }, select("#", ...)
    local ok, err = xpcall(function() return fn(unpack(args, 1, n)) end, debug.traceback)
    if not ok then logError(where, err) end
    return ok
end

---------------------------------------------------------------------------
-- Frames
---------------------------------------------------------------------------
local M = {}
local meta = {}
meta.__index = function(t, k)
    local f = M[k]
    if f then return f end
    if type(k) ~= "string" or not k:match("^[A-Z]") then return nil end   -- addon's own fields
    MOCK.unknown[k] = (MOCK.unknown[k] or 0) + 1
    return function() end
end

local function newObj(kind, name, parent, template)
    local o = setmetatable({ __kind = kind, __shown = true, __scripts = {}, __text = "", __w = 100, __h = 20,
                             __parent = parent, __name = name, __template = template, __value = 0,
                             __min = 0, __max = 1, __enabled = true, __checked = false }, meta)
    if name then _G[name] = o end
    MOCK.frames[#MOCK.frames + 1] = o
    if kind == "Button" or kind == "CheckButton" then MOCK.buttons[#MOCK.buttons + 1] = o end
    return o
end
MOCK.newObj = newObj

local function fire(o, script, ...)
    local fn = o.__scripts[script]
    if fn then return MOCK.safe((o.__name or o.__kind) .. ":" .. script, fn, o, ...) end
end
MOCK.fire = fire

function M:IsObjectType(t) return self.__kind == t end
function M:GetObjectType() return self.__kind end
function M:GetName() return self.__name end
function M:GetParent() return self.__parent end
function M:SetParent(p) self.__parent = p end
function M:Show() local was = self.__shown; self.__shown = true; if not was then fire(self, "OnShow") end end
function M:Hide() local was = self.__shown; self.__shown = false; if was then fire(self, "OnHide") end end
function M:SetShown(v) if v then self:Show() else self:Hide() end end
function M:IsShown() return self.__shown end
function M:IsVisible()
    local o = self
    while o do if not o.__shown then return false end; o = o.__parent end
    return true
end
function M:SetScript(s, fn) self.__scripts[s] = fn end
function M:GetScript(s) return self.__scripts[s] end
function M:HookScript(s, fn)
    local old = self.__scripts[s]
    self.__scripts[s] = function(...) if old then old(...) end; fn(...) end
end
function M:HasScript() return true end
function M:SetText(t) self.__text = t == nil and "" or tostring(t) end
function M:SetFormattedText(f, ...) self.__text = string.format(f, ...) end
function M:GetText() return self.__text end
function M:GetNumber() return tonumber(self.__text) or 0 end
function M:GetStringWidth() return #(self.__text or "") * 6 end
function M:GetStringHeight()
    local w = self.__w > 0 and self.__w or 200
    local lines = math.max(1, math.ceil(#(self.__text or "") * 6 / w))
    for _ in (self.__text or ""):gmatch("\n") do lines = lines + 1 end
    return lines * 13
end
function M:GetUnboundedStringWidth() return self:GetStringWidth() end
function M:SetWidth(w) self.__w = w end
function M:SetHeight(h) self.__h = h end
function M:SetSize(w, h) self.__w, self.__h = w, h end
function M:GetWidth() return self.__w end
function M:GetHeight() return self.__h end
function M:GetSize() return self.__w, self.__h end
function M:GetScale() return self.__scale or 1 end
function M:SetScale(s) self.__scale = s end
function M:GetEffectiveScale() return self.__scale or 1 end
function M:GetAlpha() return self.__alpha or 1 end
function M:SetAlpha(a) self.__alpha = a end
function M:SetPoint(...) self.__point = { ... } end
function M:ClearAllPoints() self.__point = nil end
function M:GetPoint() return "CENTER", UIParent, "CENTER", 0, 0 end
function M:GetNumPoints() return self.__point and 1 or 0 end
function M:GetLeft() return 400 end
function M:GetRight() return 400 + self.__w end
function M:GetTop() return 600 end
function M:GetBottom() return 600 - self.__h end
function M:GetCenter() return 500, 400 end
function M:GetRect() return 400, 300, self.__w, self.__h end
function M:GetFrameLevel() return 1 end
function M:GetFrameStrata() return "MEDIUM" end
function M:CreateFontString(name) return newObj("FontString", name, self) end
function M:CreateTexture(name) return newObj("Texture", name, self) end
function M:CreateLine(name) return newObj("Line", name, self) end
function M:CreateAnimationGroup() return newObj("AnimationGroup", nil, self) end
function M:CreateAnimation() return newObj("Animation", nil, self) end
function M:GetFontString() self.__fs = self.__fs or newObj("FontString", nil, self); return self.__fs end
function M:GetNormalTexture() return newObj("Texture", nil, self) end
function M:GetHighlightTexture() return newObj("Texture", nil, self) end
function M:GetPushedTexture() return newObj("Texture", nil, self) end
function M:GetChecked() return self.__checked end
function M:SetChecked(v) self.__checked = v and true or false end
function M:GetValue() return self.__value end
function M:SetValue(v) self.__value = v; fire(self, "OnValueChanged", v, true) end
function M:SetMinMaxValues(a, b) self.__min, self.__max = a, b end
function M:GetMinMaxValues() return self.__min, self.__max end
function M:SetEnabled(v) self.__enabled = v and true or false end
function M:Enable() self.__enabled = true end
function M:Disable() self.__enabled = false end
function M:IsEnabled() return self.__enabled end
function M:IsMouseOver() return false end
function M:HasFocus() return false end
function M:GetCursorPosition() return 0 end
function M:IsMovable() return true end
function M:GetID() return self.__id or 0 end
function M:SetID(i) self.__id = i end
function M:GetStringHeight_() return 13 end
function M:GetMapID() return MOCK.player.map end
function M:GetCanvas() self.__canvas = self.__canvas or newObj("Frame", nil, self); return self.__canvas end
function M:IsTruncated() return false end
function M:SetAttribute(k, v) self.__attr = self.__attr or {}; self.__attr[k] = v end
function M:GetAttribute(k) return self.__attr and self.__attr[k] end
function M:GetNumLines() return 1 end
function M:GetLineHeight() return 13 end
function M:GetFont() return "Fonts\\FRIZQT__.TTF", 12, "" end
function M:GetTextColor() return 1, 1, 1, 1 end
function M:GetVertexColor() return 1, 1, 1, 1 end
function M:GetTexture() return self.__tex end
function M:SetTexture(t) self.__tex = t end
function M:GetMaxLetters() return 0 end
function M:NumLines() return self.__lines or 0 end
function M:AddLine() self.__lines = (self.__lines or 0) + 1 end
function M:AddDoubleLine() self.__lines = (self.__lines or 0) + 1 end
function M:ClearLines() self.__lines = 0 end

function M:RegisterEvent(ev)
    MOCK.events[ev] = MOCK.events[ev] or {}
    MOCK.events[ev][self] = true
end
function M:UnregisterEvent(ev) if MOCK.events[ev] then MOCK.events[ev][self] = nil end end
function M:UnregisterAllEvents() for _, set in pairs(MOCK.events) do set[self] = nil end end
function M:IsEventRegistered(ev) return MOCK.events[ev] and MOCK.events[ev][self] or false end
function M:RegisterForDrag() end
function M:RegisterForClicks() end

function CreateFrame(kind, name, parent, template)
    local o = newObj(kind, name, parent, template)
    if template and template:find("CloseButton") then o.__kind = "Button"; MOCK.buttons[#MOCK.buttons + 1] = o end
    if template and template:find("CheckButton") then o.__kind = "CheckButton"; MOCK.buttons[#MOCK.buttons + 1] = o end
    if template and template:find("Slider") then
        o.Low, o.High, o.Text = newObj("FontString", name and name .. "Low", o), newObj("FontString", name and name .. "High", o), newObj("FontString", name and name .. "Text", o)
    end
    if template and template:find("CheckButton") then o.Text = newObj("FontString", name and name .. "Text", o); o.text = o.Text end
    if template and (template:find("EditBox") or kind == "EditBox") then o.__kind = "EditBox" end
    -- frames start shown, like the game
    return o
end

UIParent = newObj("Frame", "UIParent")
UIParent.__w, UIParent.__h = 1920, 1080
Minimap = newObj("Frame", "Minimap", UIParent)
GameTooltip = newObj("GameTooltip", "GameTooltip", UIParent)
GameMenuFrame = newObj("Frame", "GameMenuFrame", UIParent)
WorldMapFrame = newObj("Frame", "WorldMapFrame", UIParent)
WorldMapFrame.__shown = false
InterfaceOptionsFrame = nil
UISpecialFrames = {}
BackdropTemplateMixin = {}
SOUNDKIT = setmetatable({}, { __index = function() return 1 end })
Enum = setmetatable({}, { __index = function() return setmetatable({}, { __index = function() return 1 end }) end })
function PlaySound() end
function HideUIPanel(f) if f then f:Hide() end end
function InterfaceOptions_AddCategory() end
Settings = nil
SlashCmdList = {}
function print(...)
    local t = {}
    for i = 1, select("#", ...) do t[#t + 1] = tostring((select(i, ...))) end
    MOCK.prints[#MOCK.prints + 1] = table.concat(t, " ")
    if #MOCK.prints > 4000 then table.remove(MOCK.prints, 1) end
end
function GetCursorPosition() return 500, 400 end
function IsShiftKeyDown() return MOCK.shift or false end
function GetTime() return MOCK.now end
function GetRealmName() return "Forever" end
function GetAddOnMetadata(_, field) if field == "Version" then return MOCK.version or "test" end end
C_AddOns = { GetAddOnMetadata = GetAddOnMetadata }

C_Timer = {}
function C_Timer.After(d, fn)
    MOCK.timers[#MOCK.timers + 1] = { at = MOCK.now + (d or 0), fn = fn }
end
function C_Timer.NewTicker(d, fn)
    local t = { cancelled = false }
    local function tick() if not t.cancelled then fn(t); C_Timer.After(d, tick) end end
    C_Timer.After(d, tick)
    function t:Cancel() self.cancelled = true end
    return t
end

---------------------------------------------------------------------------
-- World: zones laid out on a grid per continent (instance 0 = Eastern Kingdoms,
-- 1 = Kalimdor), each 3000 x 2000 yards.
---------------------------------------------------------------------------
MOCK.maps = {}
local EK, KA = 1415, 1414
local zones = {
    { 1411, "Durotar", KA }, { 1412, "Mulgore", KA }, { 1413, "The Barrens", KA }, { 1416, "Alterac Mountains", EK },
    { 1417, "Arathi Highlands", EK }, { 1418, "Badlands", EK }, { 1419, "Blasted Lands", EK }, { 1420, "Tirisfal Glades", EK },
    { 1421, "Silverpine Forest", EK }, { 1422, "Western Plaguelands", EK }, { 1423, "Eastern Plaguelands", EK },
    { 1424, "Hillsbrad Foothills", EK }, { 1425, "The Hinterlands", EK }, { 1426, "Dun Morogh", EK }, { 1427, "Searing Gorge", EK },
    { 1428, "Burning Steppes", EK }, { 1429, "Elwynn Forest", EK }, { 1430, "Deadwind Pass", EK }, { 1431, "Duskwood", EK },
    { 1432, "Loch Modan", EK }, { 1433, "Redridge Mountains", EK }, { 1434, "Stranglethorn Vale", EK }, { 1435, "Swamp of Sorrows", EK },
    { 1436, "Westfall", EK }, { 1437, "Wetlands", EK }, { 1438, "Teldrassil", KA }, { 1439, "Darkshore", KA }, { 1440, "Ashenvale", KA },
    { 1441, "Thousand Needles", KA }, { 1442, "Stonetalon Mountains", KA }, { 1443, "Desolace", KA }, { 1444, "Feralas", KA },
    { 1445, "Dustwallow Marsh", KA }, { 1446, "Tanaris", KA }, { 1447, "Azshara", KA }, { 1448, "Felwood", KA },
    { 1449, "Un'Goro Crater", KA }, { 1450, "Moonglade", KA }, { 1451, "Silithus", KA }, { 1452, "Winterspring", KA },
    { 1453, "Stormwind City", 1429 }, { 1454, "Orgrimmar", 1411 }, { 1455, "Ironforge", 1426 }, { 1456, "Thunder Bluff", 1412 },
    { 1457, "Darnassus", 1438 }, { 1458, "Undercity", 1420 },
    { 2001, "Zephras Isle", KA }, { 2002, "Riverglades", KA }, { 2003, "Shen'dralas", KA }, { 2004, "Mount Hyjal", KA },
}
MOCK.maps[947] = { name = "Azeroth", mapType = 1 }
MOCK.maps[KA] = { name = "Kalimdor", parentMapID = 947, mapType = 2, inst = 1, x0 = 0, y0 = 0, w = 40000, h = 40000 }
MOCK.maps[EK] = { name = "Eastern Kingdoms", parentMapID = 947, mapType = 2, inst = 0, x0 = 0, y0 = 0, w = 40000, h = 40000 }
local slot = { [0] = 0, [1] = 0 }
for _, z in ipairs(zones) do
    local id, name, parent = z[1], z[2], z[3]
    local p = MOCK.maps[parent]
    local inst = p and p.inst or 0
    local m = { name = name, parentMapID = parent, mapType = (parent == EK or parent == KA) and 3 or 4, inst = inst }
    if p and p.mapType == 3 then          -- a city inside a zone: a small box in its middle
        m.x0, m.y0, m.w, m.h = p.x0 + p.w * 0.4, p.y0 + p.h * 0.4, p.w * 0.2, p.h * 0.2
    else
        local s = slot[inst]; slot[inst] = s + 1
        m.x0, m.y0, m.w, m.h = (s % 6) * 3200, math.floor(s / 6) * 2200, 3000, 2000
    end
    MOCK.maps[id] = m
end
-- any other map the data uses (dungeons, Forever additions) gets a generic box
function MOCK.ensureMap(id)
    if MOCK.maps[id] then return end
    MOCK.maps[id] = { name = "Map " .. id, parentMapID = KA, mapType = 4, inst = 1000 + id, x0 = 0, y0 = 0, w = 1000, h = 1000 }
end

function CreateVector2D(x, y)
    local v = { x = x, y = y }
    function v:GetXY() return self.x, self.y end
    return v
end

MOCK.where = {}          -- party members: name -> { map, x, y, offline }
C_Map = {}
function C_Map.GetMapInfo(id)
    local m = MOCK.maps[id]
    if not m then return nil end
    return { mapID = id, name = m.name, parentMapID = m.parentMapID, mapType = m.mapType }
end
function C_Map.GetBestMapForUnit(unit)
    local i = tonumber(tostring(unit):match("^party(%d)$"))
    if i then local w = MOCK.where[MOCK.party[i] or ""] return w and not w.offline and not MOCK.inInstance and w.map or nil end
    return MOCK.player.map
end
function C_Map.GetPlayerMapPosition(map, unit)
    if unit and unit ~= "player" then
        local i = tonumber(tostring(unit):match("^party(%d)$"))
        local w = i and MOCK.where[MOCK.party[i] or ""]
        if not w or w.offline or w.map ~= map or MOCK.inInstance then return nil end
        return CreateVector2D(w.x, w.y)
    end
    if map ~= MOCK.player.map then return nil end
    return CreateVector2D(MOCK.player.x, MOCK.player.y)
end
function C_Map.GetWorldPosFromMapPos(map, pos)
    local m = MOCK.maps[map]
    if not (m and m.x0 and pos) then return nil end
    return m.inst, CreateVector2D(m.x0 + pos.x * m.w, m.y0 + pos.y * m.h)
end
function C_Map.GetFallbackWorldMapID() return 947 end
function C_Map.GetMapChildrenInfo(root)
    local out = {}
    for id, m in pairs(MOCK.maps) do
        local p, guard = m.parentMapID, 0
        while p and guard < 6 do
            if p == root then out[#out + 1] = { mapID = id, name = m.name, mapType = m.mapType, parentMapID = m.parentMapID } break end
            p = MOCK.maps[p] and MOCK.maps[p].parentMapID; guard = guard + 1
        end
    end
    return out
end
C_Map.HasUserWaypoint = function() return false end
C_Map.GetUserWaypoint = function() return nil end
C_SuperTrack = nil
C_TaxiMap = { GetAllTaxiNodes = function() return {} end }

---------------------------------------------------------------------------
-- Player and quest log
---------------------------------------------------------------------------
MOCK.player = { map = 1411, x = 0.5, y = 0.5, facing = 0, level = 1, faction = "Horde", race = "Orc",
                group = false, onTaxi = false, speed = 0, name = "Tester", guild = false }
MOCK.questLog = {}            -- { title, level, questID, complete, header, objectives = { {text, done} } }
MOCK.completed = {}           -- questID -> true
MOCK.selected = 0

function UnitLevel() return MOCK.player.level end
function UnitFactionGroup() return MOCK.player.faction, MOCK.player.faction end
-- party: MOCK.party = list of the OTHER members' names; MOCK.leader = leader's name
MOCK.party, MOCK.leader = {}, nil
-- MOCK.surnames: names show with a surname, like WoW Forever ("Alice Testson")
local function withSurname(n) if n and MOCK.surnames then return n .. " Testson" end return n end
function UnitName(u)
    if u == "npc" then return MOCK.npc or "Test NPC" end
    local i = type(u) == "string" and tonumber(u:match("^party(%d)$"))
    if i then return withSurname(MOCK.party[i]) end
    return withSurname(MOCK.player and MOCK.player.name or "Tester")
end
ERR_CHAT_PLAYER_NOT_FOUND_S = "No player named '%s' is currently playing."
MOCK.chatFilters, MOCK.systemShown = {}, {}
function ChatFrame_AddMessageEventFilter(event, fn)
    MOCK.chatFilters[event] = MOCK.chatFilters[event] or {}
    table.insert(MOCK.chatFilters[event], fn)
end
function MOCK.systemMessage(msg)
    for _, fn in ipairs(MOCK.chatFilters.CHAT_MSG_SYSTEM or {}) do
        if fn(nil, "CHAT_MSG_SYSTEM", msg) then return end
    end
    MOCK.systemShown[#MOCK.systemShown + 1] = msg
end
function UnitIsConnected(u)
    local i = type(u) == "string" and tonumber(u:match("^party(%d)$"))
    local w = i and MOCK.where[MOCK.party[i] or ""]
    return not (w and w.offline)
end
function UnitExists(u)
    if u == "player" then return true end
    local i = type(u) == "string" and tonumber(u:match("^party(%d)$"))
    return i ~= nil and MOCK.party[i] ~= nil
end
function UnitIsGroupLeader(u)
    if not MOCK.player.group then return false end
    if not UnitExists(u) then return false end
    local n = (u == "player") and MOCK.player.name or MOCK.party[tonumber(u:match("^party(%d)$"))]
    return n == MOCK.leader
end
function UnitRace() return MOCK.player.race, (MOCK.player.race:gsub(" ", "")) end
function UnitOnTaxi() return MOCK.player.onTaxi end
function GetPlayerFacing() return MOCK.player.facing end
function GetUnitSpeed() return MOCK.player.speed, 7, 7, 4.7 end
function IsInGroup() return MOCK.player.group end
function IsInRaid() return false end
function IsInGuild() return MOCK.player.guild or false end
MOCK.outbox, MOCK.invited = {}, {}
C_ChatInfo = {
    RegisterAddonMessagePrefix = function() return true end,
    SendAddonMessage = function(prefix, msg, channel, target)
        MOCK.outbox[#MOCK.outbox + 1] = { prefix = prefix, msg = msg, channel = channel, target = target }
        if #MOCK.outbox > 500 then table.remove(MOCK.outbox, 1) end
        return true
    end,
}
function InviteUnit(name) MOCK.invited[#MOCK.invited + 1] = name end
MOCK.chatOut = {}
function SendChatMessage(msg, chatType, lang, target)
    if type(msg) == "string" and msg:find("|", 1, true) then error("chat message with a | character") end
    MOCK.chatOut[#MOCK.chatOut + 1] = { msg = msg, channel = chatType, target = target }
end
function GetUnitName(u, full) local n = UnitName(u); return n end
function PromoteToLeader(u) MOCK.promoted = UnitName(u) or u end
function GetNumPartyMembers() return MOCK.player.group and 2 or 0 end
function GetNumSubgroupMembers() return MOCK.player.group and 2 or 0 end
function GetTitleText() return MOCK.dialogTitle or "" end
function IsModifierKeyDown() return MOCK.shift or MOCK.ctrl or false end
function hooksecurefunc(a, b, c)
    local t, name, fn = _G, a, b
    if type(a) == "table" then t, name, fn = a, b, c end
    local old = t[name]
    t[name] = function(...) local r = { old(...) }; fn(...); return unpack(r) end
end
-- the game's quest log title buttons: clicking one selects that quest
function QuestLogTitleButton_OnClick(self, button) if self and self.index then MOCK.selected = self.index end end
function UnitIsPlayer(u) if u == "npc" then return MOCK.npcIsPlayer or false end return u == "player" or (type(u) == "string" and u:match("^party") ~= nil) end
function IsFlying() return false end
function IsFalling() return false end

function MOCK.installQuestAPI(style)
    MOCK.apiStyle = style
    GetNumQuestLogEntries, GetQuestLogTitle, GetNumQuestLeaderBoards, GetQuestLogLeaderBoard = nil, nil, nil, nil
    C_QuestLog = { IsQuestFlaggedCompleted = function(id) return MOCK.completed[id] or false end }
    if style == "classic" then
        function GetNumQuestLogEntries() return #MOCK.questLog, #MOCK.questLog end
        function GetQuestLogTitle(i)
            local q = MOCK.questLog[i]
            if not q then return nil end
            return q.title, q.level, q.group, q.header and 1 or nil, nil, (q.failed and -1) or (q.complete and 1) or nil, nil, q.questID
        end
        function SelectQuestLogEntry(i) MOCK.selected = i end
        function SetAbandonQuest() MOCK.abandonIdx = MOCK.selected end
        function AbandonQuest()
            local q = MOCK.abandonIdx and table.remove(MOCK.questLog, MOCK.abandonIdx)
            MOCK.abandonIdx = nil
            if q then MOCK.abandoned = MOCK.abandoned or {}; MOCK.abandoned[#MOCK.abandoned + 1] = q.title; MOCK.event("QUEST_REMOVED", q.questID) end
        end
        function GetNumQuestLeaderBoards(i) local q = MOCK.questLog[i or MOCK.selected]; return q and #(q.objectives or {}) or 0 end
        function GetQuestLogLeaderBoard(j, i)
            local q = MOCK.questLog[i or MOCK.selected]
            local o = q and q.objectives and q.objectives[j]
            if not o then return nil end
            return o.text, "monster", (o.done or o.finished)
        end
        function GetQuestsCompleted() local t = {}; for k in pairs(MOCK.completed) do t[k] = true end; return t end
    else
        GetQuestsCompleted = nil
        C_QuestLog.GetNumQuestLogEntries = function() return #MOCK.questLog end
        C_QuestLog.GetInfo = function(i)
            local q = MOCK.questLog[i]
            if not q then return nil end
            return { title = q.title, level = q.level, isHeader = q.header or false, questID = q.questID, isComplete = q.complete }
        end
        C_QuestLog.GetQuestObjectives = function(id)
            for _, q in ipairs(MOCK.questLog) do
                if q.questID == id then
                    local out = {}
                    for _, o in ipairs(q.objectives or {}) do out[#out + 1] = { text = o.text, type = "monster", finished = (o.done or o.finished) and true or false, numFulfilled = (o.done or o.finished) and 1 or 0 } end
                    return out
                end
            end
            return {}
        end
        C_QuestLog.GetAllCompletedQuestIDs = function() local t = {}; for k in pairs(MOCK.completed) do t[#t + 1] = k end; return t end
        C_QuestLog.IsPushableQuest = function() return true end
        C_QuestLog.PushQuestToParty = function(id) MOCK.pushed = (MOCK.pushed or 0) + 1 end
        C_QuestLog.ReadyForTurnIn = function(id) for _, q in ipairs(MOCK.questLog) do if q.questID == id then return q.complete end end end
    end
end
function SelectQuestLogEntry(i) MOCK.selected = i end
function GetQuestLogSelection() return MOCK.selected end
function GetQuestLogPushable() return MOCK.questLog[MOCK.selected] ~= nil end
function QuestLogPushQuest() MOCK.pushed = (MOCK.pushed or 0) + 1 end
function QueryQuestsCompleted() end

---------------------------------------------------------------------------
-- Driving the addon
---------------------------------------------------------------------------
function MOCK.event(ev, ...)
    local set = MOCK.events[ev]
    if not set then return end
    for f in pairs(set) do
        local fn = f.__scripts.OnEvent
        if fn then MOCK.safe("event " .. ev, fn, f, ev, ...) end
    end
end

function MOCK.advance(sec, step)
    step = step or 0.1
    local t = 0
    while t < sec do
        MOCK.now = MOCK.now + step
        t = t + step
        -- timers
        local due, keep = {}, {}
        for _, tm in ipairs(MOCK.timers) do if tm.at <= MOCK.now then due[#due + 1] = tm else keep[#keep + 1] = tm end end
        MOCK.timers = keep
        for _, tm in ipairs(due) do MOCK.safe("timer", tm.fn) end
        -- OnUpdate on visible frames (and hidden plain Frames used as tickers)
        for _, f in ipairs(MOCK.frames) do
            local fn = f.__scripts.OnUpdate
            if fn and (f.__shown) then
                local t0 = os.clock()
                MOCK.safe((f.__name or f.__kind) .. ":OnUpdate", fn, f, step)
                local dt = os.clock() - t0
                local key = f.__name or tostring(f)
                MOCK.slow[key] = math.max(MOCK.slow[key] or 0, dt)
            end
        end
    end
end
MOCK.slow = {}

function MOCK.slash(msg)
    local fn = SlashCmdList.FOREVERQUESTING
    if fn then MOCK.safe("/fq " .. msg, fn, msg) end
end

function MOCK.clickAll(rounds)
    for _ = 1, rounds or 1 do
        local list = {}
        for _, b in ipairs(MOCK.buttons) do list[#list + 1] = b end
        for i = #list, 2, -1 do local j = math.random(i); list[i], list[j] = list[j], list[i] end
        for _, b in ipairs(list) do
            MOCK.shift = math.random() < 0.2
            fire(b, "OnEnter")
            fire(b, "OnClick", "LeftButton", false)
            fire(b, "OnLeave")
            MOCK.shift = false
        end
    end
end

function MOCK.fireAllScripts()
    for _, f in ipairs(MOCK.frames) do
        for s, fn in pairs(f.__scripts) do
            if s == "OnEnter" or s == "OnLeave" or s == "OnDragStart" or s == "OnDragStop" or s == "OnMouseWheel"
               or s == "OnTextChanged" or s == "OnEnterPressed" or s == "OnEscapePressed" or s == "OnMouseDown" or s == "OnMouseUp" then
                MOCK.safe((f.__name or f.__kind) .. ":" .. s, fn, f, s == "OnMouseWheel" and (math.random() < 0.5 and 1 or -1) or "LeftButton")
            elseif s == "OnValueChanged" then
                local v = f.__min + math.random() * (f.__max - f.__min)
                f.__value = v
                MOCK.safe((f.__name or f.__kind) .. ":" .. s, fn, f, v, true)
            end
        end
    end
end
