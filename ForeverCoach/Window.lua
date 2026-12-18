-- Main window: Coach / Stats / Gear / Build / Settings.
-- Built from plain frames and textures only (no Blizzard UI templates), so nothing here
-- can touch Blizzard's protected UI. Pages reuse the chat printers by capturing their output.
local FC = ForeverCoach
local S = FC.UI.Solid

local TABS = { "Agent", "Coach", "Stats", "Gear", "Build", "Settings" }
local BLURB = {
  Agent = "Chat with your coach. It remembers the conversation and speaks up after fights.",
  Coach = "What to do, step by step. Ask the coach anything in the box at the bottom.",
  Stats = "How your recent fights compare with your usual numbers.",
  Gear = "Upgrades found in your bags, scored by your stat weights.",
  Build = "Recommended talent build, how yours compares, and gear problems.",
}
local current = "Agent"
local clearArmed = 0

local ACCENT = { 0.4, 0.8, 1 }
local GOLD = "|cffffd100"
local GREY = "|cff9aa0a6"
local BLUE = "|cff66ccff"

-- ------------------------------------------------------------ text formatting
local function capture(fn)
  local buf = {}
  local old = FC.Print
  FC.Print = function(m) table.insert(buf, m) end
  local ok = pcall(fn)
  FC.Print = old
  if not ok then table.insert(buf, "Couldn't build this page right now. Try again out of combat.") end
  return buf
end

local function pretty(lines)
  local out = {}
  for _, l in ipairs(lines) do
    local num, rest = string.match(l, "^(%d+)%. (.*)$")
    if string.sub(l, 1, 2) == "- " then
      table.insert(out, "  " .. BLUE .. "-|r " .. string.sub(l, 3))
    elseif num then
      table.insert(out, GOLD .. num .. ".|r " .. rest)
    elseif string.find(l, "^Change one with") or string.find(l, "^Weights are generic") or string.find(l, "^Forever's") then
      table.insert(out, GREY .. l .. "|r")
    elseif string.sub(l, -1) == ":" then
      table.insert(out, "\n" .. GOLD .. l .. "|r")
    elseif string.find(l, "^Main focus:") or string.find(l, "^Local coach %- focus:") then
      table.insert(out, GOLD .. l .. "|r")
    else
      table.insert(out, l)
    end
  end
  return table.concat(out, "\n")
end

-- ------------------------------------------------------------ frame
local f = CreateFrame("Frame", "ForeverCoachWindow", UIParent)
f:SetWidth(500); f:SetHeight(440)
f:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
f:SetFrameStrata("DIALOG")
f:SetMovable(true)
f:SetClampedToScreen(true)
f:EnableMouse(true)
f:Hide()
S(f, "BACKGROUND", 0.06, 0.07, 0.09, 0.96):SetAllPoints(f)
FC.UI.Border(f, 0.25, 0.30, 0.38, 1)

-- header (drag handle)
local header = CreateFrame("Frame", nil, f)
header:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0)
header:SetPoint("TOPRIGHT", f, "TOPRIGHT", 0, 0)
header:SetHeight(46)
header:EnableMouse(true)
header:RegisterForDrag("LeftButton")
header:SetScript("OnDragStart", function() f:StartMoving() end)
header:SetScript("OnDragStop", function() f:StopMovingOrSizing() end)
S(header, "BACKGROUND", 0.10, 0.12, 0.16, 1):SetAllPoints(header)
local stripe = S(header, "ARTWORK", ACCENT[1], ACCENT[2], ACCENT[3], 1)
stripe:SetPoint("BOTTOMLEFT", header, "BOTTOMLEFT", 0, 0)
stripe:SetPoint("BOTTOMRIGHT", header, "BOTTOMRIGHT", 0, 0)
stripe:SetHeight(2)

local title = header:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
title:SetPoint("TOPLEFT", header, "TOPLEFT", 16, -9)
title:SetText("ForeverCoach")
local sub = header:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
sub:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -2)
sub:SetTextColor(0.6, 0.65, 0.7)

-- generic flat button
local function flatButton(parent, w, h, label)
  local b = CreateFrame("Button", nil, parent)
  b:SetWidth(w); b:SetHeight(h)
  b.bg = S(b, "BACKGROUND", 0.14, 0.17, 0.22, 1); b.bg:SetAllPoints(b)
  b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  b.text:SetPoint("CENTER", b, "CENTER", 0, 0)
  b.text:SetText(label)
  b:SetScript("OnEnter", function(self) if not self.active then self.bg:SetAlpha(1); self.text:SetTextColor(ACCENT[1], ACCENT[2], ACCENT[3]) end end)
  b:SetScript("OnLeave", function(self) if not self.active then self.text:SetTextColor(1, 1, 1) end end)
  b.SetLabel = function(self, t) self.text:SetText(t) end
  return b
end

local close = flatButton(header, 26, 26, "x")
close:SetPoint("TOPRIGHT", header, "TOPRIGHT", -10, -10)
close:SetScript("OnClick", function() f:Hide() end)
local logBtn = flatButton(header, 44, 26, "Log")
logBtn:SetPoint("RIGHT", close, "LEFT", -6, 0)
logBtn:SetScript("OnClick", function() if FC.LogToggle then FC.LogToggle() end end)

-- ------------------------------------------------------------ tabs
local tabButtons = {}
local tabBar = CreateFrame("Frame", nil, f)
tabBar:SetPoint("TOPLEFT", f, "TOPLEFT", 14, -54)
tabBar:SetWidth(472); tabBar:SetHeight(26)
local TW = 75
for i = 1, #TABS do
  local tname = TABS[i]
  local b = flatButton(tabBar, TW, 26, tname)
  b.name = tname
  b:SetPoint("TOPLEFT", tabBar, "TOPLEFT", (i - 1) * (TW + 4), 0)
  b.under = S(b, "ARTWORK", ACCENT[1], ACCENT[2], ACCENT[3], 1)
  b.under:SetPoint("BOTTOMLEFT", b, "BOTTOMLEFT", 0, 0)
  b.under:SetPoint("BOTTOMRIGHT", b, "BOTTOMRIGHT", 0, 0)
  b.under:SetHeight(2); b.under:Hide()
  b:SetScript("OnClick", function() current = tname; FC.UI.Refresh() end)
  tabButtons[tname] = b
end

-- blurb under the tabs
local blurb = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
blurb:SetPoint("TOPLEFT", f, "TOPLEFT", 18, -90)
blurb:SetWidth(460); blurb:SetJustifyH("LEFT")
blurb:SetTextColor(0.6, 0.65, 0.7)

-- ------------------------------------------------------------ scrolling page
local VIEW_H = 276
local view = CreateFrame("ScrollFrame", nil, f)
view:SetPoint("TOPLEFT", f, "TOPLEFT", 18, -112)
view:SetWidth(452); view:SetHeight(VIEW_H)
view:EnableMouseWheel(true)
local child = CreateFrame("Frame", nil, view)
child:SetWidth(446); child:SetHeight(VIEW_H)
view:SetScrollChild(child)
local body = child:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
body:SetPoint("TOPLEFT", child, "TOPLEFT", 0, 0)
body:SetWidth(440)
body:SetJustifyH("LEFT"); body:SetJustifyV("TOP")
if body.SetSpacing then body:SetSpacing(3) end

-- slim scrollbar
local track = CreateFrame("Frame", nil, f)
track:SetPoint("TOPLEFT", f, "TOPLEFT", 476, -112)
track:SetWidth(6); track:SetHeight(VIEW_H)
S(track, "BACKGROUND", 0.12, 0.14, 0.18, 1):SetAllPoints(track)
local thumb = CreateFrame("Button", nil, track)
thumb:SetWidth(6); thumb:SetHeight(40)
thumb:SetPoint("TOPLEFT", track, "TOPLEFT", 0, 0)
S(thumb, "ARTWORK", 0.35, 0.45, 0.55, 1):SetAllPoints(thumb)
track:Hide()

local function scrollRange()
  local r = view:GetVerticalScrollRange()
  return (type(r) == "number" and r > 0) and r or 0
end
local function syncThumb()
  local range = scrollRange()
  if range <= 0 then track:Hide(); return end
  track:Show()
  local viewH, total = VIEW_H, VIEW_H + range
  local th = math.max(24, VIEW_H * viewH / total)
  thumb:SetHeight(th)
  local frac = view:GetVerticalScroll() / range
  thumb:ClearAllPoints()
  thumb:SetPoint("TOPLEFT", track, "TOPLEFT", 0, -frac * (VIEW_H - th))
end
local function setScroll(v)
  local range = scrollRange()
  if v < 0 then v = 0 end
  if v > range then v = range end
  view:SetVerticalScroll(v)
  syncThumb()
end
view:SetScript("OnMouseWheel", function(self, delta) setScroll(view:GetVerticalScroll() - delta * 36) end)
thumb:RegisterForDrag("LeftButton")
thumb:SetScript("OnDragStart", function(self) self.drag = true end)
thumb:SetScript("OnDragStop", function(self) self.drag = false end)
thumb:SetScript("OnUpdate", function(self)
  if not self.drag then return end
  local _, cy = GetCursorPosition()
  local top = track:GetTop()
  if type(top) ~= "number" or type(cy) ~= "number" then return end
  local y = top - cy / track:GetEffectiveScale()
  local th = self:GetHeight()
  local frac = (y - th / 2) / math.max(1, VIEW_H - th)
  setScroll(frac * scrollRange())
end)

-- ------------------------------------------------------------ ask bar (Coach tab)
local askBar = CreateFrame("Frame", nil, f)
askBar:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 18, 14)
askBar:SetWidth(464); askBar:SetHeight(28)
S(askBar, "BACKGROUND", 0.10, 0.12, 0.16, 1):SetAllPoints(askBar)
FC.UI.Border(askBar, 0.25, 0.30, 0.38, 1)
local askBox = CreateFrame("EditBox", "ForeverCoachAskBox", askBar)
askBox:SetPoint("TOPLEFT", askBar, "TOPLEFT", 8, -4)
askBox:SetPoint("BOTTOMRIGHT", askBar, "BOTTOMRIGHT", -60, 4)
pcall(askBox.SetFontObject, askBox, "ChatFontNormal")
askBox:SetAutoFocus(false)
askBox:SetMaxLetters(300)
local askHint = askBar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
askHint:SetPoint("LEFT", askBar, "LEFT", 10, 0)
askHint:SetTextColor(0.5, 0.55, 0.6)
askHint:SetText("Talk to the coach: why did I die?  is Rake good?  my goal is more damage")
local function syncHint()
  local t = askBox:GetText()
  if (t == nil or t == "") and not askBox:HasFocus() then askHint:Show() else askHint:Hide() end
end
local function submit()
  local t = askBox:GetText()
  askBox:SetText(""); askBox:ClearFocus()
  if t and string.gsub(t, "%s", "") ~= "" then
    if FC.AgentAsk then FC.AgentAsk(t) else FC.Ask(t) end
    current = FC.AgentAsk and "Agent" or "Coach"; FC.UI.Refresh()
  end
  syncHint()
end
askBox:SetScript("OnEnterPressed", submit)
askBox:SetScript("OnEscapePressed", function(self) self:ClearFocus(); syncHint() end)
askBox:SetScript("OnEditFocusGained", function() askHint:Hide() end)
askBox:SetScript("OnEditFocusLost", syncHint)
askBox:SetScript("OnTextChanged", syncHint)
local askBtn = flatButton(askBar, 48, 20, "Ask")
askBtn:SetPoint("RIGHT", askBar, "RIGHT", -5, 0)
askBtn:SetScript("OnClick", submit)
askBar:SetScript("OnMouseDown", function() askBox:SetFocus() end)
-- Shift-click an item while the box has focus to drop its link in (e.g. "is this better? [item]").
if hooksecurefunc and ChatEdit_InsertLink then
  pcall(hooksecurefunc, "ChatEdit_InsertLink", function(link)
    if link and askBox:IsVisible() and askBox:HasFocus() then askBox:Insert(link) end
  end)
end
askBar:EnableMouse(true)

-- ------------------------------------------------------------ settings page
local settings = CreateFrame("Frame", nil, f)
settings:SetPoint("TOPLEFT", f, "TOPLEFT", 18, -112)
settings:SetWidth(460); settings:SetHeight(310)
settings:Hide()

local function checkbox(y, label, hint, getter, setter)
  local b = CreateFrame("Button", nil, settings)
  b:SetWidth(440); b:SetHeight(40)
  b:SetPoint("TOPLEFT", settings, "TOPLEFT", 0, y)
  local box = S(b, "BACKGROUND", 0.14, 0.17, 0.22, 1)
  box:SetPoint("TOPLEFT", b, "TOPLEFT", 0, -2); box:SetWidth(18); box:SetHeight(18)
  local tick = S(b, "ARTWORK", ACCENT[1], ACCENT[2], ACCENT[3], 1)
  tick:SetPoint("TOPLEFT", b, "TOPLEFT", 4, -6); tick:SetWidth(10); tick:SetHeight(10)
  local t = b:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
  t:SetPoint("TOPLEFT", b, "TOPLEFT", 28, -2); t:SetText(label)
  local h = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
  h:SetPoint("TOPLEFT", b, "TOPLEFT", 28, -20); h:SetText(hint); h:SetTextColor(0.6, 0.65, 0.7)
  b.refresh = function() if getter() then tick:Show() else tick:Hide() end end
  b:SetScript("OnClick", function() setter(not getter()); b.refresh() end)
  return b
end

local cbHints = checkbox(0, "Live hints during fights", "Short on-screen prompts like \"Rake is ready\".",
  function() return FC.opts.hints end,
  function(v) FC.opts.hints = v; ForeverCoachDB.hints = v end)
local LEVEL_NEXT = { all = "important", important = "urgent", urgent = "all" }
local LEVEL_LABEL = { all = "Hints: all", important = "Hints: important", urgent = "Hints: urgent only" }
local levelBtn = flatButton(settings, 130, 20, "Hints: all")
levelBtn:SetPoint("TOPRIGHT", settings, "TOPRIGHT", -20, -2)
if levelBtn.SetFrameLevel and cbHints.GetFrameLevel then pcall(function() levelBtn:SetFrameLevel(cbHints:GetFrameLevel() + 3) end) end
levelBtn:SetScript("OnClick", function(self)
  ForeverCoachDB.hintLevel = LEVEL_NEXT[ForeverCoachDB.hintLevel or "all"] or "all"
  self:SetLabel(LEVEL_LABEL[ForeverCoachDB.hintLevel])
end)
local cbMini = checkbox(-38, "Show minimap button", "Left-click opens this window. Right-click toggles hints.",
  function() return not ForeverCoachDB.hideMinimap end,
  function(v) ForeverCoachDB.hideMinimap = not v; if FC.ApplyMinimapVisibility then FC.ApplyMinimapVisibility() end end)

local cbFloat = checkbox(-76, "Show an on-screen button", "A draggable button anywhere on screen. Use it if you can't see the minimap one.",
  function() return ForeverCoachDB.showFloat == true end,
  function(v) ForeverCoachDB.showFloat = v; if FC.ApplyFloatVisibility then FC.ApplyFloatVisibility() end end)
local cbLog = checkbox(-114, "Open the combat log when a fight starts", "Shows what you cast, hit and take as it happens. Also /fc log.",
  function() return ForeverCoachDB.logAuto == true end,
  function(v) ForeverCoachDB.logAuto = v end)

local cbAgent = checkbox(-152, "Coach speaks up on its own", "After deaths, level-ups, new upgrades, low durability. Never in combat.",
  function() return not FC.AgentSpeaks or FC.AgentSpeaks() end,
  function(v) if FC.AgentSetSpeak then FC.AgentSetSpeak(v) end end)

local cbTip = checkbox(-190, "Gear score on item tooltips", "Hover any item to see if it's an upgrade for you.",
  function() return ForeverCoachDB.tipScore ~= false end,
  function(v) ForeverCoachDB.tipScore = v end)

local resetBtn = flatButton(settings, 200, 28, "Reset minimap button position")
resetBtn:SetPoint("TOPLEFT", settings, "TOPLEFT", 0, -232)
resetBtn:SetScript("OnClick", function() if FC.MinimapReset then FC.MinimapReset() end end)

local clearBtn = flatButton(settings, 200, 28, "Clear learned data")
clearBtn:SetPoint("TOPLEFT", settings, "TOPLEFT", 210, -232)
clearBtn:SetScript("OnClick", function(self)
  if GetTime() - clearArmed < 5 then
    ForeverCoachDB.baselines = {}; ForeverCoachDB.export = {}; ForeverCoachDB.exportBaselines = {}
    ForeverCoachDB.hist = {}; ForeverCoachDB.last = nil
    clearArmed = 0
    self:SetLabel("Clear learned data")
    FC.Print("Learning data cleared.")
    FC.UI.Refresh()
  else
    clearArmed = GetTime()
    self:SetLabel("Click again to confirm")
  end
end)

local info = settings:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
info:SetPoint("TOPLEFT", settings, "TOPLEFT", 0, -268)
info:SetWidth(440); info:SetJustifyH("LEFT")
info:SetTextColor(0.6, 0.65, 0.7)
info:SetText("Drag the title bar to move the window.\n"
  .. "/fc hints move places the hint banner. /fc hints mute silences the last hint.\n"
  .. "Commands: /fc advice, /fc gear, /fc build, /fc weights, /fc weight <stat> <n>, /fc stats, /fc log, /fc ask <question>, /fc minimap, /fc hints on|off")

-- ------------------------------------------------------------ pages
local function chatText()
  local chat = FC.AgentChat and FC.AgentChat() or {}
  local out = {}
  for _, m in ipairs(chat) do
    local when = date and date("%H:%M", m.t) or ""
    if m.who == "you" then
      table.insert(out, "\n" .. GREY .. when .. "|r  " .. GOLD .. "You:|r " .. (m.lines[1] or ""))
    else
      table.insert(out, "\n" .. GREY .. when .. "|r  " .. BLUE .. "Coach:|r")
      for _, l in ipairs(m.lines) do
        if string.sub(l, 1, 2) == "- " then l = "  " .. BLUE .. "-|r " .. string.sub(l, 3) end
        table.insert(out, "  " .. l)
      end
    end
  end
  return table.concat(out, "\n")
end

local function pageText(name)
  if name == "Agent" then
    return chatText()
  elseif name == "Coach" then
    return pretty(capture(function() FC.CoachPage() end))
  elseif name == "Stats" then
    local text = pretty(capture(function() FC.Stats() end))
    local s = ForeverCoachDB and ForeverCoachDB.last
    if s then
      text = text .. string.format("\n\n" .. GOLD .. "Last fight|r\n  %.0fs  -  DPS %.0f  -  HPS %.0f  -  damage taken/s %.0f  -  idle %.0f%%  -  deaths %d",
        s.dur, s.dps, s.hps, s.dtps, s.idle, s.deaths)
    end
    return text
  elseif name == "Gear" then
    return pretty(capture(function() FC.ShowGear() end))
  elseif name == "Build" then
    return pretty(capture(function() FC.ShowBuild() end))
  end
  return ""
end

function FC.UI.Refresh()
  ForeverCoachDB = ForeverCoachDB or {}
  sub:SetText(FC.GetKey())
  for tname, b in pairs(tabButtons) do
    if tname == current then
      b.active = true; b.bg:SetAlpha(1); b.under:Show(); b.text:SetTextColor(ACCENT[1], ACCENT[2], ACCENT[3])
    else
      b.active = false; b.bg:SetAlpha(0.6); b.under:Hide(); b.text:SetTextColor(1, 1, 1)
    end
  end
  if current == "Settings" then
    blurb:SetText("Options")
    view:Hide(); track:Hide(); askBar:Hide(); settings:Show()
    cbHints.refresh(); cbMini.refresh(); cbFloat.refresh(); cbLog.refresh(); cbAgent.refresh(); cbTip.refresh()
    levelBtn:SetLabel(LEVEL_LABEL[ForeverCoachDB.hintLevel or "all"] or "Hints: all")
    clearBtn:SetLabel("Clear learned data")
    return
  end
  settings:Hide(); view:Show()
  if current == "Agent" or current == "Coach" then askBar:Show() else askBar:Hide() end
  if current == "Agent" and FC.AgentMarkRead then FC.AgentMarkRead() end
  local unread = FC.AgentUnread and FC.AgentUnread() or 0
  if tabButtons.Agent then tabButtons.Agent:SetLabel(unread > 0 and ("Agent (" .. unread .. ")") or "Agent") end
  blurb:SetText(BLURB[current] or "")
  local text = pageText(current)
  if text == "" then text = GREY .. "Nothing here yet. Fight something for 15 seconds or more and check back.|r" end
  body:SetText(text)
  local h = body:GetStringHeight()
  if type(h) ~= "number" or h < 20 then
    local lines = 1
    string.gsub(text, "\n", function() lines = lines + 1 end)
    h = lines * 16 + math.floor(string.len(text) / 60) * 16
  end
  child:SetHeight(h + 12)
  if current == "Agent" then setScroll(scrollRange()) else view:SetVerticalScroll(0) end
  if view.UpdateScrollChildRect then view:UpdateScrollChildRect() end
  syncThumb()
end

function FC.UI.IsShown() return f:IsShown() end
function FC.UI.Current() return current end
function FC.UI.Toggle()
  if f:IsShown() then f:Hide() else FC.UI.Refresh(); f:Show() end
end
function FC.UI.Open(tab)
  if tab then current = tab end
  FC.UI.Refresh(); f:Show()
end
