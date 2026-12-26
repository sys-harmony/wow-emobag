-- Emobag tests - the emotes by name: order, colors, scrolling, and all that works on the icons.
local T = ...
local S, seen, ns, bars, check, click, drag = T.S, T.seen, T.ns, T.bars, T.check, T.click, T.drag
local L = ns.L
local bag = EmobagFrame
local names = bag.names

T.section("the names")
ns.AddLine("shares a beer with {target} in the middle of {place}, then asks who is paying")
ns.AddLine("waves")
click(bag.tabs[1])
click(bag.views[2])
check(ns.db.names == true and bag.views[2].Current.shown and not bag.views[1].Current.shown, "the choice is saved, its button lit")
check(T.hover(bag.views[2])[1] == L.VIEW_NAMES and T.hover(bag.views[1])[1] == L.VIEW_ICONS, "each button says what it does")
T.run(bag.views[1], "OnLeave")
local mine = #ns.db.lines
check(mine == 2 and names[1].Name.text == "/me " .. ns.ToLocal(ns.db.lines[1].text) and names[1].Name.oneLine, "the player's lines first, on one line: " .. names[1].Name.text)
local shown, last, sorted = 0, "", true
local seenKeys = {}
repeat
    for _, row in ipairs(names) do
        if row:IsShown() and not seenKeys[row.item.key] then
            seenKeys[row.item.key], shown = true, shown + 1
            if row.item.command then
                local command = ns.Fold(row.Name.text)
                if row.Name.text ~= row.item.command or command < last then sorted = false end
                last = command
            end
        end
    end
until not T.scrollDown()
check(shown == #ns.emotes + mine, "the wheel reaches all " .. shown .. " items")
check(sorted, "every emote by its command, in alphabetical order")
check(names[1].Name.text:sub(1, 1) == "/", "with its slash")
bag.ScrollBar:SetScrollPercentage(0)

T.section("the same items")
bag.SearchBox:SetText("chick")
local row = names[1]
check(row.item.key == "CHICKEN" and row.Name.color[1] == 1 and row.Name.color[2] == .5, "a legendary emote has its color")
local uses = ns.db.uses.CHICKEN
S.now = S.now + 2
click(row)
check(T.last(seen.emotes) == "CHICKEN" and ns.db.uses.CHICKEN == uses + 1 and row.Count.text == tostring(uses + 1), "a click plays it and counts it")
check(T.hover(row)[1] == ns.E.CHICKEN[1], "it has its tooltip")
T.run(row, "OnLeave")
drag(row)
check(T.last(bars).body == ns.byToken.CHICKEN.command, "it goes to an action bar")
drag(row, bag.favorites[6])
check(ns.db.favorites[6] == "CHICKEN" and bag.favorites[6].item.key == "CHICKEN", "or to a favorite slot")
click(row, "RightButton")
check(seen.menu.title == ns.E.CHICKEN[1], "it has its menu")
click(bag.views[2])
check(bag.SearchBox.text == "chick", "the names button leaves a search alone")
bag.SearchBox:SetText("")
check(names[2]:IsShown() and ns.db.names, "without the search, still the names")
bag.SearchBox:SetText("never used so far")
check(not names[1]:IsShown() and bag.Empty.shown, "nothing found, nothing shown")

T.section("tabs")
click(bag.tabs[2])
check(bag.names[mine]:IsShown() and not bag.names[mine + 1]:IsShown() and not bag.ScrollBar:HasScrollableExtent(), "a short tab leaves no empty row")
click(bag.tabs[6])
local silly = true
for _, r in ipairs(names) do silly = silly and r.item.category == "SILLY" end
check(silly and bag.Title.text == L.CAT_SILLY, "a pouch shows its own emotes")
local unused
for _, r in ipairs(names) do if ns.Uses(r.item.key) == 0 then unused = r end end
check(unused and unused.Name.color[1] == 1 and unused.Name.color[2] == 1 and unused.Count.text == "", "an emote never used is written in white")

T.section("the next opening")
bag:Hide()
ns.OpenBag()
check(names[1]:IsShown() and not bag.slots[1]:IsShown(), "opens on the names again")
click(bag.views[1])
check(ns.db.names == false and bag.slots[40].item and bag.slots[40]:IsShown() and not names[1]:IsShown(), "and goes back to the icons")
