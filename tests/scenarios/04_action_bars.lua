-- Emobag tests - dragging to action bars: the macros it takes.
local T = ...
local S, seen, ns, bars, check, drag, fire = T.S, T.seen, T.ns, T.bars, T.check, T.drag, T.fire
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

T.section("the client changes language")
-- What an earlier session noted in another language, where the words for BOW and HUG are swapped.
local dance, bow, hug = ns.byToken.DANCE, ns.byToken.BOW, ns.byToken.HUG
check(ns.db.macroLanguages.account == T.LOCALE and ns.db.commands[T.LOCALE][ns.Fold(bow.command)].token == "BOW", "the emotes on the bars are noted")
ns.db.commands.xxXX = {
    ["/fremd"] = { token = "DANCE", name = "Fremd" }, ["/gone"] = { token = "NOTHERE", name = "Gone" },
    [ns.Fold(bow.command)] = { token = "HUG", name = "Umarmen" }, [ns.Fold(hug.command)] = { token = "BOW", name = "Beugen" },
}
ns.db.macroLanguages = { account = "xxXX", [UnitGUID("player")] = "xxXX", other = "xxXX" }
local function macro(name, body) return { name = name, icon = "x", body = body } end
local foreign, wasHug, wasBow, renamed = macro("Fremd", "/fremd\n"), macro("Umarmen", bow.command), macro("Beugen", hug.command), macro("zz", "/Fremd")
local others = { macro("Gone", "/gone"), macro("Say", "/say hi"), macro("Two", "/fremd\n/say hi") }
S.macros = { account = { wasBow, foreign, others[1], others[2], others[3], wasHug }, character = { renamed } }
S.combat = true
fire("UPDATE_MACROS")
check(foreign.body == "/fremd\n" and ns.db.macroLanguages.account == "xxXX", "in combat, nothing moves")
S.combat = false
fire("PLAYER_REGEN_ENABLED")
check(foreign.body == dance.command and foreign.name == ns.CutWords(dance.name, 16) and foreign.icon == "x", "a button of another language gets this one's command: " .. foreign.body)
check(wasHug.body == hug.command and wasBow.body == bow.command and wasHug.name == ns.CutWords(hug.name, 16), "even when its word plays another emote here")
check(renamed.body == dance.command and renamed.name == "zz", "a name the player chose stays")
check(others[1].body == "/gone" and others[2].body == "/say hi" and others[3].body == "/fremd\n/say hi", "other macros are left alone")
fire("UPDATE_MACROS")
check(wasHug.body == hug.command and wasBow.body == bow.command, "it happens once")
check(ns.db.macroLanguages.account == T.LOCALE and ns.db.macroLanguages.other == "xxXX", "and another character's macros wait for their turn")
ns.db.macroLanguages, ns.db.commands.xxXX = { account = "xxXX" }, nil
S.macros = { account = {}, character = {} }
fire("UPDATE_MACROS")
check(ns.db.macroLanguages.account == "xxXX", "macros the game has not loaded yet are not taken for translated")
ns.db.macroLanguages = {}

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
