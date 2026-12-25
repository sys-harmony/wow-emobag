-- Emobag tests - options, minimap button, add-ons menu, commands.
local T = ...
local S, seen, ns, check, click = T.S, T.seen, T.ns, T.check, T.click
local L = ns.L

T.section("options")
local n = 0
for key in pairs(seen.settings) do n = n + 1 end
check(n == 4, "4 settings")
T.typed("/emobag options")
check(seen.openedOptions == 7, "/emobag options opens them")

T.section("minimap button")
local button = EmobagMinimapButton
check(button and button.shown, "on the minimap")
T.typed("/emobag minimap")
check(not button.shown and ns.db.showMinimap == false, "/emobag minimap hides it")
T.typed("/emobag minimap")
check(button.shown, "and shows it again")
EmobagFrame:Hide()
click(button)
check(EmobagFrame:IsShown(), "left-click opens the bag")
seen.openedOptions = nil
click(button, "RightButton")
check(seen.openedOptions == 7, "right-click opens the options")
S.cursorX, S.cursorY = 1100, 700
T.run(button, "OnDragStart")
T.run(button, "OnUpdate")
T.run(button, "OnDragStop")
check(math.abs(ns.db.minimapAngle) < 1, "it follows the mouse around the minimap")
local tip = T.hover(button)
check(tip[1] == "Emobag" and tip[2] == L.SUMMARY:format(#ns.emotes + #ns.db.lines, 2), "summary: " .. tip[2])

T.section("add-ons menu and key binding")
Emobag_OnAddonCompartmentEnter("Emobag", button)
Emobag_OnAddonCompartmentLeave()
Emobag_OnAddonCompartmentClick("Emobag", "LeftButton")
check(not EmobagFrame:IsShown(), "the add-ons menu toggles the bag")
Emobag_Toggle()
check(EmobagFrame:IsShown() and BINDING_NAME_EMOBAG_FAVORITE8 == L.BIND_FAVORITE:format(8), "so does the key binding")

T.section("position and help")
EmobagFrame:SetPoint("CENTER", UIParent, "CENTER", 12, 34)
T.run(EmobagFrame, "OnDragStop")
check(ns.db.position[3] == 12 or ns.db.position[4] == 34, "the bag remembers where it was left")
local lines = #seen.chat
T.typed("/emobag help")
check(#seen.chat == lines + 4, "/emobag help lists the commands")
