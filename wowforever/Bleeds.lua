-- WoW Forever bleed/debuff timers: shows how long YOUR Rake, Rip, Faerie Fire and
-- Lacerate have left on the target. Display only - a macro cannot act on these.
local _, WF = ...

local TRACK = { "Rake", "Rip", "Faerie Fire", "Lacerate" }
local ROW_H, W = 22, 214
local frame, rows = nil, {}

local function db() return WoWForeverDB end

-- returns expirationTime, duration, stacks for a debuff on the target that YOU applied
local function myDebuff(name)
    if AuraUtil and AuraUtil.FindAuraByName then
        local ok, n, _, count, _, duration, expires = pcall(AuraUtil.FindAuraByName, name, "target", "HARMFUL|PLAYER")
        if ok then
            if n then return expires, duration, count end
            return nil
        end
    end
    if C_UnitAuras and C_UnitAuras.GetAuraDataBySpellName then
        local ok, a = pcall(C_UnitAuras.GetAuraDataBySpellName, "target", name, "HARMFUL|PLAYER")
        if ok then
            if a then return a.expirationTime, a.duration, a.applications end
            return nil
        end
    end
    if UnitDebuff then
        for i = 1, 40 do
            local n, _, count, _, duration, expires, source = UnitDebuff("target", i)
            if not n then break end
            if n == name and source == "player" then return expires, duration, count end
        end
    end
end

local function update()
    if not frame then return end
    local has = UnitExists("target") and UnitCanAttack("player", "target") and not UnitIsDead("target")
    frame:SetAlpha(has and 1 or 0.4)
    local now = GetTime()
    for _, r in ipairs(rows) do
        local expires, duration, stacks
        if has then expires, duration, stacks = myDebuff(r.spell) end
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
            r.time:SetText(has and "|cffff5555DOWN|r" or "-")
        end
    end
end

local function build()
    frame = CreateFrame("Frame", "WoWForeverBleeds", UIParent)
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

    -- only rows for abilities this character actually has (fall back to all)
    local known = {}
    for _, spell in ipairs(TRACK) do
        if WF.iconFor and WF.iconFor(spell) ~= 134400 then known[#known + 1] = spell end
    end
    if #known == 0 then known = TRACK end

    for i, spell in ipairs(known) do
        local r = { spell = spell }
        local y = -4 - (i - 1) * ROW_H
        r.icon = frame:CreateTexture(nil, "ARTWORK")
        r.icon:SetSize(18, 18); r.icon:SetPoint("TOPLEFT", 4, y)
        r.icon:SetTexture(WF.iconFor and WF.iconFor(spell) or 134400)
        r.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
        r.back = frame:CreateTexture(nil, "BACKGROUND", nil, 1)
        r.back:SetColorTexture(0, 0, 0, 0.6)
        r.back:SetPoint("TOPLEFT", 26, y - 2); r.back:SetSize(W - 30, 14)
        r.fill = frame:CreateTexture(nil, "ARTWORK")
        r.fill:SetPoint("TOPLEFT", 26, y - 2); r.fill:SetHeight(14); r.fill:SetWidth(1)
        r.name = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        r.name:SetPoint("TOPLEFT", 30, y - 3); r.name:SetText(spell)
        r.time = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        r.time:SetPoint("TOPRIGHT", -8, y - 3)
        rows[i] = r
    end
    frame:SetSize(W, 8 + #known * ROW_H)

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

function WF.initBleeds()
    build()
end
