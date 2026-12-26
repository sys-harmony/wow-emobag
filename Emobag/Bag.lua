-- Emobag - Bag: the window, its favorite slots, its tabs and its scrolling grid of emotes
local ADDON, ns = ...
local L = ns.L

local COLUMNS, ROWS, SLOT, GAP = 8, 5, 37, 5
local WIDTH, HEIGHT, LEFT = 380, 456, 14
local INNER_WIDTH = WIDTH - 2 * LEFT
local GRID_WIDTH, GRID_HEIGHT = COLUMNS * (SLOT + GAP) - GAP, ROWS * (SLOT + GAP) - GAP
local FAVORITES_Y, GRID_Y = -75, -139
local ICONS = "Interface\\Icons\\"
ns.ICONS, ns.BAG_LEFT, ns.BAG_INNER_WIDTH = ICONS, LEFT, INNER_WIDTH

local TABS = {   -- { category, icon }; the first one shows everything
    { "ALL", "INV_Misc_Bag_08" }, { "MINE", "INV_Hammer_20" },
    { "HELLO", "Spell_Holy_SealOfProtection" }, { "TAVERN", "INV_Drink_08" }, { "DRAMA", "INV_Mask_01" },
    { "SILLY", "Spell_Magic_PolymorphChicken" }, { "WAR", "Ability_DualWield" },
}

local bag
local category = "ALL"
local items = {}             -- what the tab or the search shows
local top, lastTop = 0, 0    -- rows above the first visible one: now, and at the bottom

------------------------------------------------------------------------
-- What the bag shows
------------------------------------------------------------------------
-- A search looks in the whole bag, whatever the tab.
local function VisibleItems()
    local search = ns.Fold(strtrim(bag.SearchBox:GetText() or ""))
    local found = {}
    local function add(list)
        for _, item in ipairs(list) do
            if search ~= "" then
                if item.search:find(search, 1, true) then found[#found + 1] = item end
            elseif category == "ALL" or item.category == category then
                found[#found + 1] = item
            end
        end
    end
    add(ns.LineItems())
    add(ns.emotes)
    return found, search ~= ""
end

------------------------------------------------------------------------
-- Tooltip, written like an item's
------------------------------------------------------------------------
local function ShowTooltip(slot)
    GameTooltip:SetOwner(slot, "ANCHOR_RIGHT")
    local item = slot.item
    if not item then
        GameTooltip:SetText(L.FAVORITE_EMPTY, 1, .82, 0, 1, true)
        GameTooltip:Show()
        return
    end
    local uses = ns.Uses(item.key)
    local quality, nextQuality, nextUses = ns.QualityFor(uses)
    local r, g, b = ns.QualityColor(quality)
    local onUse = ITEM_SPELL_TRIGGER_ONUSE or "Use:"
    GameTooltip:SetText(item.name, r, g, b, 1, true)
    if item.line then
        GameTooltip:AddLine(L.TYPE_LINE, 1, 1, 1)
        GameTooltip:AddLine(onUse .. " /me " .. ns.ToLocal(item.line.text), 0, 1, 0, true)
        if item.line.by then
            GameTooltip:AddLine((ITEM_CREATED_BY or "|cff00ff00<Made by %s>|r"):format(item.line.by), 0, 1, 0)
        end
    else
        if item.bind then GameTooltip:AddLine(L["BIND_" .. item.bind], 1, 1, 1) end
        local english = item.english and "  |cff999999" .. item.english .. "|r" or ""
        GameTooltip:AddDoubleLine(L.TYPE_EMOTE, item.command .. english, 1, 1, 1, 1, 1, 1)
        GameTooltip:AddLine(onUse .. " " .. (item.use or L.USE_DEFAULT), 0, 1, 0, true)
    end
    if nextQuality then
        local name = ns.Colored(ns.QualityName(nextQuality), nextQuality)
        GameTooltip:AddLine(L.PROGRESS:format(uses, nextUses - uses, name), 1, .82, 0, true)
    else
        GameTooltip:AddLine(L.PROGRESS_MAX:format(uses), 1, .82, 0, true)
    end
    GameTooltip:AddLine(" ")
    GameTooltip:AddLine(L.HINT_CLICK, .5, .8, 1)
    GameTooltip:AddLine(slot.favorite and L.HINT_DRAG_FAVORITE or L.HINT_DRAG, .5, .8, 1, true)
    GameTooltip:AddLine(L.HINT_MENU, .5, .8, 1)
    GameTooltip:Show()
end

------------------------------------------------------------------------
-- Favorites
------------------------------------------------------------------------
local function FavoriteSlot(key)
    for index = 1, COLUMNS do
        if ns.db.favorites[index] == key then return index end
    end
end

-- Already in another favorite slot, the item trades places with the one it lands on.
local function SetFavorite(index, key)
    local favorites = ns.db.favorites
    local from = FavoriteSlot(key)
    if from then favorites[from] = favorites[index] end
    favorites[index] = key
    ns.PlayKit("IG_ABILITY_ICON_DROP")
    ns.RefreshBag()
end

local function AddFavorite(key)
    for index = 1, COLUMNS do
        if not ns.db.favorites[index] then return SetFavorite(index, key) end
    end
    ns.Print(L.FAVORITES_FULL)
end

-- The key bindings play them too, with the bag closed.
function ns.PlayFavorite(index)
    local key = ns.db.favorites[index]
    local item = key and ns.ItemByKey(key)
    if item then ns.Play(item) end
end

------------------------------------------------------------------------
-- Slots
------------------------------------------------------------------------
local function ConfirmDelete(line)
    StaticPopupDialogs.EMOBAG_DELETE = StaticPopupDialogs.EMOBAG_DELETE or {
        text = L.DELETE_CONFIRM, button1 = YES, button2 = NO,
        OnAccept = function(_, data)
            ns.DeleteLine(data)
            ns.StopEditing(data)
            ns.RefreshBag()
        end,
        timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3,
    }
    StaticPopup_Show("EMOBAG_DELETE", ns.ToLocal(line.text), nil, line)
end

local function ShowMenu(slot)
    local item = slot.item
    if not (MenuUtil and MenuUtil.CreateContextMenu) then return end
    GameTooltip:Hide()
    MenuUtil.CreateContextMenu(slot, function(_, menu)
        menu:CreateTitle(item.name)
        menu:CreateButton(L.MENU_PLAY, function() ns.Play(item) end)
        local index = FavoriteSlot(item.key)
        if index then
            menu:CreateButton(L.MENU_UNFAVORITE, function()
                ns.db.favorites[index] = nil
                ns.RefreshBag()
            end)
        else
            menu:CreateButton(L.MENU_FAVORITE, function() AddFavorite(item.key) end)
        end
        if item.line then
            menu:CreateButton(L.MENU_EDIT, function() ns.StartEditing(item.line) end)
            menu:CreateButton(L.MENU_DELETE, function() ConfirmDelete(item.line) end)
        end
    end)
end

-- Something is dropped on a slot: a favorite slot keeps it, the bag takes it back.
local function OnDrop(slot)
    local kind, index = GetCursorInfo()
    if kind ~= "macro" then return false end
    local item = ns.ItemFromMacro(index)
    if not item then return false end
    ns.DropMacro(index)
    if slot.favorite then SetFavorite(slot.favorite, item.key) end
    return true
end

local function OnSlotClick(slot, button)
    if OnDrop(slot) or not slot.item then return end
    if button == "RightButton" then return ShowMenu(slot) end
    ns.Play(slot.item)
    if ns.db.closeOnUse then
        bag:Hide()
    elseif GameTooltip:IsOwned(slot) then
        ShowTooltip(slot)   -- the count just moved
    end
end

local function CreateSlot(parent, favorite)
    local slot = CreateFrame("Button", nil, parent)
    slot:SetSize(SLOT, SLOT)
    slot.favorite = favorite
    slot:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    slot:RegisterForDrag("LeftButton")

    local empty = slot:CreateTexture(nil, "BACKGROUND")
    empty:SetTexture("Interface\\Buttons\\UI-EmptySlot")
    empty:SetSize(64, 64)
    empty:SetPoint("CENTER", 0, -1)

    slot.Icon = slot:CreateTexture(nil, "ARTWORK")
    slot.Icon:SetAllPoints()

    slot.Border = slot:CreateTexture(nil, "OVERLAY")
    slot.Border:SetTexture("Interface\\Common\\WhiteIconFrame")
    slot.Border:SetAllPoints()

    slot.Count = slot:CreateFontString(nil, "OVERLAY", "NumberFontNormal")
    slot.Count:SetPoint("BOTTOMRIGHT", -3, 2)

    if favorite then
        slot.Star = slot:CreateTexture(nil, "ARTWORK")
        slot.Star:SetTexture("Interface\\TargetingFrame\\UI-RaidTargetingIcon_1")
        slot.Star:SetSize(18, 18)
        slot.Star:SetPoint("CENTER")
        slot.Star:SetAlpha(.3)
    end

    slot:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    slot:SetPushedTexture("Interface\\Buttons\\UI-Quickslot-Depress")
    slot:SetScript("OnClick", OnSlotClick)
    slot:SetScript("OnReceiveDrag", OnDrop)
    slot:SetScript("OnDragStart", function(self)
        GameTooltip:Hide()
        if self.item then ns.PickupItem(self.item) end
    end)
    slot:SetScript("OnDragStop", ns.EndDrag)
    slot:SetScript("OnEnter", function(self) if self.item or self.favorite then ShowTooltip(self) end end)
    slot:SetScript("OnLeave", function() GameTooltip:Hide() end)
    return slot
end

local function FillSlot(slot, item)
    slot.item = item
    slot.Icon:SetShown(item ~= nil)
    if slot.Star then slot.Star:SetShown(item == nil) end
    local uses = item and ns.Uses(item.key) or 0
    local quality = ns.QualityFor(uses)
    slot.Border:SetShown(item ~= nil and quality >= 2)
    slot.Count:SetText(uses > 9999 and "*" or uses > 0 and tostring(uses) or "")
    if not item then return end
    slot.Icon:SetTexture(ICONS .. item.icon)
    slot.Border:SetVertexColor(ns.QualityColor(quality))
end

------------------------------------------------------------------------
-- Drawing the bag
------------------------------------------------------------------------
local function ShowRows()
    for i, slot in ipairs(bag.slots) do
        FillSlot(slot, items[top * COLUMNS + i])
        if GameTooltip:IsShown() and GameTooltip:IsOwned(slot) then   -- another item is under the mouse
            if slot.item then ShowTooltip(slot) else GameTooltip:Hide() end
        end
    end
end

-- The bar moves freely, the grid by whole rows.
local function OnScroll(_, percentage)
    local row = math.floor(percentage * lastTop + .5)
    if row == top then return end
    top = row
    ShowRows()
end

function ns.RefreshBag()
    if not (bag and bag:IsShown()) then return end
    for index, slot in ipairs(bag.favorites) do
        local key = ns.db.favorites[index]
        FillSlot(slot, key and ns.ItemByKey(key) or nil)
    end

    local searching
    items, searching = VisibleItems()
    local rows = math.ceil(#items / COLUMNS)
    lastTop = math.max(0, rows - ROWS)
    top = math.min(top, lastTop)
    local scrolls = lastTop > 0
    bag.ScrollBar:SetVisibleExtentPercentage(scrolls and ROWS / rows or 1)
    bag.ScrollBar:SetPanExtentPercentage(scrolls and 1 / lastTop or 0)   -- an arrow moves one row
    bag.ScrollBar:SetScrollPercentage(scrolls and top / lastTop or 0)
    ShowRows()

    bag.Title:SetText(searching and L.SEARCH_RESULTS or L["CAT_" .. category])
    bag.Empty:SetShown(#items == 0)
    bag.Empty:SetText(searching and L.EMPTY_SEARCH or L.EMPTY_MINE)
    for _, tab in ipairs(bag.tabs) do tab:SetChecked(not searching and tab.category == category) end
end

function ns.ShowCategory(name)
    category, top = name, 0
    if bag.SearchBox:GetText() ~= "" then bag.SearchBox:SetText("") end
    ns.RefreshBag()
end

------------------------------------------------------------------------
-- Building the window
------------------------------------------------------------------------
local function CreateTab(parent, index, name, icon)
    local tab = CreateFrame("CheckButton", nil, parent)
    tab:SetSize(32, 32)
    tab:SetPoint("TOPLEFT", parent, "TOPRIGHT", -1, -64 - (index - 1) * 48)
    tab.category = name
    local back = tab:CreateTexture(nil, "BACKGROUND")   -- the side tab of the old spellbook
    back:SetTexture("Interface\\SpellBook\\SpellBook-SkillLineTab")
    back:SetSize(64, 64)
    back:SetPoint("TOPLEFT", -3, 11)
    tab:SetNormalTexture(ICONS .. icon)
    tab:SetHighlightTexture("Interface\\Buttons\\ButtonHilight-Square", "ADD")
    tab:SetCheckedTexture("Interface\\Buttons\\CheckButtonHilight")
    tab:GetCheckedTexture():SetBlendMode("ADD")   -- its black background would hide the icon
    tab:SetScript("OnClick", function()
        ns.PlayKit("IG_CHARACTER_INFO_TAB")
        ns.ShowCategory(name)
    end)
    tab:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(L["CAT_" .. name])
        GameTooltip:Show()
    end)
    tab:SetScript("OnLeave", function() GameTooltip:Hide() end)
    return tab
end

function ns.CreateDivider(parent, y)
    local line = parent:CreateTexture(nil, "ARTWORK")
    line:SetColorTexture(1, .82, 0, .25)
    line:SetSize(INNER_WIDTH, 1)
    line:SetPoint("TOPLEFT", LEFT, y)
end

local function SavePosition(self)
    self:StopMovingOrSizing()
    local point, _, relativePoint, x, y = self:GetPoint(1)
    ns.db.position = { point, relativePoint, x, y }
end

local function CreateBag()
    local f = CreateFrame("Frame", "EmobagFrame", UIParent, "PortraitFrameTemplate")
    f:Hide()
    f:SetSize(WIDTH, HEIGHT)
    f:SetTitle(L.ADDON_NAME)
    f:SetPortraitToAsset("Interface\\AddOns\\Emobag\\Media\\icon")
    f:SetFrameStrata("MEDIUM")
    f:SetToplevel(true)
    f:SetClampedToScreen(true)
    f:EnableMouse(true)
    f:SetMovable(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", SavePosition)
    f:EnableMouseWheel(true)
    f:SetScript("OnMouseWheel", function(_, delta) f.ScrollBar:OnMouseWheel(delta) end)
    f:SetScript("OnReceiveDrag", OnDrop)
    f:SetScript("OnShow", function()
        ns.PlayKit("IG_BACKPACK_OPEN")
        ns.RefreshBag()
    end)
    f:SetScript("OnHide", function() ns.PlayKit("IG_BACKPACK_CLOSE") end)
    local at = ns.db.position
    if type(at) == "table" and at[1] then
        f:SetPoint(at[1], UIParent, at[2], at[3], at[4])
    else
        f:SetPoint("CENTER", UIParent, "CENTER", 240, 0)
    end
    table.insert(UISpecialFrames, "EmobagFrame")   -- closes with Escape

    f.SearchBox = CreateFrame("EditBox", nil, f, "SearchBoxTemplate")
    f.SearchBox:SetSize(WIDTH - LEFT - 74, 20)
    f.SearchBox:SetPoint("TOPLEFT", 74, -31)
    f.SearchBox:HookScript("OnTextChanged", function()
        top = 0
        ns.RefreshBag()
    end)

    local label = f:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
    label:SetPoint("TOPLEFT", LEFT, -60)
    label:SetText(L.FAVORITES)
    f.favorites, f.slots, f.tabs = {}, {}, {}
    for i = 1, COLUMNS do
        local slot = CreateSlot(f, i)
        slot:SetPoint("TOPLEFT", LEFT + (i - 1) * (SLOT + GAP), FAVORITES_Y)
        f.favorites[i] = slot
    end
    ns.CreateDivider(f, -118)

    f.Title = f:CreateFontString(nil, "ARTWORK", "GameFontNormalSmall")
    f.Title:SetPoint("TOPLEFT", LEFT, -124)
    for i = 1, COLUMNS * ROWS do
        local slot = CreateSlot(f)
        local column, row = (i - 1) % COLUMNS, math.floor((i - 1) / COLUMNS)
        slot:SetPoint("TOPLEFT", LEFT + column * (SLOT + GAP), GRID_Y - row * (SLOT + GAP))
        f.slots[i] = slot
    end
    f.ScrollBar = CreateFrame("EventFrame", nil, f, "MinimalScrollBar")
    f.ScrollBar:SetHeight(GRID_HEIGHT)
    f.ScrollBar:SetPoint("TOPLEFT", LEFT + GRID_WIDTH + 10, GRID_Y)
    f.ScrollBar:RegisterCallback("OnScroll", OnScroll, f)
    local over = CreateFrame("Frame", nil, f)   -- above the slots
    over:SetFrameLevel(f:GetFrameLevel() + 20)
    over:SetSize(GRID_WIDTH - 40, 60)
    over:SetPoint("TOP", f, "TOPLEFT", LEFT + GRID_WIDTH / 2, GRID_Y - 70)
    f.Empty = over:CreateFontString(nil, "ARTWORK", "GameFontHighlight")
    f.Empty:SetAllPoints()
    ns.CreateDivider(f, -350)

    for i, tab in ipairs(TABS) do f.tabs[i] = CreateTab(f, i, tab[1], tab[2]) end
    return f
end

function ns.ToggleBag()
    if not bag then
        bag = CreateBag()
        ns.CreateWorkshop(bag)
    end
    bag:SetShown(not bag:IsShown())
end

function ns.OpenBag()
    if not (bag and bag:IsShown()) then ns.ToggleBag() end
end
