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
f:SetWidth(380); f:SetHeight(34)
f:SetPoint("TOP", UIParent, "TOP", 0, -180)
f:SetFrameStrata("HIGH")
FC.UI.Solid(f, "BACKGROUND", 0.06, 0.07, 0.10, 0.92):SetAllPoints(f)
local accent = FC.UI.Solid(f, "ARTWORK", 0.4, 0.8, 1, 1)
accent:SetPoint("TOPLEFT", f, "TOPLEFT", 0, 0); accent:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 0, 0); accent:SetWidth(3)
FC.UI.Border(f, 0.4, 0.8, 1, 0.35)
f:Hide()
f.text = f:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
f.text:SetPoint("LEFT", f, "LEFT", 14, 0)
f.text:SetPoint("RIGHT", f, "RIGHT", -10, 0)
f.text:SetJustifyH("LEFT")
f.t = 0
f:SetScript("OnUpdate", function(self, e)
  self.t = self.t + e
  if self.t > 5 then self:Hide() end
end)

function FC.UI.Show(msg)
  f.text:SetText("|cff66ccffCoach|r  " .. msg)
  f.t = 0
  f:Show()
end
