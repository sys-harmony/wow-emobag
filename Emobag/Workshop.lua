-- Emobag - Workshop: the bottom of the bag, where /me lines are written, played and crafted
local ADDON, ns = ...
local L = ns.L

local EMOTE_COLOR = { 1, .5, .25 }   -- the color of /me in the chat
local PALETTE_COLUMNS, PALETTE_ICON, PALETTE_GAP = 8, 32, 4
local PALETTE = {
    "INV_Misc_Note_01", "INV_Drink_08", "INV_Misc_Food_15", "INV_Misc_Fork&Knife", "INV_Misc_Bomb_04",
    "INV_ValentinesCard01", "INV_RoseBouquet01", "Spell_Magic_PolymorphChicken", "INV_Scroll_01",
    "INV_Misc_Book_09", "INV_Misc_Map_01", "INV_Misc_Bag_08", "INV_Misc_Gift_01", "INV_Misc_Key_03",
    "INV_Misc_Lantern_01", "INV_Misc_Candle_01", "INV_Misc_PocketWatch_01", "INV_Misc_Spyglass_02",
    "INV_Misc_Drum_05", "INV_Misc_Flute_01", "INV_Misc_Horn_01", "INV_Misc_Toy_01", "INV_Misc_Toy_02",
    "INV_Misc_Toy_03", "INV_Misc_Fish_01", "INV_Fishingpole_02", "INV_Egg_03", "INV_Misc_Head_Murloc_01",
    "INV_Misc_Head_Dragon_01", "INV_Misc_Bone_HumanSkull_01", "Spell_Nature_Polymorph", "Spell_Shadow_SummonImp",
    "INV_Sword_04", "INV_Axe_01", "INV_Shield_06", "INV_Crown_01", "INV_Misc_Rune_02", "INV_Misc_Orb_01",
    "INV_Misc_Idol_03", "INV_Misc_StoneTablet_05", "INV_Misc_Cauldron_Arcane", "INV_Potion_71",
    "Spell_Fire_Fire", "Spell_Frost_FrostBolt02", "INV_Misc_Coin_01", "INV_Misc_Coin_02", "INV_Feather_01",
    "Ability_Mount_RidingHorse",
}

local shop                  -- the widgets
local icon = ns.DEFAULT_ICON
local editing               -- the saved line being edited, nil when writing a new one

local function PlayerName()
    local name = UnitName("player")
    return not ns.IsSecret(name) and name or L.NOBODY
end

local function Refresh()
    local text = ns.CleanLine(shop.Input:GetText())
    shop.Icon.Texture:SetTexture(ns.ICONS .. icon)
    shop.Preview:SetText(text ~= "" and PlayerName() .. " " .. ns.Expand(text) or "")
    shop.Say:SetEnabled(text ~= "")
    shop.Make:SetEnabled(text ~= "")
    shop.Make:SetText(editing and L.CRAFT_SAVE or L.CRAFT_MAKE)
end

local function Clear()
    editing, icon = nil, ns.DEFAULT_ICON
    shop.Input:SetText("")
    shop.Input:ClearFocus()
    Refresh()
end

local function Say()
    local text = ns.CleanLine(shop.Input:GetText())
    if text ~= "" then ns.Say(text, editing and "me:" .. editing.id) end
    shop.Input:ClearFocus()
end

local function Make()
    local text = ns.CleanLine(shop.Input:GetText())
    if text == "" then return end
    if editing then
        ns.EditLine(editing, text, icon)
    else
        local item = ns.AddLine(text, icon, PlayerName())
        ns.Print(L.MADE:format(ns.Colored("[" .. item.name .. "]", 1)))
    end
    Clear()
    ns.PlayKit("IG_ABILITY_ICON_DROP")
    ns.ShowCategory("MINE")
end

function ns.StartEditing(line)
    editing, icon = line, line.icon
    shop.Input:SetText(ns.ToLocal(line.text))
    shop.Input:SetFocus()
    Refresh()
end

-- line was thrown away: stop editing it.
function ns.StopEditing(line)
    if editing == line then Clear() end
end

------------------------------------------------------------------------
-- Icon palette
------------------------------------------------------------------------
local function CreatePalette(parent)
    local rows = math.ceil(#PALETTE / PALETTE_COLUMNS)
    local step = PALETTE_ICON + PALETTE_GAP
    local f = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    f:Hide()
    f:SetSize(PALETTE_COLUMNS * step - PALETTE_GAP + 24, rows * step - PALETTE_GAP + 24)
    f:SetFrameStrata("DIALOG")
    f:EnableMouse(true)
    f:SetBackdrop({
        bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background-Dark",
        edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 16,
        insets = { left = 4, right = 4, top = 4, bottom = 4 },
    })
    f.buttons = {}
    for i, name in ipairs(PALETTE) do
        local b = CreateFrame("Button", nil, f)
        b:SetSize(PALETTE_ICON, PALETTE_ICON)
        b:SetPoint("TOPLEFT", 12 + (i - 1) % PALETTE_COLUMNS * step, -12 - math.floor((i - 1) / PALETTE_COLUMNS) * step)
        b:SetNormalTexture(ns.ICONS .. name)
        b:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
        b:SetScript("OnClick", function()
            icon = name
            f:Hide()
            Refresh()
        end)
        f.buttons[i] = b
    end
    return f
end

------------------------------------------------------------------------
-- Building it
------------------------------------------------------------------------
local function CreateButton(parent, text, onClick)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetText(text)
    b:SetSize(math.max(84, math.ceil(b:GetTextWidth()) + 28), 22)
    b:SetScript("OnClick", onClick)
    return b
end

-- The words menu: a click writes the word where the text cursor is.
local function ShowWords(button)
    if not (MenuUtil and MenuUtil.CreateContextMenu) then return end
    MenuUtil.CreateContextMenu(button, function(_, menu)
        menu:CreateTitle(L.CRAFT_WORDS)
        for _, word in ipairs(ns.WORDS) do
            menu:CreateButton(ns.WordLabel(word), function()
                shop.Input:SetFocus()
                shop.Input:Insert(ns.WordLabel(word))
            end)
        end
    end)
end

local function Hint(widget, text)
    widget:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:SetText(text, 1, .82, 0, 1, true)
        GameTooltip:Show()
    end)
    widget:SetScript("OnLeave", function() GameTooltip:Hide() end)
end

function ns.CreateWorkshop(bag)
    shop = {}
    bag.workshop = shop
    local left, width = ns.BAG_LEFT, ns.BAG_INNER_WIDTH

    shop.Icon = CreateFrame("Button", nil, bag)
    shop.Icon:SetSize(32, 32)
    shop.Icon:SetPoint("TOPLEFT", left, -358)
    shop.Icon.Texture = shop.Icon:CreateTexture(nil, "ARTWORK")
    shop.Icon.Texture:SetAllPoints()
    shop.Icon:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    Hint(shop.Icon, L.CRAFT_ICON)
    shop.Palette = CreatePalette(bag)
    shop.Palette:SetPoint("BOTTOMLEFT", shop.Icon, "TOPLEFT", -6, 6)
    shop.Icon:SetScript("OnClick", function() shop.Palette:SetShown(not shop.Palette:IsShown()) end)

    shop.Input = CreateFrame("EditBox", nil, bag, "InputBoxInstructionsTemplate")
    shop.Input:SetAutoFocus(false)
    shop.Input:SetSize(width - 46, 24)
    shop.Input:SetPoint("TOPLEFT", left + 46, -362)
    shop.Input:SetMaxBytes(256)   -- one more than what fits: the game counts the end of the text
    if shop.Input.Instructions then
        shop.Input.Instructions:SetText(L.CRAFT_HINT)
        shop.Input.Instructions:SetPoint("TOPLEFT", 2, 0)
    end
    shop.Input:HookScript("OnTextChanged", Refresh)
    shop.Input:SetScript("OnEnterPressed", Say)
    shop.Input:SetScript("OnEscapePressed", Clear)

    shop.Preview = bag:CreateFontString(nil, "ARTWORK", "GameFontHighlightSmall")
    shop.Preview:SetPoint("TOPLEFT", left, -394)
    shop.Preview:SetSize(width, 24)
    shop.Preview:SetJustifyH("LEFT")
    shop.Preview:SetJustifyV("TOP")
    shop.Preview:SetTextColor(unpack(EMOTE_COLOR))

    shop.Words = CreateButton(bag, "{...}", ShowWords)
    shop.Words:SetWidth(46)
    shop.Words:SetPoint("BOTTOMLEFT", left, 10)
    Hint(shop.Words, L.CRAFT_WORDS)
    shop.Make = CreateButton(bag, L.CRAFT_MAKE, Make)
    shop.Make:SetPoint("BOTTOMRIGHT", -left, 10)
    shop.Say = CreateButton(bag, L.CRAFT_SAY, Say)
    shop.Say:SetPoint("RIGHT", shop.Make, "LEFT", -4, 0)

    bag:HookScript("OnShow", Refresh)   -- the preview follows the target and the zone
    bag:HookScript("OnHide", function() shop.Palette:Hide() end)
    bag:RegisterEvent("PLAYER_TARGET_CHANGED")
    bag:HookScript("OnEvent", function(self) if self:IsShown() then Refresh() end end)
    Refresh()
end
