-- Emobag tests - /me lines: writing, the words that fill themselves in, crafting, editing, throwing away.
local T = ...
local S, seen, ns, bars, check, click, drag = T.S, T.seen, T.ns, T.bars, T.check, T.click, T.drag
local L = ns.L
local bag, shop = EmobagFrame, EmobagFrame.workshop
local function word(name) return "{" .. L["WORD_" .. name] .. "}" end

T.section("writing")
check(not shop.Say.enabled and not shop.Make.enabled and shop.Preview.text == "", "nothing to play yet")
S.target, S.zone, S.place = "Bob", "Elwynn", "Goldshire"
shop.Input:SetText("hugs " .. word("TARGET") .. " in " .. word("ZONE") .. ", " .. word("PLACE") .. " with " .. word("WEAPON"))
check(shop.Preview.text == "Zoé hugs Bob in Elwynn, Goldshire with Épée usée", "preview: " .. shop.Preview.text)
S.target = "Ana"
T.fire("PLAYER_TARGET_CHANGED")
check(shop.Preview.text:find("Ana", 1, true), "the preview follows the target")
T.run(shop.Input, "OnEnterPressed")
check(T.last(seen.said) == "EMOTE: hugs Ana in Elwynn, Goldshire with Épée usée" and #ns.db.lines == 2, "Enter plays it, without saving it")
S.target, S.zone, S.place, S.weapon = nil, "", nil, nil
check(ns.Expand("{target} {zone} {place} {weapon}") == table.concat({ L.NOBODY, L.SOMEWHERE, L.SOMEWHERE, L.BARE_HANDS }, " "), "without target, zone or weapon")
S.target, S.zone, S.place = T.SECRET, "Elwynn", "Goldshire"
check(ns.Expand("{target}") == L.NOBODY, "a name the game hides stays hidden")
S.target = "Bob"
check(ns.Expand("a {thing} {TARGET}") == "a {thing} {TARGET}", "other braces are left alone")
check(ns.CleanLine("/me  waves   at {" .. L.WORD_TARGET:upper() .. "} ") == "waves at {target}" or T.LOCALE == "ruRU"
    or T.LOCALE == "koKR", "a typed /me, spaces and capitals are cleaned: " .. ns.CleanLine("/me  waves   at {" .. L.WORD_TARGET:upper() .. "} "))
for _, command in ipairs({ "/me", "/e", "/em", "/emote", "/ME" }) do
    check(ns.CleanLine(command .. " waves") == "waves", command .. " is dropped")
end
check(ns.CleanLine("/dance waves") == "/dance waves", "another command is not")
check(ns.CleanLine("shows |cffa335ee|Hitem:1|h[Sword]|h|r off |TInterface\\x:0|t|") == "shows [Sword] off", "links and icons become plain text")
check(#ns.Expand(("é"):rep(300)) == 254, "cut to what the chat accepts, never inside a letter")
click(shop.Words)
T.choose(word("PLACE"))
check(shop.Input.text:sub(-#word("PLACE")) == word("PLACE"), "the words menu writes them")

T.section("crafting")
shop.Input:SetText("sings for " .. word("TARGET"))
click(shop.Icon)
check(shop.Palette.shown, "the icon opens the palette")
click(shop.Palette.buttons[3])
check(not shop.Palette.shown and shop.Icon.Texture.texture == "Interface\\Icons\\INV_Misc_Food_15", "and takes the one chosen")
click(shop.Make)
local line = T.last(ns.db.lines)
check(line.id == 3 and line.text == "sings for {target}" and line.icon == "INV_Misc_Food_15" and line.by == "Zoé", "crafted")
check(bag.Title.text == L.CAT_MINE and bag.slots[3].item.line == line and shop.Input.text == "", "the bag shows it")
check(T.last(seen.chat):find("sings for", 1, true), "and says so: " .. T.last(seen.chat))
local slot = T.slot("me:3")
click(slot)
check(T.last(seen.said) == "EMOTE: sings for Bob" and slot.Count.text == "1", "a click plays it")
drag(slot)
local macro = T.last(bars)

T.section("names")
local function name(text) local item = ns.AddLine(text); ns.DeleteLine(item.line); return item.name end
check(name("waves") == "waves" and name("waves at {target}.") == "waves at ...", "short: the whole line")
check(name("offers {target} a beer and stares at {place}, again.") == "offers ... a beer and stares at ..., again.", "words as dots")
check(name("tells everyone at the inn about the day they met Hogger") == "tells everyone at the inn about the day they met...", "cut after a word")
check(name(("啤"):rep(40)) == ("啤"):rep(16) .. "...", "without spaces, cut after a character")
check(ns.CutWords("..., and more", 4) ~= "", "never empty")

T.section("editing")
click(slot, "RightButton")
check(#seen.menu == 4, "a line can also be edited and thrown away")
T.choose(L.MENU_EDIT)
check(shop.Input.text == "sings for " .. word("TARGET") and shop.Make.text == L.CRAFT_SAVE, "its text is back in the box")
shop.Input:SetText("dances for " .. word("TARGET"))
click(shop.Make)
check(#ns.db.lines == 3 and line.text == "dances for {target}" and shop.Make.text == L.CRAFT_MAKE, "saved in place")
check(macro.name == "dances for ..." and macro.body == "/emobag 3", "its button is renamed: " .. macro.name)
S.now = S.now + 2
T.typed(macro.body)
check(T.last(seen.said) == "EMOTE: dances for Bob" and ns.db.uses["me:3"] == 2, "and says the new text")
S.combat = true
ns.StartEditing(line)
shop.Input:SetText("sleeps near " .. word("TARGET"))
click(shop.Make)
check(line.text == "sleeps near {target}" and macro.name == "dances for ...", "edited in combat, the button waits")
S.combat = false
T.fire("PLAYER_REGEN_ENABLED")
check(macro.name == "sleeps near ...", "and is renamed after it: " .. macro.name)
ns.EditLine(line, "dances for {target}", line.icon)
ns.StartEditing(line)
T.run(shop.Input, "OnEscapePressed")
check(shop.Input.text == "" and shop.Make.text == L.CRAFT_MAKE and line.text == "dances for {target}", "Escape gives up")

T.section("throwing away")
ns.db.favorites[6] = "me:3"
ns.StartEditing(line)
click(T.slot("me:3"), "RightButton")
T.choose(L.MENU_DELETE)
check(#ns.db.lines == 3 and T.last(seen.popups).text:find("dances for", 1, true), "asks first")
T.accept()
check(#ns.db.lines == 2 and ns.db.favorites[6] == nil and ns.db.uses["me:3"] == nil and shop.Input.text == "", "gone, everywhere")
local said = #seen.said
T.typed(macro.body)
check(#seen.said == said and T.last(seen.chat):find(L.LINE_GONE, 1, true), "its old button says so")
ns.AddLine("new", nil, "Zoé")
check(T.last(ns.db.lines).id > 3, "an old button can never play another line")
click(bag.tabs[2])

T.section("chat")
T.typed("/emobag me winks at " .. word("TARGET"))
check(T.last(seen.said) == "EMOTE: winks at Bob", "/emobag me plays a line once")
S.chatLocked = true
said = #seen.said
T.typed("/emobag 1")
T.typed("/emobag me hides")
check(#seen.said == said and T.last(seen.chat):find(L.CHAT_LOCKED, 1, true), "says when the game locks chat")
S.chatLocked = false
ns.db.lines = {}
ns.RefreshBag()
check(bag.Empty.shown and bag.Empty.text == L.EMPTY_MINE, "an empty tab explains itself")
