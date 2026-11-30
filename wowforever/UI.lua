-- WoW Forever window + minimap button. The window only edits the normal game macro
-- (WFRotation) through the functions exported by WoWForever.lua.
local _, WF = ...

local win, rows, preview, statusText, keyBox
local selected = 1
local currentText = ""

local function db() return WoWForeverDB end

local function setStatus(msg) if statusText then statusText:SetText(msg or "") end end

local function selectPreset(i)
    local p = WF.presets[i]
    if not p then return end
    selected = i
    for j, r in ipairs(rows) do r.sel:SetShown(j == i) end
    currentText = WF.build(p)
    preview:SetText(currentText)
    preview:SetCursorPosition(0)
    local len = #currentText
    setStatus(("%d / 255 characters%s"):format(len, len > 255 and "  |cffff5555TOO LONG|r" or ""))
end

local function makeButton(parent, w, h, text, onClick)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetSize(w, h); b:SetText(text); b:SetScript("OnClick", onClick)
    return b
end

local function buildWindow()
    win = CreateFrame("Frame", "WoWForeverUI", UIParent, "BasicFrameTemplateWithInset")
    win:SetSize(380, 520)
    win:SetPoint("CENTER")
    win:SetMovable(true); win:EnableMouse(true); win:SetClampedToScreen(true)
    win:RegisterForDrag("LeftButton")
    win:SetScript("OnDragStart", win.StartMoving)
    win:SetScript("OnDragStop", win.StopMovingOrSizing)
    win:SetFrameStrata("DIALOG")
    tinsert(UISpecialFrames, "WoWForeverUI")
    win.TitleText:SetText("WoW Forever - Rotation Macro")

    local h1 = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    h1:SetPoint("TOPLEFT", 14, -32); h1:SetText("1. Choose a rotation")

    local sf = CreateFrame("ScrollFrame", "WoWForeverList", win, "UIPanelScrollFrameTemplate")
    sf:SetPoint("TOPLEFT", 14, -52); sf:SetSize(318, 180)
    local content = CreateFrame("Frame", nil, sf)
    content:SetSize(318, math.max(22, #WF.presets * 22))
    sf:SetScrollChild(content)
    rows = {}
    for i, p in ipairs(WF.presets) do
        local b = CreateFrame("Button", nil, content)
        b:SetSize(318, 22)
        b:SetPoint("TOPLEFT", 0, -(i - 1) * 22)
        b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        b.text:SetPoint("LEFT", 4, 0); b.text:SetText(p.name)
        b.sel = b:CreateTexture(nil, "BACKGROUND")
        b.sel:SetAllPoints(); b.sel:SetColorTexture(0.2, 0.5, 1, 0.35); b.sel:Hide()
        b:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
        b:SetScript("OnClick", function() selectPreset(i) end)
        rows[i] = b
    end

    local h2 = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    h2:SetPoint("TOPLEFT", 14, -244); h2:SetText("Macro text")
    local bg = win:CreateTexture(nil, "BACKGROUND")
    bg:SetColorTexture(0, 0, 0, 0.55)
    bg:SetPoint("TOPLEFT", 12, -262); bg:SetSize(352, 112)
    preview = CreateFrame("EditBox", nil, win)
    preview:SetMultiLine(true); preview:SetAutoFocus(false)
    preview:SetFontObject(ChatFontNormal)
    preview:SetSize(340, 100); preview:SetPoint("TOPLEFT", 18, -268)
    preview:SetScript("OnEscapePressed", preview.ClearFocus)
    preview:SetScript("OnTextChanged", function(self, user)
        if user then self:SetText(currentText) end -- read-only
    end)

    statusText = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    statusText:SetPoint("TOPLEFT", 14, -380)

    local h3 = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    h3:SetPoint("TOPLEFT", 14, -400); h3:SetText("2. Put it on the macro, then use it")
    makeButton(win, 170, 24, "Apply to macro", function()
        local p = WF.presets[selected]
        if p and WF.applyPreset(p, false) then setStatus("Macro WFRotation updated.") end
    end):SetPoint("TOPLEFT", 14, -420)
    makeButton(win, 170, 24, "Pick up macro", function()
        if WF.pickup() then setStatus("Drop it on an action bar slot.") end
    end):SetPoint("TOPLEFT", 190, -420)

    local k = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    k:SetPoint("TOPLEFT", 14, -456); k:SetText("Or bind a key:")
    keyBox = CreateFrame("EditBox", nil, win, "InputBoxTemplate")
    keyBox:SetSize(60, 22); keyBox:SetPoint("TOPLEFT", 104, -450); keyBox:SetAutoFocus(false)
    keyBox:SetMaxLetters(20)
    keyBox:SetScript("OnEnterPressed", function(self)
        if WF.bindKey(self:GetText()) then setStatus("Bound " .. self:GetText():upper() .. ".") end
        self:ClearFocus()
    end)
    makeButton(win, 80, 22, "Bind", function()
        if WF.bindKey(keyBox:GetText()) then setStatus("Bound " .. keyBox:GetText():upper() .. ".") end
        keyBox:ClearFocus()
    end):SetPoint("TOPLEFT", 176, -450)

    local hint = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    hint:SetPoint("BOTTOMLEFT", 14, 10); hint:SetWidth(352); hint:SetJustifyH("LEFT")
    hint:SetText("Shift into your form yourself. A key bind works in every form; a bar slot must be on a bar that doesn't change with forms.")

    win:Hide()
    local start = 1
    for i, p in ipairs(WF.presets) do
        if p.name == (db().last or "") then start = i end
    end
    selectPreset(start)
end

function WF.toggleUI()
    if not win then buildWindow() end
    win:SetShown(not win:IsShown())
end

----------------------------------------------------------------------
-- Minimap button
----------------------------------------------------------------------
local mm

local function placeMinimap()
    local angle = math.rad(db().minimapAngle or 215)
    local r = (Minimap:GetWidth() / 2) + 5
    mm:ClearAllPoints()
    mm:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * r, math.sin(angle) * r)
end

function WF.updateMinimap()
    if not mm then return end
    mm:SetShown(not db().minimapHidden)
end

local function buildMinimap()
    mm = CreateFrame("Button", "WoWForeverMinimapButton", Minimap)
    mm:SetSize(31, 31)
    mm:SetFrameStrata("MEDIUM"); mm:SetFrameLevel(8)
    mm:RegisterForClicks("AnyUp")
    mm:RegisterForDrag("LeftButton")
    mm:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

    local border = mm:CreateTexture(nil, "OVERLAY")
    border:SetSize(53, 53); border:SetPoint("TOPLEFT")
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    local icon = mm:CreateTexture(nil, "BACKGROUND")
    icon:SetSize(20, 20); icon:SetPoint("CENTER", 0, 1)
    local tex = WF.iconFor and WF.iconFor("Rake") or 134400
    icon:SetTexture(tex)
    icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)

    mm:SetScript("OnClick", function() WF.toggleUI() end)
    mm:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:AddLine("WoW Forever")
        GameTooltip:AddLine("Click: open window", 1, 1, 1)
        GameTooltip:AddLine("Drag: move this button", 0.7, 0.7, 0.7)
        GameTooltip:Show()
    end)
    mm:SetScript("OnLeave", GameTooltip_Hide)

    mm:SetScript("OnDragStart", function(self)
        self:SetScript("OnUpdate", function()
            local mx, my = Minimap:GetCenter()
            local cx, cy = GetCursorPosition()
            local s = Minimap:GetEffectiveScale()
            cx, cy = cx / s, cy / s
            local atan = math.atan2 or math.atan
            db().minimapAngle = math.deg(atan(cy - my, cx - mx))
            placeMinimap()
        end)
    end)
    mm:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)

    placeMinimap()
    WF.updateMinimap()
end

function WF.initUI()
    buildMinimap()
end
