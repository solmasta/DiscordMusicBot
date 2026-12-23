-- Writes QuestieDB's Forever data with every correction applied (Questie's hand fixes: objective
-- places, moved NPCs, quests that aren't in the game...), for the build_*.py tools.
-- Usage: cd <questiedb checkout> && lua5.1 <this file> <output folder>
-- (QuestieDB: https://github.com/Questie/QuestieDB, GNU GPL v3)
local out = assert(arg[1], "output folder?")
local config = dofile("src/config.lua")
local lib = dofile("generator/lib.lua")
if lib.fileExists("src/corrections/manifest.lua") then config.correctionManifest = dofile("src/corrections/manifest.lua") end
local loadFlavor = dofile("generator/flavor.lua")
local flavor
for _, f in ipairs(config.flavors) do if f.name == "Forever" then flavor = f end end
assert(flavor, "no Forever flavor")
local loaded, stats = loadFlavor.load(flavor, nil, true)
local function ser(v, b)
    local t = type(v)
    if t == "table" then
        b[#b + 1] = "{"
        for k, x in pairs(v) do
            if type(x) ~= "function" then
                b[#b + 1] = "[" .. (type(k) == "string" and string.format("%q", k) or tostring(k)) .. "]="
                ser(x, b); b[#b + 1] = ","
            end
        end
        b[#b + 1] = "}"
    elseif t == "string" then b[#b + 1] = (string.format("%q", v):gsub("\\\n", "\\n"))
    else b[#b + 1] = tostring(v) end
end
for name, e in pairs(loaded) do
    local f = assert(io.open(out .. "/" .. name:lower() .. ".lua", "w"))
    f:write("local T = {}\n")
    local n = 0
    local ids = {}
    for id in pairs(e.entities) do ids[#ids + 1] = id end
    table.sort(ids)
    for _, id in ipairs(ids) do
        local b = {}
        ser(e.entities[id], b)
        f:write("T[", id, "]=", table.concat(b), "\n"); n = n + 1
    end
    f:write("return T\n"); f:close()
    print(name, n)
end
print("corrections applied: " .. tostring(stats.applied))
