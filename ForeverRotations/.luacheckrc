-- luacheck config for Forever Rotations (WoW addons run Lua 5.1)
std = "lua51"
max_line_length = false
unused_args = false
ignore = {
    "212",  -- unused argument (event handler signatures)
    "42.",  -- shadowing a local (loop variables like `p`, `_`)
    "43.",  -- shadowing an upvalue
}

-- Globals this addon writes.
globals = {
    "ForeverRotationsDB",
    "SLASH_FOREVERROTATIONS1", "SLASH_FOREVERROTATIONS2",
    "SlashCmdList", "StaticPopupDialogs", "BINDING_HEADER_FOREVERROTATIONS",
}

-- WoW API this addon reads. Anything else is reported, which catches typos.
read_globals = {
    "GetActionInfo", "GetActionText", "PlaceAction", "GetCursorInfo", "ClearCursor", "C_Timer",
    "AuraUtil", "C_Spell", "C_UnitAuras", "ChatFontNormal", "CreateFrame", "CreateMacro",
    "EditMacro", "GameTooltip", "GameTooltip_Hide", "GetBindingKey", "GetCVar",
    "GetCurrentBindingSet", "GetCursorPosition", "GetMacroIndexByName", "GetMacroInfo",
    "GetSpellInfo", "GetTime", "InCombatLockdown", "IsAltKeyDown", "IsControlKeyDown",
    "IsShiftKeyDown", "Minimap", "PickupMacro", "RAID_CLASS_COLORS", "SaveBindings",
    "SetBinding", "SetCVar", "UIParent", "UISpecialFrames", "UnitCanAttack", "UnitClass",
    "UnitBuff", "UnitDebuff", "UnitExists", "UnitIsDead", "tinsert",
    "IsInInstance", "GetCVarBool", "SecureHandlerWrapScript", "StaticPopup_Show", "YES", "NO",
    "C_AddOns", "GetAddOnMetadata", "IsPlayerSpell", "IsSpellKnown", "C_SpellBook",
    "Enum", "GetNumSpellTabs", "GetSpellTabInfo", "GetSpellBookItemName", "GetSpellName",
    "GetSpellBookItemInfo", "BOOKTYPE_SPELL", "AddonCompartmentFrame", "GetBindingAction",
}
