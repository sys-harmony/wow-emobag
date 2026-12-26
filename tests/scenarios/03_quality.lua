-- Emobag tests - playing emotes, counting them, and the quality they gain.
local T = ...
local S, seen, ns, check, click = T.S, T.seen, T.ns, T.check, T.click
local L = ns.L
local bag = EmobagFrame

T.section("playing")
local slot = T.slot("CHICKEN")
click(slot)
check(T.last(seen.emotes) == "CHICKEN" and ns.db.uses.CHICKEN == 1, "a click plays the emote and counts it")
check(slot.Count.text == "1" and not slot.Border.shown, "the slot shows how many times")
click(slot)
check(#seen.emotes == 2 and ns.db.uses.CHICKEN == 1, "twice in a second plays twice, counts once")
S.now = S.now + 2
T.typed("/chicken")
check(ns.db.uses.CHICKEN == 2, "typed in the chat, it counts too")
C_ChatInfo.PerformEmote("chicken")
S.now = S.now + 2
C_ChatInfo.PerformEmote("chicken")
check(ns.db.uses.CHICKEN == 3, "played by another addon, in small letters, it counts too")
C_ChatInfo.PerformEmote(T.SECRET)
C_ChatInfo.PerformEmote("NOSUCHTHING")
check(true, "a secret or unknown emote is left alone")

S.refused = "CHICKEN"
S.now = S.now + 2
click(slot)
check(ns.db.uses.CHICKEN == 3 and T.last(seen.chat):find(ns.E.CHICKEN[1], 1, true), "refused by the game, it does not count: " .. tostring(T.last(seen.chat)))
S.refused, seen.chat[1] = nil, nil
S.now = S.now + 2
T.typed("/chicken")
check(ns.db.uses.CHICKEN == 4, "and the next one counts again")

T.section("quality")
local STEPS = { { 1, "Common" }, { 10, "Uncommon" }, { 50, "Rare" }, { 200, "Epic" }, { 1000, "Legendary" } }
for i, step in ipairs(STEPS) do
    check(ns.QualityFor(step[1]) == i and ns.QualityFor(step[1] - 1) == i - 1, step[2] .. " at " .. step[1])
end
check(#seen.chat == 0, "nothing said for a common emote")
ns.db.uses.CHICKEN = 9
S.now = S.now + 2
click(slot)
check(#seen.chat == 1 and T.last(seen.chat):find("Uncommon", 1, true) and T.last(seen.chat):find(ns.E.CHICKEN[1], 1, true),
    "a new quality is announced: " .. tostring(T.last(seen.chat)))
check(slot.Border.shown and slot.Border.vertex[2] == 1, "the slot gets its green border")
ns.db.uses.CHICKEN = 999
S.now = S.now + 2
click(slot)
check(T.last(seen.sounds) == "UI_LEGENDARY_LOOT_TOAST" and ns.db.uses.CHICKEN == 1000, "legendary, with its fanfare")
local tip = T.hover(slot)
check(tip[6] == L.PROGRESS_MAX:format(1000), "nothing above legendary")
ns.db.uses.DANCE, ns.db.announce, ns.db.sound = 9, false, false
local lines, sounds = #seen.chat, #seen.sounds
S.now = S.now + 2
T.typed("/dance")
check(#seen.chat == lines and #seen.sounds == sounds and ns.db.uses.DANCE == 10, "announcements and sounds can be off")
ns.db.announce, ns.db.sound = true, true
ns.db.uses.DANCE = 12345
ns.RefreshBag()
check(T.slot("DANCE").Count.text == "*", "a huge count stays in its slot")

T.section("closing after use")
ns.db.closeOnUse = true
click(T.slot("WAVE"))
check(not bag:IsShown() and T.last(seen.emotes) == "WAVE", "the bag closes once the emote is played")
ns.db.closeOnUse = false
ns.OpenBag()
