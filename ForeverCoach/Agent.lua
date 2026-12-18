-- Embedded coach agent. Lives inside the addon, free, nothing to install.
--   Perceives: fights, deaths, level-ups, talent points, bag changes, durability.
--   Remembers: a conversation (with follow-ups like "why?" or "more"), your goal, what it already told you.
--   Acts: answers you on the Agent tab, and speaks up on its own (out of combat, rate-limited).
-- It never presses buttons or plays for you: the game forbids addons from doing that.
local FC = ForeverCoach

local MAX_CHAT = 60
local SHOW = 6          -- answer lines shown at once; "more" shows the rest

local function db()
  ForeverCoachDB = ForeverCoachDB or {}
  local d = ForeverCoachDB
  d.agent = d.agent or {}
  local a = d.agent
  a.chat = a.chat or {}
  a.told = a.told or {}      -- key -> time, so it doesn't repeat itself
  a.seenUps = a.seenUps or {}
  if a.speak == nil then a.speak = true end
  return a
end

local function inCombat()
  local ok, r = pcall(UnitAffectingCombat, "player")
  return (not ok) or r
end

-- ------------------------------------------------------------ talking
local function push(who, lines)
  local a = db()
  table.insert(a.chat, { who = who, t = time(), lines = lines })
  while #a.chat > MAX_CHAT do table.remove(a.chat, 1) end
  if who == "coach" and not (FC.UI and FC.UI.IsShown and FC.UI.IsShown() and FC.UI.Current and FC.UI.Current() == "Agent") then
    a.unread = (a.unread or 0) + 1
  end
  if FC.UI and FC.UI.IsShown and FC.UI.IsShown() then FC.UI.Refresh() end
end

-- The coach says something on its own. key + every (seconds) keep it from repeating.
function FC.AgentSay(key, lines, every)
  local a = db()
  if not a.speak then return end
  if key then
    local last = a.told[key]
    if last and time() - last < (every or 1800) then return end
    a.told[key] = time()
  end
  push("coach", lines)
  DEFAULT_CHAT_FRAME:AddMessage("|cff66ccffCoach:|r " .. lines[1] .. (#lines > 1 and "  |cff9aa0a6(more on the Agent tab)|r" or ""))
end

-- Out-of-combat queue: things noticed in combat are said once the fight is over.
local queue = {}
local function later(key, fn, every) table.insert(queue, { key = key, fn = fn, every = every }) end
local function flush()
  if inCombat() then return end
  local q = queue
  queue = {}
  for _, item in ipairs(q) do
    local ok, lines = pcall(item.fn)
    if ok and type(lines) == "table" and #lines > 0 then FC.AgentSay(item.key, lines, item.every) end
  end
end

-- ------------------------------------------------------------ conversation
local GOALS = {
  { "dps", { "dps", "damage", "parse", "pump" }, "do more damage" },
  { "survive", { "die less", "stop dying", "survive", "dying" }, "die less" },
  { "tank", { "tank" }, "tank better" },
  { "level", { "level", "60", "leveling" }, "level up faster" },
  { "gear", { "gear", "items", "upgrade" }, "gear up" },
}

local function lower(t) return string.lower(t or "") end
local function startsWithAny(t, list)
  for _, w in ipairs(list) do if string.find(t, w, 1, true) == 1 then return true end end
end

local function goalReply(t)
  for _, g in ipairs(GOALS) do
    for _, w in ipairs(g[2]) do
      if string.find(t, w, 1, true) then
        local a = db()
        a.goal = g[1]; a.goalText = g[3]
        a.goalStart = { dps = (ForeverCoachDB.last and ForeverCoachDB.last.dps) or 0, deaths = 0, fights = 0 }
        return { "Got it: your goal is to " .. g[3] .. ". I'll track it and tell you how it's going every few fights.",
          "Ask me \"how is my goal\" any time." }
      end
    end
  end
  return { "What's the goal? For example: more damage, die less, tank better, level faster, or gear up." }
end

local function goalStatus()
  local a = db()
  if not a.goal then return { "You haven't set a goal. Tell me one, e.g. \"my goal is more damage\"." } end
  local g = a.goalStart or {}
  local out = { "Your goal: " .. a.goalText .. ". Fights since you set it: " .. (g.fights or 0) .. "." }
  local s = ForeverCoachDB.last
  if a.goal == "dps" and s and (g.dps or 0) > 0 then
    table.insert(out, string.format("Damage per second then: %.0f. Last fight: %.0f (%+.0f%%).", g.dps, s.dps, 100 * (s.dps - g.dps) / g.dps))
  elseif a.goal == "survive" then
    table.insert(out, "Deaths since then: " .. (g.deaths or 0) .. ".")
  end
  local run = FC.AssistantRun
  local topic = ({ dps = "dps", survive = "death", tank = "threat", level = "leveling", gear = "gear" })[a.goal]
  if run and topic and run[topic] then
    local ok, lines = pcall(run[topic])
    if ok and lines and lines[1] then table.insert(out, "Next step: " .. (string.gsub(lines[1], "^%s*%-%s*", ""))) end
  end
  return out
end


-- ------------------------------------------------------------ any spec, not just yours
local CLASSES = {
  { "WARRIOR", "Warrior", { "warrior", "warr" } },
  { "PALADIN", "Paladin", { "paladin", "pally", "pala" } },
  { "HUNTER", "Hunter", { "hunter", "hunt" } },
  { "ROGUE", "Rogue", { "rogue" } },
  { "PRIEST", "Priest", { "priest" } },
  { "SHAMAN", "Shaman", { "shaman", "shammy" } },
  { "MAGE", "Mage", { "mage" } },
  { "WARLOCK", "Warlock", { "warlock", "lock" } },
  { "DRUID", "Druid", { "druid" } },
}
local TREES = {
  WARRIOR = { "Arms", "Fury", "Protection" },
  PALADIN = { "Holy", "Protection", "Retribution" },
  HUNTER = { "Beast Mastery", "Marksmanship", "Survival" },
  ROGUE = { "Assassination", "Combat", "Subtlety" },
  PRIEST = { "Discipline", "Holy", "Shadow" },
  SHAMAN = { "Elemental", "Enhancement", "Restoration" },
  MAGE = { "Arcane", "Fire", "Frost" },
  WARLOCK = { "Affliction", "Demonology", "Destruction" },
  DRUID = { "Balance", "Feral Combat", "Restoration" },
}
local TREE_WORDS = {
  ["Arms"] = { "arms" }, ["Fury"] = { "fury" }, ["Protection"] = { "protection", "prot" },
  ["Holy"] = { "holy" }, ["Retribution"] = { "retribution", "ret" },
  ["Beast Mastery"] = { "beast mastery", "beastmaster", "bm" }, ["Marksmanship"] = { "marksmanship", "marks", "mm" },
  ["Survival"] = { "survival", "sv" },
  ["Assassination"] = { "assassination", "assassin", "assa", "mutilate" }, ["Combat"] = { "combat" }, ["Subtlety"] = { "subtlety", "sub" },
  ["Discipline"] = { "discipline", "disc" }, ["Shadow"] = { "shadow", "spriest" },
  ["Elemental"] = { "elemental", "ele" }, ["Enhancement"] = { "enhancement", "enh", "enhance" },
  ["Restoration"] = { "restoration", "resto" },
  ["Arcane"] = { "arcane" }, ["Fire"] = { "fire" }, ["Frost"] = { "frost" },
  ["Affliction"] = { "affliction", "affli", "aff" }, ["Demonology"] = { "demonology", "demo" }, ["Destruction"] = { "destruction", "destro" },
  ["Balance"] = { "balance", "boomkin", "moonkin", "boomy" }, ["Feral Combat"] = { "feral", "cat", "bear" },
}
-- Good leveling picks in Classic-era play (general wisdom, not Forever-specific).
local LEVEL_PICK = {
  WARRIOR = "Arms", PALADIN = "Retribution", HUNTER = "Beast Mastery", ROGUE = "Combat", PRIEST = "Shadow",
  SHAMAN = "Enhancement", MAGE = "Frost", WARLOCK = "Affliction", DRUID = "Feral Combat",
}

local function hasWord(t, w)
  return string.find(" " .. t .. " ", "[^%w]" .. w .. "[^%w]") ~= nil
end

local function roleOf(class, tree, form)
  local R = FC.ROLES or {}
  local r = R[class .. "|" .. tree .. (form and ("|" .. form) or "")] or R[class .. "|" .. tree]
  if not r then return "" end
  return (string.match(r, "^([^:]+):") or r)
end

-- Finds the class and spec a question is about. Returns class, tree (tree may be nil).
local function findSpec(t)
  local _, myClass = UnitClass("player")
  local class
  for _, c in ipairs(CLASSES) do
    for _, w in ipairs(c[3]) do if hasWord(t, w) then class = c[1] end end
  end
  local found = {}
  for tree, words in pairs(TREE_WORDS) do
    for _, w in ipairs(words) do
      if hasWord(t, w) then table.insert(found, tree); break end
    end
  end
  local function inClass(c, tree) for _, x in ipairs(TREES[c] or {}) do if x == tree then return true end end end
  if class then
    for _, tree in ipairs(found) do if inClass(class, tree) then return class, tree end end
    return class, nil
  end
  -- no class named: prefer your own class, then the only class that has that tree
  for _, tree in ipairs(found) do if inClass(myClass, tree) then return myClass, tree end end
  for _, tree in ipairs(found) do
    local owners = {}
    for c, list in pairs(TREES) do if inClass(c, tree) then table.insert(owners, c) end end
    if #owners == 1 then return owners[1], tree end
    if #owners > 1 then return nil, tree, owners end
  end
end

local function className(c) for _, x in ipairs(CLASSES) do if x[1] == c then return x[2] end end return c end

local function specGuide(class, tree)
  local G = FC.Guides or {}
  local out = {}
  local forms = (class == "DRUID" and tree == "Feral Combat") and { "Cat Form", "Bear Form" } or { false }
  for _, form in ipairs(forms) do
    local g = (form and G[class .. "|" .. tree .. "|" .. form]) or G[class .. "|" .. tree]
    local label = tree .. " " .. className(class) .. (form and (" (" .. form .. ")") or "")
    local role = roleOf(class, tree, form or nil)
    table.insert(out, label .. (role ~= "" and (": " .. string.lower(role)) or "") .. ".")
    if g then
      table.insert(out, "Source: " .. (g.general and "general Classic-era advice, not Forever's own guide" or g.src) .. ".")
      for i = 1, math.min(form and 3 or 5, #(g.tips or {})) do table.insert(out, "- " .. g.tips[i]) end
    else
      table.insert(out, "I don't have a guide for it yet.")
    end
  end
  local prio = FC.PRIO and FC.PRIO[class] and FC.PRIO[class][tree]
  if prio then table.insert(out, "Stat priority: " .. prio .. ".") end
  local b = FC.Builds and FC.Builds[class .. "|" .. tree]
  if b then table.insert(out, "I also know talent builds for it: ask \"talents\" while playing it.") end
  return out
end

local function classOverview(class)
  local out = { className(class) .. " has three specs:" }
  for _, tree in ipairs(TREES[class] or {}) do
    local role = roleOf(class, tree) ; if class == "DRUID" and tree == "Feral Combat" then role = "Tank (Bear) or damage dealer (Cat)" end
    table.insert(out, "- " .. tree .. ": " .. (role ~= "" and string.lower(role) or "?") .. ".")
  end
  if LEVEL_PICK[class] then table.insert(out, "For leveling, " .. LEVEL_PICK[class] .. " is usually the smoothest (general advice).") end
  table.insert(out, "Ask \"how do I play " .. string.lower(LEVEL_PICK[class] or TREES[class][1]) .. " " .. string.lower(className(class)) .. "\" for details.")
  return out
end

-- Returns lines if the question is about a spec or class; nil otherwise.
local function specQuestion(t)
  local asking = string.find(t, "how do i play", 1, true) or string.find(t, "how to play", 1, true) or string.find(t, "tell me about", 1, true)
    or string.find(t, "guide", 1, true) or string.find(t, "what spec", 1, true) or string.find(t, "which spec", 1, true)
    or string.find(t, "best spec", 1, true) or string.find(t, "should i play", 1, true) or string.find(t, "should i go", 1, true)
    or string.find(t, "what about", 1, true) or string.find(t, "how does", 1, true) or string.find(t, "explain", 1, true)
    or string.find(t, "rotation for", 1, true) or string.find(t, "switch to", 1, true) or string.find(t, "respec", 1, true)
  if string.find(t, "combat log", 1, true) or string.find(t, "resist", 1, true) then return nil end
  local class, tree, owners = findSpec(t)
  local _, myClass = UnitClass("player")
  if asking and owners then
    local names = {}
    for _, c in ipairs(owners) do table.insert(names, className(c)) end
    table.sort(names)
    return { tree .. " is a spec for " .. table.concat(names, " and ") .. ". Which one? For example: \"how do I play " .. string.lower(tree) .. " " .. string.lower(names[1]) .. "\"." }
  end
  if (string.find(t, "what spec", 1, true) or string.find(t, "which spec", 1, true) or string.find(t, "best spec", 1, true)
      or string.find(t, "should i play", 1, true)) and not tree then
    return classOverview(class or myClass)
  end
  if not asking or not class then return nil end
  if not tree then return classOverview(class) end
  local out = specGuide(class, tree)
  if class == myClass and tree ~= FC.GetSpec() then
    table.insert(out, "You are " .. FC.GetSpec() .. " right now. Talents decide your spec: put most points in " .. tree .. " to play it.")
  end
  return out
end
FC.AgentSpecQuestion = specQuestion

-- Answers a message, using the conversation so far.
local function reply(text)
  local a = db()
  local t = lower(text)
  t = string.gsub(t, "^%s+", ""); t = string.gsub(t, "[%?!%.]+$", "")

  if t == "" then return nil end
  if t == "more" or t == "go on" or t == "continue" or t == "tell me more" then
    if a.rest and #a.rest > 0 then
      local out = {}
      for i = 1, math.min(SHOW, #a.rest) do out[i] = a.rest[i] end
      for _ = 1, #out do table.remove(a.rest, 1) end
      if #a.rest > 0 then table.insert(out, "(say \"more\" for the rest)") end
      return out
    end
    return { "That's everything I had on that." }
  end
  if startsWithAny(t, { "thanks", "thank you", "ty", "thx", "cool", "ok", "nice" }) and string.len(t) < 16 then
    return { "Anytime. Good luck out there." }
  end
  if startsWithAny(t, { "hi", "hello", "hey", "yo" }) and string.len(t) < 10 then
    return { "Hey! Ask me anything about your character, or tell me a goal (\"my goal is more damage\")." }
  end
  if string.find(t, "goal", 1, true) and (startsWithAny(t, { "how", "what is my", "what's my", "whats my", "status", "check" }) or string.find(t, "progress", 1, true)) then
    return goalStatus()
  end
  if string.find(t, "my goal", 1, true) or startsWithAny(t, { "i want to", "i wanna", "help me" }) and not string.find(t, "?", 1, true) then
    if string.find(t, "goal", 1, true) or startsWithAny(t, { "i want to", "i wanna" }) then return goalReply(t) end
  end
  if string.find(t, "goal", 1, true) then return goalStatus() end
  local muteWhat = string.match(t, "^stop telling me about (.+)$") or string.match(t, "^stop reminding me about (.+)$")
    or string.match(t, "^stop hinting (.+)$") or string.match(t, "^mute (.+)$")
  if t == "mute that" or t == "mute that hint" or t == "mute last hint" or t == "stop that hint" then
    if FC.lastHint then
      ForeverCoachDB.hintMuted = ForeverCoachDB.hintMuted or {}
      ForeverCoachDB.hintMuted[FC.lastHint.key] = true
      return { "OK, I won't show \"" .. FC.lastHint.msg .. "\" again. Say \"unmute hints\" to undo." }
    end
    return { "There's no recent hint to mute." }
  end
  if t == "unmute hints" or t == "unmute" or t == "unmute all" or t == "reset hints" then
    FC.HintUnmute(); return { "All hints are back on." }
  end
  if muteWhat and muteWhat ~= "that" and FC.HintMuteWord then
    local n = FC.HintMuteWord(muteWhat)
    if n > 0 then return { "OK, I muted hints about " .. muteWhat .. ". Say \"unmute hints\" to bring them back." } end
    return { "I haven't shown any hints about \"" .. muteWhat .. "\" yet, so there's nothing to mute." }
  end
  if string.find(t, "only urgent", 1, true) or string.find(t, "fewer hints", 1, true) or string.find(t, "less hints", 1, true) or string.find(t, "too many hints", 1, true) then
    ForeverCoachDB.hintLevel = (ForeverCoachDB.hintLevel == "important") and "urgent" or "important"
    return { "Hint detail is now: " .. ForeverCoachDB.hintLevel .. ". Say \"all hints\" to see everything again." }
  end
  if t == "all hints" or t == "more hints" or t == "show all hints" then
    ForeverCoachDB.hintLevel = "all"; return { "Hint detail is now: all." }
  end
  if t == "be quiet" or t == "stop talking" or t == "shut up" or t == "quiet" then
    a.speak = false
    return { "OK, I'll only answer when you ask. Say \"speak up\" to turn my tips back on." }
  end
  if t == "speak up" or t == "talk to me" then
    a.speak = true
    return { "I'll speak up again after fights, level-ups and when I spot upgrades." }
  end

  -- Follow-ups that point back at the last subject
  local m = a.lastMeta
  if m and m.subject and (t == "why" or string.find(" " .. t .. " ", " it ", 1, true) or string.find(" " .. t .. " ", " that ", 1, true)) then
    if m.topic == "spell" or m.topic == "talent" then text = text .. " " .. m.subject end
    if m.topic == "stat" then
      if t == "why" and FC.AssistantRun and FC.AssistantRun.stats then
        local ok, lines = pcall(FC.AssistantRun.stats)
        if ok and lines then return lines end
      end
      text = "what does " .. m.subject .. " do"
    end
  elseif m and (t == "why" or t == "how" or t == "explain") and FC.AssistantRun and FC.AssistantRun[m.topic] then
    local ok, lines = pcall(FC.AssistantRun[m.topic])
    if ok and lines then return lines end
  end
  local specLines = specQuestion(t)
  if specLines then a.lastMeta = { topic = "spec" }; return specLines end
  local about = string.match(t, "^what about (.+)$") or string.match(t, "^and (.+)$") or string.match(t, "^how about (.+)$")
  if about then text = about end

  local ok, lines = pcall(FC.LocalAnswer, text)
  if not ok or type(lines) ~= "table" then return { "Something went wrong answering that. Try again out of combat." } end
  if lines[1] and string.find(lines[1], "^I didn't catch that") then
    local name = about or string.match(t, "^is (.-) good") or string.match(t, "^should i use (.+)$") or string.match(t, "^what does (.-) do")
    if name and string.len(name) > 2 then
      return { "I can't find \"" .. name .. "\" in your spellbook or talents.",
        "Check the spelling, or you may not have learned it yet (visit your class trainer).",
        "You can also ask about a stat, your gear, talents, or why you died." }
    end
    a.lastMeta = nil
    return lines
  end
  a.lastMeta = FC.answerMeta
  return lines
end

function FC.AgentAsk(text)
  local a = db()
  if not text or string.gsub(text, "%s", "") == "" then return end
  push("you", { text })
  local lines = reply(text) or {}
  if #lines > SHOW + 1 then
    a.rest = {}
    for i = SHOW + 1, #lines do table.insert(a.rest, lines[i]) end
    local shown = {}
    for i = 1, SHOW do shown[i] = lines[i] end
    table.insert(shown, "(say \"more\" for the rest)")
    lines = shown
  else
    a.rest = nil
  end
  push("coach", lines)
  local t = lower(text)
  if FC.AskRecord and string.len(t) > 8 and not string.find(t, "goal", 1, true) and t ~= "tell me more" then
    pcall(FC.AskRecord, text, lines)
  end
  return lines
end

function FC.AgentChat() return db().chat end
function FC.AgentUnread() return db().unread or 0 end
function FC.AgentMarkRead() db().unread = 0 end
function FC.AgentSpeaks() return db().speak end
function FC.AgentSetSpeak(v) db().speak = v end
function FC.AgentClear() db().chat = {}; db().rest = nil; db().lastMeta = nil end

-- ------------------------------------------------------------ noticing things
-- Called by Core at the end of every recorded fight.
function FC.AgentFightEnd(s, key)
  local a = db()
  if a.goalStart then
    a.goalStart.fights = (a.goalStart.fights or 0) + 1
    if (s.deaths or 0) > 0 then a.goalStart.deaths = (a.goalStart.deaths or 0) + s.deaths end
    if a.goalStart.fights % 5 == 0 then later("goal" .. a.goalStart.fights, goalStatus, 0) end
  end
  if (s.deaths or 0) > 0 and FC.AssistantA and not (ForeverCoachDB.lastDeath and time() - (ForeverCoachDB.lastDeath.at or 0) < 30) then
    later("death", function()
      local out = { "That fight went badly. Here's what I saw:" }
      for _, l in ipairs(FC.AssistantA.death()) do table.insert(out, l) end
      return out
    end, 120)
  end
  local b = ForeverCoachDB.baselines and ForeverCoachDB.baselines[key]
  if b and b.n >= 3 and s.idle and s.idle > 20 then
    later("idle", function()
      return { string.format("You were idle %.0f%% of that fight. Keep pressing buttons between big abilities; ask me \"what should I press\".", s.idle) }
    end, 900)
  end
  if b and b.n >= 5 and s.dps > (b.bestDps or 0) * 0.999 and s.dps > 0 then
    later("best", function() return { string.format("New personal best: %.0f damage per second as %s!", s.dps, key) } end, 60)
  end
  if FC.AssistantA and b and b.n >= 3 then
    later("cds", function()
      local lines = FC.AssistantA.cooldowns()
      if lines[1] and not string.find(lines[1], "Nice", 1, true) then
        table.insert(lines, 1, "Cooldown check from that fight:")
        return lines
      end
    end, 1200)
  end
end

local function upgradeCheck()
  if inCombat() or not FC.ShowGear then return end
  local buf = {}
  local old = FC.Print
  FC.Print = function(m) table.insert(buf, m) end
  pcall(FC.ShowGear)
  FC.Print = old
  local a = db()
  local on, found = false, {}
  for _, l in ipairs(buf) do
    if string.find(l, "^Upgrades %(") then on = true
    elseif on and string.sub(l, 1, 2) == "- " then
      local name = string.match(l, "%[(.-)%]")
      if name and not a.seenUps[name] then a.seenUps[name] = true; table.insert(found, string.sub(l, 3)) end
    elseif on and not string.find(l, "^%s") then on = false end
  end
  if #found > 0 then
    table.insert(found, 1, "New upgrade in your bags:")
    FC.AgentSay(nil, found)
  end
end

local function durabilityCheck()
  if not GetInventoryItemDurability then return end
  local worst = 100
  for slot = 1, 18 do
    local ok, cur, max = pcall(GetInventoryItemDurability, slot)
    if ok and type(cur) == "number" and type(max) == "number" and max > 0 then
      worst = math.min(worst, 100 * cur / max)
    end
  end
  if worst < 20 then
    FC.AgentSay("repair", { string.format("Some of your gear is at %d%% durability. Repair at the next vendor before it breaks.", math.floor(worst)) }, 1800)
  end
end

local function levelUp(newLevel)
  local out = { "Level " .. tostring(newLevel) .. "! Here's what's new for you:" }
  if FC.AssistantA then
    for _, l in ipairs(FC.AssistantA.leveling()) do
      if string.find(l, "Talent points", 1, true) or string.find(l, "Train soon", 1, true) then table.insert(out, l) end
    end
  end
  if #out == 1 then table.insert(out, "Check your trainer for new ranks, and spend any new talent point.") end
  return out
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_ENTERING_WORLD")
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
ev:RegisterEvent("PLAYER_LEVEL_UP")
ev:RegisterEvent("BAG_UPDATE_DELAYED")
ev:RegisterEvent("UPDATE_INVENTORY_DURABILITY")
local greeted, bagTimer = false, 0
ev:SetScript("OnEvent", function(self, event, arg1)
  if event == "PLAYER_ENTERING_WORLD" then
    if not greeted then
      greeted = true
      local a = db()
      if #a.chat == 0 then
        push("coach", { "Hi! I'm your coach. Ask me anything below: \"why did I die\", \"what should I press\", \"is Rake good\", \"what gear should I upgrade\".",
          "Tell me a goal (\"my goal is more damage\") and I'll track it. Say \"be quiet\" if I talk too much." })
      end
    end
  elseif event == "PLAYER_REGEN_ENABLED" then
    flush()
  elseif event == "PLAYER_LEVEL_UP" then
    later("level" .. tostring(arg1), function() return levelUp(arg1) end, 0)
    flush()
  elseif event == "BAG_UPDATE_DELAYED" then
    if GetTime() - bagTimer > 10 then bagTimer = GetTime(); pcall(upgradeCheck) end
  elseif event == "UPDATE_INVENTORY_DURABILITY" then
    if not inCombat() then pcall(durabilityCheck) end
  end
end)
-- Things queued during combat are said a moment after the fight ends.
local acc = 0
ev:SetScript("OnUpdate", function(self, dt)
  acc = acc + dt
  if acc < 2 then return end
  acc = 0
  if #queue > 0 then flush() end
end)
