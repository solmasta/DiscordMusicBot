-- Forever Rotations debuff timers: shows how long YOUR debuffs (and some buffs) from the
-- rotation you are using have left. Display only - a macro cannot act on these.
local _, WF = ...

local ROW_H, W = 22, 214
local frame, rows = nil, {}

local function db() return ForeverRotationsDB end

-- Which debuffs are shown follows the active preset (its `track` list).

-- returns expirationTime, duration, stacks for a debuff on the target that YOU applied
-- Entries are debuff names on the target you applied ("Rake"), or "buff:Name" for a buff on
-- yourself ("buff:Slice and Dice").
local function myAura(entry)
    local unit, filter, name = "target", "HARMFUL|PLAYER", entry
    local buff = entry:match("^buff:(.+)$")
    if buff then unit, filter, name = "player", "HELPFUL|PLAYER", buff end
    if AuraUtil and AuraUtil.FindAuraByName then
        local ok, n, _, count, _, duration, expires = pcall(AuraUtil.FindAuraByName, name, unit, filter)
        if ok then
            if n then return expires, duration, count end
            return nil
        end
    end
    if C_UnitAuras and C_UnitAuras.GetAuraDataBySpellName then
        local ok, a = pcall(C_UnitAuras.GetAuraDataBySpellName, unit, name, filter)
        if ok then
            if a then return a.expirationTime, a.duration, a.applications end
            return nil
        end
    end
    local fn = buff and UnitBuff or UnitDebuff
    if fn then
        for i = 1, 40 do
            local n, _, count, _, duration, expires, source = fn(unit, i)
            if not n then break end
            if n == name and (source == "player" or buff) then return expires, duration, count end
        end
    end
end

local function update()
    if not frame then return end
    local has = UnitExists("target") and UnitCanAttack("player", "target") and not UnitIsDead("target")
    frame:SetAlpha(has and 1 or 0.4)
    local now = GetTime()
    for _, r in ipairs(rows) do
      if r.spell then
        local expires, duration, stacks
        if has or r.spell:match("^buff:") then expires, duration, stacks = myAura(r.spell) end
        local remaining = expires and expires > 0 and (expires - now) or nil
        if remaining and remaining > 0 then
            local frac = (duration and duration > 0) and math.min(1, remaining / duration) or 1
            r.fill:SetWidth(math.max(1, (W - 28) * frac))
            local red, green, blue = 0.25, 0.75, 0.3          -- healthy
            if remaining <= 2 then red, green, blue = 0.85, 0.2, 0.2   -- refresh now
            elseif remaining <= 5 then red, green, blue = 0.9, 0.75, 0.15 end -- refresh soon
            r.fill:SetColorTexture(red, green, blue, 0.9)
            local label = ("%.1fs"):format(remaining)
            if stacks and stacks > 1 then label = label .. " x" .. stacks end
            r.time:SetText(label)
        else
            r.fill:SetWidth(1)
            r.fill:SetColorTexture(0.5, 0.1, 0.1, 0.9)
            r.time:SetText((has or r.spell:match("^buff:")) and "|cffff5555DOWN|r" or "-")
        end
      end
    end
end


local function makeRow(i)
    local r = {}
    r.icon = frame:CreateTexture(nil, "ARTWORK")
    r.icon:SetSize(18, 18)
    r.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
    r.back = frame:CreateTexture(nil, "BACKGROUND", nil, 1)
    r.back:SetColorTexture(0, 0, 0, 0.6)
    r.back:SetSize(W - 30, 14)
    r.fill = frame:CreateTexture(nil, "ARTWORK")
    r.fill:SetHeight(14); r.fill:SetWidth(1)
    r.name = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    r.time = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    rows[i] = r
    return r
end

-- The timers only ever show your own class's spells. Saved settings are shared by all your
-- characters, so the last rotation used may belong to another class: then this class's first
-- rotation is used instead.
local function presetClass(p)
    return WF.GROUP_CLASS and WF.GROUP_CLASS[p.group or ""]
end

local function classDefault()
    for _, p in ipairs(WF.presets or {}) do
        if presetClass(p) == WF.playerClass and p.track then return p.track end
    end
    return {}
end

local function known(spell)
    return spell:match("^buff:") or (WF.iconFor and WF.iconFor(spell) ~= 134400)
end

local current, lastList, lastPreset

-- Show rows for these debuff names: only ones this character knows. If it knows none of them
-- (another class's list, or spells not loaded yet), fall back to this class's default list.
function WF.setTracked(list, preset)
    if not frame then return end
    lastList, lastPreset = list, preset
    if preset and presetClass(preset) and presetClass(preset) ~= WF.playerClass then list = nil end
    list = list or classDefault()
    local use = {}
    for _, spell in ipairs(list) do if known(spell) then use[#use + 1] = spell end end
    -- Faerie Fire: the rotations use the Feral one once you have it, else the normal one (4.62)
    local hasFeral = false
    for _, spell in ipairs(use) do if spell == "Faerie Fire (Feral)" then hasFeral = true end end
    if hasFeral then
        for i = #use, 1, -1 do if use[i] == "Faerie Fire" then table.remove(use, i) end end
    end
    if #use == 0 then
        for _, spell in ipairs(classDefault()) do if known(spell) then use[#use + 1] = spell end end
    end
    local key = table.concat(use, "|")
    if key == current then return end
    current = key
    for i, spell in ipairs(use) do
        local r = rows[i] or makeRow(i)
        local y = -4 - (i - 1) * ROW_H
        r.spell = spell
        r.icon:ClearAllPoints(); r.icon:SetPoint("TOPLEFT", 4, y)
        r.icon:SetTexture(WF.iconOrFallback and WF.iconOrFallback((spell:gsub("^buff:", ""))) or 134400)
        r.back:ClearAllPoints(); r.back:SetPoint("TOPLEFT", 26, y - 2)
        r.fill:ClearAllPoints(); r.fill:SetPoint("TOPLEFT", 26, y - 2)
        r.name:ClearAllPoints(); r.name:SetPoint("TOPLEFT", 30, y - 3); r.name:SetText((spell:gsub("^buff:", "")))
        r.time:ClearAllPoints(); r.time:SetPoint("TOPRIGHT", -8, y - 3)
        r.icon:Show(); r.back:Show(); r.fill:Show(); r.name:Show(); r.time:Show()
    end
    for i = #use + 1, #rows do
        local r = rows[i]
        r.spell = nil
        r.icon:Hide(); r.back:Hide(); r.fill:Hide(); r.name:Hide(); r.time:Hide()
    end
    frame:SetSize(W, 8 + math.max(1, #use) * ROW_H)
end

local function build()
    frame = CreateFrame("Frame", "ForeverRotationsBleeds", UIParent)
    frame:SetClampedToScreen(true)
    frame:SetMovable(true); frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", frame.StartMoving)
    frame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local p, _, rp, x, y = self:GetPoint()
        db().bleedPos = { p, rp, x, y }
    end)
    local pos = db().bleedPos
    if pos then frame:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4]) else frame:SetPoint("CENTER", 0, -160) end

    local bg = frame:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints(); bg:SetColorTexture(0, 0, 0, 0.45)

    local acc = 0
    frame:SetScript("OnUpdate", function(_, dt)
        acc = acc + dt
        if acc < 0.1 then return end
        acc = 0
        update()
    end)
    frame:SetShown(not db().bleedsHidden)
end

function WF.bleedsShown()
    return frame and frame:IsShown() or false
end

function WF.toggleBleeds(on)
    if not frame then return end
    if on == nil then on = not frame:IsShown() end
    db().bleedsHidden = not on
    frame:SetShown(on)
end

-- The rotation on the WFRotation macro, if it is one of this class's (or your own).
local function activeTrack()
    for _, p in ipairs(WF.allPresets and WF.allPresets() or WF.presets or {}) do
        if p.name == db().last then
            local c = presetClass(p)
            if c == WF.playerClass or (not c and p.custom) then return p.track, p end
        end
    end
end

function WF.initBleeds()
    build()
    WF.setTracked(activeTrack())
    -- spell names are not always known at login: check again once they are
    local ev = CreateFrame("Frame")
    WF.listen(ev, "PLAYER_ENTERING_WORLD", "SPELLS_CHANGED")
    ev:SetScript("OnEvent", function()
        current = nil
        if lastList or lastPreset then WF.setTracked(lastList, lastPreset) else WF.setTracked(activeTrack()) end
    end)
end
