-- Emobag - Core: saved data, small helpers, commands, startup
local ADDON, ns = ...
local L = ns.L

------------------------------------------------------------------------
-- Saved data (EmobagDB, for the whole account)
------------------------------------------------------------------------
-- An item of the bag has a key: an emote's token ("CHICKEN") or "me:<id>" for a /me line.
-- Line ids are never reused: a button left on a bar can never play another line.
local SCHEMA = 2
local DEFAULTS = {
    showMinimap = true, minimapAngle = 180,
    sound = true, announce = true, closeOnUse = false,
    names = false,    -- the bag shows the emotes by name, not as icons
    uses = {},        -- [key] = times played
    favorites = {},   -- [slot 1-8] = key
    lines = {},       -- { id =, text =, icon =, by = }, oldest first; words as {target}, {zone}...
    nextLine = 1,
}
-- [n] upgrades data from schema n to n + 1. Never edit a published one: add the next.
local MIGRATIONS = {
    function(db)   -- 1: /rude and /rasp become one item
        local uses, favorites = db.uses or {}, db.favorites or {}
        if uses.RUDE then uses.RASP, uses.RUDE = (uses.RASP or 0) + uses.RUDE, nil end
        local taken
        for _, key in pairs(favorites) do taken = taken or key == "RASP" end
        for slot, key in pairs(favorites) do
            if key == "RUDE" then favorites[slot] = not taken and "RASP" or nil end
        end
    end,
}

local function copyDefaults(src, dst)
    for k, v in pairs(src) do
        if type(v) == "table" then
            if type(dst[k]) ~= "table" then dst[k] = {} end
            copyDefaults(v, dst[k])
        elseif type(dst[k]) ~= type(v) then
            dst[k] = v
        end
    end
end

function ns.LoadData()
    local fresh = type(EmobagDB) ~= "table"
    if fresh then EmobagDB = { schema = SCHEMA } end
    local db = EmobagDB
    if type(db.schema) ~= "number" then db.schema = SCHEMA end
    while db.schema < SCHEMA and MIGRATIONS[db.schema] do
        MIGRATIONS[db.schema](db)
        db.schema = db.schema + 1
    end
    copyDefaults(DEFAULTS, db)
    ns.db = db
    if fresh then ns.AddStarterLines() end
end

------------------------------------------------------------------------
-- Helpers
------------------------------------------------------------------------
function ns.IsSecret(v)
    return issecretvalue and issecretvalue(v) or false
end

function ns.Print(msg)
    DEFAULT_CHAT_FRAME:AddMessage("|cffffd100" .. L.ADDON_NAME .. "|r " .. msg)
end

function ns.PlayKit(name)
    if ns.db.sound and SOUNDKIT and SOUNDKIT[name] then PlaySound(SOUNDKIT[name]) end
end

-- At most this many bytes, without cutting a character in two.
function ns.Cut(text, bytes)
    if #text <= bytes then return text end
    while bytes > 0 and text:byte(bytes + 1) >= 128 and text:byte(bytes + 1) < 192 do bytes = bytes - 1 end
    return text:sub(1, bytes)
end

-- The same, without cutting a word in two either, where the language has spaces.
function ns.CutWords(text, bytes)
    if #text <= bytes then return text end
    local cut = ns.Cut(text, bytes)
    if text:sub(#cut + 1, #cut + 1) ~= " " then cut = cut:match("^(.+)%s%S*$") or cut end
    local clean = cut:gsub("[%s%.,:;(]+$", "")
    return clean ~= "" and clean or cut
end

-- Text to compare with: small letters, no accents. Lua's lower() only knows plain letters.
local FOLD = {}
for plain, letters in pairs({
    a = "àáâãäåÀÁÂÃÄÅ", c = "çÇ", e = "èéêëÈÉÊË", i = "ìíîïÌÍÎÏ", n = "ñÑ", o = "òóôõöÒÓÔÕÖ",
    u = "ùúûüÙÚÛÜ", y = "ýÿÝ", ss = "ß", oe = "œŒ", ae = "æÆ",
}) do
    for letter in letters:gmatch("[\194-\244][\128-\191]*") do FOLD[letter] = plain end
end
for i = 0, 31 do   -- Cyrillic А-Я to а-я
    local small = i < 16 and "\208" .. string.char(176 + i) or "\209" .. string.char(112 + i)
    FOLD["\208" .. string.char(144 + i)] = small
end
FOLD["Ё"], FOLD["ё"] = "е", "е"

function ns.Fold(text)
    return (text:lower():gsub("[\194-\244][\128-\191]*", FOLD))
end

------------------------------------------------------------------------
-- Commands
------------------------------------------------------------------------
-- /emobag <id> is what the macros of /me lines run.
local function OnCommand(input)
    input = strtrim(input or "")
    local word, rest = input:match("^(%S*)%s*(.-)$")
    word = word:lower()
    if word == "" then
        ns.ToggleBag()
    elseif tonumber(word) then
        ns.PlayLine(tonumber(word))
    elseif word == "me" and rest ~= "" then
        ns.Say(ns.ToCanonical(rest))
    elseif word == "options" or word == "config" then
        ns.OpenOptions()
    elseif word == "minimap" then
        ns.SetOption("showMinimap", not ns.db.showMinimap)
    else
        ns.Print(L.HELP_OPEN)
        ns.Print(L.HELP_ME)
        ns.Print(L.HELP_OPTIONS)
        ns.Print(L.HELP_MINIMAP)
    end
end

SLASH_EMOBAG1, SLASH_EMOBAG2 = "/emobag", "/ebag"
SlashCmdList.EMOBAG = OnCommand

------------------------------------------------------------------------
-- Startup
------------------------------------------------------------------------
local frame = CreateFrame("Frame")
frame:RegisterEvent("ADDON_LOADED")
frame:RegisterEvent("PLAYER_LOGIN")
frame:SetScript("OnEvent", function(self, event, name)
    if event == "ADDON_LOADED" then
        if name ~= ADDON then return end
        self:UnregisterEvent("ADDON_LOADED")
        ns.LoadData()
    elseif event == "PLAYER_LOGIN" then
        ns.BuildEmotes()   -- the player's faction is known from here
        ns.WatchEmotes()
        ns.InitOptions()
        ns.UpdateMinimapButton()
    end
end)
