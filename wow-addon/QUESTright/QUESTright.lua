-- QUESTright: a questing guide for WoW Forever.
-- Copyright (C) solmasta. Licensed under the GNU General Public License, version 3 (see LICENSE.md).
-- This program is free software: you can redistribute it and/or modify it under the terms of the
-- GPL v3 as published by the Free Software Foundation. It is distributed WITHOUT ANY WARRANTY.
-- QUESTright: waypoints for questing on Classic-style clients.
-- Uses only C_Map APIs available in Classic Era and later clients.

local ADDON = "QUESTright"
local PREFIX = "|cff33ccffFQ|r "
local ARRIVE_YARDS = 12

---------------------------------------------------------------------------
-- Other client languages: the guides and quest data use English names. On a client in
-- another language, zone names (by map ID) and quest names (by quest ID) are turned into
-- the English ones as they're read, so everything else can compare names as usual.
---------------------------------------------------------------------------
FQ_FOREIGN = (GetLocale and tostring(GetLocale()):sub(1, 2) ~= "en") or false
local C_Map = C_Map
do
    local EN = { [1411] = "Durotar", [1412] = "Mulgore", [1413] = "The Barrens", [1416] = "Alterac Mountains",
        [1417] = "Arathi Highlands", [1418] = "Badlands", [1419] = "Blasted Lands", [1420] = "Tirisfal Glades",
        [1421] = "Silverpine Forest", [1422] = "Western Plaguelands", [1423] = "Eastern Plaguelands",
        [1424] = "Hillsbrad Foothills", [1425] = "The Hinterlands", [1426] = "Dun Morogh", [1427] = "Searing Gorge",
        [1428] = "Burning Steppes", [1429] = "Elwynn Forest", [1430] = "Deadwind Pass", [1431] = "Duskwood",
        [1432] = "Loch Modan", [1433] = "Redridge Mountains", [1434] = "Stranglethorn Vale", [1435] = "Swamp of Sorrows",
        [1436] = "Westfall", [1437] = "Wetlands", [1438] = "Teldrassil", [1439] = "Darkshore", [1440] = "Ashenvale",
        [1441] = "Thousand Needles", [1442] = "Stonetalon Mountains", [1443] = "Desolace", [1444] = "Feralas",
        [1445] = "Dustwallow Marsh", [1446] = "Tanaris", [1447] = "Azshara", [1448] = "Felwood", [1449] = "Un'Goro Crater",
        [1450] = "Moonglade", [1451] = "Silithus", [1452] = "Winterspring", [1453] = "Stormwind City", [1454] = "Orgrimmar",
        [1455] = "Ironforge", [1456] = "Thunder Bluff", [1457] = "Darnassus", [1458] = "Undercity",
        [2521] = "Zephras Isle", [2548] = "Riverglades", [2652] = "Shen'dralas", [2482] = "Mount Hyjal",
        [2524] = "Darkspear Islands" }
    function FQ_ForeverMapName(id) return EN[id] end
    local real, back = C_Map, nil
    if FQ_FOREIGN and real and real.GetMapInfo then
        local function en(info, id)
            local n = info and EN[info.mapID or id]
            if not n then return info end
            local t = {}
            for k, v in pairs(info) do t[k] = v end
            t.name = n
            return t
        end
        C_Map = setmetatable({
            GetMapInfo = function(id) return en(real.GetMapInfo(id), id) end,
            GetMapChildrenInfo = real.GetMapChildrenInfo and function(...)
                local list = real.GetMapChildrenInfo(...)
                if type(list) ~= "table" then return list end
                local out = {}
                for i, k in ipairs(list) do out[i] = en(k, k.mapID) end
                return out
            end or nil,
        }, { __index = real })
    end
    -- a zone name as the client shows it (a quest log header) -> the English one
    function FQ_EnZone(name)
        if not FQ_FOREIGN or not name or not (real and real.GetMapInfo) then return name end
        if not back then
            back = {}
            for id, n in pairs(EN) do
                local info = real.GetMapInfo(id)
                if info and info.name then back[info.name] = n end
            end
        end
        return back[name] or name
    end
end
-- a quest's English name, by its ID
function FQ_EnTitle(id, title)
    if not FQ_FOREIGN or not id then return title end
    local r = QUESTRIGHT_DATA and QUESTRIGHT_DATA[id]
    return r and r[1] or title
end
-- the quest window's title
function FQ_TitleText()
    local t = GetTitleText and GetTitleText()
    if FQ_FOREIGN and GetQuestID then return FQ_EnTitle(GetQuestID(), t) end
    return t
end
local function greetTitle(i)          -- quest i an NPC offers in the greeting window
    local t = GetAvailableTitle and GetAvailableTitle(i)
    if FQ_FOREIGN and GetAvailableQuestInfo then return FQ_EnTitle((select(5, GetAvailableQuestInfo(i))), t) end
    return t
end

local db            -- saved variables
local active        -- currently targeted waypoint {map,x,y,title,questID}
local routeIndex = 0
local STAGES = { pickup = 1, ["do"] = 2, turnin = 3 }
local STAGE_NAME = { "pickup", "do", "turn-in" }
local updateHudNow  -- set once the HUD exists
local refreshHint   -- defined below; updates the hint text under the arrow

local function say(msg) print(PREFIX .. msg) end
function FQ_Version()
    local getMeta = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
    local v = tostring((getMeta and getMeta(ADDON, "Version")) or "?"):gsub("%-beta", ""):gsub("[~|]", "")
    return v
end

-- WoW Forever's own zones have map IDs above the classic ones (from Questie's Forever zone
-- table). Used when the game's map list can't find a zone by name.
local FOREVER_MAPS = { ["zephras isle"] = 2521, ["riverglades"] = 2548, ["shen'dralas"] = 2652,
                       ["mount hyjal"] = 2482, ["darkspear islands"] = 2524 }
-- names compared without case, spaces or punctuation (so ' and the curly apostrophe match)
function FQ_NameKey(n) return (tostring(n or ""):lower():gsub("[^%w]", "")) end
local FOREVER_BY_KEY = {}
for k, v in pairs(FOREVER_MAPS) do FOREVER_BY_KEY[FQ_NameKey(k)] = v end
function FQ_ForeverMap(name) return FOREVER_BY_KEY[FQ_NameKey(name)] end
function FQ_ForeverMapIds() local t = {} for _, v in pairs(FOREVER_MAPS) do t[#t + 1] = v end return t end

---------------------------------------------------------------------------
-- Quest log compatibility: newer clients use C_QuestLog, older ones the
-- global GetQuestLog* functions. Everything else goes through these three.
---------------------------------------------------------------------------
local QL = C_QuestLog

-- The game's count can leave out quests under a collapsed heading; they follow after it, so
-- look on until the entries run out (as Questie does).
-- While the whole route is checked against your log, the log is read once and kept (for this
-- frame only): FQ_HoldLog(true) ... FQ_HoldLog(false)
local heldLog
local function logCount()
    if heldLog and heldLog.at == GetTime() then return heldLog.n end
    local n = 0
    if QL and QL.GetNumQuestLogEntries then
        n = (QL.GetNumQuestLogEntries()) or 0
        if QL.GetInfo then while n < 75 and QL.GetInfo(n + 1) do n = n + 1 end end
    elseif GetNumQuestLogEntries then
        n = (GetNumQuestLogEntries()) or 0
        if GetQuestLogTitle then while n < 75 and GetQuestLogTitle(n + 1) do n = n + 1 end end
    end
    return n
end

-- A quest with nothing to do ("go and talk to X") is ready to hand in as soon as you have it, but
-- the game doesn't flag it as complete. As Questie does, go by its objectives: none = ready.
-- At once when the quest data says it's only a talk or a delivery; otherwise only after the log
-- has gone on showing none for a while (it can be empty for a moment after a loading screen).
do
    local since, had, seen = {}, {}, {}
    function FQ_NothingToDo(id, i)
        local now = GetTime()
        local c = seen[id]
        if c and now - c.at < 1 and now >= c.at then return c.v end
        c = { at = now, v = false }
        seen[id] = c
        local n
        if QL and QL.GetQuestObjectives then n = #(QL.GetQuestObjectives(id) or {})
        elseif GetNumQuestLeaderBoards then n = GetNumQuestLeaderBoards(i) or 0 end
        if n ~= 0 then
            if n then had[id] = true end
            since[id] = nil
            return false
        end
        if had[id] or (HaveQuestData and not HaveQuestData(id)) or (QL and QL.IsFailed and QL.IsFailed(id)) then return false end
        local r = QUESTRIGHT_DATA and QUESTRIGHT_DATA[id]
        local kind = r and (r[12] or "")
        since[id] = since[id] or now
        c.v = (kind and kind:find("d", 1, true) and true) or now - since[id] >= (r and 15 or 3)
        return c.v
    end
    function FQ_ForgetQuestRows(id) since[id], had[id], seen[id] = nil, nil, nil end      -- (it left your log)
end

-- returns title, level, isHeader, isComplete, questID
local function logInfo(i)
    if heldLog and heldLog.at == GetTime() and heldLog[i] then local e = heldLog[i] return e[1], e[2], e[3], e[4], e[5] end
    if QL and QL.GetInfo then
        local q = QL.GetInfo(i)
        if not q then return end
        local complete = q.isComplete
        if complete == nil and q.questID then
            if QL.ReadyForTurnIn then complete = QL.ReadyForTurnIn(q.questID)
            elseif QL.IsComplete then complete = QL.IsComplete(q.questID) end
        end
        if not complete and not q.isHeader and q.questID and q.questID > 0 then complete = FQ_NothingToDo(q.questID, i) end
        local t = q.isHeader and FQ_EnZone(q.title) or FQ_EnTitle(q.questID, q.title)
        return t, q.level, q.isHeader and true or false, complete and true or false, q.questID
    end
    if GetQuestLogTitle then
        local t, lvl, _, isHeader, _, isComplete, _, questID = GetQuestLogTitle(i)
        if FQ_FOREIGN then t = isHeader and FQ_EnZone(t) or FQ_EnTitle(questID, t) end
        local complete = isComplete == 1 or isComplete == true
        if not isComplete and not isHeader and questID and questID > 0 then complete = FQ_NothingToDo(questID, i) end
        return t, lvl, isHeader and true or false, complete and true or false, questID   -- (-1 is failed)
    end
end

FQ_LogCount = logCount
function FQ_HoldLog(on)
    heldLog = nil
    if not on then return end
    local h = { n = logCount() }
    for i = 1, h.n do h[i] = { logInfo(i) } end
    h.at = GetTime()
    heldLog = h
end

-- list of { text, kind, done, have } for the quest at log index i
local function logObjectivesAt(i, questID)
    local out = {}
    if QL and QL.GetQuestObjectives and questID then
        for _, o in ipairs(QL.GetQuestObjectives(questID) or {}) do
            out[#out + 1] = { text = o.text, kind = o.type, done = o.finished, have = o.numFulfilled }
        end
    elseif GetNumQuestLeaderBoards and GetQuestLogLeaderBoard then
        for o = 1, (GetNumQuestLeaderBoards(i) or 0) do
            local text, kind, finished = GetQuestLogLeaderBoard(o, i)
            if text then out[#out + 1] = { text = text, kind = kind, done = finished } end
        end
    end
    return out
end

---------------------------------------------------------------------------
-- Position helpers
---------------------------------------------------------------------------
local function playerWorldPos()
    local map = C_Map.GetBestMapForUnit("player")
    if not map then return end
    local pos = C_Map.GetPlayerMapPosition(map, "player")
    if not pos then return end
    local inst, world = C_Map.GetWorldPosFromMapPos(map, pos)
    return map, pos, world, inst
end

local function waypointWorldPos(wp)
    if wp.wx then return { x = wp.wx, y = wp.wy }, wp.instance end   -- a steering point already in world coords
    local instance, world = C_Map.GetWorldPosFromMapPos(wp.map, CreateVector2D(wp.x, wp.y))
    return world, instance
end

-- Returns yards, bearing (radians clockwise from north). When there is no
-- usable direction it returns nil, nil, reason so the HUD can say why.
local function vectorToWaypoint(wp)
    local _, _, me, myInstance = playerWorldPos()
    if not me then return nil, nil, "No position here (indoors or in an instance)." end
    local target, targetInstance = waypointWorldPos(wp)
    if not target then return nil, nil, "That destination has no known position." end
    if myInstance and targetInstance and myInstance ~= targetInstance then
        return nil, nil, "Other side of the world map: take a flight if a flight master flies there (open its flight map once so I learn it), or a boat, zeppelin or portal."
    end
    -- World coords: x grows north, y grows west.
    local dx, dy = target.x - me.x, target.y - me.y
    return math.sqrt(dx * dx + dy * dy), math.atan2(-dy, dx)
end
FQ_Yards = vectorToWaypoint

---------------------------------------------------------------------------
-- Arrow UI
---------------------------------------------------------------------------
local arrow = CreateFrame("Frame", "ForeverQuestingArrow", UIParent)
arrow:SetSize(64, 64)
arrow:SetPoint("TOP", UIParent, "TOP", 0, -140)
arrow:SetMovable(true)
arrow:EnableMouse(true)
arrow:RegisterForDrag("LeftButton")
arrow:SetClampedToScreen(true)
arrow:SetScript("OnDragStart", function(self) self:StartMoving() end)
arrow:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    local p, _, rp, x, y = self:GetPoint()
    db.arrowPos = { p, rp, x, y }
end)
arrow:Hide()

arrow.tex = arrow:CreateTexture(nil, "ARTWORK")
arrow.tex:SetAllPoints()
arrow.tex:SetTexture("Interface\\Minimap\\ROTATING-MINIMAPARROW")

arrow.title = arrow:CreateFontString(nil, "OVERLAY", "GameFontNormal")
arrow.title:SetPoint("TOP", arrow, "BOTTOM", 0, -2)
arrow.dist = arrow:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
arrow.dist:SetPoint("TOP", arrow.title, "BOTTOM", 0, -2)

arrow.hint = arrow:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
arrow.hint:SetPoint("TOP", arrow.dist, "BOTTOM", 0, -6)
arrow.hint:SetWidth(280)
arrow.hint:SetJustifyH("CENTER")
arrow.hint:SetTextColor(1, 0.9, 0.5)

-- Fallback for clients without Texture:SetRotation: rotate via texcoords.
local function rotateCoords(tex, angle)
    local c, s = math.cos(angle) / 2, math.sin(angle) / 2
    tex:SetTexCoord(
        0.5 - c + s, 0.5 - s - c,
        0.5 - c - s, 0.5 - s + c,
        0.5 + c + s, 0.5 + s - c,
        0.5 + c - s, 0.5 + s + c)
end

-- rel = radians clockwise from straight ahead (0 = target in front, pi/2 = to your right).
-- SetRotation turns counter-clockwise for positive values, hence the minus sign.
local function rotate(tex, rel)
    if tex.SetRotation then tex:SetRotation(-rel) else rotateCoords(tex, -rel) end
end

local bar, normAngle, applyStyle, clearActive, nextInRoute
do
---------------------------------------------------------------------------
-- Compass bar: a strip showing your heading (N/E/S/W) with a mark for the target
---------------------------------------------------------------------------
local BAR_W, BAR_H = 360, 20
local BAR_HALF = BAR_W / 2 - 8
bar = CreateFrame("Frame", "ForeverQuestingBar", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
bar:SetSize(BAR_W, BAR_H)
bar:SetPoint("TOP", UIParent, "TOP", 0, -60)
bar:SetMovable(true)
bar:EnableMouse(true)
bar:SetClampedToScreen(true)
bar:RegisterForDrag("LeftButton")
bar:SetScript("OnDragStart", function(self) if not (db.hud and db.hud.locked) then self:StartMoving() end end)
bar:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    local pt, _, rp, x, y = self:GetPoint()
    db.barPos = { pt, rp, x, y }
end)
if bar.SetBackdrop then
    bar:SetBackdrop({
        bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        edgeSize = 10, insets = { left = 3, right = 3, top = 3, bottom = 3 },
    })
    bar:SetBackdropColor(0, 0, 0, 0.65)
end
bar:Hide()

local COMPASS = { [0] = "N", "NE", "E", "SE", "S", "SW", "W", "NW" }
bar.ticks, bar.labels = {}, {}
for i = 0, 23 do
    if i % 3 == 0 then
        local fs = bar:CreateFontString(nil, "OVERLAY", i % 6 == 0 and "GameFontNormal" or "GameFontHighlightSmall")
        fs:SetText(COMPASS[i / 3])
        bar.labels[i] = fs
    else
        local t = bar:CreateTexture(nil, "ARTWORK")
        t:SetColorTexture(1, 1, 1, 0.45)
        t:SetSize(1, 6)
        bar.ticks[i] = t
    end
end

local center = bar:CreateTexture(nil, "OVERLAY")   -- your forward direction
center:SetColorTexture(1, 0.82, 0, 0.9)
center:SetSize(2, 5)
center:SetPoint("BOTTOM", bar, "BOTTOM", 0, 3)

bar.mark = bar:CreateTexture(nil, "OVERLAY")        -- the waypoint
bar.mark:SetColorTexture(1, 0.9, 0.1, 1)
bar.mark:SetSize(6, BAR_H + 8)
bar.markText = bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
bar.markText:SetPoint("BOTTOM", bar.mark, "TOP", 0, 1)

function normAngle(a) return (a + math.pi) % (2 * math.pi) - math.pi end

local function updateBar(rel, yards, note)
    if not bar:IsShown() then return end
    local face = GetPlayerFacing() or 0
    for i = 0, 23 do
        local r = normAngle(math.rad(i * 15) + face)   -- bearing of this tick relative to you
        local obj = bar.labels[i] or bar.ticks[i]
        if math.abs(r) <= math.pi / 2 then
            obj:ClearAllPoints()
            obj:SetPoint("CENTER", bar, "CENTER", r / (math.pi / 2) * BAR_HALF, 0)
            obj:Show()
        else
            obj:Hide()
        end
    end
    if not rel then
        bar.mark:Hide()
        bar.markText:ClearAllPoints()
        bar.markText:SetPoint("CENTER", bar, "CENTER", 0, 0)
        bar.markText:SetText(note or "")
        return
    end
    bar.markText:ClearAllPoints()
    bar.markText:SetPoint("BOTTOM", bar.mark, "TOP", 0, 1)
    local r = normAngle(rel)
    local off = math.abs(r) > math.pi / 2
    local x = math.max(-1, math.min(1, r / (math.pi / 2))) * BAR_HALF
    bar.mark:ClearAllPoints()
    bar.mark:SetPoint("CENTER", bar, "CENTER", x, 0)
    bar.mark:Show()
    local onTarget = math.abs(r) < 0.12
    if onTarget then bar.mark:SetColorTexture(0.2, 1, 0.4, 1)
    elseif off then bar.mark:SetColorTexture(1, 0.4, 0.2, 1)
    else bar.mark:SetColorTexture(1, 0.9, 0.1, 1) end
    local arrowTxt = off and (r > 0 and ">> " or "<< ") or ""
    local arrowTxtR = off and (r > 0 and "" or "") or ""
    bar.markText:SetText(arrowTxt .. (yards and string.format("%d yd", yards) or "") .. arrowTxtR)
end

function applyStyle()
    arrow.tex:SetShown(true)
    bar:Hide()   -- the compass bar has been removed; the arrow is the guide
end
arrow:SetScript("OnShow", applyStyle)
arrow:SetScript("OnHide", function() bar:Hide() end)

function clearActive()
    active = nil
    arrow.hint:SetText("")
    arrow:Hide()
end

function nextInRoute()
    local route = db.route
    if #route == 0 then clearActive() return false end
    routeIndex = routeIndex + 1
    -- the last step may have opened up quests that were set aside
    if routeIndex > #route and route.locked and FQ_RestoreUnlocked and not (FQ_TeamMirroring and FQ_TeamMirroring()) then
        FQ_RestoreUnlocked(true)
    end
    if routeIndex > #route then
        FQ_JustFinished = { route = route, guide = db.activeGuide, at = GetTime() }
        routeIndex = 0
        clearActive()
        if db.activeGuide and db.activeGuide.kind == "quest" then
            say("Guide complete: " .. db.activeGuide.name)
            db.activeGuide = nil
        end
        say("Route complete. Looking for what to do next...")
        if C_Timer and FQ_Replan then
            C_Timer.After(1.5, function() if routeIndex == 0 and not active then FQ_Replan(true) end end)
        end
        return false
    end
    active = route[routeIndex]
    db.routeAt = routeIndex          -- (your place, for the next login)
    arrow:Show()
    refreshHint()
    if FQ_ShowHud then FQ_ShowHud() end
    return true
end

arrow:SetScript("OnUpdate", function(self, elapsed)
    self.t = (self.t or 0) + elapsed
    if self.t < 0.03 or not active then return end
    local dt = self.t
    self.t = 0
    -- On long trips the arrow points at the flight master / landing point first.
    self.zt = (self.zt or 0) + elapsed
    if self.zt > 1 then
        self.zt = 0
        -- "do" steps placed at the game's quest marker: follow the marker (it can move, and
        -- an older route may hold a stale spot)
        if (active.stage == 2 or active.stage == 3) and active.src == "the game's quest marker" and FQ_GameQuestPos and FQ_LogQuestID
           and FQ_QuestState then
            local inLog, complete = FQ_StepState(active)
            -- the marker shows the objective area until the quest is finished, then where to hand it in
            local fits = inLog and ((active.stage == 2 and not complete) or (active.stage == 3 and complete))
            self.mt = (self.mt or 0) + 1
            if self.mStep ~= active or self.mDone ~= complete then self.mStep, self.mDone, self.mt = active, complete, 3 end
            if not fits then self.mt = 0 end
            if self.mt >= 3 then
                self.mt = 0
                local m, x, y = FQ_GameQuestPos(FQ_LogQuestID(active.key, active.qid))
                if m and x and y and (m ~= active.map or math.abs(x - active.x) > 0.002 or math.abs(y - active.y) > 0.002) then
                    active.map, active.x, active.y = m, x, y
                end
            end
        end
        if active.entrance and FQ_InArea() then
            -- you're there: plan from where you stand (or just move on if there's nothing to plan)
            if not (FQ_Replan and FQ_Replan(true)) and active and active.entrance then nextInRoute() end
            return
        end
    end
    -- goal: the step itself, or the exact spot where you talked to its NPC before
    local goal = FQ_ExactSpot(active) or active
    local target, legLabel = active, nil
    if FQ_SteerTarget then target, legLabel = FQ_SteerTarget(active) end
    if target == active then target = goal end
    -- "Do" steps: the nearest spot for an objective you haven't finished
    local spot = (target == goal and not legLabel and routeIndex > 0 and FQ_ObjectiveTarget) and FQ_ObjectiveTarget(active) or nil
    if spot then
        target = spot
        if spot.help then legLabel = "Help " .. spot.help .. (spot.need ~= "" and (" (" .. spot.need .. ")") or "")
        elseif spot.pickup then legLabel = "Pick up: " .. spot.title
        elseif spot.inside then legLabel = spot.inside .. " (way in)"
        else legLabel = (spot.title or active.title or "Objective") .. (spot.leader and (" (" .. spot.leader .. "'s spot)") or " (nearest spot)") end
    end
    local co = routeIndex > 0 and FQ_TeamStepNote and FQ_TeamStepNote(active) or nil       -- co-op: waiting for someone, or not my quest
    if co and co.label and target == goal then legLabel = legLabel or co.label end
    -- On the ground: steer round water and mountains along ground you've travelled before.
    if (target == goal or spot) and FQ_TrailSteer then target = FQ_TrailSteer(target) or target end
    local yards, bearing, why = vectorToWaypoint(target)
    if not yards then
        if spot and spot.inside and IsInInstance and IsInInstance() then
            legLabel, why = spot.title, "Inside: look for " .. ((spot.from or spot.title or "it"):match("^[^,]+"))
        end
        self.title:SetText(legLabel or active.title or "Waypoint")
        self.dist:SetText(why or "No direction available")
        self.tex:SetVertexColor(1, 0.6, 0.3)
        updateBar(nil, nil, why and ((why:find("continent") or why:find("world map")) and "other continent" or "no position") or "")
        return
    end
    -- bearing is clockwise from north; GetPlayerFacing is counter-clockwise from north,
    -- so the target relative to where you're looking is bearing + facing.
    -- Smooth swings: when the target changes within a step (next objective spot, flight
    -- leg) the arrow turns over a moment instead of jumping. A new step snaps at once.
    -- Your own turning is applied directly, so the arrow stays locked to the world.
    if self.sStep ~= active or not self.sBear then
        self.sStep, self.sBear = active, bearing
    else
        local d = normAngle(bearing - self.sBear)
        if math.abs(d) < 0.002 then self.sBear = bearing
        else self.sBear = self.sBear + d * math.min(1, dt * 14) end
    end
    bearing = self.sBear
    local shownYards = yards
    if target ~= goal and not legLabel then shownYards = (vectorToWaypoint(goal)) or yards end
    local realYards = (target == goal) and yards or (vectorToWaypoint(goal))
    local arriveAt = db.arrive or ARRIVE_YARDS
    -- At the NPC (or the spot) a quest step waits for your quest log; up close the
    -- direction swings wildly as you step around, so the arrow says you're there instead.
    local waits = routeIndex > 0 and active.key and not active.entrance and target == goal
    local here = waits and realYards and (realYards <= arriveAt or (self.here == active and realYards <= arriveAt * 1.6 + 3))
    -- a spot for an objective: a camp to work in, so you're "here" anywhere in it
    local atSpot = spot and FQ_AtSpot(spot)
    here = here or atSpot
    self.here = here and active or nil
    if FQ_ArrowTextMode() == "short" then self.hint:SetShown(not (here and active.stage ~= 2)) end
    self.title:SetText(legLabel or active.title or "Waypoint")
    if here then
        rotate(self.tex, 0)
        self.tex:SetVertexColor(0.3, 1, 0.5)
        updateBar(0, atSpot and yards or realYards)
        local npc = active.npc or (active.stage ~= 2 and FQ_LearnedNpc(active.key, active.stage, active.qid)) or nil
        if co and co.here and not spot then self.dist:SetText(co.here)
        elseif spot and spot.help then self.dist:SetText("You're with " .. spot.help .. ": give them a hand")
        elseif spot and spot.pickup then self.dist:SetText("You're here: talk to " .. spot.pickup)
        elseif active.stage == 1 then self.dist:SetText(npc and ("You're here: talk to " .. npc) or "You're here: find the quest giver")
        elseif active.stage == 3 then self.dist:SetText(npc and ("You're here: turn in to " .. npc) or "You're here: turn it in")
        elseif spot and spot.inside then self.dist:SetText("You're here: go in")
        elseif spot and spot.buy then self.dist:SetText("You're here: buy it from " .. spot.buy)
        elseif spot then self.dist:SetText("You're here: look for " .. ((spot.from or spot.title or "it"):match("^[^,]+")))
        else self.dist:SetText("You're here") end
    else
        local rel = bearing + (GetPlayerFacing() or 0)
        rotate(self.tex, rel)
        local aligned = math.abs(normAngle(rel)) < 0.17
        self.tex:SetVertexColor(aligned and 0.3 or 1, 1, aligned and 0.5 or 1)
        updateBar(rel, yards)
        self.dist:SetText(string.format("%d yd", shownYards))
    end
    if realYards and realYards <= arriveAt then
        local questStep = routeIndex > 0 and active.key and not active.entrance
        local function chime()
            if db.sound ~= false then PlaySound(SOUNDKIT and SOUNDKIT.IG_QUEST_LIST_COMPLETE or 878) end
        end
        if questStep then
            -- Quest steps finish when the quest log says so (accepted / done / turned in).
            if not active.arrived then active.arrived = true; chime() end
        elseif FQ_TeamMirroring and FQ_TeamMirroring() and routeIndex > 0 then
            if not active.arrived then active.arrived = true; chime() end   -- the leader moves the steps
        else
            chime()
            if routeIndex > 0 then
                if not nextInRoute() then return end
            else
                say("Arrived: " .. (active.title or "waypoint"))
                if FQ_EndDetour and FQ_EndDetour(active) then return end   -- back to the route
                clearActive()
            end
        end
    end
end)

end
---------------------------------------------------------------------------
-- Waypoint management
---------------------------------------------------------------------------
local function setActive(wp)
    routeIndex = 0
    active = wp
    arrow:Show()
    refreshHint()
    if FQ_ShowHud then FQ_ShowHud() end
    say(string.format("Heading to %s (%.1f, %.1f)", wp.title or "waypoint", wp.x * 100, wp.y * 100))
end
FQ_SetActive = setActive

local function hereWaypoint(x, y, title)
    local map = C_Map.GetBestMapForUnit("player")
    if not map then say("Can't determine your zone.") return end
    return { map = map, x = x / 100, y = y / 100, title = title }
end

local function questLogIndexByQuery(q)
    local num = tonumber(q)
    for i = 1, logCount() do
        local title, _, isHeader, _, questID = logInfo(i)
        if not isHeader and title then
            if (num and (num == questID or num == i)) or (not num and title:lower():find(q:lower(), 1, true)) then
                return i, title, questID
            end
        end
    end
end

---------------------------------------------------------------------------
-- Hints
-- Built from your quest log (objectives + progress), your own notes
-- (/fq hint) and other saved stops close to the current target.
---------------------------------------------------------------------------
local NEARBY_YARDS = 150

local function logIndexOf(title, qid)
    for i = 1, logCount() do
        local t, _, isHeader, _, id = logInfo(i)
        if not isHeader and t == title and (not qid or not id or id == qid) then return i, id end
    end
end
FQ_LogIndexOf = logIndexOf
local function logObjectives(title, qid)
    local i, id = logIndexOf(title, qid)
    if i then return logObjectivesAt(i, id), true end
    return {}, false
end
FQ_LogObjectives = logObjectives

-- What a quest asks and where (QUESTrightNotes.lua): by the quest ID in your log, else by name
-- (the quest that NPC gives, for names several quests share).
local function questNote(title, npc, id)
    local N = QUESTRIGHT_NOTES
    if not (N and title) then return end
    if id then return N[id], id end
    local li = FQ_LogIndexOf and FQ_LogIndexOf(title)
    if li then
        local qid = select(5, logInfo(li))
        if qid and N[qid] then return N[qid], qid end
    end
    if FQ_QuestRow then
        local _, rid = FQ_QuestRow(title, nil, npc)
        if rid and N[rid] then return N[rid], rid end
    end
end
FQ_QuestNote = questNote
local function placeText(place, x10, y10)
    return string.format("%s (%.1f, %.1f)", place ~= "" and place or "here", x10 / 10, y10 / 10)
end

local function buildHintText(wp, inGuide)      -- inGuide: under the plain-language text, which has the warning
    local flight = wp and FQ_FlightText and FQ_FlightText(wp)
    if not wp or not wp.key then
        local base = wp and wp.title or ""
        return flight and (flight .. (base ~= "" and ("\n" .. base) or "")) or base
    end
    local out = {}
    if flight then out[#out + 1] = flight end
    local caution = FQ_LevelCaution and FQ_LevelCaution(wp)
    if caution and not inGuide then out[#out + 1] = caution end
    local objs, inLog = logObjectives(wp.key, wp.qid)

    local note = questNote(wp.key, wp.stage == 1 and wp.npc or nil, wp.qid)
    if wp.stage == 1 then
        if note and note.p then
            out[#out + 1] = "|cffffd100Pick up from|r " .. note.p[1] .. " at " .. placeText(note.p[2], note.p[4], note.p[5]) .. "."
        else
            out[#out + 1] = "Pick it up at the waypoint."
        end
        if note and note.t then out[#out + 1] = "|cffffd100The quest:|r " .. note.t end
        local full = FQ_LogFullText and FQ_LogFullText()
        if full then out[#out + 1] = full end
    elseif wp.stage == 3 then
        if note and note.h then
            out[#out + 1] = "|cffffd100Hand in to|r " .. note.h[1] .. " at " .. placeText(note.h[2], note.h[4], note.h[5]) .. "."
        else
            out[#out + 1] = inLog and "Turn in at the waypoint once every objective is done." or "Turn in at the waypoint."
        end
        if inLog then
            local unfinished = false
            for _, o in ipairs(objs) do if not o.done then unfinished = true end end
            if unfinished then out[#out + 1] = "|cffff9966Objectives aren't finished yet.|r" end
        end
    end

    local L = db.learned and db.learned[wp.key]
    if L then
        if wp.stage == 1 and L.pickup and L.pickup.npc and not wp.qid then
            out[#out + 1] = "Quest giver: " .. L.pickup.npc
        elseif wp.stage == 3 and not wp.qid then
            local t = L.turnin or L.pickup
            local qf = not L.turnin and FQ_QuestieInfoByTitle and FQ_QuestieInfoByTitle(wp.key, wp.qid)
            if qf and qf.finisher and qf.finisher.npc then t = nil end   -- Questie knows the real one; shown below
            if t and t.npc then
                out[#out + 1] = "Turn in to: " .. t.npc .. (L.turnin and "" or " (assumed, same as giver)")
            end
        elseif wp.stage == 2 then
            local learnt = 0
            for _, sp in ipairs(L.spots or {}) do if not wp.qid or sp.q == wp.qid then learnt = learnt + 1 end end
            if FQ_ObjectiveGroups and #(FQ_ObjectiveGroups(wp.key, wp.qid) or {}) > 0 then
                learnt = 0      -- (the arrow goes by the quest data's spots)
            elseif learnt > 0 then
                out[#out + 1] = string.format("Learned %d spot(s) from your earlier progress.", learnt)
            elseif not (FQ_ObjectiveTarget and FQ_ObjectiveTarget(wp)) then
                out[#out + 1] = "Spot not learned yet: make progress once and I'll remember where."
            end
        end
    end

    if wp.stage == 1 and wp.npc and (wp.qid or not (L and L.pickup and L.pickup.npc == wp.npc)) then
        out[#out + 1] = "Quest giver: " .. wp.npc
    end
    local qi = FQ_QuestieInfoByTitle and FQ_QuestieInfoByTitle(wp.key, wp.qid)
    if qi then
        if wp.stage == 3 and qi.finisher and qi.finisher.npc and (wp.qid and not (note and note.h) or not wp.qid and not (L and L.turnin and L.turnin.npc)) then
            out[#out + 1] = "Turn in to: " .. qi.finisher.npc
        end
        if wp.stage == 2 and qi.description and not (note and note.t) then
            local d = table.concat(qi.description, " ")
            if #d > 0 then
                if #d > 180 then d = d:sub(1, 177) .. "..." end
                out[#out + 1] = "Objective: " .. d
            end
        end
    end
    do
        local tag = FQ_QuestTag and FQ_QuestTag(wp.qid, wp.key)
        if not tag and qi and qi.group then tag = "G" end
        local lbl = tag and FQ_TagLabel(tag, wp.key)
        if lbl then out[#out + 1] = "|cffff6666" .. lbl .. ".|r" end
    end

    if wp.stage == 2 and wp.src == "the game's quest marker" and not (FQ_ObjectiveTarget and FQ_ObjectiveTarget(wp)) and not (note and note.o) and not (FQ_GameQuestPos and FQ_LogQuestID and FQ_LogQuestID(wp.key, wp.qid) and FQ_GameQuestPos(FQ_LogQuestID(wp.key, wp.qid))) then
        out[#out + 1] = "|cffff9933Exact spot not known:|r the arrow points to the quest giver's area. Go by the quest text below."
    end
    if wp.stage == 2 and note then
        if note.t then out[#out + 1] = "|cffffd100What:|r " .. note.t end
    end
    if wp.stage == 2 then
        for i, l in ipairs(FQ_WhereLines and FQ_WhereLines(wp.key, wp.qid, note) or {}) do
            out[#out + 1] = (i == 1 and "|cffffd100Where:|r " or "            ") .. l
        end
    end
    if wp.stage == 2 and note then
        if note.o then
            local elites = {}
            for _, o in ipairs(note.o) do
                if o[7] and o[7] ~= "" then elites[#elites + 1] = o[7] end
            end
            if #elites > 0 then out[#out + 1] = "|cffff6666Elites nearby:|r " .. table.concat(elites, ", ") end
        end
        if note.h then out[#out + 1] = "|cffffd100Then:|r hand in to " .. note.h[1] .. " at " .. placeText(note.h[2], note.h[4], note.h[5]) .. "." end
    end

    local kinds = {}
    for _, o in ipairs(objs) do
        out[#out + 1] = (o.done and "|cff55ff55done|r " or "|cffffff55todo|r ") .. o.text
        if not o.done then kinds[o.kind] = true end
    end
    if kinds.monster then out[#out + 1] = "Tip: tag every mob in range and kill while moving, don't backtrack." end
    if kinds.item then out[#out + 1] = "Tip: item drops - check other mobs of the same type nearby, drop rates vary." end
    if kinds.object then out[#out + 1] = "Tip: interact with glowing/sparkling objects; look at the minimap for tracking dots." end
    if kinds.reputation then out[#out + 1] = "Tip: reputation gain - turn in related quests together." end

    local myNote = db.hints[wp.key]
    if type(myNote) == "string" and myNote ~= "" then out[#out + 1] = "|cff66ccffNote:|r " .. myNote end

    -- Other stops that can be done on the same trip.
    local here = waypointWorldPos(wp)
    local _, inst = waypointWorldPos(wp)
    if here then
        local near = {}
        for _, other in ipairs(db.stops) do
            if other.key ~= wp.key or other.stage ~= wp.stage then
                local w, i2 = waypointWorldPos(other)
                if w and i2 == inst then
                    local dx, dy = w.x - here.x, w.y - here.y
                    if math.sqrt(dx * dx + dy * dy) <= (db.nearby or NEARBY_YARDS) then
                        near[#near + 1] = other.key .. " (" .. STAGE_NAME[other.stage] .. ")"
                    end
                end
            end
        end
        if #near > 0 then out[#out + 1] = "Also nearby: " .. table.concat(near, ", ") end
    end
    return table.concat(out, "\n")
end

-- What the arrow shows under itself: "off", "short" (default) or "full" (the whole hint,
-- as the guide window shows it). Short: what's still to do, and who to talk to.
function FQ_ArrowTextMode()
    if not db then return "short" end
    return db.arrowText or (db.arrowTips == false and "off") or "short"
end
local function shortHintText(wp)
    if not wp then return "" end
    local out = {}
    if wp.key and wp.stage and db then
        local L = db.learned[wp.key]
        local row = wp.qid and QUESTRIGHT_DATA and QUESTRIGHT_DATA[wp.qid]
        local lvl = wp.level or (row and row[2]) or (L and L.level)
        local me = UnitLevel("player") or 1
        if lvl and lvl >= me + 2 then
            out[#out + 1] = string.format("%sLevel %d quest (+%d)|r", lvl >= me + 4 and "|cffff3333" or "|cffff9933", lvl, lvl - me)
        end
        local objs = logObjectives(wp.key, wp.qid)
        local todo, shown = 0, 0
        for _, o in ipairs(objs) do
            if not o.done then
                todo = todo + 1
                if wp.stage ~= 1 and shown < 3 then out[#out + 1] = o.text; shown = shown + 1 end
            end
        end
        if todo > shown and wp.stage ~= 1 then out[#out + 1] = string.format("+%d more", todo - shown) end
        local note = questNote(wp.key, wp.stage == 1 and wp.npc or nil, wp.qid)
        local where = wp.stage == 2 and FQ_WhereLines and FQ_WhereLines(wp.key, wp.qid, note)[1]
        if where then
            out[#out + 1] = where
        elseif wp.stage == 2 and note and note.t and (todo == 0 or wp.src) then
            out[#out + 1] = note.t
        end
        if wp.stage == 1 then
            local npc = wp.npc or FQ_LearnedNpc(wp.key, 1, wp.qid) or (note and note.p and note.p[1])
            local full = FQ_LogFullText and FQ_LogFullText()
            if full then out[#out + 1] = full end
            if npc then out[#out + 1] = "From " .. npc .. ((note and note.p) and (" at " .. placeText(note.p[2], note.p[4], note.p[5])) or "") end
        elseif wp.stage == 3 and todo == 0 then
            local t = L and not wp.qid and L.turnin or nil
            local qi = FQ_QuestieInfoByTitle and FQ_QuestieInfoByTitle(wp.key, wp.qid)
            local npc = (t and t.npc) or wp.npc or (qi and qi.finisher and qi.finisher.npc)
            if note and note.h then npc = note.h[1] .. " at " .. placeText(note.h[2], note.h[4], note.h[5]) end
            if npc then out[#out + 1] = "Turn in to " .. npc end
        end
        local qi = FQ_QuestieInfoByTitle and FQ_QuestieInfoByTitle(wp.key, wp.qid)
        if qi and qi.group then out[#out + 1] = "|cffff6666Group quest|r" end
    end
    return table.concat(out, "\n")
end
FQ_HintTextFor = buildHintText
FQ_ShortHintFor = shortHintText
function FQ_ArrowHintText(wp)
    local mode = FQ_ArrowTextMode()
    if not wp or mode == "off" then return "" end
    if mode == "full" then return buildHintText(wp) end
    return shortHintText(wp)
end

-- Name / distance / tips shown or not, and the arrow's text size
function FQ_ApplyArrowText()
    if not db then return end
    local mode = FQ_ArrowTextMode()
    local showName, showDist = db.arrowName ~= false, db.arrowDist ~= false
    local sc = db.arrowTextScale or 1
    local function font(fs, obj)
        local f = _G[obj]
        if not (f and f.GetFont) then return end
        local path, size, flags = f:GetFont()
        if path and size and fs.SetFont then fs:SetFont(path, size * sc, flags) end
    end
    font(arrow.title, "GameFontNormal"); font(arrow.dist, "GameFontHighlightSmall"); font(arrow.hint, "GameFontNormalSmall")
    arrow.title:SetShown(showName)
    arrow.dist:SetShown(showDist)
    arrow.hint:SetShown(mode ~= "off")
    arrow.hint:SetWidth(mode == "full" and 280 or 220)
    -- close up the gaps left by hidden lines
    arrow.dist:ClearAllPoints()
    if showName then arrow.dist:SetPoint("TOP", arrow.title, "BOTTOM", 0, -2)
    else arrow.dist:SetPoint("TOP", arrow, "BOTTOM", 0, -2) end
    arrow.hint:ClearAllPoints()
    if showDist then arrow.hint:SetPoint("TOP", arrow.dist, "BOTTOM", 0, -4)
    elseif showName then arrow.hint:SetPoint("TOP", arrow.title, "BOTTOM", 0, -4)
    else arrow.hint:SetPoint("TOP", arrow, "BOTTOM", 0, -4) end
    if refreshHint then refreshHint() end
end

function refreshHint()
    arrow.hint:SetText(active and FQ_ArrowHintText(active) or "")
    if db and db.hud then updateHudNow() end
end

local hud, legYards, fmtYards, applyHud, applyMinimapButton
do
---------------------------------------------------------------------------
-- HUD: route progress, upcoming stops, distance left, objectives and hints
---------------------------------------------------------------------------
local HUD_LINES = 6
hud = CreateFrame("Frame", "ForeverQuestingHUD", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
hud:SetSize(340, 60)
hud:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -40, -220)
hud:SetMovable(true)
hud:EnableMouse(true)
hud:SetClampedToScreen(true)
hud:RegisterForDrag("LeftButton")
if hud.SetBackdrop then
    hud:SetBackdrop({
        bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
        edgeSize = 12, insets = { left = 3, right = 3, top = 3, bottom = 3 },
    })
    hud:SetBackdropColor(0, 0, 0, 0.8)
end
hud:SetScript("OnDragStart", function(self) if not db.hud.locked then self:StartMoving() end end)
hud:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    local pt, _, rp, x, y = self:GetPoint()
    db.hud.pos = { pt, rp, x, y }
end)

hud.title = hud:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
hud.title:SetPoint("TOPLEFT", 10, -8)
hud.progress = hud:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
hud.progress:SetPoint("TOPRIGHT", -10, -9)
hud.lines = {}
for i = 1, HUD_LINES do
    local fs = hud:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    fs:SetJustifyH("LEFT")
    fs:SetWidth(320)
    fs:SetPoint("TOPLEFT", 10, -10 - i * 17)
    hud.lines[i] = fs
end
hud.hint = hud:CreateFontString(nil, "OVERLAY", "GameFontNormal")
hud.hint:SetJustifyH("LEFT")
hud.hint:SetWidth(320)
hud.hint:SetTextColor(1, 0.9, 0.5)

function legYards(a, b)
    local wa, ia = waypointWorldPos(a)
    local wb, ib = waypointWorldPos(b)
    if not wa or not wb or ia ~= ib then return nil end
    return math.sqrt((wa.x - wb.x) ^ 2 + (wa.y - wb.y) ^ 2)
end

function fmtYards(y)
    if not y then return "?" end
    if y >= 10000 then return string.format("%.1fk yd", y / 1000) end
    return string.format("%d yd", y)      -- (the same number as the arrow)
end

local function updateHud()
    if not db or not hud:IsShown() then return end
    hud.title:SetText("QUESTright" .. (db.area and ("  |cff66ccff" .. db.area .. "|r") or ""))
    local lines = {}
    local route = db.route

    if routeIndex > 0 and route[routeIndex] then
        -- total yards left: me -> current -> remaining stops
        local toCur = vectorToWaypoint(route[routeIndex])
        local left = toCur or 0
        for i = routeIndex, #route - 1 do left = left + (legYards(route[i], route[i + 1]) or 0) end
        hud.progress:SetText(string.format("%d/%d  |  %s left", routeIndex, #route, fmtYards(left)))

        local first = math.max(1, math.min(routeIndex, #route - HUD_LINES + 1))
        for i = first, math.min(#route, first + HUD_LINES - 1) do
            local wp = route[i]
            local d
            if i == routeIndex then d = toCur
            elseif i > routeIndex then d = legYards(route[i - 1], wp) end
            local color = i < routeIndex and "|cff777777" or (i == routeIndex and "|cff33ff99>> " or "|cffffffff")
            lines[#lines + 1] = string.format("%s%d. %s|r%s", color, i, wp.title or "stop",
                d and ("  |cffaaaaaa" .. fmtYards(d) .. "|r") or "")
        end
    elseif active then
        hud.progress:SetText("single waypoint")
        lines[1] = "|cff33ff99>> " .. (active.title or "Waypoint") .. "|r  |cffaaaaaa" ..
            fmtYards((vectorToWaypoint(active))) .. "|r"
    else
        hud.progress:SetText("idle")
        lines[1] = "|cffaaaaaaNo destination. Open the guide, set a map pin, or use /way x y.|r"
    end

    for i = 1, HUD_LINES do hud.lines[i]:SetText(lines[i] or "") end

    local top = -10 - (#lines + 1) * 17 - 4
    hud.hint:ClearAllPoints()
    hud.hint:SetPoint("TOPLEFT", 10, top)
    local hint = active and buildHintText(active) or ""
    if active and FQ_DescribeStep then
        hint = "|cffffffff" .. FQ_DescribeStep(active, true) .. "|r" .. (hint ~= "" and ("\n\n" .. hint) or "")
    end
    if active then
        local y, _, why = vectorToWaypoint(active)
        if not y and why then hint = "|cffff9966" .. why .. "|r" .. (hint ~= "" and ("\n" .. hint) or "") end
    end
    hud.hint:SetText(hint)
    hud:SetHeight(-top + hud.hint:GetStringHeight() + 12)
end

hud:SetScript("OnUpdate", function(self, elapsed)
    self.t = (self.t or 0) + elapsed
    if self.t < 0.5 then return end
    self.t = 0
    updateHud()
end)

updateHudNow = function() updateHud() end

-- Whenever there is a destination, make sure ONE info panel is up: the guide window,
-- or the compact HUD if that's the one the player chose. Never both.
function FQ_ShowHud()
    if not db or db.autoHud == false then return end
    if FQ_GuideShown and FQ_GuideShown() then return end
    if FQ_OpenGuide then FQ_OpenGuide() end
end

function applyHud()
    local c = db.hud
    c.shown = false          -- the compact view was removed; only the guide panel is used
    hud:SetShown(false)
    if c.pos then
        hud:ClearAllPoints()
        hud:SetPoint(c.pos[1], UIParent, c.pos[2], c.pos[3], c.pos[4])
    end
    -- The HUD carries the hint text, so keep the arrow compact when it's shown.
    arrow.hint:SetShown(FQ_ArrowTextMode() ~= "off")
    if c.shown and FQ_HideGuide then FQ_HideGuide() end
    updateHud()
end
FQ_ApplyHud = applyHud

---------------------------------------------------------------------------
-- Minimap button: left-click toggles the HUD, right-click cycles the guide style,
-- drag to move it around the minimap edge.
---------------------------------------------------------------------------
local mmButton = CreateFrame("Button", "ForeverQuestingMinimapButton", Minimap)
mmButton:SetSize(31, 31)
mmButton:SetFrameStrata("MEDIUM")
mmButton:SetFrameLevel(8)
mmButton:RegisterForClicks("LeftButtonUp", "RightButtonUp")
mmButton:RegisterForDrag("LeftButton")
mmButton:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

mmButton.icon = mmButton:CreateTexture(nil, "BACKGROUND")
mmButton.icon:SetTexture("Interface\\Icons\\INV_Misc_Map_01")
mmButton.icon:SetSize(20, 20)
mmButton.icon:SetPoint("CENTER", 0, 1)
mmButton.border = mmButton:CreateTexture(nil, "OVERLAY")
mmButton.border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
mmButton.border:SetSize(54, 54)
mmButton.border:SetPoint("TOPLEFT")

local function placeMinimapButton()
    local angle = math.rad(db.minimap.angle or 225)
    local radius = Minimap:GetWidth() / 2 + 5
    mmButton:ClearAllPoints()
    mmButton:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * radius, math.sin(angle) * radius)
end

function applyMinimapButton()
    placeMinimapButton()
    mmButton:SetShown(not db.minimap.hide)
end

mmButton:SetScript("OnDragStart", function(self)
    self:SetScript("OnUpdate", function()
        local mx, my = Minimap:GetCenter()
        local cx, cy = GetCursorPosition()
        local scale = Minimap:GetEffectiveScale()
        db.minimap.angle = math.deg(math.atan2(cy / scale - my, cx / scale - mx))
        placeMinimapButton()
    end)
end)
mmButton:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)

mmButton:SetScript("OnClick", function(_, button)
    if button == "RightButton" then
        if FQ_ToggleOptions then FQ_ToggleOptions() end
    else
        if FQ_ToggleGuide then FQ_ToggleGuide() end
    end
end)

mmButton:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    GameTooltip:AddLine("QUESTright")
    GameTooltip:AddLine("Left-click: open the guide", 1, 1, 1)
    GameTooltip:AddLine("Right-click: settings", 1, 1, 1)
    GameTooltip:AddLine("Drag: move button", 0.7, 0.7, 0.7)
    if db.area then GameTooltip:AddLine("Area: " .. db.area, 0.4, 0.8, 1) end
    GameTooltip:Show()
end)
mmButton:SetScript("OnLeave", function() GameTooltip:Hide() end)

end
local usage, handlers, dist, lastTurnin, pendingGiver, learnedEntry, hereMapPos, recordPoint, scanLog, ZONES, planLevel, gameQuestPos, actionFor, makePanel, mkButton, mkText, guide, guideUpdate
do
---------------------------------------------------------------------------
-- Slash commands
---------------------------------------------------------------------------
function usage()
    say("commands:")
    print("  /fq way <x> <y> [title]   waypoint in current zone (coords 0-100)")
    print("  /fq pin                   waypoint at your current position")
    print("  /fq done [sync]           read your finished quests from the game;  /fq done <quest> / undone <quest> by hand")
    print("  /fq team                  Team up window: your party follows the leader's area and guide")
    print("  /fq team follow [off]     follow the party leader again (or stop following)")
    print("  /fq team lead <name>      party leader: give the lead to someone in the party with QUESTright")
    print("  /fq team share            share your guide in party chat (party members with QUESTright get Join)")
    print("  /fq team test             check that QUESTright can reach your party members (and how)")
    print("  /fq team debug            show every QUESTright team message sent and received")
    print("  /fq team log [clear]      Team log window: every Team up message, to copy (or clear it)")
    print("  /fq team tell             whisper party members without QUESTright where to get it")
    print("  /fq team link <url>       the download link 'Tell others' sends")
    print("  /fq share                 open the Share window (also the Share button on the guide)")
    print("  /fq share <quest>|all     send a quest, or your whole log, to your party")
    print("  /fq stop <pickup|do|turnin> <quest> <x> <y>   save a quest stop")
    print("  /fq quest <quest> <x> <y> shortcut for a 'do' stop, then go there")
    print("  /fq plan                  build the optimal order for all saved stops")
    print("  /fq go <quest>            head to a quest's saved stop")
    print("  /fq point <quest>         guide to a quest in your log (same as clicking it in the quest log)")
    print("  /fq summary               what you got done this session")
    print("  /fq mode [solo|coop]      how you quest: solo, or co-op with your party")
    print("  /fq cleanup [all]         clean up your quest log: abandon quests you don't need (all: every quest)")
    print("  /fq group [on|off]        include group (elite) quests on your route")
    print("  /fq dungeons [on|off]     include dungeon quests on your route")
    print("  /fq list                  show saved quest waypoints and route")
    print("  /fq add <x> <y> [title]   append a stop to your route")
    print("  /fq route / next / prev   start, advance or rewind the route")
    print("  /fq clearroute | clear    wipe the route | hide the arrow")
    print("  /fq hint <quest> | <note> save your own tip;  /fq hint <quest> shows hints")
    print("  /fq forget <quest>        remove a quest's saved stops")
    print("  /fq learned [filter]      what I've learned;  /fq want <quest> queues a learned pickup")
    print("  /fq auto [on|off]         use learned data for stops automatically;  /fq unlearn <quest>")
    print("  /fq area [level N]        list areas for your level;  /fq area <n|name> picks one;  off clears")
    print("  /fq entrance here|<x> <y> save where to start in that area")
    print("  /fq minimap [show|hide]   toggle the minimap button")
    print("  /way [zone] x y [name]    guide to any spot;  /fq goto opens the waypoint window")
    print("  /fq guides                leveling paths and imported quest guides")
    print("  /fq questie               show whether Questie's quest data is connected")
    print("  /fq suggest [on|off]      suggest new quests to pick up in your chosen area/dungeon")
    print("  /fq flight                how many of your flight paths I know")
    print("  /fq why                   where the current step's location came from (for bug reports)")
    print("  /fq options               open the settings panel (also: shift-click the minimap button)")
    print("  /fq reset                 reset arrow position")
end

handlers = {}

function handlers.way(args)
    local x, y, title = args:match("^([%d%.]+)[%s,]+([%d%.]+)%s*(.*)$")
    if not x then usage() return end
    local wp = hereWaypoint(tonumber(x), tonumber(y), title ~= "" and title or "Waypoint")
    if wp then setActive(wp) end
end

function handlers.pin()
    local map, pos = playerWorldPos()
    if not map then say("Can't determine your position.") return end
    setActive({ map = map, x = pos.x, y = pos.y, title = "Pinned spot" })
end


local function addStop(stageName, query, x, y)
    local stage = STAGES[stageName]
    if not stage then say("Stage must be pickup, do or turnin.") return end
    local idx, title, questID = questLogIndexByQuery(query)
    -- Pickup stops are for quests not yet in the log: use the typed name.
    if not idx then
        if stage ~= 1 then say("No quest in your log matches '" .. query .. "'.") return end
        title = query
    end
    local wp = hereWaypoint(tonumber(x), tonumber(y), title)
    if not wp then return end
    wp.stage, wp.key, wp.questID = stage, title, questID
    -- One stop per quest per stage.
    for i = #db.stops, 1, -1 do
        if db.stops[i].key == wp.key and db.stops[i].stage == stage then table.remove(db.stops, i) end
    end
    table.insert(db.stops, wp)
    say(string.format("Saved %s stop for %s.", STAGE_NAME[stage], title))
    return wp
end

-- /fq quest <quest> <x> <y>  : objective location (stage "do")
function handlers.quest(args)
    local q, x, y = args:match("^(.-)%s+([%d%.]+)[%s,]+([%d%.]+)$")
    if not q or q == "" then usage() return end
    local wp = addStop("do", q, x, y)
    if wp then setActive(wp) end
end

-- /fq stop <pickup|do|turnin> <quest> <x> <y>
function handlers.stop(args)
    local st, q, x, y = args:match("^(%S+)%s+(.-)%s+([%d%.]+)[%s,]+([%d%.]+)$")
    if not st or q == "" then usage() return end
    addStop(st:lower(), q, x, y)
end

function handlers.go(args)
    for _, wp in ipairs(db.stops) do
        if wp.key:lower():find(args:lower(), 1, true) then setActive(wp) return end
    end
    say("No saved stop for that quest.")
end

function handlers.list()
    local any
    for _, wp in ipairs(db.stops) do
        any = true
        print(string.format("  %s [%s] (%.1f, %.1f)", wp.key, STAGE_NAME[wp.stage], wp.x * 100, wp.y * 100))
    end
    for i, wp in ipairs(db.route) do
        any = true
        print(string.format("  route %d: %s  (%.1f, %.1f)", i, wp.title or "stop", wp.x * 100, wp.y * 100))
    end
    if not any then say("Nothing saved yet.") end
end

---------------------------------------------------------------------------
-- Route optimizer
-- Orders quest stops to minimise travel while keeping, for every quest,
-- pickup -> objective -> turn-in. Nearest-neighbour start, then 2-opt/or-opt
-- improvement that rejects any move breaking that ordering.
---------------------------------------------------------------------------
local FAR = 1e6  -- cost between different continents/instances

function dist(a, b)
    if a.instance ~= b.instance then return FAR end
    local dx, dy = a.wx - b.wx, a.wy - b.wy
    return math.sqrt(dx * dx + dy * dy)
end

local function validOrder(seq)
    local seen = {}
    for _, st in ipairs(seq) do
        for lower = 1, st.stage - 1 do
            if st.needs[lower] and not seen[st.key .. lower] then return false end
        end
        seen[st.key .. st.stage] = true
    end
    return true
end

local function pathLength(start, seq)
    local total, prev = 0, start
    for _, st in ipairs(seq) do total = total + dist(prev, st); prev = st end
    return total
end

local function questState(title)
    -- returns inLog, isComplete
    for i = 1, logCount() do
        local t, _, isHeader, isComplete = logInfo(i)
        if not isHeader and t == title then return true, isComplete end
    end
    return false, false
end
FQ_QuestState = questState
-- The same for a guide step. Several quests can share a name (The People's Militia is three in
-- a row): those steps carry the quest's ID, and only that quest in your log counts.
function FQ_StepState(step)
    local qid = step.qid
    if not qid then return questState(step.key) end
    local D = QUESTRIGHT_DATA or {}
    for i = 1, logCount() do
        local t, _, isHeader, isComplete, id = logInfo(i)
        if not isHeader and (id == qid or (t == step.key and not (id and D[id]))) then return true, isComplete end
    end
    return false, false
end

-- Completed quests: the game remembers every quest this character has finished. Read that
-- list, match the IDs to quest names in our data, and remember them as done so they are
-- never suggested or put in a route.
local lastSync = 0
function FQ_SyncCompleted(force)
    if not db then return 0 end
    local now = GetTime and GetTime() or 0
    if not force and lastSync > 0 and now - lastSync < 30 then return 0 end
    lastSync = now
    local D = QUESTRIGHT_DATA
    local ids = {}
    local ok, res = false, nil
    if C_QuestLog and C_QuestLog.GetAllCompletedQuestIDs then
        ok, res = pcall(C_QuestLog.GetAllCompletedQuestIDs)
        if ok and type(res) == "table" then for _, id in ipairs(res) do ids[id] = true end end
    end
    if not next(ids) and GetQuestsCompleted then
        ok, res = pcall(GetQuestsCompleted)
        if ok and type(res) == "table" then for id, v in pairs(res) do if v then ids[id] = true end end end
    end
    local flagged = (C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted) or IsQuestFlaggedCompleted
    if not next(ids) and flagged and D then
        for id in pairs(D) do
            local ok2, v = pcall(flagged, id)
            if ok2 and v then ids[id] = true end
        end
    end
    local added, names = 0, {}
    if D then
        for id in pairs(ids) do
            local r = D[id]
            if r and r[1] and not (db.doneIds and db.doneIds[id]) then names[r[1]] = true end
        end
    end
    db.doneIds = db.doneIds or {}
    for id in pairs(ids) do db.doneIds[id] = true end
    for n in pairs(names) do
        if not db.done[n] and FQ_AllDone(n) then db.done[n] = true; added = added + 1 end
    end
    -- (before 0.9.80 one part of a chain with one name counted as all of it)
    if next(ids) then
        for n in pairs(db.done) do if not FQ_AllDone(n) then db.done[n] = nil end end
    end
    return added
end

---------------------------------------------------------------------------
-- Learning: remember quest data from your quest log and from play
--  * quest log scan  -> level, zone, objectives
--  * quest dialogs   -> giver / turn-in NPC and where they stand
--  * objective gains -> hotspots where kills/items actually happened
---------------------------------------------------------------------------
local MERGE_YARDS = 40
local MAX_SPOTS = 12
local snapshot       -- title -> { progress = {...} } from the previous scan
-- (declared above)
-- (declared above)

function learnedEntry(title)
    local e = db.learned[title]
    if not e then e = { spots = {} }; db.learned[title] = e end
    e.spots = e.spots or {}
    return e
end

function hereMapPos()
    local map, pos = playerWorldPos()
    if map then return map, pos.x, pos.y end
end

function recordPoint(title, field, npc, map, x, y)
    if not (title and title ~= "" and map) then return end
    learnedEntry(title)[field] = { map = map, x = x, y = y, npc = npc }
end

-- Where you (or another of your characters) actually stood talking to this step's NPC.
-- Quest data gives one spot per NPC, rounded and sometimes a few yards off; a place you
-- really picked up or turned in the quest is better, if it's near the data's spot.
-- Who to talk to for a pickup (stage 1) or hand-in (3), from your own play. Where several quests
-- share the name, the quest data for this one: you may have learned another part's NPC.
function FQ_LearnedNpc(title, stage, qid)
    local r = qid and QUESTRIGHT_DATA and QUESTRIGHT_DATA[qid]
    local who = r and r[stage == 1 and 5 or 6]
    if who and who ~= "" then return who end
    local L = not qid and title and db and db.learned and db.learned[title]
    local e = L and (stage == 1 and L.pickup or stage ~= 1 and (L.turnin or L.pickup))
    return e and e.npc or nil
end
local EXACT_NEAR = 150
local exactCache = setmetatable({}, { __mode = "k" })
function FQ_ExactSpot(step)
    if not (step and step.key and db and db.learned) or step.entrance then return end
    local L = db.learned[step.key]
    if step.qid and L then
        local e = L[step.stage == 1 and "pickup" or "turnin"]
        if not (e and e.npc and step.npc and e.npc == step.npc) then return end
    end
    local p = L and ((step.stage == 1 and L.pickup) or (step.stage == 3 and L.turnin))
    if not (p and p.map and p.x) then return end
    if p.map == step.map and math.abs(p.x - step.x) < 1e-4 and math.abs(p.y - step.y) < 1e-4 then return end
    local d = legYards(p, step)
    if not d or d > EXACT_NEAR then return end
    local e = exactCache[step]
    if not e then e = {}; exactCache[step] = e end
    e.map, e.x, e.y, e.title, e.key, e.stage = p.map, p.x, p.y, step.title, step.key, step.stage
    return e
end

-- (q: the quest's ID, where several quests share the name)
local function recordSpot(title, obj, qid)
    local map, x, y = hereMapPos()
    if not map then return end
    local e = learnedEntry(title)
    if not (qid and FQ_SharedName(title)) then qid = nil end
    if qid then
        -- (before 0.9.81 it wasn't noted which part a spot was for: those are no use)
        for i = #e.spots, 1, -1 do if not e.spots[i].q then table.remove(e.spots, i) end end
    end
    for _, sp in ipairs(e.spots) do
        if sp.map == map and sp.obj == obj and sp.q == qid then
            local d = legYards(sp, { map = map, x = x, y = y })
            if d and d <= MERGE_YARDS then
                sp.x = (sp.x * sp.n + x) / (sp.n + 1)
                sp.y = (sp.y * sp.n + y) / (sp.n + 1)
                sp.n = sp.n + 1
                return
            end
        end
    end
    if #e.spots >= MAX_SPOTS then
        table.sort(e.spots, function(a, b) return a.n > b.n end)
        table.remove(e.spots)
    end
    e.spots[#e.spots + 1] = { map = map, x = x, y = y, n = 1, obj = obj, q = qid }
end

-- Around a loading screen the log can be empty or show wrong progress for a moment. Nothing
-- is read from it then: a step must never be skipped, or a spot learned, because of that.
local settleUntil, lastRemoved, emptySince = 0, -100, nil
function FQ_LogSettle(secs) settleUntil = GetTime() + secs end
function FQ_LogRemoved() lastRemoved = GetTime() end
function FQ_LogTrusted()
    local now = GetTime()
    if now < settleUntil then return false end
    -- quests a moment ago, now none, and the game didn't say any was removed
    if snapshot and next(snapshot) and logCount() == 0 and now - lastRemoved > 5 then
        emptySince = emptySince or now
        return now - emptySince > 15
    end
    emptySince = nil
    return true
end

function FQ_LogRead() return logCount() > 0 end

-- Read the whole log. With record=true, any objective that gained progress
-- since the last scan counts as a hotspot at your current position.
function scanLog(record)
    local new, zone = {}, nil
    local newlyComplete = false
    for i = 1, logCount() do
        local title, level, isHeader, isComplete, questID = logInfo(i)
        if isHeader then
            zone = title
        elseif title then
            local e = learnedEntry(title)
            e.level, e.zone = level, zone
            local prog, texts, dones = {}, {}, {}
            for o, obj in ipairs(logObjectivesAt(i, questID)) do
                texts[o] = obj.text
                dones[o] = obj.done and true or false
                prog[o] = obj.have or tonumber(obj.text and obj.text:match("(%d+)%s*/%s*%d+")) or 0
            end
            e.objectives = texts
            local old = snapshot and snapshot[title]
            if old and old.id ~= questID then old = nil end
            if record and old then
                for o, v in ipairs(prog) do
                    -- progress on this objective, or it just finished (e.g. "find where X is held")
                    if v > (old.progress[o] or 0) or (dones[o] and not (old.done and old.done[o])) then
                        recordSpot(title, o, questID)
                        break
                    end
                end
            end
            new[title] = { id = questID, progress = prog, done = dones, complete = isComplete }
            if old and isComplete and not old.complete then newlyComplete = true end
        end
    end
    if snapshot then
        for title, was in pairs(snapshot) do
            if not new[title] and title == lastTurnin then FQ_MarkDone(title, was.id) end
        end
    end
    snapshot = new
    return newlyComplete
end

-- Best remembered spot for an objective that is STILL TO DO. Spots from objectives you've
-- already finished (or old spots that don't say which objective) are ignored once any
-- objective is done, so the arrow never sends you back to where you already finished.
local function bestSpot(e, title, qid)
    local open, anyDone
    if title then
        local objs, inLog = logObjectives(title, qid)
        if inLog and #objs > 0 then
            open = {}
            for o, ob in ipairs(objs) do
                if ob.done then anyDone = true else open[o] = true end
            end
        end
    end
    local best
    for _, sp in ipairs(e.spots or {}) do
        local ok = (not open) or (sp.obj and open[sp.obj]) or (sp.obj == nil and not anyDone)
        if qid and sp.q ~= qid then ok = false end
        if ok and (not best or sp.n > best.n) then best = sp end
    end
    return best
end

local function manualHas(key, stage)
    for _, w in ipairs(db.stops) do
        if w.key == key and w.stage == stage then return true end
    end
end

---------------------------------------------------------------------------
-- Areas: pick where to quest for your level
-- Starting levels follow the Warcraft Tavern "WoW Forever" zone table; the top of each
-- range is approximate. Zephras Isle, Riverglades, Shen'dralas and Mount Hyjal are Forever
-- additions (faction/hub not confirmed, so shown for both).
-- faction: "A" Alliance, "H" Horde, nil both.
---------------------------------------------------------------------------
ZONES = {
    { "Elwynn Forest", 1, 10, "A" }, { "Dun Morogh", 1, 10, "A" }, { "Teldrassil", 1, 10, "A" },
    { "Zephras Isle", 1, 10 },
    { "Durotar", 1, 10, "H" }, { "Mulgore", 1, 10, "H" }, { "Tirisfal Glades", 1, 10, "H" },
    { "Darkshore", 10, 20, "A" }, { "Loch Modan", 10, 20, "A" }, { "Westfall", 10, 20, "A" },
    { "Silverpine Forest", 10, 20, "H" }, { "The Barrens", 10, 25 },
    { "Redridge Mountains", 15, 25, "A" }, { "Stonetalon Mountains", 15, 27 },
    { "Ashenvale", 18, 30 }, { "Duskwood", 20, 30, "A" }, { "Hillsbrad Foothills", 20, 30 },
    { "Wetlands", 20, 30, "A" }, { "Thousand Needles", 25, 35 },
    { "Arathi Highlands", 30, 40 }, { "Alterac Mountains", 30, 40 }, { "Desolace", 30, 40 },
    { "Stranglethorn Vale", 30, 45 }, { "Dustwallow Marsh", 35, 45 }, { "Badlands", 35, 45 },
    { "Swamp of Sorrows", 35, 45 }, { "Feralas", 35, 50 }, { "Riverglades", 35, 45 },
    { "The Hinterlands", 40, 50 }, { "Tanaris", 40, 50 }, { "Shen'dralas", 40, 50 },
    { "Searing Gorge", 43, 50 }, { "Azshara", 45, 55 }, { "Felwood", 45, 55 },
    { "Blasted Lands", 45, 55 }, { "Un'Goro Crater", 48, 55 },
    { "Burning Steppes", 50, 58 }, { "Western Plaguelands", 50, 58 },
    { "Eastern Plaguelands", 53, 60 }, { "Winterspring", 53, 60 }, { "Silithus", 55, 60 },
    { "Deadwind Pass", 55, 60 }, { "Mount Hyjal", 60, 65 },
}

local lastAreaList = {}
function planLevel() return db.planLevel or UnitLevel("player") or 1 end

local function findZone(q)
    local n = tonumber(q)
    if n and lastAreaList[n] then return lastAreaList[n] end
    q = q:lower()
    for _, z in ipairs(ZONES) do if z[1]:lower() == q then return z end end
    for _, z in ipairs(ZONES) do if z[1]:lower():find(q, 1, true) then return z end end
end

-- Are you already inside the chosen area (zone)? Then there's nothing to "travel" to.
function FQ_InArea()
    local area = db and db.area
    if not area or not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetMapInfo) then return false end
    local m, guard = C_Map.GetBestMapForUnit("player"), 0
    area = area:lower()
    while m and guard < 6 do
        local info = C_Map.GetMapInfo(m)
        if not info then return false end
        if info.name and info.name:lower() == area then return true end
        m, guard = info.parentMapID, guard + 1
    end
    return false
end

-- The zone planning works on: the one you chose, otherwise the zone you're standing in.
function FQ_PlanArea()
    if db.area then return db.area, true end
    if not (C_Map and C_Map.GetBestMapForUnit and C_Map.GetMapInfo) then return end
    local m, guard = C_Map.GetBestMapForUnit("player"), 0
    while m and guard < 6 do
        local info = C_Map.GetMapInfo(m)
        if not info then return end
        for _, z in ipairs(ZONES) do
            if info.name and z[1]:lower() == info.name:lower() then return z[1], false end
        end
        m, guard = info.parentMapID, guard + 1
    end
end

-- Is this map the zone (or a part of it)? Compared by map ID where the zone's map is
-- known (names can differ between clients), else by name.
local function mapIsInZone(map, zone)
    if not (map and zone and C_Map and C_Map.GetMapInfo) then return true end   -- can't tell: allow
    local zmap = FQ_FindMapByName and FQ_FindMapByName(zone)
    local m, guard = map, 0
    while m and guard < 8 do
        if zmap and m == zmap then return true end
        local info = C_Map.GetMapInfo(m)
        if not info then return not zmap end
        if not zmap and info.name and info.name:lower() == zone:lower() then return true end
        m, guard = info.parentMapID, guard + 1
    end
    return false
end
FQ_MapIsInZone = mapIsInZone

-- The busiest quest-giver spot in a zone, from the built-in quest data: where most quests
-- for your faction start. A dependable "quest hub" even before you've played the zone.
local dataHubCache = {}
local function dataHub(area)
    local fac = (UnitFactionGroup and UnitFactionGroup("player") == "Horde") and "H" or "A"
    local ck = area .. ":" .. fac
    if dataHubCache[ck] ~= nil then return dataHubCache[ck] or nil end
    local amap = FQ_FindMapByName and FQ_FindMapByName(area)
    local pts = {}
    if amap and QUESTRIGHT_DATA then
        -- one point per quest (an item-started quest lists every drop spot), and your
        -- faction's quests count double so its own town wins over a neutral one
        -- only quests in the zone's own level range (not raid or end-game repeatables),
        -- each quest name once
        local lo, hi = 1, 60
        for _, z in ipairs(ZONES) do if z[1] == area then lo, hi = z[2] - 3, z[3] + 3 break end end
        local seen = {}
        for _, r in pairs(QUESTRIGHT_DATA) do
            if (r[4] == "" or r[4] == fac) and r[7] and r[7] ~= "" and r[2] >= lo and r[2] <= hi and not seen[r[1]] then
                seen[r[1]] = true
                for m, x, y in r[7]:gmatch("(%d+):(%d+):(%d+)") do
                    if tonumber(m) == amap then
                        pts[#pts + 1] = { x = tonumber(x) / 1000, y = tonumber(y) / 1000, w = (r[4] == fac) and 2 or 1 }
                        break
                    end
                end
            end
        end
    end
    local best, bestN
    for _, p in ipairs(pts) do
        local n = 0
        for _, q in ipairs(pts) do
            if math.abs(p.x - q.x) < 0.03 and math.abs(p.y - q.y) < 0.03 then n = n + q.w end
        end
        if not bestN or n > bestN then best, bestN = p, n end
    end
    local hub = (best and bestN >= 4) and { map = amap, x = best.x, y = best.y } or false
    dataHubCache[ck] = hub
    return hub or nil
end

-- Entrance: the spot you saved; else the busiest quest-giver spot in the built-in data;
-- else the busiest quest-giver spot you have learned in the zone. Never outside the zone.
local function areaEntrance()
    local area = db.area
    if not area then return end
    local e = db.entrances[area]
    if e then return { map = e.map, x = e.x, y = e.y, title = "Entrance: " .. area, key = "Entrance: " .. area, stage = 1, entrance = true, saved = true } end
    local h = dataHub(area)
    if h then return { map = h.map, x = h.x, y = h.y, title = "Entrance: " .. area, key = "Entrance: " .. area, stage = 1, entrance = true, src = "built-in quest data" } end
    local best, bestN
    for title, L in pairs(db.learned) do
        if L.zone == area and L.pickup and mapIsInZone(L.pickup.map, area) then
            local n = 0
            for _, M in pairs(db.learned) do
                if M.zone == area and M.pickup and mapIsInZone(M.pickup.map, area) then
                    local d = legYards(L.pickup, M.pickup)
                    if d and d <= 150 then n = n + 1 end
                end
            end
            if not bestN or n > bestN then best, bestN = L.pickup, n end
        end
    end
    if best then
        return { map = best.map, x = best.x, y = best.y, title = "Entrance: " .. area, key = "Entrance: " .. area, stage = 1, entrance = true, learned = true, src = "quests you picked up there" }
    end
end

-- The game's own quest marker for a quest in your log (objective area, or the
-- turn-in spot once it's complete), when this client provides it.
local function logQuestID(title, qid)
    return (select(2, FQ_LogIndexOf(title, qid)))
end
FQ_LogQuestID = logQuestID

function gameQuestPos(questID)
    if not (QL and questID) then return end
    -- First the quest's marker on your zone map (the objective area the game shades on the
    -- map). The game's "next waypoint" is a travel hint (often a road, flight or the zone
    -- edge), so it's only used when the quest has no marker on the map you're on.
    local cur = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
    local maps = {}
    if cur then
        maps[1] = cur
        local info = C_Map.GetMapInfo and C_Map.GetMapInfo(cur)
        if info and info.parentMapID and info.mapType and info.mapType > 3 then maps[2] = info.parentMapID end  -- a sub-zone: its zone too
    end
    if QL.GetQuestsOnMap then
        for _, m in ipairs(maps) do
            local ok, list = pcall(QL.GetQuestsOnMap, m)
            if ok and type(list) == "table" then
                for _, q in ipairs(list) do
                    if q.questID == questID and q.x and q.y then return m, q.x, q.y end
                end
            end
        end
    end
    if QL.GetNextWaypoint then
        local ok, map, x, y = pcall(function() local m, a, b = QL.GetNextWaypoint(questID) return m, a, b end)
        if ok and map and x and y then return map, x, y end
    end
end
FQ_GameQuestPos = gameQuestPos   -- (the arrow, above, and the test tools)

---------------------------------------------------------------------------
-- Questie bridge
-- If Questie (with its QuestieDB addon) is installed, read its quest database
-- while the game runs: who gives a quest, where they stand, where the
-- objectives and turn-in are. Nothing from Questie is copied into this addon.
---------------------------------------------------------------------------
local QB = { infoCache = {} }

local function questieModules()
    if db and db.useQuestie == false then return end
    if not (Questie and Questie.API and Questie.API.isReady and QuestieLoader) then return end
    if not QB.qdb then
        local ok = pcall(function()
            QB.qdb = QuestieLoader:ImportModule("QuestieDB")
            QB.zdb = QuestieLoader:ImportModule("ZoneDB")
            QB.avail = QuestieLoader:ImportModule("AvailableQuests")
        end)
        if not ok then QB.qdb = nil return end
    end
    if not (QB.qdb and QB.qdb.GetQuest and QB.qdb.GetNPC and QB.zdb and QB.zdb.GetUiMapIdByAreaId) then return end
    return QB.qdb, QB.zdb, QB.avail
end

function FQ_QuestieStatus()
    local own = FQ_OwnDataCount and FQ_OwnDataCount() or 0
    if not Questie then
        return own > 0 and (own .. " quests of built-in data in use (Questie not needed)") or "not found (install Questie and QuestieDB)"
    end
    if not (Questie.API and Questie.API.isReady) then return "found, still loading" end
    if db and db.useQuestie == false then return "turned off in settings" end
    if not questieModules() then return "found, but its data isn't in a form I can read (using built-in data)" end
    return "connected"
end

local function uiMapName(id)
    local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(id)
    return info and info.name
end

-- every spawn point of an NPC or object as { map, x, y } (0-1 map coordinates)
local function entityPoints(ent, zdb, into)
    into = into or {}
    if not (ent and type(ent.spawns) == "table") then return into end
    for areaId, list in pairs(ent.spawns) do
        local map = zdb:GetUiMapIdByAreaId(areaId)
        if map and type(list) == "table" then
            for _, c in ipairs(list) do
                if c[1] and c[2] and c[1] >= 0 and c[2] >= 0 then
                    into[#into + 1] = { map = map, x = c[1] / 100, y = c[2] / 100 }
                end
            end
        end
    end
    return into
end

local function nearestPoint(pts)
    if #pts == 0 then return end
    local pm, ppos = playerWorldPos()
    local best, bestD
    if pm then
        local me = { map = pm, x = ppos.x, y = ppos.y }
        for _, pt in ipairs(pts) do
            local d = legYards(pt, me)
            if d and (not bestD or d < bestD) then best, bestD = pt, d end
        end
    end
    return best or pts[1]
end

local function npcNames(ids, qdb, zdb, pts)
    local who
    for _, id in ipairs(ids or {}) do
        local npc = qdb:GetNPC(id)
        if npc then
            who = who or npc.name
            entityPoints(npc, zdb, pts)
        end
    end
    return who
end

-- Group and dungeon quests. FQ_QuestTag gives "G" (group / elite), "D" (dungeon), "R" (raid)
-- or "P" (battleground), or nil: from QUESTrightTags.lua and the game itself.
do
    local TAGS = QUESTRIGHT_TAGS or {}
    local byName
    local GAME = { [1] = "G", [81] = "D", [62] = "R", [88] = "R", [89] = "R" }
    local gameCache = {}
    local function gameTag(qid)
        if not qid then return end
        local c = gameCache[qid]
        if c ~= nil and (c ~= false or GetTime() < (gameCache[-qid] or 0)) then return c or nil end
        local id
        if C_QuestLog and C_QuestLog.GetQuestTagInfo then
            local ok, t = pcall(C_QuestLog.GetQuestTagInfo, qid)
            if ok and type(t) == "table" then id = t.tagID end
        end
        if not id and GetQuestTagInfo then
            local ok, t = pcall(GetQuestTagInfo, qid)
            if ok then id = t end
        end
        gameCache[qid] = id and GAME[id] or false
        if not id then gameCache[-qid] = GetTime() + 60 end   -- the game may not know yet: ask again later
        return id and GAME[id] or nil
    end
    function FQ_QuestTag(qid, name)
        local t = qid and TAGS[qid]
        if t then return t end
        if not qid and name then
            if not byName then
                byName = {}
                for id, r in pairs(QUESTRIGHT_DATA or {}) do
                    if TAGS[id] and r[1] then byName[r[1]] = byName[r[1]] and byName[r[1]] ~= TAGS[id] and "?" or TAGS[id] end
                end
            end
            t = byName[name]
            if t and t ~= "?" then return t end
        end
        return gameTag(qid)
    end
    -- whether a quest with this tag may go on your route (a chosen dungeon always allows its own quests)
    function FQ_TagAllowed(tag, dg)
        if not tag then return true end
        if tag == "R" or tag == "P" then return false end      -- raids, battlegrounds
        if dg then return true end
        if tag == "G" then return db.inclGroup == true end
        if tag == "D" then return db.inclDungeon == true end
        return true
    end
    function FQ_TagLabel(tag, name)
        if tag == "G" then return "Group quest (elite): bring help" end
        if tag == "D" then
            local dn = name and FQ_DUNGEON_QUEST and FQ_DUNGEON_QUEST[name]
            return "Dungeon quest" .. (dn and (" (" .. dn .. ")") or "") .. ": bring a group"
        end
        if tag == "R" then return "Raid quest" end
        if tag == "P" then return "Battleground quest" end
    end
end

-- Facts about a quest from Questie: turn-in NPC and spot, nearest objective spot,
-- objective text, whether it is a group/dungeon quest.
function FQ_QuestieInfo(questId)
    local qdb, zdb = questieModules()
    if not (qdb and questId) then return FQ_OwnInfo and FQ_OwnInfo(questId) end
    local cached = QB.infoCache[questId]
    if cached and GetTime() - cached.t < 5 then return cached.info end
    local info
    local ok = pcall(function()
        local q = qdb.GetQuest(questId)
        if not q then return end
        info = { name = q.name, description = type(q.Description) == "table" and q.Description or nil }
        local group = false
        for _, fn in ipairs({ "IsGroupQuest", "IsDungeonQuest", "IsRaidQuest" }) do
            if qdb[fn] and qdb[fn](questId) then group = true end
        end
        info.group = group

        local fin = q.Finisher and q.Finisher.NPC or (q.finishedBy and q.finishedBy[1])
        if type(fin) == "table" then
            local pts = {}
            local who = npcNames(fin, qdb, zdb, pts)
            local pt = nearestPoint(pts)
            if pt then info.finisher = { map = pt.map, x = pt.x, y = pt.y, npc = who } end
        end

        -- Only objectives still to do (matched by name); all of them if the names don't match.
        local needles = {}
        local lobjs = logObjectives(q.name, questId)
        for _, ob in ipairs(lobjs) do
            if not ob.done and ob.text then needles[#needles + 1] = ob.text:lower() end
        end
        local function wanted(name)
            if #needles == 0 or not name then return true end
            name = name:lower()
            for _, nd in ipairs(needles) do
                if nd:find(name, 1, true) then return true end
            end
            return false
        end
        local function gather(filter)
            local pts, objs = {}, q.objectives
            if type(objs) ~= "table" then return pts end
            for _, c in ipairs(objs[1] or {}) do
                local npc = c and c[1] and qdb:GetNPC(c[1])
                if npc and (not filter or wanted(c[2] or npc.name)) then entityPoints(npc, zdb, pts) end
            end
            for _, o in ipairs(objs[2] or {}) do
                local ob = o and o[1] and qdb:GetObject(o[1])
                if ob and (not filter or wanted(o[2] or ob.name)) then entityPoints(ob, zdb, pts) end
            end
            for _, it in ipairs(objs[3] or {}) do
                local item = it and it[1] and qdb:GetItem(it[1])
                if item and (not filter or wanted(it[2] or item.name)) then
                    for _, id in ipairs(item.npcDrops or {}) do
                        local npc = qdb:GetNPC(id)
                        if npc then entityPoints(npc, zdb, pts) end
                    end
                    for _, id in ipairs(item.objectDrops or {}) do
                        local ob = qdb:GetObject(id)
                        if ob then entityPoints(ob, zdb, pts) end
                    end
                end
            end
            return pts
        end
        local pts = gather(true)
        if #pts == 0 then pts = gather(false) end
        local pt = nearestPoint(pts)
        if pt then info.objective = { map = pt.map, x = pt.x, y = pt.y } end
    end)
    if not ok then info = nil end
    QB.infoCache[questId] = { t = GetTime(), info = info }
    return info
end

function FQ_QuestieInfoByTitle(title, qid)
    local id = title and logQuestID(title, qid)
    return id and FQ_QuestieInfo(id) or nil
end

-- Quests you could pick up in an area at your level, nearest first.
function FQ_QuestieAvailable(area, lvl, dg)
    local qdb, zdb, avail = questieModules()
    if not (qdb and avail and type(avail.__availableQuests) == "table") then
        return FQ_OwnAvailable and FQ_OwnAvailable(area, lvl, dg)
    end
    local key = area .. ":" .. lvl .. ":" .. tostring(db.allowHigh) .. ":" .. (dg and dg[1] or "") .. ":" .. tostring(db.inclGroup) .. tostring(db.inclDungeon)
    if QB.availKey == key and QB.availList and GetTime() - QB.availT < 8 then return QB.availList end
    local out = {}
    local pm, ppos = playerWorldPos()
    local me = pm and { map = pm, x = ppos.x, y = ppos.y }
    pcall(function()
        for questId in pairs(avail.__availableQuests) do
            local q = qdb.GetQuest(questId)
            local qlevel = q and (q.level or q.questLevel)
            local lo, hi = lvl - 6, lvl + (db.allowHigh and 4 or 1)
            if dg then lo, hi = dg[2] - 2, dg[3] + 2 end   -- a dungeon's quests suit the dungeon's levels
            if q and not q.isHidden and qlevel and qlevel >= lo and qlevel <= hi
               and not (qdb.IsDailyQuest and qdb.IsDailyQuest(questId))
               and not (qdb.IsRaidQuest and qdb.IsRaidQuest(questId))
               and not (qdb.IsPvPQuest and qdb.IsPvPQuest(questId))
               and FQ_TagAllowed((qdb.IsDungeonQuest and qdb.IsDungeonQuest(questId) and "D") or (qdb.IsGroupQuest and qdb.IsGroupQuest(questId) and "G") or FQ_QuestTag(questId), dg)
               and q.Starts and type(q.Starts.NPC) == "table" then
                local pts = {}
                local who = npcNames(q.Starts.NPC, qdb, zdb, pts)
                local inArea = {}
                for _, pt in ipairs(pts) do
                    local mn = uiMapName(pt.map)
                    if mn == area or (dg and mn == dg[1]) then inArea[#inArea + 1] = pt end
                end
                local pt = nearestPoint(inArea)
                if pt then
                    local d = me and legYards(pt, me) or 1e9
                    out[#out + 1] = { name = q.name, map = pt.map, x = pt.x, y = pt.y, npc = who, level = qlevel, d = d or 1e9,
                        qid = FQ_SharedName(q.name) and FQ_KnownQuest(questId) and questId or nil }
                end
            end
        end
    end)
    table.sort(out, function(a, b) return a.d < b.d end)
    QB.availKey, QB.availList, QB.availT = key, out, GetTime()
    return out
end

-- QUESTright's own quest data (QUESTrightData.lua, built from QuestieDB's Forever data under the
-- GPL). Used when Questie is not installed, so players do not need it.
do
    local D = QUESTRIGHT_DATA
    local function parse(str)
        local pts = {}
        if not str or str == "" then return pts end
        for m, x, y in str:gmatch("(%d+):(%d+):(%d+)") do
            pts[#pts + 1] = { map = tonumber(m), x = tonumber(x) / 1000, y = tonumber(y) / 1000 }
        end
        return pts
    end
    function FQ_OwnDataCount()
        if not D then return 0 end
        local n = 0
        for _ in pairs(D) do n = n + 1 end
        return n
    end
    function FQ_OwnInfo(questId)
        local r = D and questId and D[questId]
        if not r then return end
        local info = { name = r[1], group = false }
        local fp = parse(r[8])
        if #fp == 0 then fp = parse(r[7]) end
        local pt = nearestPoint(fp)
        if pt and r[6] ~= "" then info.finisher = { map = pt.map, x = pt.x, y = pt.y, npc = r[6] } end
        local op = nearestPoint(parse(r[10]))
        if op then info.objective = { map = op.map, x = op.x, y = op.y } end
        return info
    end
    local cacheKey, cacheList, cacheT
    function FQ_OwnAvailable(area, lvl, dg)
        if not D then return end
        local key = area .. ":" .. lvl .. ":" .. tostring(db.allowHigh) .. ":" .. (dg and dg[1] or "") .. ":" .. tostring(db.inclGroup) .. tostring(db.inclDungeon)
        if cacheKey == key and cacheList and GetTime() - cacheT < 8 then return cacheList end
        local fac = (UnitFactionGroup("player") == "Horde") and "H" or "A"
        local lo, hi = lvl - 6, lvl + (db.allowHigh and 4 or 1)
        if dg then lo, hi = dg[2] - 2, dg[3] + 2 end
        local pm, ppos = playerWorldPos()
        local me = pm and { map = pm, x = ppos.x, y = ppos.y }
        local out = {}
        local only      -- a chosen dungeon: its own quests, wherever they start
        if dg and QUESTRIGHT_DUNGEONS and QUESTRIGHT_DUNGEONS[dg[1]] then
            only = {}
            for id in QUESTRIGHT_DUNGEONS[dg[1]]:gmatch("%d+") do only[tonumber(id)] = D[tonumber(id)] end
            lo, hi = 0, 63
        end
        for qid, r in pairs(only or D) do
            if r[2] >= lo and r[2] <= hi and not (r[12] or ""):find("[?r]") and (r[4] == "" or r[4] == fac) and r[7] ~= "" and not (FQ_QuestGone and FQ_QuestGone(qid))
                and not (FQ_LockedById and FQ_LockedById(qid)) and FQ_TagAllowed(FQ_QuestTag(qid, r[1]), dg) then
                local inArea = {}
                for _, pt in ipairs(parse(r[7])) do
                    local mn = uiMapName(pt.map)
                    if only or mn == area or (dg and mn == dg[1]) then inArea[#inArea + 1] = pt end
                end
                local pt = nearestPoint(inArea)
                if pt then
                    local d = me and legYards(pt, me) or 1e9
                    out[#out + 1] = { name = r[1], map = pt.map, x = pt.x, y = pt.y, npc = r[5], level = r[2], d = d or 1e9, qid = FQ_SharedName(r[1]) and qid or nil }
                end
            end
        end
        table.sort(out, function(a, b) return a.d < b.d end)
        cacheKey, cacheList, cacheT = key, out, GetTime()
        return out
    end
end

local NEAR_PICKUP = 150   -- yards: pickups this close to you are taken before anything else

-- Manual stops plus stops inferred from what has been learned.
local function effectiveStops()
    local out = {}
    FQ_SyncCompleted()
    for _, w in ipairs(db.stops) do out[#out + 1] = w end
    -- New pickups are suggested only for a zone the player chose. Otherwise the route is
    -- built from the quest log alone, ordered from where the player stands.
    -- QUESTright works from quests YOU pick up. Suggesting new ones is off unless switched on.
    local area, chosen = FQ_PlanArea()
    -- Choosing an area means "start me there": its starting waypoints (hub, then pickups)
    -- come first. Your quest log is left out until you are in that area.
    local areaFirst = area and chosen and not FQ_InArea()
    if area and chosen and (db.suggestPickups == true or areaFirst) then
        local lvl = planLevel()
        local ent = chosen and areaEntrance()
        -- Only send you to the area's hub when you're not in the area yet. Inside a big zone
        -- (Stranglethorn, Barrens...) the nearest quest givers beat walking to a far hub.
        if ent and not FQ_InArea() then out[#out + 1] = ent end
        -- Pickups in this area that suit your level: Questie's database if available,
        -- otherwise quests learned from your own play.
        local cands = {}
        local pm, ppos = playerWorldPos()
        local me = pm and { map = pm, x = ppos.x, y = ppos.y }
        local qc = FQ_QuestieAvailable and FQ_QuestieAvailable(area, lvl)
        if qc and #qc > 0 then
            for _, c in ipairs(qc) do
                if not db.done[c.name] and not manualHas(c.name, 1) and not questState(c.name) then
                    cands[#cands + 1] = { title = c.name, pt = c, npc = c.npc, d = c.d, level = c.level, qid = c.qid }
                end
            end
        else
            for title, L in pairs(db.learned) do
                if L.zone == area and L.pickup and mapIsInZone(L.pickup.map, area) and not questState(title) and not db.done[title]
                   and not manualHas(title, 1) and (not L.level or (L.level >= lvl - 6 and L.level <= lvl + (db.allowHigh and 4 or 1))) then
                    local d = me and legYards(L.pickup, me) or 1e9
                    cands[#cands + 1] = { title = title, pt = L.pickup, npc = L.pickup.npc, d = d or 1e9, level = L.level }
                end
            end
            table.sort(cands, function(a, b) return a.d < b.d end)
        end
        for i = 1, math.min(12, #cands) do
            local c = cands[i]
            out[#out + 1] = { map = c.pt.map, x = c.pt.x, y = c.pt.y, stage = 1, key = c.title, title = c.title, npc = c.npc, level = c.level, qid = c.qid }
        end
    end
    local dg = db.dungeon and FQ_FindDungeon and FQ_FindDungeon(db.dungeon)
    if dg then
        local pm, ppos = playerWorldPos()
        local me = pm and { map = pm, x = ppos.x, y = ppos.y }
        local cands = {}
        local qc = FQ_QuestieAvailable and FQ_QuestieAvailable(dg[5] or dg[1], planLevel(), dg)
        if qc and #qc > 0 then
            for _, c in ipairs(qc) do
                if not db.done[c.name] and not manualHas(c.name, 1) and not questState(c.name) then
                    cands[#cands + 1] = { title = c.name, pt = c, npc = c.npc, d = c.d, level = c.level, qid = c.qid }
                end
            end
        else
            for title, L in pairs(db.learned) do
                if (L.zone == dg[1] or L.zone == dg[5]) and L.pickup and not questState(title) and not db.done[title]
                   and not manualHas(title, 1) and (not L.level or (L.level >= dg[2] - 2 and L.level <= dg[3] + 2)) then
                    cands[#cands + 1] = { title = title, pt = L.pickup, npc = L.pickup.npc, d = me and legYards(L.pickup, me) or 1e9, level = L.level }
                end
            end
            table.sort(cands, function(a, b) return a.d < b.d end)
        end
        for i = 1, math.min(12, #cands) do
            local c = cands[i]
            out[#out + 1] = { map = c.pt.map, x = c.pt.x, y = c.pt.y, stage = 1, key = c.title, title = c.title, npc = c.npc, level = c.level, qid = c.qid }
        end
    end
    if areaFirst then return out end
    if db.autoStops == false then return out end
    local mine, had = {}, {}
    for i = 1, logCount() do
        local t, _, isHeader, isComplete, id = logInfo(i)
        if t and not isHeader then
            local shared = id and FQ_SharedName(t) and FQ_KnownQuest(id) and id or nil
            if not had[shared or t] then
                had[shared or t] = true
                mine[#mine + 1] = { t, isComplete, shared }
            end
        end
    end
    for _, m in ipairs(mine) do
        local title, complete, qid = m[1], m[2], m[3]
        local e = learnedEntry(title)
        do
            local qi = FQ_QuestieInfoByTitle and FQ_QuestieInfoByTitle(title, qid)
            local spot = not complete and FQ_NearestObjective and FQ_NearestObjective(title, qid)
            local ssrc = "quest data: the nearest spot"
            if not spot then spot, ssrc = bestSpot(e, title, qid), "where you made progress" end
            local gm, gx, gy
            if (not spot) or (complete and not (qi and qi.finisher)) then
                gm, gx, gy = gameQuestPos(logQuestID(title, qid))
            end
            local hasDo = manualHas(title, 2)
            if not complete and not hasDo then
                if spot then
                    out[#out + 1] = { map = spot.map, x = spot.x, y = spot.y, stage = 2, key = title, title = title, qid = qid, src = ssrc }
                    hasDo = true
                elseif gm then
                    out[#out + 1] = { map = gm, x = gx, y = gy, stage = 2, key = title, title = title, qid = qid, src = "the game's quest marker" }
                    hasDo = true
                elseif qi and qi.objective then
                    out[#out + 1] = { map = qi.objective.map, x = qi.objective.x, y = qi.objective.y, stage = 2, key = title, title = title, qid = qid, src = "Questie data" }
                    hasDo = true
                end
            end
            local t, assumed, npc = e.turnin, false, e.turnin and e.turnin.npc
            -- (another part of the chain may have been handed in to someone else)
            if t and qid and qi and qi.finisher and not (npc and qi.finisher.npc and qi.finisher.npc:find(npc, 1, true)) then t, npc = nil, nil end
            local tsrc = "a turn-in you did before"
            if not t and qi and qi.finisher then
                t, npc, tsrc = qi.finisher, qi.finisher.npc, "Questie data"
            elseif not t and complete and gm then
                t, tsrc = { map = gm, x = gx, y = gy }, "the game's quest marker"
            elseif not t then
                t, assumed, tsrc = e.pickup, true, "a guess: where you picked it up"
            end
            if t and not manualHas(title, 3) then
                -- Turn-in always gets a step. If the objectives aren't done and I don't know
                -- where they are, it goes at the end of the route ("late") instead of first.
                out[#out + 1] = { map = t.map, x = t.x, y = t.y, stage = 3, key = title, title = title, qid = qid, src = tsrc,
                                  guess = assumed, npc = npc, late = not (complete or hasDo) }
            end
        end
    end
    return out
end

local function buildPlan()
    local map, _, me = playerWorldPos()
    if not map then return nil, "Can't determine your position." end
    local instance = C_Map.GetWorldPosFromMapPos(map, C_Map.GetPlayerMapPosition(map, "player"))
    local start = { wx = me.x, wy = me.y, instance = instance }

    -- Relevant stops: skip pickups already done and objectives already complete.
    local stops, needs = {}, {}
    local entranceSt
    local lateStops = {}
    for _, wp in ipairs(effectiveStops()) do
        local inLog, complete = FQ_StepState(wp)
        local pk = wp.qid and (wp.key .. "#" .. wp.qid) or wp.key      -- (one plan entry per quest)
        local skip = (wp.stage == 1 and inLog) or (wp.stage == 2 and complete)
        local w, inst = waypointWorldPos(wp)
        if not skip and w then
            local st = { wp = wp, key = pk, stage = wp.stage, wx = w.x, wy = w.y, instance = inst }
            if wp.entrance then
                entranceSt = st
            elseif wp.late then
                lateStops[#lateStops + 1] = st
            else
                stops[#stops + 1] = st
                needs[pk] = needs[pk] or {}
                needs[pk][wp.stage] = true
            end
        end
    end
    if entranceSt then start = entranceSt end   -- travel to the entrance first, plan from there
    if #stops == 0 and #lateStops == 0 and not entranceSt then return nil, "No stops to plan yet. Play a quest once (I learn as you go) or add some with /fq stop." end
    for _, st in ipairs(stops) do st.needs = needs[st.key] end

    -- Nearest-neighbour among stops whose prerequisites are done.
    local seq, done, remaining = {}, {}, {}
    for _, st in ipairs(stops) do remaining[#remaining + 1] = st end
    local cur = start
    while #remaining > 0 do
        local best, bestI, bestD
        for i, st in ipairs(remaining) do
            local ready = true
            for lower = 1, st.stage - 1 do
                if st.needs[lower] and not done[st.key .. lower] then ready = false break end
            end
            if ready then
                local d = dist(cur, st)
                if not bestD or d < bestD then best, bestI, bestD = st, i, d end
            end
        end
        table.remove(remaining, bestI)
        seq[#seq + 1] = best
        done[best.key .. best.stage] = true
        cur = best
    end

    -- Local search: 2-opt reversals and single-stop relocations. Each move's change in
    -- length is worked out from the few legs it touches; only a move that is shorter gets
    -- built in full and checked for pickup -> objective -> turn-in order.
    local improved = true
    local passes = 0
    local function D(a, b) if not (a and b) then return 0 end return dist(a, b) end
    while improved and passes < 50 do
        improved, passes = false, passes + 1
        local n = #seq
        for i = 1, n - 1 do
            for j = i + 1, n do
                local prev = (i == 1) and start or seq[i - 1]
                local nxt = seq[j + 1]
                local delta = D(prev, seq[j]) + D(seq[i], nxt) - D(prev, seq[i]) - D(seq[j], nxt)
                if delta < -0.01 then
                    local trial = {}
                    for k = 1, i - 1 do trial[#trial + 1] = seq[k] end
                    for k = j, i, -1 do trial[#trial + 1] = seq[k] end
                    for k = j + 1, n do trial[#trial + 1] = seq[k] end
                    if validOrder(trial) then seq, improved = trial, true end
                end
            end
        end
        for i = 1, n do
            local s = seq[i]
            local pi = (i == 1) and start or seq[i - 1]
            local ni = seq[i + 1]
            local gain = D(pi, s) + D(s, ni) - D(pi, ni)
            -- the route without stop i: index k of it is seq[k] before i, seq[k + 1] after
            local function tr(k) if k < 1 then return start end if k < i then return seq[k] end return seq[k + 1] end
            for j = 1, n do
                if j ~= i then
                    local a, b = tr(j - 1), (j <= n - 1) and tr(j) or nil
                    local delta = D(a, s) + D(s, b) - D(a, b) - gain
                    if delta < -0.01 then
                        local trial = {}
                        for k = 1, n do if k ~= i then trial[#trial + 1] = seq[k] end end
                        table.insert(trial, j, s)
                        if validOrder(trial) then seq, improved = trial, true break end
                    end
                end
            end
            if improved then break end
        end
    end
    -- Start from where you stand: quests to pick up right next to you come first, nearest
    -- first (a pickup never has to wait for anything, so moving it forward is always valid).
    do
        local near = {}
        for i = #seq, 1, -1 do
            local st = seq[i]
            if st.stage == 1 and dist(start, st) <= NEAR_PICKUP then
                near[#near + 1] = table.remove(seq, i)
            end
        end
        table.sort(near, function(a, b) return dist(start, a) < dist(start, b) end)
        for i = #near, 1, -1 do table.insert(seq, 1, near[i]) end
    end
    -- Turn-ins whose objectives are still unknown go last, nearest first.
    do
        local cur = seq[#seq] or start
        while #lateStops > 0 do
            local bi, bd
            for i, st in ipairs(lateStops) do
                local d = dist(cur, st)
                if not bd or d < bd then bi, bd = i, d end
            end
            cur = table.remove(lateStops, bi)
            seq[#seq + 1] = cur
        end
    end
    local total = pathLength(start, seq)
    if entranceSt then
        table.insert(seq, 1, entranceSt)
        local me2 = { wx = me.x, wy = me.y, instance = instance }
        total = total + dist(me2, entranceSt)
    end
    return seq, total
end

local function planRoute(silent)
    if db.activeGuide and db.activeGuide.kind == "quest" then
        local msg = "Following the guide '" .. db.activeGuide.name .. "' (Stop guiding to switch back)."
        if not silent then say(msg) end
        return false, msg
    end
    local seq, info = buildPlan()
    if not seq then
        if not silent then say(info) end
        return false, info
    end
    db.route = {}
    for i, st in ipairs(seq) do
        local wp = st.wp
        db.route[i] = {
            map = wp.map, x = wp.x, y = wp.y, questID = wp.questID, key = wp.key, stage = wp.stage, qid = wp.qid,
            entrance = wp.entrance, guess = wp.guess, npc = wp.npc, late = wp.late, level = wp.level, src = wp.src,
            title = string.format("%s: %s%s%s", STAGE_NAME[wp.stage], wp.key, wp.guess and " (assumed)" or "",
                (FQ_LevelCaution and FQ_LevelCaution({ key = wp.key, stage = wp.stage, level = wp.level, qid = wp.qid })) and " |cffff6666(!)|r" or ""),
        }
        if not silent then print(string.format("  %d. %s", i, db.route[i].title)) end
    end
    if not silent then
        local dist = info >= FAR and "multiple continents" or string.format("~%d yards", info)
        say(string.format("Planned %d stops, %s. Starting route.", #seq, dist))
    end
    handlers.route()
    return true, #seq
end
FQ_Replan = function(silent, ...)
    -- following the party leader's route: their plan is used, not ours
    if FQ_TeamMirroring and FQ_TeamMirroring() then return true, "following the party leader's route" end
    return planRoute(silent, ...)
end

-- Team up: the party leader's route, shown as-is to the players following them
function FQ_RouteSnapshot() return db.route, routeIndex end
function FQ_StopTitle(st)
    if st.key and st.stage and not st.entrance then
        return STAGE_NAME[st.stage] .. ": " .. st.key .. (st.guess and " (assumed)" or "")
    end
    return st.title or (st.entrance and "Quest hub") or "Waypoint"
end
function FQ_SetMirroredRoute(route, idx)
    db.route = route
    if #route == 0 or (idx or 0) < 1 then routeIndex = 0; clearActive() return end
    routeIndex = math.min(idx, #route) - 1
    nextInRoute()
end
function FQ_SetRouteIndex(idx)
    if not db.route or idx < 1 or idx > #db.route or idx == routeIndex then return end
    -- following the leader: count the steps they moved the team on
    if FQ_SessionStep and routeIndex > 0 and idx > routeIndex and FQ_TeamMirroring and FQ_TeamMirroring() then FQ_SessionStep(idx - routeIndex) end
    routeIndex = idx - 1
    nextInRoute()
end

function handlers.plan()
    if FQ_TeamLocalChange then FQ_TeamLocalChange() end   -- your own plan: stop following
    planRoute(false)
end

function handlers.add(args)
    local x, y, title = args:match("^([%d%.]+)[%s,]+([%d%.]+)%s*(.*)$")
    if not x then usage() return end
    local wp = hereWaypoint(tonumber(x), tonumber(y), title ~= "" and title or ("Stop " .. (#db.route + 1)))
    if wp then
        table.insert(db.route, wp)
        say("Added route stop " .. #db.route .. ".")
    end
end

function handlers.route()
    routeIndex = 0
    if not nextInRoute() then say("Route is empty. Use /fq add.") end
end

-- Share a quest from your log with your party (the game's own "Share" action).
local logIndexOf = FQ_LogIndexOf

local function inParty()
    return (IsInGroup and IsInGroup()) or (GetNumPartyMembers and GetNumPartyMembers() > 0)
        or (GetNumSubgroupMembers and GetNumSubgroupMembers() > 0) or false
end

local function shareOne(title)
    local i = logIndexOf(title)
    if not i then return false, "'" .. title .. "' is not in your quest log." end
    if not inParty() then return false, "You are not in a party." end
    local _, _, _, _, qid = logInfo(i)
    if QL and QL.PushQuestToParty and qid then   -- newer clients
        if QL.IsPushableQuest and not QL.IsPushableQuest(qid) then return false, "'" .. title .. "' can't be shared." end
        QL.PushQuestToParty(qid)
        return true
    end
    if not (SelectQuestLogEntry and QuestLogPushQuest) then return false, "Sharing isn't available on this client." end
    local prev = GetQuestLogSelection and GetQuestLogSelection()
    SelectQuestLogEntry(i)
    local ok = GetQuestLogPushable and GetQuestLogPushable()
    if ok then QuestLogPushQuest() end
    if prev and prev > 0 then SelectQuestLogEntry(prev) end
    if not ok then return false, "'" .. title .. "' can't be shared." end
    return true
end
FQ_ShareOne, FQ_InParty = shareOne, inParty

function FQ_ShareQuest(arg)
    arg = arg and arg:gsub("^%s+", ""):gsub("%s+$", "") or ""
    if arg:lower() == "all" then
        local list = {}
        for i = 1, logCount() do
            local t, _, isHeader = logInfo(i)
            if not isHeader and t then list[#list + 1] = t end
        end
        if #list == 0 then say("Your quest log is empty.") return end
        local n, k = 0, 0
        for idx, title in ipairs(list) do
            local function go()
                local ok, why = shareOne(title)
                if ok then n = n + 1 elseif why and why:find("party") then if k == 0 then say(why) end k = k + 1 end
            end
            if C_Timer and C_Timer.After then C_Timer.After((idx - 1) * 1.5, go) else go() end
        end
        say("Sharing " .. #list .. " quests with your party, one every 1.5 seconds. Quests that can't be shared are skipped.")
        return
    end
    local title = arg ~= "" and arg or (active and active.title)
    if not title then say("Usage: /fq share <quest name | all>, or /fq share to open the Share window.") return end
    local ok, why = shareOne(title)
    if ok then say("Shared '" .. title .. "' with your party.") else say(why) end
end

function handlers.done(args)
    args = (args or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if args == "" or args:lower() == "sync" then
        local n = FQ_SyncCompleted(true)
        local total = 0
        for _ in pairs(db.done) do total = total + 1 end
        say(string.format("Read your completed quests from the game: %d new, %d known in all. Done quests are not suggested or put in guides. /fq done <quest> marks one by hand; /fq undone <quest> takes it back.", n, total))
    else
        FQ_MarkDone(args, nil, true)
        say("Marked '" .. args .. "' as done.")
    end
end

function handlers.undone(args)
    args = (args or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if args == "" then say("Usage: /fq undone <quest name>") return end
    FQ_MarkUndone(args)
    say("'" .. args .. "' can be suggested again.")
end

function handlers.next() if FQ_TeamSkipHold then FQ_TeamSkipHold() end if not nextInRoute() then say("No more stops.") end end

function handlers.prev()
    routeIndex = math.max(0, routeIndex - 2)
    if not nextInRoute() then say("No route.") end
end

-- /fq hint <quest> | <note>   save a note;  /fq hint <quest>  shows hints
function handlers.hint(args)
    local q, note = args:match("^(.-)%s*|%s*(.*)$")
    if not q then q = args end
    if q == "" then usage() return end
    local key
    for _, wp in ipairs(db.stops) do
        if wp.key:lower():find(q:lower(), 1, true) then key = wp.key break end
    end
    if not key then
        local idx, title = questLogIndexByQuery(q)
        key = title
    end
    if not key then say("No quest matches '" .. q .. "'.") return end
    if note then
        db.hints[key] = note ~= "" and note or nil
        say("Note saved for " .. key .. ".")
        refreshHint()
    else
        local text = buildHintText({ key = key, stage = 2, map = 0, x = 0, y = 0 })
        say("Hints for " .. key .. ":")
        for line in text:gmatch("[^\n]+") do print("  " .. line) end
    end
end

function handlers.forget(args)
    for i = #db.stops, 1, -1 do
        if db.stops[i].key:lower():find(args:lower(), 1, true) then table.remove(db.stops, i) end
    end
    say("Removed matching stops.")
end

function handlers.clearroute() db.route = {}; routeIndex = 0; clearActive(); say("Route cleared.") end
function handlers.clear() routeIndex = 0; clearActive() end

function handlers.reset()
    db.arrowPos, db.barPos = nil, nil
    bar:ClearAllPoints()
    bar:SetPoint("TOP", UIParent, "TOP", 0, -60)
    arrow:ClearAllPoints()
    arrow:SetPoint("TOP", UIParent, "TOP", 0, -140)
end

function handlers.auto(args)
    local v = args:lower()
    if v == "on" then db.autoStops = true elseif v == "off" then db.autoStops = false
    else db.autoStops = not (db.autoStops ~= false) end
    say("Auto stops from learned data: " .. ((db.autoStops ~= false) and "on" or "off"))
end

function handlers.learned(args)
    local n = 0
    for title, e in pairs(db.learned) do
        if args == "" or title:lower():find(args:lower(), 1, true) then
            n = n + 1
            print(string.format("  %s%s%s  giver: %s  turn-in: %s  spots: %d",
                title, e.level and (" [" .. e.level .. "]") or "", e.zone and (" - " .. e.zone) or "",
                e.pickup and e.pickup.npc or "?", e.turnin and e.turnin.npc or "?", #(e.spots or {})))
        end
    end
    if n == 0 then say("Nothing learned yet. Open a quest, or just play with quests in your log.") end
end

-- /fq want <quest>: queue a learned quest's pickup so /fq plan includes it
function handlers.want(args)
    for title, e in pairs(db.learned) do
        if e.pickup and title:lower():find(args:lower(), 1, true) then
            local wp = { map = e.pickup.map, x = e.pickup.x, y = e.pickup.y, stage = 1, key = title, title = title }
            for i = #db.stops, 1, -1 do
                if db.stops[i].key == title and db.stops[i].stage == 1 then table.remove(db.stops, i) end
            end
            table.insert(db.stops, wp)
            say("Queued pickup for " .. title .. (e.pickup.npc and (" from " .. e.pickup.npc) or "") .. ".")
            return
        end
    end
    say("No learned pickup location for '" .. args .. "'.")
end

function handlers.unlearn(args)
    for title in pairs(db.learned) do
        if title:lower():find(args:lower(), 1, true) then db.learned[title] = nil end
    end
    say("Forgot learned data for matching quests.")
end

function handlers.area(args)
    local lvl = planLevel()
    local lv = args:match("^level%s+(%d+)$")
    if lv then lvl = tonumber(lv); db.planLevel = lvl; say("Planning for level " .. lvl .. " (/fq area level auto to follow your real level).") end
    if args:lower() == "level auto" then db.planLevel = nil; lvl = UnitLevel("player") or 1 end
    if args:lower() == "off" then db.area = nil; say("Area cleared."); if FQ_TeamLocalChange then FQ_TeamLocalChange() end return end

    if args == "" or lv or args:lower() == "level auto" then
        local faction = UnitFactionGroup and UnitFactionGroup("player")
        local f = faction == "Alliance" and "A" or (faction == "Horde" and "H" or nil)
        local list = {}
        for _, z in ipairs(ZONES) do
            if (not z[4] or not f or z[4] == f) and lvl >= z[2] - 2 and lvl <= z[3] + 2 then
                list[#list + 1] = z
            end
        end
        table.sort(list, function(a, b)
            return math.abs(lvl - (a[2] + a[3]) / 2) < math.abs(lvl - (b[2] + b[3]) / 2)
        end)
        lastAreaList = list
        if #list == 0 then say("No areas listed for level " .. lvl .. ".") return end
        say("Areas for level " .. lvl .. " (best fit first). Pick one with /fq area <number or name>:")
        for i, z in ipairs(list) do
            local mark = (lvl >= z[2] and lvl <= z[3]) and "|cff55ff55" or "|cffffff55"
            print(string.format("  %d. %s%s|r  (%d-%d)%s", i, mark, z[1], z[2], z[3],
                db.area == z[1] and "  <- current" or ""))
        end
        return
    end

    local z = findZone(args)
    if not z then say("No area matches '" .. args .. "'. Run /fq area to list them.") return end
    db.area = z[1]
    db.suggestPickups = true
    if FQ_TeamLocalChange then FQ_TeamLocalChange() end
    say(string.format("Area set: %s (%d-%d).", z[1], z[2], z[3]))
    local ent = areaEntrance()
    if ent then
        setActive(ent)
        say("Heading to the " .. (ent.learned and "learned" or "saved") .. " entrance. Then /fq plan.")
    else
        say("No entrance known yet. Travel there and use /fq entrance here at the quest hub; I'll also learn quest givers as you play.")
    end
end

-- /fq entrance here | <x> <y>  : save the entrance for the chosen area
function handlers.entrance(args)
    if not db.area then say("Choose an area first: /fq area.") return end
    local map, pos = playerWorldPos()
    if not map then say("Can't determine your position.") return end
    local x, y = args:match("^([%d%.]+)[%s,]+([%d%.]+)$")
    if args:lower() == "here" then
        db.entrances[db.area] = { map = map, x = pos.x, y = pos.y }
    elseif x then
        db.entrances[db.area] = { map = map, x = tonumber(x) / 100, y = tonumber(y) / 100 }
    elseif args:lower() == "clear" then
        db.entrances[db.area] = nil
        say("Entrance cleared.") return
    else
        say("/fq entrance here | <x> <y> | clear   (coordinates in the zone you're standing in)") return
    end
    say("Entrance saved for " .. db.area .. ".")
end

function handlers.style() say("The compass bar has been removed. The rotating arrow is the guide.") end

function handlers.minimap(args)
    local v = args:lower()
    if v == "show" then db.minimap.hide = false elseif v == "hide" then db.minimap.hide = true
    else db.minimap.hide = not db.minimap.hide end
    applyMinimapButton()
    say("Minimap button " .. (db.minimap.hide and "hidden" or "shown") .. ".")
end

---------------------------------------------------------------------------
-- Settings panel (/fq options, shift-click the minimap button, or the game's
-- own options list). Every option in one place.
---------------------------------------------------------------------------
local opt = CreateFrame("Frame", "ForeverQuestingOptions", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
opt:SetWidth(360)
opt:SetFrameStrata("DIALOG")
opt:SetPoint("CENTER")
opt:SetScale(0.9)
opt:SetMovable(true)
opt:EnableMouse(true)
opt:SetClampedToScreen(true)
opt:RegisterForDrag("LeftButton")
opt:SetScript("OnDragStart", opt.StartMoving)
opt:SetScript("OnDragStop", opt.StopMovingOrSizing)
if opt.SetBackdrop then
    opt:SetBackdrop({
        bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
        edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
        tile = true, tileSize = 32, edgeSize = 32,
        insets = { left = 11, right = 12, top = 12, bottom = 11 },
    })
end
do
    local solid = opt:CreateTexture(nil, "BACKGROUND", nil, -8)
    solid:SetColorTexture(0.08, 0.07, 0.05, 1)
    solid:SetPoint("TOPLEFT", 8, -8)
    solid:SetPoint("BOTTOMRIGHT", -8, 8)
    opt:SetToplevel(true)
end
opt:Hide()
table.insert(UISpecialFrames, "ForeverQuestingOptions")

local optTitle = opt:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
optTitle:SetPoint("TOP", 0, -18)
optTitle:SetText("QUESTright")
local optClose = CreateFrame("Button", nil, opt, "UIPanelCloseButton")
optClose:SetPoint("TOPRIGHT", -6, -6)

local refreshers, refreshing = {}, false
local oy = -50
local function refreshOptions()
    if not db then return end
    refreshing = true
    for _, fn in ipairs(refreshers) do fn() end
    refreshing = false
end

local function optHeader(text)
    oy = oy - 6
    local fs = opt:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    fs:SetPoint("TOPLEFT", 22, oy)
    fs:SetText(text)
    oy = oy - 20
end

-- col: nil = full row; 1 / 2 = left / right half (the row ends after column 2). tip: tooltip text
local function optCheck(label, get, set, col, tip)
    local cb = CreateFrame("CheckButton", nil, opt, "UICheckButtonTemplate")
    cb:SetSize(24, 24)
    cb:SetPoint("TOPLEFT", col == 2 and 186 or 20, oy)
    local fs = opt:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    fs:SetPoint("LEFT", cb, "RIGHT", 4, 1)
    -- labels stay inside the window, whatever font your UI uses (too long: cut with "...";
    -- the full text is in the tooltip)
    fs:SetWidth((col == 1 or col == 2) and 136 or 296)
    fs:SetJustifyH("LEFT")
    if fs.SetWordWrap then fs:SetWordWrap(false) end
    if fs.SetMaxLines then fs:SetMaxLines(1) end
    fs:SetText(label)
    cb:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(label, 1, 1, 1, 1, true)
        if tip then GameTooltip:AddLine(tip, 0.8, 0.8, 0.8, true) end
        GameTooltip:Show()
    end)
    cb:SetScript("OnLeave", function() GameTooltip:Hide() end)
    cb:SetScript("OnClick", function(self)
        set(self:GetChecked() and true or false)
        refreshOptions()
    end)
    refreshers[#refreshers + 1] = function() cb:SetChecked(get()) end
    if col ~= 1 then oy = oy - 25 end
end

local sliderCount = 0
local function optSlider(label, lo, hi, step, get, set, fmt)
    sliderCount = sliderCount + 1
    local name = "ForeverQuestingSlider" .. sliderCount
    local sl = CreateFrame("Slider", name, opt, "OptionsSliderTemplate")
    sl:SetPoint("TOPLEFT", 28, oy - 14)
    sl:SetWidth(300)
    sl:SetMinMaxValues(lo, hi)
    sl:SetValueStep(step)
    if sl.SetObeyStepOnDrag then sl:SetObeyStepOnDrag(true) end
    local text = _G[name .. "Text"]
    _G[name .. "Low"]:SetText(fmt(lo))
    _G[name .. "High"]:SetText(fmt(hi))
    sl:SetScript("OnValueChanged", function(self, v)
        v = math.floor(v / step + 0.5) * step
        text:SetText(label .. ": " .. fmt(v))
        if not refreshing then set(v) refreshOptions() end
    end)
    refreshers[#refreshers + 1] = function()
        local v = get()
        sl:SetValue(v)
        text:SetText(label .. ": " .. fmt(v))
    end
    oy = oy - 40
end

local function optButton(label, width, onClick, x)
    local b = CreateFrame("Button", nil, opt, "UIPanelButtonTemplate")
    b:SetSize(width, 22)
    b:SetPoint("TOPLEFT", x or 22, oy)
    b:SetText(label)
    b:SetScript("OnClick", onClick)
    return b
end

local function pct(v) return string.format("%d%%", v * 100) end
local function plain(v) return tostring(v) end
local function yd(v) return v .. " yd" end

-- HUD
optHeader("Guide")
optCheck("Open the guide when I get a destination", function() return db.autoHud ~= false end, function(v) db.autoHud = v end, nil,
    "Shows the guide window by itself when a route or waypoint starts.")
local function sizeFmt(v) return string.format("%.1fx", v) end
optSlider("Arrow size (arrow and its text)", 0.5, 3, 0.1, function() return db.arrowScale or 1.5 end,
    function(v) db.arrowScale = v; FQ_ApplyScales() end, sizeFmt)
local ARROW_MODES = { [0] = "off", "short", "full" }
local ARROW_MODE_NAMES = { off = "Off", short = "Short", full = "Full" }
optSlider("Text under the arrow", 0, 2, 1, function()
        local m = FQ_ArrowTextMode()
        return m == "off" and 0 or m == "full" and 2 or 1
    end,
    function(v) db.arrowText = ARROW_MODES[math.floor(v + 0.5)] or "short"; FQ_ApplyArrowText() end,
    function(v) return ARROW_MODE_NAMES[ARROW_MODES[math.floor(v + 0.5)] or "short"] end)
optSlider("Arrow text size", 0.6, 1.5, 0.05, function() return db.arrowTextScale or 1 end,
    function(v) db.arrowTextScale = v; FQ_ApplyArrowText() end, function(v) return string.format("%.2fx", v) end)
optCheck("Arrow shows the step name", function() return db.arrowName ~= false end,
    function(v) db.arrowName = v; FQ_ApplyArrowText() end, 1, "The name over the distance, e.g. \"pickup: Stinky's Escape\".")
optCheck("Arrow shows distance", function() return db.arrowDist ~= false end,
    function(v) db.arrowDist = v; FQ_ApplyArrowText() end, 2, "The yards to go (and \"You're here\" when you arrive).")
optSlider("Guide window size", 0.4, 2, 0.05, function() return db.guideScale or 1.15 end,
    function(v) db.guideScale = v; FQ_ApplyScales() end, function(v) return string.format("%.2fx", v) end)
local function pct(v) return math.floor(v * 100 + 0.5) .. "%" end
optSlider("Guide background opacity", 0, 1, 0.05, function() return db.guideBg or 1 end,
    function(v) db.guideBg = v; FQ_ApplyScales() end, pct)
optSlider("Guide window opacity (text and buttons too)", 0.3, 1, 0.05, function() return db.guideAlpha or 1 end,
    function(v) db.guideAlpha = v; FQ_ApplyScales() end, pct)

-- Guide
optHeader("Arrow and sound")
optSlider("Arrival distance", 5, 40, 1, function() return db.arrive or ARRIVE_YARDS end, function(v) db.arrive = v end, yd)
optCheck("Play a sound on arrival", function() return db.sound ~= false end, function(v) db.sound = v end)
optCheck("Show minimap button", function() return not db.minimap.hide end, function(v) db.minimap.hide = not v; applyMinimapButton() end)

-- Planning and hints
optHeader("Planning and hints")
local questieStatus = opt:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
questieStatus:SetPoint("TOPLEFT", 26, oy)
refreshers[#refreshers + 1] = function() questieStatus:SetText("Questie data: " .. FQ_QuestieStatus()) end
oy = oy - 18
optCheck("Use Questie's data if installed", function() return db.useQuestie ~= false end, function(v) db.useQuestie = v end, nil,
    "QUESTright has its own quest data; Questie's is used too when it's installed.")
optCheck("Leveling path picks my area", function() return db.pathAutoSwitch == true end, function(v) db.pathAutoSwitch = v end, nil,
    "The leveling path switches your questing area automatically as you level.")
optCheck("Steer round water and mountains", function() return db.trailRoute ~= false end, function(v) db.trailRoute = v end, nil,
    "Uses ground you have travelled before to lead the arrow round obstacles.")
optSlider("How I quest", 0, 1, 1, function() return (FQ_QuestMode and FQ_QuestMode() == "coop") and 1 or 0 end,
    function(v) if FQ_SetQuestMode then FQ_SetQuestMode(v >= 0.5 and "coop" or "solo", true) end end,
    function(v) return v >= 0.5 and "Co-op" or "Solo" end)
optCheck("Plan flights for long trips", function() return db.flightPlans ~= false end, function(v) db.flightPlans = v end)
optCheck("Add stops from learned quest data", function() return db.autoStops ~= false end, function(v) db.autoStops = v end)
optSlider("Nearby-stop hint radius", 50, 400, 10, function() return db.nearby or NEARBY_YARDS end, function(v) db.nearby = v end, yd)
optCheck("Suggest new quests in my area", function() return db.suggestPickups == true end,
    function(v) db.suggestPickups = v and true or nil; if FQ_Replan and db.route and #db.route > 0 then FQ_Replan(true) end end, nil,
    "Adds new quests to pick up in your chosen area or dungeon. Off: only the quests in your log.")
optCheck("Include group quests (elite)", function() return db.inclGroup == true end,
    function(v) db.inclGroup = v and true or nil; if FQ_Replan and db.route and #db.route > 0 then FQ_Replan(true) end end, nil,
    "Suggests elite quests that need a group. Off: they're left out of your route.")
optCheck("Include dungeon quests", function() return db.inclDungeon == true end,
    function(v) db.inclDungeon = v and true or nil; if FQ_Replan and db.route and #db.route > 0 then FQ_Replan(true) end end, nil,
    "Suggests quests for dungeons (picked up out in the world). Off: only when you pick a dungeon in Guides > Dungeons.")
optCheck("Also suggest quests 2-4 levels higher", function() return db.allowHigh == true end,
    function(v) db.allowHigh = v end, nil, "These are shown with a warning.")
optCheck("Plan for my real level", function() return db.planLevel == nil end,
    function(v) db.planLevel = (not v) and (UnitLevel("player") or 1) or nil end)
optSlider("Planning level", 1, 80, 1, function() return planLevel() end, function(v) db.planLevel = v end, plain)

-- Helpers while questing (two to a row)
optCheck("Auto accept / turn in", function() return db.autoQuest == true end, function(v) db.autoQuest = v end, 1,
    "Accepts quests in your route (and quests the team leader shares) and turns in finished ones. Never picks a reward for you when there's a choice. Hold Shift when talking to the NPC to do it yourself.")
optCheck("Share quests I accept", function() return db.autoShareTeam ~= false end, function(v) db.autoShareTeam = v end, 2,
    "When you're the team leader, a quest you accept is shared with the party.")
optCheck("Wait for my party", function() return db.teamWait ~= false end, function(v) db.teamWait = v end, nil,
    "When you're the team leader, the guide stays on a step until party members who are with you have done it too. Nobody is waited for when they're offline, far away, can't do the step or make no progress for a while. Skip always goes on.")
optCheck("Quest item button", function() return db.itemButton ~= false end,
    function(v) db.itemButton = v; if FQ_ItemButtonUpdate then FQ_ItemButtonUpdate(db.route and db.route[routeIndex]) end end, 1,
    "A button beside the guide for the quest item this step needs (also a key binding: Use quest item).")
optCheck("Trainer / repair reminders", function() return db.reminders ~= false end, function(v) db.reminders = v end, 2,
    "Reminds you about new spells at your class trainer (every 2 levels), low durability and nearly full bags.")
optCheck("Arrow to objective spots", function() return db.objectiveSpots ~= false end, function(v) db.objectiveSpots = v end, 1,
    "On 'do' steps the arrow points at the nearest place to find what you still need (mobs, objects, drops), and moves on to the next spot once you've been there.")
optCheck("Quest log click points", function() return db.logClick ~= false end, function(v) db.logClick = v end, 2,
    "Clicking a quest in the game's quest log moves the guide to that quest (or points the arrow at it if it isn't in your route). Shift, Ctrl and Alt-clicks work as usual.")
optCheck("Show last session at login", function() return db.sessionSummary ~= false end, function(v) db.sessionSummary = v end, nil,
    "When you log in, one chat line sums up your last session. /fq summary shows this session any time.")

-- Area
-- (your questing area is chosen and cleared in the area picker; the route in the guide)
-- Maintenance
optHeader("Maintenance")
optButton("Reset positions", 120, function() if SlashCmdList.FOREVERQUESTING then SlashCmdList.FOREVERQUESTING("reset") end refreshOptions() end)
local forgetBtn
forgetBtn = optButton("Forget learned data", 140, function(self)
    if not self.armed then
        self.armed = true
        self:SetText("Click again to confirm")
        C_Timer.After(4, function() self.armed = false; self:SetText("Forget learned data") end)
    else
        db.learned, db.done = {}, {}
        self.armed = false
        self:SetText("Forget learned data")
        say("Learned quest data cleared.")
    end
end, 150)
oy = oy - 30
optButton("Restore all defaults", 160, function()
    db.hud = { shown = false, locked = false, scale = 1.5, alpha = 0.8 }
    db.style, db.autoStops, db.sound, db.arrive, db.nearby, db.planLevel = nil, nil, nil, nil, nil, nil
    db.minimap.hide = false
    db.arrowScale, db.barScale, db.guideScale, db.guideWidth, db.guideBg, db.guideAlpha = nil, nil, nil, nil, nil, nil
    db.arrowText, db.arrowTips, db.arrowTextScale, db.arrowName, db.arrowDist = nil, nil, nil, nil, nil
    FQ_ApplyScales()
    applyHud(); applyStyle(); applyMinimapButton()
    refreshOptions()
    say("Settings restored (learned data and saved stops kept).")
end)
optButton("Clean up quest log...", 150, function() if FQ_OpenCleanup then FQ_OpenCleanup(true) end end, 190)
oy = oy - 34
opt:SetHeight(-oy + 12)
-- shrink the Settings window to fit small screens / big UI scales
local function fitOptions(self)
    local sh = UIParent:GetHeight() or 768
    local h = self:GetHeight()
    self:SetScale(math.min(0.9, (sh - 30) / h))
end

opt:SetScript("OnShow", function(self) fitOptions(self); refreshOptions() end)

function FQ_ToggleOptions()
    if opt:IsShown() then opt:Hide() else opt:Show() end
end

-- Entry in the game's own options list, if this client has one.
pcall(function()
    local panel = CreateFrame("Frame")
    panel.name = "QUESTright"
    local b = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
    b:SetSize(160, 24)
    b:SetPoint("TOPLEFT", 16, -16)
    b:SetText("Open settings")
    b:SetScript("OnClick", function()
        for _, f in ipairs({ SettingsPanel, InterfaceOptionsFrame, GameMenuFrame }) do
            if f and f:IsShown() and HideUIPanel then pcall(HideUIPanel, f) end
        end
        opt:Show()
    end)
    if Settings and Settings.RegisterCanvasLayoutCategory then
        Settings.RegisterAddOnCategory(Settings.RegisterCanvasLayoutCategory(panel, panel.name))
    elseif InterfaceOptions_AddCategory then
        InterfaceOptions_AddCategory(panel)
    end
end)

function handlers.options() FQ_ToggleOptions() end
handlers.config = handlers.options

---------------------------------------------------------------------------
-- Guide window: the main, friendly interface. Shows the current step in plain
-- words, ticks steps off as you accept / finish / turn in quests, and has
-- buttons for everything (no commands needed).
---------------------------------------------------------------------------
local ACTION = {
    [1] = { "ACCEPT QUEST", "|cffffd100", "Accept" },
    [2] = { "DO THE QUEST", "|cff4da6ff", "Do" },
    [3] = { "TURN IN", "|cff55ff55", "Turn in" },
}
local TRAVEL = { "TRAVEL", "|cffff9933", "Travel" }
function actionFor(step)
    if step.entrance then return TRAVEL end
    return ACTION[step.stage] or TRAVEL
end

function makePanel(name, w, h)
    local f = CreateFrame("Frame", name, UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
    f:SetSize(w, h)
    f:SetFrameStrata("MEDIUM")
    f:SetMovable(true)
    f:EnableMouse(true)
    f:SetClampedToScreen(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local pt, _, rp, x, y = self:GetPoint()
        db.pos = db.pos or {}
        db.pos[name] = { pt, rp, x, y }
    end)
    if f.SetBackdrop then
        f:SetBackdrop({
            bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
            edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
            edgeSize = 14, insets = { left = 4, right = 4, top = 4, bottom = 4 },
        })
        f:SetBackdropColor(0.05, 0.05, 0.1, 1)
    end
    -- solid fill so nothing behind the window shows through
    local solid = f:CreateTexture(nil, "BACKGROUND", nil, -8)
    solid:SetColorTexture(0.05, 0.05, 0.1, 1)
    solid:SetPoint("TOPLEFT", 3, -3)
    solid:SetPoint("BOTTOMRIGHT", -3, 3)
    f.solid = solid
    f:SetToplevel(true)
    local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", -2, -2)
    f:Hide()
    return f
end

function mkButton(parent, label, w, h)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetSize(w, h or 22)
    b:SetText(label)
    return b
end

function mkText(parent, template, w, justify)
    local fs = parent:CreateFontString(nil, "OVERLAY", template)
    if w then fs:SetWidth(w) end
    fs:SetJustifyH(justify or "LEFT")
    fs:SetWordWrap(true)
    return fs
end

local GW = 292
guide = makePanel("ForeverQuestingGuide", 320, 350)
guide:SetPoint("LEFT", UIParent, "LEFT", 30, 60)

guide.title = mkText(guide, "GameFontNormal")
guide.title:SetPoint("TOPLEFT", 14, -12)
guide.title:SetText("QUESTright")
guide.ver = mkText(guide, "GameFontDisableSmall")
do
    local getMeta = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
    local v = getMeta and getMeta(ADDON, "Version")
    guide.ver:SetText(v and ("v" .. v) or "")
    guide.ver:SetPoint("TOPLEFT", 14 + guide.title:GetStringWidth() + 6, -15)
end
guide.areaText = mkText(guide, "GameFontHighlightSmall", 150, "RIGHT")
guide.areaText:SetPoint("TOPRIGHT", -30, -14)

guide.barBG = guide:CreateTexture(nil, "BACKGROUND")
guide.barBG:SetColorTexture(0, 0, 0, 0.6)
guide.barBG:SetSize(GW, 8)
guide.barBG:SetPoint("TOPLEFT", 14, -34)
guide.barFill = guide:CreateTexture(nil, "ARTWORK")
guide.barFill:SetColorTexture(0.2, 0.8, 0.4, 1)
guide.barFill:SetHeight(8)
guide.barFill:SetPoint("TOPLEFT", guide.barBG, "TOPLEFT")

guide.stepNo = mkText(guide, "GameFontDisableSmall", GW)
guide.stepNo:SetPoint("TOPLEFT", 14, -46)
guide.action = mkText(guide, "GameFontNormalLarge", GW)
guide.action:SetPoint("TOPLEFT", 18, -60)
guide.name = mkText(guide, "GameFontHighlightLarge", GW)
guide.name:SetPoint("TOPLEFT", 18, -78)
guide.name:SetMaxLines(2)
guide.how = mkText(guide, "GameFontHighlight", GW)
guide.how:SetPoint("TOPLEFT", 14, -122)
guide.how:SetMaxLines(9)
guide.sub = mkText(guide, "GameFontDisableSmall", GW)
guide.sub:SetPoint("TOPLEFT", 14, -192)
guide.hint = mkText(guide, "GameFontNormalSmall", GW)
guide.hint:SetPoint("TOPLEFT", 14, -208)
guide.hint:SetTextColor(1, 0.9, 0.5)
guide.hint:SetMaxLines(12)
guide.team = mkText(guide, "GameFontHighlightSmall", GW)   -- party progress on this step
guide.team:SetMaxLines(4)
guide.remind = mkText(guide, "GameFontNormalSmall", GW)    -- trainer / repair / bag reminders
guide.remind:SetTextColor(0.6, 0.85, 1)
guide.remind:SetMaxLines(3)

-- soft panels behind the instruction and hint text, and a colour accent for the action type
guide.howBG = guide:CreateTexture(nil, "BACKGROUND", nil, -7)
guide.howBG:SetColorTexture(0.11, 0.14, 0.24, 1)
guide.hintBG = guide:CreateTexture(nil, "BACKGROUND", nil, -7)
guide.hintBG:SetColorTexture(0.20, 0.16, 0.07, 1)
guide.accent = guide:CreateTexture(nil, "ARTWORK")
guide.accent:SetSize(4, 34)
guide.accent:SetPoint("TOPLEFT", 8, -60)
guide.band = guide:CreateTexture(nil, "BACKGROUND", nil, -7)
guide.band:SetPoint("TOPLEFT", 14, -57)
guide.band:SetSize(GW, 22)
guide.sep1 = guide:CreateTexture(nil, "ARTWORK")
guide.sep1:SetColorTexture(0.35, 0.4, 0.6, 0.55)
guide.sep1:SetSize(GW, 1)
guide.sep2 = guide:CreateTexture(nil, "ARTWORK")
guide.sep2:SetColorTexture(0.35, 0.4, 0.6, 0.55)
guide.sep2:SetSize(GW, 1)
guide.upLabel = mkText(guide, "GameFontNormalSmall", GW)
guide.upLabel:SetPoint("TOPLEFT", 14, -278)
guide.upLabel:SetText("Coming up")
guide.up = {}
for i = 1, 4 do
    local fs = mkText(guide, "GameFontHighlightSmall", GW)
    fs:SetPoint("TOPLEFT", 14, -292 - (i - 1) * 13)
    fs:SetMaxLines(1)
    guide.up[i] = fs
end

guide.back = mkButton(guide, "< Back", 90)
guide.back:SetPoint("TOPLEFT", 14, -354)
guide.skip = mkButton(guide, "Skip >", 90)
guide.skip:SetPoint("LEFT", guide.back, "RIGHT", 6, 0)
guide.replan = mkButton(guide, "Rebuild", 96)
guide.replan:SetPoint("LEFT", guide.skip, "RIGHT", 6, 0)

guide.areasBtn = mkButton(guide, "Area", 70)
guide.areasBtn:SetPoint("TOPLEFT", 14, -380)
guide.settingsBtn = mkButton(guide, "Settings", 90)
guide.settingsBtn:SetPoint("LEFT", guide.areasBtn, "RIGHT", 6, 0)

-- Shown instead of a step when there is no route yet.
guide.emptyText = mkText(guide, "GameFontHighlight", GW, "CENTER")
guide.emptyText:SetPoint("TOPLEFT", 14, -70)
guide.empty1 = mkButton(guide, "", 220, 28)
guide.empty1:SetPoint("TOP", guide, "TOP", 0, -170)
guide.empty2 = mkButton(guide, "", 220, 24)
guide.empty2:SetPoint("TOP", guide, "TOP", 0, -206)

local stepEls = { guide.accent, guide.band, guide.sep1, guide.howBG, guide.stepNo, guide.action, guide.name, guide.how, guide.sub, guide.hint, guide.upLabel,
                  guide.back, guide.skip, guide.replan, guide.barBG, guide.barFill }
for _, fs in ipairs(guide.up) do stepEls[#stepEls + 1] = fs end
local emptyEls = { guide.emptyText, guide.empty1, guide.empty2 }

-- A step is done when the quest log says so: accepted, objectives complete, turned in.
local function stepDone(step)
    if step.entrance then return FQ_InArea() end
    if not step.key then return false end
    local inLog, complete = FQ_StepState(step)
    if step.stage == 1 then
        return inLog and true or false
    elseif step.stage == 2 then return complete or not inLog
    else return not inLog end
end

-- A new plan because your quest log changed. Not while the party is still busy with this step:
-- it would take the step away from them. Then it's made when the step is over.
local replanDue = false
function FQ_AutoReplan()
    replanDue = false
    if active and FQ_TeamHolding and FQ_TeamHolding(active) then replanDue = true return end
    FQ_Replan(true)
end

function FQ_CheckProgress()
    if not db then return end
    if FQ_TeamMirroring and FQ_TeamMirroring() then return end   -- the leader moves the steps
    if not FQ_LogTrusted() then return end                       -- a loading screen: look again later
    if FQ_RestoreUnlocked then FQ_RestoreUnlocked() end
    if FQ_SweepRoute then FQ_SweepRoute() end
    local guard = 0
    while routeIndex > 0 and active and guard < 20 and stepDone(active) and not (FQ_TeamHold and FQ_TeamHold(active)) do
        guard = guard + 1
        if FQ_SessionStep then FQ_SessionStep() end
        if not nextInRoute() then break end
    end
    if replanDue and guard > 0 then FQ_AutoReplan() end
    if guard > 0 and FQ_SweepRoute then FQ_SweepRoute(true) end   -- (the new step may be one you can't take yet)
    if active and active.stage == 1 and active.key and routeIndex > 0 and active == db.route[routeIndex] then FQ_MakeRoom() end
end

-- quests in your log, and how many fit
function FQ_LogRoom()
    local n = 0
    for i = 1, logCount() do
        local t, _, header = logInfo(i)
        if t and not header then n = n + 1 end
    end
    local max = QL and QL.GetMaxNumQuestsCanAccept and QL.GetMaxNumQuestsCanAccept()
    if type(max) ~= "number" or max < 1 then max = MAX_QUESTLOG_QUESTS or MAX_QUESTS or 20 end
    return n, max
end
-- The next step is a pick-up but your log is full: the next hand-in comes first, then the
-- pick-ups (with any of their own steps from before that hand-in).
function FQ_MakeRoom()
    local n, max = FQ_LogRoom()
    if n < max then return end
    local r, moved, hand, behind = db.route, 0, nil, 0      -- behind: how many wait after this hand-in
    for _ = 1, 40 do
        local st = r[routeIndex]
        if not (st and st.stage == 1 and st.key) then break end
        local j
        for k = routeIndex + 1, #r do
            if r[k].stage == 3 and r[k].key and not (r[k].key == st.key and r[k].qid == st.qid) and FQ_StepState(r[k]) then j = k break end
        end
        if not j then break end                 -- nothing to hand in: the hint says the log is full
        local take = {}
        for k = j - 1, routeIndex, -1 do
            if r[k].key == st.key and r[k].qid == st.qid then table.insert(take, 1, table.remove(r, k)) end
        end
        j = j - #take
        if r[j] ~= hand then hand, behind = r[j], 0 end
        for i, t in ipairs(take) do table.insert(r, math.min(j + behind + i, #r + 1), t) end
        behind = behind + #take
        moved = moved + #take
    end
    if moved > 0 then
        routeIndex = routeIndex - 1
        nextInRoute()
    end
end
local function logFullText()
    local n, max = FQ_LogRoom()
    if n >= max then return string.format("|cffff9933Your quest log is full (%d of %d):|r hand in or abandon a quest first.", n, max) end
end
FQ_LogFullText = logFullText

local function setupEmpty(btn, label, fn)
    if label then btn:SetText(label); btn.fn = fn; btn:Show() else btn:Hide() end
end
guide.empty1:SetScript("OnClick", function(self) if self.fn then self.fn() end end)
guide.empty2:SetScript("OnClick", function(self) if self.fn then self.fn() end end)

-- Stack the text blocks under each other so nothing overlaps or gets clipped, and size the
-- panel to the content (the old fixed positions cut off long travel/turn-in text).
local function placeButtons(y, withNav)
    local function at(b, x, yy, w, h) if b then b:ClearAllPoints(); b:SetPoint("TOPLEFT", guide, "TOPLEFT", x, -yy); b:SetSize(w, h) end end
    guide.sep2:ClearAllPoints(); guide.sep2:SetPoint("TOPLEFT", guide, "TOPLEFT", 14, -y)
    y = y + 8
    local half = (GW - 4) / 2
    local third = (GW - 8) / 3
    local quarter = (GW - 12) / 4
    if withNav then
        at(guide.back, 14, y, half, 28)
        at(guide.skip, 14 + half + 4, y, half, 28)
        y = y + 34
        at(guide.replan, 14, y, half, 22)
        at(guide.shareBtn, 14 + half + 4, y, half, 22)
        y = y + 26
        at(guide.teamBtn, 14, y, half, 22)
        at(guide.stopBtn, 14 + half + 4, y, half, 22)
    else
        at(guide.shareBtn, 14, y, third, 22)
        at(guide.teamBtn, 14 + third + 4, y, third, 22)
        at(guide.stopBtn, 14 + 2 * (third + 4), y, third, 22)
    end
    y = y + 26
    -- "Clean up log (N)": only when your log holds quests you don't need
    local cn = guide.cleanBtn and FQ_CleanupCount and FQ_CleanupCount() or 0
    guide.cleanN = cn
    if guide.cleanBtn then
        if cn > 0 then
            guide.cleanBtn:SetText("Clean up log (" .. cn .. ")")
            at(guide.cleanBtn, 14, y, GW, 22)
            guide.cleanBtn:Show()
            y = y + 26
        else
            guide.cleanBtn:Hide()
        end
    end
    at(guide.areasBtn, 14, y, quarter, 22)
    at(guide.wpBtn, 14 + (quarter + 4), y, quarter, 22)
    at(guide.guidesBtn, 14 + 2 * (quarter + 4), y, quarter, 22)
    at(guide.settingsBtn, 14 + 3 * (quarter + 4), y, quarter, 22)
    return y + 22
end

-- Stack the blocks under each other so nothing overlaps or gets clipped, and size the panel
-- to the content.
local function layoutGuide()
    local y = 78
    local function put(el, h, gap) el:ClearAllPoints(); el:SetPoint("TOPLEFT", guide, "TOPLEFT", 18, -y); y = y + (h or 0) + (gap or 0) end
    put(guide.name, math.max(guide.name:GetStringHeight() or 0, 18), 4)
    put(guide.sub, math.max(guide.sub:GetStringHeight() or 0, 12), 10)
    -- instruction box
    local hy = y
    y = y + 6
    guide.how:ClearAllPoints(); guide.how:SetPoint("TOPLEFT", guide, "TOPLEFT", 20, -y)
    local hh = math.max(guide.how:GetStringHeight() or 0, 14)
    guide.howBG:ClearAllPoints()
    guide.howBG:SetPoint("TOPLEFT", guide, "TOPLEFT", 14, -hy)
    guide.howBG:SetPoint("BOTTOMRIGHT", guide, "TOPLEFT", 14 + GW, -(y + hh + 6))
    y = y + hh + 6 + 10
    -- hint box (only when there is something to say)
    local hint = guide.hint:GetText() or ""
    if hint ~= "" then
        local ty = y
        y = y + 6
        guide.hint:ClearAllPoints(); guide.hint:SetPoint("TOPLEFT", guide, "TOPLEFT", 20, -y)
        local th = guide.hint:GetStringHeight() or 0
        guide.hintBG:ClearAllPoints()
        guide.hintBG:SetPoint("TOPLEFT", guide, "TOPLEFT", 14, -ty)
        guide.hintBG:SetPoint("BOTTOMRIGHT", guide, "TOPLEFT", 14 + GW, -(y + th + 6))
        guide.hintBG:Show()
        y = y + th + 6 + 10
    else
        guide.hintBG:Hide()
    end
    for _, fs in ipairs({ guide.team, guide.remind }) do
        if (fs:GetText() or "") ~= "" then
            fs:Show()
            put(fs, fs:GetStringHeight() or 12, 8)
        else
            fs:Hide()
        end
    end
    guide.sep1:ClearAllPoints(); guide.sep1:SetPoint("TOPLEFT", guide, "TOPLEFT", 14, -y)
    y = y + 8
    put(guide.upLabel, 12, 2)
    for i = 1, 4 do put(guide.up[i], 12, 1) end
    y = y + 8
    guide:SetHeight(placeButtons(y, true) + 14)
end

-- Width is adjustable: drag the grip in the bottom-right corner (double-click it to reset).
-- The height always follows the content.
local GUIDE_MIN_W, GUIDE_MAX_W, GUIDE_DEF_W = 280, 640, 320
function FQ_SetGuideWidth(w)
    w = math.floor(math.max(GUIDE_MIN_W, math.min(GUIDE_MAX_W, w or GUIDE_DEF_W)) + 0.5)
    GW = w - 28
    guide:SetWidth(w)
    for _, fs in ipairs({ guide.stepNo, guide.action, guide.name, guide.how, guide.sub, guide.hint, guide.team, guide.remind, guide.upLabel, guide.emptyText }) do
        fs:SetWidth(GW)
    end
    for _, fs in ipairs(guide.up) do fs:SetWidth(GW) end
    guide.barBG:SetWidth(GW)
    guide.band:SetWidth(GW)
    guide.sep1:SetWidth(GW)
    guide.sep2:SetWidth(GW)
    guide.areaText:SetWidth(math.max(110, GW - 150))
    return w
end

local grip = CreateFrame("Button", nil, guide)
guide.grip = grip
grip:SetSize(16, 16)
grip:SetPoint("BOTTOMRIGHT", -3, 3)
grip:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
grip:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
grip:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
grip:SetScript("OnMouseDown", function(self)
    local x = GetCursorPosition()
    self.startX, self.startW = x, guide:GetWidth()
    self:SetScript("OnUpdate", function()
        local cx = GetCursorPosition()
        local scale = guide:GetEffectiveScale() or 1
        FQ_SetGuideWidth(self.startW + (cx - self.startX) / scale)
        if guideUpdate then guideUpdate() end
    end)
end)
grip:SetScript("OnMouseUp", function(self)
    self:SetScript("OnUpdate", nil)
    if db then db.guideWidth = math.floor(guide:GetWidth() + 0.5) end
end)
grip:SetScript("OnDoubleClick", function()
    if db then db.guideWidth = nil end
    FQ_SetGuideWidth(GUIDE_DEF_W)
    if guideUpdate then guideUpdate() end
end)
grip:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText("Drag to make the window wider or narrower", 1, 1, 1)
    GameTooltip:AddLine("Double-click to reset. Settings > Guide window size changes the overall size.", 0.7, 0.7, 0.7, true)
    GameTooltip:Show()
end)
grip:SetScript("OnLeave", function() GameTooltip:Hide() end)

function guideUpdate()
    if not guide:IsShown() or not db then return end
    guide.areaText:SetText(db.area and ("|cff66ccff" .. db.area .. "|r") or "no area chosen")
    if guide.teamBtn then guide.teamBtn:SetText((FQ_QuestMode and FQ_QuestMode() == "coop") and "Co-op" or "Solo") end
    local route = db.route
    local step = routeIndex > 0 and route[routeIndex] or nil
    for _, el in ipairs(stepEls) do el:SetShown(step ~= nil) end
    for _, el in ipairs(emptyEls) do el:SetShown(step == nil) end
    if FQ_ItemButtonUpdate then FQ_ItemButtonUpdate(step) end
    if not step then
        guide.hintBG:Hide()
        guide.team:Hide(); guide.remind:Hide()
        guide:SetHeight(placeButtons(270, false) + 16)
    end

    local pq = (not step) and FQ_PointedQuest and FQ_PointedQuest()
    if pq and active and active == pq.wp then
        local yards = vectorToWaypoint(active)
        if active.mappin then
            guide.emptyText:SetText("Heading to |cffffd100your map pin|r" .. (yards and (", " .. fmtYards(yards) .. " away") or "") ..
                ". Your route is waiting.")
        else
            guide.emptyText:SetText("Pointing at |cffffd100" .. pq.title .. "|r (" .. pq.what .. ")" ..
                (yards and (", " .. fmtYards(yards) .. " away") or "") .. ". It isn't in your route.")
        end
        setupEmpty(guide.empty1, (db.route and #db.route > 0) and "Back to my route" or "Build my route", function()
            if db.route and #db.route > 0 then FQ_ResumeRoute() else local ok, info = FQ_Replan(true); if not ok then say(info) end end
        end)
        setupEmpty(guide.empty2, "Choose where to quest", function() FQ_OpenPicker() end)
        return
    end
    if not step and db.route and #db.route > 0 and db.activeGuide and db.activeGuide.kind == "quest" then
        guide.emptyText:SetText("|cffffd100Guide:|r " .. tostring(db.activeGuide.name) .. "\n\nYour guide is waiting where you left it.")
        setupEmpty(guide.empty1, "Carry on with my guide", function() FQ_ResumeRoute(); guideUpdate() end)
        setupEmpty(guide.empty2, "Choose where to quest", function() FQ_OpenPicker() end)
        return
    end
    if not step then
        if not db.area then
            local gs = FQ_GuideStatus and FQ_GuideStatus()
            guide.emptyText:SetText((gs and (gs .. "\n\n") or "") .. "How it works: pick up quests the way you normally do. I only use the quests you have picked up and what is in your quest log, and put them in the best order (objectives, then turn-ins) from where you stand.")
            setupEmpty(guide.empty1, "Plan my quest log", function()
                local ok, info = FQ_Replan(true)
                if not ok then say(info) end
            end)
            setupEmpty(guide.empty2, "Choose where to quest", function() FQ_OpenPicker() end)
        else
            local ent = areaEntrance()
            local gs = FQ_GuideStatus and FQ_GuideStatus()
            guide.emptyText:SetText((gs and (gs .. "\n\n") or "") .. "Area: |cff66ccff" .. db.area .. "|r.\n\nPick up quests from the NPCs there. Once they are in your quest log, build your route and I'll plan the best order. I only use quests you have picked up.")
            setupEmpty(guide.empty1, "Build my route", function()
                local ok, info = FQ_Replan(true)
                if not ok then say(info) end
            end)
            if ent then
                setupEmpty(guide.empty2, "Choose another area", function() FQ_OpenPicker() end)
            else
                setupEmpty(guide.empty2, "Set this spot as the quest hub", function()
                    handlers.entrance("here"); FQ_Replan(true)
                end)
            end
        end
        return
    end

    local act = actionFor(step)
    local whose = FQ_TeamMirrorName and FQ_TeamMirrorName()
    guide.stepNo:SetText(string.format("Step %d of %d   |cff888888%d%% done|r%s", routeIndex, #route, math.floor(100 * (routeIndex - 1) / #route),
        whose and ("   |cff55ff55" .. whose .. "'s route|r") or ""))
    guide.barFill:SetWidth(math.max(1, GW * (routeIndex - 1) / #route))
    guide.action:SetText(act[2] .. act[1] .. "|r")
    do
        local hx = act[2]:sub(5, 10)
        guide.accent:SetColorTexture((tonumber(hx:sub(1, 2), 16) or 255) / 255, (tonumber(hx:sub(3, 4), 16) or 255) / 255,
            (tonumber(hx:sub(5, 6), 16) or 255) / 255, 1)
        guide.band:SetColorTexture((tonumber(hx:sub(1, 2), 16) or 255) / 255, (tonumber(hx:sub(3, 4), 16) or 255) / 255,
            (tonumber(hx:sub(5, 6), 16) or 255) / 255, 0.22)
    end
    do
        local nm = step.entrance and (db.area or "your quest area") or (step.key or step.title or "Waypoint")
        if step.entrance and db.area and step.map and not mapIsInZone(step.map, db.area) then
            if not db.entrances[db.area] and guide.fixedStep ~= step then
                -- an old route (saved from an earlier version) points outside the area: rebuild it
                guide.fixedStep = step
                if C_Timer then C_Timer.After(0.1, function() FQ_Replan(true) end) end
            end
            local zi = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(step.map)
            local zn = zi and zi.name
            nm = nm .. " (stop is in " .. ((zn and zn ~= "?") and zn or "another zone") .. ")"
        end
        guide.name:SetText(nm)
    end

    local parts = {}
    local L = step.key and db.learned[step.key]
    if L then
        local who
        if step.stage ~= 2 then who = FQ_LearnedNpc(step.key, step.stage, step.qid) end
        if who then parts[#parts + 1] = who end
    end
    if #parts == 0 and step.npc then parts[1] = step.npc end
    local spot = FQ_ObjectiveTarget and FQ_ObjectiveTarget(step)
    local yards = vectorToWaypoint(spot or step)
    if spot and spot.leader then
        parts[#parts + 1] = (yards and (fmtYards(yards) .. " to ") or "") .. spot.leader .. "'s spot" .. (spot.title and (": " .. spot.title) or "")
    elseif spot then
        local d = yards and (fmtYards(yards) .. " to ") or ""
        if spot.help then parts[#parts + 1] = d .. spot.help
        elseif spot.pickup then parts[#parts + 1] = d .. spot.pickup .. ", who gives this quest"
        elseif spot.inside and IsInInstance and IsInInstance() then parts[#parts + 1] = "inside " .. spot.inside
        elseif spot.inside then parts[#parts + 1] = d .. "the way into " .. spot.inside
        elseif spot.buy then parts[#parts + 1] = d .. spot.buy .. ", who sells " .. spot.title
        else parts[#parts + 1] = d .. "the nearest " .. spot.title .. " spot" .. (spot.spots > 1 and (" (" .. spot.spots .. " known)") or "") end
    else
        parts[#parts + 1] = yards and fmtYards(yards) .. " away" or "in another zone"
    end
    if step.guess then parts[#parts + 1] = "assumed turn-in spot" end
    guide.sub:SetText(table.concat(parts, "   |   "))
    guide.how:SetText(FQ_DescribeStep and FQ_DescribeStep(step, true) or "")

    if step.entrance then
        local ft = FQ_FlightText and FQ_FlightText(step)
        guide.hint:SetText((ft and (ft .. "\n") or "") .. "At the quest hub, look for NPCs with a yellow ! above their head.")
    else
        guide.hint:SetText(buildHintText(step, true))
    end

    for i = 1, 4 do
        local nxt = route[routeIndex + i]
        if nxt then
            local a = actionFor(nxt)
            guide.up[i]:SetText(string.format("%d. %s%s|r  %s", routeIndex + i, a[2], a[3],
                nxt.entrance and (db.area or "area") or (nxt.key or "")))
        else
            guide.up[i]:SetText(i == 1 and "|cff888888That's the last step.|r" or "")
        end
    end
    guide.team:SetText((FQ_TeamProgressText and FQ_QuestMode() == "coop") and FQ_TeamProgressText(step) or "")
    guide.remind:SetText(FQ_ReminderText and FQ_ReminderText() or "")
    guide.back:SetEnabled(routeIndex > 1)
    layoutGuide()
end

guide:SetScript("OnUpdate", function(self, elapsed)
    self.t = (self.t or 0) + elapsed
    if self.t < 0.4 then return end
    self.t = 0
    FQ_CheckProgress()
    guideUpdate()
end)
guide:SetScript("OnShow", function()
    db.preferMini = false
    if db.hud.shown then db.hud.shown = false; applyHud() end
    guideUpdate()
end)
function FQ_GuideRefresh() guideUpdate() end
function FQ_HideGuide() guide:Hide() end
function FQ_GuideShown() return guide:IsShown() end
function FQ_OpenGuide() guide:Show() end

guide.back:SetScript("OnClick", function() handlers.prev(); guideUpdate() end)
-- At a quest giver who shows no yellow ! (an NPC with nothing to offer opens no window,
-- so QUESTright can't ask), Skip becomes "Not offered": it sets aside this NPC's pickups
-- until they're offered. Shift-click skips just this step, as before.
guide.skip:SetScript("OnClick", function() handlers.next(); guideUpdate() end)
guide.replan:SetScript("OnClick", function()
    if FQ_TeamLocalChange then FQ_TeamLocalChange() end      -- your own plan: stop following
    local ok, info = FQ_Replan(true)
    say(ok and "Route rebuilt." or info)
    guideUpdate()
end)
guide.areasBtn:SetScript("OnClick", function() FQ_OpenPicker() end)
guide.settingsBtn:SetScript("OnClick", function() FQ_ToggleOptions() end)

function FQ_ToggleGuide()
    if guide:IsShown() then guide:Hide() else guide:Show() end
end

end
local mapName
do
---------------------------------------------------------------------------
-- Area picker: click where you want to quest
---------------------------------------------------------------------------
local picker = makePanel("ForeverQuestingPicker", 340, 420)
picker:SetPoint("CENTER")
picker:SetFrameStrata("DIALOG")

picker.title = mkText(picker, "GameFontNormalLarge", 300)
picker.title:SetPoint("TOPLEFT", 14, -14)
picker.title:SetText("Where do you want to quest?")
picker.lvlText = mkText(picker, "GameFontHighlight", 160)
picker.lvlText:SetPoint("TOPLEFT", 14, -46)
picker.minus = mkButton(picker, "-", 26)
picker.minus:SetPoint("TOPLEFT", 176, -43)
picker.plus = mkButton(picker, "+", 26)
picker.plus:SetPoint("LEFT", picker.minus, "RIGHT", 4, 0)
picker.auto = mkButton(picker, "My level", 70)
picker.auto:SetPoint("LEFT", picker.plus, "RIGHT", 6, 0)
picker.modeText = mkText(picker, "GameFontHighlight", 220)
picker.modeText:SetPoint("TOPLEFT", 14, -76)
picker.modeBtn = mkButton(picker, "Change", 70)
picker.modeBtn:SetPoint("TOPLEFT", 238, -72)
picker.modeBtn:SetScript("OnClick", function() if FQ_OpenModes then FQ_OpenModes() end end)

local ROWS = 8
picker.rows = {}
for i = 1, ROWS do
    local row = {}
    local y = -106 - (i - 1) * 30
    row.name = mkText(picker, "GameFontHighlight", 150)
    row.name:SetPoint("TOPLEFT", 16, y - 5)
    row.name:SetMaxLines(1)
    row.range = mkText(picker, "GameFontDisableSmall", 60)
    row.range:SetPoint("TOPLEFT", 172, y - 7)
    row.btn = mkButton(picker, "Quest here", 76)
    row.btn:SetPoint("TOPRIGHT", -14, y)
    picker.rows[i] = row
end

picker.note = mkText(picker, "GameFontDisableSmall", 312)
picker.note:SetPoint("TOPLEFT", 14, -354)
picker.note:SetText("Green = right at your level, yellow = a bit off. When you arrive, stand at the quest hub and press the button below so I remember it.")
picker.hub = mkButton(picker, "Set quest hub here", 150)
picker.hub:SetPoint("BOTTOMLEFT", 14, 12)
picker.clear = mkButton(picker, "Clear area", 110)
picker.clear:SetPoint("BOTTOMRIGHT", -14, 12)
picker.clear:SetScript("OnClick", function()
    if not db.area then return end
    local was = db.area
    db.area = nil
    if FQ_TeamLocalChange then FQ_TeamLocalChange() end
    say("Questing area cleared (was " .. was .. "). Your route now comes from your quest log.")
    if FQ_Replan and db.route and #db.route > 0 then FQ_Replan(true) end
    if FQ_PickerRefresh then FQ_PickerRefresh() end
end)

local function listZones(lvl)
    local faction = UnitFactionGroup and UnitFactionGroup("player")
    local f = faction == "Alliance" and "A" or (faction == "Horde" and "H" or nil)
    local list = {}
    for _, z in ipairs(ZONES) do
        if (not z[4] or not f or z[4] == f) and lvl >= z[2] - 2 and lvl <= z[3] + 2 then list[#list + 1] = z end
    end
    table.sort(list, function(a, b)
        return math.abs(lvl - (a[2] + a[3]) / 2) < math.abs(lvl - (b[2] + b[3]) / 2)
    end)
    return list
end

local function chooseArea(z)
    db.area = z[1]
    if FQ_TeamLocalChange then FQ_TeamLocalChange() end
    db.suggestPickups = true
    db.seenWizard = true
    picker:Hide()
    local ok = FQ_Replan(true)
    guide:Show()
    if ok then say("Let's go to " .. z[1] .. ". Follow the arrow.")
    else say("Area set to " .. z[1] .. ". Travel there, stand at the quest hub and press 'Set quest hub here'.") end
end

local function refreshPicker()
    if not db then return end
    local lvl = planLevel()
    picker.lvlText:SetText("Your level: |cffffffff" .. lvl .. "|r" .. (db.planLevel and " (custom)" or ""))
    local coop = FQ_QuestMode and FQ_QuestMode() == "coop"
    picker.modeText:SetText("How: " .. (coop and "|cff55ff55Co-op questing|r" or "|cff66ccffSolo questing|r"))
    local list = listZones(lvl)
    for i = 1, ROWS do
        local row, z = picker.rows[i], list[i]
        if z then
            local good = lvl >= z[2] and lvl <= z[3]
            row.name:SetText((good and "|cff55ff55" or "|cffffff55") .. z[1] .. "|r" .. (db.area == z[1] and "  <" or ""))
            row.range:SetText(z[2] .. "-" .. z[3])
            row.name:Show(); row.range:Show(); row.btn:Show()
            row.btn:SetScript("OnClick", function() chooseArea(z) end)
        else
            row.name:Hide(); row.range:Hide(); row.btn:Hide()
        end
    end
    picker.hub:SetEnabled(db.area ~= nil)
    picker.clear:SetEnabled(db.area ~= nil)
end

picker.minus:SetScript("OnClick", function() db.planLevel = math.max(1, planLevel() - 1); refreshPicker() end)
picker.plus:SetScript("OnClick", function() db.planLevel = math.min(80, planLevel() + 1); refreshPicker() end)
picker.auto:SetScript("OnClick", function() db.planLevel = nil; refreshPicker() end)
picker.hub:SetScript("OnClick", function()
    handlers.entrance("here")
    FQ_Replan(true)
end)
picker:SetScript("OnShow", function() db.seenWizard = true; refreshPicker() end)

function FQ_OpenPicker() picker:Show() end
function FQ_PickerRefresh() if picker:IsShown() then refreshPicker() end end
function FQ_RestorePanels()
    for _, f in ipairs({ guide, picker }) do
        local pos = db.pos and db.pos[f:GetName()]
        if pos then f:ClearAllPoints(); f:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4]) end
    end
end

function handlers.pick() FQ_OpenPicker() end
function handlers.help() usage() end

---------------------------------------------------------------------------
-- Go anywhere: /way, a waypoint window, saved waypoints, map pins and the
-- tracked quest all become HUD destinations.
---------------------------------------------------------------------------
local mapNames
local function findMapByName(name)
    if not (C_Map and C_Map.GetMapInfo) then return end
    if not mapNames then
        mapNames = {}
        -- (Forever's own zones are numbered up to about 2700, so look well past that)
        for id = 1, 4000 do
            local ok, info = pcall(C_Map.GetMapInfo, id)
            if ok and info and info.name and info.name ~= "" then
                local key = FQ_NameKey(info.name)
                local prev = mapNames[key]
                if not prev or (info.mapType == 3 and prev.t ~= 3) then mapNames[key] = { id = id, t = info.mapType } end
            end
        end
    end
    local key = FQ_NameKey(name)
    if key == "" then return end
    local hit = mapNames[key]
    if hit then return hit.id end
    local fm = FQ_ForeverMap(name)
    if fm then return fm end
    for k, v in pairs(mapNames) do
        if k:find(key, 1, true) then return v.id end
    end
end

function mapName(id)
    local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(id)
    return info and info.name or "?"
end

-- "[zone] x y [name]" -> waypoint table, or nil + message
local function parseDestination(args)
    local zone, x, y, title = args:match("^(.-)%s*([%d%.]+)[%s,]+([%d%.]+)%s*(.*)$")
    if not x then return nil, "Use: /way [zone] x y [name]   e.g. /way Stranglethorn Vale 32 27 Booty Bay" end
    local map
    if zone ~= "" then
        map = findMapByName(zone)
        if not map then return nil, "I couldn't find a zone called '" .. zone .. "'." end
    else
        map = C_Map.GetBestMapForUnit("player")
    end
    if not map then return nil, "I can't tell which zone you're in. Add the zone name." end
    x, y = tonumber(x), tonumber(y)
    if x > 1 or y > 1 then x, y = x / 100, y / 100 end
    return { map = map, x = x, y = y, title = title ~= "" and title or "Waypoint" }
end

local function goTo(args)
    local wp, err = parseDestination(args)
    if not wp then say(err) return end
    setActive(wp)
    return wp
end

SLASH_FQWAY1 = "/way"
SlashCmdList.FQWAY = function(msg) goTo(msg or "") end

-- Blizzard's own map pin and tracked quest: follow them when the player sets one.
-- The game sends "map pin changed" and "tracked quest changed" for many reasons (finishing
-- an objective, other addons, loading screens), not only when you place a pin. Only a pin
-- that is new (not the one already followed) is taken up, and your route waits for you:
-- the guide shows "Back to my route".
local lastPin
function FQ_AdoptMapPin()
    if C_Map and C_Map.HasUserWaypoint and C_Map.HasUserWaypoint() then
        local pt = C_Map.GetUserWaypoint and C_Map.GetUserWaypoint()
        if pt and pt.uiMapID and pt.position then
            local key = string.format("%d:%.4f:%.4f", pt.uiMapID, pt.position.x, pt.position.y)
            if key == lastPin then return end          -- the same pin again: nothing changed
            lastPin = key
            local wp = { map = pt.uiMapID, x = pt.position.x, y = pt.position.y, title = "Map pin", mappin = true }
            if FQ_Detour then FQ_Detour(wp, "your map pin") else setActive(wp) end
        end
    else
        lastPin = nil
        if active and active.mappin then
            if FQ_EndDetour and FQ_EndDetour(active) then return end   -- pin removed: back to the route
            clearActive()
        end
    end
end
FQ_ForgetPin = function() lastPin = nil end

local lastTracked
function FQ_AdoptSuperTracked()
    if not (C_SuperTrack and C_SuperTrack.GetSuperTrackedQuestID) then return end
    local qid = C_SuperTrack.GetSuperTrackedQuestID()
    if not qid or qid == 0 or qid == lastTracked then return end
    lastTracked = qid
    -- with a route running, a tracked-quest change isn't a request to leave it
    if routeIndex > 0 then return end
    local map, x, y = gameQuestPos(qid)
    if not map then return end
    local title = (QL and QL.GetTitleForQuestID and QL.GetTitleForQuestID(qid)) or ("Quest " .. qid)
    setActive({ map = map, x = x, y = y, title = title })
end

-- Waypoint window
local wpPanel = makePanel("ForeverQuestingWaypoints", 340, 410)
wpPanel:SetPoint("CENTER", 120, 0)
wpPanel:SetFrameStrata("DIALOG")
local wpTitle = mkText(wpPanel, "GameFontNormalLarge", 300)
wpTitle:SetPoint("TOPLEFT", 14, -14)
wpTitle:SetText("Go to a waypoint")

local function mkLabel(text, x, y)
    local fs = mkText(wpPanel, "GameFontNormalSmall")
    fs:SetPoint("TOPLEFT", x, y)
    fs:SetText(text)
end
local function mkEdit(w, x, y, letters)
    local e = CreateFrame("EditBox", nil, wpPanel, "InputBoxTemplate")
    e:SetSize(w, 20)
    e:SetPoint("TOPLEFT", x, y)
    e:SetAutoFocus(false)
    e:SetMaxLetters(letters or 40)
    e:SetScript("OnEscapePressed", e.ClearFocus)
    e:SetScript("OnEnterPressed", e.ClearFocus)
    return e
end
mkLabel("Zone (blank = the zone you're in)", 16, -44)
local zoneBox = mkEdit(300, 20, -60, 60)
mkLabel("X", 16, -86)
mkLabel("Y", 86, -86)
mkLabel("Name (optional)", 156, -86)
local xBox = mkEdit(55, 20, -102, 6)
local yBox = mkEdit(55, 90, -102, 6)
local nameBox = mkEdit(150, 162, -102, 30)

local function boxesToArgs()
    local z = zoneBox:GetText() or ""
    return string.format("%s %s %s %s", z, xBox:GetText() or "", yBox:GetText() or "", nameBox:GetText() or "")
end

local goBtn = mkButton(wpPanel, "Go there", 90)
goBtn:SetPoint("TOPLEFT", 16, -132)
local saveBtn = mkButton(wpPanel, "Save", 70)
saveBtn:SetPoint("LEFT", goBtn, "RIGHT", 6, 0)
local hereBtn = mkButton(wpPanel, "Pin here", 80)
hereBtn:SetPoint("LEFT", saveBtn, "RIGHT", 6, 0)

local wpNote = mkText(wpPanel, "GameFontDisableSmall", 308)
wpNote:SetPoint("TOPLEFT", 16, -160)
wpNote:SetText("Tip: you can also set a pin on the world map, or track a quest, and the HUD follows it. Chat: /way [zone] x y [name]")

local savedLabel = mkText(wpPanel, "GameFontNormal", 200)
savedLabel:SetPoint("TOPLEFT", 16, -196)
savedLabel:SetText("Saved waypoints")
local SAVED_ROWS = 6
local savedRows = {}
for i = 1, SAVED_ROWS do
    local y = -218 - (i - 1) * 28
    local row = {}
    row.text = mkText(wpPanel, "GameFontHighlight", 190)
    row.text:SetPoint("TOPLEFT", 16, y - 4)
    row.text:SetMaxLines(1)
    row.go = mkButton(wpPanel, "Go", 50)
    row.go:SetPoint("TOPRIGHT", -62, y)
    row.del = mkButton(wpPanel, "X", 40)
    row.del:SetPoint("TOPRIGHT", -16, y)
    savedRows[i] = row
end

local function refreshWaypointPanel()
    if not db then return end
    for i = 1, SAVED_ROWS do
        local row, wp = savedRows[i], db.saved[i]
        if wp then
            row.text:SetText(string.format("%s |cff888888(%s %.0f, %.0f)|r", wp.title or "Waypoint", mapName(wp.map), wp.x * 100, wp.y * 100))
            row.text:Show(); row.go:Show(); row.del:Show()
            row.go:SetScript("OnClick", function() setActive(wp) end)
            row.del:SetScript("OnClick", function() table.remove(db.saved, i); refreshWaypointPanel() end)
        else
            row.text:Hide(); row.go:Hide(); row.del:Hide()
        end
    end
end

goBtn:SetScript("OnClick", function() goTo(boxesToArgs()) end)
saveBtn:SetScript("OnClick", function()
    local wp, err = parseDestination(boxesToArgs())
    if not wp then say(err) return end
    if #db.saved >= SAVED_ROWS then say("Saved list is full (" .. SAVED_ROWS .. "). Remove one first.") return end
    table.insert(db.saved, wp)
    refreshWaypointPanel()
end)
hereBtn:SetScript("OnClick", function()
    local map, pos = playerWorldPos()
    if not map then say("I can't tell where you are right now.") return end
    local wp = { map = map, x = pos.x, y = pos.y, title = (nameBox:GetText() ~= "" and nameBox:GetText()) or "Pinned spot" }
    if #db.saved < SAVED_ROWS then table.insert(db.saved, wp) end
    refreshWaypointPanel()
    say("Saved your current spot.")
end)
wpPanel:SetScript("OnShow", refreshWaypointPanel)

function FQ_ToggleWaypoints()
    if wpPanel:IsShown() then wpPanel:Hide() else wpPanel:Show() end
end

-- More buttons on the guide window
guide:SetHeight(444)
local wpBtn = mkButton(guide, "Go to...", 90)
wpBtn:SetPoint("TOPLEFT", 14, -406)
guide.wpBtn = wpBtn
wpBtn:SetScript("OnClick", FQ_ToggleWaypoints)
local stopBtn = mkButton(guide, "Stop guiding", 106)
guide.stopBtn = stopBtn
stopBtn:SetPoint("LEFT", wpBtn, "RIGHT", 6, 0)
stopBtn:SetScript("OnClick", function() routeIndex = 0; clearActive(); guideUpdate() end)

handlers["goto"] = function(args) if args == "" then FQ_ToggleWaypoints() else goTo(args) end end
handlers.way = handlers["goto"]
function handlers.waypoints() FQ_ToggleWaypoints() end

---------------------------------------------------------------------------
-- Guides
--  * Leveling paths: which zone to be in at each level, with its main town.
--    Built in, approximate, chosen by faction. The area switches for you as
--    you level.
--  * Quest guides: step-by-step Accept / Do / Turn in lists with coordinates,
--    imported as text. The addon follows them and ticks steps off.
---------------------------------------------------------------------------
-- { zone, "until level", ... }  zone "RACIAL" = your race's starting zone
-- Order follows the wowforeverleveling.com Forever guides (fan-made; zones above 30 were
-- untested at the time, so treat as a good plan rather than gospel). Revisits are folded in.
local PATHS = {
    { name = "Alliance leveling path 1-60", faction = "A", steps = {
    { "RACIAL", 10 }, { "Loch Modan", 12 }, { "Westfall", 14 }, { "Darkshore", 18 },
    { "Redridge Mountains", 21 }, { "Ashenvale", 24 }, { "Wetlands", 27 }, { "Duskwood", 29 },
    { "Hillsbrad Foothills", 31 }, { "Thousand Needles", 34 }, { "Desolace", 36 },
    { "Stranglethorn Vale", 38 }, { "Swamp of Sorrows", 39 }, { "Arathi Highlands", 40 },
    { "Dustwallow Marsh", 41 }, { "Badlands", 43 }, { "Riverglades", 45 }, { "Tanaris", 46 },
    { "Feralas", 48 }, { "The Hinterlands", 50 }, { "Searing Gorge", 51 }, { "Blasted Lands", 52 },
    { "Felwood", 53 }, { "Azshara", 54 }, { "Un'Goro Crater", 55 }, { "Winterspring", 56 },
    { "Burning Steppes", 57 }, { "Western Plaguelands", 58 }, { "Silithus", 59 }, { "Mount Hyjal", 60 },
} },
    { name = "Horde leveling path 1-60", faction = "H", steps = {
    { "RACIAL", 10 }, { "Silverpine Forest", 14 }, { "The Barrens", 20 }, { "Hillsbrad Foothills", 24 },
    { "Ashenvale", 28 }, { "Thousand Needles", 32 }, { "Desolace", 36 }, { "Stranglethorn Vale", 38 },
    { "Dustwallow Marsh", 39 }, { "Arathi Highlands", 40 }, { "Badlands", 41 }, { "Swamp of Sorrows", 42 },
    { "Riverglades", 45 }, { "Tanaris", 46 }, { "Feralas", 48 }, { "The Hinterlands", 50 },
    { "Blasted Lands", 51 }, { "Searing Gorge", 52 }, { "Azshara", 54 }, { "Felwood", 55 },
    { "Un'Goro Crater", 56 }, { "Eastern Plaguelands", 57 }, { "Silithus", 58 }, { "Mount Hyjal", 60 },
} },
}

-- Main towns (approximate; check in game). Faction-specific where they differ.
local HUB = {
    ["Elwynn Forest"] = "Goldshire", ["Dun Morogh"] = "Kharanos", ["Teldrassil"] = "Dolanaar",
    ["Durotar"] = "Razor Hill", ["Mulgore"] = "Bloodhoof Village", ["Tirisfal Glades"] = "Brill",
    ["Westfall"] = "Sentinel Hill", ["Loch Modan"] = "Thelsamar", ["Redridge Mountains"] = "Lakeshire",
    ["Duskwood"] = "Darkshire", ["Wetlands"] = "Menethil Harbor", ["The Barrens"] = "The Crossroads",
    ["Stonetalon Mountains"] = "Sun Rock Retreat", ["Thousand Needles"] = "Freewind Post",
    ["Stranglethorn Vale"] = "Booty Bay", ["Tanaris"] = "Gadgetzan", ["Un'Goro Crater"] = "Marshal's Refuge",
    ["Winterspring"] = "Everlook", ["Eastern Plaguelands"] = "Light's Hope Chapel", ["Silithus"] = "Cenarion Hold",
    ["Darkshore"] = "Auberdine", ["Silverpine Forest"] = "The Sepulcher",
}
local HUB_A = {
    ["Hillsbrad Foothills"] = "Southshore", ["Alterac Mountains"] = "Southshore (Hillsbrad Foothills)", ["Ashenvale"] = "Astranaar", ["Arathi Highlands"] = "Refuge Pointe",
    ["The Hinterlands"] = "Aerie Peak", ["Desolace"] = "Nijel's Point", ["Dustwallow Marsh"] = "Theramore Isle",
    ["Feralas"] = "Feathermoon Stronghold", ["Riverglades"] = "Farholde Keep",
}
local HUB_H = {
    ["Hillsbrad Foothills"] = "Tarren Mill", ["Alterac Mountains"] = "Tarren Mill (Hillsbrad Foothills)", ["Ashenvale"] = "Splintertree Post", ["Arathi Highlands"] = "Hammerfall",
    ["The Hinterlands"] = "Revantusk Village", ["Desolace"] = "Shadowprey Village", ["Dustwallow Marsh"] = "Brackenwall Village",
    ["Feralas"] = "Camp Mojache", ["Riverglades"] = "Rog'mar",
}

local function myFaction()
    local f = UnitFactionGroup and UnitFactionGroup("player")
    return f == "Alliance" and "A" or (f == "Horde" and "H" or nil)
end

local function racialZone()
    local _, raceFile = UnitRace("player")
    local byRace = {
        Human = "Elwynn Forest", Dwarf = "Dun Morogh", Gnome = "Dun Morogh", NightElf = "Teldrassil",
        Orc = "Durotar", Troll = "Durotar", Tauren = "Mulgore", Scourge = "Tirisfal Glades", Undead = "Tirisfal Glades",
    }
    return byRace[raceFile or ""] or (myFaction() == "H" and "Durotar" or "Elwynn Forest")
end

local function findPath(name)
    for _, g in ipairs(PATHS) do if g.name == name then return g end end
end

local function currentPathStep(g)
    local lvl = UnitLevel("player") or 1
    for i, st in ipairs(g.steps) do
        if lvl < st[2] then return i, st end
    end
end

local function hubFor(zone)
    local f = myFaction()
    return (f == "A" and HUB_A[zone]) or (f == "H" and HUB_H[zone]) or HUB[zone]
end
FQ_HubFor = hubFor

function FQ_UpdateGuide(force)
    local ag = db and db.activeGuide
    if not ag or ag.kind ~= "path" then return end
    local g = findPath(ag.name)
    if not g then return end
    local i, st = currentPathStep(g)
    if not st then
        say("You've finished the '" .. g.name .. "'. Nice work!")
        db.activeGuide = nil
        return
    end
    if ag.step == i and not force then return end
    local firstStart = (ag.step == nil)
    ag.step = i
    local zone = st[1] == "RACIAL" and racialZone() or st[1]
    -- Zones are the player's choice. Starting a path picks its current zone once; when you
    -- level into the next one it only suggests it, unless "switch automatically" is on.
    if not (force or firstStart) and not db.pathAutoSwitch then
        if zone ~= db.area then
            local hub = hubFor(zone)
            say(string.format("Guide suggests |cff66ccff%s|r for your level%s. Use Choose area to switch (or turn on automatic switching in Settings).",
                zone, hub and (" (main town: " .. hub .. ")") or ""))
        end
        return
    end
    db.area = zone
    db.seenWizard = true
    FQ_Replan(true)
    local hub = hubFor(zone)
    say(string.format("Guide: quest in |cff66ccff%s|r until level %d.%s", zone, st[2],
        hub and (" Main town: " .. hub .. ".") or ""))
end

function FQ_GuideStatus()
    local ag = db and db.activeGuide
    if not ag then return nil end
    if ag.kind == "path" then
        local g = findPath(ag.name)
        local st
        if g then st = select(2, currentPathStep(g)) end
        if st then
            local zone = st[1] == "RACIAL" and racialZone() or st[1]
            local hub = hubFor(zone)
            return string.format("|cffffd100Guide:|r %s\nNow: %s until level %d%s", ag.name, zone, st[2], hub and (" (town: " .. hub .. ")") or "")
        end
    end
    return "|cffffd100Guide:|r " .. ag.name
end

-- Quest guide text format, one step per line:
--   accept Quest Name | Zone 45.3 62.1 | NPC Name
--   do     Quest Name | Zone 47.0 60.5
--   turnin Quest Name | Zone 45.3 62.1 | NPC Name
--   goto   Zone 30 40 | Note shown as the step name
-- Zone may be left out to reuse the previous step's zone. Lines starting with # are comments.
-- A "?" after the coordinates of a do / turnin step means "about here": the arrow follows the
-- game's quest marker for it once the game shows one (do: the objective area, turnin: where
-- to hand it in).
local function trim(str) return (str:gsub("^%s+", ""):gsub("%s+$", "")) end

local function parseQuestGuide(text)
    local steps, lastMap = {}, nil
    local n = 0
    for line in (text .. "\n"):gmatch("(.-)\r?\n") do
        n = n + 1
        line = trim(line)
        if line ~= "" and line:sub(1, 1) ~= "#" then
            local action, rest = line:match("^(%a+)%s+(.+)$")
            action = action and action:lower()
            if not action then return nil, "Line " .. n .. ": I can't read '" .. line .. "'." end
            local parts = {}
            for part in (rest .. "|"):gmatch("(.-)|") do parts[#parts + 1] = trim(part) end
            local stage = (action == "accept" and 1) or (action == "do" and 2) or (action == "turnin" and 3) or nil
            if not stage and action ~= "goto" then
                return nil, "Line " .. n .. ": start with accept, do, turnin or goto."
            end
            local loc = stage and parts[2] or parts[1]
            local approx = false
            if stage and stage > 1 and loc and loc:find("%?$") then approx = true; loc = trim(loc:sub(1, -2)) end
            local zone, x, y = (loc or ""):match("^(.-)%s*([%d%.]+)[%s,]+([%d%.]+)$")
            if not x then return nil, "Line " .. n .. ": I need coordinates like 'Zone 45.3 62.1'." end
            local map
            if zone ~= "" then
                map = findMapByName(zone)
                if not map then return nil, "Line " .. n .. ": I don't know a zone called '" .. zone .. "'." end
            else
                map = lastMap
                if not map then return nil, "Line " .. n .. ": add a zone name (no earlier zone to reuse)." end
            end
            lastMap = map
            x, y = tonumber(x), tonumber(y)
            if x > 1 or y > 1 then x, y = x / 100, y / 100 end
            if stage then
                if not parts[1] or parts[1] == "" then return nil, "Line " .. n .. ": missing the quest name." end
                local key, qid = parts[1]:match("^(.-)%s+#(%d+)$")      -- (the quest's ID, where several share the name)
                steps[#steps + 1] = { map = map, x = x, y = y, key = key or parts[1], qid = tonumber(qid), stage = stage, npc = parts[3] ~= "" and parts[3] or nil,
                                      src = approx and "the game's quest marker" or nil }
            else
                steps[#steps + 1] = { map = map, x = x, y = y, title = (parts[2] and parts[2] ~= "") and parts[2] or "Go here" }
            end
        end
    end
    if #steps == 0 then return nil, "That guide has no steps." end
    return steps
end

-- built-in guides were "<Zone> 1-10 pickups (Faction)" before 0.9.77 and are "<Zone> 1-10
-- quests (Faction)" now (and level ranges can move): match an old name by zone and faction
local function routeKey(name)
    return (name:gsub("%d+%-%d+%s*", ""):gsub(" pickups %(", " quests ("):gsub("%s+", " "))
end
local function builtinRoute(name)
    if not name then return end
    for _, g in ipairs(QUESTRIGHT_ROUTES or {}) do
        if g.name == name then return g.text, g.name end
    end
    local k = routeKey(name)
    for _, g in ipairs(QUESTRIGHT_ROUTES or {}) do
        if routeKey(g.name) == k then return g.text, g.name end
    end
end
FQ_BuiltinRoute = builtinRoute
-- the same built-in guide, though another version calls it "Durotar 1-45" instead of "Durotar 2-12"?
function FQ_SameGuide(a, b)
    if a == b then return true end
    if not a or not b or a == "" or b == "" or (db and db.guides and (db.guides[a] or db.guides[b])) then return false end
    return routeKey(a) == routeKey(b) and builtinRoute(a) ~= nil
end

local lastGuideErr, lastGuideErrAt = nil, -100
-- a guide step as a route stop (gi: its place in a built-in guide, so the party leader can send
-- just the step numbers)
local function guideStop(st)
    return {
        map = st.map, x = st.x, y = st.y, key = st.key, stage = st.stage, src = st.src, gi = st.gi, qid = st.qid,
        npc = (st.stage == 3 or st.qid) and st.npc or nil,
        title = st.key and (STAGE_NAME[st.stage] .. ": " .. st.key) or st.title,
    }
end
-- a fingerprint of a built-in guide's text: step numbers only fit the same edition of it
local guidePrints = {}
function FQ_GuidePrint(name)
    local text = builtinRoute(name)
    if not text then return "0" end
    if not guidePrints[name] then
        local h = #text
        for i = 1, #text do h = (h * 31 + text:byte(i)) % 2147483629 end
        guidePrints[name] = tostring(h)
    end
    return guidePrints[name]
end
-- a built-in guide's steps, rebuilt from step numbers (a follower, from the leader's list)
function FQ_BuiltinStops(name, list, print)
    local text = builtinRoute(name)
    if not text or FQ_GuidePrint(name) ~= print then return nil end
    local steps = parseQuestGuide(text)
    if not steps then return nil end
    local out = {}
    for _, gi in ipairs(list) do
        local st = steps[gi]
        if not st then return nil end
        st.gi = gi
        out[#out + 1] = guideStop(st)
    end
    return out
end

local function startQuestGuide(name, passed)      -- passed: quests to leave out (you skipped them before)
    local text = db.guides[name]
    if not text then
        local real
        text, real = builtinRoute(name)
        name = real or name
    end
    if not text then return end
    if FQ_TeamLocalChange then FQ_TeamLocalChange() end
    local steps, err = parseQuestGuide(text)
    if not steps then
        local now = GetTime()
        if lastGuideErr ~= name .. err or now - lastGuideErrAt > 60 then
            lastGuideErr, lastGuideErrAt = name .. err, now
            say("Can't start '" .. name .. "': " .. err)
        end
        return
    end
    FQ_SyncCompleted(true)
    local kept, skipped = {}, 0
    local isBuiltin = not db.guides[name]
    for gi, st in ipairs(steps) do
        local over
        if st.qid then over = FQ_QuestGone(st.qid) else over = st.key and db.done[st.key] end
        if st.key and (over or (passed and passed[st.qid or st.key])) and not FQ_StepState(st) then skipped = skipped + 1
        else st.gi = isBuiltin and gi or nil; kept[#kept + 1] = st end
    end
    if #kept == 0 then say("You have already finished every quest in '" .. name .. "'.") return end
    steps = kept
    db.route = {}
    for i, st in ipairs(steps) do
        if st.key and st.npc and not st.src and not st.qid then
            local field = (st.stage == 1 and "pickup") or (st.stage == 3 and "turnin") or nil
            if field then learnedEntry(st.key)[field] = { map = st.map, x = st.x, y = st.y, npc = st.npc } end
        end
        db.route[i] = guideStop(st)
    end
    db.route.builtin = isBuiltin and name or nil
    db.guideVer = isBuiltin and FQ_Version() or nil
    db.activeGuide = { kind = "quest", name = name }
    handlers.route()
    -- set aside what you can't take yet now, so the party gets the guide once, as you'll play it
    if FQ_SweepRoute then FQ_SweepRoute(true) end
    local open = false
    for _, st in ipairs(db.route) do if st.key then open = true break end end
    if not open then
        db.activeGuide, routeIndex = nil, 0
        db.route = {}
        clearActive()
        say("No quests in '" .. name .. "' are open to you right now: they need a higher level, or earlier quests first.")
        return
    end
    FQ_CheckProgress()
    say(string.format("Started '%s' (%d steps%s).", name, #steps, skipped > 0 and (", " .. skipped .. " skipped: already done") or ""))
end

local function startPathGuide(g)
    if FQ_TeamLocalChange then FQ_TeamLocalChange() end
    db.activeGuide = { kind = "path", name = g.name }
    FQ_UpdateGuide(true)
    if FQ_GuideStatus then guide:Show() end
end

-- Start a guide by its name (used when teaming up). Returns true if it was found.
-- After logging in (or /reload): carry on with the guide or route where you were. A built-in
-- guide from an older version of the addon is started afresh, so corrections to the guides
-- reach you; quests you had skipped stay skipped.
local resumed, resumeTries = false, 0
function FQ_ResumeAtLogin()
    if resumed or not db then return end
    if db.hadQuests and not FQ_LogRead() and resumeTries < 6 then      -- the quest log isn't there yet
        resumeTries = resumeTries + 1
        FQ_LogSettle(3)
        C_Timer.After(3.1, FQ_ResumeAtLogin)
        return
    end
    resumed = true
    local route, at = FQ_RouteSnapshot()
    if at > 0 or not route or #route == 0 or (db.routeAt or 0) < 1 or db.routeOn == false then return end   -- already going, or you'd stopped
    at = math.min(db.routeAt, #route)
    local wasOpen = db.guideOpen ~= false
    local ag = db.activeGuide
    local inParty = IsInGroup and IsInGroup() and db.teamFollow ~= false
    local real
    if ag and ag.kind == "quest" and not db.guides[ag.name] then real = select(2, builtinRoute(ag.name)) end
    local mine = not inParty or (FQ_TeamILead and FQ_TeamILead())
    if route.builtin and not real and ag and ag.kind == "quest" and not db.guides[ag.name] and mine then
        -- a guide this version no longer has (its quests aren't in the game): plan from your log
        say("'" .. ag.name .. "' isn't in this version of QUESTright any more. Pick another under Guides.")
        db.activeGuide, db.route = nil, {}
        if not FQ_Replan(true) then clearActive() end
        if not wasOpen then FQ_HideGuide() end
        return
    end
    local stale = real and db.guideVer ~= FQ_Version()
    if stale then route.builtin = nil end        -- (its step numbers are those of the older edition: don't send them)
    if stale and mine then
        local passed = {}
        for i = 1, at - 1 do
            local st = route[i]
            if st.stage == 1 and st.key and not FQ_StepState(st) then passed[st.qid or st.key] = true end
        end
        say("QUESTright was updated: restarting your guide with its corrections.")
        startQuestGuide(real, passed)
    else
        FQ_SetRouteIndex(at)
        local _, i = FQ_RouteSnapshot()
        if i > 0 then say(string.format("Carrying on with %s: step %d of %d.", ag and ag.name and ("'" .. ag.name .. "'") or "your route", i, #db.route)) end
    end
    if not wasOpen then FQ_HideGuide() end
end

function FQ_StartGuideByName(name)
    if not name or name == "" then return false end
    local g = findPath(name)
    if g then startPathGuide(g) return true end
    if db.guides[name] or builtinRoute(name) then startQuestGuide(name) return true end
    return false
end

-- Guides window
local gp = makePanel("ForeverQuestingGuides", 380, 670)
gp:SetPoint("CENTER", -60, 0)
gp:SetFrameStrata("DIALOG")
local gpTitle = mkText(gp, "GameFontNormalLarge", 300)
gpTitle:SetPoint("TOPLEFT", 14, -14)
gpTitle:SetText("Guides")
local gpNote = mkText(gp, "GameFontDisableSmall", 350)
gpNote:SetPoint("TOPLEFT", 14, -40)
gpNote:SetText("Leveling paths switch your questing area as you level (zone ranges and towns are approximate). Imported quest guides give exact steps and tick off as you play. Built-in zone guides (one per zone and dungeon) take you through picking up, doing and turning in quests, a few levels at a time; they're built from QuestieDB's quest data (GPL). Thanks also to bindonforever.com.")

local GP_ROWS = 15
local gpRows = {}
for i = 1, GP_ROWS do
    local y = -132 - (i - 1) * 30
    local row = {}
    row.text = mkText(gp, "GameFontHighlight", 220)
    row.text:SetPoint("TOPLEFT", 16, y - 5)
    row.text:SetMaxLines(1)
    row.start = mkButton(gp, "Start", 56)
    row.start:SetPoint("TOPRIGHT", -62, y)
    row.del = mkButton(gp, "X", 40)
    row.del:SetPoint("TOPRIGHT", -16, y)
    gpRows[i] = row
end

local refreshGuides
local importPanel
local gpPage, gpPageText = 1, nil

function refreshGuides()
    if not db then return end
    local list = {}
    local f = myFaction()
    for _, g in ipairs(PATHS) do
        if not g.faction or g.faction == f then list[#list + 1] = { name = g.name, path = g } end
    end
    for _, g in ipairs(QUESTRIGHT_ROUTES or {}) do
        if not g.faction or g.faction == f then list[#list + 1] = { name = g.name, builtin = true } end
    end
    local names = {}
    for name in pairs(db.guides) do names[#names + 1] = name end
    table.sort(names)
    for _, name in ipairs(names) do list[#list + 1] = { name = name, imported = true } end
    local ag = db.activeGuide
    local pages = math.max(1, math.ceil(#list / GP_ROWS))
    if gpPage > pages then gpPage = pages end
    if gpPageText then gpPageText:SetText(string.format("Page %d of %d", gpPage, pages)) end
    for i = 1, GP_ROWS do
        local row, e = gpRows[i], list[(gpPage - 1) * GP_ROWS + i]
        if e then
            local isActive = ag and (ag.name == e.name or (e.builtin and select(2, builtinRoute(ag.name)) == e.name))
            row.text:SetText((isActive and "|cff55ff55> " or "") .. e.name .. (e.imported and "  |cff888888(imported)|r" or (e.builtin and "  |cff888888(built-in)|r" or "")))
            row.text:Show(); row.start:Show()
            row.start:SetScript("OnClick", function()
                if e.path then startPathGuide(e.path) else startQuestGuide(e.name) end
                refreshGuides()
            end)
            if e.imported then
                row.del:Show()
                row.del:SetScript("OnClick", function()
                    db.guides[e.name] = nil
                    if ag and ag.name == e.name then db.activeGuide = nil end
                    refreshGuides()
                end)
            else
                row.del:Hide()
            end
        else
            row.text:Hide(); row.start:Hide(); row.del:Hide()
        end
    end
end

local gpPrev = mkButton(gp, "< Prev", 70)
gpPrev:SetPoint("BOTTOMLEFT", 14, 46)
local gpNext = mkButton(gp, "Next >", 70)
gpNext:SetPoint("LEFT", gpPrev, "RIGHT", 6, 0)
gpPageText = mkText(gp, "GameFontDisableSmall", 150)
gpPageText:SetPoint("LEFT", gpNext, "RIGHT", 10, 0)
gpPrev:SetScript("OnClick", function() if gpPage > 1 then gpPage = gpPage - 1 end refreshGuides() end)
gpNext:SetScript("OnClick", function() gpPage = gpPage + 1 refreshGuides() end)
local gpImport = mkButton(gp, "Import a guide...", 140)
gpImport:SetPoint("BOTTOMLEFT", 14, 14)
gpImport:SetScript("OnClick", function() importPanel:Show() end)
local gpStop = mkButton(gp, "Stop guide", 100)
gpStop:SetPoint("LEFT", gpImport, "RIGHT", 6, 0)
gpStop:SetScript("OnClick", function()
    db.activeGuide = nil
    routeIndex = 0
    clearActive()
    refreshGuides()
    say("Guide stopped.")
end)
gp:SetScript("OnShow", refreshGuides)

do
-- Optional dungeons (levels and notes from the wowforeverleveling.com Forever guides).
-- No coordinates are bundled, so "Go" sets the nearest questing area and tells you where
-- to look. faction: "A", "H" or nil for both.
-- 7th field: entrance { zone map name, x, y } as given by community guides (they disagree a
-- little, so treat as a good starting point), plus a plain-language note.
local DUNGEONS = {
    { "Hall of Thanes", 13, 18, "A", "Dun Morogh",
      "Under Ironforge: go down from The High Seat (throne room) to Old Ironforge. Guarded; risky for Horde.",
      { "Ironforge", 27.6, 47.8 } },
    { "Ruins of Lordaeron", 15, 20, nil, "Tirisfal Glades",
      "The ruined keep above the Undercity: up the stairs past the front gate.",
      { "Undercity", 72.4, 11.4 } },
    { "Excavation Site", 24, 29, nil, "Wetlands",
      "Whelgar's Excavation Site, north-east of Menethil Harbor.",
      { "Wetlands", 47.8, 56.2 } },
    { "City of Dalaran", 28, 33, nil, "Alterac Mountains",
      "Sewer grate on the western wall of Dalaran (Alterac Mountains). Horde swim across Lordamere Lake from Silverpine. Attunement first: Alliance: Emissary Jacques in Southshore (An Alarming Request). Horde: Magus Wordeen Voidglare in Tarren Mill (Key to the City, Prison Break-In).",
      { "Alterac Mountains", 8.5, 59.2 } },
    { "The Drowned City", 35, 40, nil, "Stranglethorn Vale",
      "Underwater entrance south of the Haunted isle, due west of Grom'gol Base Camp. Dive to reach it.",
      { "Stranglethorn Vale", 21.2, 27.8 } },
    { "Krol'dok Stronghold", 40, 45, nil, "Riverglades",
      "In the Riverglades.",
      { "Riverglades", 37.5, 37.3 } },
    { "Alcaz Prison", 48, 53, nil, "Dustwallow Marsh",
      "On Alcaz Island, off the coast north-east of Theramore.",
      { "Dustwallow Marsh", 75.3, 14.1 } },
    { "Blackmaw Hold", 55, 60, nil, "Azshara",
      "In Azshara.",
      { "Azshara", 38.6, 33.2 } },
    { "Shaper's Terrace", 58, 60, nil, "Un'Goro Crater",
      "At the northern edge of Un'Goro Crater.",
      { "Un'Goro Crater", 48.0, 6.0 } },
}

-- Classic dungeons: levels and zones are the standard ones. Entrances: QuestieDB (GPL v3).
local CLASSIC_A = {
    { "Ragefire Chasm", 13, 18, nil, "Durotar", "Inside Orgrimmar, down the cleft in the Cleft of Shadow area.",
      { "Orgrimmar", 52.6, 49.0 } },
    { "Wailing Caverns", 15, 25, nil, "The Barrens", "Northern Barrens, west of the Crossroads.",
      { "The Barrens", 46.0, 36.5 } },
    { "The Deadmines", 17, 26, nil, "Westfall", "Westfall, in the Gold Coast Quarry by Moonbrook.",
      { "Westfall", 42.5, 71.7 } },
    { "Shadowfang Keep", 22, 30, nil, "Silverpine Forest", "Silverpine Forest, on the hill above the Sepulcher road.",
      { "Silverpine Forest", 44.8, 67.8 } },
    { "Blackfathom Deeps", 24, 32, nil, "Ashenvale", "Ashenvale's coast, by Zoram Strand.",
      { "Ashenvale", 14.5, 14.2 } },
    { "The Stockade", 24, 32, nil, "Elwynn Forest", "Stormwind City, Mage Quarter canal area.",
      { "Stormwind City", 52.4, 70.0 } },
    { "Gnomeregan", 29, 38, nil, "Dun Morogh", "Dun Morogh, the irradiated gnome city by Kharanos.",
      { "Dun Morogh", 24.3, 39.8 } },
    { "Razorfen Kraul", 30, 40, nil, "The Barrens", "Southern Barrens, near Razorfen Kraul's thorny gate.",
      { "The Barrens", 42.9, 90.2 } },
    { "Scarlet Monastery", 34, 45, nil, "Tirisfal Glades", "Northeast Tirisfal Glades: four wings (Graveyard, Library, Armory, Cathedral).",
      { "Tirisfal Glades", 82.6, 33.8 } },
}
local CLASSIC_B = {
    { "Razorfen Downs", 40, 50, nil, "The Barrens", "Southern Barrens, near the Razorfen Downs entrance.",
      { "The Barrens", 49.0, 93.9 } },
    { "Uldaman", 41, 51, nil, "Badlands", "The Badlands, north of Kargath.",
      { "Badlands", 44.6, 12.1 } },
    { "Zul'Farrak", 44, 54, nil, "Tanaris", "Tanaris, the troll city to the northwest of Gadgetzan.",
      { "Tanaris", 38.7, 20.1 } },
    { "Maraudon", 46, 55, nil, "Desolace", "Desolace, the Maraudon valley.",
      { "Desolace", 29.1, 62.5 } },
    { "The Temple of Atal'Hakkar", 50, 60, nil, "Swamp of Sorrows", "Swamp of Sorrows, on the island in the northeast.",
      { "Swamp of Sorrows", 69.9, 53.5 } },
    { "Blackrock Depths", 52, 60, nil, "Searing Gorge", "Blackrock Mountain, between Searing Gorge and Burning Steppes.",
      { "Searing Gorge", 34.8, 85.3 } },
    { "Lower Blackrock Spire", 55, 60, nil, "Burning Steppes", "Blackrock Mountain, through the Spire entrance.",
      { "Searing Gorge", 34.8, 85.3 } },
    { "Upper Blackrock Spire", 58, 60, nil, "Burning Steppes", "Blackrock Mountain, above Lower Blackrock Spire.",
      { "Searing Gorge", 34.8, 85.3 } },
    { "Dire Maul", 58, 60, nil, "Feralas", "Feralas, the ruined elven city, with East, West and North wings.",
      { "Feralas", 59.0, 44.0 } },
    { "Stratholme", 58, 60, nil, "Eastern Plaguelands", "Eastern Plaguelands, the burning city.",
      { "Eastern Plaguelands", 26.5, 10.4 } },
    { "Scholomance", 58, 60, nil, "Western Plaguelands", "Western Plaguelands, the school of necromancy.",
      { "Western Plaguelands", 69.7, 73.2 } },
}
local dgSets = { DUNGEONS, CLASSIC_A, CLASSIC_B }
local dgSetNames = { "Forever dungeons", "Classic dungeons 13-45", "Classic dungeons 40-60" }
local dgPage = 1

function FQ_FindDungeon(name)
    for _, set in ipairs(dgSets) do
        for _, d in ipairs(set) do if d[1] == name then return d end end
    end
end

local dgp = makePanel("ForeverQuestingDungeons", 460, 480)
dgp:SetPoint("CENTER", 40, 0)
dgp:SetFrameStrata("DIALOG")
local dgTitle = mkText(dgp, "GameFontNormalLarge", 270)
dgTitle:SetPoint("TOPLEFT", 14, -14)
dgTitle:SetText("Optional dungeons")
local dgNote = mkText(dgp, "GameFontDisableSmall", 430)
dgNote:SetPoint("TOPLEFT", 14, -40)
dgNote:SetText("Green = right for your level. Quests: see and plan that dungeon's quests (replaces your last pick). Info: where it is. Go: waypoint to the entrance.")
local dgWhere = mkText(dgp, "GameFontHighlightSmall", 430)
dgWhere:SetPoint("BOTTOMLEFT", 14, 44)
local dgRows = {}
for i = 1, math.max(#DUNGEONS, #CLASSIC_A, #CLASSIC_B) do
    local y = -86 - (i - 1) * 40
    local r = {}
    r.name = mkText(dgp, "GameFontHighlight", 190)
    r.name:SetPoint("TOPLEFT", 16, y)
    r.name:SetMaxLines(1)
    r.info = mkText(dgp, "GameFontDisableSmall", 428)
    r.info:SetPoint("TOPLEFT", 16, y - 14)
    r.info:SetMaxLines(3)
    r.quests = mkButton(dgp, "Quests", 62)
    r.quests:SetPoint("TOPRIGHT", -16, y - 4)
    r.go = mkButton(dgp, "Info", 50)
    r.go:SetPoint("RIGHT", r.quests, "LEFT", -4, 0)
    r.walk = mkButton(dgp, "Go", 44)
    r.walk:SetPoint("RIGHT", r.go, "LEFT", -4, 0)
    dgRows[i] = r
end


-- Each dungeon's quests, from the quest data (QUESTRIGHT_DUNGEONS): { name, level, faction,
-- who gives it, where, quest ID }.
local DUNGEON_QUESTS = {}
FQ_DUNGEON_QUEST = {}   -- quest name -> dungeon
do
    local D = QUESTRIGHT_DATA or {}
    for dn, list in pairs(QUESTRIGHT_DUNGEONS or {}) do
        local t = {}
        for id in list:gmatch("%d+") do
            id = tonumber(id)
            local r = D[id]
            if r then
                local m = tonumber((r[7] or ""):match("^(%d+):"))
                t[#t + 1] = { r[1], r[2], r[4] ~= "" and r[4] or nil, r[5] ~= "" and r[5] or nil, m and FQ_ForeverMapName(m), id }
                FQ_DUNGEON_QUEST[r[1]] = dn
            end
        end
        DUNGEON_QUESTS[dn] = t
    end
end
-- Quest list window for one dungeon.
local dqp = makePanel("ForeverQuestingDungeonQuests", 460, 420)
dqp:SetPoint("CENTER", 40, 0)
dqp:SetFrameStrata("DIALOG")
local dqTitle = mkText(dqp, "GameFontNormalLarge", 400)
dqTitle:SetPoint("TOPLEFT", 14, -14)
local dqNote = mkText(dqp, "GameFontDisableSmall", 430)
dqNote:SetPoint("TOPLEFT", 14, -40)
dqNote:SetText("|cff66ccffblue|r = in your log, |cff55ff55green|r = done, white = not picked up yet.")
local dqBody = mkText(dqp, "GameFontHighlightSmall", 430)
dqBody:SetMaxLines(0)
dqBody:SetSpacing(3)
local dqBack = mkButton(dqp, "< Back", 80)
local dqPlan = mkButton(dqp, "Plan these", 110)
local dqCur
local function showDungeonQuests(d)
    dqCur = d
    local f = myFaction()
    local list = DUNGEON_QUESTS[d[1]] or {}
    dqTitle:SetText(d[1] .. " quests")
    local out, n = {}, 0
    for _, q in ipairs(list) do
        if not q[3] or q[3] == f then
            n = n + 1
            local inLog = FQ_StepState({ key = q[1], qid = q[6] })
            local col = FQ_QuestGone(q[6]) and "|cff55ff55" or (inLog and "|cff66ccff" or "|cffffffff")
            out[#out + 1] = col .. (q[2] and ("[" .. q[2] .. "] ") or "") .. q[1] .. "|r"
                .. (q[4] and ("  -  " .. q[4] .. (q[5] and (", " .. q[5]) or "")) or "")
        end
    end
    if n == 0 then out[1] = "No quests listed for this dungeon yet." end
    dqBody:SetText(table.concat(out, "\n"))
    dqBody:ClearAllPoints(); dqBody:SetPoint("TOPLEFT", dqp, "TOPLEFT", 14, -80)
    local h = math.max(dqBody:GetStringHeight() or 0, 20)
    dqBack:ClearAllPoints(); dqBack:SetPoint("TOPLEFT", dqp, "TOPLEFT", 14, -(80 + h + 14))
    dqPlan:ClearAllPoints(); dqPlan:SetPoint("LEFT", dqBack, "RIGHT", 8, 0)
    dqPlan:SetText(db.dungeon == d[1] and "Stop planning" or "Plan these")
    dqp:SetHeight(80 + h + 14 + 22 + 16)
    dqp:Show()
end
dqPlan:SetScript("OnClick", function()
    local d = dqCur
    if not d then return end
    if db.dungeon == d[1] then
        db.dungeon = nil
        say("Dungeon quests cleared.")
    else
        db.dungeon = d[1]
        say(d[1] .. ": planning its quests.")
    end
    if FQ_Replan then FQ_Replan(true) end
    showDungeonQuests(d)
end)
dqBack:SetScript("OnClick", function() dqp:Hide(); dgp:Show() end)

-- Find the game's map for a dungeon by name (the client knows its own dungeon maps).
local function findMapByName(name)
    if not (C_Map and C_Map.GetMapChildrenInfo) then return end
    local roots = {}
    if C_Map.GetFallbackWorldMapID then roots[#roots + 1] = C_Map.GetFallbackWorldMapID() end
    roots[#roots + 1] = 947
    roots[#roots + 1] = 946
    local want = FQ_NameKey(name)
    local zoneType = (Enum and Enum.UIMapType and Enum.UIMapType.Zone) or 3
    local fallback
    for _, root in ipairs(roots) do
        local ok, kids = pcall(C_Map.GetMapChildrenInfo, root, nil, true)
        if ok and type(kids) == "table" then
            for _, k in ipairs(kids) do
                if k.name and FQ_NameKey(k.name) == want then
                    if k.mapType == zoneType then return k.mapID end
                    fallback = fallback or k.mapID
                end
            end
        end
    end
    return fallback or FQ_ForeverMap(name)
end
FQ_FindMapByName = findMapByName

local function refreshDungeons()
    local f, lvl = myFaction(), UnitLevel("player") or 1
    local n = 0
    dgTitle:SetText(dgSetNames[dgPage])
    for _, d in ipairs(dgSets[dgPage]) do
        if not d[4] or d[4] == f then
            n = n + 1
            local r = dgRows[n]
            local col = (lvl >= d[2] and lvl <= d[3] + 2) and "|cff55ff55" or (lvl < d[2] and "|cffaaaaaa" or "|cffffff55")
            r.name:SetText((db.dungeon == d[1] and "|cff55ff55> |r" or "") .. col .. d[1] .. "  (" .. d[2] .. "-" .. d[3] .. ")|r")
            r.info:SetText(d[6])
            r.name:Show(); r.info:Show(); r.go:Show(); r.quests:Show(); r.walk:Show()
            r.quests:SetText("Quests")
            r.go:SetScript("OnClick", function()
                say(string.format("%s (%d-%d): %s%s", d[1], d[2], d[3], d[6], d[5] and (" Nearest questing zone: " .. d[5] .. ".") or ""))
            end)
            r.quests:SetScript("OnClick", function() showDungeonQuests(d) end)
            r.walk:SetScript("OnClick", function()
                local e = d[7]
                if not e then
                    say(d[1] .. ": no entrance location is published yet. " .. d[6])
                    return
                end
                local id = findMapByName(e[1])
                if not id then say("Couldn't find the " .. e[1] .. " map in this client.") return end
                if FQ_SetActive then
                    FQ_SetActive({ map = id, x = e[2] / 100, y = e[3] / 100, title = d[1] .. " entrance" })
                    say(d[6] .. " (Coordinates come from community guides; check them in the game.)")
                end
            end)
        end
    end
    -- Stack the rows by their real text height so nothing overlaps: buttons sit on the name line,
    -- the description runs full width underneath.
    local y = 86
    for i = 1, n do
        local r = dgRows[i]
        r.name:ClearAllPoints(); r.name:SetPoint("TOPLEFT", dgp, "TOPLEFT", 16, -y)
        r.quests:ClearAllPoints(); r.quests:SetPoint("TOPRIGHT", dgp, "TOPRIGHT", -16, -(y - 3))
        r.info:ClearAllPoints(); r.info:SetPoint("TOPLEFT", dgp, "TOPLEFT", 16, -(y + 22))
        y = y + 22 + math.max(r.info:GetStringHeight() or 10, 10) + 12
    end
    dgp:SetHeight(y + 44)
    for i = n + 1, #dgRows do
        local r = dgRows[i]
        r.name:Hide(); r.info:Hide(); r.go:Hide(); r.quests:Hide(); r.walk:Hide()
    end
end

local dgPageBtn = mkButton(dgp, "Switch list", 150)
dgPageBtn:SetPoint("TOPRIGHT", dgp, "TOPRIGHT", -16, -12)
dgPageBtn:SetScript("OnClick", function()
    dgPage = dgPage % #dgSets + 1
    refreshDungeons()
end)

-- Where am I? Shown live while the panel is open.
local dgAcc = 0
dgp:SetScript("OnUpdate", function(_, el)
    dgAcc = dgAcc + el
    if dgAcc < 0.5 then return end
    dgAcc = 0
    local m = C_Map and C_Map.GetBestMapForUnit and C_Map.GetBestMapForUnit("player")
    local info = m and C_Map.GetMapInfo(m)
    local pos = m and C_Map.GetPlayerMapPosition(m, "player")
    if pos then
        dgWhere:SetText(string.format("You are in |cff66ccff%s|r at %.1f, %.1f", info and info.name or "?", pos.x * 100, pos.y * 100))
    elseif info then
        dgWhere:SetText("You are in |cff66ccff" .. (info.name or "?") .. "|r (the game gives no position here, so the map can't show you)")
    else
        dgWhere:SetText("No position available here.")
    end
end)
dgp:SetScript("OnShow", refreshDungeons)

local gpDungeons = mkButton(gp, "Dungeons...", 100)
gpDungeons:SetPoint("LEFT", gpStop, "RIGHT", 6, 0)
gpDungeons:SetScript("OnClick", function() if dgp:IsShown() then dgp:Hide() else dgp:Show() end end)

end

-- Import window
importPanel = makePanel("ForeverQuestingImport", 440, 400)
importPanel:SetPoint("CENTER")
importPanel:SetFrameStrata("FULLSCREEN_DIALOG")
local ipTitle = mkText(importPanel, "GameFontNormalLarge", 380)
ipTitle:SetPoint("TOPLEFT", 14, -14)
ipTitle:SetText("Import a quest guide")
local ipHelp = mkText(importPanel, "GameFontDisableSmall", 410)
ipHelp:SetPoint("TOPLEFT", 14, -40)
ipHelp:SetText("One step per line:  accept / do / turnin  Quest Name | Zone x y | NPC    or    goto Zone x y | note.  Leave the zone out to reuse the previous one. Lines starting with # are ignored.")
local ipNameLabel = mkText(importPanel, "GameFontNormalSmall")
ipNameLabel:SetPoint("TOPLEFT", 16, -86)
ipNameLabel:SetText("Guide name")
local ipName = CreateFrame("EditBox", nil, importPanel, "InputBoxTemplate")
ipName:SetSize(300, 20)
ipName:SetPoint("TOPLEFT", 20, -102)
ipName:SetAutoFocus(false)
ipName:SetMaxLetters(60)
local ipScroll = CreateFrame("ScrollFrame", "ForeverQuestingImportScroll", importPanel, "UIPanelScrollFrameTemplate")
ipScroll:SetPoint("TOPLEFT", 16, -136)
ipScroll:SetSize(380, 190)
local ipBox = CreateFrame("EditBox", nil, ipScroll)
ipBox:SetMultiLine(true)
ipBox:SetFontObject("ChatFontNormal")
ipBox:SetWidth(370)
ipBox:SetAutoFocus(false)
ipBox:SetScript("OnEscapePressed", ipBox.ClearFocus)
ipScroll:SetScrollChild(ipBox)
local ipImport = mkButton(importPanel, "Import", 90)
ipImport:SetPoint("BOTTOMLEFT", 16, 14)
local ipCancel = mkButton(importPanel, "Cancel", 90)
ipCancel:SetPoint("LEFT", ipImport, "RIGHT", 6, 0)
ipCancel:SetScript("OnClick", function() importPanel:Hide() end)
ipImport:SetScript("OnClick", function()
    local name = trim(ipName:GetText() or "")
    if name == "" then say("Give the guide a name first.") return end
    local steps, err = parseQuestGuide(ipBox:GetText() or "")
    if not steps then say(err) return end
    db.guides[name] = ipBox:GetText()
    say(string.format("Imported '%s' (%d steps). Press Start in the Guides window.", name, #steps))
    ipName:SetText(""); ipBox:SetText("")
    importPanel:Hide()
    refreshGuides()
end)

function FQ_ToggleGuides()
    if gp:IsShown() then gp:Hide() else gp:Show() end
end

-- Guides button on the guide window
local guidesBtn = mkButton(guide, "Guides", 80)
guide.guidesBtn = guidesBtn
guidesBtn:SetPoint("LEFT", guide.settingsBtn, "RIGHT", 6, 0)
guidesBtn:SetScript("OnClick", FQ_ToggleGuides)
stopBtn:SetScript("OnClick", function()
    routeIndex = 0
    db.activeGuide = nil
    if FQ_TeamLocalChange then FQ_TeamLocalChange() end
    if IsShiftKeyDown and IsShiftKeyDown() then handlers.clearroute() end   -- and throw the route away
    clearActive()
    guideUpdate()
end)
stopBtn:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_TOP")
    GameTooltip:SetText("Stop guiding", 1, 1, 1)
    GameTooltip:AddLine("Pauses the guide; your route waits (Back to my route). Shift-click to clear the route as well.", 0.8, 0.8, 0.8, true)
    GameTooltip:Show()
end)
stopBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)

-- Share window: your quest log with a Share button on each quest.
local shp = makePanel("ForeverQuestingShare", 340, 540)
shp:SetPoint("CENTER", 40, 0)
shp:SetFrameStrata("DIALOG")
local shTitle = mkText(shp, "GameFontNormalLarge", 280)
shTitle:SetPoint("TOPLEFT", 14, -14)
shTitle:SetText("Share quests")
local shNote = mkText(shp, "GameFontDisableSmall", 312)
shNote:SetPoint("TOPLEFT", 14, -40)
local SH_ROWS = 15
local shRows = {}
for i = 1, SH_ROWS do
    local y = -76 - (i - 1) * 26
    local row = {}
    row.text = mkText(shp, "GameFontHighlight", 236)
    row.text:SetPoint("TOPLEFT", 14, y - 4)
    row.text:SetMaxLines(1)
    row.btn = mkButton(shp, "Share", 64, 22)
    row.btn:SetPoint("TOPRIGHT", -16, y)
    shRows[i] = row
end
local shPage, shPageText = 1, mkText(shp, "GameFontNormalSmall", 100, "CENTER")
local shPrev, shNext = mkButton(shp, "<", 30, 22), mkButton(shp, ">", 30, 22)
local shAll = mkButton(shp, "Share all", 90, 24)
shAll:SetPoint("BOTTOMLEFT", 14, 14)
shPrev:SetPoint("BOTTOM", -50, 16)
shPageText:SetPoint("BOTTOM", 0, 20)
shNext:SetPoint("BOTTOM", 50, 16)
local shRefresh = mkButton(shp, "Refresh", 80, 24)
shRefresh:SetPoint("BOTTOMRIGHT", -16, 14)

local function refreshShare()
    if not db then return end
    local list = {}
    for i = 1, logCount() do
        local t, lvl, isHeader = logInfo(i)
        if t and not isHeader then list[#list + 1] = { title = t, level = lvl } end
    end
    shNote:SetText(FQ_InParty() and "Pick a quest to send to everyone in your party. They get the game's normal 'share quest' prompt."
                                or "|cffff9933You are not in a party.|r Join a party first, then share.")
    local pages = math.max(1, math.ceil(#list / SH_ROWS))
    if shPage > pages then shPage = pages end
    shPageText:SetText(shPage .. " / " .. pages)
    for i = 1, SH_ROWS do
        local row, q = shRows[i], list[(shPage - 1) * SH_ROWS + i]
        if q then
            row.text:SetText((q.level and q.level > 0 and ("[" .. q.level .. "] ") or "") .. q.title)
            row.btn:SetScript("OnClick", function()
                local ok, why = FQ_ShareOne(q.title)
                if ok then say("Shared '" .. q.title .. "' with your party.") else say(why) end
            end)
            row.text:Show(); row.btn:Show()
        else
            row.text:Hide(); row.btn:Hide()
        end
    end
    shPrev:SetEnabled(shPage > 1)
    shNext:SetEnabled(shPage < pages)
end
shPrev:SetScript("OnClick", function() shPage = shPage - 1; refreshShare() end)
shNext:SetScript("OnClick", function() shPage = shPage + 1; refreshShare() end)
shRefresh:SetScript("OnClick", refreshShare)
shAll:SetScript("OnClick", function() FQ_ShareQuest("all") end)
shp:SetScript("OnShow", function() shPage = 1; refreshShare() end)

function FQ_ToggleShare()
    if shp:IsShown() then shp:Hide() else shp:Show() end
end
function handlers.share(args)
    if args == nil or args:gsub("%s", "") == "" then FQ_ToggleShare() else FQ_ShareQuest(args) end
end

local teamBtn = mkButton(guide, "Solo", 90)
guide.teamBtn = teamBtn
-- shows how you quest; Co-op opens the team window, Solo the choice of mode
teamBtn:SetScript("OnClick", function()
    if FQ_QuestMode and FQ_QuestMode() == "coop" then
        if FQ_ToggleTeam then FQ_ToggleTeam() end
    elseif FQ_OpenModes then FQ_OpenModes() end
end)
teamBtn:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    if FQ_QuestMode and FQ_QuestMode() == "coop" then
        GameTooltip:SetText("Co-op questing", 1, 1, 1)
        GameTooltip:AddLine("You quest with your party: everyone follows one leader's guide. Click for the team window (and to switch to solo).", nil, nil, nil, true)
    else
        GameTooltip:SetText("Solo questing", 1, 1, 1)
        GameTooltip:AddLine("Your own route; your party's guides are ignored. Click to switch to co-op.", nil, nil, nil, true)
    end
    GameTooltip:Show()
end)
teamBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
local shareBtn = mkButton(guide, "Share quest", 90)
guide.shareBtn = shareBtn
shareBtn:SetPoint("LEFT", guide.stopBtn, "RIGHT", 6, 0)
shareBtn:SetScript("OnClick", function()
    -- One click shares the quest this step is for; Shift-click (or no quest) opens the list.
    local title = active and (active.key or active.title)
    if IsShiftKeyDown and IsShiftKeyDown() then FQ_ToggleShare() return end
    if title and FQ_LogIndexOf(title) then
        local ok, why = FQ_ShareOne(title)
        if ok then say("Shared '" .. title .. "' with your party.") else say(why) end
    else
        FQ_ToggleShare()
    end
end)
shareBtn:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText("Share quest", 1, 1, 1)
    GameTooltip:AddLine("Sends the quest this step is for to your party.", nil, nil, nil, true)
    GameTooltip:AddLine("Shift-click: pick any quest from your log.", 0.7, 0.7, 0.7, true)
    GameTooltip:Show()
end)
shareBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)

function FQ_ApplyScales()
    if not db then return end
    arrow:SetScale(db.arrowScale or 1.5)
    if FQ_ApplyArrowText then FQ_ApplyArrowText() end
    bar:SetScale(db.barScale or 1.25)
    guide:SetScale(db.guideScale or 1.15)
    -- see-through: the background (and the instruction / hint panels) by db.guideBg, the
    -- whole window, text included, by db.guideAlpha
    local bg = db.guideBg or 1
    if guide.solid then guide.solid:SetAlpha(bg) end
    if guide.SetBackdropColor then guide:SetBackdropColor(0.05, 0.05, 0.1, bg) end
    if guide.SetBackdropBorderColor then guide:SetBackdropBorderColor(1, 1, 1, math.max(bg, 0.25)) end
    guide.howBG:SetAlpha(math.max(bg, 0.15))
    guide.hintBG:SetAlpha(math.max(bg, 0.15))
    guide.band:SetAlpha(math.max(bg, 0.3))
    guide:SetAlpha(db.guideAlpha or 1)
    if FQ_SetGuideWidth then FQ_SetGuideWidth(db.guideWidth) end
end

function handlers.guides() FQ_ToggleGuides() end
function handlers.guide(args)
    if args:lower() == "stop" then
        db.activeGuide = nil
        if FQ_TeamLocalChange then FQ_TeamLocalChange() end
        say("Guide stopped.")
    else
        FQ_ToggleGuide()
    end
end

function handlers.questie()
    say("Questie data: " .. FQ_QuestieStatus())
    if db.area then
        local list = FQ_QuestieAvailable(db.area, planLevel())
        say(string.format("%s: %d quests you could pick up at level %d.", db.area, list and #list or 0, planLevel()))
        for i = 1, math.min(5, list and #list or 0) do
            print(string.format("  %s (lv %d) from %s", list[i].name, list[i].level, list[i].npc or "?"))
        end
    end
end

---------------------------------------------------------------------------
-- Flight planning: for long trips, which flight path to take.
-- Uses the flight paths YOUR character has discovered (remembered whenever the
-- game lets us read them, e.g. when you open a flight master's map). The
-- arrow/bar point at the flight master, then at where you land, then at the
-- destination. The numbered plan shows in the hints.
---------------------------------------------------------------------------
local function charKey() return (UnitName("player") or "?") .. "-" .. (GetRealmName() or "?") end

local function continentOf(map)
    local m, guard = map, 0
    local continentType = (Enum and Enum.UIMapType and Enum.UIMapType.Continent) or 2
    local top
    while m and m ~= 0 and guard < 10 do
        local info = C_Map.GetMapInfo(m)
        if not info then break end
        if info.mapType == continentType then return m end
        if (info.mapType or 9) > continentType then top = m end   -- highest zone-level map seen
        m, guard = info.parentMapID, guard + 1
    end
    -- some of Forever's own areas have no continent above them: treat their top map as one
    return top
end

-- Remember the flight paths you've discovered, and which ones you can fly to from each
-- flight master. Only read while a flight master's map is open: that's the one moment the
-- game tells us truthfully which nodes are discovered and connected (state "Reachable").
function FQ_CaptureTaxi()
    if not (db and C_TaxiMap and C_TaxiMap.GetAllTaxiNodes and C_Map) then return end
    local map = C_Map.GetBestMapForUnit("player")
    local c = map and continentOf(map)
    if not c then return end
    local ok, nodes = pcall(C_TaxiMap.GetAllTaxiNodes, c)
    if not ok or type(nodes) ~= "table" then return end
    local FS = (Enum and Enum.FlightPathState) or {}
    local CURRENT, REACHABLE = FS.Current or 0, FS.Reachable or 1
    local here
    for _, n in ipairs(nodes) do if n.state == CURRENT then here = n end end
    if not here then return end   -- map not open at a flight master: states can't be trusted
    local fac = UnitFactionGroup and UnitFactionGroup("player")
    local FF = (Enum and Enum.FlightPathFaction) or {}
    local function mine(n)   -- skip the other faction's nodes
        if not n.faction or n.faction == (FF.Neutral or 0) then return true end
        return (fac == "Horde" and n.faction == (FF.Horde or 1)) or (fac == "Alliance" and n.faction == (FF.Alliance or 2))
    end
    local key = charKey()
    db.taxiByChar[key] = db.taxiByChar[key] or {}
    db.taxiReach[key] = db.taxiReach[key] or {}
    local known, reach = db.taxiByChar[key], db.taxiReach[key]
    known[c], reach[c] = known[c] or {}, reach[c] or {}
    local added = 0
    local function remember(n)
        if n.nodeID and n.name and n.position and not known[c][n.nodeID] then
            known[c][n.nodeID] = { name = n.name, x = n.position.x, y = n.position.y }
            added = added + 1
        end
    end
    remember(here)
    local list = {}
    for _, n in ipairs(nodes) do
        if n.state == REACHABLE and n.nodeID and mine(n) then
            remember(n)
            list[n.nodeID] = true
        end
    end
    reach[c][here.nodeID] = list
    -- Flights that leave this continent (as the game sees it): WoW Forever links some of its
    -- own areas to the old continents by flight. Ask for the other continents' nodes too and
    -- keep the ones this flight master can reach.
    db.taxiCross = db.taxiCross or {}
    db.taxiCross[key] = db.taxiCross[key] or {}
    local cross = {}
    local others, seenC = {}, { [c] = true }
    local function addC(id) if id and not seenC[id] then seenC[id] = true; others[#others + 1] = id end end
    addC(1414); addC(1415); addC(1945)
    if FQ_ForeverMapIds then for _, id in ipairs(FQ_ForeverMapIds()) do addC(continentOf(id)) end end
    for oc in pairs(known) do addC(oc) end
    for _, oc in ipairs(others) do
        local ok2, onodes = pcall(C_TaxiMap.GetAllTaxiNodes, oc)
        if ok2 and type(onodes) == "table" then
            known[oc] = known[oc] or {}
            for _, n in ipairs(onodes) do
                if n.state == REACHABLE and n.nodeID and n.name and n.position and mine(n) and not list[n.nodeID] then
                    if not known[oc][n.nodeID] then
                        known[oc][n.nodeID] = { name = n.name, x = n.position.x, y = n.position.y }
                        added = added + 1
                    end
                    cross[n.nodeID] = oc
                end
            end
        end
    end
    db.taxiCross[key][c] = db.taxiCross[key][c] or {}
    db.taxiCross[key][c][here.nodeID] = next(cross) and cross or nil
    return added
end

-- Discovered nodes on a continent with cached world coordinates.
local taxiWorld = {}
local function taxiNodes(c)
    local mine = db.taxiByChar and db.taxiByChar[charKey()]
    local src = mine and mine[c]
    if not src then return {} end
    local cache = taxiWorld[c]
    local count = 0
    for _ in pairs(src) do count = count + 1 end
    if cache and cache.count == count then return cache.list end
    local list = {}
    for id, n in pairs(src) do
        local w = waypointWorldPos({ map = c, x = n.x, y = n.y })
        if w then list[#list + 1] = { id = id, name = n.name, map = c, x = n.x, y = n.y, wx = w.x, wy = w.y } end
    end
    taxiWorld[c] = { count = count, list = list }
    return list
end

local function d2(ax, ay, bx, by) return math.sqrt((ax - bx) ^ 2 + (ay - by) ^ 2) end

local FLIGHT_MIN_TRIP = 900     -- yards; shorter trips aren't worth a flight
local planCache = setmetatable({}, { __mode = "k" })

local committed   -- { wp =, plan = }: the plan in use; never re-planned in mid-air
local function flightPlanFor(wp)
    if not db or db.flightPlans == false or not wp then return end
    if UnitOnTaxi and UnitOnTaxi("player") then
        return committed and committed.wp == wp and committed.plan or nil
    end
    local c = planCache[wp]
    if c and GetTime() - c.t < 2 then return c.plan end
    local plan
    local pm, _, me = playerWorldPos()
    local dest = waypointWorldPos(wp)
    if pm and me and dest then
        local pc, wc = continentOf(pm), continentOf(wp.map)
        local D = d2(me.x, me.y, dest.x, dest.y)
        -- Crossing into another zone is rarely a straight walk (lakes, mountains, city exits):
        -- treat the straight-line distance as optimistic so a flight gets a fair look.
        local pn, wn = mapName(pm), mapName(wp.map)
        if pn and wn and pn ~= "?" and wn ~= "?" and pn ~= wn then D = D * 1.6 end
        if pc and pc == wc and D >= FLIGHT_MIN_TRIP then
            local nodes = taxiNodes(pc)
            local reach = db.taxiReach and db.taxiReach[charKey()] and db.taxiReach[charKey()][pc] or {}
            if #nodes >= 2 then
                local byId = {}
                for _, n in ipairs(nodes) do byId[n.id] = n end
                -- Riders (level 40+) cover ground faster, so flying has to beat that.
                local walk = ((UnitLevel("player") or 1) >= 40) and 0.65 or 1
                local OVERHEAD = 250   -- talking to the flight master, loading, landing
                local best, bestCost
                for _, a in ipairs(nodes) do
                    local links = reach[a.id]     -- only flights I have actually seen offered from a
                    if links then
                        local dMe = d2(me.x, me.y, a.wx, a.wy) * walk
                        for id in pairs(links) do
                            local b = byId[id]
                            if b and b ~= a then
                                -- walk to a, fly a->b at ~2x ground speed, ride/walk b->destination
                                local cost = dMe + OVERHEAD + d2(a.wx, a.wy, b.wx, b.wy) / 2
                                    + d2(b.wx, b.wy, dest.x, dest.y) * walk
                                if not bestCost or cost < bestCost then best, bestCost = { a, b }, cost end
                            end
                        end
                    end
                end
                if best and bestCost < D * walk * 0.8 then
                    plan = { from = best[1], to = best[2], toStart = d2(me.x, me.y, best[1].wx, best[1].wy),
                             final = d2(best[2].wx, best[2].wy, dest.x, dest.y) }
                    committed = { wp = wp, plan = plan }
                end
            elseif #nodes == 0 then
                plan = { unknown = true }
            end
        elseif pc and wc and pc ~= wc then
            -- another continent: a flight from a flight master here that lands over there
            local xr = db.taxiCross and db.taxiCross[charKey()] and db.taxiCross[charKey()][pc]
            if xr then
                local there = {}
                for _, n in ipairs(taxiNodes(wc)) do there[n.id] = n end
                local best, bestCost
                for _, a in ipairs(taxiNodes(pc)) do
                    for id, oc in pairs(xr[a.id] or {}) do
                        local b = oc == wc and there[id]
                        if b then
                            local cost = d2(me.x, me.y, a.wx, a.wy) + d2(b.wx, b.wy, dest.x, dest.y)
                            if not bestCost or cost < bestCost then best, bestCost = { a, b }, cost end
                        end
                    end
                end
                if best then
                    plan = { from = best[1], to = best[2], toStart = d2(me.x, me.y, best[1].wx, best[1].wy),
                             final = d2(best[2].wx, best[2].wy, dest.x, dest.y), cross = true }
                    committed = { wp = wp, plan = plan }
                end
            end
        end
    end
    planCache[wp] = { t = GetTime(), plan = plan }
    return plan
end

-- "toStart" (walk to the flight master), "board" (you're there), "flying", "landed" (go direct)
local function flightPhase(plan)
    if UnitOnTaxi and UnitOnTaxi("player") then return "flying" end
    local pm, _, me = playerWorldPos()
    if not me then return "toStart" end
    if plan.cross then
        -- (world coordinates only compare on the same continent)
        if pm and continentOf(pm) == plan.to.map then return "landed" end
        if d2(me.x, me.y, plan.from.wx, plan.from.wy) < 60 then return "board" end
        return "toStart"
    end
    if d2(me.x, me.y, plan.to.wx, plan.to.wy) < 60 then return "landed" end
    if d2(me.x, me.y, plan.from.wx, plan.from.wy) < 60 then return "board" end
    return "toStart"
end

-- What the arrow and compass bar should point at right now.
function FQ_SteerTarget(wp)
    local plan = flightPlanFor(wp)
    if not plan or plan.unknown then return wp end
    local phase = flightPhase(plan)
    if phase == "landed" then return wp end
    if phase == "toStart" or phase == "board" then
        return { map = plan.from.map, x = plan.from.x, y = plan.from.y }, "Flight master: " .. plan.from.name
    end
    return { map = plan.to.map, x = plan.to.x, y = plan.to.y }, "Flying to " .. plan.to.name
end

-- Numbered plan for the hint area, current step highlighted.
function FQ_FlightText(wp)
    local plan = flightPlanFor(wp)
    if not plan then return end
    if plan.unknown then
        return "|cff888888Long trip: open a flight master's map once and I can plan flights for you.|r"
    end
    local phase = flightPhase(plan)
    local function step(n, active, text)
        return (active and "|cff55ff55" or "|cffbbbbbb") .. n .. ". " .. text .. "|r"
    end
    local lines = {
        step(1, phase == "toStart" or phase == "board",
            "Flight master at " .. plan.from.name .. (phase == "toStart" and (" (" .. fmtYards(plan.toStart) .. ")") or "")
            .. ": fly to " .. plan.to.name),
        step(2, phase == "flying", "Ride the flight"),
        step(3, phase == "landed", "Then " .. fmtYards(plan.final) .. " on foot"),
    }
    return table.concat(lines, "\n")
end

-- /fq why: where did the current step's location come from? (for bug reports)
function handlers.why()
    local st = active
    if not st then say("No active step.") return end
    local pm = C_Map.GetBestMapForUnit("player")
    local pp = pm and C_Map.GetPlayerMapPosition(pm, "player")
    local yards = vectorToWaypoint(st)
    say(string.format("Step: %s", st.title or st.key or "?"))
    say(string.format("  location from: %s", st.src or "a saved/manual point"))
    say(string.format("  target map: %s (id %s) at %.1f, %.1f", mapName(st.map) or "?", tostring(st.map), (st.x or 0) * 100, (st.y or 0) * 100))
    say(string.format("  you: %s (id %s) at %s", pm and mapName(pm) or "?", tostring(pm), pp and string.format("%.1f, %.1f", pp.x * 100, pp.y * 100) or "no position"))
    say("  straight-line distance: " .. (yards and string.format("%d yards", yards) or "unknown"))
    local chain, m, guard = {}, st.map, 0
    while m and guard < 6 do
        local info = C_Map.GetMapInfo(m)
        if not info then break end
        chain[#chain + 1] = info.name .. " (" .. m .. ")"
        m, guard = info.parentMapID, guard + 1
    end
    say("  target map inside: " .. (#chain > 0 and table.concat(chain, " < ") or "unknown"))
    if st.entrance then
        say(string.format("  area hub: area=%s, %s", tostring(db.area), db.entrances[db.area or ""] and "a hub you saved (/fq entrance)" or (st.learned and "learned from your play" or "other")))
    end
end

function handlers.flight()
    local mine = db.taxiByChar[charKey()]
    local n = 0
    for _, nodes in pairs(mine or {}) do for _ in pairs(nodes) do n = n + 1 end end
    local added = FQ_CaptureTaxi()
    say(string.format("I know %d of your flight paths%s.", n, added and (added > 0 and (" (+" .. added .. " just now)") or "") or " (I can only learn new ones while a flight master's map is open, so talk to a flight master)"))
end

end
do
---------------------------------------------------------------------------
-- Plain-language instructions: where to go, what to do there, what happens next
---------------------------------------------------------------------------
local COMPASS8 = { "north", "north-east", "east", "south-east", "south", "south-west", "west", "north-west" }

-- "about 340 yards to the north-east (to your right)"
local function dirPhrase(step, crow, spot)
    local yards, bearing, why = vectorToWaypoint(spot or FQ_ExactSpot(step) or step)
    if not yards then return why or "somewhere I can't measure from here" end
    if yards < 40 then return "right here" end
    local idx = math.floor((bearing + math.pi / 8) / (math.pi / 4)) % 8
    local rel = normAngle(bearing + (GetPlayerFacing() or 0))
    local a = math.abs(rel)
    local side = (a < 0.5 and "straight ahead") or (a > 2.6 and "behind you") or (rel > 0 and "to your right" or "to your left")
    local dist = string.format("%d yards", yards)
    if crow then return string.format("about %s to the %s as the crow flies", dist, COMPASS8[idx + 1]) end
    return string.format("about %s to the %s (%s)", dist, COMPASS8[idx + 1], side)
end

-- When the stop is in another zone (or you're inside a city), say so plainly and tell the
-- player how to get there instead of pretending it's a straight walk.
local CITY_MAPS = { ["Undercity"] = true, ["Orgrimmar"] = true, ["Stormwind City"] = true, ["Ironforge"] = true,
                    ["Darnassus"] = true, ["Thunder Bluff"] = true }
local function travelAdvice(step)
    if not (step and step.map and C_Map and C_Map.GetBestMapForUnit) then return end
    local pm = C_Map.GetBestMapForUnit("player")
    if not pm or pm == step.map then return end
    local pn, sn = mapName(pm), mapName(step.map)
    if not pn or not sn or pn == "?" or sn == "?" or pn == sn then return end
    local function inst(m)
        local i = C_Map.GetWorldPosFromMapPos and C_Map.GetWorldPosFromMapPos(m, CreateVector2D(0.5, 0.5))
        return i
    end
    local pi, si = inst(pm), inst(step.map)
    local t = "You're in " .. pn .. "; this stop is in " .. sn .. "."
    if CITY_MAPS[pn] then t = t .. " Leave the city first." end
    if pi and si and pi ~= si then
        local horde = UnitFactionGroup and UnitFactionGroup("player") == "Horde"
        local how
        if pi == 0 and si == 1 then      -- Eastern Kingdoms -> Kalimdor
            how = horde and "Take the zeppelin from Undercity to Orgrimmar, or the boat from Booty Bay to Ratchet."
                         or "Take the boat from Menethil Harbor to Auberdine, or the one from Stormwind harbor to Teldrassil."
        elseif pi == 1 and si == 0 then  -- Kalimdor -> Eastern Kingdoms
            how = horde and "Take the zeppelin from Orgrimmar to Undercity, or the boat from Ratchet to Booty Bay."
                         or "Take the boat from Auberdine to Menethil Harbor, or the one from Teldrassil to Stormwind."
        else
            -- one of WoW Forever's own areas: these are often linked by flight
            how = "If a flight master near you flies there, take that flight (open its flight map once and I'll plan it); otherwise a boat, zeppelin or portal."
        end
        if pi == 0 or pi == 1 then if si == 0 or si == 1 then t = t .. " Another continent, so no flying there. " .. how .. " A mage portal also works." return t end end
        t = t .. " " .. how
        return t
    end
    local yards = vectorToWaypoint(step)
    if yards and yards < 2500 then
        return t .. " It's close: walk there, no flight needed."
    end
    local hub = FQ_HubFor and FQ_HubFor(sn)
    t = t .. (hub and (" Head for " .. hub .. " (fly if there's a flight master you know).") or " Fly if there's a flight master you know.")
    return t
end

local function zonePhrase(step)
    local z = step.map and mapName(step.map)
    local here = C_Map.GetBestMapForUnit("player")
    if z and z ~= "?" and step.map ~= here then return " in " .. z end
    return ""
end

local function objectiveList(title, qid)
    local objs, inLog = logObjectives(title, qid)
    local items, unfinished = {}, false
    for _, o in ipairs(objs) do
        if o.text then items[#items + 1] = (o.done and "done - " or "still to do - ") .. o.text end
        if not o.done then unfinished = true end
    end
    return items, unfinished, inLog
end

-- Quests more than 1 level above the player get a clear warning on every step.
function FQ_LevelCaution(step)
    if not (step and step.key and step.stage and db) then return end
    local L = db.learned[step.key]
    local row = step.qid and QUESTRIGHT_DATA and QUESTRIGHT_DATA[step.qid]
    local lvl = step.level or (row and row[2]) or (L and L.level)
    local me = UnitLevel("player") or 1
    if not lvl or lvl < me + 2 then return end
    local gap = lvl - me
    local label = (gap >= 4 and "|cffff3333VERY DANGEROUS") or (gap == 3 and "|cffff6666DANGEROUS") or "|cffff9933CAUTION"
    return string.format("%s: this is a level %d quest, %d levels above you (you are %d). Expect hard fights; bring a group or skip it.|r",
        label, lvl, gap, me)
end

function FQ_DescribeStep(step, withNext)
    if not (step and db) then return "" end
    local q = step.key and ('"' .. step.key .. '"') or nil
    local L = step.key and db.learned[step.key]
    local npc = step.npc
    if not npc and step.key and step.stage ~= 2 then npc = FQ_LearnedNpc(step.key, step.stage, step.qid) end
    -- where the arrow leads for this step: the nearest spot for what's still to do
    local spot = FQ_ObjectiveTarget and FQ_ObjectiveTarget(step)
    local trav = travelAdvice(spot or step)
    local where, zone = dirPhrase(step, trav ~= nil, spot), zonePhrase(spot or step)
    local here = where == "right here" or (not trav and spot and FQ_AtSpot(spot)) or false
    local out = {}
    if trav then out[1] = trav end
    local team = FQ_TeamStepNote and FQ_TeamStepNote(step)
    local caution = not (team and team.only) and FQ_LevelCaution(step)
    if caution then
        out[#out + 1] = step.stage == 1 and (caution .. " Think before you accept it.") or caution
    end

    if step.entrance then
        if not trav then out[#out + 1] = "Travel to " .. (db.area or "your quest area") .. ": the quest hub is " .. where .. "." end
        if not trav then out[#out + 1] = "Look for NPCs with a yellow ! above their head." end
    elseif not step.key then
        out[#out + 1] = (step.title or "The waypoint") .. (here and " is right here." or (" is " .. where .. zone .. "."))
    elseif team and team.only then
        out[#out + 1] = team.text
        if not here then
            out[#out + 1] = (spot and (spot.help or spot.pickup) or npc or "The place") .. " is " .. where .. zone .. "."
        end
    elseif step.stage == 1 then
        local who = npc or "the quest giver"
        if here then
            out[#out + 1] = "You're at the quest giver. Talk to " .. who .. " (yellow !) and accept " .. q .. "."
        else
            out[#out + 1] = "Go to " .. who .. zone .. ": " .. where .. ". Accept " .. q .. "."
        end
    elseif step.stage == 2 then
        if team then out[#out + 1] = team.text end
        local place = spot and spot.title and ((spot.leader and (spot.leader .. "'s spot for ") or "the nearest spot for ") .. spot.title)
        local from = spot and spot.from and (spot.title .. " (from " .. spot.from .. ")") or (spot and spot.title)
        if spot and spot.inside and IsInInstance and IsInInstance() then
            out[#out + 1] = "You're inside. Look for " .. from .. "."
        elseif spot and spot.inside then
            out[#out + 1] = (here and ("You're at the way into " .. spot.inside .. ".") or ("Go to the way into " .. spot.inside .. zone .. ": " .. where .. ".")) .. " Inside: " .. from .. "."
        elseif spot and spot.buy then
            out[#out + 1] = (here and ("You're at " .. spot.buy .. ".") or ("Go to " .. spot.buy .. zone .. ": " .. where .. ".")) .. " Buy " .. spot.title .. "."
        elseif place then out[#out + 1] = here and ("You're at " .. place .. ".") or ("Go to " .. place .. zone .. ": " .. where .. ".")
        else out[#out + 1] = here and ("You're in the objective area for " .. q .. ".") or ("Go to the objective area for " .. q .. zone .. ": " .. where .. ".") end
        local items = objectiveList(step.key, step.qid)
        if #items > 0 then out[#out + 1] = "Objectives: " .. table.concat(items, "; ") .. "." end
        local qi = FQ_QuestieInfoByTitle and FQ_QuestieInfoByTitle(step.key, step.qid)
        local turnNpc = (qi and qi.finisher and qi.finisher.npc) or FQ_LearnedNpc(step.key, 3, step.qid)
        if not (team and team.notMine) then out[#out + 1] = "Then turn it in" .. (turnNpc and (" to " .. turnNpc) or "") .. "." end
    else
        local items, unfinished, inLog = objectiveList(step.key, step.qid)
        local who = npc or "the quest giver"
        if unfinished and inLog then
            out[#out + 1] = "Not ready to turn in yet. Finish your objectives first: " .. table.concat(items, "; ") .. "."
            out[#out + 1] = "Then go to " .. who .. zone .. " (" .. where .. ") and hand in " .. q .. "."
        else
            out[#out + 1] = (here and ("You're at the turn-in. Talk to " .. who .. " (yellow ? above their head).")
                or ("Go to " .. who .. zone .. ": " .. where .. ". Talk to them (yellow ?)."))
            out[#out + 1] = "Turn in " .. q .. " (pick a reward if offered)."
        end
    end

    if withNext and db.route and routeIndex > 0 then
        local n = db.route[routeIndex + 1]
        if n and step.stage == 2 and n.stage == 3 and n.key == step.key and n.qid == step.qid then n = db.route[routeIndex + 2] end   -- (said already)
        if n then
            local a = actionFor(n)
            out[#out + 1] = "|cffbbbbbbAfter that: " .. a[3] .. " " ..
                (n.entrance and (db.area or "the area") or (n.key and ('"' .. n.key .. '"') or n.title or "the next stop")) .. ".|r"
        else
            out[#out + 1] = "|cffbbbbbbThat's the end of this route.|r"
        end
    end
    return table.concat(out, " ")
end

function handlers.suggest(arg)
    arg = (arg or ""):lower()
    if arg == "on" then db.suggestPickups = true elseif arg == "off" then db.suggestPickups = nil
    else db.suggestPickups = (db.suggestPickups ~= true) and true or nil end
    say("Suggesting new quests to pick up: " .. (db.suggestPickups and "ON (in your chosen area/dungeon)" or "OFF (only your quest log)"))
    if FQ_Replan then FQ_Replan(true) end
end

function handlers.hud()
    say("The compact view was removed. Use /fq for the guide.")
end

SLASH_FOREVERQUESTING1 = "/fq"
SLASH_FOREVERQUESTING2 = "/forever"
SlashCmdList.FOREVERQUESTING = function(msg)
    local cmd, rest = (msg or ""):match("^(%S*)%s*(.-)$")
    cmd = cmd:lower()
    if cmd == "" then FQ_ToggleGuide() return end
    local fn = handlers[cmd]
    if fn then fn(rest) else usage() end
end

---------------------------------------------------------------------------
-- Getting round obstacles: the game gives addons no terrain data, so the addon learns
-- the ground you've actually travelled (a coarse trail grid, shared by all your
-- characters). When the straight line is a big detour compared with a trail you've
-- walked, the arrow follows the trail. Where you've never been, it points straight.
---------------------------------------------------------------------------
do
    local CELL, OFF, SPAN, MAX_CELLS = 30, 4096, 8192, 60000
    local function cellOf(x, y) return math.floor(x / CELL), math.floor(y / CELL) end
    local function keyOf(ix, iy) return (ix + OFF) * SPAN + (iy + OFF) end
    local function unkey(k) local ix = math.floor(k / SPAN); return ix - OFF, k - ix * SPAN - OFF end
    local function mark(set, ix, iy)
        local k = keyOf(ix, iy)
        if not set[k] and (db.trailCount or 0) < MAX_CELLS then
            set[k] = true
            db.trailCount = (db.trailCount or 0) + 1
        end
    end

    local last, acc = nil, 0
    local rec = CreateFrame("Frame")
    rec:SetScript("OnUpdate", function(_, el)
        acc = acc + el
        if acc < 1 or not db or db.trailRoute == false then return end
        acc = 0
        if UnitOnTaxi and UnitOnTaxi("player") then last = nil return end
        local _, _, me, inst = playerWorldPos()
        if not me or not inst then last = nil return end
        db.trail = db.trail or {}
        local set = db.trail[inst]
        if not set then set = {}; db.trail[inst] = set end
        if last and last.inst == inst then
            local d = math.sqrt((me.x - last.x) ^ 2 + (me.y - last.y) ^ 2)
            if d < 120 then
                local steps = math.ceil(d / (CELL / 2))
                for i = 1, steps - 1 do
                    mark(set, cellOf(last.x + (me.x - last.x) * i / steps, last.y + (me.y - last.y) * i / steps))
                end
            end
        end
        mark(set, cellOf(me.x, me.y))
        last = { x = me.x, y = me.y, inst = inst }
    end)

    local function nearestCell(set, ix, iy, maxR)
        if set[keyOf(ix, iy)] then return ix, iy end
        for r = 1, maxR do
            local best, bx, by
            for dx = -r, r do
                for dy = -r, r do
                    if math.max(math.abs(dx), math.abs(dy)) == r and set[keyOf(ix + dx, iy + dy)] then
                        local d = dx * dx + dy * dy
                        if not best or d < best then best, bx, by = d, ix + dx, iy + dy end
                    end
                end
            end
            if best then return bx, by end
        end
    end

    -- A* over visited cells; returns a list of cell keys from start to target, or nil.
    local function astar(set, sx, sy, tx, ty)
        local g, came, closed = {}, {}, {}
        local heap, n = {}, 0
        local function push(k, f)
            n = n + 1; heap[n] = { k, f }
            local i = n
            while i > 1 do
                local p = math.floor(i / 2)
                if heap[p][2] <= heap[i][2] then break end
                heap[p], heap[i] = heap[i], heap[p]; i = p
            end
        end
        local function pop()
            local top = heap[1]
            heap[1] = heap[n]; heap[n] = nil; n = n - 1
            local i = 1
            while true do
                local l, r, m = i * 2, i * 2 + 1, i
                if l <= n and heap[l][2] < heap[m][2] then m = l end
                if r <= n and heap[r][2] < heap[m][2] then m = r end
                if m == i then break end
                heap[m], heap[i] = heap[i], heap[m]; i = m
            end
            return top
        end
        local sk, tk = keyOf(sx, sy), keyOf(tx, ty)
        g[sk] = 0
        push(sk, math.sqrt((sx - tx) ^ 2 + (sy - ty) ^ 2))
        local expanded = 0
        while n > 0 and expanded < 5000 do
            local cur = pop()[1]
            if cur == tk then
                local path, k = {}, cur
                while k do table.insert(path, 1, k); k = came[k] end
                return path
            end
            if not closed[cur] then
                closed[cur] = true
                expanded = expanded + 1
                local cx, cy = unkey(cur)
                for dx = -1, 1 do
                    for dy = -1, 1 do
                        if dx ~= 0 or dy ~= 0 then
                            local nx, ny = cx + dx, cy + dy
                            local nk = keyOf(nx, ny)
                            if set[nk] and not closed[nk] then
                                local ng = g[cur] + ((dx ~= 0 and dy ~= 0) and 1.414 or 1)
                                if not g[nk] or ng < g[nk] then
                                    g[nk], came[nk] = ng, cur
                                    push(nk, ng + math.sqrt((nx - tx) ^ 2 + (ny - ty) ^ 2))
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    local cache = {}
    function FQ_TrailSteer(wp)
        if not db or db.trailRoute == false or not wp or wp.wx then return end
        if UnitOnTaxi and UnitOnTaxi("player") then return end
        local now = GetTime()
        if cache.wp == wp and now - cache.t < 1.5 then return cache.pt end
        cache.wp, cache.t, cache.pt = wp, now, nil
        local _, _, me, inst = playerWorldPos()
        local dest, dinst = waypointWorldPos(wp)
        if not (me and inst and dest and dinst == inst) then return end
        local D = math.sqrt((me.x - dest.x) ^ 2 + (me.y - dest.y) ^ 2)
        if D < 200 then return end
        local set = db.trail and db.trail[inst]
        if not set then return end
        local ax, ay = cellOf(me.x, me.y)
        local bx, by = cellOf(dest.x, dest.y)
        local sx, sy = nearestCell(set, ax, ay, 4)
        local tx, ty = nearestCell(set, bx, by, 4)
        if not (sx and tx) then return end
        local path = astar(set, sx, sy, tx, ty)
        if not path or #path < 2 then return end
        if (#path - 1) * CELL < D * 1.25 then return end   -- the straight line is fine
        -- aim at a cell about 80 yards along the trail
        local pick
        for i = 2, #path do
            local cx, cy = unkey(path[i])
            local wx, wy = (cx + 0.5) * CELL, (cy + 0.5) * CELL
            pick = { wx = wx, wy = wy }
            if math.sqrt((wx - me.x) ^ 2 + (wy - me.y) ^ 2) >= 80 then break end
        end
        pick.instance, pick.map, pick.x, pick.y = inst, wp.map, wp.x, wp.y
        cache.pt = pick
        return pick
    end
end

---------------------------------------------------------------------------
-- Route markers on the world map (including dungeon maps): numbered pins for the
-- steps of your route that are on the map you're looking at.
---------------------------------------------------------------------------
do
    local pins, acc = {}, 0
    local STAGE_COLOR = { [1] = { 1, 0.85, 0.1 }, [2] = { 0.3, 0.6, 1 }, [3] = { 0.3, 1, 0.4 } }
    local function canvas()
        if not WorldMapFrame then return end
        return (WorldMapFrame.GetCanvas and WorldMapFrame:GetCanvas())
            or (WorldMapFrame.ScrollContainer and WorldMapFrame.ScrollContainer.Child)
    end
    local function pin(cv, i)
        local p = pins[i]
        if not p then
            p = CreateFrame("Frame", nil, cv)
            p:SetFrameLevel(cv:GetFrameLevel() + 60)
            p.bg = p:CreateTexture(nil, "ARTWORK")
            p.bg:SetAllPoints()
            p.bg:SetTexture("Interface\\Buttons\\WHITE8X8")
            p.txt = p:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            p.txt:SetPoint("CENTER")
            p:EnableMouse(true)
            p:SetScript("OnEnter", function(self)
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                GameTooltip:SetText(self.tip or "", 1, 1, 1)
                GameTooltip:Show()
            end)
            p:SetScript("OnLeave", function() GameTooltip:Hide() end)
            pins[i] = p
        end
        if p:GetParent() ~= cv then p:SetParent(cv) end
        return p
    end
    local function update()
        local cv = canvas()
        if not (db and cv and WorldMapFrame:IsShown() and WorldMapFrame.GetMapID) then return end
        local mapID = WorldMapFrame:GetMapID()
        local w, h = cv:GetWidth(), cv:GetHeight()
        local scale = 1 / math.max(cv:GetScale() or 1, 0.1)
        local n = 0
        local route = db.route or {}
        local from = math.max(routeIndex, 1)
        local function put(label, st, current)
            if st.map ~= mapID or not st.x then return end
            n = n + 1
            local p = pin(cv, n)
            local size = current and 26 or 18
            p:SetSize(size, size)
            p:SetScale(scale)
            p:ClearAllPoints()
            p:SetPoint("CENTER", cv, "TOPLEFT", st.x * w, -st.y * h)
            local c = STAGE_COLOR[st.stage or 2] or STAGE_COLOR[2]
            p.bg:SetVertexColor(c[1], c[2], c[3], current and 1 or 0.8)
            p.txt:SetText(label)
            p.tip = (st.title or st.key or "Waypoint")
            p:Show()
        end
        if #route > 0 then
            for i = from, #route do put(tostring(i), route[i], i == routeIndex) end
        elseif active then
            put("*", active, true)
        end
        for i = n + 1, #pins do pins[i]:Hide() end
    end
    local f2 = CreateFrame("Frame")
    f2:SetScript("OnUpdate", function(_, el)
        acc = acc + el
        if acc < 0.5 then return end
        acc = 0
        if WorldMapFrame and WorldMapFrame:IsShown() then pcall(update) end
    end)
end

end
---------------------------------------------------------------------------
-- Team up = your party. Form the party the normal way; QUESTright keeps everyone with the
-- addon on the party leader's area and guide, automatically, with no invites or pop-ups.
-- Picking your own area or guide only stops YOU following (you stay in the party);
-- "Follow leader" puts you back in step. Uses hidden addon messages to the party only.
---------------------------------------------------------------------------
do
local TPFX = "QUESTright"
local SEP = "~"
local members = {}        -- shortName -> { name, level, area, guide, t }
local ixSeen              -- last step update from the team leader: { id, idx, from }
local prog = {}           -- lower name -> { q, st, obj, t }: quest progress on the current step
local syncing = false     -- true while we apply the leader's choice (not a choice of our own)
local paused = false      -- this session: you picked your own area/guide
local lastSent, lastLeader, lastApplied
local syncedWith              -- the leader whose area/guide we last received
local reqTries, reqAt = 0, 0  -- asking the leader to catch us up (after logging in, joining...)
local sentAt = 0              -- when the leader last sent its state
local mirror                  -- follower: { id, from } of the leader's route we show
local rtParts = {}            -- follower: route pieces being received
local rtSentId, rtIdxSent, rtIdxAt = nil, nil, 0   -- leader: what we last sent
local rtSpotSent = ""         -- ... and the spot our arrow was on
local rqrAt = 0
local rtKey
local rtWant = {}             -- leader: who asked for the route (full names)

-- A character's own name: no realm ("-Realm") and no surname (WoW Forever shows names like
-- "Circe Cerredwin", but whispers and addon messages only know "Circe").
local function short(n)
    if not n then return "?" end
    return ((tostring(n):gsub("^%s+", ""):gsub("%-.*$", ""):gsub("%s.*$", "")))
end
local myName = short(UnitName and UnitName("player") or "?")
local badWhisper = {}     -- names the server said aren't there: no more whispers to them
local whisperedAt = {}
local MYVER = FQ_Version()
local askedAt = -100      -- when we last asked the party who has QUESTright
local function clean(s) return (tostring(s or ""):gsub("[~|\n\r]", ""):sub(1, 60)) end

local debugMsgs = false   -- /fq team debug: print every QUESTright team message
-- Team log: everything QUESTright sends and receives for Team up (kept over /reload, last 400 lines)
local function tlog(line)
    if not db then return end
    db.teamLog = db.teamLog or {}
    local ts = date and date("%H:%M:%S") or string.format("%.1f", GetTime())
    local L = db.teamLog
    L[#L + 1] = ts .. "  " .. tostring(line):gsub("[\r\n]", " ")
    while #L > 400 do table.remove(L, 1) end
    if FQ_TeamLogRefresh then FQ_TeamLogRefresh() end
end
FQ_TeamLog = tlog

-- "No player named 'X' is currently playing." after one of our hidden whispers: hide the line
-- and don't whisper X again (until they come back online).
do
    local fmt = ERR_CHAT_PLAYER_NOT_FOUND_S or "No player named '%s' is currently playing."
    local function esc(s) return (s:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0")) end
    local a, b = fmt:match("^(.-)%%s(.*)$")
    local pat = a and ("^" .. esc(a) .. "(.+)" .. esc(b) .. "$")
    local function sysFilter(_, _, msg)
        if not pat or type(msg) ~= "string" then return false end
        local who = msg:match(pat)
        if not who then return false end
        local k = short(who):lower()
        local at = whisperedAt[k]
        if at and GetTime() - at < 15 then
            if not badWhisper[k] then
                badWhisper[k] = true
                tlog(string.format("server: no player named '%s': not whispering them again until they come online", who))
            end
            return true
        end
        return false
    end
    if ChatFrame_AddMessageEventFilter then pcall(ChatFrame_AddMessageEventFilter, "CHAT_MSG_SYSTEM", sysFilter) end
end
local function rawSend(msg, channel, target)
    local f = (C_ChatInfo and C_ChatInfo.SendAddonMessage) or SendAddonMessage
    if not f then tlog("SEND FAILED (this game has no addon messages): " .. msg) return false end
    if channel == "WHISPER" then
        if badWhisper[short(target):lower()] then return false end
        whisperedAt[short(target):lower()] = GetTime()
    end
    local ok, res = pcall(f, TPFX, msg, channel, target)
    local result = not ok and ("error: " .. tostring(res)) or (res == nil and "sent" or tostring(res))
    tlog(string.format("send %s%s  %s  -> %s", channel, target and (" to " .. target) or "", msg, result))
    if debugMsgs then say(string.format("|cff999999sent %s %s%s -> %s|r", channel, target and (target .. " ") or "", msg, result)) end
    return ok
end
-- Outgoing messages wait in a short queue (a few per second) so the game's addon-message
-- limit never drops them.
local outq, bulkq = {}, {}   -- short messages first; route pieces after them
local function send(msg, channel, target, bulk)
    if channel == "WHISPER" and (not target or badWhisper[short(target):lower()]) then return end
    local q = bulk and bulkq or outq
    if #q > (bulk and 400 or 60) then table.remove(q, 1) end
    q[#q + 1] = { msg, channel, target }
end
local heardParty = {}     -- lowercase name -> true once their hidden PARTY messages reach us
local heardWhisper = {}   -- ... their hidden whispers
local seen = {}           -- recent messages, to drop the second copy

local function inGroup()
    return (IsInGroup and IsInGroup()) or (GetNumPartyMembers and GetNumPartyMembers() > 0)
        or (GetNumSubgroupMembers and GetNumSubgroupMembers() > 0) or false
end
local function groupChannel() return (IsInRaid and IsInRaid()) and "RAID" or "PARTY" end

-- Names of the other people in the group (full name for whispers, short name to compare)
local function others()
    local out, raid = {}, IsInRaid and IsInRaid()
    for i = 1, raid and 40 or 4 do
        local u = (raid and "raid" or "party") .. i
        if not UnitExists or UnitExists(u) then
            local n = UnitName(u)
            if n and n ~= "" and n ~= UNKNOWNOBJECT and short(n) ~= myName then out[#out + 1] = short(n) end
        end
    end
    return out
end
local function inMyGroup(name)
    local s = short(name):lower()
    for _, n in ipairs(others()) do if short(n):lower() == s then return true end end
    return false
end
-- To the whole group: the party channel, plus a hidden whisper to each member we haven't heard
-- through the party channel (some servers don't pass hidden party messages on).
local function bcast(msg)
    if not inGroup() then return end
    send(msg, groupChannel())
    for _, n in ipairs(others()) do
        if not heardParty[short(n):lower()] then send(msg, "WHISPER", n) end
    end
end
local function partyWorks() return next(heardParty) ~= nil end
-- Big data (route pieces): to the party channel if it works, else whispers to the ones
-- known to have QUESTright (or only to "only", a list of names that asked).
local function bulkSend(msg, only, known)
    if not inGroup() then return end
    local list = only or others()
    local allHeard = true
    for _, n in ipairs(list) do if not heardParty[short(n):lower()] then allHeard = false end end
    -- (skip the party channel when we only ever hear people through whispers)
    if partyWorks() or (not only and not next(heardWhisper)) then send(msg, groupChannel(), nil, true) end
    if allHeard and partyWorks() then return end
    for _, n in ipairs(list) do
        local k = short(n):lower()
        if not heardParty[k] and (only or not known or known[k]) then send(msg, "WHISPER", n, true) end
    end
end

local function isLeaderUnit(u)
    if UnitIsGroupLeader then return UnitIsGroupLeader(u) end
    if u == "player" and IsPartyLeader then return IsPartyLeader() end
    return false
end
local function leaderName()
    if not inGroup() then return nil end
    if isLeaderUnit("player") then return myName end
    local raid = IsInRaid and IsInRaid()
    for i = 1, raid and 40 or 4 do
        local u = (raid and "raid" or "party") .. i
        if (not UnitExists or UnitExists(u)) and isLeaderUnit(u) then return short(UnitName(u)) end
    end
end
local function iAmLeader() return inGroup() and leaderName() == myName end

-- The team leader: whoever last shared their guide (and you joined), else the party leader.
-- Sharing your guide makes you the team leader; you don't have to be the party leader.
local guideLeader
local function inParty(name)
    if name == myName then return true end
    local raid = IsInRaid and IsInRaid()
    for i = 1, raid and 40 or 4 do
        local u = (raid and "raid" or "party") .. i
        if (not UnitExists or UnitExists(u)) and short(UnitName(u)) == name then return true end
    end
    return false
end
local function followLeader()
    if not inGroup() then return nil end
    if guideLeader and inParty(guideLeader) then return guideLeader end
    return leaderName()
end
local function iLead() return inGroup() and followLeader() == myName end
FQ_TeamLeaderName = function() return followLeader() end

function FQ_TeamMirroring()
    return mirror ~= nil and db ~= nil and inGroup() and not iLead() and not paused and db.teamFollow ~= false
        and mirror.from == followLeader()
end
-- the spot the leader's arrow is on for this step, when they've said so
function FQ_TeamLeaderSpot(step)
    if not (ixSeen and ixSeen.spot and FQ_TeamMirroring()) then return nil end
    if ixSeen.id ~= mirror.id or ixSeen.from ~= mirror.from or ixSeen.idx ~= routeIndex or step ~= db.route[routeIndex] then return nil end
    return ixSeen.spot
end
function FQ_TeamMirrorName() return FQ_TeamMirroring() and mirror.from or nil end

local function myState()
    local ag = db and db.activeGuide
    return clean(db and db.area or ""), clean(ag and ag.name or ""), clean(UnitLevel and UnitLevel("player") or 0)
end

local function validArea(a)
    if a == "" then return nil end
    for _, z in ipairs(ZONES) do if z[1] == a then return a end end
end

-- Level range of an area, and a warning when your level doesn't fit it
local function areaRange(a)
    for _, z in ipairs(ZONES) do if z[1] == a then return z[2], z[3] end end
end
local function rangeText(a)
    local lo, hi = areaRange(a or "")
    return lo and string.format(" (levels %d-%d)", lo, hi) or ""
end
local function levelWarn(a, lvl)
    local lo, hi = areaRange(a or "")
    if lvl ~= nil then lvl = tonumber(lvl) else lvl = (UnitLevel and UnitLevel("player")) or 1 end
    if not lo or not lvl then return nil end
    if lvl < lo - 2 then
        return string.format("You're level %d: %s is for levels %d-%d, so its quests will be too hard (or not offered yet).", lvl, a, lo, hi)
    elseif lvl > hi + 3 then
        return string.format("You're level %d: %s is for levels %d-%d, so its quests will give little experience.", lvl, a, lo, hi)
    end
end
FQ_TeamLevelWarn = levelWarn

-- The leader's choice, applied here. Only area and guide names this addon knows are used.
local function apply(area, guideName, from)
    local key = area .. SEP .. guideName
    local myArea, myGuide = myState()
    if myArea == area and FQ_SameGuide(myGuide, guideName) then lastApplied = key return end
    syncing = true
    local ok = pcall(function()
        local started = false
        if guideName ~= "" and FQ_StartGuideByName then
            local cur = db.activeGuide and db.activeGuide.name
            if not FQ_SameGuide(cur, guideName) then started = FQ_StartGuideByName(guideName) else started = true end
        elseif guideName == "" and db.activeGuide then
            db.activeGuide = nil
        end
        local a = validArea(area)
        if a then db.area = a; db.suggestPickups = true; db.seenWizard = true end
        if (a or not started) and FQ_Replan then FQ_Replan(true) end
    end)
    syncing = false
    lastApplied = key
    tlog(string.format("now following %s: area '%s', guide '%s'%s", from, area, guideName, ok and "" or " (failed)"))
    if ok then
        say(string.format("Following %s%s%s%s.", from, from == leaderName() and " (party leader)" or " (team leader)",
            area ~= "" and (": area |cff66ccff" .. area .. "|r" .. rangeText(area)) or "", guideName ~= "" and (", guide '" .. guideName .. "'") or ""))
        local w = levelWarn(area)
        if w then say("|cffff9933" .. w .. "|r") end
    end
    if FQ_RefreshTeam then FQ_RefreshTeam() end
end

-- Called by every place where YOU change your area or guide.
function FQ_TeamLocalChange()
    if syncing or not db or db.teamFollow == false then return end
    if inGroup() and not iLead() and not paused then
        paused = true
        tlog("picked my own area/guide: stopped following the leader")
        say("You picked your own area/guide, so you're no longer following the party leader (you're still in the party). " ..
            "Team up > Follow leader to follow again.")
        if FQ_RefreshTeam then FQ_RefreshTeam() end
    end
end

-- Route pieces: stops separated by ^, fields by `
local function enc(s) return (tostring(s or ""):gsub("[~|`%^\n\r]", ""):sub(1, 60)) end
local function routeId(route)
    local h = #route
    for i, st in ipairs(route) do
        -- (a "do" step's spot moves with you: it goes with the step number, not with the route)
        local where = (st.stage == 2 or st.src == "the game's quest marker") and "" or
            ((st.map or 0) .. ":" .. math.floor((st.x or 0) * 10000) .. ":" .. math.floor((st.y or 0) * 10000))
        local s = where .. ":" .. (st.stage or 0) .. (st.key or st.title or "") .. (st.qid or "")
        for j = 1, #s do h = (h * 31 + s:byte(j) + i) % 2147483629 end
    end
    return tostring(h)
end
local function guideList(route)
    local name = db.route and db.route.builtin
    if not name or not (db.activeGuide and db.activeGuide.name == name) or #route == 0 then return nil end
    -- step numbers as ranges: 1-20,25,27-40
    local out, a, b = {}, nil, nil
    for _, st in ipairs(route) do
        if not st.gi then return nil end
        if a and st.gi == b + 1 then b = st.gi
        else
            if a then out[#out + 1] = (a == b) and tostring(a) or (a .. "-" .. b) end
            a, b = st.gi, st.gi
        end
    end
    out[#out + 1] = (a == b) and tostring(a) or (a .. "-" .. b)
    return name, table.concat(out, ",")
end
-- does this member have a QUESTright before 0.9.<patch>?
local function before(name, patch)
    local m = members[short(name):lower()]
    local a, b, c = tostring(m and m.ver or ""):match("^(%d+)%.(%d+)%.?(%d*)")
    if not a then return false end
    a, b, c = tonumber(a), tonumber(b), tonumber(c) or 0
    return a == 0 and (b < 9 or (b == 9 and c < patch))
end
local function oldVersion(name) return before(name, 80) end      -- (doesn't know the short form, RH)
-- where my arrow leads for the current "do" step, for the followers: "map~x~y~what"
local function mySpot(route, idx)
    local st = route and route[idx or 0]
    if not (st and st.stage == 2 and st.key and not st.entrance) then return "" end
    local sp = FQ_ObjectiveTarget and FQ_ObjectiveTarget(st) or st
    if sp.help or FQ_TeamHolding(st) then return "" end          -- (I'm done: they go by their own arrow)
    if not (sp.map and sp.x and sp.y) then return "" end
    return table.concat({ sp.map, math.floor(sp.x * 10000 + 0.5), math.floor(sp.y * 10000 + 0.5), sp ~= st and clean(sp.title) or "" }, SEP)
end
local sendRoute
function sendRoute(only, full)
    local route, idx = FQ_RouteSnapshot()
    route = route or {}
    local id = routeId(route)
    local old, new = {}, {}
    for _, n in ipairs(only or others()) do
        if oldVersion(n) then old[#old + 1] = n else new[#new + 1] = n end
    end
    if full and only then
        -- still on its way to them? then don't queue it again
        for i = #only, 1, -1 do
            for _, m in ipairs(bulkq) do
                if m[1]:sub(1, 3 + #id + 1) == "RT" .. SEP .. id .. SEP and (not m[3] or short(m[3]):lower() == short(only[i]):lower()) then
                    table.remove(only, i)
                    break
                end
            end
        end
        if #only == 0 then return end
    end
    -- a built-in guide: everyone has it, so just its step numbers (a message or two, not forty)
    local gname, glist = guideList(route)
    if gname and not full then
        if only and #new == 0 then sendRoute(old, true) return end
        if only then only = new end
        local payload = enc(gname) .. "`" .. FQ_GuidePrint(gname) .. "`" .. glist
        local chunks = {}
        for i = 1, #payload, 200 do chunks[#chunks + 1] = payload:sub(i, i + 199) end
        if not only then
            for i = #bulkq, 1, -1 do
                local m = bulkq[i][1]
                if (m:sub(1, 3) == "RT" .. SEP or m:sub(1, 3) == "RH" .. SEP) and m:sub(4, 3 + #id) ~= id then table.remove(bulkq, i) end
            end
        end
        for p, c in ipairs(chunks) do
            bulkSend(table.concat({ "RH", id, p, #chunks, idx or 0, c }, SEP), only, members)
        end
        if not only then rtSentId, rtIdxSent, rtIdxAt = id, idx, GetTime() end
        tlog(string.format("sent my route to %s: guide '%s', %d steps as step numbers in %d pieces, on step %d",
            only and table.concat(only, ", ") or "the party", gname, #route, #chunks, idx or 0))
        if #old > 0 then sendRoute(old, true) end          -- (after it: this one takes a while)
        return
    end
    local stops, prevMap = {}, nil
    for i = 1, math.min(#route, 300) do
        local st = route[i]
        local m = (st.map == prevMap) and "" or (st.map or 0)
        prevMap = st.map
        stops[#stops + 1] = table.concat({ m, math.floor((st.x or 0) * 1000 + 0.5), math.floor((st.y or 0) * 1000 + 0.5),
            st.stage or 0, (st.entrance and "E" or "") .. (st.guess and "G" or ""), enc(st.key or ""), enc(st.key and "" or st.title), enc(st.npc), st.qid or "" }, "`")
    end
    local chunks, cur = {}, ""
    for _, s in ipairs(stops) do
        if #cur > 0 and #cur + #s + 1 > 215 then chunks[#chunks + 1] = cur; cur = "" end
        cur = cur == "" and s or (cur .. "^" .. s)
    end
    chunks[#chunks + 1] = cur
    -- (older versions refuse more than 60 pieces: they get the first part of a long guide)
    if #old > 0 then while #chunks > 60 do chunks[#chunks] = nil end end
    -- a newer route replaces pieces of an older one that are still waiting to go out
    if not only then
        for i = #bulkq, 1, -1 do
            local m = bulkq[i][1]
            if (m:sub(1, 3) == "RT" .. SEP or m:sub(1, 3) == "RH" .. SEP) and m:sub(4, 3 + #id) ~= id then table.remove(bulkq, i) end
        end
    end
    for p, c in ipairs(chunks) do
        bulkSend(table.concat({ "RT", id, p, #chunks, idx or 0, c }, SEP), only, members)
    end
    if not only then rtSentId, rtIdxSent, rtIdxAt = id, idx, GetTime() end
    tlog(string.format("sent my route to %s: %d stops in %d pieces, on step %d", only and table.concat(only, ", ") or "the party",
        #stops, #chunks, idx or 0))
end
local function decodeRoute(parts, n)
    local route, prevMap = {}, nil
    for p = 1, n do
        for s in (parts[p] .. "^"):gmatch("(.-)%^") do
            if s ~= "" then
                local f = {}
                for v in (s .. "`"):gmatch("(.-)`") do f[#f + 1] = v end
                local st = { map = tonumber(f[1]) or prevMap, x = (tonumber(f[2]) or 0) / 1000, y = (tonumber(f[3]) or 0) / 1000 }
                prevMap = st.map
                local stage = tonumber(f[4]) or 0
                if stage > 0 then st.stage = stage end
                if (f[5] or ""):find("E") then st.entrance = true end
                if (f[5] or ""):find("G") then st.guess = true end
                if f[6] and f[6] ~= "" then st.key = f[6] end
                if f[7] and f[7] ~= "" then st.title = f[7] end
                if f[8] and f[8] ~= "" then st.npc = f[8] end
                local q = tonumber(f[9])
                if q and st.key and FQ_KnownQuest(q) then st.qid = q end
                st.title = FQ_StopTitle(st)
                if st.map then route[#route + 1] = st end
            end
        end
    end
    return route
end

local function hello()
    if not inGroup() then return end
    local area, gname, lv = myState()
    bcast(table.concat({ "HI", area, gname, lv, (paused or (db and db.teamFollow == false)) and "1" or "0", MYVER }, SEP))
end

---------------------------------------------------------------------------
-- Team window: who in your party uses QUESTright, and whether you follow the leader
---------------------------------------------------------------------------
local tp = makePanel("ForeverQuestingTeam", 340, 396)
tp:SetPoint("CENTER", 40, 0)
tp:SetFrameStrata("DIALOG")
local tTitle = mkText(tp, "GameFontNormalLarge", 290)
tTitle:SetPoint("TOPLEFT", 14, -14)
tTitle:SetText("Co-op questing")
local tNote = mkText(tp, "GameFontDisableSmall", 312)
tNote:SetPoint("TOPLEFT", 14, -40)
tNote:SetText("Invite friends to your party the normal way. Everyone in the party with QUESTright and Co-op on follows the team leader's area and guide.")
local tStatus = mkText(tp, "GameFontHighlight", 312)
tStatus:SetPoint("TOPLEFT", 14, -78)
local followBtn = mkButton(tp, "Follow leader", 150, 24)
followBtn:SetPoint("TOPLEFT", 14, -124)
local followChk = CreateFrame("CheckButton", nil, tp, "UICheckButtonTemplate")
followChk:SetSize(24, 24)
followChk:SetPoint("TOPLEFT", 170, -124)
local followLbl = mkText(tp, "GameFontHighlightSmall", 140)
followLbl:SetPoint("LEFT", followChk, "RIGHT", 2, 0)
followLbl:SetText("Co-op on")
local shareBtn = mkButton(tp, "Share my guide", 150, 24)
shareBtn:SetPoint("TOPLEFT", 14, -156)
local testBtn = mkButton(tp, "Test connection", 150, 24)
testBtn:SetPoint("TOPLEFT", 176, -156)
local listLabel = mkText(tp, "GameFontNormalSmall", 312)
listLabel:SetPoint("TOPLEFT", 14, -192)
local T_ROWS = 5
local tRows = {}
for i = 1, T_ROWS do
    local r = CreateFrame("Frame", nil, tp)
    r:SetSize(312, 22)
    r:SetPoint("TOPLEFT", 14, -208 - (i - 1) * 24)
    r.text = mkText(r, "GameFontHighlightSmall", 216)
    r.text:SetPoint("LEFT", 0, 0)
    r.text:SetMaxLines(1)
    r.btn = mkButton(r, "Make leader", 92, 20)
    r.btn:SetPoint("RIGHT", 0, 0)
    r.btn:SetScript("OnClick", function(self) if FQ_TeamPromote then FQ_TeamPromote(self.who) end end)
    tRows[i] = r
end

-- Everyone in the party (or raid), the leader first: { name, unit, leader, me, addon (member info or nil) }
local function roster()
    local out, raid = {}, IsInRaid and IsInRaid()
    local function add(unit)
        if UnitExists and not UnitExists(unit) then return end
        local n = UnitName(unit)
        if not n or n == "" or n == UNKNOWNOBJECT then return end
        n = short(n)
        local me = unit == "player" or n == myName
        for _, e in ipairs(out) do if e.name == n then return end end
        out[#out + 1] = { name = n, unit = unit, leader = isLeaderUnit(unit), me = me, addon = (not me) and members[n:lower()] or nil }
    end
    add("player")
    for i = 1, raid and 40 or 4 do add((raid and "raid" or "party") .. i) end
    table.sort(out, function(a, b)
        if a.leader ~= b.leader then return a.leader end
        if a.me ~= b.me then return a.me end
        if (a.addon ~= nil) ~= (b.addon ~= nil) then return a.addon ~= nil end
        return a.name < b.name
    end)
    return out
end

-- Party leader only: hand the lead to someone in the party who uses QUESTright.
function FQ_TeamPromote(name)
    if not inGroup() then say("You're not in a party.") return end
    if not iAmLeader() then say("Only the party leader can give the lead to someone else.") return end
    local target
    for _, e in ipairs(roster()) do
        if name and e.name:lower() == tostring(name):lower() then target = e end
    end
    if not target or target.me then say("'" .. tostring(name) .. "' isn't someone else in your party.") return end
    if not target.addon then say(target.name .. " doesn't seem to use QUESTright, so they can't lead the team.") return end
    local f = PromoteToLeader or (C_PartyInfo and C_PartyInfo.PromoteToLeader) or PromoteToPartyLeader
    if not f then say("This game version can't change the party leader from an addon; right-click their portrait > Promote to Party Leader.") return end
    local ok = pcall(f, target.unit)
    if not ok then ok = pcall(f, target.name) end
    if ok then
        say("Gave the party lead to " .. target.name .. ". Everyone now follows their area and guide.")
    else
        say("Couldn't change the leader; right-click " .. target.name .. "'s portrait > Promote to Party Leader.")
    end
end

function FQ_RefreshTeam()
    if not (db and tp:IsShown()) then return end
    local leader = followLeader()
    local area, gname = myState()
    local what = (area ~= "" and ("area |cff66ccff" .. area .. "|r" .. rangeText(area)) or "no area") .. (gname ~= "" and (", guide '" .. gname .. "'") or "")
    if not inGroup() then
        tStatus:SetText("You're not in a party. Invite someone (right-click their name > Invite); if they use QUESTright they'll follow your " .. what .. ".")
    elseif leader == myName then
        tStatus:SetText((iAmLeader() and "|cff55ff55You're the party leader.|r" or "|cff55ff55You're leading the team|r (you shared your guide).")
            .. " Party members with QUESTright who follow you get your " .. what .. ".")
    elseif db.teamFollow == false then
        tStatus:SetText("|cffff9933You're questing solo.|r Tick 'Co-op on' to follow " .. (leader or "the leader") .. "'s guide.")
    elseif paused then
        tStatus:SetText("|cffff9933Not following " .. (leader or "the leader") .. "|r (you picked your own area or guide). Press Follow leader to follow again.")
    else
        local w = levelWarn(area)
        tStatus:SetText("|cff55ff55Following " .. (leader or "the party leader") .. ".|r You're on: " .. what .. "." .. (w and ("\n|cffff9933" .. w .. "|r") or ""))
    end
    followBtn:SetShown(inGroup() and (leader ~= myName or (guideLeader == myName and not iAmLeader())))
    followChk:SetChecked(db.teamFollow ~= false)
    local list = inGroup() and roster() or {}
    local amLeader = leader == myName
    local label = ""
    if #list > 0 then
        label = amLeader and "Your party (give the lead to anyone with QUESTright):" or "Your party:"
        if #list > T_ROWS then label = label .. string.format("  (+%d more)", #list - T_ROWS) end
    end
    listLabel:SetText(label)
    for i = 1, T_ROWS do
        local e, r = list[i], tRows[i]
        if e then
            local tag = (e.leader and "  |cffffd100[Leader]|r" or "")
                .. ((e.name == leader and not e.leader) and "  |cff55ff55[Team lead]|r" or "")
            local info
            if e.me then
                info = "  (you)  " .. (area ~= "" and ("|cff66ccff" .. area .. "|r") or "no area")
            elseif e.addon then
                local m = e.addon
                local v = m.ver and (m.ver == MYVER and ("  |cff999999v" .. m.ver .. "|r") or ("  |cffff9933v" .. m.ver .. "|r"))
                    or "  |cffff9933(older version)|r"
                local lvTxt = levelWarn(m.area, m.level) and ("|cffff9933lv " .. m.level .. "|r") or ("lv " .. m.level)
                info = string.format("  %s  %s%s%s%s", lvTxt, m.area ~= "" and ("|cff66ccff" .. m.area .. "|r") or "no area",
                    m.paused and "  |cffff9933(own route)|r" or "", v,
                    m.via == "chat" and "  |cff999999(chat)|r" or (m.via == "WHISPER" and "  |cff999999(whisper)|r" or ""))
            elseif UnitIsConnected and not UnitIsConnected(e.unit) then
                info = "  |cff999999offline|r"
            elseif GetTime() - askedAt < 8 then
                info = "  |cff999999checking...|r"
            else
                info = "  |cff999999no QUESTright found|r"
            end
            r.text:SetText("|cffffffff" .. e.name .. "|r" .. tag .. info)
            r.btn.who = e.name
            r.btn:SetShown(amLeader and not e.me and e.addon ~= nil)
            r:Show()
        else
            r:Hide()
        end
    end
end
tp:SetScript("OnShow", function()
    if inGroup() then
        askedAt = GetTime()
        bcast("REQ")                  -- everyone with QUESTright answers with a hello
        hello()
        if C_Timer then C_Timer.After(3, FQ_RefreshTeam); C_Timer.After(8, FQ_RefreshTeam) end
    end
    FQ_RefreshTeam()
end)

function FQ_TeamFollow()
    paused = false
    db.teamFollow = true
    guideLeader = nil                       -- back to the party leader
    lastApplied, syncedWith, reqTries, mirror = nil, nil, 0, nil
    if not inGroup() then say("You're not in a party.") return end
    if iAmLeader() then say("You're the party leader; the others follow you.") return end
    bcast("REQ")
    say("Following the party leader again.")
    FQ_RefreshTeam()
end
followBtn:SetScript("OnClick", FQ_TeamFollow)
followChk:SetScript("OnClick", function(self)
    if FQ_SetQuestMode then FQ_SetQuestMode(self:GetChecked() and "coop" or "solo", true)
    else
        db.teamFollow = self:GetChecked() and true or false
        if db.teamFollow then FQ_TeamFollow() else FQ_RefreshTeam() end
    end
end)

function FQ_ToggleTeam() if tp:IsShown() then tp:Hide() else tp:Show() end end

-- Team log window: copyable
local lp = makePanel("ForeverQuestingTeamLog", 560, 380)
lp:SetPoint("CENTER", 0, 20)
lp:SetFrameStrata("DIALOG")
local lTitle = mkText(lp, "GameFontNormalLarge", 400)
lTitle:SetPoint("TOPLEFT", 14, -14)
lTitle:SetText("Team log")
local lNote = mkText(lp, "GameFontDisableSmall", 530)
lNote:SetPoint("TOPLEFT", 14, -36)
lNote:SetText("Every Team up message QUESTright sent and received (newest at the bottom). Select all, then Ctrl+C to copy it.")
local lScroll = CreateFrame("ScrollFrame", "ForeverQuestingTeamLogScroll", lp, "UIPanelScrollFrameTemplate")
lScroll:SetPoint("TOPLEFT", 14, -58)
lScroll:SetSize(506, 270)
local lBox = CreateFrame("EditBox", nil, lScroll)
lBox:SetMultiLine(true)
lBox:SetFontObject("ChatFontSmall")
lBox:SetWidth(500)
lBox:SetAutoFocus(false)
lBox:SetScript("OnEscapePressed", lBox.ClearFocus)
lScroll:SetScrollChild(lBox)
function FQ_TeamLogRefresh()
    if not (db and lp:IsShown()) then return end
    local lines = {}
    for i, l in ipairs(db.teamLog or {}) do lines[i] = l:gsub("|", "||") end
    lBox:SetText(#lines > 0 and table.concat(lines, "\n") or "(nothing yet: join a party, or press Test connection)")
    if lScroll.SetVerticalScroll and lScroll.GetVerticalScrollRange then
        lScroll:SetVerticalScroll(lScroll:GetVerticalScrollRange() or 0)
    end
end
lp:SetScript("OnShow", FQ_TeamLogRefresh)
local lSel = mkButton(lp, "Select all", 100)
lSel:SetPoint("BOTTOMLEFT", 14, 14)
lSel:SetScript("OnClick", function() lBox:SetFocus(); lBox:HighlightText() end)
local lRef = mkButton(lp, "Refresh", 100)
lRef:SetPoint("LEFT", lSel, "RIGHT", 6, 0)
lRef:SetScript("OnClick", FQ_TeamLogRefresh)
local lClr = mkButton(lp, "Clear", 100)
lClr:SetPoint("LEFT", lRef, "RIGHT", 6, 0)
lClr:SetScript("OnClick", function() db.teamLog = {}; FQ_TeamLogRefresh() end)
function FQ_ToggleTeamLog() if lp:IsShown() then lp:Hide() else lp:Show() end end
local logBtn = mkButton(tp, "Log", 54, 20)
logBtn:SetPoint("TOPRIGHT", -32, -12)
logBtn:SetScript("OnClick", FQ_ToggleTeamLog)

---------------------------------------------------------------------------
-- Share my guide: a normal party-chat line, which every server passes on. QUESTright on the
-- other side reads it and offers Join (or just follows, if it came from the leader).
---------------------------------------------------------------------------
local function chatSend(line)
    local ok, err = false, "no SendChatMessage"
    if SendChatMessage then ok, err = pcall(SendChatMessage, line, groupChannel()) end
    tlog(string.format("chat to %s: %s%s", groupChannel(), line, ok and "" or ("  -> error: " .. tostring(err))))
end
local function markMember(from, ver, area, gname, via)
    local k = from:lower()
    local m = members[k]
    if not m then
        m = { name = from, area = "", guide = "", level = "?", t = GetTime() }
        members[k] = m
    end
    if ver and ver ~= "" then m.ver = ver end
    if area then m.area = area end
    if gname then m.guide = gname end
    if via and (not m.via or m.via == "chat") then m.via = via end
    m.t = GetTime()
end

function FQ_TeamShareChat()
    if not inGroup() then say("Join a party first (invite your friend the normal way), then share your guide.") return end
    local area, gname = myState()
    if area == "" and gname == "" then say("Choose an area or start a guide first, then share it.") return end
    guideLeader, paused, mirror = myName, false, nil   -- sharing makes you the team leader
    lastSent, rtSentId = nil, nil
    tlog("shared my guide: I'm leading the team now")
    chatSend(string.format("[QUESTright] Join my guide: <%s> area: <%s>%s (v%s)",
        gname ~= "" and gname or "none", area ~= "" and area or "none", rangeText(area), MYVER))
    -- party members whose level doesn't fit
    for _, e in ipairs(roster()) do
        if not e.me and e.addon and e.addon.level and levelWarn(area, e.addon.level) then
            say(string.format("|cffff9933Note: %s is level %s; %s is for levels %s.|r", e.name, e.addon.level, area,
                rangeText(area):match("(%d+%-%d+)") or "?"))
        end
    end
    bcast(table.concat({ "SHARE", area, gname }, SEP))
    say("Shared your guide: you're leading the team. Party members who follow get your guide and route; the others get a Join button.")
end

local jp = makePanel("ForeverQuestingTeamJoin", 320, 170)
jp:SetPoint("TOP", 0, -140)
jp:SetFrameStrata("DIALOG")
local jText = mkText(jp, "GameFontHighlight", 290)
jText:SetPoint("TOPLEFT", 14, -16)
local jJoin = mkButton(jp, "Join", 130, 24)
jJoin:SetPoint("BOTTOMLEFT", 16, 14)
local jNo = mkButton(jp, "Not now", 130, 24)
jNo:SetPoint("BOTTOMRIGHT", -16, 14)
jNo:SetScript("OnClick", function() jp:Hide() end)

local function joinShare(from, area, gname)
    jp:Hide()
    tlog(string.format("joined %s's shared guide", from))
    guideLeader = (from ~= leaderName()) and from or nil   -- follow whoever shared
    paused, mirror, reqTries = false, nil, 0
    apply(area, gname, from)
    syncedWith = nil                                        -- ask them for their route
    chatSend(string.format("[QUESTright] Joined %s's guide (v%s, level %s)", from, MYVER, tostring(UnitLevel and UnitLevel("player") or "?")))
    FQ_RefreshTeam()
end
jJoin:SetScript("OnClick", function() if jp.share then joinShare(unpack(jp.share)) end end)

local lastShare = {}
local function onShare(from, area, gname, ver, via)
    if area == "none" then area = "" end
    if gname == "none" then gname = "" end
    markMember(from, ver, area, gname, via)
    local key = from .. SEP .. area .. SEP .. gname
    if lastShare[key] and GetTime() - lastShare[key] < 5 then return end   -- chat + hidden copy
    lastShare[key] = GetTime()
    -- if you're following (not leading, not on your own route), just follow whoever shared
    if inParty(from) and db.teamFollow ~= false and not paused and (from == followLeader() or not iLead()) then
        joinShare(from, area, gname)
        return
    end
    jp.share = { from, area, gname }
    local w = levelWarn(area)
    jText:SetText(string.format("|cffffd100%s|r wants you on their guide:\n%s%s%s",
        from, gname ~= "" and ("'" .. gname .. "'") or "no guide", area ~= "" and ("\narea |cff66ccff" .. area .. "|r" .. rangeText(area)) or "",
        w and ("\n|cffff9933" .. w .. "|r") or ""))
    jp:Show()
    FQ_RefreshTeam()
end
FQ_TeamOnShare = onShare

-- Lines in party/raid chat
function FQ_TeamChatLine(text, sender)
    if type(text) ~= "string" or not sender or text:sub(1, 12) ~= "[QUESTright]" then return end
    local from = short(sender)
    tlog(string.format("chat from %s: %s", tostring(sender), text))
    if from == myName then return end
    local g, a, v = text:match("^%[QUESTright%] Join my guide: <(.-)> area: <(.-)>.-%(v([^%)]*)%)$")
    if g then onShare(from, clean(a), clean(g), clean(v), "chat") return end
    local whose
    whose, v = text:match("^%[QUESTright%] Joined (.-)'s guide %(v([^,%)]*)")
    if v then
        local area, gname
        if whose == myName then area, gname = myState() end     -- they're now on my guide
        markMember(from, clean(v), area, gname, "chat")
        local lv = text:match("level (%d+)")
        if lv then members[from:lower()].level = lv end
        if whose == myName then say(from .. " joined your guide.") end
        FQ_RefreshTeam()
    end
end

---------------------------------------------------------------------------
-- Test connection: do hidden messages reach each party member, and by which route?
---------------------------------------------------------------------------
local pong, testing = {}, false
function FQ_TeamPong(from, channel, ver)
    local k = from:lower()
    local p = pong[k] or { name = from }
    pong[k] = p
    if channel == "WHISPER" then p.whisper = true else p.party = true end
    p.ver = ver
    markMember(from, ver, nil, nil, channel)
    FQ_RefreshTeam()
end
local function testReport()
    testing = false
    tlog("connection test results:")
    local names = others()
    if #names == 0 then say("No one else is in your party.") return end
    say("Connection test:")
    local anyBad = false
    for _, n in ipairs(names) do
        local p = pong[short(n):lower()]
        tlog(string.format("  %s: party %s, whisper %s", short(n), p and p.party and "yes" or "no", p and p.whisper and "yes" or "no"))
        if p and p.party then
            say(string.format("  |cff55ff55%s: OK|r (QUESTright v%s)", short(n), p.ver ~= "" and p.ver or "?"))
        elseif p and p.whisper then
            say(string.format("  |cff55ff55%s: OK through whispers|r (v%s). Party messages don't get through on this server; QUESTright uses whispers instead.", short(n), p.ver ~= "" and p.ver or "?"))
        else
            anyBad = true
            say(string.format("  |cffff9933%s: no answer|r: no QUESTright (0.9.56 or later), not loaded, offline, or hidden messages are blocked.", short(n)))
        end
    end
    if anyBad then say("Use |cffffd100Share my guide|r: it goes through normal party chat, which always works.") end
end
function FQ_TeamTest()
    if not inGroup() then say("You're not in a party.") return end
    if testing then return end
    testing, pong = true, {}
    local token = tostring(math.floor(GetTime()))
    send("PING~" .. token .. "~" .. MYVER, groupChannel())
    for _, n in ipairs(others()) do send("PING~" .. token .. "~" .. MYVER, "WHISPER", n) end
    say("Testing the connection with your party (6 seconds)...")
    if C_Timer then C_Timer.After(6, testReport) else testReport() end
end
shareBtn:SetScript("OnClick", function(...)
    if FQ_QuestMode and FQ_QuestMode() == "solo" then FQ_SetQuestMode("coop", true) end   -- sharing your guide is co-op
    FQ_TeamShareChat(...)
end)

-- Tell party members who don't have QUESTright where to get it (a whisper, once per session each)
local DEFAULT_LINK = "https://www.curseforge.com/wow/addons/questright"
local told = {}
function FQ_TeamTellOthers()
    if not inGroup() then say("You're not in a party.") return end
    local link = (db.addonLink and db.addonLink ~= "") and db.addonLink or DEFAULT_LINK
    local n = 0
    for _, e in ipairs(roster()) do
        local connected = not UnitIsConnected or UnitIsConnected(e.unit)
        if not e.me and not e.addon and connected and not told[e.name:lower()] then
            told[e.name:lower()] = true
            local target = e.name
            local line = "I'm using the QUESTright addon so we can quest on the same guide together. Get it on CurseForge: " .. link
            whisperedAt[short(target):lower()] = GetTime()
            local ok = SendChatMessage and pcall(SendChatMessage, line, "WHISPER", nil, target)
            tlog(string.format("told %s about QUESTright%s", target, ok and "" or " (failed)"))
            n = n + 1
        end
    end
    if n == 0 then
        say("Everyone in your party who is online already has QUESTright (or has been told this session).")
    else
        say(string.format("Whispered %d party member%s where to get QUESTright (%s).", n, n == 1 and "" or "s", link))
    end
end
local tellBtn = mkButton(tp, "Tell others about QUESTright", 220, 22)
tellBtn:SetPoint("BOTTOMLEFT", 14, 12)
tellBtn:SetScript("OnClick", FQ_TeamTellOthers)
testBtn:SetScript("OnClick", FQ_TeamTest)

---------------------------------------------------------------------------
-- Messages and watching for changes
---------------------------------------------------------------------------
local ev = CreateFrame("Frame")
do
    local reg = (C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix) or RegisterAddonMessagePrefix
    if reg then pcall(reg, TPFX) end
end
for _, e in ipairs({ "CHAT_MSG_ADDON", "GROUP_ROSTER_UPDATE", "PARTY_MEMBERS_CHANGED", "PARTY_LEADER_CHANGED",
                    "PLAYER_ENTERING_WORLD", "PARTY_MEMBER_ENABLE", "UNIT_CONNECTION",
                    "CHAT_MSG_PARTY", "CHAT_MSG_PARTY_LEADER", "CHAT_MSG_RAID", "CHAT_MSG_RAID_LEADER" }) do
    pcall(ev.RegisterEvent, ev, e)
end
ev:SetScript("OnEvent", function(_, event, prefix, msg, channel, sender)
    if not db then return end
    if event:sub(1, 13) == "CHAT_MSG_PART" or event:sub(1, 12) == "CHAT_MSG_RAI" then
        FQ_TeamChatLine(prefix, msg)                 -- (text, sender)
        return
    end
    if event ~= "CHAT_MSG_ADDON" then
        if event ~= "UNIT_CONNECTION" or inGroup() then
            local names = {}
            for _, n in ipairs(others()) do names[#names + 1] = n end
            tlog(string.format("event %s: %s, leader %s, others: %s", event, inGroup() and "in a group" or "not in a group",
                tostring(leaderName() or "-"), #names > 0 and table.concat(names, ", ") or "none"))
        end
        if not inGroup() then prog = {} end
        if not inGroup() then members, paused, lastLeader, syncedWith, heardParty, heardWhisper, mirror, guideLeader = {}, false, nil, nil, {}, {}, nil, nil end
        if event == "UNIT_CONNECTION" or event == "PARTY_MEMBER_ENABLE" then badWhisper = {} end
        lastSent = nil                               -- the leader re-sends to newcomers
        reqTries = 0                                 -- followers ask again (see the watcher)
        if C_Timer then C_Timer.After(1, hello) end
        FQ_RefreshTeam()
        return
    end
    if prefix ~= TPFX or type(msg) ~= "string" or not sender then return end
    local from = short(sender)
    if from == myName then return end              -- (my own party messages come back to me)
    if debugMsgs then say(string.format("|cff999999got %s from %s: %s|r", tostring(channel), sender, msg)) end
    if channel == "PARTY" or channel == "RAID" then
        heardParty[from:lower()] = true
    elseif channel == "WHISPER" and inMyGroup(from) then
        heardWhisper[from:lower()] = true
    else
        tlog(string.format("got %s from %s  %s  (ignored: not from my party)", tostring(channel), sender, msg))
        return                                       -- only from people in my party
    end
    tlog(string.format("got %s from %s  %s", tostring(channel), sender, msg))
    markMember(from, nil, nil, nil, channel)        -- any message from them means they have QUESTright
    -- the same message can arrive twice (party + whisper): use it once
    local dk = from .. "\1" .. msg .. ((msg:sub(1, 2) == "PI" or msg:sub(1, 2) == "PO") and channel or "")
    if seen[dk] and GetTime() - seen[dk] < 3 then return end
    seen[dk] = GetTime()
    local f = {}
    for part in (msg .. SEP):gmatch("(.-)" .. SEP) do f[#f + 1] = part end
    local kind = f[1]
    if kind == "HI" then
        members[from:lower()] = { name = from, area = clean(f[2]), guide = clean(f[3]), level = clean(f[4]), paused = f[5] == "1",
                                  ver = f[6] and clean(f[6]) or nil, via = channel, t = GetTime() }
        -- a member who isn't on my area/guide (just logged in, say): send it again
        if iLead() and f[5] ~= "1" then
            local area, gname = myState()
            -- (at most every 10 seconds, so a member who can't load my guide doesn't cause a flood)
            if (clean(f[2]) ~= area or not FQ_SameGuide(clean(f[3]), gname)) and GetTime() - sentAt > 10 then lastSent = nil end
        end
        FQ_RefreshTeam()
    elseif kind == "RG" then                          -- 0.9.79's short form: ask for the stops instead
        if from == followLeader() and not (db.teamFollow == false or paused) and GetTime() - rqrAt > 8 then
            rqrAt = GetTime()
            send("RQF", "WHISPER", sender)
        end
    elseif kind == "RT" or kind == "RH" then
        if from ~= followLeader() then return end
        local id, p, n, idx = f[2], tonumber(f[3]), tonumber(f[4]), tonumber(f[5]) or 0
        if not (id and p and n) or n > 120 or n < 1 or p < 1 or p > n or p % 1 ~= 0 or n % 1 ~= 0 or #f < 6 then return end
        if not (idx >= 0 and idx < 1e5) then idx = 0 end
        idx = math.floor(idx)
        local payload = table.concat(f, SEP, 6):gsub("|", "")       -- (never colour codes or links from outside)
        local rp = rtParts[from]
        if not rp or rp.id ~= id or rp.kind ~= kind or rp.n ~= n then rp = { id = id, n = n, got = 0, parts = {}, kind = kind }; rtParts[from] = rp end
        if not rp.parts[p] then rp.parts[p] = payload; rp.got = rp.got + 1 end
        rp.idx, rp.t = idx, GetTime()
        if rp.got >= rp.n then
            rtParts[from] = nil
            if db.teamFollow == false or paused then return end
            -- the pieces carry the step from when they were queued; a step update (IX) heard
            -- since then is newer
            local idx = (ixSeen and ixSeen.id == id and ixSeen.from == from) and ixSeen.idx or rp.idx
            if mirror and mirror.id == id and mirror.from == from and mirror.route and mirror.route == db.route then
                FQ_SetRouteIndex(idx)                -- same route sent again: only the step can change
                return
            end
            local route
            if kind == "RH" then
                local all = table.concat(rp.parts, "", 1, rp.n)
                local gname, gprint, glist = all:match("^(.-)`(%d+)`(.*)$")
                local list = {}
                for part in (glist or ""):gmatch("[^,]+") do
                    local a, b = part:match("^(%d+)%-(%d+)$")
                    a, b = tonumber(a or part), tonumber(b or part)
                    -- (a guide has a few hundred steps: anything more is a broken message)
                    if not (a and b) or b - a > 2000 or #list > 2000 then list = {} break end
                    for k = a, b do list[#list + 1] = k end
                end
                route = gname and #list > 0 and FQ_BuiltinStops(gname, list, gprint)
                if not route then
                    -- I don't have that guide (another version): ask for the stops themselves
                    tlog("couldn't rebuild " .. from .. "'s guide '" .. tostring(gname) .. "' here: asking for the full route")
                    send("RQF", "WHISPER", sender)
                    return
                end
            else
                route = decodeRoute(rp.parts, rp.n)
            end
            mirror = { id = id, from = from, route = route }
            syncedWith = from
            rp.idx = idx
            FQ_SetMirroredRoute(route, rp.idx)
            tlog(string.format("showing %s's route: %d stops, step %d", from, #route, rp.idx))
            if guideUpdate then guideUpdate() end
        end
    elseif kind == "IX" then
        if from ~= followLeader() then return end
        local id, idx = f[2], tonumber(f[3]) or 0
        if not id or not (idx >= 0 and idx < 1e5) then return end
        idx = math.floor(idx)
        ixSeen = { id = id, idx = idx, from = from }   -- (kept even while not following)
        local sm, sx, sy = tonumber(f[4]), tonumber(f[5]), tonumber(f[6])
        if sm and sx and sy and sm > 0 and sm < 1e6 and sm % 1 == 0 and sx >= 0 and sx <= 10000 and sy >= 0 and sy <= 10000 then
            local what = clean(f[7])
            ixSeen.spot = { map = sm, x = sx / 10000, y = sy / 10000, title = what ~= "" and what or nil, spots = 1, leader = from }
        end
        if db.teamFollow == false or paused then return end
        if mirror and mirror.id == id and mirror.from == from then
            FQ_SetRouteIndex(idx)
        elseif rtParts[from] and rtParts[from].id == id and GetTime() - (rtParts[from].t or 0) < 15 then
            return                                  -- it's on its way
        elseif GetTime() - rqrAt > 8 then
            rqrAt = GetTime()
            bcast("RQR")                            -- I don't have this route yet: please send it
        end
    elseif kind == "SHARE" then
        if FQ_TeamOnShare then FQ_TeamOnShare(from, clean(f[2]), clean(f[3]), nil, channel) end
    elseif kind == "PING" then
        if f[3] and f[3] ~= "" then markMember(from, clean(f[3]), nil, nil, channel) end
        send("PONG~" .. MYVER .. "~" .. (f[2] or ""), channel == "WHISPER" and "WHISPER" or groupChannel(), channel == "WHISPER" and sender or nil)
        hello()
    elseif kind == "PG" then
        prog[from:lower()] = { q = clean(f[2]), st = f[3] or "n", obj = clean(f[4]), qid = tonumber(f[5]), t = GetTime() }
        if guideUpdate then guideUpdate() end
    elseif kind == "PS" then
        FQ_TeamGotSteps(from, f[2], f[3], f[4])
    elseif kind == "PONG" then
        if FQ_TeamPong then FQ_TeamPong(from, channel, clean(f[2])) end
    elseif kind == "RQF" then
        if iLead() then sendRoute({ sender }, true) end
    elseif kind == "REQ" or kind == "RQR" then
        if iLead() then
            if kind == "REQ" then lastSent = nil end -- watcher sends the state on its next tick
            rtWant[sender] = true                    -- ... and the route, to them
        end
        if kind == "RQR" then return end
        hello()
    elseif kind == "STATE" then
        if from ~= followLeader() then return end    -- only the team leader decides
        syncedWith = from
        local old = members[from:lower()]
        members[from:lower()] = { name = from, area = clean(f[2]), guide = clean(f[3]), level = clean(f[4]),
                                  ver = f[5] and clean(f[5]) or (old and old.ver), via = channel, t = GetTime() }
        if not (db.teamFollow == false or paused) then apply(clean(f[2]), clean(f[3]), from) end
        hello()                                      -- so the leader always knows who's here (and where)
        FQ_RefreshTeam()
    end
end)

---------------------------------------------------------------------------
-- Party quest progress: everyone tells the others how far they are with the quest of the
-- current step, so the guide shows "Team: Circe 3/8, Bob ready" and the team leader sees
-- who they are waiting for before moving on.
---------------------------------------------------------------------------
local function objSummary(title, qid)
    local out = {}
    for _, o in ipairs((FQ_LogObjectives(title, qid))) do
        local a, b = tostring(o.text or ""):match("(%d+)%s*/%s*(%d+)")
        if a then out[#out + 1] = a .. "/" .. b end
        if #out >= 4 then break end
    end
    return table.concat(out, " ")
end
-- n = not in the log, l = in the log (working on it), c = complete, ready to turn in, d = turned in
-- (n with "earlier part" / "later part": they're on another quest of the same name)
local function myProgress(title, qid)
    local inLog, complete = FQ_StepState({ key = title, qid = qid })
    if inLog then
        if complete then return "c", "" end
        return "l", objSummary(title, qid)
    end
    if qid then
        if (db.doneIds and db.doneIds[qid]) or FQ_QuestGone(qid) then return "d", "" end
        local other = FQ_LogQuestID(title)
        if other then return "n", other < qid and "earlier part" or "later part" end
        return "n", ""
    end
    if db.done[title] then return "d", "" end
    return "n", ""
end
FQ_TeamMyProgress = myProgress
local function stepQuest()
    local st = routeIndex > 0 and db.route and db.route[routeIndex]
    if st and not st.entrance and st.key then return st.key, st.qid end
end
local pgLast, pgAt = nil, 0
local function sendProgress(now)
    if not next(members) then return end          -- nobody else has QUESTright
    local q, qid = stepQuest()
    if not q then return end
    local st, obj = myProgress(q, qid)
    local msg = table.concat({ "PG", clean(q), st, clean(obj), qid or "" }, SEP)
    if msg == pgLast and now - pgAt < 30 then return end
    pgLast, pgAt = msg, now
    send(msg, groupChannel())
    for _, m in pairs(members) do
        if not heardParty[m.name:lower()] and inMyGroup(m.name) then send(msg, "WHISPER", m.name) end
    end
end
---------------------------------------------------------------------------
-- The party keeps together: the leader's step moves on once everyone who can do it, and is
-- with them, has done it. Followers tell the leader how they stand with the next steps (PS);
-- nobody is waited for when they're offline, far away, can't do the step, or nothing has come
-- from them for a while. Everyone's arrow and text say what's useful for them meanwhile.
---------------------------------------------------------------------------
do
    local WINDOW, NEAR, PICKUP = 12, 1000, 600     -- steps told ahead; yards: still with us; ... worth going back for a quest
    local PATIENCE = { 60, 240, 60 }               -- seconds without any progress: pick up, do, hand in
    local sent, order, newest, sentRouteAt = {}, {}, nil, -100     -- the last routes I sent: id -> step keys
    local reports, waits = {}, {}
    local hold                                     -- { step, names = { { name, unit, obj } } }
    local function stepKey(st) return (st.key or "") .. SEP .. (st.qid or "") .. SEP .. (st.stage or 0) end
    local lastNear, BEHIND = {}, 60                -- seconds: someone who was with us a moment ago is on their way
    function FQ_TeamForget() reports, waits, hold, lastNear = {}, {}, nil, {} end

    -- how I stand with a step: 1 = done, 0 = still to do, x = nothing I can do about it
    local function codeFor(st)
        if not st.key or st.entrance then return "-" end
        local s = myProgress(st.key, st.qid)
        if st.stage == 1 then
            if s ~= "n" then return "1" end
            if FQ_PickupBlocked(st.key, st.npc, st.qid) then return "x" end
            local n, max = FQ_LogRoom()
            return n >= max and "x" or "0"
        elseif st.stage == 2 then return s == "l" and "0" or (s == "n" and "x" or "1") end
        return s == "c" and "0" or (s == "d" and "1" or "x")
    end
    local lastMsg, lastAt, count = nil, 0, 0
    function FQ_TeamSendSteps(now)
        if not FQ_TeamMirroring() or routeIndex < 1 or not FQ_LogTrusted() or before(mirror.from, 82) then return end
        local codes = {}
        FQ_HoldLog(true)
        for i = routeIndex, math.min(#db.route, routeIndex + WINDOW - 1) do codes[#codes + 1] = codeFor(db.route[i]) end
        FQ_HoldLog(false)
        local msg = table.concat({ "PS", mirror.id, routeIndex, table.concat(codes) }, SEP)
        if msg == lastMsg and now - lastAt < 30 then return end
        lastMsg, lastAt, count = msg, now, (count + 1) % 100
        msg = msg .. SEP .. count                  -- (numbered, or going back to an earlier state looks like a repeat)
        if heardParty[mirror.from:lower()] then send(msg, groupChannel()) else send(msg, "WHISPER", mirror.from) end
    end
    function FQ_TeamNoteRoute(id, route)
        if #bulkq > 0 then sentRouteAt = GetTime() end                 -- (still on its way: about a message a second)
        newest = id
        if sent[id] then return end
        local list = {}
        for i, st in ipairs(route) do list[i] = stepKey(st) end
        sent[id], sentRouteAt = list, GetTime()
        order[#order + 1] = id
        if #order > 4 then sent[table.remove(order, 1)] = nil end
    end
    function FQ_TeamGotSteps(from, id, at, codes)
        local list = id and sent[id]
        at = tonumber(at)
        if not (list and at and at >= 1 and at <= #list and at % 1 == 0 and codes) then return end
        local r = { t = GetTime(), id = id, codes = {} }
        for i = 1, math.min(#codes, 40) do
            local k = list[at + i - 1]
            if k then r.codes[k] = codes:sub(i, i) end
        end
        reports[from:lower()] = r
        if hold then FQ_CheckProgress() end
    end
    local function codeOf(name, step)
        local now, k = GetTime(), name:lower()
        local m = members[k]
        if not m or m.paused then return nil end                       -- (on their own route)
        local r = reports[k]
        local c = r and now - r.t < 75 and r.codes[stepKey(step)]
        if c then return c end
        if before(name, 82) then                                       -- (they only tell about the step they're on)
            local p = prog[k]
            if not (p and now - p.t < 75 and p.q == clean(step.key) and p.qid == step.qid) then return nil end
            if step.stage == 1 then return p.st == "n" and "0" or "1"
            elseif step.stage == 2 then return p.st == "l" and "0" or "1" end
            return p.st == "c" and "0" or "1"
        end
        -- the route has only just gone out to them: give them a moment to answer
        if m.ver and now - sentRouteAt < 8 and not (r and r.id == newest) then return "0" end
    end
    -- yards to a party member and where they are; nil: not with us
    local function partner(unit)
        if UnitIsConnected and not UnitIsConnected(unit) then return nil end
        local best = C_Map and C_Map.GetBestMapForUnit
        local map = best and (best(unit) or best("player"))             -- (they may be just across a zone border)
        local pos = map and C_Map.GetPlayerMapPosition and C_Map.GetPlayerMapPosition(map, unit)
        if pos then
            local x, y = pos.x, pos.y
            if pos.GetXY then x, y = pos:GetXY() end
            if x and y and (x > 0 or y > 0) then
                local d = FQ_Yards({ map = map, x = x, y = y })
                if d then return d, map, x, y end
            end
        end
        if UnitIsVisible and UnitIsVisible(unit) then return 0 end      -- (in a dungeon the game gives no positions)
    end
    -- Leader, done with this step: who is it waiting for? nil: move on
    function FQ_TeamHold(step)
        hold = nil
        if not (db and step and step.key and step.stage and not step.entrance) or db.teamWait == false then return nil end
        if not iLead() or FQ_QuestMode() ~= "coop" then return nil end
        local now, key, names = GetTime(), stepKey(step), {}
        for _, e in ipairs(roster()) do
            if not e.me and e.addon and codeOf(e.name, step) == "0" then
                local d, m, x, y = partner(e.unit)
                local p = prog[e.name:lower()]
                local sig = p and p.q == clean(step.key) and p.qid == step.qid and (p.st .. (p.obj or "")) or ""
                local wk = e.name:lower() .. SEP .. key
                local w = waits[wk]
                if not w then w = { since = now, sig = sig, d = d }; waits[wk] = w end
                if w.sig ~= sig or (d and (not w.d or d < w.d - 15)) then w.since, w.sig, w.d = now, sig, d end   -- getting there
                local on = not UnitIsConnected or UnitIsConnected(e.unit)
                if on and not w.over and ((d and d <= NEAR) or now - (lastNear[e.name] or -1e9) < BEHIND) then
                    if now - w.since > PATIENCE[step.stage] then
                        w.over = true
                        say(string.format("Going on without %s (no progress on '%s' for a while).", e.name, step.key))
                    else
                        names[#names + 1] = { name = e.name, d = d or 1e9, map = m, x = x, y = y, obj = p and p.st == "l" and p.obj or "" }
                    end
                end
            end
        end
        if #names == 0 then return nil end
        table.sort(names, function(a, b) return a.d < b.d end)
        hold = { step = step, key = key, names = names }
        return hold
    end
    function FQ_TeamHolding(step) return hold and hold.step == step and iLead() and hold or nil end
    -- Next / Skip while waiting: go on without them
    function FQ_TeamSkipHold()
        if not hold then return end
        for _, n in ipairs(hold.names) do
            local w = waits[n.name:lower() .. SEP .. hold.key]
            if w then w.over = true end
        end
        hold = nil
    end
    function FQ_TeamHoldTick()
        for _, e in ipairs(roster()) do
            if not e.me and e.addon then
                local d = partner(e.unit)
                if d and d <= NEAR then lastNear[e.name] = GetTime() end
            end
        end
        if hold and hold.step ~= db.route[routeIndex] then hold = nil end
        if hold then FQ_CheckProgress() end
    end
    -- "Waiting for" only names people the step waits for
    function FQ_TeamWaitsFor(name, step)
        local w = waits[name:lower() .. SEP .. stepKey(step)]
        return codeOf(name, step) ~= "x" and not (w and w.over)
    end

    -- Where my arrow goes for a "do" step instead of an objective: the partner we're waiting for,
    -- or (following, and I don't have the quest) whoever gives it.
    local aim = {}
    function FQ_TeamAim(step)
        if not (step and db and routeIndex > 0 and step == db.route[routeIndex] and inGroup()) then return nil end
        local now = GetTime()
        if aim.step == step and now - aim.at < 0.5 and now >= aim.at then return aim.v end
        local was = aim.step == step and aim.v
        aim = { step = step, at = now }
        local h = FQ_TeamHolding(step)
        if h then
            for _, n in ipairs(h.names) do
                if n.map then
                    for _, e in ipairs(roster()) do                    -- (where they are now)
                        if e.name == n.name then
                            local d, m, x, y = partner(e.unit)
                            if m then n.d, n.map, n.x, n.y = d, m, x, y end
                        end
                    end
                    aim.v = { map = n.map, x = n.x, y = n.y, title = n.name, help = n.name, need = n.obj, spots = 1 }
                    break
                end
            end
        elseif FQ_TeamMirroring() and codeFor(step) == "x" and FQ_LogTrusted() then
            for i = routeIndex - 1, 1, -1 do
                local st = db.route[i]
                if st.stage == 1 and st.key == step.key and st.qid == step.qid then
                    if codeFor(st) == "0" then
                        local d = FQ_Yards(st)
                        if d and (d <= PICKUP or (was and was.pickup)) then
                            aim.v = { map = st.map, x = st.x, y = st.y, title = step.key, pickup = st.npc or "the quest giver", spots = 1, near = 10 }
                        end
                    end
                    break
                end
            end
        end
        return aim.v
    end
    -- What this step means for me when it isn't simply "do it": { text, only = nothing else to say, here = at the spot, label }
    local note = {}
    function FQ_TeamStepNote(step)
        if not (step and step.key and step.stage and not step.entrance and db and routeIndex > 0 and step == db.route[routeIndex] and inGroup()) then return nil end
        local now = GetTime()
        if note.step == step and now - note.at < 0.5 and now >= note.at then return note.v end
        note = { step = step, at = now }
        local h = FQ_TeamHolding(step)
        if h then
            local names = {}
            for i, n in ipairs(h.names) do names[i] = n.name .. (n.obj ~= "" and (" (" .. n.obj .. ")") or "") end
            local who, one = table.concat(names, ", "), #names == 1
            local what = ({ "to pick it up", "to finish", "to hand it in" })[step.stage]
            note.v = { only = true, here = "Waiting for " .. h.names[1].name .. (one and "" or " +" .. (#names - 1)), label = "Waiting for " .. h.names[1].name,
                text = "You're done here. Waiting for " .. who .. " " .. what .. (step.stage == 2 and ": give them a hand." or ".") .. " (Skip goes on without them.)" }
            return note.v
        end
        if not FQ_TeamMirroring() or not FQ_LogTrusted() then return nil end
        local lead, s, c = mirror.from, myProgress(step.key, step.qid), codeFor(step)
        local q = '"' .. step.key .. '"'
        if step.stage == 1 then
            if c == "1" then note.v = { only = true, here = "You're here: wait for " .. lead, text = (s == "d" and "You've done " or "You have ") .. q .. " already. Go along with " .. lead .. "." }
            elseif c == "x" then note.v = { only = true, here = "You're here: wait for " .. lead, text = lead .. " picks up " .. q .. " here. Nothing for you to do: go along with them." } end
        elseif step.stage == 2 then
            if s == "c" then note.v = { text = "You're done with this one: help the others finish." }
            elseif s == "d" then note.v = { notMine = true, text = "You've done this quest already: help " .. lead .. " with it." }
            elseif s == "n" then
                local a = FQ_TeamAim(step)
                if a and a.pickup then note.v = { only = true, text = "You don't have " .. q .. " yet: get it from " .. a.pickup .. " first." }
                else note.v = { notMine = true, text = "You don't have this quest: help " .. lead .. " with it." } end
            end
        elseif s == "d" then note.v = { only = true, here = "You're here: wait for " .. lead, text = "You've handed in " .. q .. ". Go along with " .. lead .. "." }
        elseif s == "n" then note.v = { only = true, here = "You're here: wait for " .. lead, text = lead .. " hands in " .. q .. " here. Nothing for you to do: go along with them." }
        end
        return note.v
    end
end
-- what each stage needs before the team can move on
local NEED = { { l = true, c = true, d = true }, { c = true, d = true }, { d = true } }
function FQ_TeamProgressText(step)
    if not (db and step and step.key and not step.entrance and inGroup()) then return nil end
    local need = NEED[step.stage or 2] or NEED[2]
    local parts, waiting = {}, {}
    local now = GetTime()
    for _, e in ipairs(roster()) do
        if not e.me then
            local p = prog[e.name:lower()]
            local txt
            if p and p.q == clean(step.key) and p.qid ~= step.qid and now - p.t < 180 then
                -- several quests have this name, and they don't say they mean this one
                txt = p.qid and "|cff888888on another step|r" or "|cff888888(needs the newest QUESTright)|r"
            elseif p and p.q == clean(step.key) and now - p.t < 180 then
                if p.st == "d" then txt = "|cff55ff55turned in|r"
                elseif p.st == "c" then txt = "|cff55ff55ready|r"
                elseif p.st == "l" then txt = p.obj ~= "" and p.obj or "has it"
                elseif p.obj ~= "" then txt = "|cffff9933is on " .. (p.obj:find("^earlier") and "an " or "a ") .. p.obj .. "|r"
                else txt = "|cffff9933doesn't have it|r" end
                if not need[p.st] and FQ_TeamWaitsFor(e.name, step) then
                    waiting[#waiting + 1] = e.name .. ((p.st == "l" and p.obj ~= "") and (" " .. p.obj) or (p.st == "n" and (p.obj ~= "" and (" (" .. p.obj .. ")") or " (no quest)") or ""))
                end
            elseif e.addon then
                txt = "|cff888888on another step|r"
            end
            if txt then parts[#parts + 1] = e.name .. " " .. txt end
        end
    end
    if #parts == 0 then return nil end
    local s = "Team: " .. table.concat(parts, ",  ")
    if iLead() and #waiting > 0 then
        s = s .. "\n|cffff9933Waiting for " .. table.concat(waiting, ", ") .. "|r"
    end
    return s
end
FQ_TeamILead = function() return iLead() end

-- The leader sends its area and guide whenever they change (and to anyone who joins).
local acc = 0
local qacc = 8
local toldOwn
ev:SetScript("OnUpdate", function(_, el)
    -- the game allows about one addon message a second after a short burst: stay inside that
    qacc = math.min(qacc + el, 8)
    while qacc >= 1 and (#outq > 0 or #bulkq > 0) do
        qacc = qacc - 1
        local m = table.remove(#outq > 0 and outq or bulkq, 1)
        rawSend(m[1], m[2], m[3])
    end
    acc = acc + el
    if acc < 1 then return end
    acc = 0
    for k, v in pairs(seen) do if GetTime() - v > 10 then seen[k] = nil end end
    if not db or not inGroup() then return end
    local leader = followLeader()
    if leader ~= lastLeader then
        lastLeader, lastSent, paused, syncedWith, reqTries = leader, nil, false, nil, 0
        mirror, rtSentId, rtParts = nil, nil, {}
        FQ_TeamForget()
    end
    local now = GetTime()
    sendProgress(now)
    FQ_TeamSendSteps(now)
    local own = paused or db.teamFollow == false
    if own ~= toldOwn then                            -- on my own route now, or following again: tell them
        if toldOwn ~= nil then hello() end
        toldOwn = own
    end
    if leader == myName then
        FQ_TeamHoldTick()
        -- send on every change, and every 30 seconds anyway so anyone who missed it catches up
        local area, gname, lv = myState()
        local key = area .. SEP .. gname
        local resend = key ~= lastSent or now - sentAt > 30
        if resend then
            lastSent, sentAt = key, now
            -- (QUESTright before 0.9.82 starts its own copy of the guide again unless the name is the
            -- one it uses: say that one, newer versions know it's the same)
            local wire = gname
            for _, e in ipairs(roster()) do
                if e.addon and before(e.name, 82) and FQ_SameGuide(e.addon.guide, gname) then wire = e.addon.guide end
            end
            bcast(table.concat({ "STATE", area, wire, lv, MYVER }, SEP))
        end
        -- the route itself, so everyone following sees the same steps
        local route, idx = FQ_RouteSnapshot()
        local id = routeId(route or {})
        FQ_TeamNoteRoute(id, route or {})
        if id ~= rtSentId or (resend and key ~= rtKey) then
            rtKey, rtWant = key, {}
            sendRoute()
        elseif next(rtWant) then
            local list = {}
            for n in pairs(rtWant) do list[#list + 1] = n end
            rtWant = {}
            sendRoute(list)
        else
            local spot = mySpot(route, idx)
            -- (the spot changes as you go round: at most every 5 seconds, and after the route is out)
            if idx ~= rtIdxSent or now - rtIdxAt > 30 or (spot ~= rtSpotSent and #bulkq == 0 and now - rtIdxAt >= 5) then
                rtIdxSent, rtIdxAt, rtSpotSent = idx, now, spot
                bcast(table.concat({ "IX", id, idx or 0, spot ~= "" and spot or nil }, SEP))
            end
        end
    elseif leader and syncedWith ~= leader and not paused and db.teamFollow ~= false then
        -- not caught up with this leader yet (logged in, joined, leader changed): ask, every
        -- few seconds, until the leader answers (gives up after a minute if they don't have QUESTright)
        if reqTries < 15 and now - reqAt >= 4 then
            reqTries, reqAt = reqTries + 1, now
            bcast("REQ")
            hello()
        end
    end
end)

function handlers.team(args)
    local orig = args
    args = (args or ""):lower()
    if args == "follow" or args == "follow on" then FQ_TeamFollow()
    elseif args == "follow off" then db.teamFollow = false; say("You won't follow the party leader's guide.")
    elseif args == "wait on" or args == "wait off" then
        db.teamWait = args == "wait on"
        say(db.teamWait and "The guide waits for party members who are with you and still busy with the step." or "The guide moves on as soon as you're done, whatever the party is doing.")
    elseif args == "share" then FQ_TeamShareChat()
    elseif args == "test" then FQ_TeamTest()
    elseif args == "tell" then FQ_TeamTellOthers()
    elseif args:match("^link") then
        local url = (orig or ""):match("^%s*[Ll][Ii][Nn][Kk]%s+(%S+)")
        if url then db.addonLink = url:gsub("|", ""); say("QUESTright link set to " .. db.addonLink .. ".")
        else say("Link sent by 'Tell others': " .. ((db.addonLink and db.addonLink ~= "") and db.addonLink or "https://www.curseforge.com/wow/addons/questright") .. "  (change it with /fq team link <url>)") end
    elseif args == "log" then FQ_ToggleTeamLog()
    elseif args == "log clear" then db.teamLog = {}; say("Team log cleared.")
    elseif args == "debug" then debugMsgs = not debugMsgs; say("Team message debug " .. (debugMsgs and "on" or "off") .. ".")
    elseif args:match("^lead%s+%S") then FQ_TeamPromote(args:match("^lead%s+(.-)%s*$"))
    else FQ_ToggleTeam() end
end
function handlers.invite()
    say("Invite players to your party the normal way (right-click their name > Invite). Everyone in the party with QUESTright follows the leader's area and guide.")
end
end
-- Windows: only one side window is open at a time, and it opens beside the guide instead of
-- on top of it (or of another window).
do
    local names = { "ForeverQuestingPicker", "ForeverQuestingWaypoints", "ForeverQuestingGuides",
                    "ForeverQuestingDungeons", "ForeverQuestingDungeonQuests", "ForeverQuestingOptions", "ForeverQuestingShare", "ForeverQuestingTeam" }
    local function place(f)
        local g = _G["ForeverQuestingGuide"]
        if f.fqMoved or not g then return end
        f:ClearAllPoints()
        local gr, sw = g:GetRight(), (UIParent:GetWidth() or 1024)
        if gr and gr + (f:GetWidth() * (f:GetScale() or 1)) + 10 < sw then
            f:SetPoint("TOPLEFT", g, "TOPRIGHT", 8, 0)
        elseif g:GetLeft() and g:GetLeft() - f:GetWidth() - 10 > 0 then
            f:SetPoint("TOPRIGHT", g, "TOPLEFT", -8, 0)
        else
            f:SetPoint("CENTER")
        end
    end
    for _, n in ipairs(names) do
        local f = _G[n]
        if f then
            f:HookScript("OnDragStop", function(self) self.fqMoved = true end)
            f:HookScript("OnShow", function(self)
                for _, o in ipairs(names) do
                    local of = _G[o]
                    if of and of ~= self and of:IsShown() then of:Hide() end
                end
                place(self)
            end)
        end
    end
end

---------------------------------------------------------------------------
-- Init / events
---------------------------------------------------------------------------
local f = CreateFrame("Frame")
f:RegisterEvent("ADDON_LOADED")
f:RegisterEvent("QUEST_REMOVED")
f:RegisterEvent("QUEST_LOG_UPDATE")
f:RegisterEvent("QUEST_DETAIL")
f:RegisterEvent("QUEST_ACCEPTED")
f:RegisterEvent("QUEST_COMPLETE")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:RegisterEvent("PLAYER_LEVEL_UP")
pcall(f.RegisterEvent, f, "TAXIMAP_OPENED")
pcall(f.RegisterEvent, f, "QUEST_TURNED_IN")
pcall(f.RegisterEvent, f, "QUEST_QUERY_COMPLETE")
for _, ev in ipairs({ "USER_WAYPOINT_UPDATED", "SUPER_TRACKING_CHANGED" }) do
    pcall(f.RegisterEvent, f, ev)   -- not every client has these events
end
-- Each character has its own progress (area, guide, route, finished quests, team log);
-- settings, window positions and learned quest spots are shared by the whole account.
local CHAR_KEYS = { area = true, stops = true, activeGuide = true, route = true, done = true, doneIds = true,
    suggestPickups = true, planLevel = true, dungeon = true, seenWizard = true, teamLog = true, trailRoute = true, lastSession = true, notOffered = true, inclGroup = true, inclDungeon = true,
    teamFollow = true, modeChosen = true, routeAt = true, routeOn = true, guideOpen = true, guideVer = true, hadQuests = true }
function FQ_CharKey()
    local n = (UnitName and UnitName("player")) or "?"
    local r = (GetRealmName and GetRealmName()) or ""
    return r ~= "" and (n .. "-" .. r) or n
end
function FQ_DBView() return db end   -- (for the test tools)
-- Saved data from another version, a hand edit or a crash: anything of the wrong kind is
-- dropped at login, so it falls back to its default instead of breaking the addon.
local SAVED_TYPES = {
    table = { "stops", "route", "learned", "entrances", "saved", "guides", "taxiByChar", "taxiReach", "taxiCross", "minimap", "done",
        "hud", "doneIds", "teamLog", "lastSession", "hints", "notOffered", "arrowPos", "barPos", "activeGuide", "trail", "pos", "chars" },
    string = { "area", "addonLink", "arrowText", "style", "dungeon", "guideVer" },
    number = { "planLevel", "barScale", "guideBg", "guideAlpha", "guideWidth", "guideScale", "arrowTextScale", "arrowScale",
        "arrive", "nearby", "trailCount", "routeAt" },
}
local LIMITS = { barScale = { 0.3, 4 }, guideBg = { 0, 1 }, guideAlpha = { 0.3, 1 }, guideScale = { 0.4, 2 }, arrowScale = { 0.5, 3 },
    arrowTextScale = { 0.6, 1.5 }, guideWidth = { 200, 1000 }, planLevel = { 1, 100 } }
local function goodPoint(p)
    return type(p) == "table" and type(p.map) == "number" and type(p.x) == "number" and type(p.y) == "number"
end
local function keepIf(t, ok, list)          -- drop the entries that fail the check
    if type(t) ~= "table" then return end
    if list then
        local n, out = 0, {}
        for k in pairs(t) do if type(k) == "number" and k > n and k < 1e5 then n = k end end
        for i = 1, n do if ok(t[i]) then out[#out + 1] = t[i] end end
        for k in pairs(t) do if type(k) == "number" then t[k] = nil end end
        for i, v in ipairs(out) do t[i] = v end
    else
        for k, v in pairs(t) do if not ok(v, k) then t[k] = nil end end
    end
end
local function goodStep(st)
    if not goodPoint(st) then return false end
    for _, k in ipairs({ "key", "title", "npc", "src" }) do if st[k] ~= nil and type(st[k]) ~= "string" then st[k] = nil end end
    for _, k in ipairs({ "stage", "level", "gi", "qid", "questID" }) do if st[k] ~= nil and type(st[k]) ~= "number" then st[k] = nil end end
    if st.stage and not STAGE_NAME[st.stage] then st.stage = nil end
    if st.key and not st.stage then return false end
    st.title = st.title or st.key or "Stop"
    return true
end
local function goodPos(p) return type(p) == "table" and type(p[1]) == "string" and type(p[2]) == "string" and type(p[3]) == "number" and type(p[4]) == "number" end
local function isTable(v) return type(v) == "table" end
function FQ_CleanSaved(t)
    for kind, keys in pairs(SAVED_TYPES) do
        for _, k in ipairs(keys) do if t[k] ~= nil and type(t[k]) ~= kind then t[k] = nil end end
    end
    for k, r in pairs(LIMITS) do if t[k] and not (t[k] >= r[1] and t[k] <= r[2]) then t[k] = nil end end
    if t.routeAt then t.routeAt = math.floor(math.max(0, math.min(1e4, t.routeAt))) end
    keepIf(t.route, goodStep, true)
    if t.route then
        if t.route.builtin ~= nil and type(t.route.builtin) ~= "string" then t.route.builtin = nil end
        if t.route.locked ~= nil and not isTable(t.route.locked) then t.route.locked = nil end
        keepIf(t.route.locked, function(e)
            if not goodStep(e) or not e.key then return false end
            if e.follow ~= nil and not isTable(e.follow) then e.follow = nil end
            keepIf(e.follow, goodStep, true)
            return true
        end, true)
    end
    keepIf(t.stops, goodStep, true)
    keepIf(t.saved, function(w) return goodPoint(w) and (w.title == nil or type(w.title) == "string") end, true)
    keepIf(t.entrances, goodPoint)
    keepIf(t.guides, function(v, k) return type(v) == "string" and type(k) == "string" end)
    keepIf(t.hints, function(v) return type(v) == "string" or type(v) == "table" end)
    keepIf(t.notOffered, isTable)
    keepIf(t.pos, goodPos)
    if t.arrowPos and not goodPos(t.arrowPos) then t.arrowPos = nil end
    if t.barPos and not goodPos(t.barPos) then t.barPos = nil end
    if t.activeGuide and not (type(t.activeGuide.name) == "string" and type(t.activeGuide.kind) == "string") then t.activeGuide = nil end
    if t.hud and t.hud.pos and not goodPos(t.hud.pos) then t.hud.pos = nil end
    if t.hud then for _, k in ipairs({ "scale", "alpha" }) do if type(t.hud[k]) ~= "number" then t.hud[k] = nil end end end
    if t.minimap and type(t.minimap.angle) ~= "number" then t.minimap.angle = 225 end
    if t.arrowText and not (t.arrowText == "off" or t.arrowText == "short" or t.arrowText == "full") then t.arrowText = nil end
    keepIf(t.teamLog, function(v) return type(v) == "string" end, true)
    if t.lastSession then
        local ls = t.lastSession
        for _, k in ipairs({ "secs", "from", "to", "turned", "accepted", "steps" }) do if type(ls[k]) ~= "number" then t.lastSession = nil end end
    end
    for _, k in ipairs({ "taxiByChar", "taxiReach", "taxiCross", "trail" }) do
        keepIf(t[k], function(v)
            if not isTable(v) then return false end
            keepIf(v, isTable)
            return true
        end)
    end
    keepIf(t.learned, function(e)
        if type(e) ~= "table" then return false end
        for _, k in ipairs({ "pickup", "turnin", "objective" }) do
            if e[k] ~= nil and not goodPoint(e[k]) then e[k] = nil
            elseif e[k] and e[k].npc ~= nil and type(e[k].npc) ~= "string" then e[k].npc = nil end
        end
        if e.level ~= nil and type(e.level) ~= "number" then e.level = nil end
        if e.zone ~= nil and type(e.zone) ~= "string" then e.zone = nil end
        if type(e.spots) ~= "table" then e.spots = {} end
        keepIf(e.spots, function(p) if not goodPoint(p) then return false end p.n = tonumber(p.n) or 1 return true end, true)
        if e.objectives ~= nil and type(e.objectives) ~= "table" then e.objectives = nil end
        return true
    end)
end
function FQ_CharDB(root)
    root.chars = root.chars or {}
    local ck = FQ_CharKey()
    local mine = root.chars[ck]
    if not mine then
        mine = {}
        root.chars[ck] = mine
        if not root.charsSplit then       -- the first character after the update keeps the old progress
            for k in pairs(CHAR_KEYS) do mine[k] = root[k] end
        end
    end
    root.charsSplit = true
    -- settings that became per-character later keep their old (shared) value
    for k in pairs(CHAR_KEYS) do
        if root[k] ~= nil and mine[k] == nil then mine[k] = root[k] end
        root[k] = nil
    end
    return setmetatable({}, {
        __index = function(_, k) if CHAR_KEYS[k] then return mine[k] end return root[k] end,
        __newindex = function(_, k, v) if CHAR_KEYS[k] then mine[k] = v else root[k] = v end end,
    })
end
f:SetScript("OnEvent", function(_, event, arg1)
    if event == "ADDON_LOADED" and arg1 == ADDON then
        QUESTrightDB = QUESTrightDB or ForeverQuestingDB or {}   -- picks up data from the pre-release name
        if type(QUESTrightDB) ~= "table" then QUESTrightDB = {} end
        FQ_CleanSaved(QUESTrightDB)
        keepIf(QUESTrightDB.chars, isTable)
        for _, c in pairs(QUESTrightDB.chars or {}) do FQ_CleanSaved(c) end
        db = FQ_CharDB(QUESTrightDB)
        db.stops = db.stops or {}
        db.route = db.route or {}
        db.hints = db.hints or {}
        db.learned = db.learned or {}
        db.entrances = db.entrances or {}
        db.saved = db.saved or {}
        db.guides = db.guides or {}
        db.taxiByChar = db.taxiByChar or {}
        db.taxiReach = db.taxiReach or {}
        if not db.taxiV2 then   -- earlier versions saved unreliable flight data
            db.taxiByChar, db.taxiReach, db.taxiV2 = {}, {}, true
        end
        db.minimap = db.minimap or { angle = 225, hide = false }
        db.imap, db.shapeCfg = nil, nil   -- the dungeon map feature was removed
        db.done = db.done or {}
        db.hud = db.hud or {}
        if not db.singleUi then   -- earlier versions showed both panels
            db.hud.shown = false
            db.singleUi = true
        end
        for k, v in pairs({ shown = false, locked = false, scale = 1.5, alpha = 0.8 }) do
            if db.hud[k] == nil then db.hud[k] = v end
        end
        if not db.spotsPerObjective then   -- old spots didn't say which objective they were for
            for _, e in pairs(db.learned) do e.spots = {} end
            db.spotsPerObjective = true
        end
        if not db.hudBigger then   -- earlier versions defaulted the compact view too small
            db.hud.scale = math.max(db.hud.scale or 1, 1.5)
            db.hudBigger = true
        end
        if db.arrowPos then
            arrow:ClearAllPoints()
            arrow:SetPoint(db.arrowPos[1], UIParent, db.arrowPos[2], db.arrowPos[3], db.arrowPos[4])
        end
        if db.barPos then
            bar:ClearAllPoints()
            bar:SetPoint(db.barPos[1], UIParent, db.barPos[2], db.barPos[3], db.barPos[4])
        end
        applyHud()
        applyMinimapButton()
        FQ_RestorePanels()
        FQ_ApplyScales()
        say("loaded. Click the minimap button or type /fq to open the guide.")
    elseif not db then
        return
    elseif event == "QUEST_LOG_UPDATE" then
        if not FQ_LogTrusted() then return end
        local nowComplete = scanLog(true)
        FQ_CheckProgress()
        if nowComplete and C_Timer and (routeIndex > 0 or db.area) then
            say("Quest objectives complete: updating your route.")
            C_Timer.After(1, FQ_AutoReplan)
        end
        if active then refreshHint() end
    elseif event == "QUEST_QUERY_COMPLETE" then
        FQ_SyncCompleted(true)
    elseif event == "QUEST_TURNED_IN" then
        local r = QUESTRIGHT_DATA and QUESTRIGHT_DATA[arg1]
        if type(arg1) == "number" then db.doneIds = db.doneIds or {}; db.doneIds[arg1] = true end
        if r and r[1] then FQ_MarkDone(r[1], arg1) end
    elseif event == "PLAYER_ENTERING_WORLD" then
        if C_Timer then
            FQ_LogSettle(3)
            C_Timer.After(3.2, function()
                if FQ_LogTrusted() then scanLog(false) end
                if FQ_ResumeAtLogin then FQ_ResumeAtLogin() end
                FQ_CheckProgress()
            end)
        else
            scanLog(false)
        end
        if QueryQuestsCompleted then pcall(QueryQuestsCompleted) end   -- older clients answer with an event
        FQ_SyncCompleted(true)
        if C_Timer then
            C_Timer.After(5, FQ_UpdateGuide)
            C_Timer.After(4, FQ_CaptureTaxi)
        end
        if C_Timer and (not db.seenWizard or not db.modeChosen) then
            C_Timer.After(3, function()
                if not db.modeChosen and FQ_OpenModes then FQ_OpenModes(true)
                elseif not db.seenWizard then FQ_OpenPicker() end
            end)
        end
    elseif event == "QUEST_DETAIL" then
        local map, x, y = hereMapPos()
        pendingGiver = { title = FQ_TitleText(), npc = UnitName("npc"), map = map, x = x, y = y }
    elseif event == "QUEST_ACCEPTED" then
        local g = pendingGiver
        if g and g.title then recordPoint(g.title, "pickup", g.npc, g.map, g.x, g.y) end
        pendingGiver = nil
        scanLog(false)
        FQ_CheckProgress()
        -- New quest in the log: rebuild the route so its objective and turn-in are included.
        if C_Timer and (routeIndex > 0 or db.area) then
            C_Timer.After(1, FQ_AutoReplan)
        end
    elseif event == "QUEST_COMPLETE" then
        local map, x, y = hereMapPos()
        lastTurnin = FQ_TitleText()
        recordPoint(lastTurnin, "turnin", UnitName("npc"), map, x, y)
    elseif event == "TAXIMAP_OPENED" then
        FQ_CaptureTaxi()
    elseif event == "PLAYER_LEVEL_UP" then
        if C_Timer then C_Timer.After(1.5, FQ_UpdateGuide) end
    elseif event == "USER_WAYPOINT_UPDATED" then
        FQ_AdoptMapPin()
    elseif event == "SUPER_TRACKING_CHANGED" then
        FQ_AdoptSuperTracked()
    elseif event == "QUEST_REMOVED" then
        if arg1 then FQ_ForgetQuestRows(arg1) end
        FQ_LogRemoved()
        -- Quest turned in or abandoned: drop its waypoint.
        for i = #db.stops, 1, -1 do
            if db.stops[i].questID == arg1 then table.remove(db.stops, i) end
        end
        if C_Timer then C_Timer.After(0.3, FQ_CheckProgress) end
    end
end)

---------------------------------------------------------------------------
-- Helpers while questing: a button for the quest item, auto accept / turn in, auto-sharing
-- the team leader's new quests, reminders (trainer, repair, bags) and key bindings.
---------------------------------------------------------------------------
do
local function wantedQuest(title)
    if not (db and title and title ~= "") then return false end
    for _, st in ipairs(db.route or {}) do if st.key == title then return true end end
    for _, st in ipairs(db.stops or {}) do if st.title == title or st.key == title then return true end end
    return false
end
FQ_WantedQuest = wantedQuest

---------------------------------------------------------------------------
-- Quest item button: the usable quest item for the current step (a bag scan: the item
-- whose name is in the step's objectives, else the only usable quest item). Secure
-- buttons can't change in combat, so it only updates out of combat.
---------------------------------------------------------------------------
local itemBtn = CreateFrame("Button", "QUESTrightItemButton", UIParent, "SecureActionButtonTemplate")
itemBtn:SetSize(36, 36)
itemBtn:SetFrameStrata("MEDIUM")
local useDown = GetCVarBool and GetCVarBool("ActionButtonUseKeyDown")
itemBtn:RegisterForClicks(useDown and "AnyDown" or "AnyUp")
itemBtn:SetAttribute("type", "item")
itemBtn.icon = itemBtn:CreateTexture(nil, "ARTWORK")
itemBtn.icon:SetAllPoints()
itemBtn:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square")
itemBtn.count = itemBtn:CreateFontString(nil, "OVERLAY", "NumberFontNormal")
itemBtn.count:SetPoint("BOTTOMRIGHT", -2, 2)
itemBtn.cd = CreateFrame("Cooldown", nil, itemBtn, "CooldownFrameTemplate")
itemBtn.cd:SetAllPoints()
itemBtn:Hide()
itemBtn:SetScript("OnEnter", function(self)
    if not self.itemID then return end
    GameTooltip:SetOwner(self, "ANCHOR_LEFT")
    if GameTooltip.SetItemByID then GameTooltip:SetItemByID(self.itemID) else GameTooltip:SetText(self.itemName or "Quest item") end
    GameTooltip:AddLine("QUESTright: quest item for this step (key binding: Use quest item).", 0.6, 0.85, 1, true)
    GameTooltip:Show()
end)
itemBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)

local function numSlots(b)
    local CT = C_Container
    return (CT and CT.GetContainerNumSlots or GetContainerNumSlots or function() return 0 end)(b) or 0
end
local function itemAt(b, s)
    local CT = C_Container
    if CT and CT.GetContainerItemID then return CT.GetContainerItemID(b, s) end
    if GetContainerItemID then return GetContainerItemID(b, s) end
end
local function usableQuestItems()
    local out, seenId = {}, {}
    for b = 0, 4 do
        for s = 1, numSlots(b) do
            local id = itemAt(b, s)
            if id and not seenId[id] then
                seenId[id] = true
                local classID = GetItemInfoInstant and select(6, GetItemInfoInstant(id))
                local spell = GetItemSpell and GetItemSpell(id)
                if classID == 12 and spell then
                    local name = GetItemInfo and GetItemInfo(id)
                    out[#out + 1] = { id = id, name = name }
                end
            end
        end
    end
    return out
end
local function pickItem(step)
    if not (step and step.key and not step.entrance and step.stage ~= 1) then return nil end
    if not FQ_StepState(step) then return nil end
    local items = usableQuestItems()
    if #items == 0 then return nil end
    -- the client knows the quest's own item on newer versions
    local li = FQ_LogIndexOf and FQ_LogIndexOf(step.key, step.qid)
    if li and GetQuestLogSpecialItemInfo then
        local link = GetQuestLogSpecialItemInfo(li)
        local id = link and tonumber(tostring(link):match("item:(%d+)"))
        if id then for _, it in ipairs(items) do if it.id == id then return it end end end
    end
    local text = {}
    for _, o in ipairs((FQ_LogObjectives(step.key, step.qid))) do text[#text + 1] = (o.text or ""):lower() end
    text = table.concat(text, " ")
    for _, it in ipairs(items) do
        if it.name and text:find(it.name:lower(), 1, true) then return it end
    end
    if #items == 1 then return items[1] end
    return nil
end
local pending
function FQ_ItemButtonUpdate(step)
    if db and db.itemButton == false then step = nil end
    if InCombatLockdown and InCombatLockdown() then pending = true return end
    pending = false
    local guideF = _G.ForeverQuestingGuide
    local it = (guideF and guideF:IsShown()) and pickItem(step) or nil
    if not it then
        itemBtn.itemID = nil
        itemBtn:Hide()
        return
    end
    if itemBtn.itemID ~= it.id then
        itemBtn.itemID, itemBtn.itemName = it.id, it.name
        itemBtn:SetAttribute("item", it.name or ("item:" .. it.id))
        local tex = (GetItemIcon and GetItemIcon(it.id)) or (C_Item and C_Item.GetItemIconByID and C_Item.GetItemIconByID(it.id))
        itemBtn.icon:SetTexture(tex or "Interface\\Icons\\INV_Misc_QuestionMark")
    end
    local n = GetItemCount and GetItemCount(it.id) or 0
    itemBtn.count:SetText(n > 1 and n or "")
    -- next to the guide (placed on the screen, not anchored to it, so the guide can still
    -- move and resize in combat)
    local sc = guideF:GetEffectiveScale() / itemBtn:GetEffectiveScale()
    local l, t = guideF:GetLeft(), guideF:GetTop()
    if l and t then
        itemBtn:ClearAllPoints()
        itemBtn:SetPoint("TOPRIGHT", UIParent, "BOTTOMLEFT", l * sc - 4, t * sc - 36)
    end
    if GetItemCooldown then
        local st, dur = GetItemCooldown(it.id)
        if st and dur and dur > 0 then itemBtn.cd:SetCooldown(st, dur) end
    end
    itemBtn:Show()
end
local ib = CreateFrame("Frame")
ib:RegisterEvent("PLAYER_REGEN_ENABLED")
pcall(ib.RegisterEvent, ib, "BAG_UPDATE_DELAYED")
ib:SetScript("OnEvent", function()
    local route = db and db.route
    FQ_ItemButtonUpdate(route and routeIndex > 0 and route[routeIndex] or nil)
end)
local ibAcc = 0
ib:SetScript("OnUpdate", function(_, el)
    ibAcc = ibAcc + el
    if ibAcc < 1 then return end
    ibAcc = 0
    local guideF = _G.ForeverQuestingGuide
    if itemBtn:IsShown() and not (guideF and guideF:IsShown()) or pending then
        FQ_ItemButtonUpdate(nil)
    end
end)

---------------------------------------------------------------------------
-- Auto accept and turn in (Settings; hold Shift to do it yourself). Only quests in your
-- route, or shared by the team leader; never picks a reward for you when there's a choice.
---------------------------------------------------------------------------
local function autoOn() return db and db.autoQuest == true and not (IsShiftKeyDown and IsShiftKeyDown()) end
local function fromLeader()
    local n = UnitName and UnitName("npc")
    local lead = FQ_TeamLeaderName and FQ_TeamLeaderName()
    n = n and tostring(n):gsub("%-.*$", ""):gsub(" .*$", "")
    return lead and n == lead and UnitIsPlayer and UnitIsPlayer("npc")
end
local function wantPickup(title) return wantedQuest(title) and not FQ_QuestState(title) end
local function handleGossip()
    local G = C_GossipInfo
    if G and G.GetActiveQuests then
        for _, q in ipairs(G.GetActiveQuests() or {}) do
            if q.isComplete and q.questID then G.SelectActiveQuest(q.questID) return end
        end
        for _, q in ipairs(G.GetAvailableQuests and G.GetAvailableQuests() or {}) do
            if q.questID and wantPickup(FQ_EnTitle(q.questID, q.title)) then G.SelectAvailableQuest(q.questID) return end
        end
    end
end
local function handleGreeting()
    for i = 1, (GetNumActiveQuests and GetNumActiveQuests() or 0) do
        local t, complete = GetActiveTitle(i)
        if complete or (t and select(2, FQ_QuestState(t))) then SelectActiveQuest(i) return end
    end
    for i = 1, (GetNumAvailableQuests and GetNumAvailableQuests() or 0) do
        if wantPickup(greetTitle(i)) then SelectAvailableQuest(i) return end
    end
end
local aq = CreateFrame("Frame")
for _, e in ipairs({ "QUEST_DETAIL", "QUEST_PROGRESS", "QUEST_COMPLETE", "GOSSIP_SHOW", "QUEST_GREETING" }) do
    pcall(aq.RegisterEvent, aq, e)
end
aq:SetScript("OnEvent", function(_, event)
    if not autoOn() then return end
    if event == "QUEST_DETAIL" then
        local t = FQ_TitleText()
        if wantPickup(t) or fromLeader() then
            if AcceptQuest then AcceptQuest() end
        end
    elseif event == "QUEST_PROGRESS" then
        -- (only a quest from your log: not a repeatable hand-in that would take your cloth or marks)
        if IsQuestCompletable and IsQuestCompletable() and CompleteQuest and FQ_QuestState(FQ_TitleText()) then CompleteQuest() end
    elseif event == "QUEST_COMPLETE" then
        if GetQuestMoneyToGet and (GetQuestMoneyToGet() or 0) > 0 then return end
        if not FQ_QuestState(FQ_TitleText()) then return end
        local n = GetNumQuestChoices and GetNumQuestChoices() or 0
        if n > 1 then
            say("Choose your reward for '" .. tostring(GetTitleText and GetTitleText() or "") .. "'.")
        elseif GetQuestReward then
            GetQuestReward(n == 1 and 1 or 0)
        end
    elseif event == "GOSSIP_SHOW" then
        handleGossip()
    elseif event == "QUEST_GREETING" then
        handleGreeting()
    end
end)

---------------------------------------------------------------------------
-- Auto-share: when the team leader accepts a quest, share it with the party.
---------------------------------------------------------------------------
local shareQ = CreateFrame("Frame")
shareQ:RegisterEvent("QUEST_DETAIL")
shareQ:RegisterEvent("QUEST_ACCEPTED")
local lastDetail
shareQ:SetScript("OnEvent", function(_, event, a1, a2)
    if event == "QUEST_DETAIL" then
        lastDetail = { title = FQ_TitleText(), shared = UnitIsPlayer and UnitIsPlayer("npc") }
        return
    end
    if not (db and db.autoShareTeam ~= false and FQ_TeamILead and FQ_TeamILead()) then return end
    local title = lastDetail and lastDetail.title
    local shared = lastDetail and lastDetail.shared
    lastDetail = nil
    if not title and type(a1) == "number" then title = logInfo(a1) end
    if not title or shared then return end   -- (a quest someone shared with me: they have it already)
    if C_Timer then
        C_Timer.After(1.5, function()
            local ok = FQ_ShareOne(title)
            if ok then say("Shared '" .. title .. "' with your party.") end
        end)
    end
end)

---------------------------------------------------------------------------
-- Reminders: new spells at your class trainer (every even level), repair, bags nearly full.
---------------------------------------------------------------------------
local trainerDue
local function durabilityLow()
    if not GetInventoryItemDurability then return false end
    local low = 1
    for slot = 1, 18 do
        local cur, max = GetInventoryItemDurability(slot)
        if cur and max and max > 0 then low = math.min(low, cur / max) end
    end
    return low < 0.25, math.floor(low * 100 + 0.5)
end
local function freeSlots()
    local free, total = 0, 0
    for b = 0, 4 do
        local n = numSlots(b)
        total = total + n
        local f
        local CT = C_Container
        if CT and CT.GetContainerNumFreeSlots then f = CT.GetContainerNumFreeSlots(b)
        elseif GetContainerNumFreeSlots then f = GetContainerNumFreeSlots(b) end
        free = free + (f or 0)
    end
    return free, total
end
function FQ_ReminderText()
    if not db or db.reminders == false then return nil end
    local out = {}
    if trainerDue then out[#out + 1] = "Level " .. trainerDue .. ": new spells at your class trainer." end
    local low, pct = durabilityLow()
    if low then out[#out + 1] = "Gear at " .. pct .. "% durability: repair at a vendor." end
    local free, total = freeSlots()
    if total > 0 and free <= 2 then out[#out + 1] = "Bags nearly full (" .. free .. " free): sell at a vendor." end
    return #out > 0 and table.concat(out, "\n") or nil
end
local rm = CreateFrame("Frame")
rm:RegisterEvent("PLAYER_LEVEL_UP")
pcall(rm.RegisterEvent, rm, "TRAINER_SHOW")
rm:SetScript("OnEvent", function(_, event, lvl)
    if event == "PLAYER_LEVEL_UP" then
        lvl = tonumber(lvl)
        if lvl and lvl % 2 == 0 and db and db.reminders ~= false then
            trainerDue = lvl
            say("Level " .. lvl .. "! New spells are waiting at your class trainer.")
        end
    elseif event == "TRAINER_SHOW" then
        trainerDue = nil
    end
end)

---------------------------------------------------------------------------
-- Key bindings (Esc > Key Bindings > AddOns > QUESTright); Bindings.xml calls these.
---------------------------------------------------------------------------
BINDING_HEADER_QUESTRIGHT = "QUESTright"
BINDING_NAME_QUESTRIGHT_NEXT = "Next step"
BINDING_NAME_QUESTRIGHT_PREV = "Previous step"
BINDING_NAME_QUESTRIGHT_TOGGLE = "Show / hide the guide"
_G["BINDING_NAME_CLICK QUESTrightItemButton:LeftButton"] = "Use quest item"
function FQ_BindNext() if handlers.next then handlers.next("") end; if guideUpdate then guideUpdate() end end
function FQ_BindPrev() if handlers.prev then handlers.prev("") end; if guideUpdate then guideUpdate() end end
function FQ_BindToggle() if FQ_ToggleGuide then FQ_ToggleGuide() end end
end

---------------------------------------------------------------------------
-- Objective spots: on a "do" step the arrow points at the nearest spot (from the quest data)
-- for an objective you haven't finished.
---------------------------------------------------------------------------
do
local D = QUESTRIGHT_DATA
local nameIndex
local function idsForName(title)
    if not nameIndex then
        nameIndex = {}
        for id, r in pairs(D or {}) do
            local t = nameIndex[r[1]] or {}
            t[#t + 1] = id
            nameIndex[r[1]] = t
        end
    end
    return nameIndex[title]
end
local function parseGroups(str)
    local out = {}
    for part in (str or ""):gmatch("[^|]+") do
        local name, pts = part:match("^(.-)@(.*)$")
        if name and pts then
            local g = { name = name, pts = {}, inside = pts:match("@i=([^@]+)"), from = pts:match("@f=([^@]+)"), buy = pts:match("@b=([^@]+)") }
            pts = pts:match("^[^@]*")
            for m, x, y in pts:gmatch("(%d+):(%d+):(%d+)") do
                g.pts[#g.pts + 1] = { map = tonumber(m), x = tonumber(x) / 1000, y = tonumber(y) / 1000 }
            end
            if #g.pts > 0 then out[#out + 1] = g end
        end
    end
    return out
end
-- the quest's row: by the quest ID in your log, else by name (your faction first)
local function questRow(title, id, npc)
    if not D then return end
    if id and D[id] then return D[id], id end
    local li = FQ_LogIndexOf and FQ_LogIndexOf(title)
    if li then
        local qid = select(5, logInfo(li))
        if qid and D[qid] then return D[qid], qid end
    end
    local fac = (UnitFactionGroup("player") == "Horde") and "H" or "A"
    local best, bestId
    for _, id in ipairs(idsForName(title) or {}) do
        local r = D[id]
        if r[4] == "" or r[4] == fac then
            if npc and (r[5] or ""):find(npc, 1, true) then return r, id end
            if not best or ((r[10] or "") ~= "" and (best[10] or "") == "") then best, bestId = r, id end
        end
    end
    return best, bestId
end
FQ_QuestRow = questRow
local groupCache = {}
function FQ_ObjectiveGroups(title, id)
    local r, rid = questRow(title, id)
    local li = not rid and FQ_LogIndexOf and FQ_LogIndexOf(title)
    local ck = rid or id or (li and select(5, logInfo(li))) or title      -- (names can be shared)
    local c = groupCache[ck]
    if c == nil then
        c = r and r[10] and r[10] ~= "" and parseGroups(r[10]) or false
        if not c and FQ_QuestNote then
            -- WoW Forever's own quests: the objective places from QUESTrightNotes.lua
            local n = FQ_QuestNote(title, nil, id)
            if n and n.o then
                c = {}
                for _, o in ipairs(n.o) do
                    c[#c + 1] = { name = o[1], pts = { { map = o[4], x = o[5] / 1000, y = o[6] / 1000 } } }
                end
            end
        end
        groupCache[ck] = c
    end
    return c or nil
end

local st = { key = nil, visited = {}, at = -10 }
local HERE, AROUND = 45, 100          -- yards: at the spot; still working around it
local BARREN, AGAIN = 90, 300         -- seconds without progress there before trying another spot; before going back to one
local function spotKey(p) return p.map .. ":" .. p.x .. ":" .. p.y end
-- the objectives still to do, with their spots
local function openGroups(title, qid)
    local groups = FQ_ObjectiveGroups(title, qid)
    if not groups then return nil end
    local objs = FQ_LogObjectives and FQ_LogObjectives(title, qid) or {}
    local want, unsure, matched = {}, {}, {}
    -- which spots a line of the log is about: the longest name in it ("Plaguehound Runt: 0/8" isn't
    -- about the Plaguehound)
    local names, longest = {}, {}
    for _, g in ipairs(groups) do names[#names + 1] = g.name:lower() end
    for i, o in ipairs(objs) do
        local text = (o.text or ""):lower()
        for _, n in ipairs(names) do
            if #n > (longest[i] or 0) and text:find(n, 1, true) then longest[i] = #n end
        end
    end
    for _, g in ipairs(groups) do
        local state
        local lname = g.name:lower()
        for i, o in ipairs(objs) do
            if longest[i] == #lname and (o.text or ""):lower():find(lname, 1, true) then
                matched[i] = true
                if not o.done then state = "open" else state = state or "done" end
            end
        end
        if state == "open" then want[#want + 1] = g
        elseif not state then unsure[#unsure + 1] = g end
    end
    -- a spot that matches no line of the log (a part of what it asks for, or a client in another
    -- language): still to do while a line that matches no spot is
    local left = #objs == 0
    for i, o in ipairs(objs) do if not o.done and not matched[i] then left = true end end
    if left then for _, g in ipairs(unsure) do want[#want + 1] = g end end
    return want
end
-- the nearest one from here: where a route puts the "do" step (the same place the arrow goes)
function FQ_NearestObjective(title, qid)
    if db.objectiveSpots == false then return nil end
    local best, bestD, first
    for _, g in ipairs(openGroups(title, qid) or {}) do
        for _, p in ipairs(g.pts) do
            local d = FQ_Yards(p)
            first = first or p
            if d and (not bestD or d < bestD) then best, bestD = p, d end
        end
    end
    return best or first
end
-- how far along the quest is, as one number
local function progressOf(title, qid)
    local n = 0
    for _, o in ipairs(FQ_LogObjectives and FQ_LogObjectives(title, qid) or {}) do
        n = n + (tonumber(o.have) or tonumber((o.text or ""):match("(%d+)%s*/%s*%d+")) or 0) + (o.done and 1000 or 0)
    end
    return n
end
local function asSpot(p, g)
    return { map = p.map, x = p.x, y = p.y, title = g.name, objective = g.name, spots = #g.pts, inside = g.inside, from = g.from, buy = g.buy }
end
-- Where a "do" step's arrow goes: the nearest spot for something that's still to do. At a spot it
-- stays put while you work there; when you've left it, or nothing has come of it for a while, it
-- goes on to the next one.
function FQ_ObjectiveTarget(step)
    if not (db and step and step.stage == 2 and step.key and not step.entrance) then return nil end
    local co = FQ_TeamAim and FQ_TeamAim(step)
    if co then return co end
    if db.objectiveSpots == false then return nil end
    -- in co-op, following: the team leader's spot, so the party goes to the same place
    local lead = FQ_TeamLeaderSpot and FQ_TeamLeaderSpot(step)
    if lead then return lead end
    if FQ_TeamMirroring and FQ_TeamMirroring() and not step.qid and FQ_SharedName(step.key) then return nil end   -- (can't tell which part they mean)
    local now = GetTime()
    if st.key ~= step.key or st.qid ~= step.qid then st = { key = step.key, qid = step.qid, visited = {}, at = -10 } end
    if now - st.at < 1 then return st.cur or nil end
    st.at = now
    local want = openGroups(step.key, step.qid)
    if not want or #want == 0 then st.cur = nil return nil end
    local prog = progressOf(step.key, step.qid)
    if prog ~= st.prog then st.prog, st.progAt = prog, now end
    -- the spot you're heading for or working at
    local cur, curD = st.cur, nil
    if cur then
        local still = false
        for _, g in ipairs(want) do if g.name == cur.objective then still = true end end
        if not still then cur = nil end
    end
    if cur then
        curD = FQ_Yards(cur)
        if not curD then return cur end              -- (no position: inside, or on a loading screen)
        if curD <= HERE then st.arrived = st.arrived or now end
        if st.arrived then
            local quiet = now - math.max(st.arrived, st.progAt or 0) >= BARREN
            if curD <= AROUND and not quiet or cur.inside then return cur end
            st.visited[spotKey(cur)] = now
        end
    end
    local best, bestD, bestG, first, firstG
    for pass = 1, 2 do
        for _, g in ipairs(want) do
            for _, p in ipairs(g.pts) do
                if not first then first, firstG = p, g end
                local d = FQ_Yards(p)
                local v = st.visited[spotKey(p)]
                if d and not (v and now - v < AGAIN) and (not bestD or d < bestD) then best, bestD, bestG = p, d, g end
            end
        end
        if best or not next(st.visited) then break end
        st.visited = {}                               -- tried them all: start over
    end
    if not best then
        st.cur, st.arrived = first and asSpot(first, firstG) or nil, nil
        return st.cur
    end
    -- on the way: keep heading for the same one unless another is clearly closer (no flip-flopping)
    if cur and curD and not st.arrived and bestD > curD * 0.75 then st.cur = cur return cur end
    st.arrived = nil
    st.cur = asSpot(best, bestG)
    if bestD <= HERE then st.arrived = now end
    return st.cur
end
-- at it? (it takes a few steps more to leave than to arrive; the arrow and the text both ask here)
local hereAt
function FQ_AtSpot(spot)
    if not spot then return false end
    local d, r = FQ_Yards(spot), spot.near or (spot.buy and 10) or HERE
    local key = spot.help or spotKey(spot)
    local inside = d and d <= (hereAt == key and r * 1.5 or r) or false
    if inside then hereAt = key elseif hereAt == key then hereAt = nil end
    return inside
end

-- "What - where": one line for each objective that's still to do, by the spots the arrow uses.
-- note: QUESTrightNotes' entry, for the counts and the names of the places
function FQ_WhereLines(title, qid, note)
    local out = {}
    for _, g in ipairs(openGroups(title, qid) or {}) do
        local p, pd = g.pts[1], nil
        local aim = st.cur and st.key == title and st.qid == qid and st.cur.objective == g.name and st.cur
        if aim then p = aim
        else
            for _, q in ipairs(g.pts) do
                local d = FQ_Yards(q)
                if d and (not pd or d < pd) then p, pd = q, d end
            end
        end
        local count, place = "", nil
        for _, o in ipairs(note and note.o or {}) do
            if o[1] == g.name and (o[2] or 0) > 0 then count = o[2] .. " " end
            if o[4] == p.map and math.abs(o[5] / 1000 - p.x) < 0.03 and math.abs(o[6] / 1000 - p.y) < 0.03 then place = place or o[3] end
        end
        local info = not place and C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(p.map)
        place = place and place ~= "" and place or (info and info.name) or "here"
        local at = string.format("%s (%.1f, %.1f)", place, p.x * 100, p.y * 100)
        local l = count .. g.name .. " - "
        if g.inside then l = l .. "inside " .. g.inside .. (g.from and (", from " .. g.from) or "") .. ". Way in: " .. at
        elseif g.buy then l = l .. "sold by " .. g.buy .. ", " .. at
        else l = l .. at .. (g.from and (", from " .. g.from) or "") end
        out[#out + 1] = l
    end
    return out
end

---------------------------------------------------------------------------
-- Only quests you can pick up: a pickup is left out of your route (not shown, not
-- mentioned) while it isn't offered to you yet, and joins the route once it is.
-- Not offered yet = needs another quest turned in first, a higher level, or the other
-- faction. Source: the quest data. If it misses something and the
-- quest giver turns out not to offer it, the guide quietly moves on to what they do offer.
---------------------------------------------------------------------------
local function myLevel() return (UnitLevel and UnitLevel("player")) or 1 end
local function myFac() return (UnitFactionGroup and UnitFactionGroup("player") == "Horde") and "H" or "A" end
local function turnedIn(id)
    if db.doneIds and db.doneIds[id] then return true end
    local r = D and D[id]
    -- by name too, unless several quests share the name (a chain like Bloodmaster's Ring)
    if r and db.done and db.done[r[1]] and not FQ_SharedName(r[1]) then return true end
    local flagged = (C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted) or IsQuestFlaggedCompleted
    if flagged then local ok, v = pcall(flagged, id); if ok and v then return true end end
    return false
end
-- nil when the quest can be picked up, else why not (a quest to turn in first, or "level N")
function FQ_LockedById(id)
    local r = D and D[id]
    if not r or not db then return nil end
    if r[3] and r[3] > myLevel() then return "level " .. r[3] end
    local pre = r[11]
    if not pre or pre == "" then return nil end
    local anyS, allS = pre:match("^([^;]*);?(.*)$")
    local missing
    if anyS and anyS ~= "" then
        local okAny = false
        for x in anyS:gmatch("%d+") do
            local i = tonumber(x)
            if turnedIn(i) then okAny = true break end
            missing = missing or (D[i] and D[i][1])
        end
        if okAny then missing = nil elseif missing then return missing end
    end
    for x in (allS or ""):gmatch("%d+") do
        local i = tonumber(x)
        if not turnedIn(i) then return (D[i] and D[i][1]) or ("quest " .. i) end
    end
    return nil
end
-- a quest for another class or race, or for a profession you don't have: never yours to take
local SKILL_NAME = { [129] = "First Aid", [164] = "Blacksmithing", [165] = "Leatherworking", [171] = "Alchemy",
    [182] = "Herbalism", [185] = "Cooking", [186] = "Mining", [197] = "Tailoring", [202] = "Engineering",
    [333] = "Enchanting", [356] = "Fishing", [393] = "Skinning" }
local skillCache, skillAt = nil, -100
local function hasSkill(sid)
    local name = SKILL_NAME[sid]
    if not name or not GetNumSkillLines then return true end
    if not skillCache or GetTime() - skillAt > 30 then
        skillCache, skillAt = {}, GetTime()
        local closed = FQ_FOREIGN          -- (skill names are in the client's language)
        for i = 1, GetNumSkillLines() do
            local n, header, open = GetSkillLineInfo(i)
            if n and not header then skillCache[n] = true end
            if header and not open then closed = true end      -- a heading closed up hides what's under it
        end
        if closed or not next(skillCache) then skillCache = nil return true end
    end
    return skillCache[name] or false
end
local function notForMe(id)
    local cm = QUESTRIGHT_CLASSES and QUESTRIGHT_CLASSES[id]
    if cm and UnitClass then
        local _, _, ci = UnitClass("player")
        if ci and ci > 0 and math.floor(cm / 2 ^ (ci - 1)) % 2 == 0 then return true end
    end
    local rm = QUESTRIGHT_RACES and QUESTRIGHT_RACES[id]
    if rm and UnitRace then
        local _, _, ri = UnitRace("player")
        local bit = ri and (ri == 95 and 32 or ri == 96 and 33 or ri >= 1 and ri <= 8 and ri - 1)      -- (95, 96: the Skyborne)
        if bit and math.floor(rm / 2 ^ bit) % 2 == 0 then return true end
    end
    local sk = QUESTRIGHT_SKILLS and QUESTRIGHT_SKILLS[id]
    if sk and not hasSkill(sk) then return true end
    return false
end
FQ_NotForMe = notForMe
-- do several quests have this name?
function FQ_SharedName(title)
    local a = idsForName(title)
    return (a and #a or 0) > 1
end
local plainName
function FQ_KnownQuest(id) return (D and D[id]) and true or false end
-- over for you: turned in, or ruled out by one you did instead, or not for your side or class
local function gone(id)
    if turnedIn(id) then return true end
    local r = D and D[id]
    if r and r[4] and r[4] ~= "" and r[4] ~= myFac() then return true end
    if notForMe(id) then return true end
    local ex = QUESTRIGHT_EXCLUSIVE and QUESTRIGHT_EXCLUSIVE[id]
    if ex then
        for x in ex:gmatch("%d+") do
            x = tonumber(x)
            if turnedIn(x) then return true end
            for i = 1, FQ_LogCount() do if select(5, logInfo(i)) == x then return true end end
        end
    end
    return false
end
FQ_QuestGone = gone
-- a name is done when every quest of that name you could take is
function FQ_AllDone(title)
    if not FQ_SharedName(title) then return true end
    local any = false
    for _, list in ipairs({ idsForName(title) or {} }) do
        for _, id in ipairs(list) do
            if not gone(id) then return false end
            any = any or turnedIn(id)
        end
    end
    return any
end
function FQ_MarkDone(title, id, all)
    db.doneIds = db.doneIds or {}
    if type(id) == "number" then db.doneIds[id] = true end
    if all then
        for _, list in ipairs({ idsForName(title) or {} }) do
            for _, i in ipairs(list) do db.doneIds[i] = true end
        end
    end
    if all or FQ_AllDone(title) then db.done[title] = true end
end
function FQ_MarkUndone(title)
    db.done[title] = nil
    for _, list in ipairs({ idsForName(title) or {} }) do
        for _, i in ipairs(list) do if db.doneIds then db.doneIds[i] = nil end end
    end
end
function plainName(n) return n and tostring(n):gsub('"', ""):lower() or nil end
-- the reason a pickup can't be taken now: nil = it can; "done" = you've turned it in
local offeredNow = {}      -- title -> when a quest giver offered it (this session)
function FQ_PickupBlocked(title, npc, qid)
    if not (db and title) then return nil end
    if qid and not (D and D[qid]) then qid = nil end
    if qid then
        if FQ_StepState({ key = title, qid = qid }) then return nil end
        if gone(qid) then return "done" end
        if db.notOffered and db.notOffered[title] then return "not offered" end
        if offeredNow[qid] and GetTime() - offeredNow[qid] < 1800 then return nil end
        return FQ_LockedById(qid)
    end
    if FQ_QuestState(title) then return nil end
    if db.notOffered and db.notOffered[title] then return "not offered" end
    if offeredNow[title] and GetTime() - offeredNow[title] < 1800 and not db.done[title] then
        -- (unless you've since done it, or taken the one that rules it out)
        local over
        for _, list in ipairs({ idsForName(title) or {} }) do
            for _, id in ipairs(list) do if gone(id) then over = over ~= false else over = false end end
        end
        return over and "done" or nil
    end
    local ids = idsForName(title)
    if ids then
        -- several quests can share a name (part 1 and 2): blocked only if every one you
        -- haven't turned in yet is
        local need, left = nil, false
        for _, id in ipairs(ids) do
            if not gone(id) then
                left = true
                local n = FQ_LockedById(id)
                if not n then return nil end
                need = need or n
            end
        end
        if not left then return "done" end
        return need
    end
    return nil
end
function FQ_QuestLocked(title)
    local b = FQ_PickupBlocked(title)
    if b == "done" or b == "not offered" then return nil end
    return b
end
-- Take the pickups you can't do yet out of the route (from the current step on) and keep
-- them aside; put back the ones that can be done now.
local function setAside(r, st, why, follow)
    r.locked = r.locked or {}
    for _, e in ipairs(r.locked) do if e.key == st.key and e.qid == st.qid then return end end
    r.locked[#r.locked + 1] = { map = st.map, x = st.x, y = st.y, key = st.key, stage = 1, title = st.title, npc = st.npc,
                                level = st.level, why = why, follow = follow, gi = st.gi, qid = st.qid }
end
-- a held-back quest's later steps (do, turn in) in a guide: set aside with it, back with it
local function takeFollow(r, from, key, qid)
    local out, j = {}, from
    while j <= #r do
        local s2 = r[j]
        if s2.key == key and s2.qid == qid and s2.stage == 1 then break end      -- (the next part)
        if s2.key == key and s2.qid == qid and (s2.stage == 2 or s2.stage == 3) then
            out[#out + 1] = table.remove(r, j)
        else
            j = j + 1
        end
    end
    return #out > 0 and out or nil
end
function FQ_RememberLocked(step, need) if db.route then setAside(db.route, step, need) end end
local sweepT = 0
function FQ_SweepRoute(force)
    if not db or (FQ_TeamMirroring and FQ_TeamMirroring()) then return end
    local r = db.route
    if not r or routeIndex < 1 or routeIndex > #r then return end
    if not force and GetTime() - sweepT < 1 then return end
    sweepT = GetTime()
    local i, removedCurrent = routeIndex, false
    -- In a guide, a follow-up's pick-up comes right after the turn-in that unlocks it, and a
    -- quest a level or two above you comes once you've levelled: leave those where they are
    -- (setting them aside would bring them back out of order); only the step you're on is
    -- set aside if it's still blocked.
    local function unlocksBefore(idx, why)
        if idx <= routeIndex or type(why) ~= "string" then return false end
        local lvl = why:match("^level (%d+)$")
        if lvl then return tonumber(lvl) <= (UnitLevel("player") or 1) + 3 end
        if why == "done" or why == "not offered" or why == "faction" then return false end
        for j = routeIndex, idx - 1 do
            local s2 = r[j]
            if s2.key == why and s2.stage == 3 then return true end
        end
        return false
    end
    FQ_HoldLog(true)
    while i <= #r do
        local st = r[i]
        local why = st.stage == 1 and st.key and not st.entrance and FQ_PickupBlocked(st.key, st.npc, st.qid)
        if why and unlocksBefore(i, why) then why = nil end
        if why then
            table.remove(r, i)
            local follow = takeFollow(r, i, st.key, st.qid)
            if why ~= "done" then setAside(r, st, why, follow) end
            if i == routeIndex then removedCurrent = true end
        else
            i = i + 1
        end
    end
    FQ_HoldLog(false)
    if removedCurrent then
        routeIndex = routeIndex - 1
        nextInRoute()
    end
end
function FQ_RestoreUnlocked(atEnd)      -- atEnd: called for the end of the route: only add them there
    local r = db and db.route
    local lk = r and r.locked
    if not lk or #lk == 0 or routeIndex < 1 then return end
    local back = {}
    for i = #lk, 1, -1 do
        local st = lk[i]
        local why = FQ_PickupBlocked(st.key, st.npc, st.qid)
        if not why or why == "done" then
            table.remove(lk, i)
            if not why and not FQ_StepState(st) then
                local step = { map = st.map, x = st.x, y = st.y, key = st.key, stage = 1, title = st.title, npc = st.npc, level = st.level, gi = st.gi, qid = st.qid }
                local yards = FQ_Yards(step)
                local at
                if atEnd then
                    at = #r + 1
                    table.insert(r, at, step)
                elseif yards and yards < 250 then
                    -- right here (often the NPC you just turned in to): do it next
                    at = routeIndex
                    table.insert(r, at, step)
                else
                    at = math.min(routeIndex + 1, #r + 1)
                    table.insert(r, at, step)
                end
                for k, f in ipairs(st.follow or {}) do table.insert(r, at + k, f) end
                if at == routeIndex and not atEnd then
                    routeIndex = routeIndex - 1
                    nextInRoute()
                end
                if st.why ~= "not offered" then back[#back + 1] = "'" .. st.key .. "'" end
            end
        end
    end
    if #back > 0 then say("Now offered to you: " .. table.concat(back, ", ") .. ". Added to your route.") end
end

---------------------------------------------------------------------------
-- The guide's last hand-in gave you a level: quests that waited for it carry the guide on.
---------------------------------------------------------------------------
function FQ_CarryOnAfterLevel()
    local j = FQ_JustFinished
    if not (j and db and db.route == j.route and routeIndex == 0 and GetTime() - j.at < 5) then return end
    FQ_JustFinished = nil
    local n = #j.route
    if n == 0 then return end
    routeIndex = n
    FQ_RestoreUnlocked(true)
    if #j.route > n then
        db.activeGuide = db.activeGuide or j.guide
        nextInRoute()
    else
        routeIndex = 0
    end
end

---------------------------------------------------------------------------
-- What the quest giver really offers (gossip / greeting window). If the data said a quest
-- was there but the NPC doesn't offer it, it's set aside quietly until the NPC offers it,
-- you turn a quest in to that NPC, or you level up.
---------------------------------------------------------------------------
local function offeredByNpc(event)
    local set, ok = {}, false
    if event == "QUEST_GREETING" then
        if GetNumAvailableQuests then
            ok = true
            for i = 1, GetNumAvailableQuests() or 0 do local t = greetTitle(i); if t then set[t] = true end end
        end
    else
        local G = C_GossipInfo
        if G and G.GetAvailableQuests then
            ok = true
            for _, q in ipairs(G.GetAvailableQuests() or {}) do if q.title then set[FQ_EnTitle(q.questID, q.title)] = true end if q.questID then set[q.questID] = true end end
        elseif GetGossipAvailableQuests then
            ok = true
            for _, v in ipairs({ GetGossipAvailableQuests() }) do if type(v) == "string" then set[v] = true end end
        end
    end
    return ok and set or nil
end
local function stepNpc(st)
    local n = st.npc
    if not n and db.learned[st.key] and db.learned[st.key].pickup then n = db.learned[st.key].pickup.npc end
    return plainName(n)
end
function FQ_NpcOffers(npc, set)
    if not (db and npc and set) then return end
    npc = plainName(npc)
    db.notOffered = db.notOffered or {}
    for k in pairs(db.notOffered) do if set[k] then db.notOffered[k] = nil end end   -- offered now
    for k in pairs(set) do offeredNow[k] = GetTime() end
    local r = db.route
    if r and routeIndex >= 1 and not (FQ_TeamMirroring and FQ_TeamMirroring()) then
        for i = routeIndex, #r do
            local st = r[i]
            if st.stage == 1 and st.key and not st.entrance and not set[st.key] and not FQ_QuestState(st.key)
                and not db.done[st.key] and stepNpc(st) == npc and not FQ_PickupBlocked(st.key, st.npc, st.qid) then
                db.notOffered[st.key] = { npc = st.npc or npc, t = time and time() or 0 }
            end
        end
    end
    FQ_RestoreUnlocked()
    FQ_SweepRoute(true)
    if FQ_GuideRefresh then FQ_GuideRefresh() end
end
-- try again: after a turn-in to that NPC (follow-ups unlock), or a level up
local function retry(npc)
    if not (db and db.notOffered) then return end
    npc = plainName(npc)
    for k, e in pairs(db.notOffered) do
        if not npc or plainName(e.npc) == npc then db.notOffered[k] = nil end
    end
end
local asker = CreateFrame("Frame")
for _, e in ipairs({ "GOSSIP_SHOW", "QUEST_GREETING", "QUEST_COMPLETE", "QUEST_TURNED_IN", "PLAYER_LEVEL_UP" }) do
    pcall(asker.RegisterEvent, asker, e)
end
local turnNpc
asker:SetScript("OnEvent", function(_, event)
    if not db then return end
    if event == "GOSSIP_SHOW" or event == "QUEST_GREETING" then
        if UnitIsPlayer and UnitIsPlayer("npc") then return end
        local npc = UnitName and UnitName("npc")
        local set = npc and offeredByNpc(event)
        if set then FQ_NpcOffers(npc, set) end
    elseif event == "QUEST_COMPLETE" then
        turnNpc = UnitName and UnitName("npc")
    elseif event == "QUEST_TURNED_IN" then
        if turnNpc then retry(turnNpc) end
        turnNpc = nil
    elseif event == "PLAYER_LEVEL_UP" then
        retry(nil)
        if C_Timer then C_Timer.After(0.5, FQ_CarryOnAfterLevel) end
    end
end)

---------------------------------------------------------------------------
-- Point the arrow at a quest (also used by clicking a quest in the quest log): its step in
-- your route if it has one, else its turn-in (complete) or nearest objective spot.
---------------------------------------------------------------------------
local pointed
function FQ_PointedQuest() return pointed end
function FQ_PointAtQuest(title, quiet)
    if not (db and title) then return false end
    if FQ_TeamMirroring and FQ_TeamMirroring() then
        if not quiet then say("You're following " .. (FQ_TeamMirrorName() or "the leader") .. "'s route, so the guide stays on their step.") end
        return false
    end
    local have = FQ_QuestState(title)
    for i, s in ipairs(db.route or {}) do
        if s.key == title and not s.entrance and not (s.qid and have and not FQ_StepState(s)) then
            if i ~= routeIndex then
                FQ_SetRouteIndex(i)
                if not quiet then say(string.format("Guide: step %d, %s.", i, title)) end
            end
            pointed = nil
            if FQ_GuideRefresh then FQ_GuideRefresh() end
            return true
        end
    end
    local inLog, complete = FQ_QuestState(title)
    local r = questRow(title)
    local L = db.learned and db.learned[title]
    local qid = FQ_SharedName(title) and FQ_LogQuestID(title) or nil
    if qid and not FQ_KnownQuest(qid) then qid = nil end
    if qid then L = nil end            -- (learned places can be another part's)
    local wp, what
    local function pt(str)
        for m, x, y in (str or ""):gmatch("(%d+):(%d+):(%d+)") do return { map = tonumber(m), x = tonumber(x) / 1000, y = tonumber(y) / 1000 } end
    end
    if complete then
        local t = (L and L.turnin) or (r and pt(r[8]))
        if t then wp, what = { map = t.map, x = t.x, y = t.y, title = title .. " (turn in)", key = title, stage = 3, qid = qid }, "turn-in" end
    elseif inLog then
        local spot = FQ_ObjectiveTarget({ stage = 2, key = title, qid = qid })
        local o = spot or (L and L.objective) or (r and pt(r[10]))
        if o then wp, what = { map = o.map, x = o.x, y = o.y, title = title, key = title, stage = 2, qid = qid }, spot and (spot.objective .. " spot") or "objective" end
    end
    if not wp then
        if not quiet then say("No known location for '" .. title .. "' yet.") end
        return false
    end
    FQ_Detour(wp, what, title)
    return true
end
-- Go somewhere off the route (a quest from the log, a map pin) and keep the route to come back to.
function FQ_Detour(wp, what, title)
    pointed = { title = title or wp.title or "your map pin", what = what, wp = wp,
                resume = routeIndex > 0 and routeIndex or (pointed and pointed.resume) }
    FQ_SetActive(wp)
    if FQ_GuideRefresh then FQ_GuideRefresh() end
end
-- the detour's target went away (map pin removed): back to the route, if there was one
function FQ_EndDetour(wp)
    if pointed and pointed.wp == wp and pointed.resume and db.route and db.route[pointed.resume] then
        FQ_ResumeRoute()
        return true
    end
    return false
end
function FQ_ResumeRoute()
    local r = pointed and pointed.resume
    pointed = nil
    r = r or db.routeAt
    if r and db.route and db.route[r] then FQ_SetRouteIndex(r) elseif db.route and #db.route > 0 then FQ_SetRouteIndex(1) end
    if FQ_CheckProgress then FQ_CheckProgress() end
    if FQ_GuideRefresh then FQ_GuideRefresh() end
end

-- clicks in the game's quest log (plain left-click; Shift/Ctrl/Alt-clicks keep their usual job)
local function onLogClick(_, button)
    if not db or db.logClick == false then return end
    if button and button ~= "LeftButton" then return end
    if IsModifierKeyDown and IsModifierKeyDown() then return end
    local i = GetQuestLogSelection and GetQuestLogSelection()
    if not i or i < 1 then return end
    local title, _, isHeader = logInfo(i)
    if title and not isHeader then FQ_PointAtQuest(title) end
end
FQ_QuestLogClick = onLogClick
if hooksecurefunc and QuestLogTitleButton_OnClick then
    hooksecurefunc("QuestLogTitleButton_OnClick", onLogClick)
end
end

---------------------------------------------------------------------------
-- Session summary: what you got done this session (/fq summary), and a line about last
-- session when you log back in.
---------------------------------------------------------------------------
do
local sess
local function newSession()
    sess = { start = GetTime(), level = UnitLevel and UnitLevel("player") or 0, turned = {}, accepted = 0, steps = 0, xp = 0, money = 0 }
end
newSession()
function FQ_SessionStep(n) sess.steps = sess.steps + (n or 1) end
local function money(c)
    c = math.floor(c or 0)
    local g, s, cc = math.floor(c / 10000), math.floor(c / 100) % 100, c % 100
    local out = {}
    if g > 0 then out[#out + 1] = g .. "g" end
    if s > 0 then out[#out + 1] = s .. "s" end
    if cc > 0 or #out == 0 then out[#out + 1] = cc .. "c" end
    return table.concat(out, " ")
end
local function dur(sec)
    sec = math.floor(sec or 0)
    local h, m = math.floor(sec / 3600), math.floor(sec / 60) % 60
    return h > 0 and string.format("%dh %02dm", h, m) or string.format("%dm", m)
end
local function snapshot()
    return { secs = GetTime() - sess.start, from = sess.level, to = UnitLevel and UnitLevel("player") or sess.level, turned = #sess.turned,
             accepted = sess.accepted, steps = sess.steps, xp = sess.xp, money = sess.money, at = time and time() or 0 }
end
local function line(s)
    local parts = { string.format("%d quest%s turned in", s.turned, s.turned == 1 and "" or "s") }
    parts[#parts + 1] = s.accepted .. " accepted"
    if s.to ~= s.from then parts[#parts + 1] = string.format("level %d to %d", s.from, s.to) end
    parts[#parts + 1] = s.steps .. " guide step" .. (s.steps == 1 and "" or "s") .. " done"
    if (s.xp or 0) > 0 or (s.money or 0) > 0 then
        parts[#parts + 1] = string.format("%s XP and %s from quests", tostring(s.xp), money(s.money))
    end
    return table.concat(parts, ", ")
end
function FQ_SessionSummary()
    local s = snapshot()
    local out = { "This session (" .. dur(s.secs) .. "): " .. line(s) .. "." }
    if #sess.turned > 0 then
        local names = {}
        for i = math.max(1, #sess.turned - 9), #sess.turned do names[#names + 1] = sess.turned[i] end
        out[#out + 1] = (#sess.turned > 10 and "Last 10 turned in: " or "Turned in: ") .. table.concat(names, ", ") .. "."
    end
    return out
end
function handlers.summary()
    for _, l in ipairs(FQ_SessionSummary()) do say(l) end
end
handlers.session = handlers.summary

local ss = CreateFrame("Frame")
pcall(ss.RegisterEvent, ss, "QUEST_TURNED_IN")
ss:RegisterEvent("QUEST_ACCEPTED")
ss:RegisterEvent("PLAYER_ENTERING_WORLD")
ss:RegisterEvent("PLAYER_LOGOUT")
ss:SetScript("OnEvent", function(_, event, a1, a2, a3)
    if event == "QUEST_TURNED_IN" then
        local r = QUESTRIGHT_DATA and QUESTRIGHT_DATA[a1]
        sess.turned[#sess.turned + 1] = (r and r[1]) or lastTurnin or ("quest " .. tostring(a1))
        sess.xp = sess.xp + (tonumber(a2) or 0)
        sess.money = sess.money + (tonumber(a3) or 0)
    elseif event == "QUEST_ACCEPTED" then
        sess.accepted = sess.accepted + 1
    elseif event == "PLAYER_LOGOUT" then
        if db and (#sess.turned > 0 or sess.steps > 0 or sess.accepted > 0) then db.lastSession = snapshot() end
        if db then
            local _, i = FQ_RouteSnapshot()
            if i > 0 then db.routeAt = i end
            db.routeOn, db.guideOpen, db.hadQuests = i > 0, FQ_GuideShown() and true or false, FQ_LogRead()
        end
    elseif event == "PLAYER_ENTERING_WORLD" and a1 then   -- first login (not a /reload)
        newSession()
        local s = db and db.lastSession
        if s and db.sessionSummary ~= false and C_Timer then
            C_Timer.After(6, function()
                say("Last session (" .. dur(s.secs) .. "): " .. line(s) .. ". Type /fq summary any time for this one.")
            end)
        end
    end
end)
end
function handlers.point(args)
    args = (args or ""):gsub("^%s+", ""):gsub("%s+$", "")
    if args == "" then say("Usage: /fq point <quest name>") return end
    local hit
    for i = 1, logCount() do
        local t, _, isHeader = logInfo(i)
        if not isHeader and t and t:lower():find(args:lower(), 1, true) then hit = t break end
    end
    if not hit then say("No quest in your log matches '" .. args .. "'.") return end
    FQ_PointAtQuest(hit)
end

---------------------------------------------------------------------------
-- How you quest: Solo or Co-op. One clear choice, per character.
--   Solo:  your own route at your own pace; your party's guides are ignored.
--   Co-op: one team leader's guide for the whole party (Team window: share, follow,
--          progress, auto-share of the leader's quests).
---------------------------------------------------------------------------
function FQ_QuestMode()
    return (db and db.teamFollow == false) and "solo" or "coop"
end
function FQ_SetQuestMode(mode, quiet)
    if not db then return end
    db.modeChosen = true
    if mode == "solo" then
        local was = db.teamFollow ~= false
        db.teamFollow = false
        if was and not quiet then say("Solo questing: your own route. Your party's guides are ignored.") end
        if was and quiet then say("Solo questing.") end
    else
        db.teamFollow = true
        if FQ_TeamFollow and IsInGroup and IsInGroup() then FQ_TeamFollow() end
        if not quiet then say("Co-op questing: you follow your team leader's guide. Open the Co-op button to share yours or see your party.") end
        if quiet then say("Co-op questing.") end
    end
    if FQ_RefreshTeam then FQ_RefreshTeam() end
    if FQ_PickerRefresh then FQ_PickerRefresh() end
    if FQ_GuideRefresh then FQ_GuideRefresh() end
end

local mp = makePanel("ForeverQuestingMode", 360, 276)
mp:SetPoint("CENTER", 0, 60)
mp:SetFrameStrata("DIALOG")
mp:Hide()
local mTitle = mkText(mp, "GameFontNormalLarge", 320)
mTitle:SetPoint("TOPLEFT", 14, -14)
mTitle:SetText("How will you quest?")
local function modeRow(y, label, desc, mode)
    local b = mkButton(mp, label, 150, 28)
    b:SetPoint("TOPLEFT", 14, y)
    local cur = mkText(mp, "GameFontNormalSmall", 160)
    cur:SetPoint("LEFT", b, "RIGHT", 10, 0)
    local d = mkText(mp, "GameFontHighlightSmall", 330)
    d:SetPoint("TOPLEFT", 16, y - 32)
    d:SetText(desc)
    b:SetScript("OnClick", function()
        FQ_SetQuestMode(mode)
        mp:Hide()
        if mode == "coop" then
            if FQ_ToggleTeam and not (_G.ForeverQuestingTeam and _G.ForeverQuestingTeam:IsShown()) then FQ_ToggleTeam() end
        elseif not db.area and not db.seenWizard then
            FQ_OpenPicker()
        end
        if not db.seenWizard and mode == "coop" and not (IsInGroup and IsInGroup()) then FQ_OpenPicker() end
    end)
    return cur
end
local soloCur = modeRow(-48, "Solo questing",
    "Your own route at your own pace. QUESTright plans from your quest log and your chosen area. Your party's guides are ignored (you can still group up).", "solo")
local coopCur = modeRow(-140, "Co-op questing",
    "Quest together with your party. One team leader shares their guide and everyone follows the same steps; the leader's quests are shared and you see each other's progress. Tip: Settings can add group and dungeon quests.", "coop")
local mNote = mkText(mp, "GameFontDisableSmall", 330)
mNote:SetPoint("BOTTOMLEFT", 14, 12)
mNote:SetText("Change it any time: the Solo / Co-op button in the guide, or Settings.")
mp:SetScript("OnShow", function()
    local m = db and db.modeChosen and FQ_QuestMode()
    soloCur:SetText(m == "solo" and "|cff55ff55< you quest like this|r" or "")
    coopCur:SetText(m == "coop" and "|cff55ff55< you quest like this|r" or "")
end)
function FQ_OpenModes() mp:Show() end
function handlers.mode(args)
    args = (args or ""):lower()
    if args:find("solo") then FQ_SetQuestMode("solo")
    elseif args:find("co") then FQ_SetQuestMode("coop")
    else FQ_OpenModes() end
end

---------------------------------------------------------------------------
-- Quest log clean up: quests you don't need any more (gray ones that give little or no XP,
-- failed ones, and in solo questing group quests), to abandon in one go. The guide shows a
-- "Clean up log" button only when there's something to clean up.
---------------------------------------------------------------------------
do
local function greenRange(lvl)
    if GetQuestGreenRange then
        local ok, g = pcall(GetQuestGreenRange)
        if ok and type(g) == "number" and g > 0 then return g end
    end
    return lvl < 10 and 5 or lvl < 20 and 6 or lvl < 30 and 7 or lvl < 40 and 8 or 9
end

-- title, level, isHeader, isComplete, isFailed, suggestedGroup, questID for log entry i
local function entry(i)
    if QL and QL.GetInfo then
        local q = QL.GetInfo(i)
        if not q then return end
        local _, _, _, complete = logInfo(i)
        local failed = q.questID and QL.IsFailed and QL.IsFailed(q.questID) or false
        return FQ_EnTitle(q.questID, q.title), q.level, q.isHeader, complete, failed, q.suggestedGroup, q.questID
    end
    if GetQuestLogTitle then
        local t, lvl, group, isHeader, _, isComplete, _, questID = GetQuestLogTitle(i)
        return FQ_EnTitle(questID, t), lvl, isHeader and true or false, isComplete == 1 or isComplete == true, isComplete == -1, tonumber(group), questID
    end
end

-- { title, level, why, tick } for each quest in your log you don't need; tick = picked by default
function FQ_CleanupList(all)
    local out, me = {}, UnitLevel("player") or 1
    local solo = FQ_QuestMode and FQ_QuestMode() == "solo"
    for i = 1, logCount() do
        local t, lvl, header, complete, failed, group, id = entry(i)
        if t and not header then
            if failed then
                out[#out + 1] = { title = t, level = lvl, why = "failed", tick = true }
            elseif not complete and lvl and lvl > 0 and me - lvl > greenRange(me) then
                out[#out + 1] = { title = t, level = lvl, why = "gray: little or no XP", tick = true }
            elseif not complete and solo then
                local tag = FQ_QuestTag and FQ_QuestTag(id, t)
                if tag == "D" and db.inclDungeon ~= true then
                    out[#out + 1] = { title = t, level = lvl, why = "dungeon quest", tick = false }
                elseif tag == "R" then
                    out[#out + 1] = { title = t, level = lvl, why = "raid quest", tick = false }
                elseif db.inclGroup ~= true and ((group and group > 1) or tag == "G") then
                    out[#out + 1] = { title = t, level = lvl, why = (group and group > 1) and ("group quest (" .. group .. " players)") or "group quest (elite)", tick = false }
                end
            end
            -- "Show all my quests": the rest too (not ticked)
            if all and not (out[#out] and out[#out].title == t) then
                out[#out + 1] = { title = t, level = lvl, why = complete and "ready to turn in" or nil, tick = false }
            end
        end
    end
    return out
end
function FQ_CleanupCount() return #FQ_CleanupList() end

local function abandon(title)
    for i = 1, logCount() do
        local t, _, header, _, id = logInfo(i)
        if t == title and not header then
            if QL and QL.SetSelectedQuest and QL.SetAbandonQuest and QL.AbandonQuest and id then
                QL.SetSelectedQuest(id); QL.SetAbandonQuest(); QL.AbandonQuest()
                return true
            elseif SelectQuestLogEntry and SetAbandonQuest and AbandonQuest then
                SelectQuestLogEntry(i); SetAbandonQuest(); AbandonQuest()
                return true
            end
        end
    end
end

local cp = makePanel("ForeverQuestingCleanup", 360, 140)
cp:SetPoint("CENTER", 0, 60)
cp:SetFrameStrata("DIALOG")
local cTitle = mkText(cp, "GameFontNormalLarge", 320)
cTitle:SetPoint("TOPLEFT", 14, -14)
cTitle:SetText("Clean up your quest log")
local cSub = mkText(cp, "GameFontHighlightSmall", 330)
cSub:SetPoint("TOPLEFT", 14, -38)
local rows, ticked, list = {}, {}, {}
local showAll = false
local allChk = CreateFrame("CheckButton", nil, cp, "UICheckButtonTemplate")
allChk:SetSize(22, 22)
allChk:SetPoint("TOPLEFT", 12, -64)
local allLbl = mkText(cp, "GameFontNormalSmall", 280)
allLbl:SetPoint("LEFT", allChk, "RIGHT", 2, 0)
allLbl:SetText("Show all my quests")
local go = mkButton(cp, "Abandon", 150, 24)
local selAll = mkButton(cp, "Select all", 90, 24)
local cancel = mkButton(cp, "Close", 70, 24)
cp.go, cp.cancel, cp.selAll, cp.allChk = go, cancel, selAll, allChk
cancel:SetScript("OnClick", function() cp:Hide() end)
local function countTicked() local n = 0 for _, e in ipairs(list) do if ticked[e.title] then n = n + 1 end end return n end
local function setGo()
    local n = countTicked()
    go.confirm = nil
    selAll:SetText((#list > 0 and n == #list) and "Select none" or "Select all")
    go:SetText(n > 0 and ("Abandon " .. n .. (n == 1 and " quest" or " quests")) or "Abandon")
    if n > 0 then go:Enable() else go:Disable() end
end
local function refresh()
    list = FQ_CleanupList(showAll)
    allChk:SetChecked(showAll)
    local keep = {}
    for _, e in ipairs(list) do
        if ticked[e.title] == nil then keep[e.title] = e.tick else keep[e.title] = ticked[e.title] end
    end
    ticked = keep
    cSub:SetText(#list > 0 and "Tick the quests to get rid of. Abandoned quests leave your log for good (you can pick them up again later)."
        or (showAll and "Your quest log is empty." or "Nothing to clean up: every quest in your log is still worth doing."))
    local y = -90
    for i, e in ipairs(list) do
        local r = rows[i]
        if not r then
            r = CreateFrame("CheckButton", nil, cp, "UICheckButtonTemplate")
            r:SetSize(22, 22)
            r.label = mkText(cp, "GameFontHighlightSmall", 296)
            r.label:SetWordWrap(false)
            r.label:SetPoint("LEFT", r, "RIGHT", 2, 0)
            r:SetScript("OnClick", function(self) ticked[self.title] = self:GetChecked() and true or false; setGo() end)
            rows[i] = r
        end
        r.title = e.title
        r:ClearAllPoints(); r:SetPoint("TOPLEFT", 12, y)
        r:SetChecked(ticked[e.title] and true or false)
        r.label:SetText(("|cff9d9d9d[%s]|r %s"):format(tostring(e.level or "?"), e.title) .. (e.why and ("  |cffaaaaaa- " .. e.why .. "|r") or ""))
        r:Show(); r.label:Show()
        y = y - 22
    end
    for i = #list + 1, #rows do rows[i]:Hide(); rows[i].label:Hide() end
    go:ClearAllPoints(); go:SetPoint("TOPLEFT", 14, y - 10)
    selAll:ClearAllPoints(); selAll:SetPoint("LEFT", go, "RIGHT", 6, 0)
    cancel:ClearAllPoints(); cancel:SetPoint("LEFT", selAll, "RIGHT", 6, 0)
    if #list > 0 then go:Show(); selAll:Show() else go:Hide(); selAll:Hide() end
    if #list == 0 then cancel:ClearAllPoints(); cancel:SetPoint("TOPLEFT", 14, y - 10) end
    cp:SetHeight(-y + 46)
    setGo()
end
FQ_CleanupRefresh = function() if cp:IsShown() then refresh() end end
allChk:SetScript("OnClick", function(self) showAll = self:GetChecked() and true or false; refresh() end)
selAll:SetScript("OnClick", function()
    -- ticks every quest listed, or clears them all when they're all ticked
    local every = countTicked() == #list
    for _, e in ipairs(list) do ticked[e.title] = not every end
    for _, r in ipairs(rows) do if r:IsShown() then r:SetChecked(not every) end end
    setGo()
end)
cp:SetScript("OnShow", refresh)
go:SetScript("OnClick", function(self)
    if not self.confirm then
        -- a second click confirms, so one stray click never abandons anything
        self.confirm = true
        self:SetText("Click again to abandon")
        if C_Timer then C_Timer.After(4, function() if self.confirm then setGo() end end) end
        return
    end
    local gone = {}
    for _, e in ipairs(list) do
        if ticked[e.title] and abandon(e.title) then gone[#gone + 1] = e.title; ticked[e.title] = nil end
    end
    if #gone > 0 then say("Abandoned: " .. table.concat(gone, ", ")) end
    if C_Timer then C_Timer.After(0.5, function() FQ_CleanupRefresh(); if FQ_GuideRefresh then FQ_GuideRefresh() end end) end
    cp:Hide()
end)
function FQ_OpenCleanup(all)
    if all ~= nil then showAll = all and true or false end
    if cp:IsShown() then refresh() else cp:Show() end
end
handlers.cleanup = function(args) FQ_OpenCleanup((args or ""):lower():find("all") and true or nil) end
handlers.clean = handlers.cleanup

-- the guide's button: only shown when there's something to clean up
local cb = mkButton(guide, "Clean up log", 140, 22)
guide.cleanBtn = cb
cb:Hide()
cb:SetScript("OnClick", function() FQ_OpenCleanup(false) end)
cb:SetScript("OnEnter", function(self)
    GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
    GameTooltip:SetText("Clean up your quest log", 1, 1, 1)
    for _, e in ipairs(FQ_CleanupList()) do GameTooltip:AddLine(e.title .. " - " .. e.why, 0.8, 0.8, 0.8) end
    GameTooltip:Show()
end)
cb:SetScript("OnLeave", function() GameTooltip:Hide() end)
local ev = CreateFrame("Frame")
ev:RegisterEvent("QUEST_LOG_UPDATE")
ev:RegisterEvent("PLAYER_LEVEL_UP")
local pending
ev:SetScript("OnEvent", function()
    if pending or not C_Timer then return end
    pending = true
    C_Timer.After(1, function()
        pending = nil
        local n = FQ_CleanupCount()
        if n ~= guide.cleanN then
            guide.cleanN = n
            if FQ_GuideRefresh then FQ_GuideRefresh() end
        end
        FQ_CleanupRefresh()
    end)
end)
end

-- /fq group on|off, /fq dungeons on|off: group (elite) and dungeon quests on your route
local function inclToggle(key, what)
    return function(args)
        args = (args or ""):lower()
        if args:find("off") then db[key] = nil
        elseif args:find("on") then db[key] = true
        else db[key] = (not db[key]) and true or nil end
        say(what .. (db[key] and "ON: they're suggested on your route." or "OFF: they're left out of your route."))
        if FQ_Replan and db.route and #db.route > 0 then FQ_Replan(true) end
        if FQ_GuideRefresh then FQ_GuideRefresh() end
    end
end
handlers.group = inclToggle("inclGroup", "Group quests (elite): ")
handlers.dungeons = inclToggle("inclDungeon", "Dungeon quests: ")
handlers.dungeon = handlers.dungeons
