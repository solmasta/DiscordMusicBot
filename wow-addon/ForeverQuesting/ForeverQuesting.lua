-- Forever Questing: waypoints for questing on Classic-style clients.
-- Uses only C_Map APIs available in Classic Era and later clients.

local ADDON = "ForeverQuesting"
local PREFIX = "|cff33ccffFQ|r "
local ARRIVE_YARDS = 12

local db            -- saved variables
local active        -- currently targeted waypoint {map,x,y,title,questID}
local routeIndex = 0
local refreshHint   -- defined below; updates the hint text under the arrow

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
    local instance, world = C_Map.GetWorldPosFromMapPos(wp.map, CreateVector2D(wp.x, wp.y))
    return world, instance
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

arrow.hint = arrow:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
arrow.hint:SetPoint("TOP", arrow.dist, "BOTTOM", 0, -6)
arrow.hint:SetWidth(280)
arrow.hint:SetJustifyH("CENTER")
arrow.hint:SetTextColor(1, 0.9, 0.5)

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
    arrow.hint:SetText("")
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
    refreshHint()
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
    refreshHint()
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
-- Hints
-- Built from your quest log (objectives + progress), your own notes
-- (/fq hint) and other saved stops close to the current target.
---------------------------------------------------------------------------
local NEARBY_YARDS = 150

local function logObjectives(title)
    local lines = {}
    for i = 1, GetNumQuestLogEntries() do
        local t, _, _, isHeader = GetQuestLogTitle(i)
        if not isHeader and t == title then
            for o = 1, (GetNumQuestLeaderBoards(i) or 0) do
                local text, kind, finished = GetQuestLogLeaderBoard(o, i)
                if text then lines[#lines + 1] = { text = text, kind = kind, done = finished } end
            end
            return lines, true
        end
    end
    return lines, false
end

local function buildHintText(wp)
    if not wp or not wp.key then return wp and wp.title or "" end
    local out = {}
    local objs, inLog = logObjectives(wp.key)

    if wp.stage == 1 then
        out[#out + 1] = "Pick up here, then check your log for the objectives."
    elseif wp.stage == 3 then
        out[#out + 1] = inLog and "Turn in here. Make sure every objective is done first." or "Turn in here."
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

    local note = db.hints[wp.key]
    if note and note ~= "" then out[#out + 1] = "|cff66ccffNote:|r " .. note end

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
                    if math.sqrt(dx * dx + dy * dy) <= NEARBY_YARDS then
                        near[#near + 1] = other.key .. " (" .. STAGE_NAME[other.stage] .. ")"
                    end
                end
            end
        end
        if #near > 0 then out[#out + 1] = "Also nearby: " .. table.concat(near, ", ") end
    end
    return table.concat(out, "\n")
end

function refreshHint()
    arrow.hint:SetText(active and buildHintText(active) or "")
end

---------------------------------------------------------------------------
-- Slash commands
---------------------------------------------------------------------------
local function usage()
    say("commands:")
    print("  /fq way <x> <y> [title]   waypoint in current zone (coords 0-100)")
    print("  /fq pin                   waypoint at your current position")
    print("  /fq stop <pickup|do|turnin> <quest> <x> <y>   save a quest stop")
    print("  /fq quest <quest> <x> <y> shortcut for a 'do' stop, then go there")
    print("  /fq plan                  build the optimal order for all saved stops")
    print("  /fq go <quest>            head to a quest's saved stop")
    print("  /fq list                  show saved quest waypoints and route")
    print("  /fq add <x> <y> [title]   append a stop to your route")
    print("  /fq route / next / prev   start, advance or rewind the route")
    print("  /fq clearroute | clear    wipe the route | hide the arrow")
    print("  /fq hint <quest> | <note> save your own tip;  /fq hint <quest> shows hints")
    print("  /fq forget <quest>        remove a quest's saved stops")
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

local STAGES = { pickup = 1, ["do"] = 2, turnin = 3 }
local STAGE_NAME = { "pickup", "do", "turn-in" }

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

local function dist(a, b)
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
    for i = 1, GetNumQuestLogEntries() do
        local t, _, _, isHeader, _, isComplete = GetQuestLogTitle(i)
        if not isHeader and t == title then
            return true, (isComplete and isComplete ~= 0)
        end
    end
    return false, false
end

local function buildPlan()
    local map, _, me = playerWorldPos()
    if not map then return nil, "Can't determine your position." end
    local instance = C_Map.GetWorldPosFromMapPos(map, C_Map.GetPlayerMapPosition(map, "player"))
    local start = { wx = me.x, wy = me.y, instance = instance }

    -- Relevant stops: skip pickups already done and objectives already complete.
    local stops, needs = {}, {}
    for _, wp in ipairs(db.stops) do
        local inLog, complete = questState(wp.key)
        local skip = (wp.stage == 1 and inLog) or (wp.stage == 2 and complete)
        local w, inst = waypointWorldPos(wp)
        if not skip and w then
            local st = { wp = wp, key = wp.key, stage = wp.stage, wx = w.x, wy = w.y, instance = inst }
            stops[#stops + 1] = st
            needs[wp.key] = needs[wp.key] or {}
            needs[wp.key][wp.stage] = true
        end
    end
    if #stops == 0 then return nil, "No stops to plan. Add some with /fq stop." end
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

    -- Local search: 2-opt reversals and single-stop relocations.
    local improved = true
    local passes = 0
    while improved and passes < 50 do
        improved, passes = false, passes + 1
        local len = pathLength(start, seq)
        for i = 1, #seq - 1 do
            for j = i + 1, #seq do
                local trial = {}
                for k = 1, i - 1 do trial[#trial + 1] = seq[k] end
                for k = j, i, -1 do trial[#trial + 1] = seq[k] end
                for k = j + 1, #seq do trial[#trial + 1] = seq[k] end
                if validOrder(trial) then
                    local l = pathLength(start, trial)
                    if l < len - 0.01 then seq, len, improved = trial, l, true end
                end
            end
        end
        for i = 1, #seq do
            for j = 1, #seq do
                if i ~= j then
                    local trial = {}
                    for k = 1, #seq do if k ~= i then trial[#trial + 1] = seq[k] end end
                    table.insert(trial, j, seq[i])
                    if validOrder(trial) then
                        local l = pathLength(start, trial)
                        if l < len - 0.01 then seq, len, improved = trial, l, true end
                    end
                end
            end
        end
    end
    return seq, pathLength(start, seq)
end

function handlers.plan()
    local seq, info = buildPlan()
    if not seq then say(info) return end
    db.route = {}
    for i, st in ipairs(seq) do
        local wp = st.wp
        db.route[i] = {
            map = wp.map, x = wp.x, y = wp.y, questID = wp.questID, key = wp.key, stage = wp.stage,
            title = string.format("%s: %s", STAGE_NAME[wp.stage], wp.key),
        }
        print(string.format("  %d. %s", i, db.route[i].title))
    end
    local dist = info >= FAR and "multiple continents" or string.format("~%d yards", info)
    say(string.format("Planned %d stops, %s. Starting route.", #seq, dist))
    handlers.route()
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
f:RegisterEvent("QUEST_LOG_UPDATE")
f:SetScript("OnEvent", function(_, event, arg1)
    if event == "ADDON_LOADED" and arg1 == ADDON then
        ForeverQuestingDB = ForeverQuestingDB or {}
        db = ForeverQuestingDB
        db.stops = db.stops or {}
        db.route = db.route or {}
        db.hints = db.hints or {}
        if db.arrowPos then
            arrow:ClearAllPoints()
            arrow:SetPoint(db.arrowPos[1], UIParent, db.arrowPos[2], db.arrowPos[3], db.arrowPos[4])
        end
        say("loaded. Type /fq for commands.")
    elseif event == "QUEST_LOG_UPDATE" and db and active then
        refreshHint()
    elseif event == "QUEST_REMOVED" and db then
        -- Quest turned in or abandoned: drop its waypoint.
        for i = #db.stops, 1, -1 do
            if db.stops[i].questID == arg1 then table.remove(db.stops, i) end
        end
        if active and active.questID == arg1 then clearActive() end
    end
end)
