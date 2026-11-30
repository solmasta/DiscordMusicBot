-- Forever Rotations window + minimap button. The window only edits the normal game macro
-- (WFRotation) through the functions exported by ForeverRotations.lua.
local _, WF = ...

local win, scroll, content, preview, meter, meterBar, hdrIcon, hdrName, hdrStatus, keyBtn, showAll, keyMsg, fastBox
local rowPool, shown = {}, {}
local selected = nil          -- preset table
local currentText = ""
local capturing = false

local function db() return ForeverRotationsDB end
local _, PLAYER_TOKEN = UnitClass("player")

local function classOf(p)
    return (p.name:match("^(.-) %- ") or ""):upper()
end

local function bindingKeys()
    return { GetBindingKey("MACRO " .. WF.macroName) }
end

local function tip(btn, text)
    btn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(text, 1, 1, 1, 1, true)
        GameTooltip:Show()
    end)
    btn:SetScript("OnLeave", GameTooltip_Hide)
end

local function makeButton(parent, w, h, text, onClick)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetSize(w, h); b:SetText(text); b:SetScript("OnClick", onClick)
    return b
end

----------------------------------------------------------------------
-- Header: icon, preset name, macro/key status
----------------------------------------------------------------------
local function refreshHeader()
    if not win or not selected then return end
    hdrIcon:SetTexture(WF.iconFor(selected.icon or ""))
    local cls = classOf(selected)
    local c = RAID_CLASS_COLORS and RAID_CLASS_COLORS[cls]
    hdrName:SetText(selected.name)
    if c then hdrName:SetTextColor(c.r, c.g, c.b) else hdrName:SetTextColor(1, 0.82, 0) end

    local macroExists = GetMacroIndexByName(WF.macroName) ~= 0
    local active = macroExists and db().last == selected.name
    local keys = table.concat(bindingKeys(), ", ")
    hdrStatus:SetText(("%s    Key: |cffffffff%s|r"):format(
        active and "|cff55ff55Active on your macro|r"
            or (macroExists and "|cffffcc00Not applied yet|r" or "|cffff7777No macro yet|r"),
        keys ~= "" and keys or "none"))
    if fastBox and WF.fastOn then fastBox:SetChecked(WF.fastOn() and true or false) end
    keyBtn:SetText(capturing and "Press a key..." or (keys ~= "" and ("Key: " .. keys) or "Set key"))
end

WF.refreshUI = refreshHeader

local function selectPreset(p)
    if not p then return end
    selected = p
    for _, r in ipairs(rowPool) do r.sel:SetShown(r.preset == p) end
    currentText = WF.build(p)
    preview:SetText(currentText)
    preview:SetCursorPosition(0)
    local len = #currentText
    local over = len > 255
    meter:SetText(("%d / 255"):format(len))
    meter:SetTextColor(over and 1 or 0.7, over and 0.3 or 0.9, over and 0.3 or 0.7)
    meterBar:SetWidth(math.max(1, math.min(len, 255) / 255 * 352))
    meterBar:SetColorTexture(over and 0.9 or 0.2, over and 0.2 or 0.7, 0.3, 0.8)
    refreshHeader()
end

----------------------------------------------------------------------
-- Preset list (filtered to your class unless "all classes" is ticked)
----------------------------------------------------------------------
local function rebuildList()
    shown = {}
    for _, p in ipairs(WF.presets) do
        if showAll:GetChecked() or classOf(p) == PLAYER_TOKEN or classOf(p) == "" then
            shown[#shown + 1] = p
        end
    end
    if #shown == 0 then -- not a class we have presets for: show everything
        for _, p in ipairs(WF.presets) do shown[#shown + 1] = p end
    end
    for i, p in ipairs(shown) do
        local r = rowPool[i]
        if not r then
            r = CreateFrame("Button", nil, content)
            r:SetSize(334, 26)
            r.sel = r:CreateTexture(nil, "BACKGROUND")
            r.sel:SetAllPoints(); r.sel:SetColorTexture(0.2, 0.5, 1, 0.3); r.sel:Hide()
            r:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
            r.icon = r:CreateTexture(nil, "ARTWORK")
            r.icon:SetSize(20, 20); r.icon:SetPoint("LEFT", 4, 0)
            r.text = r:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
            r.text:SetPoint("LEFT", r.icon, "RIGHT", 6, 0); r.text:SetWidth(290); r.text:SetJustifyH("LEFT")
            r:SetScript("OnClick", function(self) selectPreset(self.preset) end)
            r:SetScript("OnDoubleClick", function(self)
                selectPreset(self.preset)
                if WF.applyPreset(self.preset, false) then refreshHeader() end
            end)
            rowPool[i] = r
        end
        r.preset = p
        r:SetPoint("TOPLEFT", 0, -(i - 1) * 26)
        r.icon:SetTexture(WF.iconFor(p.icon or ""))
        local c = RAID_CLASS_COLORS and RAID_CLASS_COLORS[classOf(p)]
        r.text:SetText((p.name:gsub("^.- %- ", "")))
        if c then r.text:SetTextColor(c.r, c.g, c.b) else r.text:SetTextColor(1, 1, 1) end
        r:Show()
    end
    for i = #shown + 1, #rowPool do rowPool[i]:Hide() end
    content:SetHeight(math.max(26, #shown * 26))
    -- keep selection if still visible, else pick the last-applied or first
    local keep
    for _, p in ipairs(shown) do if p == selected then keep = p end end
    if not keep then
        for _, p in ipairs(shown) do if p.name == db().last then keep = p end end
    end
    selectPreset(keep or shown[1])
end

----------------------------------------------------------------------
-- Key capture
----------------------------------------------------------------------
local MODIFIER_KEYS = { LSHIFT = 1, RSHIFT = 1, LCTRL = 1, RCTRL = 1, LALT = 1, RALT = 1, LMETA = 1, RMETA = 1 }

local function setMsg(text)
    if keyMsg then keyMsg:SetText(text or "") end
end

-- Make sure the WFRotation macro exists (creating it from the selected rotation) and
-- then bind. Binding needs the macro, which is why "Set key" used to fail silently.
local function tryBind(combo)
    if GetMacroIndexByName(WF.macroName) == 0 then
        if not (selected and WF.applyPreset(selected, false, true)) then
            setMsg("|cffff5555Couldn't create the macro. Select a rotation and click Apply first.|r")
            return
        end
    end
    if WF.bindKey(combo) then
        setMsg("|cff55ff55Bound " .. combo .. " to the rotation.|r")
    else
        setMsg("|cffff5555Couldn't bind " .. combo .. " (see chat).|r")
    end
    refreshHeader()
end

local function stopCapture()
    capturing = false
    win:EnableKeyboard(false)
    setMsg("")
    refreshHeader()
end

local function startCapture()
    if InCombatLockdown() then setMsg("|cffff5555Can't change bindings in combat.|r") return end
    capturing = true
    win:EnableKeyboard(true)
    win:SetPropagateKeyboardInput(false)
    setMsg("Press the key or mouse button you want (Esc cancels)...")
    refreshHeader()
end

local function modifiers()
    return (IsAltKeyDown() and "ALT-" or "") .. (IsControlKeyDown() and "CTRL-" or "")
        .. (IsShiftKeyDown() and "SHIFT-" or "")
end

local function onKeyDown(_, key)
    if not capturing then return end
    if MODIFIER_KEYS[key] then return end
    if key == "ESCAPE" then stopCapture() return end
    capturing = false
    win:EnableKeyboard(false)
    tryBind(modifiers() .. key)
end

local function onMouseDown(_, button)
    if not capturing or button == "LeftButton" or button == "RightButton" then return end
    local name = (button == "MiddleButton") and "BUTTON3" or button:upper()
    capturing = false
    win:EnableKeyboard(false)
    tryBind(modifiers() .. name)
end

local function clearKeys()
    if InCombatLockdown() then WF.say("can't change bindings in combat.") return end
    for _, k in ipairs(bindingKeys()) do SetBinding(k) end
    SaveBindings(GetCurrentBindingSet())
    setMsg("Key binding cleared.")
    refreshHeader()
end

----------------------------------------------------------------------
-- Window
----------------------------------------------------------------------
local function buildWindow()
    win = CreateFrame("Frame", "ForeverRotationsUI", UIParent, "BasicFrameTemplateWithInset")
    win:SetSize(400, 676)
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
    card:SetColorTexture(0, 0, 0, 0.35)
    card:SetPoint("TOPLEFT", 12, -30); card:SetSize(376, 58)
    hdrIcon = win:CreateTexture(nil, "ARTWORK")
    hdrIcon:SetSize(44, 44); hdrIcon:SetPoint("TOPLEFT", 18, -37)
    hdrIcon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    hdrName = win:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    hdrName:SetPoint("TOPLEFT", hdrIcon, "TOPRIGHT", 10, -2); hdrName:SetWidth(310); hdrName:SetJustifyH("LEFT")
    hdrStatus = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hdrStatus:SetPoint("TOPLEFT", hdrName, "BOTTOMLEFT", 0, -6)

    -- list
    local h1 = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    h1:SetPoint("TOPLEFT", 14, -98); h1:SetText("Rotations")
    showAll = CreateFrame("CheckButton", nil, win, "UICheckButtonTemplate")
    showAll:SetSize(22, 22); showAll:SetPoint("TOPRIGHT", -112, -94)
    showAll.text = showAll:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    showAll.text:SetPoint("LEFT", showAll, "RIGHT", 2, 0); showAll.text:SetText("All classes")
    showAll:SetScript("OnClick", function() rebuildList() end)

    scroll = CreateFrame("ScrollFrame", "ForeverRotationsList", win, "UIPanelScrollFrameTemplate")
    scroll:SetPoint("TOPLEFT", 14, -120); scroll:SetSize(334, 156)
    content = CreateFrame("Frame", nil, scroll)
    content:SetSize(334, 26)
    scroll:SetScrollChild(content)
    local hint = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    hint:SetPoint("TOPLEFT", 14, -280); hint:SetText("Double-click a rotation to apply it to your macro.")

    -- macro text
    local h2 = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    h2:SetPoint("TOPLEFT", 14, -304); h2:SetText("Macro text")
    meter = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    meter:SetPoint("TOPRIGHT", -16, -306)
    local bg = win:CreateTexture(nil, "BACKGROUND")
    bg:SetColorTexture(0, 0, 0, 0.55)
    bg:SetPoint("TOPLEFT", 12, -324); bg:SetSize(376, 132)
    preview = CreateFrame("EditBox", nil, win)
    preview:SetMultiLine(true); preview:SetAutoFocus(false)
    preview:SetFontObject(ChatFontNormal)
    preview:SetSize(360, 120); preview:SetPoint("TOPLEFT", 20, -330)
    preview:SetScript("OnEscapePressed", preview.ClearFocus)
    preview:SetScript("OnTextChanged", function(self, user)
        if user then self:SetText(currentText) end -- read-only
    end)
    meterBar = win:CreateTexture(nil, "ARTWORK")
    meterBar:SetHeight(3); meterBar:SetPoint("TOPLEFT", 12, -459); meterBar:SetWidth(1)

    -- actions
    local apply = makeButton(win, 178, 28, "Apply to macro", function()
        if selected and WF.applyPreset(selected, false) then refreshHeader() end
    end)
    apply:SetPoint("TOPLEFT", 12, -472)
    tip(apply, "Writes this rotation into your WFRotation macro (created if needed).")
    local pick = makeButton(win, 178, 28, "Pick up macro", function()
        WF.pickup()
    end)
    pick:SetPoint("TOPLEFT", 210, -472)
    tip(pick, "Puts the macro on your cursor. Drop it on an action bar that does not change with forms.")

    -- key binding
    local h3 = win:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    h3:SetPoint("TOPLEFT", 14, -512); h3:SetText("Key binding")
    keyBtn = makeButton(win, 230, 26, "Set key", function()
        if capturing then stopCapture() else startCapture() end
    end)
    keyBtn:SetPoint("TOPLEFT", 12, -532)
    tip(keyBtn, "Click, then press the key (with Shift/Ctrl/Alt if you like). Works in every form. Esc cancels.")
    keyMsg = win:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    keyMsg:SetPoint("TOPLEFT", 14, -564); keyMsg:SetWidth(372); keyMsg:SetJustifyH("LEFT")
    local clr = makeButton(win, 70, 26, "Clear", clearKeys)
    clr:SetPoint("TOPLEFT", 248, -532)
    tip(clr, "Remove the key binding.")

    local bleeds = CreateFrame("CheckButton", nil, win, "UICheckButtonTemplate")
    bleeds:SetSize(24, 24); bleeds:SetPoint("TOPLEFT", 12, -584)
    bleeds.text = bleeds:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    bleeds.text:SetPoint("LEFT", bleeds, "RIGHT", 2, 0)
    bleeds.text:SetText("Show bleed timers (Rake / Rip / Faerie Fire / Lacerate)")
    bleeds:SetChecked(not db().bleedsHidden)
    bleeds:SetScript("OnClick", function(self)
        if WF.toggleBleeds then WF.toggleBleeds(self:GetChecked() and true or false) end
    end)

    fastBox = CreateFrame("CheckButton", nil, win, "UICheckButtonTemplate")
    local fast = fastBox
    fast:SetSize(24, 24); fast:SetPoint("TOPLEFT", 12, -608)
    fast.text = fast:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    fast.text:SetPoint("LEFT", fast, "RIGHT", 2, 0)
    fast.text:SetText("Fast response (cast on key down, 400 ms spell queue)")
    fast:SetChecked(WF.fastOn and WF.fastOn() and true or false)
    fast:SetScript("OnClick", function(self)
        if not WF.setFast(self:GetChecked() and true or false) then self:SetChecked(not self:GetChecked()) end
    end)
    tip(fast, "A held key does not repeat a macro in WoW, so tap the key. This makes each tap register as early as possible and queues a tap made just before the global cooldown ends.")

    local foot = win:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    foot:SetPoint("BOTTOMLEFT", 14, 8); foot:SetWidth(372); foot:SetJustifyH("LEFT")
    foot:SetText("Shift into your form yourself. Macros never change forms for you.")

    win:Hide()
    rebuildList()
end

function WF.toggleUI()
    if not win then buildWindow() end
    if win:IsShown() then win:Hide() else
        refreshHeader()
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
    icon:SetTexture(WF.iconFor and WF.iconFor("Rake") or 134400)
    icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)

    mm:SetScript("OnClick", function(_, button)
        if button == "RightButton" then WF.pickup() else WF.toggleUI() end
    end)
    mm:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:AddLine("Forever Rotations")
        GameTooltip:AddLine("Rotation: " .. (db().last or "none chosen"), 1, 1, 1)
        local keys = table.concat(bindingKeys(), ", ")
        GameTooltip:AddLine("Key: " .. (keys ~= "" and keys or "none"), 1, 1, 1)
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
