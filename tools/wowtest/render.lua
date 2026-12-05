-- Opens the real Forever Rotations window inside the WoW stand-in and exports its layout (every
-- frame, texture and text under the window and the minimap button) as JSON for render.html.
-- Run through tools/wowtest/render.py.
local ROOT, CLASS, PICK = ARGS.root, ARGS.class, ARGS.pick
MOCK.class = CLASS
MOCK.version = ARGS.version
local WF = {}
for _, f in ipairs({ "ForeverRotations.lua", "Sequences.lua", "UI.lua", "Bleeds.lua" }) do
    MOCK.loadFile(ROOT .. "/ForeverRotations/" .. f, WF)
end
if #MOCK.errors > 0 then return "ERROR " .. table.concat(MOCK.errors, "\n") end

-- every spell the class uses is learned, except the ones listed in ARGS.unlearned
-- (same spell-name parsing as test.lua)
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

local skip = {}
for i = 1, #(ARGS.unlearned or {}) do skip[ARGS.unlearned[i]] = true end
local learned, seen = {}, {}
local function addLines(lines)
    for _, l in ipairs(lines or {}) do
        for _, n in ipairs(spellsIn(l, {})) do
            if not seen[n] and not skip[n] then seen[n] = true; learned[#learned + 1] = n end
        end
    end
end
for _, p in ipairs(WF.presets or {}) do
    if (WF.GROUP_CLASS or {})[p.group] == CLASS then
        addLines(p.lines)
        if p.gse then addLines(p.gse.keypress); addLines(p.gse.keyrelease or {}); for _, st in ipairs(p.gse.steps) do addLines(st) end end
    end
end
MOCK.learned = learned

MOCK.fire("ADDON_LOADED", "ForeverRotations")
MOCK.fire("PLAYER_LOGIN")
MOCK.fire("PLAYER_ENTERING_WORLD", true, false)
MOCK.fire("SPELLS_CHANGED")
WF.toggleUI()
for _, o in ipairs(MOCK.frames) do
    if o.preset and (o.preset.name == PICK or (PICK == "" and false)) then
        local s = o.__scripts.OnClick
        if s then s(o) end
    end
end

local win = _G.ForeverRotationsUI
local ids, list = {}, {}
local function under(o, top)
    local x = o
    while x do
        if x == top then return true end
        x = x.__parent or x.__scrollParent
    end
    return false
end
for _, o in ipairs(MOCK.frames) do
    if o ~= win and (under(o, win)) then list[#list + 1] = o end
end
table.insert(list, 1, win)
for i, o in ipairs(list) do ids[o] = i end

local function esc(s)
    s = tostring(s)
    s = s:gsub('\\', '\\\\'):gsub('"', '\\"'):gsub('\n', '\\n'):gsub('\r', ''):gsub('\t', ' ')
    return '"' .. s .. '"'
end
local function val(v)
    local t = type(v)
    if t == "number" then return tostring(v) end
    if t == "boolean" then return v and "true" or "false" end
    if t == "string" then return esc(v) end
    if t == "table" then
        if ids[v] then return '{"ref":' .. ids[v] .. '}' end
        if v == UIParent then return '{"ref":0}' end
        local parts = {}
        for i = 1, #v do parts[#parts + 1] = val(v[i]) end
        return "[" .. table.concat(parts, ",") .. "]"
    end
    return "null"
end
local out = {}
for i, o in ipairs(list) do
    local f = {
        '"id":' .. i, '"kind":' .. esc(o.__kind), '"w":' .. (o.__w or 0), '"h":' .. (o.__h or 0),
        '"parent":' .. (ids[o.__parent] or (o.__scrollParent and ids[o.__scrollParent]) or 0),
        '"shown":' .. val(o.__shown ~= false), '"template":' .. esc(o.__template or ""),
    }
    if o.__points then f[#f + 1] = '"points":' .. val(o.__points) end
    if o.__text then f[#f + 1] = '"text":' .. esc(o.__text) end
    if o.__font then f[#f + 1] = '"font":' .. esc(o.__font) end
    if o.__fontObj then f[#f + 1] = '"fontObj":' .. esc(tostring(o.__fontObj.__name or "ChatFontNormal")) end
    if o.__color then f[#f + 1] = '"color":' .. val(o.__color) end
    if o.__textColor then f[#f + 1] = '"textColor":' .. val(o.__textColor) end
    if o.__tex then f[#f + 1] = '"tex":' .. esc(o.__tex) end
    if o.__layer then f[#f + 1] = '"layer":' .. esc(o.__layer) end
    if o.__wordwrap ~= nil then f[#f + 1] = '"wordwrap":' .. val(o.__wordwrap) end
    if o.__justifyH then f[#f + 1] = '"justifyH":' .. esc(o.__justifyH) end
    if o.__spacing then f[#f + 1] = '"spacing":' .. o.__spacing end
    if o.__checked ~= nil then f[#f + 1] = '"checked":' .. val(o.__checked) end
    if o.__enabled ~= nil then f[#f + 1] = '"enabled":' .. val(o.__enabled) end
    if o.__scrollChild then f[#f + 1] = '"scrollChild":' .. (ids[o.__scrollChild] or 0) end
    if o.__scrollParent then f[#f + 1] = '"scrollParent":' .. (ids[o.__scrollParent] or 0) end
    if o.__role then f[#f + 1] = '"role":' .. esc(o.__role) end
    if o.preset then f[#f + 1] = '"row":true' end
    out[#out + 1] = "{" .. table.concat(f, ",") .. "}"
end
return "[" .. table.concat(out, ",\n") .. "]"
