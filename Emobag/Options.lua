-- Emobag - Options: the options panel, the add-ons menu entry and the key bindings
local ADDON, ns = ...
local L = ns.L

------------------------------------------------------------------------
-- Options panel (Game Menu > Options > AddOns > Emobag)
------------------------------------------------------------------------
local category
local settings = {}   -- registered settings, by saved key

local OPTIONS = {
    { key = "closeOnUse",  label = "OPT_CLOSE",    default = false },
    { key = "announce",    label = "OPT_ANNOUNCE", default = true },
    { key = "sound",       label = "OPT_SOUND",    default = true },
    { key = "showMinimap", label = "OPT_MINIMAP",  default = true, onChange = function() ns.UpdateMinimapButton() end },
}

function ns.InitOptions()
    if category or not (Settings and Settings.RegisterVerticalLayoutCategory) then return end
    local layout
    category, layout = Settings.RegisterVerticalLayoutCategory(L.ADDON_NAME)
    if CreateSettingsButtonInitializer then
        layout:AddInitializer(CreateSettingsButtonInitializer(L.OPT_BAG, L.OPT_OPEN, ns.OpenBag, nil, true))
    end
    for _, option in ipairs(OPTIONS) do
        local setting = Settings.RegisterAddOnSetting(category, "Emobag_" .. option.key, option.key,
            ns.db, Settings.VarType.Boolean, L[option.label], option.default)
        if option.onChange then setting:SetValueChangedCallback(option.onChange) end
        Settings.CreateCheckbox(category, setting, L[option.label .. "_TT"])
        settings[option.key] = setting
    end
    Settings.RegisterAddOnCategory(category)
end

-- Changes an option from code (a slash command) so the options panel stays in step.
function ns.SetOption(key, value)
    if settings[key] then settings[key]:SetValue(value) else ns.db[key] = value end
end

function ns.OpenOptions()
    if category and Settings.OpenToCategory then Settings.OpenToCategory(category:GetID()) end
end

------------------------------------------------------------------------
-- Add-on compartment (the add-ons menu next to the minimap)
------------------------------------------------------------------------
function Emobag_OnAddonCompartmentClick(addonName, mouseButton)
    if mouseButton == "RightButton" then ns.OpenOptions() else ns.ToggleBag() end
end

-- Shared by the add-on compartment and the minimap button.
function ns.ShowSummaryTooltip(owner, anchor)
    local legendary = 0
    for _, uses in pairs(ns.db.uses) do
        if ns.QualityFor(uses) == 5 then legendary = legendary + 1 end
    end
    GameTooltip:SetOwner(owner, anchor or "ANCHOR_LEFT")
    GameTooltip_SetTitle(GameTooltip, L.ADDON_NAME)
    GameTooltip_AddNormalLine(GameTooltip, L.SUMMARY:format(#ns.emotes + #ns.db.lines, legendary))
    GameTooltip_AddBlankLineToTooltip(GameTooltip)
    GameTooltip_AddInstructionLine(GameTooltip, L.MINIMAP_LEFT)
    GameTooltip_AddInstructionLine(GameTooltip, L.MINIMAP_RIGHT)
    GameTooltip:Show()
end

function Emobag_OnAddonCompartmentEnter(addonName, menuButtonFrame)
    ns.ShowSummaryTooltip(menuButtonFrame, "ANCHOR_LEFT")
end

function Emobag_OnAddonCompartmentLeave()
    GameTooltip:Hide()
end

------------------------------------------------------------------------
-- Key bindings (Options > Keybindings > AddOns)
------------------------------------------------------------------------
BINDING_HEADER_EMOBAG = L.ADDON_NAME
BINDING_NAME_EMOBAG_TOGGLE = L.OPT_BAG
for i = 1, 8 do _G["BINDING_NAME_EMOBAG_FAVORITE" .. i] = L.BIND_FAVORITE:format(i) end

function Emobag_Toggle() ns.ToggleBag() end
function Emobag_PlayFavorite(index) ns.PlayFavorite(index) end
