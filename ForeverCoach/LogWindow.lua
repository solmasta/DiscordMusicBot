-- Live combat log window: a small movable window that shows what is happening during a fight.
-- Plain frames only (no Blizzard templates). Open with /fc log, Alt-click the minimap button,
-- or the "Log" button in the main window.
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
local COLOR = {}
for _, k in ipairs(KINDS) do COLOR[k[1]] = k[3] end

local function filter()
  ForeverCoachDB = ForeverCoachDB or {}
  ForeverCoachDB.logFilter = ForeverCoachDB.logFilter or {}
  return ForeverCoachDB.logFilter
end
local function shown(kind)
  if kind == "sys" then return true end
  return filter()[kind] ~= false
end

local f = CreateFrame("Frame", "ForeverCoachLogWindow", UIParent)
f:SetWidth(400); f:SetHeight(270)
f:SetPoint("RIGHT", UIParent, "RIGHT", -30, 0)
f:SetFrameStrata("MEDIUM")
f:SetMovable(true)
f:SetClampedToScreen(true)
f:EnableMouse(true)
f:Hide()
S(f, "BACKGROUND", 0.05, 0.06, 0.08, 0.92):SetAllPoints(f)
FC.UI.Border(f, 0.25, 0.30, 0.38, 1)

local header = CreateFrame("Frame", nil, f)
header:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
header:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, 0)
header:SetHeight(26)
header:EnableMouse(true)
header:RegisterForDrag("LeftButton")
header:SetScript("OnDragStart", function() f:StartMoving() end)
header:SetScript("OnDragStop", function()
  f:StopMovingOrSizing()
  local ok, p, _, rp, x, y = pcall(f.GetPoint, f)
  if ok and p then ForeverCoachDB.logPos = { p, rp, x, y } end
end)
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

local close = flat(header, 20, 18, "x")
close:SetPoint("RIGHT", header, "RIGHT", -6, 0)
close:SetScript("OnClick", function() f:Hide() end)
local clear = flat(header, 46, 18, "Clear")
clear:SetPoint("RIGHT", close, "LEFT", -6, 0)

-- live totals line
local totals = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
totals:SetPoint("TOPLEFT", f, "TOPLEFT", 10, -32)
totals:SetPoint("RIGHT", f, "RIGHT", -10, 0)
totals:SetJustifyH("LEFT")
totals:SetTextColor(0.7, 0.75, 0.8)
totals:SetText("No fight yet. Start fighting and events show here.")

-- filter toggles
local toggles = {}
local function restyle(b, on)
  b.bg:SetAlpha(on and 1 or 0.35)
  b.text:SetTextColor(on and 1 or 0.55, on and 1 or 0.55, on and 1 or 0.55)
end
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

-- message area
local sm = CreateFrame("ScrollingMessageFrame", nil, f)
sm:SetPoint("TOPLEFT", f, "TOPLEFT", 10, -74)
sm:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -10, 24)
pcall(sm.SetFontObject, sm, "GameFontHighlightSmall")
sm:SetJustifyH("LEFT")
sm:SetMaxLines(500)
if sm.SetFading then sm:SetFading(false) end
sm:EnableMouseWheel(true)
sm:SetScript("OnMouseWheel", function(self, delta)
  local n = IsShiftKeyDown() and 10 or 3
  for _ = 1, n do if delta > 0 then self:ScrollUp() else self:ScrollDown() end end
end)

local hint = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
hint:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 10, 8)
hint:SetTextColor(0.5, 0.55, 0.6)
hint:SetText("Mouse wheel scrolls (Shift = faster). Drag the title bar to move.")

local function fmtTime(t)
  t = math.max(0, math.floor(t))
  return string.format("%d:%02d", math.floor(t / 60), t % 60)
end
local function line(e)
  return "|cff6f7a85" .. fmtTime(e.t) .. "|r " .. (COLOR[e.kind] or "|cffffffff") .. e.text .. "|r"
end

function FC.LogRender()
  sm:Clear()
  for _, e in ipairs(FC.logBuf) do
    if shown(e.kind) then sm:AddMessage(line(e)) end
  end
end

function FC.LogReset() if sm then sm:Clear() end end

FC.LogHook = function(e)
  if shown(e.kind) then sm:AddMessage(line(e)) end
end

clear:SetScript("OnClick", function() FC.logBuf = {}; sm:Clear() end)

-- header totals, refreshed twice a second while visible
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
end)

function FC.LogOpen()
  ForeverCoachDB = ForeverCoachDB or {}
  local p = ForeverCoachDB.logPos
  if p and not f.placed then
    f:ClearAllPoints()
    pcall(f.SetPoint, f, p[1], UIParent, p[2], p[3], p[4])
    f.placed = true
  end
  for _, k in ipairs(KINDS) do restyle(toggles[k[1]], filter()[k[1]] ~= false) end
  FC.LogRender()
  f:Show()
end
function FC.LogToggle()
  if f:IsShown() then f:Hide() else FC.LogOpen() end
end
function FC.LogIsShown() return f:IsShown() end
