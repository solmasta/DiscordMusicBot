-- WoW Forever front end: main window + floating rotation button.
local _, WF = ...

local MAX_ROWS = 10
local win, rows, presetBtns = nil, {}, {}
local previewBox, modeBtn, addBox, presetHolder

local function db() return WF.getDB() end

local function swap(i, j)
    local sp = db().spells
    if sp[i] and sp[j] then sp[i], sp[j] = sp[j], sp[i]; WF.apply() end
end

----------------------------------------------------------------------
-- Floating rotation button (the thing you actually press)
----------------------------------------------------------------------
local function spellIcon()
    local first = db().spells[1]
    if first then
        local name = first:gsub("^%b[]%s*", "")
        local info = C_Spell and C_Spell.GetSpellInfo and C_Spell.GetSpellInfo(name)
        local icon = info and info.iconID or (GetSpellTexture and GetSpellTexture(name))
        if icon then return icon end
    end
    return 134400 -- question mark
end

local function setupButton()
    local b = WF.button
    b:SetSize(48, 48)
    b:SetFrameStrata("MEDIUM")
    b:SetClampedToScreen(true)
    b:SetMovable(true)
    b:RegisterForDrag("LeftButton")
    local pos = db().btnPos
    if pos then b:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4]) else b:SetPoint("CENTER", 0, -150) end

    b.icon = b:CreateTexture(nil, "BACKGROUND")
    b.icon:SetAllPoints()
    b.border = b:CreateTexture(nil, "OVERLAY")
    b.border:SetAllPoints()
    b.border:SetColorTexture(0.2, 0.8, 1, 0.0)
    b:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    b:SetPushedTexture("Interface\\Buttons\\UI-Quickslot-Depress")
    b.label = b:CreateFontString(nil, "OVERLAY", "NumberFontNormalSmall")
    b.label:SetPoint("BOTTOM", 0, 2)

    b:SetScript("OnDragStart", function(self)
        if IsShiftKeyDown() and not InCombatLockdown() then self:StartMoving() end
    end)
    b:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local p, _, rp, x, y = self:GetPoint()
        db().btnPos = { p, rp, x, y }
    end)
    b:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:AddLine("WoW Forever Rotation")
        GameTooltip:AddLine("Click / keybind: " .. db().mode .. " rotation", 1, 1, 1)
        GameTooltip:AddLine("Right-click: open window", 0.7, 0.7, 0.7)
        GameTooltip:AddLine("Shift-drag: move", 0.7, 0.7, 0.7)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", GameTooltip_Hide)
    -- Right-click opens the window without disturbing the secure left-click macro.
    b:SetAttribute("type2", "")
    b:HookScript("OnClick", function(_, mouse, down) if mouse == "RightButton" and not down then WF.toggleUI() end end)
    b:Show()
end

----------------------------------------------------------------------
-- Main window
----------------------------------------------------------------------
local function refresh()
    if not win then return end
    local d = db()
    modeBtn:SetText("Mode: " .. (d.mode == "sequence" and "Sequence" or "Priority"))
    for i = 1, MAX_ROWS do
        local r = rows[i]
        local s = d.spells[i]
        if s then
            r.text:SetText(i .. ". " .. s)
            r:Show()
        else
            r:Hide()
        end
    end
    previewBox:SetText(WF.buildMacro())
    previewBox:SetCursorPosition(0)
    local more = #d.spells - MAX_ROWS
    win.more:SetText(more > 0 and ("+" .. more .. " more (use /forever)") or "")
    local b = WF.button
    if b.icon then
        b.icon:SetTexture(spellIcon())
        b.label:SetText(d.mode == "sequence" and "SEQ" or "PRI")
    end
end
WF.refreshUI = refresh

local function makeButton(parent, w, h, text, onClick)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetSize(w, h); b:SetText(text); b:SetScript("OnClick", onClick)
    return b
end

local function buildWindow()
    win = CreateFrame("Frame", "WoWForeverUI", UIParent, "BasicFrameTemplateWithInset")
    win:SetSize(380, 560)
    win:SetPoint("CENTER")
    win:SetMovable(true); win:EnableMouse(true); win:SetClampedToScreen(true)
    win:RegisterForDrag("LeftButton")
    win:SetScript("OnDragStart", win.StartMoving)
    win:SetScript("OnDragStop", win.StopMovingOrSizing)
    win:SetFrameStrata("DIALOG")
    tinsert(UISpecialFrames, "WoWForeverUI") -- Esc closes
    win.TitleText:SetText("WoW Forever - Rotation Macro")

    -- Presets
    local h1 = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    h1:SetPoint("TOPLEFT", 14, -32); h1:SetText("Presets (your class)")

    local list = WF.presetList(false)
    if #list == 0 then
        local t = win:CreateFontString(nil, "OVERLAY", "GameFontDisable")
        t:SetPoint("TOPLEFT", 14, -52); t:SetText("No presets for your class.")
    end
    local pw = 172
    for i, e in ipairs(list) do
        local col, row = (i - 1) % 2, math.floor((i - 1) / 2)
        local b = makeButton(win, pw, 22, e.preset.name, function() WF.loadPreset(e) end)
        b:SetPoint("TOPLEFT", 14 + col * (pw + 6), -52 - row * 24)
        presetBtns[i] = b
    end
    local presetRows = math.max(1, math.ceil(#list / 2))
    local y = -52 - presetRows * 24 - 10

    -- Mode toggle + clear
    modeBtn = makeButton(win, 172, 22, "Mode", function()
        local d = db(); d.mode = d.mode == "priority" and "sequence" or "priority"; WF.apply()
    end)
    modeBtn:SetPoint("TOPLEFT", 14, y)
    makeButton(win, 172, 22, "Clear list", function() db().spells = {}; WF.apply() end)
        :SetPoint("TOPLEFT", 192, y)
    y = y - 32

    -- Spell list
    local h2 = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    h2:SetPoint("TOPLEFT", 14, y); h2:SetText("Spell order (top = first)")
    y = y - 20
    for i = 1, MAX_ROWS do
        local r = CreateFrame("Frame", nil, win)
        r:SetSize(352, 20)
        r:SetPoint("TOPLEFT", 14, y - (i - 1) * 21)
        r.text = r:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        r.text:SetPoint("LEFT", 2, 0); r.text:SetWidth(250); r.text:SetJustifyH("LEFT")
        local function mini(label, x, fn)
            local b = makeButton(r, 24, 20, label, fn); b:SetPoint("RIGHT", x, 0)
        end
        mini("x", 0, function() table.remove(db().spells, i); WF.apply() end)
        mini("v", -26, function() swap(i, i + 1) end)
        mini("^", -52, function() swap(i, i - 1) end)
        rows[i] = r
    end
    y = y - MAX_ROWS * 21 - 4
    win.more = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    win.more:SetPoint("TOPLEFT", 14, y)
    y = y - 14

    -- Add box
    addBox = CreateFrame("EditBox", nil, win, "InputBoxTemplate")
    addBox:SetSize(250, 22); addBox:SetPoint("TOPLEFT", 20, y); addBox:SetAutoFocus(false)
    local function add()
        local t = addBox:GetText():match("^%s*(.-)%s*$")
        if t ~= "" then table.insert(db().spells, t); addBox:SetText(""); WF.apply() end
        addBox:ClearFocus()
    end
    addBox:SetScript("OnEnterPressed", add)
    makeButton(win, 90, 22, "Add spell", add):SetPoint("TOPLEFT", 276, y)
    y = y - 30

    -- Macro preview (select + Ctrl-C to copy into a real macro)
    local h3 = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    h3:SetPoint("TOPLEFT", 14, y); h3:SetText("Macro text (click, Ctrl-A, Ctrl-C)")
    y = y - 18
    previewBox = CreateFrame("EditBox", nil, win, "InputBoxTemplate")
    previewBox:SetMultiLine(true); previewBox:SetAutoFocus(false)
    previewBox:SetFontObject(ChatFontNormal)
    previewBox:SetSize(340, 60); previewBox:SetPoint("TOPLEFT", 20, y)
    previewBox:SetScript("OnEscapePressed", previewBox.ClearFocus)
    previewBox:SetScript("OnTextChanged", function(self, user)
        if user then self:SetText(WF.buildMacro()) end -- read-only
    end)

    local hint = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    hint:SetPoint("BOTTOMLEFT", 14, 12); hint:SetWidth(352); hint:SetJustifyH("LEFT")
    hint:SetText("Press the floating button, or make a macro:  /click WoWForeverRotation")
    win:Hide()
    refresh()
end

function WF.toggleUI()
    if not win then buildWindow() end
    win:SetShown(not win:IsShown())
end

function WF.initUI()
    setupButton()
    refresh()
end
