-- Forever Questing: waypoints for questing on Classic-style clients.
-- Uses only C_Map APIs available in Classic Era and later clients.

local ADDON = "ForeverQuesting"
local PREFIX = "|cff33ccffFQ|r "
local ARRIVE_YARDS = 12

local db            -- saved variables
local active        -- currently targeted waypoint {map,x,y,title,questID}
local routeIndex = 0

local function say(msg) print(PREFIX .. msg) end

---------------------------------------------------------------------------
-- Position helpers
---------------------------------------------------------------------------
local function playerWorldPos()
    local map = C_Map.GetBestMapForUnit("player")
    if not map then return end
    local pos = C_Map.GetPlayerMapPosition(map, "player")
    if not pos then return end
    local _, world = C_Map.GetWorldPosFromMapPos(map, pos)
    return map, pos, world
end

local function waypointWorldPos(wp)
    local _, world = C_Map.GetWorldPosFromMapPos(wp.map, CreateVector2D(wp.x, wp.y))
    return world
end

-- Returns yards, angle-to-target (radians, 0 = north)
local function vectorToWaypoint(wp)
    local _, _, me = playerWorldPos()
    local target = waypointWorldPos(wp)
    if not me or not target then return end
    -- World coords: x grows north, y grows west.
    local dx, dy = target.x - me.x, target.y - me.y
    return math.sqrt(dx * dx + dy * dy), math.atan2(-dy, dx)
end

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

local function rotate(tex, angle)
    local c, s = math.cos(angle) / 2, math.sin(angle) / 2
    tex:SetTexCoord(
        0.5 - c + s, 0.5 - s - c,
        0.5 - c - s, 0.5 - s + c,
        0.5 + c + s, 0.5 + s - c,
        0.5 + c - s, 0.5 + s + c)
end

local function clearActive()
    active = nil
    arrow:Hide()
end

local function nextInRoute()
    local route = db.route
    if #route == 0 then clearActive() return false end
    routeIndex = routeIndex + 1
    if routeIndex > #route then
        routeIndex = 0
        clearActive()
        say("Route complete.")
        return false
    end
    active = route[routeIndex]
    arrow:Show()
    return true
end

arrow:SetScript("OnUpdate", function(self, elapsed)
    self.t = (self.t or 0) + elapsed
    if self.t < 0.03 or not active then return end
    self.t = 0
    local yards, angle = vectorToWaypoint(active)
    if not yards then
        self.dist:SetText("no path (other zone?)")
        return
    end
    local facing = GetPlayerFacing() or 0
    rotate(self.tex, angle - facing)
    self.title:SetText(active.title or "Waypoint")
    self.dist:SetText(string.format("%d yd", yards))
    if yards <= ARRIVE_YARDS then
        PlaySound(SOUNDKIT and SOUNDKIT.IG_QUEST_LIST_COMPLETE or 878)
        if routeIndex > 0 then
            if not nextInRoute() then return end
        else
            say("Arrived: " .. (active.title or "waypoint"))
            clearActive()
        end
    end
end)

---------------------------------------------------------------------------
-- Waypoint management
---------------------------------------------------------------------------
local function setActive(wp)
    routeIndex = 0
    active = wp
    arrow:Show()
    say(string.format("Heading to %s (%.1f, %.1f)", wp.title or "waypoint", wp.x * 100, wp.y * 100))
end

local function hereWaypoint(x, y, title)
    local map = C_Map.GetBestMapForUnit("player")
    if not map then say("Can't determine your zone.") return end
    return { map = map, x = x / 100, y = y / 100, title = title }
end

local function questLogIndexByQuery(q)
    local n = GetNumQuestLogEntries()
    local num = tonumber(q)
    for i = 1, n do
        local title, _, _, isHeader, _, _, _, questID = GetQuestLogTitle(i)
        if not isHeader then
            if (num and (num == questID or num == i)) or (not num and title and title:lower():find(q:lower(), 1, true)) then
                return i, title, questID
            end
        end
    end
end

---------------------------------------------------------------------------
-- Slash commands
---------------------------------------------------------------------------
local function usage()
    say("commands:")
    print("  /fq way <x> <y> [title]   waypoint in current zone (coords 0-100)")
    print("  /fq pin                   waypoint at your current position")
    print("  /fq quest <name|id> <x> <y>   link a waypoint to a quest, then go there")
    print("  /fq go <name|id>          head to a quest's saved waypoint")
    print("  /fq list                  show saved quest waypoints and route")
    print("  /fq add <x> <y> [title]   append a stop to your route")
    print("  /fq route / next / prev   start, advance or rewind the route")
    print("  /fq clearroute | clear    wipe the route | hide the arrow")
    print("  /fq reset                 reset arrow position")
end

local handlers = {}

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

function handlers.quest(args)
    local q, x, y = args:match("^(.-)%s+([%d%.]+)[%s,]+([%d%.]+)$")
    if not q or q == "" then usage() return end
    local idx, title, questID = questLogIndexByQuery(q)
    if not idx then say("No quest in your log matches '" .. q .. "'.") return end
    local wp = hereWaypoint(tonumber(x), tonumber(y), title)
    if not wp then return end
    wp.questID = questID
    db.quests[questID or title] = wp
    setActive(wp)
end

function handlers.go(args)
    local idx, title, questID = questLogIndexByQuery(args)
    local wp = idx and (db.quests[questID or title])
    if not wp then say("No saved waypoint for that quest. Use /fq quest.") return end
    setActive(wp)
end

function handlers.list()
    local any
    for _, wp in pairs(db.quests) do
        any = true
        print(string.format("  quest: %s  (%.1f, %.1f)", wp.title or "?", wp.x * 100, wp.y * 100))
    end
    for i, wp in ipairs(db.route) do
        any = true
        print(string.format("  route %d: %s  (%.1f, %.1f)", i, wp.title or "stop", wp.x * 100, wp.y * 100))
    end
    if not any then say("Nothing saved yet.") end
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

function handlers.next() if not nextInRoute() then say("No more stops.") end end

function handlers.prev()
    routeIndex = math.max(0, routeIndex - 2)
    if not nextInRoute() then say("No route.") end
end

function handlers.clearroute() db.route = {}; routeIndex = 0; clearActive(); say("Route cleared.") end
function handlers.clear() routeIndex = 0; clearActive() end

function handlers.reset()
    db.arrowPos = nil
    arrow:ClearAllPoints()
    arrow:SetPoint("TOP", UIParent, "TOP", 0, -140)
end

SLASH_FOREVERQUESTING1 = "/fq"
SLASH_FOREVERQUESTING2 = "/forever"
SlashCmdList.FOREVERQUESTING = function(msg)
    local cmd, rest = (msg or ""):match("^(%S*)%s*(.-)$")
    local fn = handlers[cmd:lower()]
    if fn then fn(rest) else usage() end
end

---------------------------------------------------------------------------
-- Init / events
---------------------------------------------------------------------------
local f = CreateFrame("Frame")
f:RegisterEvent("ADDON_LOADED")
f:RegisterEvent("QUEST_REMOVED")
f:SetScript("OnEvent", function(_, event, arg1)
    if event == "ADDON_LOADED" and arg1 == ADDON then
        ForeverQuestingDB = ForeverQuestingDB or {}
        db = ForeverQuestingDB
        db.quests = db.quests or {}
        db.route = db.route or {}
        if db.arrowPos then
            arrow:ClearAllPoints()
            arrow:SetPoint(db.arrowPos[1], UIParent, db.arrowPos[2], db.arrowPos[3], db.arrowPos[4])
        end
        say("loaded. Type /fq for commands.")
    elseif event == "QUEST_REMOVED" and db then
        -- Quest turned in or abandoned: drop its waypoint.
        db.quests[arg1] = nil
        if active and active.questID == arg1 then clearActive() end
    end
end)
