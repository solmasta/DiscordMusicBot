-- Forever Rotations window + minimap button. The window only edits the normal game macro
-- (WFRotation) through the functions exported by ForeverRotations.lua.
-- Clicking a rotation applies it to the macro straight away; there is no separate
-- "Apply" step and no key-binding panel: you drop the macro on an action bar.
local _, WF = ...

local win, previewScroll, preview, meter, meterBar, hdrIcon, hdrName, hdrDesc, hdrStatus, statusMsg, fastBox, bleedBox
local engineBox, listContent, keyBtn, howText
local capturing = false
local rows, listObjs = {}, {}
local selected = nil          -- preset table
local currentText = ""

local GROUPS = {
    { key = "cat",  label = "CAT FORM" },
    { key = "bear", label = "BEAR FORM" },
    { key = "balance", label = "MOONKIN FORM" },
    { key = "rogue", label = "COMBAT ROGUE" },
    { key = "assassination", label = "ASSASSINATION ROGUE" },
    { key = "custom", label = "MY SEQUENCES" },
}
local GROUP_CLASS = { cat = "DRUID", bear = "DRUID", balance = "DRUID", rogue = "ROGUE", assassination = "ROGUE" }
-- Your own sequences are shown under their group if it is one of yours, else under MY SEQUENCES.
local function groupOf(p)
    if p.versions and p.custom and not GROUP_CLASS[p.group or ""] then return "custom" end
    return p.group
end
local function mine(p)
    local g = groupOf(p)
    return g == "custom" or GROUP_CLASS[g] == WF.playerClass
end
local ROW_H, HEAD_H, LIST_W = 44, 22, 334

local function db() return ForeverRotationsDB end

local function tip(frame, text)
    frame:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(text, 1, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    frame:SetScript("OnLeave", GameTooltip_Hide)
end

local function makeButton(parent, w, h, text, onClick)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetSize(w, h); b:SetText(text); b:SetScript("OnClick", onClick)
    return b
end

local function heading(text, y)
    local h = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    h:SetPoint("TOPLEFT", 16, y); h:SetText(text)
    local line = win:CreateTexture(nil, "ARTWORK")
    line:SetColorTexture(1, 0.82, 0, 0.25)
    line:SetHeight(1)
    line:SetPoint("LEFT", h, "RIGHT", 8, 0)
    line:SetPoint("RIGHT", win, "RIGHT", -16, 0)
    return h
end

local function setStatus(text) if statusMsg then statusMsg:SetText(text or "") end end

local function isActive(p)
    return p and db().last == p.name and GetMacroIndexByName(WF.macroName) ~= 0
end

----------------------------------------------------------------------
-- Header card and row highlights
----------------------------------------------------------------------
local function refreshUI()
    if not win then return end
    for _, r in ipairs(rows) do
        r.sel:SetShown(r.preset == selected)
        r.badge:SetShown(isActive(r.preset) and true or false)
    end
    if fastBox and WF.fastOn then fastBox:SetChecked(WF.fastOn() and true or false) end
    if bleedBox then bleedBox:SetChecked(not db().bleedsHidden) end
    if not selected then return end
    if howText then
        howText:SetText(selected.howto or (selected.custom and
            "Your own sequence: each press runs the next step. Change it with Edit; the README explains the format."
            or "Press it every time it is ready."))
    end
    hdrIcon:SetTexture(WF.iconOrFallback(selected.icon or "", selected.group))
    hdrName:SetText(selected.title or selected.name)
    hdrDesc:SetText(selected.desc or "")
    local state = ""
    if isActive(selected) and WF.engineGSE() and WF.seqState and WF.seqState.name == selected.name then
        state = ("  |cffaaaaaa(%s version, %d step%s)|r"):format(WF.seqState.context, WF.seqState.steps,
            WF.seqState.steps == 1 and "" or "s")
    end
    local keys = table.concat(WF.boundKeys(), ", ")
    hdrStatus:SetText((isActive(selected) and ("|cff55ff55Active|r" .. state)
        or "|cffffcc00Click it in the list to use it|r") .. "   Key: |cffffffff" .. (keys ~= "" and keys or "none") .. "|r")
    if keyBtn then keyBtn:SetText(capturing and "Press a key..." or (keys ~= "" and ("Key: " .. keys) or "Set key")) end
    if engineBox then engineBox:SetChecked(WF.engineGSE() and true or false) end
end
WF.refreshUI = refreshUI

local function showText(p)
    local len
    if WF.engineGSE() or p.versions then
        currentText = WF.seqSerialize(p)
        len = WF.seqLongest(p)
    else
        currentText = WF.build(p)
        len = #currentText
    end
    preview:SetText(currentText)
    preview:SetCursorPosition(0)
    if previewScroll then previewScroll:SetVerticalScroll(0) end
    local over = len > 255
    meter:SetText(("longest press %d / 255"):format(len))
    meter:SetTextColor(over and 1 or 0.6, over and 0.3 or 0.6, over and 0.3 or 0.6)
    meterBar:SetWidth(math.max(1, math.min(len, 255) / 255 * 368))
    meterBar:SetColorTexture(over and 0.9 or 0.25, over and 0.2 or 0.65, 0.3, 0.9)
end

-- Selecting a rotation applies it to the macro immediately (out of combat).
local function choose(p)
    if not p then return end
    selected = p
    showText(p)
    if InCombatLockdown() then
        setStatus("|cffff5555In combat. Click it again after combat.|r")
    elseif WF.applyPreset(p, false, true) then
        setStatus("|cff55ff55" .. (p.title or p.name) .. " is now on your macro.|r")
    else
        setStatus("|cffff5555Couldn't update the macro. See chat.|r")
    end
    refreshUI()
end

----------------------------------------------------------------------
-- Rotation list, grouped by form
----------------------------------------------------------------------
local function buildList(content)
    for _, o in ipairs(listObjs) do o:Hide() end
    listObjs, rows = {}, {}
    local y = 0
    for _, g in ipairs(GROUPS) do
        local list = {}
        for _, p in ipairs(WF.allPresets()) do if groupOf(p) == g.key and mine(p) then list[#list + 1] = p end end
        if #list > 0 then
            local h = content:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
            h:SetPoint("TOPLEFT", 6, -y - 6); h:SetText(g.label)
            listObjs[#listObjs + 1] = h
            y = y + HEAD_H
            for _, p in ipairs(list) do
                local r = CreateFrame("Button", nil, content)
                r:SetSize(LIST_W, ROW_H - 4)
                r:SetPoint("TOPLEFT", 0, -y)
                r.preset = p
                local bg = r:CreateTexture(nil, "BACKGROUND")
                bg:SetAllPoints(); bg:SetColorTexture(1, 1, 1, 0.04)
                r.sel = r:CreateTexture(nil, "BORDER")
                r.sel:SetAllPoints(); r.sel:SetColorTexture(0.2, 0.5, 1, 0.28); r.sel:Hide()
                r:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
                local icon = r:CreateTexture(nil, "ARTWORK")
                icon:SetSize(32, 32); icon:SetPoint("LEFT", 4, 0)
                icon:SetTexture(WF.iconOrFallback(p.icon or "", p.group)); icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
                local t = r:CreateFontString(nil, "OVERLAY", "GameFontNormal")
                t:SetPoint("TOPLEFT", icon, "TOPRIGHT", 8, -1); t:SetWidth(LIST_W - 110); t:SetJustifyH("LEFT"); t:SetWordWrap(false); t:SetText(p.title or p.name)
                local d = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                d:SetPoint("TOPLEFT", t, "BOTTOMLEFT", 0, -3)
                d:SetWidth(LIST_W - 110); d:SetJustifyH("LEFT"); d:SetWordWrap(false)
                d:SetText(p.desc or ""); d:SetTextColor(0.75, 0.75, 0.75)
                r.badge = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                r.badge:SetPoint("RIGHT", -8, 0); r.badge:SetText("|cff55ff55ACTIVE|r"); r.badge:Hide()
                r:SetScript("OnClick", function(self) choose(self.preset) end)
                tip(r, (p.title or p.name) .. "\n" .. (p.desc or "") .. (p.howto and ("\n\n" .. p.howto) or "") .. "\n\nClick to make it active.")
                rows[#rows + 1] = r
                listObjs[#listObjs + 1] = r
                y = y + ROW_H
            end
        end
    end
    content:SetHeight(math.max(ROW_H, y))
end

----------------------------------------------------------------------
-- Key capture for "Set key" (keyboard keys and extra mouse buttons, with Shift/Ctrl/Alt)
----------------------------------------------------------------------
local MODIFIER_KEYS = { LSHIFT = 1, RSHIFT = 1, LCTRL = 1, RCTRL = 1, LALT = 1, RALT = 1, LMETA = 1, RMETA = 1 }

local function modifiers()
    return (IsAltKeyDown() and "ALT-" or "") .. (IsControlKeyDown() and "CTRL-" or "")
        .. (IsShiftKeyDown() and "SHIFT-" or "")
end

local function stopCapture(msg)
    capturing = false
    if win then win:EnableKeyboard(false) end
    setStatus(msg or "")
    refreshUI()
end

local function startCapture()
    if InCombatLockdown() then setStatus("|cffff5555Can't change key bindings in combat.|r") return end
    capturing = true
    win:EnableKeyboard(true)
    win:SetPropagateKeyboardInput(false)
    setStatus("Press the key or mouse button for your rotation (Esc cancels)...")
    refreshUI()
end

local function captured(key)
    capturing = false
    win:EnableKeyboard(false)
    if WF.bindKey(key) then stopCapture("|cff55ff55Bound " .. key .. ". It works in every form.|r")
    else stopCapture("|cffff5555Couldn't bind " .. key .. " (see chat).|r") end
end

local function onKeyDown(_, key)
    if not capturing or MODIFIER_KEYS[key] then return end
    if key == "ESCAPE" then stopCapture() return end
    captured(modifiers() .. key)
end

local function onMouseDown(_, button)
    if not capturing or button == "LeftButton" or button == "RightButton" then return end
    captured(modifiers() .. ((button == "MiddleButton") and "BUTTON3" or button:upper()))
end

----------------------------------------------------------------------
-- Sequence editor (new / edit / import / export), GSE-style text format
----------------------------------------------------------------------
local editor, editBox, editMsg, editSave
local editMode, editOriginal

local function rebuildList()
    if listContent then buildList(listContent) end
    refreshUI()
end

local function openEditor(text, mode, original)
    editMode, editOriginal = mode, original
    if not editor then
        editor = CreateFrame("Frame", "ForeverRotationsEditor", UIParent, "BasicFrameTemplateWithInset")
        editor:SetSize(480, 520); editor:SetPoint("CENTER", 40, 0)
        editor:SetMovable(true); editor:EnableMouse(true); editor:SetClampedToScreen(true)
        editor:RegisterForDrag("LeftButton")
        editor:SetScript("OnDragStart", editor.StartMoving)
        editor:SetScript("OnDragStop", editor.StopMovingOrSizing)
        editor:SetFrameStrata("FULLSCREEN_DIALOG")
        tinsert(UISpecialFrames, "ForeverRotationsEditor")
        local help = editor:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        help:SetPoint("TOPLEFT", 14, -30); help:SetWidth(452); help:SetJustifyH("LEFT")
        help:SetText("One field per line: name, version (default/world/dungeon/raid/pvp), step (sequential/priority), "
            .. "keypress, keyrelease, pre, post, then 'steps:' with one step per line. ';;' puts several lines in one step. "
            .. "Copy this text to share a sequence; paste one here and Save to import it.")
        local bg = editor:CreateTexture(nil, "BACKGROUND")
        bg:SetColorTexture(0, 0, 0, 0.6)
        bg:SetPoint("TOPLEFT", 12, -78); bg:SetSize(456, 376)
        local sc = CreateFrame("ScrollFrame", "ForeverRotationsEditorScroll", editor, "UIPanelScrollFrameTemplate")
        sc:SetPoint("TOPLEFT", 16, -82); sc:SetSize(424, 368)
        sc:SetClipsChildren(true)
        editBox = CreateFrame("EditBox", nil, sc)
        editBox:SetMultiLine(true); editBox:SetAutoFocus(false)
        editBox:SetFontObject(ChatFontNormal)
        editBox:SetWidth(420); editBox:SetHeight(900)
        editBox:SetScript("OnEscapePressed", editBox.ClearFocus)
        sc:SetScrollChild(editBox)
        sc:SetScript("OnMouseDown", function() editBox:SetFocus() end)
        editMsg = editor:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        editMsg:SetPoint("BOTTOMLEFT", 14, 44); editMsg:SetWidth(452); editMsg:SetJustifyH("LEFT"); editMsg:SetWordWrap(false)
        editSave = makeButton(editor, 160, 26, "Save", function()
            local seq, err = WF.seqParse(editBox:GetText())
            if not seq then editMsg:SetText("|cffff5555" .. err .. "|r") return end
            if editMode == "edit" and editOriginal and editOriginal.name ~= seq.name then
                WF.seqDelete(editOriginal.name) -- renamed: replace the old one
            end
            seq = WF.seqSave(seq)
            editor:Hide()
            rebuildList()
            for _, r in ipairs(rows) do if r.preset.name == seq.name then r:Click() end end
        end)
        editSave:SetPoint("BOTTOMLEFT", 12, 12)
        makeButton(editor, 100, 26, "Close", function() editor:Hide() end):SetPoint("BOTTOMRIGHT", -12, 12)
    end
    editor.TitleText:SetText(mode == "export" and "Export (copy the text)" or
        (mode == "import" and "Import (paste a sequence, then Save)" or
        (mode == "edit" and "Edit sequence" or "New sequence")))
    editSave:SetText(mode == "export" and "Save as my sequence" or "Save")
    editMsg:SetText("")
    editBox:SetText(text or "")
    editBox:SetCursorPosition(0)
    editor:Show()
    if mode == "export" then editBox:HighlightText(); editBox:SetFocus() end
end

local function newTemplate()
    local base = selected and WF.seqSerialize(selected) or "name: My Sequence\nsteps:\n"
    base = base:gsub("^name: [^\n]*", "name: My " .. ((selected and (selected.title or selected.name)) or "Sequence"), 1)
    return base
end

StaticPopupDialogs["FOREVERROTATIONS_DELETE"] = {
    text = "Delete your sequence \"%s\"?",
    button1 = YES, button2 = NO,
    OnAccept = function(_, name)
        WF.seqDelete(name)
        if db().last == name then db().last = nil end
        selected = nil
        rebuildList()
    end,
    timeout = 0, whileDead = true, hideOnEscape = true,
}

----------------------------------------------------------------------
-- Window
----------------------------------------------------------------------
local function buildWindow()
    win = CreateFrame("Frame", "ForeverRotationsUI", UIParent, "BasicFrameTemplateWithInset")
    win:SetSize(400, 732)
    local pos = db().winPos
    if pos then win:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4]) else win:SetPoint("CENTER") end
    win:SetMovable(true); win:EnableMouse(true); win:SetClampedToScreen(true)
    win:RegisterForDrag("LeftButton")
    win:SetScript("OnDragStart", win.StartMoving)
    win:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local p, _, rp, x, y = self:GetPoint()
        db().winPos = { p, rp, x, y }
    end)
    win:SetFrameStrata("DIALOG")
    win:SetScript("OnKeyDown", onKeyDown)
    win:SetScript("OnMouseDown", onMouseDown)
    win:SetScript("OnHide", function() if capturing then stopCapture() end end)
    tinsert(UISpecialFrames, "ForeverRotationsUI")
    win.TitleText:SetText("Forever Rotations")

    -- header card
    local card = win:CreateTexture(nil, "BACKGROUND")
    card:SetColorTexture(0, 0, 0, 0.4)
    card:SetPoint("TOPLEFT", 12, -30); card:SetSize(376, 72)
    local accent = win:CreateTexture(nil, "ARTWORK")
    if WF.playerClass == "ROGUE" then accent:SetColorTexture(1, 0.96, 0.41, 0.9) -- rogue yellow
    else accent:SetColorTexture(1, 0.49, 0.04, 0.9) end -- druid orange
    accent:SetPoint("TOPLEFT", 12, -30); accent:SetSize(3, 72)
    hdrIcon = win:CreateTexture(nil, "ARTWORK")
    hdrIcon:SetSize(52, 52); hdrIcon:SetPoint("TOPLEFT", 24, -40)
    hdrIcon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    hdrName = win:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    hdrName:SetPoint("TOPLEFT", hdrIcon, "TOPRIGHT", 10, -1); hdrName:SetWidth(300); hdrName:SetJustifyH("LEFT"); hdrName:SetWordWrap(false)
    hdrDesc = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hdrDesc:SetPoint("TOPLEFT", hdrName, "BOTTOMLEFT", 0, -4); hdrDesc:SetWidth(300); hdrDesc:SetJustifyH("LEFT"); hdrDesc:SetWordWrap(false)
    hdrStatus = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hdrStatus:SetPoint("TOPLEFT", hdrDesc, "BOTTOMLEFT", 0, -5); hdrStatus:SetWidth(300); hdrStatus:SetJustifyH("LEFT"); hdrStatus:SetWordWrap(false)

    -- rotations
    heading("Rotations", -112)
    local scroll = CreateFrame("ScrollFrame", "ForeverRotationsList", win, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 14, -132); scroll:SetSize(LIST_W, 190)
    local content = CreateFrame("Frame", nil, scroll)
    content:SetSize(LIST_W, ROW_H)
    scroll:SetScrollChild(content)
    listContent = content
    buildList(content)

    -- sequence actions
    local actions = {
        { "New", "Make your own sequence, starting from the selected one.", function()
            openEditor(newTemplate(), "new") end },
        { "Edit", "Edit your own sequence (built-in rotations open as a copy).", function()
            if not selected then return end
            if selected.custom then openEditor(WF.seqSerialize(selected), "edit", selected)
            else openEditor(newTemplate(), "new") end
        end },
        { "Delete", "Delete your own sequence.", function()
            if selected and selected.custom then StaticPopup_Show("FOREVERROTATIONS_DELETE", selected.name, nil, selected.name)
            else setStatus("Only your own sequences can be deleted.") end
        end },
        { "Import", "Paste a sequence someone shared.", function() openEditor("", "import") end },
        { "Export", "Copy the selected sequence as text to share it.", function()
            if selected then openEditor(WF.seqSerialize(selected), "export") end end },
    }
    for i, a in ipairs(actions) do
        local b = makeButton(win, 72, 22, a[1], a[3])
        b:SetPoint("TOPLEFT", 14 + (i - 1) * 75, -328)
        tip(b, a[2])
    end

    -- how to use the selected rotation
    heading("How to use", -362)
    howText = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    howText:SetPoint("TOPLEFT", 16, -382); howText:SetWidth(368); howText:SetJustifyH("LEFT")
    howText:SetJustifyV("TOP"); howText:SetHeight(48); howText:SetSpacing(2)

    -- macro text
    heading("Macro", -434)
    meter = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    meter:SetPoint("TOPRIGHT", -18, -436)
    local bg = win:CreateTexture(nil, "BACKGROUND")
    bg:SetColorTexture(0, 0, 0, 0.55)
    bg:SetPoint("TOPLEFT", 14, -452); bg:SetSize(372, 104)
    previewScroll = CreateFrame("ScrollFrame", "ForeverRotationsPreview", win, "UIPanelScrollFrameTemplate")
    previewScroll:SetPoint("TOPLEFT", 18, -456); previewScroll:SetSize(340, 94)
    previewScroll:SetClipsChildren(true)
    preview = CreateFrame("EditBox", nil, previewScroll)
    preview:SetMultiLine(true); preview:SetAutoFocus(false)
    preview:SetFontObject(ChatFontNormal)
    preview:SetWidth(336); preview:SetHeight(170)
    previewScroll:SetScrollChild(preview)
    preview:SetScript("OnEscapePressed", preview.ClearFocus)
    preview:SetScript("OnTextChanged", function(self, user)
        if user then self:SetText(currentText) end -- read-only
    end)
    meterBar = win:CreateTexture(nil, "ARTWORK")
    meterBar:SetHeight(3); meterBar:SetPoint("TOPLEFT", 16, -558); meterBar:SetWidth(1)

    local pick = makeButton(win, 150, 30, "Pick up macro", function()
        if WF.pickup() then setStatus("Click an action bar slot to drop it.") end
    end)
    pick:SetPoint("TOPLEFT", 14, -568)
    tip(pick, "Puts the macro on your cursor for an action bar. Use a bar that does not change when you shapeshift.")
    keyBtn = makeButton(win, 150, 30, "Set key", function()
        if capturing then stopCapture() else startCapture() end
    end)
    keyBtn:SetPoint("TOPLEFT", 168, -568)
    tip(keyBtn, "Click, then press a key or mouse button (Shift/Ctrl/Alt allowed). The key runs your rotation in every form, no action bar needed. Esc cancels.")
    local clr = makeButton(win, 64, 30, "Clear", function() WF.clearKeys(); setStatus("Key binding cleared.") end)
    clr:SetPoint("TOPLEFT", 322, -568)
    tip(clr, "Remove the key binding.")
    statusMsg = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    statusMsg:SetPoint("TOPLEFT", 16, -604); statusMsg:SetWidth(368); statusMsg:SetJustifyH("LEFT"); statusMsg:SetWordWrap(false)

    -- options
    heading("Options", -626)
    bleedBox = CreateFrame("CheckButton", nil, win, "UICheckButtonTemplate")
    bleedBox:SetSize(24, 24); bleedBox:SetPoint("TOPLEFT", 14, -644)
    bleedBox.text = bleedBox:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    bleedBox.text:SetPoint("LEFT", bleedBox, "RIGHT", 2, 0)
    bleedBox.text:SetText("Bleed timers on screen")
    bleedBox:SetScript("OnClick", function(self)
        if WF.toggleBleeds then WF.toggleBleeds(self:GetChecked() and true or false) end
    end)
    tip(bleedBox, "A small box showing how long your bleeds and debuffs have left on the target. Drag it to move it.")

    fastBox = CreateFrame("CheckButton", nil, win, "UICheckButtonTemplate")
    fastBox:SetSize(24, 24); fastBox:SetPoint("TOPLEFT", 200, -644)
    fastBox.text = fastBox:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    fastBox.text:SetPoint("LEFT", fastBox, "RIGHT", 2, 0)
    fastBox.text:SetText("Fast response")
    fastBox:SetScript("OnClick", function(self)
        if not WF.setFast(self:GetChecked() and true or false) then self:SetChecked(not self:GetChecked()) end
    end)
    tip(fastBox, "Turns on cast on key down and a 400 ms spell queue (game options, all action buttons). Untick to restore your previous settings.")

    engineBox = CreateFrame("CheckButton", nil, win, "UICheckButtonTemplate")
    engineBox:SetSize(24, 24); engineBox:SetPoint("TOPLEFT", 14, -668)
    engineBox.text = engineBox:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    engineBox.text:SetPoint("LEFT", engineBox, "RIGHT", 2, 0)
    engineBox.text:SetText("GSE-style sequences (untick for a plain macro)")
    engineBox:SetScript("OnClick", function(self)
        db().engine = self:GetChecked() and "gse" or "macro"
        WF.moveBindings(db().engine ~= "macro")
        if selected and not InCombatLockdown() then choose(selected) else refreshUI() end
    end)
    tip(engineBox, "On: the macro clicks a hidden button that steps through the sequence, like GSE (multi-step, "
        .. "keypress/pre/post, versions per zone type). Off: the rotation is written straight into the macro.")

    local foot = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    foot:SetPoint("BOTTOMLEFT", 16, 10); foot:SetWidth(368); foot:SetJustifyH("LEFT"); foot:SetWordWrap(false)
    foot:SetText("Shift into your form yourself; the macro never changes form.")

    win:Hide()
    -- start on the rotation already on the macro, else the first (Uptime) - without re-applying
    for _, p in ipairs(WF.allPresets()) do if p.name == db().last then selected = p end end
    if not selected then
        for _, p in ipairs(WF.allPresets()) do if mine(p) then selected = p break end end
    end
    selected = selected or WF.presets[1]
    showText(selected)
end

function WF.toggleUI()
    if not win then buildWindow() end
    if win:IsShown() then win:Hide() else
        setStatus("")
        refreshUI()
        win:Show()
    end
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
    mm = CreateFrame("Button", "ForeverRotationsMinimapButton", Minimap)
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
    if WF.playerClass == "ROGUE" then icon:SetTexture(WF.iconOrFallback("Sinister Strike", "rogue"))
    else icon:SetTexture(WF.iconOrFallback("Rake", "cat")) end
    icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)

    mm:SetScript("OnClick", function(_, button)
        if button == "RightButton" then WF.pickup() else WF.toggleUI() end
    end)
    mm:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:AddLine("Forever Rotations")
        local name = "none chosen"
        for _, p in ipairs(WF.presets) do if p.name == db().last then name = p.title or p.name end end
        GameTooltip:AddLine("Rotation: " .. name, 1, 1, 1)
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine("Left-click: open window", 0.7, 0.7, 0.7)
        GameTooltip:AddLine("Right-click: pick up macro", 0.7, 0.7, 0.7)
        GameTooltip:AddLine("Drag: move button", 0.7, 0.7, 0.7)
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
