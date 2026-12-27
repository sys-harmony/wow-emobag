-- Emobag tests - first login: saved data, the starter lines, the list of emotes.
local T = ...
local S, seen, ns, fire, check = T.S, T.seen, T.ns, T.fire, T.check
local L = ns.L

T.section("login")
fire("ADDON_LOADED", "SomethingElse")
check(EmobagDB == nil, "waits for its own data")
fire("ADDON_LOADED", "Emobag")
fire("PLAYER_LOGIN")
check(EmobagDB.schema == 2 and EmobagDB.sound == true and EmobagDB.closeOnUse == false, "default settings")
check(#EmobagDB.lines == 2 and EmobagDB.nextLine == 3, "two starter lines")
check(EmobagDB.lines[1].text:find("{target}", 1, true) and EmobagDB.lines[1].text:find("{place}", 1, true)
    and EmobagDB.lines[2].text:find("{weapon}", 1, true), "starter lines are saved with English words")

T.section("the emotes of the client")
check(#ns.emotes > 240, #ns.emotes .. " emotes")
check(ns.byToken.TWIDDLE == nil, "an emote the client lacks is left out")
check(ns.byToken.NEWDANCE and ns.byToken.NEWDANCE.name == "/newdance", "an emote newer than the addon is there")
check(ns.byToken.UNUSED == nil, "the unused slot is left out")
check(not ns.byToken.QUACK and not ns.byToken.FORTHEALLIANCE and not ns.ItemByCommand("/quack"), "the emotes Forever does not have are left out")
local texts = 0
for token, own in pairs(ns.E) do
    if ns.byToken[token] and ns.byToken[token].name == own[1] and #own[2] > 10 then texts = texts + 1 end
end
check(texts == 45, "45 emotes with their own text, " .. texts .. " found")
check(#seen.chat == 0, "nothing printed at login")

T.section("one command for each emote")
local taken, wrong = {}, nil
for _, item in ipairs(ns.emotes) do
    if T.plays(item.command) ~= item.token or taken[item.command:lower()] then wrong = item.command end
    taken[item.command:lower()] = true
end
check(not wrong, "it plays that emote and no other" .. (wrong and ": " .. wrong or ""))
local burp, oom = ns.byToken.BURP, ns.byToken.OOM
if T.LOCALE == "frFR" then
    check(burp.command == "/roter" and burp.english == "/burp" and burp.name == ns.E.BURP[1], "in the client's language, even listed after the English one")
    check(oom.command == "/pdm" and oom.english == "/oom", "with the English one beside it")
    check(ns.byToken.BONK.command == "/taptête" and ns.byToken.OOPS.command == "/oops", "a shared command goes to the emote it plays")
else
    check(burp.command == "/burp" and burp.english == nil, "nothing beside it when the client only has English")
end
if T.LOCALE == "deDE" then
    check(ns.byToken.CONFUSED.command == "/confused" and ns.byToken.PUZZLE.command == "/verwirrt" and ns.byToken.PAT.command == "/pat",
        "a shared command goes to the emote it plays, capitals or not")
end
local rasp = ns.byToken.RASP
check(rasp.command == "/rasp" and ns.byToken.RUDE == rasp and ns.ItemByCommand("/rude") == rasp and rasp.search:find("/rude", 1, true),
    "/rude and /rasp are one item, the one with a voice")
if T.LOCALE == "koKR" then
    check(ns.byToken.BOGGLE.command == "/boggle" and not ns.ItemByCommand("/움찔"), "a command that leads to a missing emote is not used")
end
check(ns.ItemByCommand("/burp") == burp and ns.ItemByCommand("/BURP") == burp, "every command still leads to its emote")

T.section("the emotes the game hides")
local hidden, odd = 0, nil
for token in ("MOAN SHAKE STINK TOAST GOODLUCK FAIL SERIOUS STOPATTACK"):gmatch("%u+") do
    local item = ns.byToken[token]
    hidden = hidden + (item and ns.SentenceOf(item) and 1 or 0)
    if not item or T.plays(item.command) ~= token or not item.command:find("^/%S+$") then odd = token end
end
check(hidden == 8 and not odd, "all eight, each with a command of its own" .. (odd and ": " .. odd or ""))
local toast = ns.byToken.TOAST
check(toast.command == L.CMD_TOAST and T.plays("/toast") == "TOAST" and toast.english == (T.LOCALE ~= "enUS" and "/toast" or nil),
    "in the client's language and in English: " .. toast.command)
check(not T.plays("/stopattack") and not SlashCmdList.EMOBAG_WAVE, "and never over a command of the game")
local played = #seen.emotes
T.typed(toast.command)
T.typed("/toast")
check(#seen.emotes == played + 2 and T.last(seen.emotes) == "TOAST" and ns.db.uses.TOAST == 1, "typed, it plays and counts")
ns.db.uses.TOAST = nil
while #seen.emotes > played do table.remove(seen.emotes) end

T.section("the next logins")
-- LoadData on what an earlier session saved, before the real data goes back in place.
local mine = EmobagDB
EmobagDB = { schema = 1, sound = "yes", uses = { WAVE = 3 }, favorites = { [2] = "WAVE" }, nextLine = 5, lines = {} }
ns.LoadData()
check(#EmobagDB.lines == 0 and EmobagDB.uses.WAVE == 3 and EmobagDB.favorites[2] == "WAVE", "a player who threw the starter lines away does not get them back")
check(EmobagDB.sound == true and EmobagDB.announce == true, "a broken or missing setting gets its default")
EmobagDB = { schema = 1, uses = { RUDE = 9, RASP = 2 }, favorites = { [3] = "RUDE" } }
ns.LoadData()
check(EmobagDB.schema == 2 and EmobagDB.uses.RASP == 11 and EmobagDB.uses.RUDE == nil and EmobagDB.favorites[3] == "RASP", "/rude hands its uses and its favorite slot to /rasp")
EmobagDB = { schema = 1, favorites = { "RASP", "WAVE", "RUDE" } }
ns.LoadData()
check(EmobagDB.favorites[1] == "RASP" and EmobagDB.favorites[2] == "WAVE" and EmobagDB.favorites[3] == nil, "which never takes two favorite slots")
EmobagDB = mine
ns.LoadData()
check(ns.db == mine and #mine.lines == 2, "nothing is added twice")
S.now = S.now + 10
