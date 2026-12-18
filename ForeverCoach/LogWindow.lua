-- Live combat log window. Plain frames only (no Blizzard templates).
-- Open with /fc log, Alt-click the minimap button, or the "Log" button in the main window.
--   Live:      what is happening, with spell icons, crits, big hits, health warnings and idle gaps
--   Breakdown: damage by ability (with crit %), healing, and what hurt you, as bars
--   Death:     the last seconds before you died
-- The < > buttons step through your last few fights.
local FC = ForeverCoach
local S = FC.UI.Solid

local KINDS = {
  { "dealt", "Dealt", "|cffe8e8e8" },
  { "taken", "Taken", "|cffff6b6b" },
  { "heal", "Healing", "|cff5fe08a" },
  { "cast", "Casts", "|cff9fb4c7" },
  { "aura", "Effects", "|cffd9a8ff" },
  { "hint", "Hints", "|cffffa633" },
}
local COLOR = { idle = "|cff8a8f99", health = "|cffff9a5a" }
for _, k in ipairs(KINDS) do COLOR[k[1]] = k[3] end
-- extra kinds follow a filter: idle with casts, health with damage taken
local FOLLOWS = { idle = "cast", health = "taken" }

local MAX_HISTORY = 5
FC.logHistory = FC.logHistory or {}
local viewIdx = 0         -- 0 = current fight, 1 = previous, ...
local mode = "Live"

local function filter()
  ForeverCoachDB = ForeverCoachDB or {}
  ForeverCoachDB.logFilter = ForeverCoachDB.logFilter or {}
  return ForeverCoachDB.logFilter
end
local function shown(kind)
  if kind == "sys" then return true end
  return filter()[FOLLOWS[kind] or kind] ~= false
end

-- ------------------------------------------------------------ frame
local f = CreateFrame("Frame", "ForeverCoachLogWindow", UIParent)
f:SetWidth(430); f:SetHeight(300)
f:SetPoint("RIGHT", UIParent, "RIGHT", -30, 0)
f:SetFrameStrata("MEDIUM")
f:SetMovable(true)
pcall(f.SetResizable, f, true)
if f.SetResizeBounds then pcall(f.SetResizeBounds, f, 360, 220, 900, 800)
elseif f.SetMinResize then pcall(f.SetMinResize, f, 360, 220) end
f:SetClampedToScreen(true)
f:EnableMouse(true)
f:Hide()
S(f, "BACKGROUND", 0.05, 0.06, 0.08, 0.92):SetAllPoints(f)
FC.UI.Border(f, 0.25, 0.30, 0.38, 1)

local function savePos()
  local ok, p, _, rp, x, y = pcall(f.GetPoint, f)
  if ok and p then ForeverCoachDB.logPos = { p, rp, x, y } end
  local okw, w = pcall(f.GetWidth, f); local okh, h = pcall(f.GetHeight, f)
  if okw and okh and type(w) == "number" and type(h) == "number" then ForeverCoachDB.logSize = { w, h } end
end

local header = CreateFrame("Frame", nil, f)
header:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
header:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, 0)
header:SetHeight(26)
header:EnableMouse(true)
header:RegisterForDrag("LeftButton")
header:SetScript("OnDragStart", function() f:StartMoving() end)
header:SetScript("OnDragStop", function() f:StopMovingOrSizing(); savePos() end)
S(header, "BACKGROUND", 0.10, 0.12, 0.16, 1):SetAllPoints(header)
local title = header:CreateFontString(nil, "OVERLAY", "GameFontNormal")
title:SetPoint("LEFT", header, "LEFT", 10, 0)
title:SetText("Combat Log")

local function flat(parent, w, h, label)
  local b = CreateFrame("Button", nil, parent)
  b:SetWidth(w); b:SetHeight(h)
  b.bg = S(b, "BACKGROUND", 0.14, 0.17, 0.22, 1); b.bg:SetAllPoints(b)
  b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  b.text:SetPoint("CENTER", b, "CENTER", 0, 0)
  b.text:SetText(label)
  return b
end
local function restyle(b, on)
  b.bg:SetAlpha(on and 1 or 0.35)
  b.text:SetTextColor(on and 1 or 0.55, on and 1 or 0.55, on and 1 or 0.55)
end

local close = flat(header, 20, 18, "x")
close:SetPoint("RIGHT", header, "RIGHT", -6, 0)
close:SetScript("OnClick", function() f:Hide() end)
local clear = flat(header, 40, 18, "Clear")
clear:SetPoint("RIGHT", close, "LEFT", -6, 0)
local nextB = flat(header, 18, 18, ">")
nextB:SetPoint("RIGHT", clear, "LEFT", -8, 0)
local fightLabel = header:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
fightLabel:SetPoint("RIGHT", nextB, "LEFT", -4, 0)
fightLabel:SetTextColor(0.75, 0.8, 0.85)
local prevB = flat(header, 18, 18, "<")
prevB:SetPoint("RIGHT", fightLabel, "LEFT", -4, 0)

-- view buttons
local views = {}
local vx = 98
for _, name in ipairs({ "Live", "Breakdown", "Death" }) do
  local b = flat(header, name == "Breakdown" and 64 or 40, 18, name)
  b:SetPoint("LEFT", header, "LEFT", vx, 0)
  vx = vx + (name == "Breakdown" and 68 or 44)
  views[name] = b
end

-- live totals line
local totals = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
totals:SetPoint("TOPLEFT", f, "TOPLEFT", 10, -32)
totals:SetPoint("RIGHT", f, "RIGHT", -10, 0)
totals:SetJustifyH("LEFT")
totals:SetTextColor(0.7, 0.75, 0.8)
totals:SetText("No fight yet. Start fighting and events show here.")

-- filter toggles (Live view)
local toggles = {}
local x = 10
for _, k in ipairs(KINDS) do
  local b = flat(f, 56, 18, k[2])
  b:SetPoint("TOPLEFT", f, "TOPLEFT", x, -50)
  x = x + 60
  b:SetScript("OnClick", function()
    local fl = filter()
    fl[k[1]] = (fl[k[1]] == false)   -- toggle; nil counts as on
    restyle(b, fl[k[1]] ~= false)
    FC.LogRender()
  end)
  toggles[k[1]] = b
end

-- message area (Live)
local sm = CreateFrame("ScrollingMessageFrame", nil, f)
sm:SetPoint("TOPLEFT", f, "TOPLEFT", 10, -74)
sm:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -10, 26)
pcall(sm.SetFontObject, sm, "GameFontHighlightSmall")
sm:SetJustifyH("LEFT")
sm:SetMaxLines(500)
if sm.SetFading then sm:SetFading(false) end
sm:EnableMouseWheel(true)

-- static page (Breakdown / Death)
local page = CreateFrame("Frame", nil, f)
page:SetPoint("TOPLEFT", f, "TOPLEFT", 10, -52)
page:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -10, 26)
page:Hide()
local pageText = page:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
pageText:SetPoint("TOPLEFT", page, "TOPLEFT", 0, 0)
pageText:SetPoint("BOTTOMRIGHT", page, "BOTTOMRIGHT", 0, 0)
pageText:SetJustifyH("LEFT")
if pageText.SetJustifyV then pageText:SetJustifyV("TOP") end

-- footer
local foot = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
foot:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 10, 8)
foot:SetTextColor(0.5, 0.55, 0.6)
foot:SetText("Mouse wheel scrolls (Shift = faster). Drag the corner to resize.")
local bottomB = flat(f, 74, 16, "Jump to end")
bottomB:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -22, 6)
bottomB:Hide()
bottomB:SetScript("OnClick", function() if sm.ScrollToBottom then sm:ScrollToBottom() end; bottomB:Hide() end)

local function atBottom()
  if sm.AtBottom then local ok, r = pcall(sm.AtBottom, sm); if ok then return r end end
  if sm.GetScrollOffset then local ok, r = pcall(sm.GetScrollOffset, sm); if ok then return r == 0 end end
  return true
end
sm:SetScript("OnMouseWheel", function(self, delta)
  local n = IsShiftKeyDown() and 10 or 3
  for _ = 1, n do if delta > 0 then self:ScrollUp() else self:ScrollDown() end end
  if atBottom() then bottomB:Hide() else bottomB:Show() end
end)

-- resize grip
local grip = CreateFrame("Button", nil, f)
grip:SetWidth(14); grip:SetHeight(14)
grip:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -2, 2)
local gt = S(grip, "OVERLAY", 0.4, 0.8, 1, 0.6); gt:SetAllPoints(grip)
grip:SetScript("OnMouseDown", function() pcall(f.StartSizing, f, "BOTTOMRIGHT") end)
grip:SetScript("OnMouseUp", function() f:StopMovingOrSizing(); savePos(); if mode ~= "Live" then FC.LogRender() end end)

-- ------------------------------------------------------------ formatting
local function fmtTime(t)
  t = math.max(0, t or 0)
  if t < 60 then return string.format("%4.1fs", t) end
  t = math.floor(t)
  return string.format("%d:%02d", math.floor(t / 60), t % 60)
end

local iconCache = {}
local function icon(spell)
  if not spell then return "" end
  local c = iconCache[spell]
  if c == nil then
    local tex
    if C_Spell and C_Spell.GetSpellTexture then local ok, r = pcall(C_Spell.GetSpellTexture, spell); if ok then tex = r end end
    if not tex and GetSpellTexture then local ok, r = pcall(GetSpellTexture, spell); if ok then tex = r end end
    if FC.Clean then tex = FC.Clean(tex) end
    c = tex and ("|T" .. tex .. ":13:13:0:0|t ") or false
    iconCache[spell] = c
  end
  return c or ""
end

local function line(e)
  return "|cff6f7a85" .. fmtTime(e.t) .. "|r " .. icon(e.spell) .. (COLOR[e.kind] or "|cffffffff") .. e.text .. "|r"
end

-- a coloured bar made from a plain texture
local function bar(frac, r, g, b, maxw)
  local w = math.max(1, math.floor((maxw or 120) * math.max(0, math.min(1, frac))))
  return string.format("|TInterface\\Buttons\\WHITE8X8:9:%d:0:0:8:8:0:8:0:8:%d:%d:%d|t", w,
    math.floor(r * 255), math.floor(g * 255), math.floor(b * 255))
end

-- ------------------------------------------------------------ fight history
local function current()
  if viewIdx == 0 then
    return { buf = FC.logBuf, f = FC.fight, live = FC.fight ~= nil, label = FC.fight and "Now" or "Last",
      entry = FC.logHistory[1] and (FC.logHistory[1].buf == FC.logBuf) and FC.logHistory[1] or nil }
  end
  local h = FC.logHistory[viewIdx]
  return h and { buf = h.buf, entry = h, label = "-" .. viewIdx } or { buf = {}, label = "?" }
end

-- Called by Core when a fight ends.
function FC.LogArchive(fight, s, key)
  local spells = {}
  for n, r in pairs(fight.spells or {}) do spells[n] = { c = r.c, d = r.d, h = r.h, cr = r.cr, hits = r.hits } end
  local entry = { buf = FC.logBuf, spells = spells, takenBy = fight.takenBy or {}, dmg = fight.dmg, heal = fight.heal,
    taken = fight.taken, dur = s.dur, dps = s.dps, target = fight.target, recorded = key ~= nil, death = FC.deathRecap and FC.deathRecap.fightStart == fight.start and FC.deathRecap or nil }
  table.insert(FC.logHistory, 1, entry)
  while #FC.logHistory > MAX_HISTORY do table.remove(FC.logHistory) end
  viewIdx = 0
  if f:IsShown() then FC.LogRender() end
end

-- ------------------------------------------------------------ pages
local function breakdownText(c)
  local src = c.entry or (c.f and { spells = c.f.spells, takenBy = c.f.takenBy, dmg = c.f.dmg, heal = c.f.heal, taken = c.f.taken })
  if not src then return "|cff9aa0a6No fight to break down yet.|r" end
  local W = math.max(60, math.floor(((f:GetWidth() or 430) - 250)))
  local out = {}
  local dmg, heal = {}, {}
  for n, r in pairs(src.spells or {}) do
    if (r.d or 0) > 0 then table.insert(dmg, { n, r }) end
    if (r.h or 0) > 0 then table.insert(heal, { n, r }) end
  end
  table.sort(dmg, function(a, b) return a[2].d > b[2].d end)
  table.sort(heal, function(a, b) return a[2].h > b[2].h end)
  local totalD = 0
  for _, x in ipairs(dmg) do totalD = totalD + x[2].d end
  if #dmg > 0 then
    table.insert(out, "|cffffd100Damage by ability|r")
    for i = 1, math.min(7, #dmg) do
      local n, r = dmg[i][1], dmg[i][2]
      local crit = (r.hits and r.hits > 0) and string.format("  |cff9aa0a6%d%% crit|r", math.floor(100 * (r.cr or 0) / r.hits + 0.5)) or ""
      local casts = (r.c and r.c > 0) and string.format("  |cff9aa0a6x%d|r", r.c) or ""
      table.insert(out, string.format("%s %s%s %3.0f%%  %s%s%s", bar(r.d / dmg[1][2].d, 0.9, 0.75, 0.3, W), icon(string.gsub(n, "^Pet: ", "")),
        n, 100 * r.d / math.max(totalD, 1), math.floor(r.d), crit, casts))
    end
  else
    local casts = {}
    for n, r in pairs(src.spells or {}) do if (r.c or 0) > 0 then table.insert(casts, { n, r.c }) end end
    table.sort(casts, function(a, b) return a[2] > b[2] end)
    if #casts > 0 then
      table.insert(out, "|cffffd100Casts|r |cff9aa0a6" .. (c.live and "(damage per ability is filled in when the fight ends on this client)" or "(this client didn't report damage per ability)") .. "|r")
      for i = 1, math.min(7, #casts) do
        table.insert(out, string.format("%s %s%s  x%d", bar(casts[i][2] / casts[1][2], 0.6, 0.7, 0.8, W), icon(casts[i][1]), casts[i][1], casts[i][2]))
      end
    end
  end
  if #heal > 0 then
    table.insert(out, "\n|cffffd100Healing|r")
    for i = 1, math.min(3, #heal) do
      table.insert(out, string.format("%s %s%s  %d", bar(heal[i][2].h / heal[1][2].h, 0.37, 0.88, 0.54, W), icon(heal[i][1]), heal[i][1], math.floor(heal[i][2].h)))
    end
  end
  local tb = {}
  for n, v in pairs(src.takenBy or {}) do table.insert(tb, { n, v }) end
  table.sort(tb, function(a, b) return a[2] > b[2] end)
  if #tb > 0 then
    table.insert(out, "\n|cffffd100What hurt you|r")
    for i = 1, math.min(4, #tb) do
      table.insert(out, string.format("%s %s  %d", bar(tb[i][2] / tb[1][2], 1, 0.42, 0.42, W), tb[i][1], math.floor(tb[i][2])))
    end
  elseif (src.taken or 0) > 0 then
    table.insert(out, string.format("\n|cffffd100Damage taken|r %d |cff9aa0a6(this client doesn't say who from)|r", math.floor(src.taken)))
  end
  if #out == 0 then return "|cff9aa0a6Nothing recorded for this fight yet.|r" end
  return table.concat(out, "\n")
end

local function deathText(c)
  local d = (c.entry and c.entry.death) or (viewIdx == 0 and FC.deathRecap) or nil
  if not d then return "|cff9aa0a6No death in this fight. When you die, the last seconds before it show here.|r" end
  local out = { "|cffff4040You died|r" .. (d.killer and (" - the last hit came from |cffffffff" .. d.killer .. "|r") or "") .. ".", "" }
  for _, l in ipairs(d.lines) do table.insert(out, l) end
  table.insert(out, "")
  for _, l in ipairs(d.advice or {}) do table.insert(out, "|cffffa633Coach:|r " .. l) end
  return table.concat(out, "\n")
end

local function setMode(m)
  mode = m
  for name, b in pairs(views) do restyle(b, name == m) end
  local live = (m == "Live")
  for _, b in pairs(toggles) do if live then b:Show() else b:Hide() end end
  if live then sm:Show(); page:Hide() else sm:Hide(); page:Show(); bottomB:Hide() end
  FC.LogRender()
end
for name, b in pairs(views) do b:SetScript("OnClick", function() setMode(name) end) end

function FC.LogRender()
  local c = current()
  fightLabel:SetText(viewIdx == 0 and (FC.fight and "Now" or "Last") or ("Fight -" .. viewIdx))
  restyle(prevB, viewIdx < #FC.logHistory - ((FC.logHistory[1] and FC.logHistory[1].buf == FC.logBuf) and 1 or 0))
  restyle(nextB, viewIdx > 0)
  if mode == "Live" then
    sm:Clear()
    for _, e in ipairs(c.buf or {}) do
      if shown(e.kind) then sm:AddMessage(line(e)) end
    end
    bottomB:Hide()
  elseif mode == "Breakdown" then
    pageText:SetText(breakdownText(c))
  else
    pageText:SetText(deathText(c))
  end
end

prevB:SetScript("OnClick", function()
  local offset = (FC.logHistory[1] and FC.logHistory[1].buf == FC.logBuf) and 1 or 0
  if viewIdx < #FC.logHistory - offset then viewIdx = viewIdx + 1; FC.LogRender() end
end)
nextB:SetScript("OnClick", function() if viewIdx > 0 then viewIdx = viewIdx - 1; FC.LogRender() end end)

function FC.LogReset()
  viewIdx = 0
  if sm then sm:Clear() end
end

FC.LogHook = function(e)
  if viewIdx ~= 0 then return end
  if mode == "Live" then
    if shown(e.kind) then
      local wasBottom = atBottom()
      sm:AddMessage(line(e))
      if not wasBottom then bottomB:Show() end
    end
  end
end

clear:SetScript("OnClick", function() FC.logBuf = {}; viewIdx = 0; sm:Clear(); FC.LogRender() end)

-- ------------------------------------------------------------ health, meter-mode events, deaths
local hpMark = 100
local recent = {}     -- last ~25 taken/heal/health lines for the death recap
local function remember(e)
  if e.kind == "taken" or e.kind == "heal" or e.kind == "health" or (e.kind == "aura" and string.find(e.text, "^Debuff on you")) then
    table.insert(recent, e)
    if #recent > 25 then table.remove(recent, 1) end
  end
end
local baseHook = FC.LogHook
FC.LogHook = function(e) remember(e); baseHook(e) end

local function healthCheck()
  if not FC.fight then hpMark = 100; return end
  local frac = FC.HealthFrac and FC.HealthFrac()
  if not frac then return end
  local p = math.max(0, math.floor(frac * 100 + 0.5))
  for _, th in ipairs({ 75, 50, 25, 10 }) do
    if p <= th and hpMark > th then
      FC.Log("health", (th <= 25 and "|cffff3030" or "") .. "Your health is down to " .. p .. "%" .. (th <= 25 and "|r" or ""))
      hpMark = th
      break
    end
  end
  if p >= hpMark + 15 then hpMark = math.min(100, math.floor(p / 25) * 25 + 25) end
end

local COMBAT_WORDS = { DODGE = "You dodge", PARRY = "You parry", MISS = "An attack misses you", BLOCK = "You block",
  ABSORB = "Damage absorbed", RESIST = "You resist", IMMUNE = "Immune" }
local function unitCombat(unit, action, descriptor, amount)
  if not FC.fight or not (FC.UsingMeter and FC.UsingMeter()) then return end
  local clean = FC.Clean or function(v) return v end
  action, descriptor, amount = clean(action), clean(descriptor), clean(amount)
  if type(action) ~= "string" then return end
  local crit = (descriptor == "CRITICAL" or descriptor == "CRUSHING") and (" |cffffd100(" .. string.lower(descriptor) .. ")|r") or ""
  local n = type(amount) == "number" and math.floor(amount) or nil
  if unit == "player" then
    if action == "WOUND" and n and n > 0 then
      FC.Log("taken", (FC.BigHitTag and FC.BigHitTag(n) or "") .. "You take " .. n .. " damage" .. crit)
    elseif action == "HEAL" and n and n > 0 then
      FC.Log("heal", "You are healed for " .. n .. crit)
    elseif COMBAT_WORDS[action] then
      FC.Log("taken", COMBAT_WORDS[action])
    end
  elseif unit == "target" and not (IsInGroup and IsInGroup()) then
    if action == "WOUND" and n and n > 0 then
      FC.Log("dealt", "Your target takes " .. n .. crit)
    elseif action == "DODGE" or action == "PARRY" or action == "MISS" or action == "BLOCK" then
      FC.Log("dealt", "|cffff9040Your target " .. string.lower(action) .. (action == "MISS" and "es" or "s") .. " an attack|r")
    end
  end
end

local function onDeath()
  local fight = FC.fight
  local now = GetTime()
  local lines, killer = {}, nil
  for _, e in ipairs(recent) do
    if now - (e.at or now) <= 12 then table.insert(lines, line(e)) end
  end
  for i = #recent, 1, -1 do
    local plain = string.gsub(string.gsub(recent[i].text, "|c%x%x%x%x%x%x%x%x", ""), "|r", "")
    plain = string.gsub(plain, "^BIG HIT ", "")
    local m = string.match(plain, "^(.-) hits you")
    if m then killer = m; break end
  end
  local advice = {}
  local g = FC.GetGuide and FC.GetGuide()
  local def = {}
  for _, n in ipairs((g and g.defensives) or {}) do if FC.spellIndex and FC.spellIndex[n] then table.insert(def, n) end end
  local usedDef = false
  for _, n in ipairs(def) do if FC.lastCast and FC.lastCast[n] and now - FC.lastCast[n] < 20 then usedDef = true end end
  if #def > 0 and not usedDef then table.insert(advice, "You didn't use " .. table.concat(def, " or ") .. " before dying. Press it when health drops under half.") end
  local bigs = 0
  for _, e in ipairs(recent) do if now - (e.at or now) <= 12 and string.find(e.text, "BIG HIT", 1, true) then bigs = bigs + 1 end end
  if bigs >= 2 then table.insert(advice, "You took " .. bigs .. " big hits in a row. Interrupt, stun or move away from that enemy.") end
  if #lines == 0 then table.insert(lines, "|cff9aa0a6No events were recorded before the death.|r") end
  if #advice == 0 then table.insert(advice, "Ask the coach \"why did I die\" for more.") end
  FC.deathRecap = { lines = lines, killer = killer, advice = advice, at = time(), fightStart = fight and fight.start }
  ForeverCoachDB.lastDeath = { at = time(), killer = killer, advice = advice }
  FC.Log("taken", "|cffff4040You died.|r Open the Death view in the combat log for a recap.")
  if fight then
    if not fight.deathSeen then fight.deaths = (fight.deaths or 0) + 1; fight.deathSeen = true end
  else
    -- combat already ended (it usually does as you die): fix up the fight just recorded
    local h = FC.logHistory[1]
    if h and h.buf == FC.logBuf then
      if not h.death then h.death = FC.deathRecap end
      local last = ForeverCoachDB.last
      if h.recorded and last and (last.deaths or 0) == 0 then last.deaths = 1 end
    end
  end
  if FC.AgentSay then
    local msg = { "You died" .. (killer and (" - the last hit came from " .. killer) or "") .. "." }
    for _, a in ipairs(advice) do table.insert(msg, a) end
    table.insert(msg, "The combat log's Death view shows the last seconds.")
    FC.AgentSay("death", msg, 60)
  end
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("UNIT_HEALTH")
ev:RegisterEvent("UNIT_COMBAT")
ev:RegisterEvent("PLAYER_DEAD")
ev:SetScript("OnEvent", function(self, event, unit, a2, a3, a4)
  if event == "UNIT_HEALTH" then
    if unit == "player" then pcall(healthCheck) end
  elseif event == "UNIT_COMBAT" then
    if unit == "player" or unit == "target" then pcall(unitCombat, unit, a2, a3, a4) end
  elseif event == "PLAYER_DEAD" then
    pcall(onDeath)
  end
end)

-- ------------------------------------------------------------ header totals, refreshed twice a second while visible
local acc = 0
f:SetScript("OnUpdate", function(self, dt)
  acc = acc + dt
  if acc < 0.5 then return end
  acc = 0
  local ok, d, h, t, dur = pcall(FC.LiveTotals)
  if ok and d then
    totals:SetText(string.format("Fight %s   DPS |cffffffff%.0f|r   HPS |cffffffff%.0f|r   Damage taken/s |cffffffff%.0f|r",
      fmtTime(dur), d / dur, h / dur, t / dur))
  elseif FC.fight then
    totals:SetText("Fight " .. fmtTime(GetTime() - FC.fight.start) .. "   (damage totals are hidden by the game during combat on this client)")
  elseif FC.lastLine then
    totals:SetText(FC.lastLine)
  end
  if mode == "Breakdown" and FC.fight and viewIdx == 0 then pageText:SetText(breakdownText(current())) end
end)

function FC.LogOpen(view)
  ForeverCoachDB = ForeverCoachDB or {}
  if not f.placed then
    local p = ForeverCoachDB.logPos
    if p then f:ClearAllPoints(); pcall(f.SetPoint, f, p[1], UIParent, p[2], p[3], p[4]) end
    local sz = ForeverCoachDB.logSize
    if sz then pcall(f.SetWidth, f, sz[1]); pcall(f.SetHeight, f, sz[2]) end
    f.placed = true
  end
  for _, k in ipairs(KINDS) do restyle(toggles[k[1]], filter()[k[1]] ~= false) end
  setMode(view or mode)
  f:Show()
end
function FC.LogToggle()
  if f:IsShown() then f:Hide() else FC.LogOpen() end
end
function FC.LogIsShown() return f:IsShown() end
