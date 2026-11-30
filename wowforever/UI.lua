-- WoW Forever front end: sequence editor window + floating button.
local _, WF = ...

local win, eb, status, savedLabel, savedIdx = nil, nil, nil, nil, 1

local function db() return WF.getDB() end

----------------------------------------------------------------------
-- Hidden click button
----------------------------------------------------------------------
local function iconFor(name)
    name = name:gsub("^%b[]%s*", ""):gsub("^!", "")
    name = name:match("^%s*(.-)%s*$")
    if name == "" then return nil end
    if C_Spell and C_Spell.GetSpellInfo then
        local info = C_Spell.GetSpellInfo(name)
        if info and info.iconID then return info.iconID, name end
    end
    if GetSpellInfo then
        local _, _, icon = GetSpellInfo(name)
        if icon then return icon, name end
    end
    if GetSpellTexture then
        local icon = GetSpellTexture(name)
        if icon then return icon, name end
    end
end

-- Returns icon, spellName for the first spell in the sequence the client knows.
local function spellIcon()
    local seq = WF.getSeq()
    for _, step in ipairs(seq and seq.steps or {}) do
        local text = step:gsub(";;", "\n")
        for line in text:gmatch("[^\n]+") do
            line = line:match("^%s*(.-)%s*$")
            local name = line:match("^/cast%s+(.+)") or line:match("^/use%s+(.+)")
            if not name and line:sub(1, 1) ~= "/" and line:sub(1, 1) ~= "#" then name = line end
            if name then
                local icon, spell = iconFor(name)
                if icon then return icon, spell end
            end
        end
    end
    return 134400
end
WF.spellIcon = spellIcon

-- The secure button stays (macros and keybinds /click it) but is invisible:
-- a shown 1px, fully transparent, click-through frame is the safest way to
-- keep /click working (a Hide()n frame may not receive clicks on every client).
local function setupButton()
    if InCombatLockdown() then return end
    local b = WF.button
    b:SetSize(1, 1)
    b:ClearAllPoints()
    b:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", 0, 0)
    b:SetAlpha(0)
    b:EnableMouse(false)
    b:Show()
end

----------------------------------------------------------------------
-- Window
----------------------------------------------------------------------
local function refresh(updateText)
    local b = WF.button
    local s = WF.getSeq()
    if b.icon then
        b.icon:SetTexture((spellIcon()))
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

    makeButton(win, 280, 24, "Pick up macro, then click a bar slot", function()
        WF.pickupMacro()
    end):SetPoint("TOPLEFT", 14, y - 30)
    makeButton(win, 130, 24, "Refresh (no /reload)", function()
        WF.refreshAll()
        msg:SetText("Refreshed.")
    end):SetPoint("TOPLEFT", 300, y - 30)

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
