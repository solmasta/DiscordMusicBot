-- Minimap button, plus an optional free-floating on-screen button (same actions).
-- Drawn from plain textures and text, so the icon always shows. No Blizzard templates.
local FC = ForeverCoach

local function dbase()
  ForeverCoachDB = ForeverCoachDB or {}
  return ForeverCoachDB
end

-- One click handler for both buttons.
function FC.ButtonClick(button)
  if button == "RightButton" then
    FC.opts.hints = not FC.opts.hints
    dbase().hints = FC.opts.hints
    FC.Print("Live hints " .. (FC.opts.hints and "on." or "off."))
  elseif IsAltKeyDown and IsAltKeyDown() then
    FC.LogToggle()
  elseif IsShiftKeyDown() then
    FC.UI.Open("Stats")
  elseif IsControlKeyDown() then
    FC.UI.Open("Gear")
  else
    FC.UI.Toggle()
  end
end

local function showTip(self, anchor)
  GameTooltip:SetOwner(self, anchor)
  GameTooltip:AddLine("ForeverCoach", 0.4, 0.8, 1)
  GameTooltip:AddLine("Left-click: open window", 1, 1, 1)
  GameTooltip:AddLine("Ctrl-click: gear advice", 1, 1, 1)
  GameTooltip:AddLine("Shift-click: stats", 1, 1, 1)
  GameTooltip:AddLine("Alt-click: combat log", 1, 1, 1)
  GameTooltip:AddLine("Right-click: hints " .. (FC.opts.hints and "(on)" or "(off)"), 1, 1, 1)
  GameTooltip:AddLine("Drag to move", 0.6, 0.6, 0.6)
  GameTooltip:Show()
end

-- Builds a round button: dark disc, cyan "FC", standard ring border.
local function makeButton(name, parent, size)
  local b = CreateFrame("Button", name, parent)
  b:SetWidth(size); b:SetHeight(size)
  b:SetFrameStrata("MEDIUM")
  b:SetFrameLevel(8)
  b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
  b:RegisterForDrag("LeftButton")
  b:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

  local disc = b:CreateTexture(nil, "BACKGROUND")
  disc:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
  disc:SetWidth(size * 0.64); disc:SetHeight(size * 0.64)
  disc:SetPoint("CENTER", b, "CENTER", 0, 1)

  local ring = b:CreateTexture(nil, "OVERLAY")
  ring:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
  ring:SetWidth(size * 1.7); ring:SetHeight(size * 1.7)
  ring:SetPoint("TOPLEFT", b, "TOPLEFT", 0, 0)

  local label = b:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
  label:SetPoint("CENTER", b, "CENTER", 0, 1)
  label:SetText("FC")
  label:SetTextColor(0.4, 0.8, 1)
  b.label = label

  b:SetScript("OnClick", function(self, button) FC.ButtonClick(button) end)
  b:SetScript("OnLeave", function() GameTooltip:Hide() end)
  return b
end

-- ------------------------------------------------------------ minimap button
local b = makeButton("ForeverCoachMinimapButton", Minimap, 31)
b:SetScript("OnEnter", function(self) showTip(self, "ANCHOR_LEFT") end)

local function place(angle)
  local w = Minimap:GetWidth() / 2
  local h = Minimap:GetHeight() / 2
  local x, y = math.cos(angle), math.sin(angle)
  local shape = GetMinimapShape and GetMinimapShape() or "ROUND"
  b:ClearAllPoints()
  if shape == "SQUARE" then
    local m = math.max(math.abs(x), math.abs(y))
    if m < 0.01 then m = 1 end
    b:SetPoint("CENTER", Minimap, "CENTER", (x / m) * (w + 4), (y / m) * (h + 4))
  else
    local r = w + 10
    b:SetPoint("CENTER", Minimap, "CENTER", r * x, r * y)
  end
end

local function angleDB() return dbase().minimapAngle or math.rad(200) end

b:SetScript("OnDragStart", function(self) self.dragging = true end)
b:SetScript("OnDragStop", function(self) self.dragging = false end)
b:SetScript("OnUpdate", function(self)
  if not self.dragging then return end
  local mx, my = Minimap:GetCenter()
  local cx, cy = GetCursorPosition()
  if type(mx) ~= "number" or type(cx) ~= "number" then return end
  local s = Minimap:GetEffectiveScale()
  local a = math.atan2(cy / s - my, cx / s - mx)
  dbase().minimapAngle = a
  place(a)
end)

-- ------------------------------------------------------------ floating button
local fb = makeButton("ForeverCoachFloatButton", UIParent, 38)
fb:SetPoint("CENTER", UIParent, "CENTER", 0, 200)
fb:SetMovable(true)
fb:SetClampedToScreen(true)
fb:SetScript("OnEnter", function(self) showTip(self, "ANCHOR_RIGHT") end)
fb:SetScript("OnDragStart", function(self) self:StartMoving() end)
fb:SetScript("OnDragStop", function(self)
  self:StopMovingOrSizing()
  local ok, p, _, rp, x, y = pcall(self.GetPoint, self)
  if ok and p then dbase().floatPos = { p, rp, x, y } end
end)
fb:Hide()

function FC.ApplyFloatVisibility()
  local p = dbase().floatPos
  if p and not fb.placed then
    fb:ClearAllPoints()
    pcall(fb.SetPoint, fb, p[1], UIParent, p[2], p[3], p[4])
    fb.placed = true
  end
  if dbase().showFloat then fb:Show() else fb:Hide() end
end

-- Button turns orange while you are in a fight.
local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LOGIN")
ev:RegisterEvent("PLAYER_REGEN_DISABLED")
ev:RegisterEvent("PLAYER_REGEN_ENABLED")
ev:SetScript("OnEvent", function(self, event)
  if event == "PLAYER_LOGIN" then
    place(angleDB()); FC.ApplyMinimapVisibility(); FC.ApplyFloatVisibility()
    return
  end
  local fight = (event == "PLAYER_REGEN_DISABLED")
  for _, btn in ipairs({ b, fb }) do
    if fight then btn.label:SetTextColor(1, 0.65, 0.2) else btn.label:SetTextColor(0.4, 0.8, 1) end
  end
end)
place(math.rad(200))

-- /fc minimap: bring the button back (also resets its position)
function FC.MinimapReset()
  local db = dbase()
  db.minimapAngle = math.rad(200)
  place(db.minimapAngle)
  db.hideMinimap = false
  b:SetParent(Minimap)
  b:SetFrameStrata("HIGH")
  b:Show()
  FC.Print("Minimap button reset (bottom-left of the minimap). Drag it where you want it. If you still can't see it, turn on the on-screen button in Settings.")
end

function FC.ApplyMinimapVisibility()
  if dbase().hideMinimap then b:Hide() else b:Show() end
end
