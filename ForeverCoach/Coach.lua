-- Local coach: advice generated inside the addon from your own data. No key, no companion.
-- (If the companion has written AI advice, that is shown instead.)
local FC = ForeverCoach

-- General stat priorities by class and spec tree (generic guidance; Forever's talent trees are
-- custom, so treat as a starting point).
local PRIO = {
  WARRIOR = { Arms = "Str > Agi > Sta > Hit", Fury = "Str > Agi > Hit > Crit", Protection = "Sta > Armor > Def > Str" },
  PALADIN = { Holy = "Int > Healing > Spi > Mp5", Protection = "Sta > Armor > Def > Spell dmg", Retribution = "Str > Agi > Hit > Crit" },
  HUNTER = { ["Beast Mastery"] = "Agi > Hit > Sta > Int", Marksmanship = "Agi > Hit > Crit > Int", Survival = "Agi > Sta > Hit > Int" },
  ROGUE = { Assassination = "Agi > Hit > Str > Crit", Combat = "Agi > Hit > Str > Crit", Subtlety = "Agi > Hit > Str > Sta" },
  PRIEST = { Discipline = "Int > Healing > Spi > Mp5", Holy = "Healing > Int > Spi > Mp5", Shadow = "Shadow dmg > Hit > Int > Sta" },
  SHAMAN = { Elemental = "Spell dmg > Hit > Int > Crit", Enhancement = "Str > Agi > Hit > Crit", Restoration = "Healing > Int > Mp5 > Spi" },
  MAGE = { Arcane = "Spell dmg > Int > Hit > Crit", Fire = "Spell dmg > Hit > Crit > Int", Frost = "Spell dmg > Hit > Int > Sta" },
  WARLOCK = { Affliction = "Shadow dmg > Hit > Sta > Int", Demonology = "Spell dmg > Sta > Hit > Int", Destruction = "Fire dmg > Hit > Crit > Sta" },
  DRUID = { Balance = "Spell dmg > Hit > Int > Crit", ["Feral Combat"] = "Agi > Str > Sta > Hit", Restoration = "Healing > Int > Mp5 > Spi" },
}

local function prio()
  local _, class = UnitClass("player")
  local t = PRIO[class]
  return t and t[FC.GetSpec()] or nil
end

local function pct(a, b) if b == 0 then return 0 end return 100 * (a - b) / b end

-- Returns focus, tips
function FC.LocalAdvice()
  local db = ForeverCoachDB or {}
  local key = FC.GetKey()
  local b = db.baselines and db.baselines[key]
  local s = db.last
  local tips = {}
  local focus = ""
  if not b or b.n < 1 or not s or db.lastKey ~= key then
    return "Collect data", { "Fight a few mobs (15s or longer each) as " .. key .. ". Tips unlock after about 3 fights." }
  end
  if s.deaths > 0 then
    table.insert(tips, "You died last fight. Use your defensives and escapes earlier, and pull fewer mobs at once.")
    focus = "Stay alive"
  end
  if s.idle > 15 then
    table.insert(tips, string.format("You were idle %.0f%% of the last fight. Queue your next spell before the current one ends.", s.idle))
    if focus == "" then focus = "Cut downtime" end
  end
  if b.n >= 3 and b.dps > 0 and s.dps < b.dps * 0.85 then
    table.insert(tips, string.format("DPS was %d%% under your average (%.0f). Check what you skipped: see /fc stats.", -pct(s.dps, b.dps), b.dps))
  end
  -- Abilities you own but never use (known, not appearing in your baseline at all)
  local unused = {}
  for name, _ in pairs(FC.spellIndex) do
    if not b.spells[name] then table.insert(unused, name) end
  end
  -- Only point at damaging/healing-style names, skip obvious utility via a small deny list
  local skip = { Attack = 1, ["Auto Shot"] = 1, Shoot = 1, ["Summon"] = 1 }
  local shown = 0
  table.sort(unused)
  local names = ""
  for i = 1, #unused do
    local n = unused[i]
    if not skip[n] and not string.find(n, "Summon") and not string.find(n, "Portal") and not string.find(n, "Teleport")
       and not string.find(n, "Create ") and not string.find(n, "Conjure") and shown < 5 then
      names = names .. (shown > 0 and ", " or "") .. n
      shown = shown + 1
    end
  end
  if b.n >= 5 and shown > 0 then
    table.insert(tips, "Never used in your fights so far: " .. names .. ". Worth checking whether any belong in your rotation.")
  end
  -- Dominant single spell
  local topName, topShare = nil, 0
  for name, bs in pairs(b.spells) do
    if bs.share > topShare then topName, topShare = name, bs.share end
  end
  if topName and topShare > 70 and b.n >= 3 then
    table.insert(tips, string.format("%s is %.0f%% of your casts. Add a second damage source (a DoT, instant or cooldown) if it fits your spec.", topName, topShare))
  end
  -- Mana
  if s.mana and b.mana then
    if s.mana < 10 and b.mana < 25 then
      table.insert(tips, "You usually finish fights nearly out of mana. Use a cheaper rank, drink between pulls, or pace your big spells.")
      if focus == "" then focus = "Mana control" end
    elseif b.mana > 80 and s.dps > 0 then
      table.insert(tips, "You end fights with lots of mana left. You can afford your strongest spell rank more often.")
    end
  end
  -- Damage taken
  local maxhp = FC.MaxHealth()
  if maxhp and s.dtps > 0 and s.dtps * 8 > maxhp then
    table.insert(tips, string.format("You took %.0f damage per second. That is a lot for your health pool; open with CC or kill order matters.", s.dtps))
  end
  -- Trend
  local h = db.hist
  if h and #h >= 6 then
    local recent, older, nr, no = 0, 0, 0, 0
    local n = #h
    for i = 1, n do
      if h[i].k == key then
        if i > n - 3 then recent = recent + h[i].dps; nr = nr + 1 else older = older + h[i].dps; no = no + 1 end
      end
    end
    if nr > 0 and no > 0 and older > 0 then
      local change = pct(recent / nr, older / no)
      if change >= 10 then table.insert(tips, string.format("Nice: DPS is up %.0f%% over your earlier fights.", change)) end
    end
  end
  -- Cooldown usage: compare casts this fight with how often the spell could have been used.
  if b.n >= 2 then
    local missed = {}
    for name, bs in pairs(b.spells) do
      if bs.seen >= 2 and FC.spellIndex[name] then
        local cd = FC.BaseCooldown(name)
        if cd and cd >= 10 and s.dur >= cd then
          local possible = math.floor(s.dur / cd) + 1
          local used = s.spells[name] and s.spells[name].c or 0
          if possible - used >= 2 then table.insert(missed, { name, used, possible }) end
        end
      end
    end
    table.sort(missed, function(x, y) return (x[3] - x[2]) > (y[3] - y[2]) end)
    for i = 1, math.min(2, #missed) do
      local m = missed[i]
      table.insert(tips, string.format("%s: cast %d time(s) last fight but was available about %d. Use it on cooldown.", m[1], m[2], m[3]))
      if focus == "" then focus = "Cooldown usage" end
    end
  end
  -- Where the damage comes from
  local totalD, topN, topD = 0, nil, 0
  for n, r in pairs(s.spells) do
    totalD = totalD + (r.d or 0)
    if (r.d or 0) > topD then topN, topD = n, r.d end
  end
  if totalD > 0 and topN and topD / totalD > 0.6 and b.n >= 3 then
    table.insert(tips, string.format("%.0f%% of your damage came from %s. A second strong source would make you less dependent on it.", 100 * topD / totalD, topN))
  end
  while #tips > 7 do table.remove(tips) end

  if #tips == 0 then
    table.insert(tips, "No weak spots found in your recent fights. Keep stacking clean fights to sharpen the baseline.")
    focus = "Keep it up"
  end
  if focus == "" then focus = "Rotation" end
  return focus, tips
end

function FC.ShowLocalAdvice()
  local focus, tips = FC.LocalAdvice()
  FC.Print("Local coach - focus: " .. focus)
  for i = 1, #tips do FC.Print(i .. ". " .. tips[i]) end
  if FC.GuideNotes then FC.GuideNotes() end
end

function FC.ShowLocalBuild()
  local p = prio()
  if p then FC.Print("General stat priority for " .. FC.GetSpec() .. ": " .. p .. " (Forever's items and talents are custom, so use as a guide)") end
end
