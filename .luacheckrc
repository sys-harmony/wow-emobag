-- luacheck configuration (https://luacheck.readthedocs.io).
-- WoW: Forever runs Lua 5.1 (in game: /run print(_VERSION)).
std = "lua51"
max_line_length = false
-- Event handlers and callbacks receive arguments they do not always need.
unused_args = false

include_files = { "Emobag/**/*.lua" }

ignore = {
    "211/ADDON", -- local ADDON, ns = ...: not every file needs the addon name
    "542",       -- empty if branches, kept on purpose to document a case
}

-- Globals the addon defines: saved variables, slash commands, key bindings
-- and functions named in the TOC or in Bindings.xml.
globals = {
    "BINDING_HEADER_EMOBAG", "BINDING_NAME_EMOBAG_TOGGLE",
    "Emobag_OnAddonCompartmentClick", "Emobag_OnAddonCompartmentEnter", "Emobag_OnAddonCompartmentLeave",
    "Emobag_PlayFavorite", "Emobag_Toggle", "EmobagDB",
    "SLASH_EMOBAG1", "SLASH_EMOBAG2", "SlashCmdList", "StaticPopupDialogs",
}

-- The WoW API the addon reads. A name missing here is either new API to add,
-- or a typo.
read_globals = {
    "C_ChatInfo", "ClearCursor", "Constants", "CreateFrame", "CreateMacro",
    "CreateSettingsButtonInitializer", "C_Timer", "DEFAULT_CHAT_FRAME", "DeleteMacro", "DoEmote",
    "EditMacro", "ERR_NOT_IN_COMBAT", "GameTooltip", "GameTooltip_AddBlankLineToTooltip",
    "GameTooltip_AddInstructionLine", "GameTooltip_AddNormalLine", "GameTooltip_SetTitle", "GetCursorInfo",
    "GetCursorPosition", "GetInventoryItemLink", "GetLocale", "GetMacroInfo", "GetMinimapShape",
    "GetMinimapZoneText", "GetNumMacros", "GetRealZoneText", "GetTime", "hooksecurefunc",
    "InCombatLockdown", "issecretvalue", "ITEM_CREATED_BY", "ITEM_QUALITY_COLORS",
    "ITEM_SPELL_TRIGGER_ONUSE", "MAXEMOTEINDEX", "MenuUtil", "Minimap", "NO", "PickupMacro", "PlaySound",
    "SendChatMessage", "Settings", "SOUNDKIT", "StaticPopup_Show", "strtrim", "UIErrorsFrame", "UIParent",
    "UISpecialFrames", "UnitFactionGroup", "UnitName", "YES",
}
