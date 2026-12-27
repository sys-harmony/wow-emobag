-- Emobag tests - the favorite slots: dropping, swapping, the menu, the key bindings.
local T = ...
local S, seen, ns, bars, check, click, drag = T.S, T.seen, T.ns, T.bars, T.check, T.click, T.drag
local L, favorites = ns.L, ns.db.favorites
local slots = EmobagFrame.favorites

T.section("dropping")
local macros = #S.macros.account
drag(T.slot("HUG"), slots[1])
check(favorites[1] == "HUG" and slots[1].item.key == "HUG" and not slots[1].Star.shown, "an emote dropped on a slot stays there")
check(#S.macros.account == macros and not S.cursor, "without leaving a macro behind")
drag(T.slot("CHICKEN"), slots[3])
check(favorites[3] == "CHICKEN" and #S.macros.account == macros, "a macro that was already on a bar is kept")
drag(slots[1], slots[3])
check(favorites[3] == "HUG" and favorites[1] == "CHICKEN", "two favorites trade places")
drag(T.slot("HUG"), slots[2])
check(favorites[2] == "HUG" and favorites[3] == nil, "an emote is only in one slot")
drag(T.slot("BOW"), slots[2])
check(favorites[2] == "BOW" and favorites[3] == nil, "dropping on a taken slot replaces it")
drag(T.slot("WAVE"), EmobagFrame.slots[5])
check(#S.macros.account == macros and not S.cursor, "dropped back in the bag, nothing changes")
drag(slots[1])
check(T.last(bars).body == ns.byToken.CHICKEN.command and favorites[1] == "CHICKEN", "a favorite can go to a bar and stay")
S.cursor = { name = "other", body = "/say hello" }
table.insert(S.macros.account, S.cursor)
T.run(slots[4], "OnReceiveDrag")
check(favorites[4] == nil and S.cursor, "someone else's macro is not swallowed")
table.remove(S.macros.account)
S.cursor = nil
drag(T.slot("me:2"), slots[4])
check(favorites[4] == "me:2", "a /me can be a favorite")
-- Macros dragged out of the macro window or off a bar.
S.cursor = bars[1]
T.run(slots[1], "OnReceiveDrag")
check(favorites[1] == "CHICKEN" and T.last(bars), "a macro from a bar is recognised")
-- Clicked rather than dropped
ns.PickupItem(ns.byToken.KISS)
click(slots[5])
check(favorites[5] == "KISS", "a click with an emote in hand drops it")

T.section("playing")
local n = #seen.emotes
click(slots[5])
check(T.last(seen.emotes) == "KISS" and #seen.emotes == n + 1, "a click plays the favorite")
Emobag_PlayFavorite(2)
check(T.last(seen.emotes) == "BOW", "so does its key binding")
Emobag_PlayFavorite(8)
check(#seen.emotes == n + 2, "the key of an empty slot does nothing")
click(slots[8])
check(#seen.emotes == n + 2, "neither does a click on it")

T.section("the right-click menu")
click(T.slot("ROAR"), "RightButton")
check(seen.menu.title == ns.byToken.ROAR.command and #seen.menu == 2, "play and favorite")
T.choose(L.MENU_FAVORITE)
check(favorites[3] == "ROAR", "goes to the first free slot")
click(slots[3], "RightButton")
T.choose(L.MENU_UNFAVORITE)
check(favorites[3] == nil and slots[3].item == nil and slots[3].Star.shown, "and out of it")
for i, token in ipairs({ "LICK", "MOO", "TRAIN", "MEOW" }) do
    click(T.slot(token), "RightButton")
    T.choose(L.MENU_FAVORITE)
end
check(favorites[3] == "LICK" and favorites[8] == "MEOW", "eight slots")
click(T.slot("ROAR"), "RightButton")
T.choose(L.MENU_FAVORITE)
check(T.last(seen.chat):find(L.FAVORITES_FULL, 1, true), "a ninth: says they are taken")
favorites[6] = "GONE_FROM_THE_GAME"
ns.RefreshBag()
check(slots[6].item == nil, "a favorite the game no longer knows leaves an empty slot")
click(T.slot("ROAR"), "RightButton")
T.choose(L.MENU_FAVORITE)
check(favorites[6] == "ROAR", "which can be used again")
favorites[6] = nil
ns.RefreshBag()
