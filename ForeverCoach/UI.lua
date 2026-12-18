-- Small on-screen hint banner. Plain frames and textures only (no Blizzard templates).
local FC = ForeverCoach
FC.UI = FC.UI or {}

function FC.UI.Solid(parent, layer, r, g, b, a)
  local t = parent:CreateTexture(nil, layer or "BACKGROUND")
  if t.SetColorTexture then t:SetColorTexture(r, g, b, a or 1) else t:SetTexture(r, g, b, a or 1) end
  return t
end

-- 1px border drawn with four thin textures
function FC.UI.Border(parent, r, g, b, a)
  local function line(p1, p2, w, h)
    local t = FC.UI.Solid(parent, "BORDER", r, g, b, a)
    t:SetPoint(p1, parent, p1, 0, 0); t:SetPoint(p2, parent, p2, 0, 0)
    if w then t:SetWidth(w) end
    if h then t:SetHeight(h) end
  end
  line("TOPLEFT", "TOPRIGHT", nil, 1)
  line("BOTTOMLEFT", "BOTTOMRIGHT", nil, 1)
  line("TOPLEFT", "BOTTOMLEFT", 1, nil)
  line("TOPRIGHT", "BOTTOMRIGHT", 1, nil)
end

local f = CreateFrame("Frame", "ForeverCoachHint", UIParent)
f:SetWidth(440); f:SetHeight(40)
f:SetPoint("TOP", UIParent, "TOP", 0, -180)
f:SetFrameStrata("HIGH")
f:SetMovable(true)
f:SetClampedToScreen(true)
FC.UI.Solid(f, "BACKGROUND", 0.06, 0.07, 0.10, 0.92):SetAllPoints(f)
local accent = FC.UI.Solid(f, "ARTWORK", 0.4, 0.8, 1, 1)
if not accent.SetColorTexture then accent.SetColorTexture = function(self, r, g, b, a) self:SetTexture(r, g, b, a) end end
accent:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0); accent:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 0, 0); accent:SetWidth(3)
FC.UI.Border(f, 0.4, 0.8, 1, 0.35)
-- timer bar along the bottom: shrinks while the hint is on screen
local timer = FC.UI.Solid(f, "OVERLAY", 0.4, 0.8, 1, 0.8)
if not timer.SetColorTexture then timer.SetColorTexture = function(self, r, g, b, a) self:SetTexture(r, g, b, a) end end
timer:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 3, 1); timer:SetHeight(2); timer:SetWidth(434)
f:Hide()
f.icon = f:CreateTexture(nil, "ARTWORK")
f.icon:SetWidth(24); f.icon:SetHeight(24)
f.icon:SetPoint("LEFT", f, "LEFT", 10, 0)
f.icon:Hide()
f.text = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
f.text:SetPoint("LEFT", f, "LEFT", 14, 0)
f.text:SetPoint("RIGHT", f, "RIGHT", -10, 0)
f.text:SetJustifyH("LEFT")
f.t = 0
f.life = 6

local STYLE = {
  [1] = { 1, 0.35, 0.35, "|cffff5959Urgent|r", 4 },
  [2] = { 1, 0.65, 0.2, "|cffffa633Keep up|r", 5 },
  [3] = { 0.4, 0.8, 1, "|cff66ccffCoach|r", 6 },
}

f:SetScript("OnUpdate", function(self, e)
  if self.moving then return end
  self.t = self.t + e
  local left = self.life - self.t
  if left <= 0 then self:Hide(); self.prio = nil; self:SetAlpha(1); return end
  timer:SetWidth(math.max(1, 434 * left / self.life))
  if left < 0.8 then self:SetAlpha(left / 0.8) else self:SetAlpha(1) end
end)

local function placeFromSaved()
  local p = ForeverCoachDB and ForeverCoachDB.hintPos
  if p and not f.placed then
    f:ClearAllPoints()
    pcall(f.SetPoint, f, p[1], UIParent, p[2], p[3], p[4])
  end
  f.placed = true
end

-- /fc hints move: shows the banner so you can drag it; click it again to lock.
function FC.UI.MoveHint()
  placeFromSaved()
  f.moving = true
  f:EnableMouse(true)
  f:RegisterForDrag("LeftButton")
  f:SetScript("OnDragStart", function(self) self:StartMoving() end)
  f:SetScript("OnDragStop", function(self)
    self:StopMovingOrSizing()
    local ok, p, _, rp, x, y = pcall(self.GetPoint, self)
    if ok and p then ForeverCoachDB.hintPos = { p, rp, x, y } end
  end)
  f:SetScript("OnMouseUp", function(self, button)
    if button == "RightButton" then
      self.moving = false; self:EnableMouse(false); self:Hide()
      FC.Print("Hint banner position saved.")
    end
  end)
  accent:SetColorTexture(0.4, 0.8, 1, 1)
  f.icon:Hide()
  f.text:ClearAllPoints(); f.text:SetPoint("LEFT", f, "LEFT", 14, 0); f.text:SetPoint("RIGHT", f, "RIGHT", -10, 0)
  f.text:SetText("|cff66ccffMove me|r  Drag to place this banner. Right-click to lock it.")
  f:SetAlpha(1); timer:SetWidth(434)
  f:Show()
end

local function spellIcon(spell)
  if not spell then return nil end
  local tex
  if C_Spell and C_Spell.GetSpellTexture then
    local ok, r = pcall(C_Spell.GetSpellTexture, spell)
    if ok then tex = r end
  end
  if not tex and GetSpellTexture then
    local ok, r = pcall(GetSpellTexture, spell)
    if ok then tex = r end
  end
  return tex
end

function FC.UI.Show(msg, prio, spell)
  if f.moving then return end
  placeFromSaved()
  prio = STYLE[prio or 3] and (prio or 3) or 3
  if f:IsShown() and f.prio and prio > f.prio and f.t < 2.5 then return end
  f.prio = prio
  local st = STYLE[prio]
  accent:SetColorTexture(st[1], st[2], st[3], 1)
  timer:SetColorTexture(st[1], st[2], st[3], 0.8)
  local tex = spellIcon(spell)
  f.text:ClearAllPoints()
  if tex then
    f.icon:SetTexture(tex); f.icon:Show()
    f.text:SetPoint("LEFT", f, "LEFT", 42, 0)
  else
    f.icon:Hide()
    f.text:SetPoint("LEFT", f, "LEFT", 14, 0)
  end
  f.text:SetPoint("RIGHT", f, "RIGHT", -10, 0)
  f.text:SetText(st[4] .. "  " .. msg)
  f.t = 0
  f.life = st[5]
  f:SetAlpha(1)
  timer:SetWidth(434)
  f:Show()
end
