-- Gear advice where you need it:
--   * item tooltips get a ForeverCoach line (upgrade / not an upgrade / can't use)
--   * loot rolls: the coach says Need or Greed
--   * quest rewards: the coach says which reward to pick
-- All of it only reads items and prints text; it never rolls, picks or equips for you.
local FC = ForeverCoach

local cache, cacheGen = {}, 0
local function invalidate() cache = {}; cacheGen = cacheGen + 1 end
FC.GearCacheReset = invalidate

local function evaluate(link)
  if not link or not FC.EvaluateItem then return nil end
  local c = cache[link]
  if c and GetTime() - c.t < 60 then return c.r end
  local ok, r = pcall(FC.EvaluateItem, link)
  if not ok or not r or r.status == "loading" then return nil end
  cache[link] = { r = r, t = GetTime() }
  return r
end
FC.EvaluateCached = evaluate

local function tipOn() return not (ForeverCoachDB and ForeverCoachDB.tipScore == false) end

-- ------------------------------------------------------------ tooltips
local busy = false
local function addLine(tt, link)
  if busy or not tipOn() or not tt or tt == FC.scanTip then return end
  if type(link) ~= "string" then return end
  if IsEquippableItem and not IsEquippableItem(link) then return end
  busy = true
  local ok, r = pcall(evaluate, link)
  busy = false
  if not ok or not r then return end
  local text = FC.ItemVerdict(r)
  if text and r.status ~= "noslot" then
    pcall(tt.AddLine, tt, "ForeverCoach: " .. text, 1, 1, 1, true)
    if r.hitCapped then pcall(tt.AddLine, tt, "  (some of its Hit is past your cap)", 0.6, 0.65, 0.7) end
    pcall(tt.Show, tt)
  end
end

local function linkFrom(tt, data)
  if data and type(data.hyperlink) == "string" then return data.hyperlink end
  if tt and tt.GetItem then
    local ok, _, link = pcall(tt.GetItem, tt)
    if ok then return FC.Clean(link) end
  end
end

local hooked = false
local function hookTooltips()
  if hooked then return end
  hooked = true
  if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType and Enum.TooltipDataType.Item then
    pcall(TooltipDataProcessor.AddTooltipPostCall, Enum.TooltipDataType.Item, function(tt, data)
      if tt == GameTooltip or tt == ItemRefTooltip or (ShoppingTooltip1 and tt == ShoppingTooltip1) then
        addLine(tt, linkFrom(tt, data))
      end
    end)
    return
  end
  for _, tt in ipairs({ GameTooltip, ItemRefTooltip }) do
    if tt and tt.HookScript then
      pcall(tt.HookScript, tt, "OnTooltipSetItem", function(self) addLine(self, linkFrom(self)) end)
    end
  end
end

-- ------------------------------------------------------------ loot rolls and quest rewards
local function say(lines)
  if FC.AgentSay then FC.AgentSay(nil, lines) else for _, l in ipairs(lines) do FC.Print(l) end end
end

local function later(fn)
  if C_Timer and C_Timer.After then C_Timer.After(0.5, fn) else fn() end
end

local function rollAdvice(rollID, tries)
  local link = GetLootRollItemLink and FC.Clean(GetLootRollItemLink(rollID))
  if not link then return end
  if IsEquippableItem and not IsEquippableItem(link) then return end
  local r = evaluate(link)
  if not r then
    if (tries or 0) < 4 then later(function() rollAdvice(rollID, (tries or 0) + 1) end) end
    return
  end
  FC.lastRoll = r
  if r.status == "upgrade" then
    say({ "Loot roll: " .. link .. " is a " .. string.format("%+.0f%%", r.gain) .. " upgrade for you" .. (r.later and (" once you reach level " .. r.minLevel) or "") .. ".",
      "Need it if it's for the spec you're playing; it's polite to Greed if someone else needs it more." })
  elseif r.status == "cantwear" then
    say({ "Loot roll: you can't use " .. link .. ". Greed or pass." })
  elseif r.status == "unknown" then
    say({ "Loot roll: " .. link .. " has hidden stats, so I can't score it. Need only if it fits your role." })
  elseif r.status == "worse" then
    say({ "Loot roll: " .. link .. " is worse than what you wear (" .. string.format("%.0f%%", -r.gain) .. "). Greed or pass." })
  elseif r.status == "sidegrade" then
    say({ "Loot roll: " .. link .. " is about the same as what you wear. Greed unless you want it for another spec or form." })
  end
end

local function questAdvice()
  if not GetNumQuestChoices or not GetQuestItemLink then return end
  local n = GetNumQuestChoices() or 0
  if n < 2 then return end
  local best, bestGain, priciest, price = nil, -1e9, nil, -1
  for i = 1, n do
    local link = FC.Clean(GetQuestItemLink("choice", i))
    if link then
      local r = evaluate(link)
      if r and r.status == "upgrade" and r.gain > bestGain then best, bestGain = r, r.gain end
      local p = 0
      if GetItemInfo then local ok, v = pcall(function() return select(11, GetItemInfo(link)) end); p = (ok and tonumber(v)) or 0 end
      if p > price then priciest, price = link, p end
    end
  end
  FC.lastQuest = { best = best, priciest = priciest }
  if best then
    say({ "Quest reward: take " .. best.link .. " (" .. string.format("%+.0f%%", best.gain) .. " upgrade" .. (best.later and (", usable at level " .. best.minLevel) or "") .. ")." })
  elseif priciest and price > 0 then
    say({ "Quest reward: none of these are upgrades for you. " .. priciest .. " sells for the most." })
  else
    say({ "Quest reward: none of these are clear upgrades for you. Pick the one you like." })
  end
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LOGIN")
ev:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
ev:RegisterEvent("CHARACTER_POINTS_CHANGED")
ev:RegisterEvent("PLAYER_LEVEL_UP")
ev:RegisterEvent("UPDATE_SHAPESHIFT_FORM")
ev:RegisterEvent("START_LOOT_ROLL")
ev:RegisterEvent("QUEST_COMPLETE")
ev:SetScript("OnEvent", function(self, event, arg1)
  if event == "PLAYER_LOGIN" then
    pcall(hookTooltips)
  elseif event == "START_LOOT_ROLL" then
    pcall(rollAdvice, arg1)
  elseif event == "QUEST_COMPLETE" then
    later(function() pcall(questAdvice) end)
  else
    invalidate()
  end
end)
