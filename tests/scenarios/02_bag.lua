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
for i, s in ipairs(bag.favorites) do part("favorite " .. i, s) end
for i, s in ipairs(bag.slots) do part("slot " .. i, s) end
part("title", bag.Title); part("icon", shop.Icon); part("input", shop.Input); part("preview", shop.Preview)
part("words", shop.Words); part("say", shop.Say); part("craft", shop.Make)
local function checkLayout(what)
    local bad
    for i, a in ipairs(parts) do
        local r = { Rect(a.w) }
        a.rect = r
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
check(seen.tooltip[1] == bag.slots[1].item.name, "the tooltip follows what comes under the mouse")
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
check(bag.slots[1].item.key == "CHICKEN" and bag.slots[2].item == nil, "finds an emote by its English command")
check(bag.Title.text == L.SEARCH_RESULTS and not bag.tabs[6].checked, "a search looks in the whole bag")
bag.SearchBox:SetText(ns.E.HUG[1]:upper())
local first = bag.slots[1].item
check(first and first.key == "HUG", "finds an emote by its name, capitals or not")
if T.LOCALE == "frFR" then
    bag.SearchBox:SetText("calin")
    check(bag.slots[1].item and bag.slots[1].item.key == "HUG", "accents do not matter")
elseif T.LOCALE == "ruRU" then
    bag.SearchBox:SetText("ОБЪЯТИЕ")
    check(bag.slots[1].item and bag.slots[1].item.key == "HUG", "Cyrillic capitals do not matter")
end
bag.SearchBox:SetText("xyzzy")
check(bag.Empty.shown and bag.Empty.text == L.EMPTY_SEARCH, "says when nothing matches")
click(bag.tabs[1])
check(bag.SearchBox.text == "" and not bag.Empty.shown, "a tab ends the search")

T.section("tooltips")
local tip = T.hover(T.slot("CHICKEN"))
check(tip[1] == ns.E.CHICKEN[1] and tip[2] == L.BIND_SHAME and tip[4] == "Use: " .. ns.E.CHICKEN[2], "the chicken reads like an item")
check(tip[5] == L.PROGRESS:format(0, 1, "|cffffffffCommon|r"), "what the next quality takes: " .. tip[5])
if T.LOCALE == "frFR" then
    check(tip[3] == L.TYPE_EMOTE .. "\t/poulet  |cff999999/flap|r", "the English command stands beside the French one: " .. tip[3])
end
tip = T.hover(T.slot("AGREE"))
check(tip[1] == "Agree" and tip[3] == "Use: " .. L.USE_DEFAULT, "an emote without its own text shows its command")
tip = T.hover(T.slot("me:1"))
check(tip[2] == L.TYPE_LINE and tip[3]:find("{" .. L.WORD_TARGET .. "}", 1, true) and tip[4]:find("Emobag", 1, true),
    "a line shows its words in the client's language, and who made it")
check(T.hover(bag.favorites[1])[1] == L.FAVORITE_EMPTY, "an empty favorite slot says what it is for")
seen.tooltip = {}
T.run(bag.slots[1], "OnLeave")
bag:Hide()
check(T.last(seen.sounds) == "IG_BACKPACK_CLOSE", "closes with the sound of a bag")
ns.OpenBag()
