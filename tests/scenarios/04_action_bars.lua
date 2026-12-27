-- Emobag tests - dragging to action bars: the macros it takes.
local T = ...
local S, seen, ns, bars, check, drag = T.S, T.seen, T.ns, T.bars, T.check, T.drag
local L = ns.L

T.section("dragging an emote")
local before = #seen.emotes
drag(T.slot("CHICKEN"))
local macro = T.last(bars)
check(macro and macro.body == ns.byToken.CHICKEN.command and macro.icon == "Spell_Magic_PolymorphChicken", "on a bar: " .. macro.name .. " runs " .. macro.body)
check(#seen.emotes == before, "dragging does not play it")
S.now = S.now + 2
T.typed(macro.body)
check(T.last(seen.emotes) == "CHICKEN" and ns.db.uses.CHICKEN == 1001, "the button plays the emote, and counts")
drag(T.slot("CHICKEN"))
check(#S.macros.account == 1 and T.last(bars) == macro, "a second button uses the same macro")
drag(T.slot("me:1"))
check(T.last(bars).body == "/emobag 1", "a line goes through the addon")
S.target = "Bob"
T.typed(T.last(bars).body)
check(T.last(seen.said):find("Bob", 1, true) and T.last(seen.said):find("^EMOTE: ") and ns.db.uses["me:1"] == 1, "its button says it: " .. T.last(seen.said))

T.section("the player's own macros")
table.insert(S.macros.account, 1, { name = "AAA", icon = "x", body = ns.byToken.BOW.command .. "\n" })
drag(T.slot("BOW"))
check(T.last(bars).name == "AAA", "one that does the same is used as it is")
table.insert(S.macros.account, 1, { name = "AAB", icon = "x", body = "/burp" })
drag(T.slot("BURP"))
check(T.last(bars).name == "AAB", "even with another command of the emote")
drag(T.slot("STINK"))
T.typed(T.last(bars).body)
check(T.last(bars).body == ns.byToken.STINK.command and T.last(seen.emotes) == "STINK", "a hidden emote goes to the bars like the others")

T.section("every item can be dragged")
local held = S.macros
S.macros = { account = {}, character = {} }
for _, item in ipairs(ns.emotes) do
    ns.PickupItem(item)
    assert(S.cursor and #S.cursor.body > 1, item.key)
    ns.DropMacro(select(2, GetCursorInfo()))
end
check(#S.macros.account == 0, "with a name the game accepts, and no macro left behind")

T.section("when it cannot be done")
for i = 1, 120 do S.macros.account[i] = { name = ("M%03d"):format(i), icon = "x", body = "/say " .. i } end
drag(T.slot("HUG"))
check(#S.macros.character == 1, "account macros full: a character one")
for i = 2, 30 do S.macros.character[i] = { name = ("N%03d"):format(i), icon = "x", body = "/say " .. i } end
local count = #bars
drag(T.slot("KISS"))
check(#bars == count and T.last(seen.chat):find(L.MACROS_FULL, 1, true), "all full: says so")
S.macros = held
S.combat = true
drag(T.slot("KISS"))
check(#bars == count and T.last(seen.errors) == ERR_NOT_IN_COMBAT, "in combat: the game's own error")
S.combat = false
