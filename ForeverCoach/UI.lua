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
FC.UI.Solid(f, "BACKGROUND", 0.06, 0.07, 0.10, 0.92):SetAllPoints(f)
local accent = FC.UI.Solid(f, "ARTWORK", 0.4, 0.8, 1, 1)
if not accent.SetColorTexture then accent.SetColorTexture = function(self, r, g, b, a) self:SetTexture(r, g, b, a) end end
accent:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0); accent:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 0, 0); accent:SetWidth(3)
FC.UI.Border(f, 0.4, 0.8, 1, 0.35)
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
f:SetScript("OnUpdate", function(self, e)
  self.t = self.t + e
  if self.t > 6 then self:Hide(); self.prio = nil end
end)

local STYLE = {
  [1] = { 1, 0.35, 0.35, "|cffff5959Urgent|r" },
  [2] = { 1, 0.65, 0.2, "|cffffa633Keep up|r" },
  [3] = { 0.4, 0.8, 1, "|cff66ccffCoach|r" },
}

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
  prio = STYLE[prio or 3] and (prio or 3) or 3
  if f:IsShown() and f.prio and prio > f.prio and f.t < 3 then return end
  f.prio = prio
  local st = STYLE[prio]
  accent:SetColorTexture(st[1], st[2], st[3], 1)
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
  f:Show()
end
