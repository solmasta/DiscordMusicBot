-- WoW Forever front end: sequence editor window + floating button.
local _, WF = ...

local win, eb, status, savedLabel, savedIdx = nil, nil, nil, nil, 1

local function db() return WF.getDB() end

----------------------------------------------------------------------
-- Floating button
----------------------------------------------------------------------
local function spellIcon()
    local seq = WF.getSeq()
    local step = seq and seq.steps[1]
    if step then
        local name = step:match("/%a+%s+(.-)%s*;;") or step:match("/%a+%s+(.+)") or step
        name = name:gsub("^%b[]%s*", ""):gsub("^!", "")
        local info = C_Spell and C_Spell.GetSpellInfo and C_Spell.GetSpellInfo(name)
        local icon = info and info.iconID or (GetSpellTexture and GetSpellTexture(name))
        if icon then return icon end
    end
    return 134400
end

WF.spellIcon = spellIcon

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
        local s = WF.getSeq()
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:AddLine("WoW Forever: " .. s.name)
        GameTooltip:AddLine(("%s, %d step(s)"):format(s.fn, #s.steps), 1, 1, 1)
        GameTooltip:AddLine("Right-click: open editor", 0.7, 0.7, 0.7)
        GameTooltip:AddLine("Shift-drag: move", 0.7, 0.7, 0.7)
        GameTooltip:Show()
    end)
    b:SetScript("OnLeave", GameTooltip_Hide)
    b:HookScript("OnClick", function(_, mouse) if mouse == "RightButton" then WF.toggleUI() end end)
    b:Show()
end

----------------------------------------------------------------------
-- Window
----------------------------------------------------------------------
local function refresh(updateText)
    local b = WF.button
    local s = WF.getSeq()
    if b.icon then
        b.icon:SetTexture(spellIcon())
        b.label:SetText(({ sequential = "SEQ", priority = "PRI", reverse = "REV", random = "RND" })[s.fn] or "")
    end
    if not win then return end
    if updateText then eb:SetText(WF.serialize(s)); eb:SetCursorPosition(0) end
    status:SetText(("Active: |cffffffff%s|r  (%s, %d steps)"):format(s.name, s.fn, #s.steps))
    local names = WF.libraryNames()
    if savedIdx > #names then savedIdx = math.max(1, #names) end
    savedLabel:SetText(names[savedIdx] or "(none saved)")
end
WF.refreshUI = refresh

local function makeButton(parent, w, h, text, onClick)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetSize(w, h); b:SetText(text); b:SetScript("OnClick", onClick)
    return b
end

local function buildWindow()
    win = CreateFrame("Frame", "WoWForeverUI", UIParent, "BasicFrameTemplateWithInset")
    win:SetSize(460, 640)
    win:SetPoint("CENTER")
    win:SetMovable(true); win:EnableMouse(true); win:SetClampedToScreen(true)
    win:RegisterForDrag("LeftButton")
    win:SetScript("OnDragStart", win.StartMoving)
    win:SetScript("OnDragStop", win.StopMovingOrSizing)
    win:SetFrameStrata("DIALOG")
    tinsert(UISpecialFrames, "WoWForeverUI")
    win.TitleText:SetText("WoW Forever - Sequence Editor")

    local y = -32
    status = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    status:SetPoint("TOPLEFT", 14, y)
    y = y - 22

    -- Presets
    local h1 = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    h1:SetPoint("TOPLEFT", 14, y); h1:SetText("Presets (your class)")
    y = y - 20
    local list = WF.presetList(false)
    if #list == 0 then
        local t = win:CreateFontString(nil, "OVERLAY", "GameFontDisable")
        t:SetPoint("TOPLEFT", 14, y); t:SetText("No presets for your class.")
        y = y - 22
    end
    local pw = 212
    for i, e in ipairs(list) do
        local col, row = (i - 1) % 2, math.floor((i - 1) / 2)
        makeButton(win, pw, 22, e.preset.name, function() WF.loadPreset(e) end)
            :SetPoint("TOPLEFT", 14 + col * (pw + 6), y - row * 24)
    end
    y = y - math.ceil(#list / 2) * 24 - 8

    -- Saved sequences
    local h2 = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    h2:SetPoint("TOPLEFT", 14, y); h2:SetText("Saved")
    savedLabel = win:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    savedLabel:SetPoint("TOPLEFT", 90, y); savedLabel:SetWidth(150); savedLabel:SetJustifyH("LEFT")
    local function cycle(d)
        local n = #WF.libraryNames()
        if n > 0 then savedIdx = (savedIdx - 1 + d) % n + 1 end
        refresh(false)
    end
    makeButton(win, 24, 20, "<", function() cycle(-1) end):SetPoint("TOPLEFT", 244, y + 3)
    makeButton(win, 24, 20, ">", function() cycle(1) end):SetPoint("TOPLEFT", 270, y + 3)
    makeButton(win, 60, 20, "Load", function()
        local n = WF.libraryNames()[savedIdx]
        if n then WF.loadSaved(n) end
    end):SetPoint("TOPLEFT", 300, y + 3)
    makeButton(win, 60, 20, "Delete", function()
        local n = WF.libraryNames()[savedIdx]
        if n then WF.deleteSaved(n); refresh(false) end
    end):SetPoint("TOPLEFT", 362, y + 3)
    y = y - 30

    -- Editor
    local h3 = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    h3:SetPoint("TOPLEFT", 14, y)
    h3:SetText("Sequence (also import/export: copy or paste, then Save)")
    y = y - 20
    local sf = CreateFrame("ScrollFrame", "WoWForeverScroll", win, "UIPanelScrollFrameTemplate")
    sf:SetPoint("TOPLEFT", 18, y); sf:SetSize(398, 270)
    local bg = win:CreateTexture(nil, "BACKGROUND")
    bg:SetColorTexture(0, 0, 0, 0.55)
    bg:SetPoint("TOPLEFT", sf, -4, 4); bg:SetPoint("BOTTOMRIGHT", sf, 24, -4)
    eb = CreateFrame("EditBox", nil, sf)
    eb:SetMultiLine(true); eb:SetAutoFocus(false)
    eb:SetFontObject(ChatFontNormal)
    eb:SetWidth(390); eb:SetHeight(900)
    eb:SetScript("OnEscapePressed", eb.ClearFocus)
    sf:SetScrollChild(eb)
    sf:SetScript("OnMouseDown", function() eb:SetFocus() end)
    y = y - 282

    -- Actions
    local msg = win:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    msg:SetPoint("TOPLEFT", 14, y - 62); msg:SetWidth(430); msg:SetJustifyH("LEFT")
    makeButton(win, 130, 24, "Save & Apply", function()
        local seq, err = WF.parse(eb:GetText())
        if not seq then msg:SetText("|cffff5555" .. err .. "|r") return end
        WF.setSeq(seq, true)
        msg:SetText("|cff55ff55Saved and applied.|r")
        eb:ClearFocus()
    end):SetPoint("TOPLEFT", 14, y)
    makeButton(win, 130, 24, "Revert", function()
        refresh(true); msg:SetText("")
    end):SetPoint("TOPLEFT", 150, y)
    makeButton(win, 130, 24, "Restart sequence", function()
        local b = WF.button
        if not InCombatLockdown() then
            b:SetAttribute("step", 1); b:SetAttribute("limit", 1); b:SetAttribute("started", 0)
            msg:SetText("Sequence restarted.")
        end
    end):SetPoint("TOPLEFT", 286, y)

    makeButton(win, 416, 24, "Pick up macro - then click an action bar slot", function()
        WF.pickupMacro()
    end):SetPoint("TOPLEFT", 14, y - 30)

    local hint = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    hint:SetPoint("BOTTOMLEFT", 14, 10); hint:SetWidth(430); hint:SetJustifyH("LEFT")
    hint:SetText("Steps: one per line; bare names mean /cast; use ;; for several commands per step. step: sequential, priority, reverse or random.")
    win:Hide()
    refresh(true)
end

function WF.toggleUI()
    if not win then buildWindow() end
    win:SetShown(not win:IsShown())
end

function WF.initUI()
    setupButton()
    refresh(false)
end
