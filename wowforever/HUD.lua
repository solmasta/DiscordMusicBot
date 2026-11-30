-- WoW Forever HUD: watches target health, time-to-die, combo points and Energy.
-- Macros can't branch on these in combat, so the HUD shows a FINISH prompt and
-- you hold Alt while pressing to fire Ferocious Bite (see the cat preset).
local _, WF = ...

local vars = { targetHealthPct = nil, targetHealth = nil, ttd = nil, combo = 0, energy = 0, finish = false }
WF.vars = vars

local samples = {}
local frame, line1, line2, line3

local function db() return WF.getDB() end

local function readCombo()
    if GetComboPoints then
        local n = GetComboPoints("player", "target")
        if n then return n end
    end
    if UnitPower and Enum and Enum.PowerType and Enum.PowerType.ComboPoints then
        return UnitPower("player", Enum.PowerType.ComboPoints) or 0
    end
    return 0
end

local function readEnergy()
    local t = (Enum and Enum.PowerType and Enum.PowerType.Energy) or 3
    return UnitPower("player", t) or 0
end

local wasFinish = false
local function alert()
    if db().sound == false then return end
    pcall(PlaySound, (SOUNDKIT and SOUNDKIT.RAID_WARNING) or 8959, "Master")
end

local function sample()
    local now = GetTime()
    if UnitExists("target") and UnitCanAttack("player", "target") and not UnitIsDead("target") then
        local h, m = UnitHealth("target"), UnitHealthMax("target")
        if m and m > 0 then
            vars.targetHealth = h
            vars.targetHealthPct = h / m * 100
            samples[#samples + 1] = { now, h }
            while #samples > 0 and now - samples[1][1] > 8 do table.remove(samples, 1) end
            vars.ttd = nil
            if #samples >= 2 then
                local dt = now - samples[1][1]
                local dh = samples[1][2] - h
                if dt > 1 and dh > 0 then vars.ttd = h / (dh / dt) end
            end
        end
    else
        vars.targetHealth, vars.targetHealthPct, vars.ttd = nil, nil, nil
        samples = {}
    end
    vars.combo = readCombo()
    vars.energy = readEnergy()
    vars.finish = vars.targetHealthPct ~= nil and vars.targetHealthPct <= (db().finishPct or 20)
    if vars.finish and not wasFinish then alert() end
    wasFinish = vars.finish
end

local function render()
    if not frame or not frame:IsShown() then return end
    if vars.targetHealthPct then
        local ttd = vars.ttd and ("  TTD " .. math.floor(vars.ttd + 0.5) .. "s") or ""
        line1:SetText(("Target: %d%%%s"):format(math.floor(vars.targetHealthPct + 0.5), ttd))
    else
        line1:SetText("Target: -")
    end
    line2:SetText(("Combo: %d    Energy: %d"):format(vars.combo, vars.energy))
    if vars.finish then
        line3:SetText("|cffff3333FINISH! hold ALT = Ferocious Bite|r")
        frame.bg:SetColorTexture(0.4, 0, 0, 0.65)
    else
        line3:SetText(("finish at %d%% health"):format(db().finishPct or 20))
        frame.bg:SetColorTexture(0, 0, 0, 0.5)
    end
end

local function build()
    frame = CreateFrame("Frame", "WoWForeverHUD", UIParent)
    frame:SetSize(230, 58)
    frame:SetClampedToScreen(true)
    frame:SetMovable(true); frame:EnableMouse(true)
    frame:RegisterForDrag("LeftButton")
    frame:SetScript("OnDragStart", frame.StartMoving)
    frame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local p, _, rp, x, y = self:GetPoint()
        db().hudPos = { p, rp, x, y }
    end)
    local pos = db().hudPos
    if pos then frame:SetPoint(pos[1], UIParent, pos[2], pos[3], pos[4]) else frame:SetPoint("CENTER", 0, -220) end
    frame.bg = frame:CreateTexture(nil, "BACKGROUND")
    frame.bg:SetAllPoints(); frame.bg:SetColorTexture(0, 0, 0, 0.5)
    line1 = frame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    line1:SetPoint("TOPLEFT", 8, -6)
    line2 = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    line2:SetPoint("TOPLEFT", 8, -22)
    line3 = frame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    line3:SetPoint("TOPLEFT", 8, -40)
    local acc = 0
    frame:SetScript("OnUpdate", function(_, dt)
        acc = acc + dt
        if acc < 0.2 then return end
        acc = 0
        sample(); render()
    end)
    frame:SetShown(db().hudShown ~= false)
end

function WF.initHUD()
    if db().finishPct == nil then db().finishPct = 20 end
    build()
end

-- Slash handling: returns true if the command was a HUD command.
function WF.hudCommand(cmd, rest)
    if cmd == "hud" then
        local on = rest ~= "off" and (rest == "on" or not frame:IsShown())
        db().hudShown = on
        frame:SetShown(on)
        WF.say("HUD " .. (on and "shown" or "hidden") .. " (drag to move).")
        return true
    elseif cmd == "finish" then
        local n = tonumber(rest)
        if n and n > 0 and n < 100 then
            db().finishPct = n
            WF.say("finish prompt at " .. n .. "% target health.")
        else
            WF.say("usage: /forever finish <percent>, e.g. /forever finish 20")
        end
        return true
    elseif cmd == "sound" then
        db().sound = rest ~= "off"
        WF.say("FINISH sound " .. (db().sound and "on" or "off") .. ".")
        if db().sound then alert() end
        return true
    elseif cmd == "vars" then
        sample()
        WF.say(("target %s%%, ttd %s, combo %d, energy %d, finish=%s"):format(
            vars.targetHealthPct and math.floor(vars.targetHealthPct) or "-",
            vars.ttd and math.floor(vars.ttd) or "-", vars.combo, vars.energy, tostring(vars.finish)))
        return true
    end
end
