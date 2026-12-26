-- Emobag - Bars: a macro for each item dragged out of the bag, so it fits on an action bar
local ADDON, ns = ...
local L = ns.L

local NAME_BYTES = 16
local MACROS = Constants and Constants.MacroConsts or {}
local MAX_ACCOUNT, MAX_CHARACTER = MACROS.MAX_ACCOUNT_MACROS or 120, MACROS.MAX_CHARACTER_MACROS or 30

-- An emote runs its own command, and works without the addon. A line goes through the
-- addon: its words fill themselves in, and editing it changes every button at once.
local function BodyOf(item)
    return item.line and "/emobag " .. item.line.id or item.command
end

local function EachMacro(visit)
    local account, character = GetNumMacros()
    for index = 1, account do
        if visit(index) then return index end
    end
    for index = MAX_ACCOUNT + 1, MAX_ACCOUNT + character do
        if visit(index) then return index end
    end
end

-- A macro of the player's own that does the same is used as it is.
local function FindMacro(item)
    local body = BodyOf(item)
    return EachMacro(function(index)
        local _, _, text = GetMacroInfo(index)
        return type(text) == "string" and strtrim(text) == body
    end)
end

function ns.ItemFromMacro(index)
    local _, _, body = GetMacroInfo(index)
    if type(body) ~= "string" then return end
    body = strtrim(body)
    local id = body:match("^/emobag (%d+)$")
    if id then return ns.ItemByKey("me:" .. id) end
    return ns.ItemByCommand(body)
end

local fresh   -- index of the macro made for the drag under way, nil when it already existed

-- Puts the item on the cursor. The game forbids it in combat.
function ns.PickupItem(item)
    fresh = nil
    if InCombatLockdown() then
        UIErrorsFrame:AddMessage(ERR_NOT_IN_COMBAT, 1, .1, .1)
        return
    end
    local index = FindMacro(item)
    if not index then
        local account, character = GetNumMacros()
        local forCharacter = account >= MAX_ACCOUNT
        if forCharacter and character >= MAX_CHARACTER then
            ns.Print(L.MACROS_FULL)
            return
        end
        index = CreateMacro(ns.CutWords(item.name, NAME_BYTES), item.icon, BodyOf(item), forCharacter)
        fresh = index
    end
    if index then PickupMacro(index) end
end

-- The item was dropped back in the bag: the macro made for the drag has no use.
function ns.DropMacro(index)
    ClearCursor()
    if fresh and fresh == index and not InCombatLockdown() then DeleteMacro(index) end
    fresh = nil
end

-- The mouse button was released: the macro may now be on a bar, never delete it after that.
-- One frame later, because the frame under the cursor may be told after the dragged one.
function ns.EndDrag()
    C_Timer.After(0, function() fresh = nil end)
end

local late = {}   -- [key] = true: lines changed in combat, their macros are updated after it

-- After a line changed: same button, new name and icon.
function ns.UpdateMacro(item)
    if InCombatLockdown() then
        late[item.key] = true
        return
    end
    local index = FindMacro(item)
    if index then EditMacro(index, ns.CutWords(item.name, NAME_BYTES), item.icon) end
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_REGEN_ENABLED")
frame:SetScript("OnEvent", function()
    for key in pairs(late) do
        late[key] = nil
        local item = ns.ItemByKey(key)
        if item then ns.UpdateMacro(item) end
    end
end)
