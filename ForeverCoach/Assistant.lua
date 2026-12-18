-- Built-in assistant: answers /fc ask questions inside the game, free, with nothing to install.
-- It matches what you ask to a topic and answers from your own fight data, gear, talents and
-- the built-in guides. (If the optional companion has written AI answers, those are shown too.)
local FC = ForeverCoach

local function capture(fn, ...)
  local buf = {}
  local old = FC.Print
  FC.Print = function(m) table.insert(buf, m) end
  local ok = pcall(fn, ...)
  FC.Print = old
  return buf, ok
end

local function isHeading(l)
  return string.sub(l, -1) == ":" and string.sub(l, 1, 1) ~= "-" and string.sub(l, 1, 1) ~= " "
end

-- Lines under a heading of the Coach page (until the next heading).
local function section(lines, heading)
  local out, on = {}, false
  for _, l in ipairs(lines) do
    if isHeading(l) then
      on = (string.find(l, heading, 1, true) == 1)
    elseif on then
      table.insert(out, l)
    end
  end
  return out
end

local function trim(lines, n)
  local out = {}
  for i = 1, math.min(n, #lines) do out[i] = lines[i] end
  if #lines > n then table.insert(out, "(more on the matching tab of the window)") end
  return out
end

local function has(q, words)
  for _, w in ipairs(words) do
    if string.find(q, w, 1, true) then return true end
  end
  return false
end

local function lastFight()
  local db = ForeverCoachDB or {}
  if db.last and db.lastKey == FC.GetKey() then return db.last end
  return db.last
end

-- ------------------------------------------------------------ topics
local A = {}

function A.death()
  local s = lastFight()
  if not s then return { "No fight recorded yet. Fight something for 15 seconds or more, then ask again." } end
  local out = {}
  if s.deaths and s.deaths > 0 then table.insert(out, "You died in your last fight.") end
  if s.takenBy and #s.takenBy > 0 then
    local parts = {}
    for i = 1, math.min(3, #s.takenBy) do parts[i] = s.takenBy[i][1] .. " (" .. math.floor(s.takenBy[i][2]) .. ")" end
    table.insert(out, "Most of your damage taken came from: " .. table.concat(parts, ", ") .. ".")
  else
    table.insert(out, string.format("You took %.0f damage per second last fight. (This client does not say who from.)", s.dtps or 0))
  end
  local g = FC.GetGuide and FC.GetGuide()
  local def = {}
  for _, n in ipairs((g and g.defensives) or {}) do if FC.spellIndex[n] then table.insert(def, n) end end
  if #def > 0 then
    table.insert(out, "Press " .. table.concat(def, " or ") .. " when your health drops below about half, not at the last second.")
  end
  table.insert(out, "Pull fewer enemies at once, and stun, slow or crowd-control the one hitting hardest.")
  return out
end

function A.dps()
  local s = lastFight()
  local db = ForeverCoachDB or {}
  local b = db.baselines and db.baselines[FC.GetKey()]
  if not s then return { "No fight recorded yet. Fight something for 15 seconds or more, then ask again." } end
  local out = {}
  if b and b.n >= 3 and b.dps > 0 then
    table.insert(out, string.format("Last fight you did %.0f damage per second; your usual is %.0f.", s.dps, b.dps))
  else
    table.insert(out, string.format("Last fight you did %.0f damage per second. After 3 fights I can compare with your usual.", s.dps))
  end
  if s.idle and s.idle > 10 then
    table.insert(out, string.format("You spent %.0f%% of the fight doing nothing. That is usually the biggest loss.", s.idle))
  end
  local ok, focus, tips = pcall(FC.LocalAdvice)
  if ok and tips then
    for i = 1, math.min(3, #tips) do table.insert(out, tips[i]) end
  end
  return out
end

function A.rotation()
  local lines = capture(FC.CoachPage)
  local out = {}
  for _, l in ipairs(section(lines, "Before you pull")) do table.insert(out, l) end
  for _, l in ipairs(section(lines, "During the fight")) do table.insert(out, l) end
  if #out == 0 then
    local sug = FC.SuggestNext and FC.SuggestNext()
    return { "There is no step-by-step guide for your spec yet.",
      sug and ("From your own fights, your most-used ready spell right now is " .. sug .. ".") or "Fight a few enemies and I'll learn which spells you rely on." }
  end
  return trim(out, 8)
end

function A.gear()
  local lines = capture(FC.ShowGear)
  local up = section(lines, "Upgrades")
  if #up == 0 then return trim(lines, 6) end
  return trim(up, 7)
end

function A.talents() return trim(capture(FC.ShowTalents), 9) end

function A.stats()
  local out = capture(FC.ShowLocalBuild)
  local w = capture(FC.ShowWeights)
  if w[1] then table.insert(out, w[1]) end
  if #out == 0 then out = { "I don't have stat advice for your spec yet." } end
  return out
end

function A.leveling()
  local out = capture(FC.ShowLeveling)
  if #out == 0 then return { "I only have leveling data for some specs, or you are already level 60." } end
  return trim(out, 7)
end

function A.resource()
  local lines = capture(FC.CoachPage)
  local out = {}
  for _, l in ipairs(section(lines, "During the fight")) do
    local low = string.lower(l)
    if string.find(low, "mana", 1, true) or string.find(low, "energy", 1, true) or string.find(low, "rage", 1, true)
       or string.find(low, "resource", 1, true) then table.insert(out, l) end
  end
  local s = lastFight()
  if s and s.mana then table.insert(out, string.format("You ended your last fight with %.0f%% mana.", s.mana)) end
  if #out == 0 then out = { "Spend your resource before it caps, and keep enough for your most important ability." } end
  return out
end

function A.spell(name)
  local out = {}
  local info = FC.spellIndex[name]
  if info and info.rank and info.rank ~= "" then table.insert(out, name .. ": you know " .. info.rank .. ".") end
  if FC.WHY and FC.WHY[name] then table.insert(out, "What it does for you: " .. FC.WHY[name] .. ".") end
  local cd = FC.BaseCooldown and FC.BaseCooldown(name)
  if cd and cd > 0 then table.insert(out, string.format("Cooldown about %d seconds.", cd)) end
  local s = lastFight()
  local r = s and s.spells and s.spells[name]
  if r then
    table.insert(out, string.format("Last fight you cast it %d time(s)%s.", r.c or 0, (r.d and r.d > 0) and string.format(" for %d damage", r.d) or ""))
    if cd and cd >= 10 and s.dur and s.dur >= cd then
      local possible = math.floor(s.dur / cd) + 1
      if (r.c or 0) < possible - 1 then table.insert(out, "It was ready about " .. possible .. " times, so you can use it more.") end
    end
  elseif s then
    table.insert(out, "You did not use it in your last fight.")
  end
  local g = FC.GetGuide and FC.GetGuide()
  if g then
    local function inList(list, key)
      for _, e in ipairs(list or {}) do if (key and e[key] or e) == name then return true end end
    end
    if inList(g.ready) then table.insert(out, "The guide says: use it whenever it is ready.") end
    if inList(g.dots, "spell") then table.insert(out, "The guide says: keep it on your target.") end
    if inList(g.stacks, "spell") then table.insert(out, "The guide says: keep its stacks up.") end
    if inList(g.defensives) then table.insert(out, "The guide lists it as an emergency button.") end
    local n = 0
    for _, t in ipairs(g.tips or {}) do
      if n < 2 and string.find(string.lower(t), string.lower(name), 1, true) then table.insert(out, "Guide: " .. t); n = n + 1 end
    end
  end
  if #out == 0 then table.insert(out, "I know you have " .. name .. ", but I have nothing specific about it yet.") end
  return out
end

local HELP = {
  "I can answer questions about: why you died, your damage, what to press (rotation), gear upgrades,",
  "talents, stats, mana/rage/energy, leveling, or any spell you name.",
  "Examples: /fc ask why did I die  -  /fc ask what should I press  -  /fc ask is Rake good",
}

-- Returns a list of answer lines.
function FC.LocalAnswer(question)
  local q = string.lower(question or "")
  -- A spell you know, named in the question (longest name wins, so "Ferocious Bite" beats "Bite")
  local spell, len = nil, 0
  for name in pairs(FC.spellIndex or {}) do
    local l = string.len(name)
    if l > len and l >= 3 and string.find(q, string.lower(name), 1, true) then spell, len = name, l end
  end
  if has(q, { "die", "died", "death", "dead", "killed", "surviv", "tank damage", "taking damage", "take damage" }) then return A.death() end
  if spell and not has(q, { "talent" }) then return A.spell(spell) end
  if has(q, { "talent", "build", "respec", "spec into", "points" }) then return A.talents() end
  if has(q, { "gear", "upgrade", "item", "equip", "armor", "weapon", "ring", "loot" }) then return A.gear() end
  if has(q, { "stat", "weight", "agility", "strength", "intellect", "stamina", "crit", "hit cap" }) then return A.stats() end
  if has(q, { "level", "train", "trainer", "xp", "experience" }) then return A.leveling() end
  if has(q, { "mana", "rage", "energy", "oom", "drink" }) then return A.resource() end
  if has(q, { "rotation", "press", "priority", "what do i", "what should i", "opener", "how do i play", "cast" }) then return A.rotation() end
  if has(q, { "dps", "damage", "low", "weak", "better", "improve", "slow" }) then return A.dps() end
  return HELP
end
