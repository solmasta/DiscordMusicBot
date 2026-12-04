-- Talent build advice. Compares your talents with the guide build for your spec.
-- Only builds with a full talent list can be compared point by point; the others are shown as
-- point splits, because the guide pages only gave the split.
local FC = ForeverCoach

-- Each build: name, split, when (text), src, and optionally order (list of {talent, ranks}).
FC.Builds = {
  ["DRUID|Feral Combat"] = {
    {
      name = "Leveling build", split = "0/34/17", maxLevel = 59, role = "level",
      when = "Best while leveling (level 10-60).",
      src = "Forever Feral Druid leveling guide",
      order = function() return FC.Leveling and FC.Leveling["DRUID|Feral Combat"] and FC.Leveling["DRUID|Feral Combat"].order end,
    },
    { name = "Dungeon and raid build", split = "9/32/10", role = "dps", when = "At level 60, for pure damage in Cat Form that can still tank in a pinch.", src = "Forever Feral Druid talents guide" },
    { name = "Hybrid tank build", split = "9/32/10", role = "tank", when = "At level 60, if you mostly tank in Bear Form but still want full Cat Form damage.", src = "Forever Feral Druid talents guide" },
    { name = "Open world build", split = "9/33/9", role = "open", when = "At level 60 for solo play and less drinking (commenters dispute its talent choices).", src = "Forever Feral Druid talents guide" },
    { name = "PvP build", split = "0/35/16", role = "pvp", when = "For player-versus-player (deep Restoration for Swiftmend and mana).", src = "Forever Feral Druid talents guide" },
  },
}

local function myTalents()
  local have, trees = {}, {}
  pcall(function()
    for tab = 1, GetNumTalentTabs() do
      local tname, pts = FC.TabInfo(tab)
      table.insert(trees, { tname or "?", pts or 0 })
      for i = 1, GetNumTalents(tab) do
        local name, _, _, _, rank = GetTalentInfo(tab, i)
        if name then have[name] = rank or 0 end
      end
    end
  end)
  return have, trees
end

local function pickBuild(list, level)
  if level < 60 then
    for _, b in ipairs(list) do if b.role == "level" then return b end end
  end
  local form = FC.ActiveForm and FC.ActiveForm() or ""
  local want = (form == "Bear Form") and "tank" or "dps"
  for _, b in ipairs(list) do if b.role == want then return b end end
  return list[1]
end

function FC.ShowTalents()
  local _, class = UnitClass("player")
  local spec = FC.GetSpec()
  local level = UnitLevel("player") or 1
  local have, trees = myTalents()

  local parts = {}
  local spent = 0
  for _, t in ipairs(trees) do
    table.insert(parts, t[1] .. " " .. t[2]); spent = spent + t[2]
  end
  FC.Print("Your talents:")
  if #parts > 0 then FC.Print("- Points spent: " .. table.concat(parts, " / ") .. " (" .. spent .. " total).") end
  if level < 10 then
    FC.Print("- You get your first talent point at level 10.")
  end

  local list = FC.Builds[class .. "|" .. spec]
  if not list then
    FC.Print("Recommended build:")
    FC.Print("- No guide build for " .. spec .. " yet. Paste the Forever talent guide for this spec and it can be added.")
    return
  end

  local b = pickBuild(list, level)
  FC.Print("Recommended build:")
  FC.Print("- " .. b.name .. " (" .. b.split .. "). " .. b.when)
  FC.Print("- Source: " .. b.src .. ".")

  local order = b.order and b.order()
  if order and level >= 10 then
    -- Expand into one entry per talent point
    local pts = {}
    for _, e in ipairs(order) do for r = 1, e[2] do table.insert(pts, e[1]) end end
    local upTo = math.min(#pts, level - 9)
    local need, total = {}, {}
    for i = 1, #pts do total[pts[i]] = (total[pts[i]] or 0) + 1 end
    for i = 1, upTo do need[pts[i]] = (need[pts[i]] or 0) + 1 end

    -- Missing points, in the guide's order
    local missing, seen, running = {}, {}, {}
    for i = 1, upTo do
      local n = pts[i]
      running[n] = (running[n] or 0) + 1
      if (have[n] or 0) < running[n] and not seen[n] then
        seen[n] = true
        table.insert(missing, string.format("%s (you have %d, the build wants %d)", n, have[n] or 0, need[n]))
      end
    end
    -- Talents you took that the build does not use
    local extra = {}
    for n, r in pairs(have) do
      if r > 0 and not total[n] then table.insert(extra, n .. " (" .. r .. ")") end
    end
    table.sort(extra)

    if #missing == 0 and #extra == 0 then
      FC.Print("Build check:")
      FC.Print("- Your talents match this build for your level.")
    else
      FC.Print("Build check:")
      if #missing > 0 then
        FC.Print("- Talents the build wants by now that you are missing:")
        for i = 1, math.min(5, #missing) do FC.Print("    " .. missing[i]) end
        if #missing > 5 then FC.Print("    ...and " .. (#missing - 5) .. " more.") end
      end
      if #extra > 0 then
        FC.Print("- Talents you took that are not in this build: " .. table.concat(extra, ", ", 1, math.min(6, #extra)) .. ".")
        FC.Print("    That is fine if it is on purpose. If you want to follow the guide exactly, you would need to respec.")
      end
    end
    local nextUp = {}
    local run2 = {}
    for i = 1, #pts do
      local n = pts[i]
      run2[n] = (run2[n] or 0) + 1
      if (have[n] or 0) < run2[n] then
        table.insert(nextUp, n .. (total[n] > 1 and (" (rank " .. run2[n] .. ")") or ""))
        if #nextUp >= 3 then break end
      end
    end
    if #nextUp > 0 then FC.Print("- Next talent points to take: " .. table.concat(nextUp, ", ") .. ".") end
  elseif not order then
    FC.Print("- Only the point split is known for this build, so I can't check it talent by talent.")
  end

  -- Other builds for this spec
  local others = {}
  for _, o in ipairs(list) do
    if o ~= b then table.insert(others, o.name .. " " .. o.split) end
  end
  if #others > 0 then
    FC.Print("Other builds for " .. spec .. ":")
    FC.Print("- " .. table.concat(others, ", ") .. ".")
  end
end
