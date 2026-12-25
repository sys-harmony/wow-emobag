-- Emobag tests - first login: saved data, the starter lines, the list of emotes.
local T = ...
local S, seen, ns, fire, check = T.S, T.seen, T.ns, T.fire, T.check

T.section("login")
fire("ADDON_LOADED", "SomethingElse")
check(EmobagDB == nil, "waits for its own data")
fire("ADDON_LOADED", "Emobag")
fire("PLAYER_LOGIN")
check(EmobagDB.schema == 1 and EmobagDB.sound == true and EmobagDB.closeOnUse == false, "default settings")
check(#EmobagDB.lines == 2 and EmobagDB.nextLine == 3, "two starter lines")
check(EmobagDB.lines[1].text:find("{target}", 1, true) and EmobagDB.lines[1].text:find("{place}", 1, true)
    and EmobagDB.lines[2].text:find("{weapon}", 1, true), "starter lines are saved with English words")

T.section("the emotes of the client")
check(#ns.emotes > 240, #ns.emotes .. " emotes")
check(ns.byToken.TWIDDLE == nil, "an emote the client lacks is left out")
check(ns.byToken.NEWDANCE and ns.byToken.NEWDANCE.name == "Newdance", "an emote newer than the addon is there")
check(ns.byToken.UNUSED == nil, "the unused slot is left out")
check(ns.byToken.FORTHEALLIANCE and not ns.byToken.FORTHEHORDE, "only the battle cry of the player's faction")
local texts = 0
for token, own in pairs(ns.E) do
    if ns.byToken[token] and ns.byToken[token].name == own[1] and #own[2] > 10 then texts = texts + 1 end
end
check(texts == 45, "45 emotes with their own text, " .. texts .. " found")
check(#seen.chat == 0, "nothing printed at login")

T.section("the next logins")
-- LoadData on what an earlier session saved, before the real data goes back in place.
local mine = EmobagDB
EmobagDB = { schema = 1, sound = "yes", uses = { WAVE = 3 }, favorites = { [2] = "WAVE" }, nextLine = 5, lines = {} }
ns.LoadData()
check(#EmobagDB.lines == 0 and EmobagDB.uses.WAVE == 3 and EmobagDB.favorites[2] == "WAVE", "a player who threw the starter lines away does not get them back")
check(EmobagDB.sound == true and EmobagDB.announce == true, "a broken or missing setting gets its default")
EmobagDB = mine
ns.LoadData()
check(ns.db == mine and #mine.lines == 2, "nothing is added twice")
S.now = S.now + 10
