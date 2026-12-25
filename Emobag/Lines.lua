-- Emobag - Lines: the player's own /me lines, and the words that fill themselves in
local ADDON, ns = ...
local L = ns.L

local MAX_BYTES = 255   -- the longest chat message the game sends
local DEFAULT_ICON = "INV_Misc_Note_01"
ns.DEFAULT_ICON = DEFAULT_ICON

------------------------------------------------------------------------
-- Words: {target}, {zone}, {place}, {weapon}. Saved in English, shown in the client's
-- language; both are understood when typed.
------------------------------------------------------------------------
local MAIN_HAND = 16

-- Plain text: no colors, icons or links, which could break a chat message.
local function Plain(text)
    text = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|cn[^:]*:", ""):gsub("|r", "")
    text = text:gsub("|H.-|h(.-)|h", "%1"):gsub("|A.-|a", ""):gsub("|T.-|t", "")
    return strtrim((text:gsub("|", ""):gsub("%s+", " ")))
end

local function TextOr(value, fallback)
    if ns.IsSecret(value) or type(value) ~= "string" or value == "" then return fallback end
    return value
end

local WORDS = { "target", "zone", "place", "weapon" }
local VALUES = {
    target = function() return TextOr((UnitName("target")), L.NOBODY) end,
    zone = function() return TextOr(GetRealZoneText(), L.SOMEWHERE) end,
    place = function() return TextOr(GetMinimapZoneText(), TextOr(GetRealZoneText(), L.SOMEWHERE)) end,
    weapon = function()
        local link = TextOr(GetInventoryItemLink("player", MAIN_HAND), nil)
        local name = link and Plain(link):match("%[(.-)%]")
        return TextOr(name and strtrim(name), L.BARE_HANDS)
    end,
}
ns.WORDS = WORDS

function ns.WordLabel(word) return "{" .. L["WORD_" .. word:upper()] .. "}" end

local function WordFrom(typed)
    typed = ns.Fold(strtrim(typed))
    for _, word in ipairs(WORDS) do
        if typed == word or typed == ns.Fold(L["WORD_" .. word:upper()]) then return word end
    end
end

function ns.ToCanonical(text)
    return (text:gsub("{([^{}]*)}", function(typed)
        local word = WordFrom(typed)
        return word and "{" .. word .. "}"
    end))
end

function ns.ToLocal(text)
    return (text:gsub("{(%l+)}", function(word) return VALUES[word] and ns.WordLabel(word) end))
end

-- What the others will read after the player's name.
function ns.Expand(text)
    text = text:gsub("{(%l+)}", function(word) return VALUES[word] and Plain(VALUES[word]()) end)
    return ns.Cut(Plain(text), MAX_BYTES)
end

-- Typed text, ready to be saved: a "/me " typed out of habit is dropped.
local ME = { me = true, e = true, em = true, emote = true }   -- the game's four names for it
function ns.CleanLine(text)
    text = Plain(text or "")
    local command, rest = text:match("^/(%S+)%s*(.*)$")
    if command and ME[command:lower()] then text = rest end
    return ns.Cut(ns.ToCanonical(text), MAX_BYTES)
end

------------------------------------------------------------------------
-- Playing a line. key: the item that counts it, nil for a line played once.
------------------------------------------------------------------------
function ns.Say(text, key)
    local msg = ns.Expand(text)
    if msg == "" then return false end
    if C_ChatInfo and C_ChatInfo.InChatMessagingLockdown and C_ChatInfo.InChatMessagingLockdown() then
        ns.Print(L.CHAT_LOCKED)
        return false
    end
    local send = C_ChatInfo and C_ChatInfo.SendChatMessage or SendChatMessage
    if not pcall(send, msg, "EMOTE") then
        ns.Print(L.CHAT_LOCKED)
        return false
    end
    local item = key and ns.ItemByKey(key)
    if item then ns.CountPlay(item) end
    return true
end

------------------------------------------------------------------------
-- Lines as items
------------------------------------------------------------------------
local NAME_BYTES = 48

-- A line is called by its first words; "..." stands for the ones that fill themselves in.
local function NameOf(text)
    text = text:gsub("{(%l+)}", function(word) return VALUES[word] and "..." end):gsub("%.%.%.%.", "...")
    local name = ns.CutWords(text, NAME_BYTES)
    return name == text and name or name .. "..."
end

local function ItemOf(line)
    return {
        key = "me:" .. line.id, line = line, category = "MINE", icon = line.icon,
        name = NameOf(line.text), search = ns.Fold(ns.ToLocal(line.text)),
    }
end

function ns.LineItems()
    local items = {}
    for _, line in ipairs(ns.db.lines) do items[#items + 1] = ItemOf(line) end
    return items
end

local function FindLine(id)
    for i, line in ipairs(ns.db.lines) do
        if line.id == id then return line, i end
    end
end

function ns.ItemByKey(key)
    local id = tonumber(tostring(key):match("^me:(%d+)$"))
    if id then
        local line = FindLine(id)
        return line and ItemOf(line)
    end
    return ns.byToken[key]
end

-- text: cleaned (see CleanLine).
function ns.AddLine(text, icon, by)
    local line = { id = ns.db.nextLine, text = text, icon = icon or DEFAULT_ICON, by = by }
    ns.db.nextLine = line.id + 1
    table.insert(ns.db.lines, line)
    return ItemOf(line)
end

function ns.EditLine(line, text, icon)
    line.text, line.icon = text, icon
    ns.UpdateMacro(ItemOf(line))
end

function ns.DeleteLine(line)
    local _, index = FindLine(line.id)
    if not index then return end
    local key = "me:" .. line.id
    table.remove(ns.db.lines, index)
    ns.db.uses[key] = nil
    for slot, favorite in pairs(ns.db.favorites) do
        if favorite == key then ns.db.favorites[slot] = nil end
    end
end

function ns.PlayLine(id)
    local line = FindLine(id)
    if line then ns.Say(line.text, "me:" .. id) else ns.Print(L.LINE_GONE) end
end

function ns.AddStarterLines()
    ns.AddLine(ns.ToCanonical(L.STARTER_BEER), "INV_Drink_08", L.ADDON_NAME)
    ns.AddLine(ns.ToCanonical(L.STARTER_WEAPON), "INV_Sword_04", L.ADDON_NAME)
end
