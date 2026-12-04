-- Main window (Vanilla 1.12): Coach / Stats / Build / Settings tabs.
-- Reuses the chat-printing functions by capturing their output into the window.
local FC = ForeverCoach

local TABS = { "Coach", "Stats", "Gear", "Build", "Settings" }
local current = "Coach"
local clearArmed = 0

local function capture(fn)
  local buf = {}
  local old = FC.Print
  FC.Print = function(m) table.insert(buf, m) end
  local ok = pcall(fn)
  FC.Print = old
  if not ok then table.insert(buf, "(could not build this page)") end
  return table.concat(buf, "\n")
end

local f = CreateFrame("Frame", "ForeverCoachWindow", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
f:SetWidth(480); f:SetHeight(400)
f:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
f:SetFrameStrata("DIALOG")
f:SetMovable(true)
f:EnableMouse(true)
f:RegisterForDrag("LeftButton")
f:SetScript("OnDragStart", function(self, arg1, arg2) self:StartMoving() end)
f:SetScript("OnDragStop", function(self, arg1, arg2) self:StopMovingOrSizing() end)
if f.SetBackdrop then f:SetBackdrop({
  bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
  edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
  tile = true, tileSize = 32, edgeSize = 32,
  insets = { left = 11, right = 12, top = 12, bottom = 11 },
}) end
f:Hide()
if UISpecialFrames then table.insert(UISpecialFrames, "ForeverCoachWindow") end

local title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("TOP", f, "TOP", 0, -18)
title:SetText("ForeverCoach")

local sub = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
sub:SetPoint("TOP", title, "BOTTOM", 0, -4)

local close = CreateFrame("Button", "ForeverCoachWindowClose", f, "UIPanelCloseButton")
close:SetPoint("TOPRIGHT", f, "TOPRIGHT", -8, -8)

-- Scrolling text area
local sf
do
  local ok, res = pcall(CreateFrame, "ScrollFrame", "ForeverCoachScroll", f, "UIPanelScrollFrameTemplate")
  sf = (ok and res) or CreateFrame("ScrollFrame", "ForeverCoachScroll", f)
end
sf:EnableMouseWheel(true)
sf:SetScript("OnMouseWheel", function(self, delta)
  local cur, max = self:GetVerticalScroll(), self:GetVerticalScrollRange()
  local n = cur - delta * 30
  if n < 0 then n = 0 end
  if n > max then n = max end
  self:SetVerticalScroll(n)
end)
sf:SetPoint("TOPLEFT", f, "TOPLEFT", 22, -88)
sf:SetWidth(410); sf:SetHeight(270)
local child = CreateFrame("Frame", "ForeverCoachScrollChild", sf)
child:SetWidth(400); child:SetHeight(270)
sf:SetScrollChild(child)
local body = child:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
body:SetPoint("TOPLEFT", child, "TOPLEFT", 0, 0)
body:SetWidth(395)
body:SetJustifyH("LEFT")
body:SetJustifyV("TOP")

-- Settings controls
local settings = CreateFrame("Frame", "ForeverCoachSettings", f)
settings:SetPoint("TOPLEFT", f, "TOPLEFT", 26, -92)
settings:SetWidth(420); settings:SetHeight(260)
settings:Hide()

local function checkbox(name, y, label, getter, setter)
  local cb = CreateFrame("CheckButton", name, settings, "UICheckButtonTemplate")
  cb:SetPoint("TOPLEFT", settings, "TOPLEFT", 0, y)
  local txt = cb.Text or _G[name .. "Text"]
  if txt then txt:SetText(label) end
  cb:SetScript("OnClick", function(self, arg1, arg2) setter(self:GetChecked() and true or false) end)
  cb.refresh = function() cb:SetChecked(getter()) end
  return cb
end

local cbHints = checkbox("ForeverCoachCheckHints", 0, "Live hints during fights",
  function() return FC.opts.hints end,
  function(v) FC.opts.hints = v; ForeverCoachDB.hints = v end)
local cbMini = checkbox("ForeverCoachCheckMinimap", -30, "Show minimap button",
  function() return not ForeverCoachDB.hideMinimap end,
  function(v) ForeverCoachDB.hideMinimap = not v; if FC.ApplyMinimapVisibility then FC.ApplyMinimapVisibility() end end)

local function button(name, y, label, onclick)
  local b = CreateFrame("Button", name, settings, "UIPanelButtonTemplate")
  b:SetWidth(200); b:SetHeight(24)
  b:SetPoint("TOPLEFT", settings, "TOPLEFT", 4, y)
  b:SetText(label)
  b:SetScript("OnClick", onclick)
  return b
end

button("ForeverCoachBtnMinimap", -75, "Reset minimap button", function()
  if FC.MinimapReset then FC.MinimapReset() end
end)
local clearBtn = button("ForeverCoachBtnClear", -110, "Clear learned data", function()
  if GetTime() - clearArmed < 5 then
    ForeverCoachDB.baselines = {}; ForeverCoachDB.export = {}; ForeverCoachDB.exportBaselines = {}
    ForeverCoachDB.hist = {}; ForeverCoachDB.last = nil
    clearArmed = 0
    self:SetText("Clear learned data")
    FC.Print("Learning data cleared.")
    FC.UI.Refresh()
  else
    clearArmed = GetTime()
    self:SetText("Click again to confirm")
  end
end)

local info = settings:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
info:SetPoint("TOPLEFT", settings, "TOPLEFT", 4, -150)
info:SetWidth(350)
info:SetJustifyH("LEFT")
info:SetText("Hints and tips come from your own fight history plus the built-in guide for your spec. "
  .. "Drag the window to move it; Escape closes it.\n\nChat commands: /fc advice, /fc gear, /fc build, /fc weights, /fc weight <stat> <n>, /fc stats, /fc minimap, /fc hints on|off")

-- Tabs
local tabButtons = {}
local function showTab(name)
  current = name
  FC.UI.Refresh()
end
for i = 1, #TABS do
  local tname = TABS[i]
  local b = CreateFrame("Button", "ForeverCoachTab" .. tname, f, "UIPanelButtonTemplate")
  b:SetWidth(84); b:SetHeight(22)
  b:SetPoint("TOPLEFT", f, "TOPLEFT", 22 + (i - 1) * 88, -58)
  b:SetText(tname)
  b:SetScript("OnClick", function(self, arg1, arg2) showTab(tname) end)
  tabButtons[tname] = b
end

local function pageText(name)
  if name == "Coach" then
    return capture(function() FC.ShowAdvice(true) end)
  elseif name == "Stats" then
    local text = capture(function() FC.Stats() end)
    local s = ForeverCoachDB and ForeverCoachDB.last
    if s then
      text = text .. string.format("\n\nLast fight: %.0fs, DPS %.0f, HPS %.0f, damage taken/s %.0f, idle %.0f%%, deaths %d",
        s.dur, s.dps, s.hps, s.dtps, s.idle, s.deaths)
    end
    return text
  elseif name == "Gear" then
    return capture(function() FC.ShowGear() end)
  elseif name == "Build" then
    return capture(function() FC.ShowBuild() end)
  end
  return ""
end

function FC.UI.Refresh()
  ForeverCoachDB = ForeverCoachDB or {}
  sub:SetText(FC.GetKey())
  for tname, b in pairs(tabButtons) do
    if tname == current then b:Disable() else b:Enable() end
  end
  if current == "Settings" then
    sf:Hide(); settings:Show()
    cbHints.refresh(); cbMini.refresh()
    clearBtn:SetText("Clear learned data")
    return
  end
  settings:Hide(); sf:Show()
  local text = pageText(current)
  if text == "" then text = "Nothing here yet." end
  body:SetText(text)
  local lines = 1
  string.gsub(text, "\n", function() lines = lines + 1 end)
  local h = body.GetStringHeight and body:GetStringHeight() or body:GetHeight()
  if not h or h < lines * 14 then h = lines * 14 + math.floor(string.len(text) / 55) * 14 end
  child:SetHeight(h + 10)
  sf:UpdateScrollChildRect()
end

function FC.UI.IsShown() return f:IsShown() end

function FC.UI.Toggle()
  if f:IsShown() then f:Hide() else FC.UI.Refresh(); f:Show() end
end

function FC.UI.Open(tab)
  if tab then current = tab end
  FC.UI.Refresh(); f:Show()
end
