-- Emobag - Quality: emotes gain quality as they are played, from grey to legendary
local ADDON, ns = ...
local L = ns.L

local STEPS = {   -- { quality, times played }, best first
    { 5, 1000 }, { 4, 200 }, { 3, 50 }, { 2, 10 }, { 1, 1 }, { 0, 0 },
}
local LEGENDARY = 5
local MIN_GAP = 1   -- seconds between two plays of an emote that count: no gain in hammering a key

-- The quality for this many plays, then the next quality and the plays it takes (nil at the top).
function ns.QualityFor(uses)
    for i, step in ipairs(STEPS) do
        if uses >= step[2] then
            local after = STEPS[i - 1]
            return step[1], after and after[1], after and after[2]
        end
    end
    return 0, 1, 1
end

local FALLBACK_COLORS = {
    [0] = { .62, .62, .62 }, { 1, 1, 1 }, { .12, 1, 0 }, { 0, .44, .87 }, { .64, .21, .93 }, { 1, .5, 0 },
}

function ns.QualityColor(quality)
    local c = ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality]
    if c and c.r then return c.r, c.g, c.b end
    return unpack(FALLBACK_COLORS[quality])
end

-- The game's own word, in its language: "Rare", "Épique"...
function ns.QualityName(quality)
    return _G["ITEM_QUALITY" .. quality .. "_DESC"] or tostring(quality)
end

function ns.Colored(text, quality)
    local r, g, b = ns.QualityColor(quality)
    return ("|cff%02x%02x%02x%s|r"):format(math.floor(r * 255 + .5), math.floor(g * 255 + .5), math.floor(b * 255 + .5), text)
end

function ns.Uses(key)
    return ns.db.uses[key] or 0
end

------------------------------------------------------------------------
-- Counting
------------------------------------------------------------------------
local lastPlay = {}   -- [key] = GetTime() of the last play that counted

function ns.CountPlay(item)
    local now = GetTime()
    if lastPlay[item.key] and now - lastPlay[item.key] < MIN_GAP then return end
    lastPlay[item.key] = now

    local before = ns.QualityFor(ns.Uses(item.key))
    ns.db.uses[item.key] = ns.Uses(item.key) + 1
    local after = ns.QualityFor(ns.Uses(item.key))
    if after > before and after >= 2 then
        if ns.db.announce then
            ns.Print(L.QUALITY_UP:format(ns.Colored("[" .. item.name .. "]", after), ns.Colored(ns.QualityName(after), after)))
        end
        ns.PlayKit(after == LEGENDARY and "UI_LEGENDARY_LOOT_TOAST" or "UI_EPICLOOT_TOAST")
    end
    ns.RefreshBag()
end

-- Every emote goes through this function: played from a macro, the chat, another addon, or the
-- bag, which counts by itself (ns.Play).
function ns.WatchEmotes()
    local function onEmote(token)
        if ns.playing or ns.IsSecret(token) or type(token) ~= "string" then return end
        local item = ns.byToken[token:upper()]
        if item then ns.CountPlay(item) end
    end
    if C_ChatInfo and C_ChatInfo.PerformEmote then
        hooksecurefunc(C_ChatInfo, "PerformEmote", onEmote)
    elseif DoEmote then
        hooksecurefunc("DoEmote", onEmote)
    end
end
