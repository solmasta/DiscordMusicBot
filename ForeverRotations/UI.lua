-- Forever Rotations window + minimap button. The window only edits the normal game macro
-- (WFRotation) through the functions exported by ForeverRotations.lua.
-- Clicking a rotation applies it to the macro straight away; there is no separate "Apply" step.
-- Use it from an action bar (Pick up macro) or a key (Set key).
local _, WF = ...

local win, previewScroll, preview, meter, meterBar, hdrIcon, hdrName, hdrDesc, hdrStatus, statusMsg, fastBox, bleedBox
local minimapBox, listContent, keyBtn, howText, howScroll, howChild, showAllBox, delBtn
local capturing = false
local rows, listObjs = {}, {}
local selected = nil          -- preset table
local currentText = ""
local boxMode, boxSave, boxUndo  -- macro box editing: "simple" (plain macro lines) or "seq" (sequence text)

local GROUPS = {
    { key = "cat",  label = "CAT FORM" },
    { key = "bear", label = "BEAR FORM" },
    { key = "balance", label = "MOONKIN FORM" },
    { key = "rogue", label = "COMBAT ROGUE" },
    { key = "assassination", label = "ASSASSINATION ROGUE" },
    { key = "hunter", label = "MARKSMANSHIP HUNTER" },
    { key = "beastmastery", label = "BEAST MASTERY HUNTER" },
    { key = "survival", label = "SURVIVAL HUNTER" },
    { key = "arms", label = "ARMS WARRIOR" },
    { key = "fury", label = "FURY WARRIOR" },
    { key = "protwarrior", label = "PROTECTION WARRIOR" },
    { key = "retribution", label = "RETRIBUTION PALADIN" },
    { key = "protpaladin", label = "PROTECTION PALADIN" },
    { key = "shockadin", label = "SHOCKADIN PALADIN" },
    { key = "affliction", label = "AFFLICTION WARLOCK" },
    { key = "demonology", label = "DEMONOLOGY WARLOCK" },
    { key = "destruction", label = "DESTRUCTION WARLOCK" },
    { key = "enhancement", label = "ENHANCEMENT SHAMAN" },
    { key = "arcane", label = "ARCANE MAGE" },
    { key = "fire", label = "FIRE MAGE" },
    { key = "frost", label = "FROST MAGE" },
    { key = "shadow", label = "SHADOW PRIEST" },
    { key = "custom", label = "MY SEQUENCES" },
}
local GROUP_CLASS = { cat = "DRUID", bear = "DRUID", balance = "DRUID", rogue = "ROGUE", assassination = "ROGUE",
    hunter = "HUNTER", beastmastery = "HUNTER", survival = "HUNTER",
    protwarrior = "WARRIOR", fury = "WARRIOR", arms = "WARRIOR", retribution = "PALADIN", shockadin = "PALADIN", protpaladin = "PALADIN",
    affliction = "WARLOCK", demonology = "WARLOCK", destruction = "WARLOCK",
    enhancement = "SHAMAN", arcane = "MAGE", frost = "MAGE", fire = "MAGE", shadow = "PRIEST" }
WF.GROUP_CLASS = GROUP_CLASS -- which class each group belongs to (used by the timers too)
-- Your own sequences are shown under their group if it is one of yours, else under MY SEQUENCES.
local function groupOf(p)
    if p.versions and p.custom and not GROUP_CLASS[p.group or ""] then return "custom" end
    return p.group
end
local function mine(p)
    local g = groupOf(p)
    return g == "custom" or GROUP_CLASS[g] == WF.playerClass
end
local CLASS_NAME = { DRUID = "Druids", ROGUE = "Rogues", HUNTER = "Hunters", WARRIOR = "Warriors", PALADIN = "Paladins", WARLOCK = "Warlocks", SHAMAN = "Shamans", MAGE = "Mages", PRIEST = "Priests" }
local function visible(p) return mine(p) or (ForeverRotationsDB and ForeverRotationsDB.showAll) end
local ROW_H, HEAD_H, LIST_W = 24, 18, 334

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

-- A section heading with a thin line after it. rightPad leaves room at the right end of the row
-- for buttons or a tick box, so the line never runs behind them.
local function heading(text, y, rightPad)
    local h = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    h:SetPoint("TOPLEFT", 16, y); h:SetText(text)
    local line = win:CreateTexture(nil, "ARTWORK")
    line:SetColorTexture(1, 0.82, 0, 0.25)
    line:SetHeight(1)
    line:SetPoint("LEFT", h, "RIGHT", 8, 0)
    line:SetPoint("RIGHT", win, "RIGHT", -(rightPad or 16), 0)
    return h, line
end

-- The class's own icon (window accent, minimap button, Addons menu).
local CLASS_ICON = { HUNTER = { "Aimed Shot", "hunter" }, ROGUE = { "Sinister Strike", "rogue" },
    WARRIOR = { "Shield Block", "protwarrior" }, PALADIN = { "Seal of Command", "retribution" },
    WARLOCK = { "Corruption", "affliction" }, SHAMAN = { "Stormstrike", "enhancement" },
    MAGE = { "Arcane Blast", "arcane" }, PRIEST = { "Mind Flay", "shadow" }, DRUID = { "Rake", "cat" } }
local function classIcon()
    local c = CLASS_ICON[WF.playerClass or ""] or CLASS_ICON.DRUID
    return WF.iconOrFallback(c[1], c[2])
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
        if not mine(r.preset) then
            r.badge:SetText("|cff999999" .. (CLASS_NAME[GROUP_CLASS[groupOf(r.preset)] or ""] or "other class") .. "|r")
            r.badge:Show()
        else
            r.badge:SetText("|cff55ff55ACTIVE|r")
            r.badge:SetShown(isActive(r.preset) and true or false)
        end
    end
    if fastBox and WF.fastOn then fastBox:SetChecked(WF.fastOn() and true or false) end
    if bleedBox then bleedBox:SetChecked(not db().bleedsHidden) end
    if not selected then return end
    if howText then
        local speed = selected.speed
        if not speed and selected.custom then
            local v = selected.versions and selected.versions.default
            speed = (v and #v.steps > 1) and
                "Each press runs the next step even if nothing casts: press about once per global cooldown (1 to 1.5 seconds)."
                or "Tap fast, about every 0.25 to 0.5 seconds."
        end
        local skipped = (mine(selected) and WF.unlearnedSpells) and WF.unlearnedSpells(selected) or {}
        howText:SetText((#skipped > 0 and ("|cffff9933Skipped until you learn them:|r " .. table.concat(skipped, ", ") .. "\n") or "")
            .. "|cffffd100Speed:|r " .. (speed or "Tap fast, about every 0.25 to 0.5 seconds.") .. "\n"
            .. (selected.howto or (selected.custom and
            "Your own rotation: each press runs the next step. Change it with Customize."
            or "Press it every time it is ready.")))
        -- the box scrolls (mouse wheel) when the text is longer than it
        if howChild then howChild:SetHeight(math.max(1, (howText:GetStringHeight() or 0) + 4)) end
    end
    if delBtn then delBtn:SetEnabled(selected.custom and true or false) end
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
    if minimapBox then minimapBox:SetChecked(not db().minimapHidden) end
end
WF.refreshUI = refreshUI

-- A rotation that is one plain macro (one version, one step, no every-press/first/after lines):
-- the macro box shows and edits the macro itself. Anything bigger is shown as sequence text.
local function isSimple(p)
    local seq = WF.toSequence(p)
    local vs = seq.versions or {}
    for k in pairs(vs) do if k ~= "default" then return false end end
    local d = vs.default
    return d and #(d.steps or {}) == 1 and (d.keypress or "") == "" and (d.keyrelease or "") == ""
        and (d.pre or "") == "" and (d.post or "") == "" and true or false
end

local function setMeter(len, bad)
    local over = len > 255
    meter:SetText(bad or ("longest press %d / 255"):format(len))
    meter:SetTextColor((over or bad) and 1 or 0.6, (over or bad) and 0.3 or 0.6, (over or bad) and 0.3 or 0.6)
    meterBar:SetWidth(math.max(1, math.min(len, 255) / 255 * 368))
    meterBar:SetColorTexture(over and 0.9 or 0.25, over and 0.2 or 0.65, 0.3, 0.9)
end

local function setDirty(on)
    if boxSave then boxSave:SetEnabled(on); boxUndo:SetEnabled(on) end
end

local function showText(p)
    local len
    if isSimple(p) then
        boxMode = "simple"
        currentText = WF.normBlock(WF.toSequence(p).versions.default.steps[1])
        -- count what goes into the game macro: the addon's own markers ([learned:...],
        -- "A|B" choices) and spells you have not learned are taken out first (4.69: the meter
        -- showed 266 / 255 for Cat Single Target, whose game macro is 228)
        len = #(WF.filterKnown(currentText))
    else
        boxMode = "seq"
        currentText = WF.seqSerialize(p)
        len = WF.seqLongest(p)
    end
    preview:SetText(currentText)
    preview:SetCursorPosition(0)
    if previewScroll then previewScroll:SetVerticalScroll(0) end
    if howScroll then howScroll:SetVerticalScroll(0) end
    setMeter(len)
    setDirty(false)
end

-- Live meter while typing in the macro box.
local function boxChanged(text)
    setDirty(text ~= currentText)
    if boxMode == "simple" then
        setMeter(#(WF.filterKnown(WF.normBlock(text))))
    else
        local seq, err = WF.seqParse(text)
        if not seq then setMeter(0, "|cffff5555" .. err .. "|r") return end
        local longest = 0
        for _, v in pairs(seq.versions) do longest = math.max(longest, WF.seqVersionLongest(v)) end
        setMeter(longest)
    end
end

-- Selecting a rotation applies it to the macro immediately (out of combat).
local function choose(p)
    if not p then return end
    selected = p
    showText(p)
    if not mine(p) then
        setStatus("For " .. (CLASS_NAME[GROUP_CLASS[groupOf(p)] or ""] or "another class")
            .. ". You can read it, Export it, or Customize a copy.")
        refreshUI()
        return
    end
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
        for _, p in ipairs(WF.allPresets()) do if groupOf(p) == g.key and visible(p) then list[#list + 1] = p end end
        if #list > 0 then
            local h = content:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
            h:SetPoint("TOPLEFT", 6, -y - 5); h:SetText(g.label)
            listObjs[#listObjs + 1] = h
            y = y + HEAD_H
            for _, p in ipairs(list) do
                local r = CreateFrame("Button", nil, content)
                r:SetSize(LIST_W, ROW_H - 2)
                r:SetPoint("TOPLEFT", 0, -y)
                r.preset = p
                local bg = r:CreateTexture(nil, "BACKGROUND")
                bg:SetAllPoints(); bg:SetColorTexture(1, 1, 1, 0.04)
                r.sel = r:CreateTexture(nil, "BORDER")
                r.sel:SetAllPoints(); r.sel:SetColorTexture(0.2, 0.5, 1, 0.28); r.sel:Hide()
                r:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
                local icon = r:CreateTexture(nil, "ARTWORK")
                icon:SetSize(18, 18); icon:SetPoint("LEFT", 3, 0)
                icon:SetTexture(WF.iconOrFallback(p.icon or "", p.group)); icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
                -- under its spec heading a built-in rotation only needs "Single Target" / "AoE"
                local title = p.title or p.name
                if not p.custom then title = title:match(" %- (.+)$") or title end
                local t = r:CreateFontString(nil, "OVERLAY", "GameFontNormal")
                t:SetPoint("LEFT", icon, "RIGHT", 6, 0); t:SetJustifyH("LEFT"); t:SetWordWrap(false); t:SetText(title)
                if p.custom then t:SetWidth(150) end
                r.badge = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                r.badge:SetPoint("RIGHT", -6, 0); r.badge:SetText("|cff55ff55ACTIVE|r"); r.badge:Hide()
                local d = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                d:SetPoint("LEFT", t, "RIGHT", 8, 0); d:SetPoint("RIGHT", r, "RIGHT", -56, 0)
                d:SetJustifyH("LEFT"); d:SetWordWrap(false)
                d:SetText(p.desc or ""); d:SetTextColor(0.6, 0.6, 0.6)
                r:SetScript("OnClick", function(self) choose(self.preset) end)
                tip(r, (p.title or p.name) .. "\n" .. (p.desc or "") .. (p.howto and ("\n\n" .. p.howto) or "")
                    .. (mine(p) and "\n\nClick to make it active. Customize to edit a copy." or "\n\nFor another class: Customize or Export it."))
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
    if win then
        win:EnableKeyboard(false)
        if win.SetPropagateKeyboardInput then win:SetPropagateKeyboardInput(true) end
    end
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
WF.rebuildList = rebuildList -- after your own sequences change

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

StaticPopupDialogs["FOREVERROTATIONS_DELETE"] = {
    text = "Delete your sequence \"%s\"?",
    button1 = YES, button2 = NO,
    OnAccept = function(_, name)
        WF.seqDelete(name)
        if db().slots then db().slots[name] = nil end
        if db().last == name then db().last = nil end
        selected = nil
        rebuildList()
    end,
    timeout = 0, whileDead = true, hideOnEscape = true,
}

----------------------------------------------------------------------
-- Form editor: customize a rotation without writing the text format by hand
----------------------------------------------------------------------
local VERSIONS = { "default", "world", "dungeon", "raid", "pvp" }
local VERSION_LABEL = { default = "Everywhere (default)", world = "Open world", dungeon = "Dungeons",
    raid = "Raids", pvp = "PvP" }
local form, fName, fKey, fRel, fPre, fPost, fSteps, fVerBtn, fStepBtn, fMeter, fMsg
local working, workVer, workOriginal, workFn

local function linesOf(text)
    local out = {}
    for line in ((text or "") .. "\n"):gmatch("(.-)\n") do
        line = line:match("^%s*(.-)%s*$")
        if line ~= "" then out[#out + 1] = line end
    end
    return out
end

local function formVersion()
    return { fn = workFn, keypress = fKey:GetText(), keyrelease = fRel:GetText(), pre = fPre:GetText(),
        post = fPost:GetText(), steps = linesOf(fSteps:GetText()) }
end

local function updateMeter()
    if not form or not form:IsShown() then return end
    local v = formVersion()
    local n = WF.seqVersionLongest(v)
    local over = n > 255
    fMeter:SetText(("%d step%s, longest press %d / 255"):format(#v.steps, #v.steps == 1 and "" or "s", n))
    fMeter:SetTextColor(over and 1 or 0.7, over and 0.3 or 0.9, over and 0.3 or 0.7)
end

local function storeVersion()
    local v = formVersion()
    if #v.steps > 0 or workVer == "default" then working.versions[workVer] = v
    else working.versions[workVer] = nil end
end

local function loadVersion(name)
    workVer = name
    local v = working.versions[name] or { fn = "sequential", keypress = "", keyrelease = "", pre = "", post = "", steps = {} }
    workFn = v.fn or "sequential"
    fKey:SetText(v.keypress or ""); fRel:SetText(v.keyrelease or "")
    fPre:SetText(v.pre or ""); fPost:SetText(v.post or "")
    fSteps:SetText(table.concat(v.steps or {}, "\n"))
    fVerBtn:SetText("Version: " .. VERSION_LABEL[name] .. (working.versions[name] and "" or " (new)"))
    fStepBtn:SetText("Order: " .. (workFn == "priority" and "Priority (1, 1-2, 1-2-3...)" or "Sequential (1, 2, 3...)"))
    updateMeter()
end

local function field(parent, label, y, tipText)
    local l = parent:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    l:SetPoint("TOPLEFT", 16, y); l:SetText(label)
    local e = CreateFrame("EditBox", nil, parent, "InputBoxTemplate")
    e:SetSize(300, 20); e:SetPoint("TOPLEFT", 160, y + 4); e:SetAutoFocus(false)
    e:SetScript("OnEscapePressed", e.ClearFocus)
    e:SetScript("OnEnterPressed", e.ClearFocus)
    e:SetScript("OnTextChanged", updateMeter)
    tip(e, tipText)
    return e
end

local function buildForm()
    form = CreateFrame("Frame", "ForeverRotationsForm", UIParent, "BasicFrameTemplateWithInset")
    form:SetSize(480, 560); form:SetPoint("CENTER", 40, 0)
    form:SetMovable(true); form:EnableMouse(true); form:SetClampedToScreen(true)
    form:RegisterForDrag("LeftButton")
    form:SetScript("OnDragStart", form.StartMoving)
    form:SetScript("OnDragStop", form.StopMovingOrSizing)
    form:SetFrameStrata("FULLSCREEN_DIALOG")
    tinsert(UISpecialFrames, "ForeverRotationsForm")
    form.TitleText:SetText("Customize rotation")

    fName = field(form, "Name", -36, "What it is called in your list.")
    fVerBtn = makeButton(form, 220, 22, "Version", function()
        storeVersion()
        local i = 1
        for k, v in ipairs(VERSIONS) do if v == workVer then i = k end end
        loadVersion(VERSIONS[i % #VERSIONS + 1])
    end)
    fVerBtn:SetPoint("TOPLEFT", 14, -64)
    tip(fVerBtn, "Click to switch which version you are editing. The addon uses the version for where you are "
        .. "(open world, dungeon, raid, PvP), else Everywhere. Leave a version's steps empty to not have it.")
    fStepBtn = makeButton(form, 226, 22, "Order", function()
        workFn = (workFn == "priority") and "sequential" or "priority"
        fStepBtn:SetText("Order: " .. (workFn == "priority" and "Priority (1, 1-2, 1-2-3...)" or "Sequential (1, 2, 3...)"))
    end)
    fStepBtn:SetPoint("TOPLEFT", 240, -64)
    tip(fStepBtn, "Sequential: each press runs the next step. Priority: step 1 most often, then 1-2, 1-2-3 and so on.")

    fKey = field(form, "Every press, before", -100, "Lines run on every press before the step, e.g. /targetenemy [noharm][dead] ;; /startattack")
    fRel = field(form, "Every press, after", -126, "Lines run on every press after the step.")
    fPre = field(form, "First press only", -152, "Lines run once, on the first press of the rotation.")
    fPost = field(form, "After each loop", -178, "Lines run each time the rotation finishes all its steps.")

    local sl = form:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    sl:SetPoint("TOPLEFT", 16, -208)
    sl:SetText("Steps: one per line (a spell name, or macro lines joined with ;;)")
    local bg = form:CreateTexture(nil, "BACKGROUND")
    bg:SetColorTexture(0, 0, 0, 0.6)
    bg:SetPoint("TOPLEFT", 12, -224); bg:SetSize(456, 250)
    local sc = CreateFrame("ScrollFrame", "ForeverRotationsFormScroll", form, "UIPanelScrollFrameTemplate")
    sc:SetPoint("TOPLEFT", 16, -228); sc:SetSize(424, 242)
    sc:SetClipsChildren(true)
    fSteps = CreateFrame("EditBox", nil, sc)
    fSteps:SetMultiLine(true); fSteps:SetAutoFocus(false)
    fSteps:SetFontObject(ChatFontNormal)
    fSteps:SetWidth(420); fSteps:SetHeight(600)
    fSteps:SetScript("OnEscapePressed", fSteps.ClearFocus)
    fSteps:SetScript("OnTextChanged", updateMeter)
    sc:SetScrollChild(fSteps)
    sc:SetScript("OnMouseDown", function() fSteps:SetFocus() end)

    fMeter = form:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    fMeter:SetPoint("TOPLEFT", 16, -482)
    fMsg = form:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    fMsg:SetPoint("TOPLEFT", 16, -500); fMsg:SetWidth(452); fMsg:SetJustifyH("LEFT"); fMsg:SetWordWrap(false)

    local save = makeButton(form, 140, 26, "Save and use", function()
        storeVersion()
        local name = (fName:GetText() or ""):match("^%s*(.-)%s*$")
        if name == "" then fMsg:SetText("|cffff5555Give it a name.|r") return end
        if not working.versions.default or #working.versions.default.steps == 0 then
            fMsg:SetText("|cffff5555The Everywhere (default) version needs at least one step.|r") return
        end
        for k, v in pairs(working.versions) do
            if WF.seqVersionLongest(v) > 255 then
                fMsg:SetText("|cffff5555The " .. VERSION_LABEL[k] .. " version has a press over 255 characters.|r") return
            end
        end
        working.name, working.title = name, name
        if workOriginal and workOriginal.custom and workOriginal.name ~= name then WF.seqDelete(workOriginal.name) end
        local saved = WF.seqSave(working)
        form:Hide()
        rebuildList()
        for _, r in ipairs(rows) do if r.preset.name == saved.name then r:Click() end end
    end)
    save:SetPoint("BOTTOMLEFT", 12, 12)
    tip(save, "Saves it under MY SEQUENCES and makes it active.")
    local text = makeButton(form, 120, 26, "Text mode", function()
        storeVersion()
        working.name = (fName:GetText() or working.name)
        form:Hide()
        openEditor(WF.seqSerialize(working), workOriginal and workOriginal.custom and "edit" or "new", workOriginal)
    end)
    text:SetPoint("BOTTOM", 0, 12)
    tip(text, "Edit the same thing as plain text (also how sequences are shared).")
    makeButton(form, 100, 26, "Cancel", function() form:Hide() end):SetPoint("BOTTOMRIGHT", -12, 12)
end

-- Open the form on a copy of p (built-in or someone else's) or on your own sequence p.
local function openForm(p, editOwn)
    if not form then buildForm() end
    working = WF.seqCopy(p)
    workOriginal = editOwn and p or nil
    if not editOwn then
        working.name = "My " .. (p.title or p.name)
        working.group = mine(p) and p.group or "custom"
    end
    fName:SetText(working.name or "")
    fMsg:SetText("")
    form.TitleText:SetText(editOwn and "Edit your rotation" or "Customize a copy")
    form:Show()
    loadVersion("default")
end

local function blankRotation()
    return { name = "New rotation", title = "New rotation", group = "custom", custom = true,
        versions = { default = { fn = "sequential", keypress = "/targetenemy [noharm][dead] ;; /startattack",
            keyrelease = "", pre = "", post = "", steps = {} } } }
end

-- Save what was typed in the macro box. Your own rotation is updated; a built-in one is saved as
-- your copy ("My <name>"), so the original stays as it is.
local function saveBox()
    if not selected then return end
    local text = preview:GetText()
    local seq
    if boxMode == "simple" then
        local body = WF.normBlock(text)
        if body == "" then setStatus("|cffff5555The macro is empty.|r") return end
        local inGame = #(WF.filterKnown(body))
        if inGame > 255 then setStatus(("|cffff5555Too long: %d characters in the game (limit 255).|r"):format(inGame)) return end
        seq = WF.seqCopy(selected)
        seq.versions = { default = { fn = "sequential", keypress = "", keyrelease = "", pre = "", post = "",
            steps = { body } } }
    else
        local err
        seq, err = WF.seqParse(text)
        if not seq then setStatus("|cffff5555" .. err .. "|r") return end
        for k, v in pairs(seq.versions) do
            if WF.seqVersionLongest(v) > 255 then
                setStatus("|cffff5555The " .. k .. " version has a press over 255 characters.|r") return
            end
        end
        seq.howto = seq.howto or selected.howto
        seq.speed = seq.speed or selected.speed
        seq.track = seq.track or selected.track
        seq.icon = seq.icon or selected.icon
    end
    if selected.custom then
        if seq.name ~= selected.name then WF.seqDelete(selected.name) end
    elseif seq.name == selected.name then
        seq.name = "My " .. (selected.title or selected.name)
        seq.title = seq.name
    end
    if not seq.group or not GROUP_CLASS[seq.group] then seq.group = mine(selected) and selected.group or "custom" end
    local saved = WF.seqSave(seq)
    rebuildList()
    for _, r in ipairs(rows) do if r.preset.name == saved.name then r:Click() end end
    if WF.refreshSlotMacros and not InCombatLockdown() then WF.refreshSlotMacros() end
    setStatus("|cff55ff55Saved as " .. (saved.title or saved.name) .. ".|r")
end

----------------------------------------------------------------------
-- Window
----------------------------------------------------------------------
local function buildWindow()
    win = CreateFrame("Frame", "ForeverRotationsUI", UIParent, "BasicFrameTemplateWithInset")
    win:SetSize(400, 668)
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
    win.TitleText:SetText("Forever Rotations  |cffaaaaaav" .. (WF.version or "?") .. "|r")

    -- header card
    local card = win:CreateTexture(nil, "BACKGROUND")
    card:SetColorTexture(0, 0, 0, 0.4)
    card:SetPoint("TOPLEFT", 12, -30); card:SetSize(376, 72)
    local accent = win:CreateTexture(nil, "ARTWORK")
    if WF.playerClass == "HUNTER" then accent:SetColorTexture(0.67, 0.83, 0.45, 0.9) -- hunter green
    elseif WF.playerClass == "ROGUE" then accent:SetColorTexture(1, 0.96, 0.41, 0.9) -- rogue yellow
    elseif WF.playerClass == "WARRIOR" then accent:SetColorTexture(0.78, 0.61, 0.43, 0.9) -- warrior tan
    elseif WF.playerClass == "PALADIN" then accent:SetColorTexture(0.96, 0.55, 0.73, 0.9) -- paladin pink
    elseif WF.playerClass == "WARLOCK" then accent:SetColorTexture(0.53, 0.53, 0.93, 0.9) -- warlock purple
    elseif WF.playerClass == "SHAMAN" then accent:SetColorTexture(0, 0.44, 0.87, 0.9) -- shaman blue
    elseif WF.playerClass == "MAGE" then accent:SetColorTexture(0.41, 0.8, 0.94, 0.9) -- mage light blue
    elseif WF.playerClass == "PRIEST" then accent:SetColorTexture(1, 1, 1, 0.9) -- priest white
    else accent:SetColorTexture(1, 0.49, 0.04, 0.9) end -- druid orange
    accent:SetPoint("TOPLEFT", 12, -30); accent:SetSize(3, 72)
    hdrIcon = win:CreateTexture(nil, "ARTWORK")
    hdrIcon:SetSize(52, 52); hdrIcon:SetPoint("TOPLEFT", 24, -38)
    hdrIcon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    hdrName = win:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    hdrName:SetPoint("TOPLEFT", hdrIcon, "TOPRIGHT", 10, -1); hdrName:SetWidth(300); hdrName:SetJustifyH("LEFT"); hdrName:SetWordWrap(false)
    hdrDesc = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hdrDesc:SetPoint("TOPLEFT", hdrName, "BOTTOMLEFT", 0, -3); hdrDesc:SetWidth(300); hdrDesc:SetHeight(26)
    hdrDesc:SetJustifyH("LEFT"); hdrDesc:SetJustifyV("TOP")
    if hdrDesc.SetMaxLines then hdrDesc:SetMaxLines(2) end
    hdrStatus = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hdrStatus:SetPoint("BOTTOMLEFT", hdrIcon, "BOTTOMRIGHT", 10, -6); hdrStatus:SetWidth(300); hdrStatus:SetJustifyH("LEFT"); hdrStatus:SetWordWrap(false)

    -- rotations
    heading("Rotations", -110, 104)
    showAllBox = CreateFrame("CheckButton", nil, win, "UICheckButtonTemplate")
    showAllBox:SetSize(20, 20); showAllBox:SetPoint("TOPRIGHT", -78, -106)
    showAllBox:SetFrameLevel(win:GetFrameLevel() + 5)
    showAllBox.text = showAllBox:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    showAllBox.text:SetPoint("LEFT", showAllBox, "RIGHT", 1, 0); showAllBox.text:SetText("All classes")
    showAllBox:SetChecked(db().showAll and true or false)
    showAllBox:SetScript("OnClick", function(self) db().showAll = self:GetChecked() and true or false; rebuildList() end)
    tip(showAllBox, "Show every built-in rotation, including other classes', to read, export or customize.")
    local scroll = CreateFrame("ScrollFrame", "ForeverRotationsList", win, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 14, -128); scroll:SetSize(LIST_W, 200) -- three specs fit without scrolling
    local content = CreateFrame("Frame", nil, scroll)
    content:SetSize(LIST_W, ROW_H)
    scroll:SetScrollChild(content)
    listContent = content
    buildList(content)

    -- sequence actions
    local actions = {
        { "New", "Start a new rotation from scratch in the editor.", function()
            openForm(blankRotation(), false); fName:SetText("New rotation") end },
        { "Customize", "Edit your own rotation, or customize a copy of a built-in one (any class).", function()
            if selected then openForm(selected, selected.custom and true or false) end end },
        { "Delete", "Delete your own rotation (built-in ones cannot be deleted).", function()
            if selected and selected.custom then StaticPopup_Show("FOREVERROTATIONS_DELETE", selected.name, nil, selected.name)
            else setStatus("Only your own rotations can be deleted.") end
        end },
        { "Import", "Paste a rotation someone shared.", function() openEditor("", "import") end },
        { "Export", "Copy the selected rotation as text to share it.", function()
            if selected then openEditor(WF.seqSerialize(selected), "export") end end },
    }
    local x = 14
    for i, a in ipairs(actions) do
        local w = (i == 2) and 84 or 66
        local b = makeButton(win, w, 22, a[1], a[3])
        b:SetPoint("TOPLEFT", x, -334)
        x = x + w + 6
        tip(b, a[2])
        if i == 3 then delBtn = b end
    end

    -- how to use the selected rotation (scrolls with the mouse wheel when it is long)
    heading("How to use", -364)
    howScroll = CreateFrame("ScrollFrame", "ForeverRotationsHowTo", win, "UIPanelScrollFrameTemplate")
    howScroll:SetPoint("TOPLEFT", 16, -382); howScroll:SetSize(346, 74)
    howScroll:SetClipsChildren(true)
    howChild = CreateFrame("Frame", nil, howScroll)
    howChild:SetSize(346, 1)
    howScroll:SetScrollChild(howChild)
    howText = howChild:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    howText:SetPoint("TOPLEFT", 0, 0); howText:SetWidth(342); howText:SetJustifyH("LEFT")
    howText:SetJustifyV("TOP"); howText:SetSpacing(2)

    -- macro text: "Macro  253 / 255" on the heading row, Save / Undo at its right end
    local _, macroLine = heading("Macro", -464, 132)
    meter = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    meter:SetPoint("LEFT", win, "TOPLEFT", 66, -471)
    macroLine:SetPoint("LEFT", meter, "RIGHT", 8, 0)
    local bg = win:CreateTexture(nil, "BACKGROUND")
    bg:SetColorTexture(0, 0, 0, 0.55)
    bg:SetPoint("TOPLEFT", 14, -480); bg:SetSize(372, 92)
    previewScroll = CreateFrame("ScrollFrame", "ForeverRotationsPreview", win, "UIPanelScrollFrameTemplate")
    previewScroll:SetPoint("TOPLEFT", 18, -484); previewScroll:SetSize(340, 84)
    previewScroll:SetClipsChildren(true)
    preview = CreateFrame("EditBox", nil, previewScroll)
    preview:SetMultiLine(true); preview:SetAutoFocus(false)
    preview:SetFontObject(ChatFontNormal)
    preview:SetWidth(336); preview:SetHeight(170)
    previewScroll:SetScrollChild(preview)
    preview:SetScript("OnEscapePressed", preview.ClearFocus)
    preview:SetScript("OnTextChanged", function(self, user)
        if user then boxChanged(self:GetText()) end
    end)
    tip(preview, "Click to edit the macro, then Save. Your own rotation is updated; a built-in one is "
        .. "saved as your copy (My ...) under its spec, and the original stays. Each press: 255 characters.")
    boxSave = makeButton(win, 54, 18, "Save", saveBox)
    boxSave:SetPoint("TOPRIGHT", -74, -462)
    tip(boxSave, "Save your edit and use it. Built-in rotations are saved as your own copy.")
    boxUndo = makeButton(win, 54, 18, "Undo", function()
        if selected then showText(selected); setStatus("Edit undone.") end
    end)
    boxUndo:SetPoint("TOPRIGHT", -16, -462)
    tip(boxUndo, "Throw away your edit.")
    setDirty(false)
    meterBar = win:CreateTexture(nil, "ARTWORK")
    meterBar:SetHeight(3); meterBar:SetPoint("TOPLEFT", 16, -574); meterBar:SetWidth(1)

    local pick = makeButton(win, 150, 26, "Pick up macro", function()
        if not selected then return end
        if not mine(selected) then setStatus("That rotation is for another class.") return end
        if WF.pickupRotation(selected) then
            setStatus("Drop it on any slot. It always runs " .. (selected.title or selected.name) .. ".")
        end
    end)
    pick:SetPoint("TOPLEFT", 14, -584)
    tip(pick, "Puts THIS rotation's own macro on your cursor. Pick up several (for example Single Target and AoE) and put them on different slots: each one always runs its own rotation. Use a bar that does not change when you shapeshift.")
    keyBtn = makeButton(win, 150, 26, "Set key", function()
        if capturing then stopCapture() else startCapture() end
    end)
    keyBtn:SetPoint("TOPLEFT", 168, -584)
    tip(keyBtn, "Click, then press a key or mouse button (Shift/Ctrl/Alt allowed). The key runs your rotation in every form, no action bar needed. Esc cancels. Pick a key you do not use for anything else: a key like 1 stops working for your action bar while it runs the rotation (Clear gives it back).")
    local clr = makeButton(win, 64, 26, "Clear", function() WF.clearKeys(); setStatus("Key binding cleared.") end)
    clr:SetPoint("TOPLEFT", 322, -584)
    tip(clr, "Stop the key running the rotation and give it back what it did before (for example 1 back to Action Button 1).")
    statusMsg = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    statusMsg:SetPoint("TOPLEFT", 16, -616); statusMsg:SetWidth(368); statusMsg:SetJustifyH("LEFT"); statusMsg:SetWordWrap(false)

    -- options: one row of tick boxes
    local function option(label, x, tipText, onClick)
        local b = CreateFrame("CheckButton", nil, win, "UICheckButtonTemplate")
        b:SetSize(24, 24); b:SetPoint("TOPLEFT", x, -634)
        b.text = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        b.text:SetPoint("LEFT", b, "RIGHT", 1, 0); b.text:SetText(label)
        b:SetScript("OnClick", onClick)
        tip(b, tipText)
        return b
    end
    bleedBox = option("Debuff timers", 12,
        "A small box showing how long your bleeds, DoTs and debuffs have left on the target. Drag it to move it.",
        function(self) if WF.toggleBleeds then WF.toggleBleeds(self:GetChecked() and true or false) end end)
    fastBox = option("Fast response", 136,
        "Turns on cast on key down and a 400 ms spell queue (game options, all action buttons), so fast tapping never loses a press near the end of the global cooldown. Untick to restore your previous settings.",
        function(self) if not WF.setFast(self:GetChecked() and true or false) then self:SetChecked(not self:GetChecked()) end end)
    minimapBox = option("Minimap button", 262,
        "Show the Forever Rotations button on the minimap (drag it to move it). /forever minimap reset puts it back in its default spot.",
        function(self) db().minimapHidden = not self:GetChecked(); WF.updateMinimap() end)

    win:Hide()
    -- start on the rotation already on the macro, else your class's first one - without re-applying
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

-- The button is a child of UIParent (not of the minimap), so a minimap that hides, masks or covers
-- its children (newer clients, minimap addons) cannot hide it. It sits on the minimap's edge, or
-- wherever you dragged it in free mode, or at the top right of the screen if there is no minimap.
local function placeMinimap()
    if not mm then return end
    mm:ClearAllPoints()
    local free = db().minimapFree
    if free then
        mm:SetPoint("CENTER", UIParent, "BOTTOMLEFT", free[1], free[2])
        return
    end
    if not Minimap or not Minimap:IsVisible() then
        mm:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -40, -40)
        return
    end
    local angle = math.rad(db().minimapAngle or 215)
    local w = Minimap:GetWidth()
    if not w or w < 50 then w = 140 end -- minimap not laid out yet: use the classic size for now
    local r = (w / 2) + 5
    mm:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * r, math.sin(angle) * r)
end

function WF.updateMinimap()
    if not mm then return end
    placeMinimap()
    mm:SetShown(not db().minimapHidden)
end

-- /forever minimap info: where the button is, to find it if it still cannot be seen.
function WF.minimapInfo()
    if not mm then WF.say("minimap button was not created.") return end
    local x, y = mm:GetCenter()
    local mx, my
    if Minimap then mx, my = Minimap:GetCenter() end
    WF.say(("button: shown=%s visible=%s alpha=%.2f center=%s,%s size=%dx%d strata=%s level=%d free=%s"):format(
        tostring(mm:IsShown()), tostring(mm:IsVisible()), mm:GetEffectiveAlpha() or -1, tostring(x and math.floor(x)),
        tostring(y and math.floor(y)), mm:GetWidth(), mm:GetHeight(), mm:GetFrameStrata(), mm:GetFrameLevel(),
        tostring(db().minimapFree ~= nil)))
    WF.say(("minimap: visible=%s center=%s,%s width=%s | screen %dx%d"):format(tostring(Minimap and Minimap:IsVisible()),
        tostring(mx and math.floor(mx)), tostring(my and math.floor(my)), tostring(Minimap and math.floor(Minimap:GetWidth())),
        UIParent:GetWidth(), UIParent:GetHeight()))
end

-- /forever minimap free: drag the button anywhere on the screen (again to put it back on the minimap).
function WF.toggleMinimapFree()
    if db().minimapFree then db().minimapFree = nil
    else
        local x, y = mm:GetCenter()
        db().minimapFree = { x or 200, y or 200 }
    end
    WF.updateMinimap()
    return db().minimapFree ~= nil
end

-- Put the button back in its default spot and show it (/forever minimap reset).
function WF.resetMinimap()
    db().minimapAngle, db().minimapHidden, db().minimapFree = nil, nil, nil
    WF.updateMinimap()
    if WF.refreshUI then WF.refreshUI() end
end

local function buildMinimap()
    mm = CreateFrame("Button", "ForeverRotationsMinimapButton", UIParent)
    mm:SetSize(31, 31)
    mm:SetFrameStrata("HIGH"); mm:SetFrameLevel(20)
    mm:SetClampedToScreen(true)
    mm:SetMovable(true)
    local bg = mm:CreateTexture(nil, "BACKGROUND", nil, -1)
    bg:SetSize(24, 24); bg:SetPoint("CENTER", 0, 1)
    bg:SetColorTexture(0, 0, 0, 0.6) -- dark disc behind the icon, visible even without the border art
    mm:RegisterForClicks("AnyUp")
    mm:RegisterForDrag("LeftButton")
    mm:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

    local border = mm:CreateTexture(nil, "OVERLAY")
    border:SetSize(53, 53); border:SetPoint("TOPLEFT")
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")
    local icon = mm:CreateTexture(nil, "ARTWORK")
    icon:SetSize(20, 20); icon:SetPoint("CENTER", 0, 1)
    icon:SetTexture(classIcon())
    icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)

    mm:SetScript("OnClick", function(_, button)
        if button == "RightButton" then WF.pickup() else WF.toggleUI() end
    end)
    mm:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:AddLine("Forever Rotations |cffaaaaaav" .. (WF.version or "?") .. "|r")
        local name = "none chosen"
        for _, p in ipairs(WF.allPresets()) do if p.name == db().last then name = p.title or p.name end end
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
            local cx, cy = GetCursorPosition()
            if db().minimapFree then
                local s = UIParent:GetEffectiveScale()
                db().minimapFree = { cx / s, cy / s }
                placeMinimap()
                return
            end
            local mx, my = Minimap:GetCenter()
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

    -- the minimap is sometimes laid out (or resized) after addons load: place the button again
    local ev = CreateFrame("Frame")
    WF.listen(ev, "PLAYER_ENTERING_WORLD", "UI_SCALE_CHANGED")
    ev:SetScript("OnEvent", function() WF.updateMinimap() end)
    if Minimap and Minimap.HookScript then pcall(Minimap.HookScript, Minimap, "OnSizeChanged", function() WF.updateMinimap() end) end

    -- newer clients: also list the addon in the minimap "Addons" menu (works even if the button is hidden)
    if AddonCompartmentFrame and AddonCompartmentFrame.RegisterAddon then
        pcall(AddonCompartmentFrame.RegisterAddon, AddonCompartmentFrame, {
            text = "Forever Rotations", icon = classIcon(),
            notCheckable = true, func = function() WF.toggleUI() end,
        })
    end
end

function WF.initUI()
    buildMinimap()
end
