-- Small on-screen hint banner
local FC = ForeverCoach
FC.UI = FC.UI or {}

local f = CreateFrame("Frame", "ForeverCoachHint", UIParent, BackdropTemplateMixin and "BackdropTemplate" or nil)
f:SetWidth(360); f:SetHeight(30)
f:SetPoint("TOP", UIParent, "TOP", 0, -180)
f:SetFrameStrata("HIGH")
if f.SetBackdrop then
  f:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
                  edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", tile = true, tileSize = 16, edgeSize = 12,
                  insets = { left = 3, right = 3, top = 3, bottom = 3 } })
  f:SetBackdropColor(0, 0, 0, 0.7)
end
f:Hide()
f.text = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
f.text:SetPoint("CENTER", f, "CENTER", 0, 0)
f.text:SetTextColor(0.4, 0.8, 1)
f.t = 0
f:SetScript("OnUpdate", function(self, e)
  self.t = self.t + e
  if self.t > 4 then self:Hide() end
end)

function FC.UI.Show(msg)
  f.text:SetText(msg)
  f.t = 0
  f:Show()
end
