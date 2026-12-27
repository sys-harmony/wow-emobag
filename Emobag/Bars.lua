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

local function NameOf(item) return ns.CutWords(item.name, NAME_BYTES) end

local function EachMacro(visit)
    local account, character = GetNumMacros()
    for index = 1, account do
        if visit(index) then return index end
    end
    for index = MAX_ACCOUNT + 1, MAX_ACCOUNT + character do
        if visit(index) then return index end
    end
end

function ns.ItemFromMacro(index)
    local _, _, body = GetMacroInfo(index)
    if type(body) ~= "string" then return end
    body = strtrim(body)
    local id = body:match("^/emobag (%d+)$")
    if id then return ns.ItemByKey("me:" .. id) end
    return ns.ItemByCommand(body)
end

-- A macro of the player's own that does the same, by any of its commands, is used as it is.
local function FindMacro(item)
    return EachMacro(function(index)
        local found = ns.ItemFromMacro(index)
        return found and found.key == item.key
    end)
end

-- To a client in another language, an emote's command means nothing, or another emote. So the
-- addon notes which emote is behind each command of a macro, and the language the macros of the
-- account and of each character are in. In another language, it rewrites them, once.
local busy, waiting   -- waiting: they are to be rewritten after the fight

function ns.TranslateMacros()
    if busy or not ns.emotes[1] then return end
    local here, commands, languages = GetLocale(), ns.db.commands, ns.db.macroLanguages
    commands[here] = commands[here] or {}
    local read, oldNames = {}, {}
    busy, waiting = true, false
    EachMacro(function(index)
        local owner = index > MAX_ACCOUNT and UnitGUID("player") or "account"
        local before = languages[owner] or here
        if before ~= here and InCombatLockdown() then
            waiting = true
            return true
        end
        local _, _, body = GetMacroInfo(index)
        local command = strtrim(body or "")
        if before ~= here then
            local known = commands[before] and commands[before][ns.Fold(command)]
            local meant = known and ns.byToken[known.token]
            if meant then
                oldNames[meant.command] = known.name
                if command ~= meant.command then EditMacro(index, nil, nil, meant.command) end
                command = meant.command
            end
        end
        local item = ns.ItemByCommand(command)
        if item then commands[here][ns.Fold(command)] = { token = item.token, name = NameOf(item) } end
        read[owner] = true
    end)
    if not waiting then
        for owner in pairs(read) do languages[owner] = here end
    end
    -- Names come last: a new one moves the macro in the list. One the player chose stays.
    for _ = 1, MAX_ACCOUNT + MAX_CHARACTER do
        local renamed = EachMacro(function(index)
            local name, _, body = GetMacroInfo(index)
            local command = strtrim(body or "")
            local item = oldNames[command] == name and ns.ItemByCommand(command)
            if item and name ~= NameOf(item) then
                EditMacro(index, NameOf(item))
                return true
            end
        end)
        if not renamed then break end
    end
    busy = false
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
        index = CreateMacro(NameOf(item), item.icon, BodyOf(item), forCharacter)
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
    if index then EditMacro(index, NameOf(item), item.icon) end
end

local frame = CreateFrame("Frame")
frame:RegisterEvent("PLAYER_REGEN_ENABLED")
frame:RegisterEvent("UPDATE_MACROS")
frame:SetScript("OnEvent", function(_, event)
    if event == "UPDATE_MACROS" then return ns.TranslateMacros() end
    if waiting then ns.TranslateMacros() end
    for key in pairs(late) do
        late[key] = nil
        local item = ns.ItemByKey(key)
        if item then ns.UpdateMacro(item) end
    end
end)
