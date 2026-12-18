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
  local ld = ForeverCoachDB and ForeverCoachDB.lastDeath
  if ld and time() - (ld.at or 0) < 3600 then
    if ld.killer then table.insert(out, "The last hit came from " .. ld.killer .. ".") end
    for _, a in ipairs(ld.advice or {}) do if not string.find(a, "why did I die", 1, true) then table.insert(out, a) end end
  end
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
  local g = FC.GetGuide and FC.GetGuide()
  if g and g.tips and #out < 3 then
    for i = 1, math.min(3, #g.tips) do table.insert(out, "- " .. g.tips[i]) end
    if g.general then table.insert(out, "(General advice, not from Forever's own guide.)") end
  end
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

-- ------------------------------------------------------------ more topics
local function guideTipsMatching(words, n)
  local out = {}
  local g = FC.GetGuide and FC.GetGuide()
  local pools = { (g and g.tips) or {} }
  local _, class = UnitClass("player")
  local L = FC.Leveling and FC.Leveling[class .. "|" .. FC.GetSpec()]
  if L and L.tips then table.insert(pools, L.tips) end
  for _, pool in ipairs(pools) do
    for _, t in ipairs(pool) do
      local low = string.lower(t)
      for _, w in ipairs(words) do
        if #out < (n or 3) and string.find(low, w, 1, true) then table.insert(out, t); break end
      end
    end
  end
  return out
end

function A.overview()
  local out = {}
  local ok, focus, tips = pcall(FC.LocalAdvice)
  if ok and focus then
    table.insert(out, "Your main focus right now: " .. focus .. ".")
    for i = 1, math.min(3, #(tips or {})) do table.insert(out, tips[i]) end
  end
  local r = A.rotation()
  if r[1] and r[1] ~= "There is no step-by-step guide for your spec yet." then
    table.insert(out, "What to press:")
    for i = 1, math.min(3, #r) do table.insert(out, r[i]) end
  end
  return out
end

function A.role()
  local lines = capture(FC.CoachPage)
  local out = section(lines, "You are")
  if #out == 0 then out = { "You are " .. FC.GetKey() .. "." } end
  return out
end

function A.lastfight()
  local s = lastFight()
  if not s then return { "No fight recorded yet. Fight something for 15 seconds or more." } end
  local out = { string.format("Your last fight lasted %.0f seconds.", s.dur),
    string.format("Damage %.0f per second, healing %.0f per second, damage taken %.0f per second.", s.dps, s.hps, s.dtps),
    string.format("You did nothing for %.0f%% of it%s.", s.idle, (s.deaths or 0) > 0 and ", and you died" or "") }
  local top, best = nil, 0
  for n, r in pairs(s.spells or {}) do if (r.d or 0) > best then top, best = n, r.d end end
  if top then table.insert(out, "Your biggest damage source was " .. top .. ".") end
  return out
end

function A.progress()
  local db = ForeverCoachDB or {}
  local key = FC.GetKey()
  local h, mine = db.hist or {}, {}
  for _, e in ipairs(h) do if e.k == key then table.insert(mine, e) end end
  local b = db.baselines and db.baselines[key]
  if #mine < 2 then return { "I need a few more fights as " .. key .. " to show progress." } end
  local out = {}
  if b then table.insert(out, string.format("Over %d fights: usual DPS %.0f, best %.0f.", b.n, b.dps, b.bestDps or 0)) end
  local half = math.floor(#mine / 2)
  if half >= 1 then
    local a1, a2 = 0, 0
    for i = 1, half do a1 = a1 + mine[i].dps end
    for i = half + 1, #mine do a2 = a2 + mine[i].dps end
    a1, a2 = a1 / half, a2 / (#mine - half)
    if a1 > 0 then
      local ch = 100 * (a2 - a1) / a1
      if ch >= 5 then table.insert(out, string.format("You're improving: recent fights average %.0f%% more DPS than earlier ones.", ch))
      elseif ch <= -5 then table.insert(out, string.format("Recent fights average %.0f%% less DPS than earlier ones. Check the Coach tab tips.", -ch))
      else table.insert(out, "Your DPS has been steady lately.") end
    end
  end
  local deaths = 0
  for _, e in ipairs(mine) do deaths = deaths + (e.d or 0) end
  if deaths > 0 then table.insert(out, deaths .. " death(s) in your recent recorded fights.") end
  return out
end

function A.idle()
  local s = lastFight()
  local out = { "Idle time is time in combat where you cast nothing. Every idle second is lost damage or healing." }
  if s then table.insert(out, string.format("Last fight you were idle %.0f%% of the time.", s.idle)) end
  table.insert(out, "Fix it by pressing your next ability as soon as the global cooldown ends, and keep a filler spell ready.")
  local sug = FC.SuggestNext and FC.SuggestNext()
  if sug then table.insert(out, "A good filler for you: " .. sug .. ".") end
  return out
end

function A.cooldowns()
  local s = lastFight()
  local db = ForeverCoachDB or {}
  local b = db.baselines and db.baselines[FC.GetKey()]
  if not s then return { "No fight recorded yet." } end
  local out = {}
  for name, r in pairs(s.spells or {}) do
    local cd = FC.BaseCooldown and FC.BaseCooldown(name)
    if cd and cd >= 10 and s.dur >= cd then
      local possible = math.floor(s.dur / cd) + 1
      if (r.c or 0) < possible - 1 then
        table.insert(out, string.format("%s: used %d time(s), was ready about %d times.", name, r.c or 0, possible))
      end
    end
  end
  local g = FC.GetGuide and FC.GetGuide()
  for _, n in ipairs((g and g.ready) or {}) do
    if FC.spellIndex[n] and not (s.spells and s.spells[n]) then table.insert(out, n .. ": not used at all last fight. The guide says to use it whenever it's ready.") end
  end
  if #out == 0 then out = { "You used your cooldowns about as often as they were available. Nice." } end
  return trim(out, 6)
end

function A.buffs()
  local out = section(capture(FC.CoachPage), "Before you pull")
  if #out == 0 then out = { "I don't have a buff list for your spec. Keep your class buffs up before every pull." } end
  return out
end

function A.dots()
  local out = {}
  for _, l in ipairs(section(capture(FC.CoachPage), "During the fight")) do
    if string.find(l, "on your target", 1, true) or string.find(l, "stacks", 1, true) then table.insert(out, l) end
  end
  if #out == 0 then out = { "Your guide has no damage-over-time effects to keep up." } end
  return out
end

function A.aoe()
  local out = guideTipsMatching({ "aoe", "adds", "multi", "swipe", "cleave", "several", "packs", "trap" }, 3)
  if #out == 0 then out = { "My guide for your spec says nothing specific about groups of enemies.",
    "In general: pull fewer at once, kill the dangerous one first, and use area spells only when 3 or more are close together." } end
  return out
end

function A.threat()
  local out = guideTipsMatching({ "threat", "aggro", "taunt", "growl", "tank" }, 3)
  local role = A.role()
  if role[2] then table.insert(out, 1, role[2]) end
  if #out == 0 then out = { "Damage dealers: let the tank hit first for a few seconds, and stop attacking if an enemy turns to you." } end
  return out
end

function A.healing()
  local s = lastFight()
  local out = {}
  if s then table.insert(out, string.format("Last fight you healed %.0f per second.", s.hps)) end
  local spells = {}
  for n, r in pairs((s and s.spells) or {}) do if (r.h or 0) > 0 then table.insert(spells, n) end end
  if #spells > 0 then table.insert(out, "Healing came from: " .. table.concat(spells, ", ") .. ".") end
  for _, t in ipairs(guideTipsMatching({ "heal", "rejuv", "regrowth" }, 2)) do table.insert(out, t) end
  if #out == 0 then out = { "No healing recorded yet." } end
  return out
end

function A.repairs(word)
  pcall(FC.ScanCharacter)
  local out = {}
  for _, l in ipairs((FC.Char and FC.Char.issues) or {}) do
    local low = string.lower(l)
    if (word == "enchant" and string.find(low, "enchant", 1, true)) or (word == "durability" and string.find(low, "durability", 1, true))
       or (word == "empty" and string.find(low, "empty", 1, true)) then table.insert(out, l) end
  end
  if #out == 0 then
    out = { word == "enchant" and "All the slots I check have an enchant (or you're under level 30)." or
      (word == "durability" and "Nothing is close to breaking." or "No empty gear slots.") }
  end
  return trim(out, 6)
end

-- What a stat does. Numbers only where the Forever stat guide gave them (Druid).
local STATS = {
  str = { "strength", "Strength raises melee attack power, so physical hits do more damage." },
  agi = { "agility", "Agility raises crit chance, armor and dodge (and attack power for some classes and forms)." },
  sta = { "stamina", "Stamina raises your maximum health. Tanks want it most." },
  int = { "intellect", "Intellect raises your maximum mana and spell crit chance." },
  spi = { "spirit", "Spirit raises health and mana regeneration, mostly when you haven't cast for 5 seconds." },
  crit = { "crit", "Crit is the chance for a hit to do extra damage (double for physical attacks)." },
  hit = { "hit", "Hit lowers your chance to miss. It stops helping at the hit cap." },
}
local DRUID_STATS = {
  str = "Druids: 1 Strength = 2 melee attack power.",
  agi = "Druids: 1 Agility = 1 attack power in Cat Form, 2 armor; 20 Agility = 1% crit and 1% dodge.",
  sta = "1 Stamina = 10 health.",
  int = "1 Intellect = 15 mana; Druids get 1% spell crit per 60 Intellect.",
  hit = "Melee needs 8% hit against bosses.",
}
function A.statinfo(key)
  local _, class = UnitClass("player")
  local out = { STATS[key][2] }
  if class == "DRUID" and DRUID_STATS[key] then table.insert(out, DRUID_STATS[key] .. " (Forever stat guide)") end
  local w = FC.GetWeights and FC.GetWeights()
  if w and w[key] then table.insert(out, string.format("Your current weight for it: %s (higher = matters more for you).", w[key])) end
  return out
end

-- Race, professions and consumables from the Forever guides (only where pasted).
local EXTRAS = {
  ["DRUID|Feral Combat"] = {
    race = { "Alliance: Night Elf, for Elune's Light (+10% crit for 15 seconds).", "Horde: Skyborne (2% haste from Wind Blessed). Tauren has no damage racial." },
    profession = { "Engineering is the safest pick (explosives and gadgets), often with Mining.", "Leatherworking with Skinning gives upgrades while leveling and armor kits.", "The guide says professions are still being discovered on Forever." },
    consumable = { "Cover Strength, Agility, attack power and one +2% crit elixir, plus a flask, food buff and a sharpening/weight stone.",
      "Well Fed food also gives +5% experience from kills in Forever.",
      "Camping buffs while leveling: Camp Chair (crit) is best, then Fish Bowl, Lodestone, Sharpening Wheel; Camp Tent for rested XP." },
  },
}
function A.extra(kind)
  local _, class = UnitClass("player")
  local e = EXTRAS[class .. "|" .. FC.GetSpec()]
  if e and e[kind] then return e[kind] end
  local ce = FC.ClassExtras and FC.ClassExtras[class or ""]
  if ce and ce[kind] then
    local out = {}
    for _, l in ipairs(ce[kind]) do table.insert(out, l) end
    if kind == "consumable" then table.insert(out, "Well Fed food also gives +5% experience from kills in Forever.") end
    table.insert(out, "(General advice. Forever's own guide for your spec may differ.)")
    return out
  end
  if kind == "consumable" then return { "Eat Well Fed food: in Forever it also gives +5% experience from kills.", "Use elixirs for your main stat and a potion for emergencies." } end
  return { "I don't have " .. kind .. " advice for " .. FC.GetSpec() .. " yet. Paste its Forever guide and it can be added." }
end

function A.pet()
  local g = FC.GetGuide and FC.GetGuide()
  local s = lastFight()
  local out = {}
  local petD, all = 0, 0
  for n, r in pairs((s and s.spells) or {}) do
    all = all + (r.d or 0)
    if string.sub(n, 1, 5) == "Pet: " then petD = petD + (r.d or 0) end
  end
  if all > 0 then table.insert(out, string.format("Your pet did %.0f%% of your damage last fight.", 100 * petD / all)) end
  if g and g.needPet then table.insert(out, "Your guide expects your pet out in every fight.") end
  if #out == 0 then out = { "No pet damage recorded." } end
  return out
end

function A.form()
  local form = FC.ActiveForm and FC.ActiveForm() or ""
  local g = FC.GetGuide and FC.GetGuide()
  local out = { form ~= "" and ("You are in " .. form .. ".") or "You are not in a form or stance right now." }
  if g and g.stance then table.insert(out, "Your guide wants " .. g.stance .. " for this spec.") end
  local _, class = UnitClass("player")
  if class == "DRUID" and FC.GetSpec() == "Feral Combat" then
    table.insert(out, "Bear Form to tank, Cat Form for damage. The coach switches guides when you shift.")
  end
  return out
end

function A.talent(name)
  local have, maxr = 0, nil
  pcall(function()
    for tab = 1, GetNumTalentTabs() do
      for i = 1, GetNumTalents(tab) do
        local n, _, _, _, r, m = GetTalentInfo(tab, i)
        if n == name then have, maxr = r or 0, m end
      end
    end
  end)
  local out = { string.format("%s: you have %d%s point(s).", name, have, maxr and ("/" .. maxr) or "") }
  local _, class = UnitClass("player")
  local list = FC.Builds and FC.Builds[class .. "|" .. FC.GetSpec()]
  local found = false
  for _, b in ipairs(list or {}) do
    local order = b.order and b.order()
    if order then
      local lvl, firstLvl, ranks = 10, nil, 0
      for _, e in ipairs(order) do
        for _ = 1, e[2] do
          if e[1] == name then ranks = ranks + 1; firstLvl = firstLvl or lvl end
          lvl = lvl + 1
        end
      end
      if ranks > 0 then
        found = true
        table.insert(out, string.format("The %s takes %d rank(s), starting at level %d.", string.lower(b.name), ranks, firstLvl))
      else
        table.insert(out, "The " .. string.lower(b.name) .. " does not take it.")
      end
    end
  end
  for _, t in ipairs(guideTipsMatching({ string.lower(name) }, 2)) do table.insert(out, "Guide: " .. t) end
  return out
end

function A.item(text)
  local lines = capture(FC.ScoreItem, text)
  return trim(lines, 8)
end

function A.sell()
  local lines = capture(FC.ShowGear)
  local out = section(lines, "Probably safe to sell")
  if #out == 0 then return { "Nothing in your bags looks safe to sell: every piece of gear is either an upgrade, about the same, or has hidden stats." } end
  return trim(out, 4)
end

function A.weakest()
  local w = FC.WeakestSlots and FC.WeakestSlots(4) or {}
  if #w == 0 then return { "I couldn't read your gear right now. Try again out of combat." } end
  local t = {}
  for i, s in ipairs(w) do t[i] = s.text end
  local out = { "Your weakest slots (look for upgrades here first): " .. table.concat(t, ", ") .. "." }
  local up = section(capture(FC.ShowGear), "Upgrades")
  if up[1] and not string.find(up[1], "Nothing", 1, true) then table.insert(out, "You already have upgrades in your bags: open the Gear tab.") end
  table.insert(out, "Quest rewards and dungeon drops for those slots will help the most.")
  return out
end

function A.roll()
  local r = FC.lastRoll
  if not r then return { "When a loot roll appears, I'll tell you whether to Need or Greed.",
    "You can also shift-click any item into this box and ask \"is this good?\"" } end
  return { "Last loot roll: " .. r.link .. ": " .. (FC.ItemVerdict(r) or "no verdict") }
end

function A.quest()
  local q = FC.lastQuest
  if not q then return { "When you hand in a quest with a choice of rewards, I'll tell you which one to pick." } end
  if q.best then return { "Pick " .. q.best.link .. ": " .. (FC.ItemVerdict(q.best) or "") } end
  return { "None of the last quest's rewards were upgrades" .. (q.priciest and ("; " .. q.priciest .. " sold for the most.") or ".") }
end

function A.addon()
  return { "Coach tab: what to do and answers to your questions. Gear: upgrades in your bags. Build: talents and gear problems.",
    "Combat log: /fc log or Alt-click the minimap button (views: Live, Breakdown, Death; /fc log death jumps to your death recap). Live hints: right-click the minimap button to turn them on or off.",
    "Commands: /fc, /fc ask, /fc gear, /fc build, /fc weights, /fc score <item>, /fc log, /fc button, /fc minimap." }
end

local HELP = {
  "I didn't catch that. I can answer questions about: why you died, your damage, what to press, cooldowns, buffs,",
  "gear, what to sell, your weakest slots, need or greed, quest rewards, enchants, repairs, talents (or a talent by name), stats (or a stat by name), mana/rage/energy,",
  "leveling, race, professions, consumables, AoE, threat, your pet, your progress, or any spell you name.",
  "Tip: shift-click an item into the box and ask \"is this good?\"",
}

-- ------------------------------------------------------------ understanding the question
local SYN = {
  dmg = "damage", dps = "damage dps", u = "you", ur = "your", r = "are", wat = "what", wut = "what", whats = "what is",
  y = "why", pls = "please", plz = "please", cd = "cooldown", cds = "cooldown", aggro = "threat", oom = "mana",
  xp = "experience", lvl = "level", lvling = "leveling", gear = "gear", items = "item", eq = "gear", rot = "rotation",
  dots = "dot", buffs = "buff", talents = "talent", stats = "stat", profs = "profession", professions = "profession",
  consumables = "consumable", pots = "potion", potions = "potion", elixirs = "elixir", stam = "stamina", agi = "agility",
  str = "strength", int = "intellect", spi = "spirit", aoe = "aoe", adds = "aoe", heals = "heal", healing = "heal",
}

local function normalize(text)
  local t = string.lower(text or "")
  t = string.gsub(t, "|c%x%x%x%x%x%x%x%x", ""); t = string.gsub(t, "|r", "")
  t = string.gsub(t, "|h%[(.-)%]|h", " %1 "); t = string.gsub(t, "|h", ""); t = string.gsub(t, "|h", "")
  t = string.gsub(t, "'", "")
  t = string.gsub(t, "[^%w%s]", " ")
  local words = {}
  for w in string.gmatch(t, "%S+") do table.insert(words, SYN[w] or w) end
  return " " .. table.concat(words, " ") .. " "
end
local function squash(s) return (string.gsub(string.lower(s or ""), "[^%w]", "")) end

-- Each topic: words (substring of the normalized question, padded with spaces where needed) and weights.
local TOPICS = {
  { "death", 3, { "die", "died", "dying", "death", "dead", "killed", "kill me", "surviv", "keep dying", "taking damage", "take damage", "too much damage" } },
  { "lastfight", 3, { "last fight", "that fight", "summary", "how did i do", "how long" } },
  { "progress", 3, { "progress", "improv", "getting better", "trend", "best fight", "compared", "over time" } },
  { "idle", 3, { "idle", "downtime", "doing nothing", "afk", "waiting" } },
  { "cooldowns", 3, { "cooldown", "on cd", "burst" } },
  { "buffs", 3, { " buff", "prebuff", "pre buff", "before pull", "before i pull", "before the fight" } },
  { "dots", 3, { " dot ", "bleed", "debuff", "dot " } },
  { "aoe", 4, { "aoe", "multiple", "groups", "pack", "many mobs", "several", "more than one", "lots of mobs", "adds" } },
  { "threat", 3, { "threat", "taunt", "pull off", "tank" } },
  { "healing", 2, { " heal" , "hps", "self heal" } },
  { "enchant", 4, { "enchant" } },
  { "durability", 4, { "repair", "durability", "broken" } },
  { "empty", 2, { "empty slot", "missing gear", "empty" } },
  { "hints", 4, { "hint", "banner", "popup", "pop up", "warnings", "reminder" } },
  { "sell", 4, { "sell", "vendor", "junk", "get rid", "throw away", "delete", "bag space", "trash" } },
  { "weakest", 4, { "upgrade first", "weakest", "worst slot", "worst item", "which slot", "what slot", "where should i upgrade", "what should i upgrade" } },
  { "roll", 4, { "need or greed", "need on", "should i need", "should i roll", "greed", "loot roll", "roll on" } },
  { "quest", 4, { "quest reward", "which reward", "what reward", "reward should", "pick reward" } },
  { "talents", 3, { "talent", "build", "respec", "spec into", "points", "tree" } },
  { "gear", 2, { "gear", "upgrade", "item", "equip", "loot", "weapon", "ring", "bag", "inventory", "wear" } },
  { "stats", 2, { "stat", "weight", "hit cap", "priority" } },
  { "leveling", 3, { "level", "train", "trainer", "experience", "quest" } },
  { "resource", 3, { "mana", "rage", "energy", "drink", "resource" } },
  { "rotation", 2, { "rotation", "press", "what do i press", "what should i press", "what should i cast", "opener", "how do i play", "how to play", "cast", "next", "use first", "spam" } },
  { "dps", 2, { "damage", "low", "weak", "better", "improve", "slow", "more dps", "parse" } },
  { "role", 3, { "my role", "what am i", "am i a", "who am i", "what is my spec", "what spec" } },
  { "race", 4, { "race", "racial", "night elf", "skyborne", "tauren" } },
  { "profession", 4, { "profession", "engineering", "leatherworking", "mining", "skinning" } },
  { "consumable", 4, { "consumable", "potion", "elixir", "flask", "food", "buff food", "camp" } },
  { "pet", 3, { "pet" } },
  { "form", 3, { "form", "stance", "bear", "cat", "shift" } },
  { "overview", 2, { "tips", "advice", "help me", "what now", "what should i do", "what do i do", "where do i start", "how am i doing", "anything", "what can i do better", "focus" } },
  { "addon", 3, { "addon", "command", "minimap", "how do i use", "settings", "hint banner", "combat log", "button" } },
}
local STAT_WORDS = { strength = "str", agility = "agi", stamina = "sta", intellect = "int", spirit = "spi", crit = "crit", hit = "hit" }

local RUN = {
  death = A.death, lastfight = A.lastfight, progress = A.progress, idle = A.idle, cooldowns = A.cooldowns,
  buffs = A.buffs, dots = A.dots, aoe = A.aoe, threat = A.threat, healing = A.healing,
  enchant = function() return A.repairs("enchant") end, durability = function() return A.repairs("durability") end,
  empty = function() return A.repairs("empty") end, talents = A.talents, gear = A.gear, sell = A.sell, hints = function() return FC.HintSummary and FC.HintSummary() or {} end, weakest = A.weakest, roll = A.roll, quest = A.quest, stats = A.stats,
  leveling = A.leveling, resource = A.resource, rotation = A.rotation, dps = A.dps, role = A.role,
  race = function() return A.extra("race") end, profession = function() return A.extra("profession") end,
  consumable = function() return A.extra("consumable") end, pet = A.pet, form = A.form, overview = A.overview, addon = A.addon,
}

-- Known names mentioned in the question (spells you know, talents in your tree or build).
local function findName(q, names)
  local best, len = nil, 0
  local qs = squash(q)
  for name in pairs(names) do
    local s = squash(name)
    if string.len(s) > len and string.len(s) >= 3 then
      if string.find(q, " " .. string.lower(name) .. " ", 1, true) or (string.len(s) >= 6 and string.find(qs, s, 1, true)) then
        best, len = name, string.len(s)
      end
    end
  end
  return best
end

local function talentNames()
  local t = {}
  pcall(function()
    for tab = 1, GetNumTalentTabs() do
      for i = 1, GetNumTalents(tab) do
        local n = GetTalentInfo(tab, i)
        if type(n) == "string" then t[n] = true end
      end
    end
  end)
  local _, class = UnitClass("player")
  for _, b in ipairs((FC.Builds and FC.Builds[class .. "|" .. FC.GetSpec()]) or {}) do
    local order = b.order and b.order()
    for _, e in ipairs(order or {}) do t[e[1]] = true end
  end
  return t
end

-- Returns a list of answer lines.
function FC.LocalAnswer(question)
  -- An item link: score it
  FC.answerMeta = nil
  if string.find(question or "", "|Hitem:", 1, true) then FC.answerMeta = { topic = "item" }; return A.item(question) end

  local q = normalize(question)
  local scores = {}
  for _, t in ipairs(TOPICS) do
    for _, w in ipairs(t[3]) do
      if string.find(q, w, 1, true) then scores[t[1]] = (scores[t[1]] or 0) + t[2] end
    end
  end

  -- Named things win when the question is about them
  local spells = {}
  for n in pairs(FC.spellIndex or {}) do spells[n] = true end
  local spell = findName(q, spells)
  local talent = findName(q, talentNames())
  if talent and (scores.talents or (not spell)) then
    FC.answerMeta = { topic = "talent", subject = talent }
    local out = A.talent(talent)
    if spell and spell ~= talent then for _, l in ipairs(A.spell(spell)) do table.insert(out, l) end end
    return out
  end
  if spell and not scores.death and not scores.talents and not scores.gear then
    -- "X or Y?": answer both spells
    local rest = string.gsub(q, " " .. string.lower(spell) .. " ", " ")
    spells[spell] = nil
    local second = findName(rest, spells)
    FC.answerMeta = { topic = "spell", subject = spell }
    local out = A.spell(spell)
    if second then table.insert(out, "--"); for _, l in ipairs(A.spell(second)) do table.insert(out, l) end end
    return out
  end

  -- "what does agility do"
  for word, key in pairs(STAT_WORDS) do
    if string.find(q, " " .. word .. " ", 1, true) and (string.find(q, " do ", 1, true) or string.find(q, " what ", 1, true) or string.find(q, " mean", 1, true)) then
      FC.answerMeta = { topic = "stat", subject = key }
      return A.statinfo(key)
    end
  end

  -- Best topic; add the runner-up when it scores nearly as high
  local order = {}
  for k, v in pairs(scores) do table.insert(order, { k, v }) end
  table.sort(order, function(a, b) return a[2] > b[2] end)
  if #order == 0 then
    local out = {}
    for _, l in ipairs(HELP) do table.insert(out, l) end
    return out
  end
  FC.answerMeta = { topic = order[1][1] }
  local out = RUN[order[1][1]]() or {}
  if order[2] and order[2][2] >= order[1][2] and RUN[order[2][1]] then
    table.insert(out, "--")
    for _, l in ipairs(RUN[order[2][1]]() or {}) do table.insert(out, l) end
  end
  return out
end

FC.AssistantRun = RUN
FC.AssistantA = A
