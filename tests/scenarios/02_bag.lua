-- Emobag tests - the window: layout in this language, tabs, scrolling, search, tooltips.
local T = ...
local S, seen, ns, check, click, Rect = T.S, T.seen, T.ns, T.check, T.click, T.Rect
local L = ns.L

T.section("opening")
T.typed("/emobag")
local bag = EmobagFrame
check(bag and bag:IsShown() and bag.title == "Emobag", "/emobag opens the bag")
check(T.last(seen.sounds) == "IG_BACKPACK_OPEN", "with the sound of a bag")
T.typed("/ebag")
check(not bag:IsShown(), "/ebag closes it")
ns.OpenBag()

T.section("layout")
local shop = bag.workshop
local parts = {}
local function part(name, w) parts[#parts + 1] = { name = name, rect = { Rect(w) }, w = w } end
part("search", bag.SearchBox); part("scroll bar", bag.ScrollBar)
part("icons button", bag.views[1]); part("names button", bag.views[2])
for i, s in ipairs(bag.favorites) do part("favorite " .. i, s) end
for i, s in ipairs(bag.slots) do part("slot " .. i, s) end
for i, s in ipairs(bag.names) do part("name " .. i, s) end
part("title", bag.Title); part("icon", shop.Icon); part("input", shop.Input); part("preview", shop.Preview)
part("words", shop.Words); part("say", shop.Say); part("craft", shop.Make)
local function checkLayout(what)
    local bad
    for i, a in ipairs(parts) do
        local r = { Rect(a.w) }
        a.rect = a.w:IsVisible() and r or { 0, 0, 0, 0 }
        if not a.w:IsVisible() then r = { 8, 22, 8, 22 } end   -- the view not in use
        if r[1] < 8 or r[2] < 22 or r[3] > bag.width - 8 or r[4] > bag.height - 6 then bad = a.name .. " sticks out" end
        for j = 1, i - 1 do
            local o = parts[j].rect
            if r[1] < o[3] and o[1] < r[3] and r[2] < o[4] and o[2] < r[4] then bad = a.name .. " covers " .. parts[j].name end
        end
    end
    check(not bad, what .. (bad and ": " .. bad or ""))
end
checkLayout("every part has its place")
for _, tab in ipairs(bag.tabs) do
    click(tab)
    checkLayout("tab " .. tab.category)
end
click(bag.tabs[1])
click(bag.views[2])
check(bag.names[1]:IsShown() and not bag.slots[1]:IsShown(), "a button shows the names")
checkLayout("the names have their place")
click(bag.views[1])
check(bag.slots[1]:IsShown() and not bag.names[1]:IsShown(), "the other one goes back to the icons")
local _, lastTabTop, _, lastTabBottom = Rect(bag.tabs[#bag.tabs])
check(lastTabTop > 0 and lastTabBottom < bag.height, "the tabs fit along the side")
check(T.TextWidth(L.CRAFT_HINT, 10) < shop.Input.width - 20, "the hint fits in the /me box")
for _, key in ipairs({ "EMPTY_MINE", "EMPTY_SEARCH" }) do
    check(T.TextWidth(L[key], 12) < (331 - 40) * 3, key .. " fits in three lines")
end

T.section("tabs and scrolling")
click(bag.tabs[1])
local bar = bag.ScrollBar
local count = #ns.emotes + #ns.db.lines
local lastTop = math.ceil(count / 8) - 5
local function topRow()   -- how many rows are above the first visible one
    for i, item in ipairs(ns.emotes) do if item == bag.slots[8].item then return (i + #ns.db.lines) / 8 - 1 end end
end
check(bag.slots[1].item.line and bag.slots[3].item.key == "WAVE", "the player's lines first, then the emotes")
check(bar:HasScrollableExtent() and bar:GetScrollPercentage() == 0, "opens at the top")
local shown, sounds = {}, #seen.sounds
repeat
    for _, slot in ipairs(bag.slots) do if slot.item then shown[slot.item.key] = true end end
until not T.scrollDown()
local n = 0
for _ in pairs(shown) do n = n + 1 end
check(n == count, "the wheel reaches all " .. count .. " items")
check(topRow() == lastTop and bar:GetScrollPercentage() == 1 and #seen.sounds == sounds, "and stops at the bottom, silently")
bar:SetScrollPercentage(.5)
check(topRow() == math.floor(lastTop / 2 + .5), "the bar goes straight to the middle, on a whole row")
bar:SetScrollPercentage(0)
bar:ScrollStepInDirection(1)
check(topRow() == 1, "its arrows move one row")
T.hover(bag.slots[1])
T.scrollDown()
check(seen.tooltip[1] == bag.slots[1].item.command, "the tooltip follows what comes under the mouse")
T.run(bag.slots[1], "OnLeave")
click(bag.tabs[2])
check(topRow() == nil and bag.slots[1].item.line and not bar:HasScrollableExtent(), "a short tab does not scroll")
click(bag.tabs[1])
T.scrollDown()
click(bag.tabs[6])
check(bag.slots[1].item.key == "CHICKEN" and bag.Title.text == L.CAT_SILLY and bag.tabs[6].checked and not bag.tabs[1].checked,
    "the Silly tab starts with the chicken")
T.scrollDown()
ns.RefreshBag()
check(bag.slots[1].item.key ~= "CHICKEN", "a refresh does not lose the place")

T.section("search")
bag.SearchBox:SetText("chick")
local found = bag.names
check(found[1].item.key == "CHICKEN" and not found[2]:IsShown() and not bag.slots[1]:IsShown(), "finds an emote by its English command, and shows its name")
check(found[1].Name.text == ns.byToken.CHICKEN.command and not ns.db.names, "without changing the player's view")
check(bag.Title.text == L.SEARCH_RESULTS and not bag.tabs[6].checked, "a search looks in the whole bag")
bag.SearchBox:SetText(ns.E.HUG[1]:upper())
local hug
for _, row in ipairs(found) do if row.item and row.item.key == "HUG" then hug = row end end
check(hug and #hug.Name.text > 1, "finds an emote by its name, capitals or not")   -- /chug comes first in English
if T.LOCALE == "frFR" then
    bag.SearchBox:SetText("calin")
    check(found[1].item and found[1].item.key == "HUG", "accents do not matter")
    bag.SearchBox:SetText("oom")
    check(found[1].item.key == "OOM" and found[1].Name.text == "/pdm" and not found[2]:IsShown(), "/pdm and /oom are one and the same")
elseif T.LOCALE == "ruRU" then
    bag.SearchBox:SetText("ОБЪЯТИЕ")
    check(found[1].item and found[1].item.key == "HUG", "Cyrillic capitals do not matter")
end
bag.SearchBox:SetText("xyzzy")
check(bag.Empty.shown and bag.Empty.text == L.EMPTY_SEARCH, "says when nothing matches")
click(bag.tabs[1])
check(bag.SearchBox.text == "" and not bag.Empty.shown and bag.slots[1]:IsShown(), "a tab ends the search, back to the icons")
bag.SearchBox:SetText("chick")
click(bag.views[1])
check(bag.SearchBox.text == "" and bag.slots[1]:IsShown(), "so does the icons button")

T.section("what the game will write")
local wave, target = ns.byToken.WAVE, S.target
S.target = nil
local alone = ns.SentenceOf(wave)
check(alone and #alone > 5 and T.hover(T.slot("WAVE"))[3] == alone, "without a target: " .. tostring(alone))
if T.LOCALE == "frFR" then check(alone == "Vous faites un signe de la main.", "in the client's language") end
check(ns.SentenceOf(ns.byToken.PROMISE):find("{" .. L.WORD_TARGET .. "}", 1, true), "an emote that needs a target says so")
S.target = "Bob%1"
local at = ns.SentenceOf(wave)
check(at ~= alone and at:find("Bob%1", 1, true) and T.hover(T.slot("WAVE"))[3] == at, "with a target: " .. at)
check(ns.SentenceOf(ns.byToken.OOM) == ns.sentences.OOM[1], "the same for an emote that takes none")
S.target = S.player
check(ns.SentenceOf(wave) == alone, "the player is not a target")
S.target = T.SECRET
check(ns.SentenceOf(wave):find("{" .. L.WORD_TARGET .. "}", 1, true), "a secret name is never read")
S.target = target
check(ns.SentenceOf(ns.byToken.SIT) == nil and ns.SentenceOf(ns.byToken.NEWDANCE) == nil, "nothing for an emote without words, or one newer than the addon")
local silent = 0
for _, item in ipairs(ns.emotes) do if not ns.SentenceOf(item) then silent = silent + 1 end end
check(silent < 15, silent .. " emotes without a sentence")

T.section("tooltips")
local tip = T.hover(T.slot("CHICKEN"))
check(tip[1] == ns.byToken.CHICKEN.command and tip[1]:sub(1, 1) == "/", "its title is what to type: " .. tip[1])
check(tip[3]:find(ns.E.CHICKEN[1], 1, true) == 1 and tip[2] == L.BIND_SHAME and tip[5] == "Use: " .. ns.E.CHICKEN[2], "the chicken reads like an item")
check(tip[6] == L.PROGRESS:format(0, 1, "|cffffffffCommon|r"), "what the next quality takes: " .. tip[6])
if T.LOCALE == "frFR" then
    check(tip[1] == "/poulet" and tip[3] == "Poulet\t/chicken", "with the English command, the best known one: " .. tip[3])
end
tip = T.hover(T.slot("AGREE"))
check(tip[1] == "/agree" and tip[2] == L.TYPE_EMOTE .. "\t" and tip[3] == ns.SentenceOf(ns.byToken.AGREE) and tip[4] == L.PROGRESS:format(0, 1, "|cffffffffCommon|r"),
    "an emote without its own text has no effect to show")
tip = T.hover(T.slot("me:1"))
check(tip[2] == L.TYPE_LINE and tip[3]:find("{" .. L.WORD_TARGET .. "}", 1, true) and tip[4]:find("Emobag", 1, true),
    "a line shows its words in the client's language, and who made it")
check(T.hover(bag.favorites[1])[1] == L.FAVORITE_EMPTY, "an empty favorite slot says what it is for")
seen.tooltip = {}
T.run(bag.slots[1], "OnLeave")
bag:Hide()
check(T.last(seen.sounds) == "IG_BACKPACK_CLOSE", "closes with the sound of a bag")
ns.OpenBag()
