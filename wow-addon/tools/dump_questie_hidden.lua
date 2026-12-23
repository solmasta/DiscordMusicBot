-- Writes the quests Questie hides on WoW Forever (not in the game yet, removed, duplicates,
-- Season of Discovery) and the holiday quests, for build_data.py.
-- Usage: cd <Questie checkout> && lua5.1 <this file> <output.lua>    (Questie, GNU GPL v3)
local out = assert(arg[1], "output file?")
local mods = {}
local function mod(n) mods[n] = mods[n] or setmetatable({}, { __index = function() return nil end }); return mods[n] end
QuestieLoader = { ImportModule = function(_, n) return mod(n) end, CreateModule = function(_, n) return mod(n) end }
Questie = setmetatable({ Debug = function() end, IsForever = true, IsClassic = true, db = { global = {}, profile = {} } }, { __index = function() return false end })
WOW_PROJECT_ID = 18
dofile("Modules/Expansions.lua")
if not mod("Expansions").Current then mod("Expansions").Current = 1 end
mod("QuestieEvent").eventQuests = {}
C_DateAndTime = { GetCurrentCalendarTime = function() return { year = 2026, month = 12, monthDay = 23, hour = 12, minute = 0 } end }
l10n = function(s) return s end
for _, f in ipairs({ "ContentPhases", "Forever", "Anniversary", "BurningCrusade", "MistsOfPandaria", "SeasonOfDiscovery", "SeasonOfMastery" }) do
    pcall(dofile, "Database/Corrections/ContentPhases/" .. f .. ".lua")
end
dofile("Database/Corrections/QuestieQuestBlacklist.lua")
local hidden = mod("QuestieQuestBlacklist"):Load()
local fh = assert(io.open(out, "w"))
fh:write("local T = { hidden = {}, event = {} }\n")
local n = 0
local function row(t, id, why) fh:write(string.format("T.%s[%d]=%q\n", t, id, why)); n = n + 1 end
for id, v in pairs(hidden) do if v then row("hidden", id, v == true and "hidden" or "map") end end
for id in pairs(mod("QuestieQuestBlacklist").AQWarEffortQuests or {}) do if type(id) == "number" then row("hidden", id, "AQ war effort") end end
for _, f in ipairs({ "Brewfest", "ChildrensWeek", "DarkmoonFaire", "DayOfTheDead", "HallowsEnd", "HarvestFestival", "LoveIsInTheAir", "LunarFestival", "Midsummer", "Noblegarden", "PilgrimsBounty", "WinterVeil" }) do
    local ok, e = pcall(dofile, "Database/Corrections/Holidays/quests/" .. f .. ".lua")
    if not ok then print("skipped", f, e) end
end
for _, e in ipairs(mod("QuestieEvent").eventQuests) do row("event", e[2], e[1]) end
fh:write("return T\n"); fh:close()
print(n .. " hidden or holiday quests")
