-- Minimap button (Vanilla 1.12)
local FC = ForeverCoach

local b = CreateFrame("Button", "ForeverCoachMinimapButton", Minimap)
b:SetWidth(31); b:SetHeight(31)
b:SetFrameStrata("MEDIUM")
b:SetFrameLevel(8)
b:RegisterForClicks("LeftButtonUp", "RightButtonUp")
b:RegisterForDrag("LeftButton")
b:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

local icon = b:CreateTexture(nil, "BACKGROUND")
icon:SetTexture("Interface\\Icons\\INV_Misc_Book_09")
icon:SetWidth(20); icon:SetHeight(20)
icon:SetPoint("CENTER", b, "CENTER", 0, 1)

local border = b:CreateTexture(nil, "OVERLAY")
border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
border:SetWidth(53); border:SetHeight(53)
border:SetPoint("TOPLEFT", b, "TOPLEFT", 0, 0)

local function place(angle)
  local r = Minimap:GetWidth() / 2 + 10
  b:ClearAllPoints()
  b:SetPoint("CENTER", Minimap, "CENTER", r * math.cos(angle), r * math.sin(angle))
end

local function angleDB()
  ForeverCoachDB = ForeverCoachDB or {}
  return ForeverCoachDB.minimapAngle or math.rad(200)
end

b:SetScript("OnDragStart", function(self, arg1, arg2) self.dragging = true end)
b:SetScript("OnDragStop", function(self, arg1, arg2) self.dragging = false end)
b:SetScript("OnUpdate", function(self, arg1, arg2)
  if not self.dragging then return end
  local mx, my = Minimap:GetCenter()
  local cx, cy = GetCursorPosition()
  local s = Minimap:GetEffectiveScale()
  local a = math.atan2(cy / s - my, cx / s - mx)
  ForeverCoachDB.minimapAngle = a
  place(a)
end)

b:SetScript("OnClick", function(self, arg1, arg2)
  if arg1 == "RightButton" then
    FC.opts.hints = not FC.opts.hints
    ForeverCoachDB.hints = FC.opts.hints
    FC.Print("Live hints " .. (FC.opts.hints and "on." or "off."))
  elseif IsAltKeyDown() then
    FC.LogToggle()
  elseif IsShiftKeyDown() then
    FC.UI.Open("Stats")
  elseif IsControlKeyDown() then
    FC.UI.Open("Gear")
  else
    FC.UI.Toggle()
  end
end)

b:SetScript("OnEnter", function(self, arg1, arg2)
  GameTooltip:SetOwner(self, "ANCHOR_LEFT")
  GameTooltip:AddLine("ForeverCoach", 0.4, 0.8, 1)
  GameTooltip:AddLine("Left-click: open window", 1, 1, 1)
  GameTooltip:AddLine("Ctrl-click: gear advice", 1, 1, 1)
  GameTooltip:AddLine("Shift-click: stats", 1, 1, 1)
  GameTooltip:AddLine("Alt-click: combat log", 1, 1, 1)
  GameTooltip:AddLine("Right-click: hints " .. (FC.opts.hints and "(on)" or "(off)"), 1, 1, 1)
  GameTooltip:AddLine("Drag to move", 0.6, 0.6, 0.6)
  GameTooltip:Show()
end)
b:SetScript("OnLeave", function(self, arg1, arg2) GameTooltip:Hide() end)

local init = CreateFrame("Frame")
init:RegisterEvent("PLAYER_LOGIN")
init:SetScript("OnEvent", function(self, arg1, arg2) place(angleDB()); FC.ApplyMinimapVisibility() end)
place(math.rad(200))

-- /fc minimap: bring the button back (also resets its position)
function FC.MinimapReset()
  ForeverCoachDB = ForeverCoachDB or {}
  ForeverCoachDB.minimapAngle = math.rad(200)
  place(ForeverCoachDB.minimapAngle)
  ForeverCoachDB.hideMinimap = false
  b:SetParent(Minimap)
  b:SetFrameStrata("HIGH")
  b:Show()
  FC.Print("Minimap button reset (bottom-left of the minimap). Drag it where you want it.")
end

function FC.ApplyMinimapVisibility()
  if ForeverCoachDB and ForeverCoachDB.hideMinimap then b:Hide() else b:Show() end
end
