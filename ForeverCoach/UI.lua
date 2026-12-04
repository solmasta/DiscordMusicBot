-- Small on-screen hint banner (Vanilla 1.12)
local FC = ForeverCoach
FC.UI = {}

local f = CreateFrame("Frame", "ForeverCoachHint", UIParent)
f:SetWidth(360); f:SetHeight(30)
f:SetPoint("TOP", UIParent, "TOP", 0, -180)
if f.SetBackdrop then f:SetBackdrop({ bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
                edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", tile = true, tileSize = 16, edgeSize = 12,
                insets = { left = 3, right = 3, top = 3, bottom = 3 } })
  f:SetBackdropColor(0, 0, 0, 0.7)
end
f:Hide()
f.text = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
f.text:SetPoint("CENTER", f, "CENTER", 0, 0)
f.text:SetTextColor(0.4, 0.8, 1)
f.t = 0
f:SetScript("OnUpdate", function(self_, p1_) local this = self_ or this; local arg1 = p1_ or arg1
  this.t = this.t + arg1
  if this.t > 4 then this:Hide() end
end)

function FC.UI.Show(msg)
  f.text:SetText(msg)
  f.t = 0
  f:Show()
end
