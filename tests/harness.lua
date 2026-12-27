-- Emobag tests - a fake WoW client, to run the addon outside the game.
-- tests/run.lua sets ADDON_DIR, TOC_FILES and LOCALE_UNDER_TEST, runs this file, which loads
-- the addon from its TOC as the game does, then hands the returned table to each scenario in
-- tests/scenarios/, in order, in one game.
--
-- The client is strict: a widget method it does not know is an error, so a typo or a method
-- of another widget shows up here. Widgets know where they stand (see Rect): the scenarios
-- check that nothing overlaps or sticks out of the bag, in every language.
--
--   S     the game world the scenarios set: clock, combat, target, zone, macros, cursor...
--   seen  what the client recorded: emotes, chat, sounds, menus, tooltip lines...
local LOCALE = LOCALE_UNDER_TEST or "frFR"

local S = {
    now = 1000, combat = false, chatLocked = false,
    player = "Zoé", target = nil, zone = "Elwynn", place = "Goldshire",
    weapon = "|cnIQ1:|Hitem:25::::|h[Épée usée]|h|r",
    macros = { account = {}, character = {} },   -- { name =, icon =, body = }, kept sorted by name
    cursor = nil,                                -- the macro held, one of the above
    cursorX = 0, cursorY = 0,
    refused = nil,                               -- token of an emote the game refuses
}
local seen = { emotes = {}, said = {}, chat = {}, errors = {}, sounds = {}, tooltip = {}, menu = {}, popups = {}, settings = {} }

------------------------------------------------------------------------
-- Widgets
------------------------------------------------------------------------
local Widget = {}
local widgets = {}
local WidgetMeta = {
    __index = function(self, key)
        local method = Widget[key]
        if method then return method end
        -- Fields of the addon start with a capital letter or are plain data: absent is nil.
        -- A method call on an absent field fails by itself, with its name.
        return nil
    end,
}

local FONT_SIZE = { GameFontNormalSmall = 10, GameFontHighlightSmall = 10, GameFontHighlight = 12,
                    GameFontNormal = 12, NumberFontNormal = 14 }

local function New(kind, parent)
    local w = setmetatable({ kind = kind, parent = parent, children = {}, scripts = {}, events = {}, points = {},
                             shown = true, enabled = true, text = "", width = 0, height = 0, alpha = 1 }, WidgetMeta)
    if parent and parent.children then table.insert(parent.children, w) end
    table.insert(widgets, w)
    return w
end

local function run(self, script, ...)
    for _, fn in ipairs(self.scripts[script] or {}) do fn(self, ...) end
end

function Widget:SetScript(script, fn) self.scripts[script] = { fn } end
function Widget:HookScript(script, fn)
    self.scripts[script] = self.scripts[script] or {}
    table.insert(self.scripts[script], fn)
end
function Widget:RegisterEvent(event) self.events[event] = true end
function Widget:UnregisterEvent(event) self.events[event] = nil end
function Widget:IsShown() return self.shown end
function Widget:IsVisible() return self.shown and (not self.parent or self.parent:IsVisible()) end
function Widget:Show() if not self.shown then self.shown = true; run(self, "OnShow") end end
function Widget:Hide() if self.shown then self.shown = false; run(self, "OnHide") end end
function Widget:SetShown(shown)
    assert(type(shown) == "boolean", "SetShown wants a boolean, got " .. type(shown))
    if shown then self:Show() else self:Hide() end
end
function Widget:SetSize(w, h) self.width, self.height = w, h end
function Widget:SetWidth(w) self.width = w end
function Widget:SetHeight(h) self.height = h end
function Widget:GetWidth() return self.width end
function Widget:GetHeight() return self.height end
function Widget:GetCenter() return 1000, 700 end
function Widget:GetEffectiveScale() return 1 end
function Widget:SetPoint(point, a, b, c, d)
    local relative, relativePoint, x, y = self.parent, point, 0, 0
    if type(a) == "table" then
        relative = a
        if type(b) == "string" then relativePoint, x, y = b, c or 0, d or 0 else x, y = b or 0, c or 0 end
    elseif type(a) == "number" then
        x, y = a, b
    end
    for i, p in ipairs(self.points) do if p[1] == point then table.remove(self.points, i) break end end
    table.insert(self.points, { point, relative, relativePoint, x, y })
end
function Widget:GetPoint(i) return unpack(self.points[i or 1]) end
function Widget:ClearAllPoints() self.points = {} end
function Widget:SetAllPoints(other)
    self.points = { { "TOPLEFT", other or self.parent, "TOPLEFT", 0, 0 }, { "BOTTOMRIGHT", other or self.parent, "BOTTOMRIGHT", 0, 0 } }
end
function Widget:SetAlpha(a) self.alpha = a end
function Widget:SetFrameStrata(strata) self.strata = strata end
function Widget:SetFrameLevel(level) self.level = level end
function Widget:GetFrameLevel() return self.level or 1 end

local function Only(kinds, name, fn)
    Widget[name] = function(self, ...)
        assert(kinds:find(self.kind, 1, true), name .. " does not exist on a " .. self.kind)
        return fn(self, ...)
    end
end
local FRAMES = "Frame Button CheckButton EditBox EventFrame"
for _, name in ipairs({ "SetToplevel", "SetClampedToScreen", "EnableMouse", "SetMovable", "EnableMouseWheel",
                        "RegisterForDrag", "StartMoving", "StopMovingOrSizing" }) do
    Only(FRAMES, name, function() end)
end
Only(FRAMES, "CreateTexture", function(self, name, layer) local t = New("Texture", self); t.layer = layer; return t end)
Only(FRAMES, "CreateFontString", function(self, name, layer, font)
    assert(FONT_SIZE[font], "unknown font " .. tostring(font))
    local t = New("FontString", self); t.font = font; return t
end)
Only("Button CheckButton", "RegisterForClicks", function(self, ...) self.clicks = { ... } end)
for _, state in ipairs({ "Normal", "Pushed", "Disabled", "Highlight" }) do
    Only("Button CheckButton", "Set" .. state .. "Texture", function(self, file, blend)
        assert(blend == nil or state == "Highlight", "only the highlight takes a blend mode")
        self[state:lower() .. "Texture"] = file
    end)
end
Only("CheckButton", "SetCheckedTexture", function(self, file, blend)
    assert(blend == nil, "only the highlight takes a blend mode")
    self.checkedTexture = New("Texture", self)
    self.checkedTexture.texture = file
end)
Only("CheckButton", "GetCheckedTexture", function(self) return self.checkedTexture end)
Only("Texture", "SetBlendMode", function(self, mode) self.blend = mode end)
Only("CheckButton", "SetChecked", function(self, on) self.checked = on end)
Only("Button CheckButton EditBox", "SetEnabled", function(self, on) assert(type(on) == "boolean"); self.enabled = on end)
Only("Button CheckButton", "LockHighlight", function() end)
Only("Button CheckButton", "UnlockHighlight", function() end)
Only("Texture", "SetTexture", function(self, file) self.texture = file end)
Only("Texture", "SetColorTexture", function(self, r, g, b, a) self.color = { r, g, b, a } end)
Only("Texture", "SetVertexColor", function(self, r, g, b) self.vertex = { r, g, b } end)
Only("FontString", "SetTextColor", function(self, r, g, b) self.color = { r, g, b } end)
Only("FontString", "SetJustifyH", function() end)
Only("FontString", "SetJustifyV", function() end)
Only("FontString", "SetWordWrap", function(self, on) assert(type(on) == "boolean"); self.oneLine = not on end)
Only("EditBox", "SetAutoFocus", function() end)
Only("EditBox", "SetMaxBytes", function(self, n) self.maxBytes = n end)
Only("EditBox", "SetFocus", function(self) self.focused = true end)
Only("EditBox", "ClearFocus", function(self) self.focused = false end)
Only("EditBox", "Insert", function(self, text) self:SetText(self.text .. text) end)
Only("Frame", "SetBackdrop", function(self) assert(self.template == "BackdropTemplate", "no backdrop on this frame") end)

-- Width of a text, close to the game's fonts: about half its size per letter, all of it for Asian signs.
local function TextWidth(text, size)
    text = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
    local width = 0
    for char in text:gmatch("[%z\1-\127\194-\244][\128-\191]*") do
        width = width + (#char >= 3 and size or #char == 2 and size * .6 or char:find("[%u%d]") and size * .62 or size * .5)
    end
    return width
end
function Widget:SetText(text)
    assert(self.kind ~= "Texture" and (type(text) == "string" or type(text) == "number"), "bad text")
    self.text = tostring(text)
    if self.kind == "EditBox" then run(self, "OnTextChanged") end
end
function Widget:GetText() return self.text end
function Widget:GetTextWidth() return TextWidth(self.text, 12) end

-- PortraitFrameTemplate
local Portrait = {}
function Portrait:SetTitle(text) self.title = text end
function Portrait:SetPortraitToAsset(file) self.portrait = file end

-- MinimalScrollBar: what the addon uses of the game's ScrollBarMixin
local ScrollBar = { visibleExtent = 0, pan = .1, percentage = 0 }
local function Saturate(v) return math.max(0, math.min(v, 1)) end
function ScrollBar:RegisterCallback(event, fn, owner)
    assert(event == "OnScroll" and owner, "unknown scroll bar event " .. tostring(event))
    self.onScroll, self.owner = fn, owner
end
function ScrollBar:SetVisibleExtentPercentage(v) self.visibleExtent = Saturate(v) end
function ScrollBar:SetPanExtentPercentage(v) self.pan = Saturate(v) end
function ScrollBar:HasScrollableExtent() return self.visibleExtent > 0 and self.visibleExtent < 1 end
function ScrollBar:GetScrollPercentage() return self.percentage end
function ScrollBar:SetScrollPercentage(v)
    self.percentage = Saturate(v)
    self.onScroll(self.owner, self.percentage)
end
function ScrollBar:ScrollStepInDirection(direction) self:SetScrollPercentage(self.percentage + direction * self.pan) end
function ScrollBar:OnMouseWheel(delta) self:SetScrollPercentage(self.percentage - delta * Saturate(self.pan * 2)) end

local TEMPLATES = { PortraitFrameTemplate = "Frame", BackdropTemplate = "Frame", SearchBoxTemplate = "EditBox",
                    InputBoxInstructionsTemplate = "EditBox", UIPanelButtonTemplate = "Button", MinimalScrollBar = "EventFrame" }
function CreateFrame(kind, name, parent, template)
    assert(FRAMES:find(kind, 1, true), "unknown frame type " .. tostring(kind))
    assert(not template or TEMPLATES[template] == kind, "wrong template " .. tostring(template))
    local f = New(kind, parent or false)
    f.template, f.name = template, name
    if template == "PortraitFrameTemplate" then for k, v in pairs(Portrait) do f[k] = v end end
    if template == "MinimalScrollBar" then for k, v in pairs(ScrollBar) do f[k] = v end; f.width = 8 end
    if template == "InputBoxInstructionsTemplate" then f.Instructions = New("FontString", f); f.Instructions.font = "GameFontHighlightSmall" end
    if name then _G[name] = f end
    return f
end

-- Where a widget stands, from the bag's top left corner: left, top, right, bottom (y goes down).
local EDGE = { TOPLEFT = { 0, 0 }, TOP = { .5, 0 }, TOPRIGHT = { 1, 0 }, LEFT = { 0, .5 }, CENTER = { .5, .5 },
               RIGHT = { 1, .5 }, BOTTOMLEFT = { 0, 1 }, BOTTOM = { .5, 1 }, BOTTOMRIGHT = { 1, 1 } }
local function Rect(w)
    if w == EmobagFrame then return 0, 0, w.width, w.height end
    local x1, y1, x2, y2
    for _, p in ipairs(w.points) do
        local l, t, r, b = Rect(p[2])
        local on, at = EDGE[p[1]], EDGE[p[3]]
        local x, y = l + (r - l) * at[1] + p[4], t + (b - t) * at[2] - p[5]
        if #w.points == 1 then
            local width = w.width > 0 and w.width or w.kind == "FontString" and TextWidth(w.text, FONT_SIZE[w.font]) or 0
            local height = w.height > 0 and w.height or w.kind == "FontString" and FONT_SIZE[w.font] + 2 or 0
            return x - width * on[1], y - height * on[2], x + width * (1 - on[1]), y + height * (1 - on[2])
        end
        if on[1] == 0 then x1 = x elseif on[1] == 1 then x2 = x end
        if on[2] == 0 then y1 = y elseif on[2] == 1 then y2 = y end
    end
    return x1, y1, x2 or x1 + w.width, y2 or y1 + w.height
end

------------------------------------------------------------------------
-- The mouse
------------------------------------------------------------------------
local function click(w, button)
    assert(w:IsVisible(), "clicked a hidden widget")
    if w.enabled then run(w, "OnClick", button or "LeftButton") end
end
-- Drags a widget onto another one, or anywhere else (to = nil: an empty action button).
local bars = {}   -- the macros dropped on action buttons
local function drag(from, to)
    run(from, "OnDragStart", "LeftButton")
    if to then
        run(to, "OnReceiveDrag")
    elseif S.cursor then
        table.insert(bars, S.cursor)
        S.cursor = nil
    end
    run(from, "OnDragStop")
    if S.afterFrame then S.afterFrame() end
end
local function hover(w) run(w, "OnEnter") return seen.tooltip end

------------------------------------------------------------------------
-- The game's functions
------------------------------------------------------------------------
function GetLocale() return LOCALE end
function GetTime() return S.now end
function InCombatLockdown() return S.combat end
function strtrim(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end
local SECRET = setmetatable({}, { __tostring = function() error("a secret was read") end, __concat = function() error("a secret was read") end })
function issecretvalue(v) return v == SECRET end
function UnitGUID(unit) assert(unit == "player"); return "Player-1-00000001" end
function UnitName(unit)
    if unit == "player" then return S.player, "Clairval" end
    if S.target then return S.target, "Brumelune" end
end
function GetRealZoneText() return S.zone end
function GetMinimapZoneText() return S.place end
function GetInventoryItemLink(_, slot) return slot == 16 and S.weapon or nil end
function PlaySound(kit) table.insert(seen.sounds, kit) end
SOUNDKIT = setmetatable({}, { __index = function(_, k) return k end })
UISpecialFrames, SlashCmdList, StaticPopupDialogs = {}, {}, {}
UIParent = New("Frame", false)
Minimap = New("Frame", false); Minimap.width, Minimap.height = 140, 140
DEFAULT_CHAT_FRAME = { AddMessage = function(_, text) table.insert(seen.chat, text) end }
UIErrorsFrame = { AddMessage = function(_, text) table.insert(seen.errors, text) end }
YES, NO, ERR_NOT_IN_COMBAT = "Yes", "No", "Not in combat"
ITEM_SPELL_TRIGGER_ONUSE, ITEM_CREATED_BY = "Use:", "|cff00ff00<Made by %s>|r"
for i, name in ipairs({ "Poor", "Common", "Uncommon", "Rare", "Epic", "Legendary" }) do _G["ITEM_QUALITY" .. (i - 1) .. "_DESC"] = name end
ITEM_QUALITY_COLORS = { [0] = { r = .6, g = .6, b = .6 }, { r = 1, g = 1, b = 1 }, { r = .1, g = 1, b = 0 },
                        { r = 0, g = .4, b = .9 }, { r = .6, g = .2, b = .9 }, { r = 1, g = .5, b = 0 } }
C_Timer = { After = function(_, fn) S.afterFrame = function() S.afterFrame = nil; fn() end end }
function GetCursorPosition() return S.cursorX, S.cursorY end
function hooksecurefunc(tbl, name, fn)
    if type(tbl) == "string" then tbl, name, fn = _G, tbl, name end
    local original = tbl[name]
    tbl[name] = function(...)
        local result = original(...)
        fn(...)
        return result
    end
end

-- Chat
C_ChatInfo = {
    PerformEmote = function(token)   -- returns true when refused, as the game's own chat box expects
        if token == S.refused then return true end
        table.insert(seen.emotes, token)
    end,
    InChatMessagingLockdown = function() return S.chatLocked end,
    SendChatMessage = function(text, kind)
        assert(not S.chatLocked, "chat sent during a lockdown")
        assert(#text <= 255, "message too long")
        assert(not text:find("|", 1, true), "escape code in a chat message")
        table.insert(seen.said, kind .. ": " .. text)
    end,
}

-- The emotes this client knows: every token of the addon but one, and one the addon has never heard of.
-- As in the game, a client in another language lists its own commands and the English ones, in no
-- fixed order, and two emotes may share one. These come from the game's data.
local LOCAL_COMMANDS = {
    frFR = { CHICKEN = { "/poulet", "/flap", "/chicken" }, DANCE = { "/danser", "/dance" }, OOM = { "/pdm", "/oom" },
             BURP = { "/burp", "/roter", "/belch" }, OOPS = { "/oups", "/oops" }, BONK = { "/taptête", "/oups", "/bonk" } },
    deDE = { CONFUSED = { "/verwirrt", "/confused" }, PUZZLE = { "/verwirrt", "/puzzled" }, PAT = { "/Klaps", "/pat" },
             SMACK = { "/klaps", "/smack" } },
    ruRU = { CHICKEN = { "/курица", "/chicken" }, HELLO = { "/привет", "/hello" }, GREET = { "/привет", "/greet" } },
    koKR = { CHICKEN = { "/닭", "/chicken" }, BOGGLE = { "/움찔", "/boggle" }, WINCE = { "/움찔", "/wince" } },
}
-- Emotes the game has but does not list.
local HIDDEN = " MOAN SHAKE STINK TOAST GOODLUCK FAIL SERIOUS STOPATTACK "
MAXEMOTEINDEX = 400
local function LoadClientEmotes(source)
    local index = 0
    local function add(token)
        if HIDDEN:find(" " .. token .. " ", 1, true) then return end
        index = index + 1
        local english = "/" .. token:lower()
        _G["EMOTE" .. index .. "_TOKEN"] = token
        for j, command in ipairs((LOCAL_COMMANDS[LOCALE] or {})[token] or { english, english }) do
            _G["EMOTE" .. index .. "_CMD" .. j] = command
        end
    end
    for token in source:gmatch('{ "(%u+)", "%u+", "[%w_&]+"') do if token ~= "TWIDDLE" then add(token) end end
    for token in ("READ LEAN WINCE HUZZAH IMPRESSED MAGNIFICENT QUACK FORTHEALLIANCE FORTHEHORDE MOUNTSPECIAL"):gmatch("%u+") do add(token) end
    add("UNUSED")
    add("NEWDANCE")
end

-- Macros: sorted by name as in the game, so a new one or a new name moves the others.
local fire
local LIMITS = { account = 120, character = 30 }
Constants = { MacroConsts = { MAX_ACCOUNT_MACROS = 120, MAX_CHARACTER_MACROS = 30 } }
local function MacroAt(index)
    if index > LIMITS.account then return S.macros.character[index - LIMITS.account], S.macros.character, index - LIMITS.account end
    return S.macros.account[index], S.macros.account, index
end
local function IndexOf(macro)
    for i, m in ipairs(S.macros.account) do if m == macro then return i end end
    for i, m in ipairs(S.macros.character) do if m == macro then return LIMITS.account + i end end
end
local function CheckName(name)
    assert(#name > 0 and #name <= 16, "bad macro name length: " .. name)
    assert(not name:find("[\194-\244]$") and not name:find("[\224-\244][\128-\191]$"), "macro name cut inside a character")
end
function GetNumMacros() return #S.macros.account, #S.macros.character end
function GetMacroInfo(index) local m = MacroAt(index); if m then return m.name, m.icon, m.body end end
function CreateMacro(name, icon, body, forCharacter)
    assert(not S.combat, "blocked in combat")
    CheckName(name)
    local list, limit = S.macros.account, LIMITS.account
    if forCharacter then list, limit = S.macros.character, LIMITS.character end
    assert(#list < limit, "no room for a macro")
    assert(#body <= 255)
    local macro = { name = name, icon = icon, body = body }
    table.insert(list, macro)
    table.sort(list, function(a, b) return a.name < b.name end)
    fire("UPDATE_MACROS")
    return IndexOf(macro)
end
function EditMacro(index, name, icon, body)
    assert(not S.combat, "blocked in combat")
    if name then CheckName(name) end
    local m, list = MacroAt(index)
    m.name, m.icon, m.body = name or m.name, icon or m.icon, body or m.body
    table.sort(list, function(a, b) return a.name < b.name end)
    fire("UPDATE_MACROS")
end
function DeleteMacro(index)
    assert(not S.combat, "blocked in combat")
    local macro, list, i = MacroAt(index)
    for _, onBar in ipairs(bars) do assert(onBar ~= macro, "deleted a macro that is on a bar") end
    table.remove(list, i)
    fire("UPDATE_MACROS")
end
function PickupMacro(index) assert(not S.combat, "blocked in combat"); S.cursor = assert(MacroAt(index)) end
function GetCursorInfo() if S.cursor then return "macro", IndexOf(S.cursor) end end
function ClearCursor() S.cursor = nil end

-- The function an addon gave to a command, and its name in SlashCmdList.
local function slash(command)
    for name, run in pairs(SlashCmdList) do
        local i = 1
        while _G["SLASH_" .. name .. i] do
            if _G["SLASH_" .. name .. i]:lower() == command:lower() then return run, name end
            i = i + 1
        end
    end
end

-- The emote a command plays: when two share it, the game keeps the last one.
local function plays(command)
    local _, name = slash(command)
    if name then return name:match("^EMOBAG_(%u+)$") end
    local token
    for i = 1, MAXEMOTEINDEX do
        local j = 1
        while _G["EMOTE" .. i .. "_CMD" .. j] do
            if _G["EMOTE" .. i .. "_CMD" .. j]:lower() == command:lower() then token = _G["EMOTE" .. i .. "_TOKEN"] end
            j = j + 1
        end
    end
    return token
end

-- What the game does with a line typed in the chat or run by a macro.
local function typed(text)
    local command, rest = text:match("^(%S+)%s*(.-)$")
    local run = slash(command)
    if run then return run(rest) end
    return C_ChatInfo.PerformEmote(plays(command) or error("unknown command " .. command), "")
end

-- Tooltip, menus, popups
GameTooltip = {
    SetOwner = function(self, owner) self.owner = owner; seen.tooltip = {} end,
    IsShown = function(self) return self.owner ~= nil end,
    IsOwned = function(self, w) return self.owner == w end,
    Hide = function(self) self.owner = nil end,
    Show = function() end,
    SetText = function(_, text) assert(type(text) == "string"); table.insert(seen.tooltip, text) end,
    AddLine = function(_, text) assert(type(text) == "string"); table.insert(seen.tooltip, text) end,
    AddDoubleLine = function(_, a, b) table.insert(seen.tooltip, a .. "\t" .. b) end,
}
function GameTooltip_SetTitle(tip, text) tip:SetText(text) end
function GameTooltip_AddNormalLine(tip, text) tip:AddLine(text) end
function GameTooltip_AddInstructionLine(tip, text) tip:AddLine(text) end
function GameTooltip_AddBlankLineToTooltip(tip) tip:AddLine(" ") end
MenuUtil = { CreateContextMenu = function(owner, build)
    local menu = {}
    seen.menu = menu
    build(owner, { CreateTitle = function(_, text) menu.title = assert(text) end,
                   CreateButton = function(_, text, fn) table.insert(menu, { text = assert(text), fn = fn }) end })
end }
local function choose(text)
    for _, entry in ipairs(seen.menu) do if entry.text == text then return entry.fn() end end
    error("not in the menu: " .. tostring(text))
end
function StaticPopup_Show(which, text, _, data) table.insert(seen.popups, { which = which, text = StaticPopupDialogs[which].text:format(text), data = data }) end
local function accept() local p = table.remove(seen.popups); StaticPopupDialogs[p.which].OnAccept({}, p.data) end

-- Settings
Settings = {
    VarType = { Boolean = "boolean" },
    RegisterVerticalLayoutCategory = function(name) return { GetID = function() return 7 end }, { AddInitializer = function() end } end,
    RegisterAddOnSetting = function(_, variable, key, tbl, kind, name, default)
        assert(type(tbl[key]) == kind and type(name) == "string" and type(default) == kind, "bad setting " .. key)
        local setting = {}
        function setting:SetValueChangedCallback(fn) self.changed = fn end
        function setting:SetValue(v) tbl[key] = v; if self.changed then self.changed(self, v) end end
        seen.settings[key] = setting
        return setting
    end,
    CreateCheckbox = function(_, _, tooltip) assert(type(tooltip) == "string") end,
    RegisterAddOnCategory = function() end,
    OpenToCategory = function(id) seen.openedOptions = id end,
}
CreateSettingsButtonInitializer = function(name, text, fn) assert(name and text and fn); return {} end

------------------------------------------------------------------------
-- Load the addon as the client would, from the TOC.
------------------------------------------------------------------------
local ns = {}
do
    local f = assert(io.open(ADDON_DIR .. "Emotes.lua", "r"))
    LoadClientEmotes(f:read("*a"))
    f:close()
end
for _, line in ipairs(TOC_FILES) do
    assert(loadfile(ADDON_DIR .. line:gsub("\\", "/")))("Emobag", ns)
end

function fire(event, ...)
    for _, w in ipairs(widgets) do if w.events[event] then run(w, "OnEvent", event, ...) end end
end

local T = { S = S, seen = seen, ns = ns, bars = bars, SECRET = SECRET, LOCALE = LOCALE, failures = 0,
            fire = fire, click = click, drag = drag, hover = hover, choose = choose, accept = accept, typed = typed, plays = plays,
            run = run, Rect = Rect, TextWidth = TextWidth }
function T.section(name) print("== " .. name) end
function T.check(condition, what)
    if condition then print("ok   " .. what) else T.failures = T.failures + 1; print("FAIL " .. what) end
end
function T.last(list) return list[#list] end
-- Turns the wheel one notch down over the bag. Returns whether the emotes moved.
function T.scrollDown()
    local bag = EmobagFrame
    local first = bag.names[1]:IsShown() and bag.names[1] or bag.slots[1]
    local before = first.item
    run(bag, "OnMouseWheel", -1)
    return first.item ~= before
end
-- The slot of the bag that shows an item, scrolling from the top to find it.
function T.slot(key)
    local bag = EmobagFrame
    bag.ScrollBar:SetScrollPercentage(0)
    repeat
        for _, slot in ipairs(bag.slots) do if slot.item and slot.item.key == key then return slot end end
    until not T.scrollDown()
end
return T
