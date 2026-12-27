-- Emobag - Emotes: what the bag knows about each emote, and the list built from the client
local ADDON, ns = ...
local L = ns.L

------------------------------------------------------------------------
-- { token, category, icon [, binding joke] }, in the order of the bag. The first emotes
-- of a category have their own name and text (Locales/*.lua); the others show their
-- command. A token the client does not know is skipped.
------------------------------------------------------------------------
local EMOTES = {
    -- Hello there
    { "WAVE", "HELLO", "Spell_Holy_SealOfProtection" }, { "HELLO", "HELLO", "INV_Misc_Bell_01" },
    { "BOW", "HELLO", "INV_Misc_Cape_05" }, { "SALUTE", "HELLO", "INV_BannerPVP_02" },
    { "BYE", "HELLO", "Spell_Arcane_TeleportStormWind" }, { "THANK", "HELLO", "INV_ValentinesCard01" },
    { "HUG", "HELLO", "INV_Misc_Pelt_Bear_03", "FEELINGS" }, { "KISS", "HELLO", "INV_ValentinesCandy", "FEELINGS" },
    { "FLIRT", "HELLO", "INV_RoseBouquet01", "SHAME" }, { "WELCOME", "HELLO", "INV_Misc_Rune_01" },
    { "GREET", "HELLO", "INV_Misc_Bell_01" }, { "HAIL", "HELLO", "INV_Misc_Horn_02" },
    { "CURTSEY", "HELLO", "INV_Chest_Cloth_19" }, { "INTRODUCE", "HELLO", "INV_Scroll_03" },
    { "HIGHFIVE", "HELLO", "INV_Gauntlets_04" }, { "HOLDHAND", "HELLO", "INV_Jewelry_Ring_03" },
    { "CUDDLE", "HELLO", "INV_Misc_Toy_01" }, { "PAT", "HELLO", "Ability_Hunter_BeastSoothe" },
    { "PET", "HELLO", "Ability_Hunter_BeastSoothe" }, { "COMFORT", "HELLO", "INV_Fabric_Wool_03" },
    { "LOVE", "HELLO", "INV_ValentinesBoxOfChocolates02" }, { "WINK", "HELLO", "Spell_Shadow_EvilEye" },
    { "SMILE", "HELLO", "Spell_Holy_HolyGuidance" }, { "YW", "HELLO", "INV_Misc_Gift_01" },
    { "CONGRATULATE", "HELLO", "INV_Misc_Ribbon_01" }, { "COMMEND", "HELLO", "INV_Jewelry_Talisman_07" },
    { "PRAISE", "HELLO", "Spell_Holy_PrayerOfSpirit" }, { "ENCOURAGE", "HELLO", "Spell_Holy_InnerFire" },
    { "OFFER", "HELLO", "INV_Misc_Gift_03" }, { "LUCK", "HELLO", "INV_Misc_Dice_02" },
    { "PROMISE", "HELLO", "INV_Scroll_08" }, { "TRUCE", "HELLO", "INV_BannerPVP_01" },
    { "BECKON", "HELLO", "Spell_Holy_PrayerOfFortitude" }, { "NOD", "HELLO", "Spell_ChargePositive" },
    { "AGREE", "HELLO", "Spell_ChargePositive" }, { "CHARM", "HELLO", "INV_Jewelry_Necklace_07" },
    -- At the inn
    { "DANCE", "TAVERN", "INV_Misc_Drum_05", "DRUNK" }, { "CHEER", "TAVERN", "INV_Misc_Horn_01", "DRUNK" },
    { "APPLAUD", "TAVERN", "INV_Gauntlets_17" }, { "LAUGH", "TAVERN", "INV_Misc_Bomb_04", "DRUNK" },
    { "DRINK", "TAVERN", "INV_Drink_08", "DRUNK" }, { "EAT", "TAVERN", "INV_Misc_Food_15" },
    { "SIT", "TAVERN", "Spell_Fire_Fire" }, { "SLEEP", "TAVERN", "Spell_Nature_Sleep" },
    { "FLEX", "TAVERN", "Ability_Warrior_StrengthOfArms" }, { "CLAP", "TAVERN", "INV_Gauntlets_17" },
    { "ROFL", "TAVERN", "INV_Misc_Bomb_04" }, { "GIGGLE", "TAVERN", "INV_Mask_02" },
    { "CHUCKLE", "TAVERN", "INV_Mask_02" }, { "CACKLE", "TAVERN", "INV_Mask_04" },
    { "GUFFAW", "TAVERN", "INV_Mask_04" }, { "SNICKER", "TAVERN", "INV_Mask_02" },
    { "JOKE", "TAVERN", "INV_Misc_Book_09" }, { "JK", "TAVERN", "INV_Misc_Book_09" },
    { "SING", "TAVERN", "INV_Misc_Drum_04" }, { "SHIMMY", "TAVERN", "INV_Misc_Drum_06" },
    { "SEXY", "TAVERN", "INV_Shirt_Red_01" }, { "WHISTLE", "TAVERN", "INV_Misc_Bone_01" },
    { "CHUG", "TAVERN", "INV_Drink_13" }, { "THIRSTY", "TAVERN", "INV_Drink_07" },
    { "HUNGRY", "TAVERN", "INV_Misc_Food_11" }, { "LAYDOWN", "TAVERN", "INV_Crate_03" },
    { "YAWN", "TAVERN", "Spell_Nature_Sleep" }, { "TIRED", "TAVERN", "Spell_Nature_Sleep" },
    { "HAPPY", "TAVERN", "Spell_Holy_HolyBolt" }, { "PROUD", "TAVERN", "INV_Crown_01" },
    { "VICTORY", "TAVERN", "INV_BannerPVP_02" }, { "DING", "TAVERN", "Spell_Holy_InnerFire" },
    { "MASSAGE", "TAVERN", "INV_Gauntlets_05" },
    { "STAND", "TAVERN", "INV_Boots_05" }, { "WORK", "TAVERN", "INV_Pick_02" },
    { "TOAST", "TAVERN", "INV_Drink_11" },
    -- Drama
    { "CRY", "DRAMA", "INV_Potion_71", "FEELINGS" }, { "ANGRY", "DRAMA", "Ability_Druid_ChallangingRoar" },
    { "BEG", "DRAMA", "INV_Misc_Coin_02" }, { "KNEEL", "DRAMA", "INV_Boots_02" },
    { "SIGH", "DRAMA", "Spell_Nature_EarthBind" }, { "SHY", "DRAMA", "INV_Misc_Flower_02" },
    { "FACEPALM", "DRAMA", "Spell_Shadow_MindSteal" }, { "VIOLIN", "DRAMA", "INV_Weapon_Bow_05" },
    { "GOLFCLAP", "DRAMA", "INV_Gauntlets_18" }, { "MOURN", "DRAMA", "INV_Misc_Bone_HumanSkull_01" },
    { "AMAZE", "DRAMA", "Spell_Holy_MindVision" }, { "APOLOGIZE", "DRAMA", "INV_Letter_05" },
    { "BASHFUL", "DRAMA", "INV_Misc_Flower_04" }, { "BLUSH", "DRAMA", "INV_Misc_Flower_04" },
    { "BORED", "DRAMA", "INV_Misc_PocketWatch_01" }, { "COLD", "DRAMA", "Spell_Frost_FrostArmor02" },
    { "CONFUSED", "DRAMA", "Spell_Shadow_MindRot" }, { "COWER", "DRAMA", "Spell_Shadow_PsychicScream" },
    { "CRINGE", "DRAMA", "Spell_Shadow_DeathScream" }, { "CURIOUS", "DRAMA", "INV_Misc_Spyglass_02" },
    { "FIDGET", "DRAMA", "INV_Misc_PocketWatch_02" }, { "FROWN", "DRAMA", "Spell_Shadow_AntiShadow" },
    { "GASP", "DRAMA", "Spell_Shadow_DemonBreath" }, { "GAZE", "DRAMA", "Spell_Shadow_EvilEye" },
    { "GROAN", "DRAMA", "Spell_Shadow_DeathScream" }, { "GROVEL", "DRAMA", "INV_Boots_02" },
    { "NO", "DRAMA", "Spell_ChargeNegative" }, { "DISAGREE", "DRAMA", "Spell_ChargeNegative" },
    { "PANIC", "DRAMA", "Spell_Shadow_PsychicScream" }, { "PLEAD", "DRAMA", "INV_Misc_Coin_04" },
    { "PRAY", "DRAMA", "Spell_Holy_PrayerOfHealing" }, { "SHRUG", "DRAMA", "INV_Shoulder_02" },
    { "SURPRISED", "DRAMA", "Spell_Nature_WispSplode" }, { "WHINE", "DRAMA", "INV_Potion_71" },
    { "BOGGLE", "DRAMA", "INV_Misc_QuestionMark" }, { "CALM", "DRAMA", "Spell_Nature_Tranquility" },
    { "LOST", "DRAMA", "INV_Misc_Map_01" }, { "PONDER", "DRAMA", "INV_Misc_Book_11" },
    { "PUZZLE", "DRAMA", "INV_Misc_QuestionMark" }, { "SHIVER", "DRAMA", "Spell_Frost_FrostNova" },
    { "SCARED", "DRAMA", "Spell_Shadow_Possession" }, { "PITY", "DRAMA", "INV_Fabric_Linen_01" },
    { "SOOTHE", "DRAMA", "Spell_Nature_Tranquility" }, { "DOUBT", "DRAMA", "INV_Misc_Eye_01" },
    { "EMBARRASS", "DRAMA", "INV_Misc_Flower_04" }, { "AWE", "DRAMA", "Spell_Holy_MindVision" },
    { "BADFEELING", "DRAMA", "Spell_Shadow_CurseOfTounges" }, { "FAINT", "DRAMA", "Spell_Shadow_Teleport" },
    { "HEADACHE", "DRAMA", "Spell_Shadow_MindSteal" }, { "IDEA", "DRAMA", "INV_Misc_Lantern_01" },
    { "JEALOUS", "DRAMA", "INV_Misc_Gem_Emerald_01" }, { "MERCY", "DRAMA", "Spell_Holy_Renew" },
    { "NERVOUS", "DRAMA", "INV_Misc_PocketWatch_02" }, { "POUT", "DRAMA", "Spell_Shadow_AntiShadow" },
    { "REGRET", "DRAMA", "INV_Letter_05" }, { "ROLLEYES", "DRAMA", "INV_Misc_Eye_01" },
    { "SAD", "DRAMA", "Spell_BrokenHeart" }, { "SHUDDER", "DRAMA", "Spell_Frost_FrostNova" },
    { "SWEAT", "DRAMA", "INV_Misc_Bandage_01" }, { "THINK", "DRAMA", "INV_Misc_Book_11" },
    { "TWIDDLE", "DRAMA", "INV_Misc_PocketWatch_01" }, { "COVEREARS", "DRAMA", "INV_Helmet_15" },
    { "CROSSARMS", "DRAMA", "INV_Bracer_07" }, { "LOOK", "DRAMA", "INV_Misc_Spyglass_03" },
    { "LISTEN", "DRAMA", "INV_Misc_Ear_Human_02" }, { "WHOA", "DRAMA", "Spell_Nature_WispSplode" },
    { "OOPS", "DRAMA", "INV_Misc_Bomb_05" },
    { "EYEBROW", "DRAMA", "INV_Misc_Eye_01" }, { "SILENCE", "DRAMA", "Spell_Shadow_ImpPhaseShift" },
    { "MUTTER", "DRAMA", "Spell_Shadow_CurseOfTounges" }, { "BLANK", "DRAMA", "INV_Fabric_Linen_01" },
    { "ABSENT", "DRAMA", "Spell_Magic_LesserInvisibilty" }, { "TALK", "DRAMA", "INV_Letter_02" },
    { "TALKEX", "DRAMA", "Ability_Warrior_BattleShout" }, { "TALKQ", "DRAMA", "INV_Misc_QuestionMark" },
    { "FAIL", "DRAMA", "Ability_Creature_Cursed_04" }, { "SERIOUS", "DRAMA", "INV_Misc_StoneTablet_05" },
    -- Silly
    { "CHICKEN", "SILLY", "Spell_Magic_PolymorphChicken", "SHAME" }, { "BURP", "SILLY", "INV_Drink_04", "SHAME" },
    { "FART", "SILLY", "Spell_Nature_AbolishMagic", "SHAME" }, { "MOO", "SILLY", "INV_Misc_Head_Tauren_01" },
    { "TRAIN", "SILLY", "Ability_Mount_MechaStrider" }, { "NOSEPICK", "SILLY", "INV_Misc_Shovel_01", "SHAME" },
    { "LICK", "SILLY", "INV_Misc_Food_54" }, { "MOON", "SILLY", "INV_Pants_02", "SHAME" },
    { "MEOW", "SILLY", "Ability_Mount_WhiteTiger" },
    { "BOOP", "SILLY", "INV_Misc_Bone_02" }, { "BARK", "SILLY", "Ability_Hunter_Pet_Wolf" },
    { "BITE", "SILLY", "Ability_Druid_FerociousBite" }, { "BLEED", "SILLY", "Spell_Shadow_LifeDrain" },
    { "BLINK", "SILLY", "Spell_Arcane_Blink" }, { "BONK", "SILLY", "INV_Mace_01" },
    { "BOUNCE", "SILLY", "Ability_Rogue_FleetFooted" }, { "COUGH", "SILLY", "Spell_Nature_NullifyDisease" },
    { "CRACK", "SILLY", "INV_Gauntlets_09" }, { "DROOL", "SILLY", "INV_Potion_19" },
    { "EYE", "SILLY", "INV_Misc_Eye_01" }, { "FLOP", "SILLY", "INV_Misc_Fish_02" },
    { "PEER", "SILLY", "INV_Misc_Spyglass_01" }, { "POKE", "SILLY", "INV_Misc_Bone_03" },
    { "SCRATCH", "SILLY", "INV_Misc_MonsterClaw_04" }, { "STARE", "SILLY", "Spell_Shadow_EvilEye" },
    { "TAP", "SILLY", "INV_Boots_05" }, { "DUCK", "SILLY", "INV_Helmet_13" },
    { "POUNCE", "SILLY", "Ability_Druid_SupriseAttack" }, { "PURR", "SILLY", "Ability_Mount_JungleTiger" },
    { "RAISE", "SILLY", "Spell_Holy_SealOfProtection" },
    { "SHOO", "SILLY", "Spell_Nature_Cyclone" }, { "SLAP", "SILLY", "INV_Gauntlets_10" },
    { "SNIFF", "SILLY", "INV_Misc_Herb_16" }, { "TICKLE", "SILLY", "INV_Feather_01" },
    { "TEASE", "SILLY", "INV_Feather_10" }, { "PINCH", "SILLY", "INV_Misc_MonsterClaw_01" },
    { "RUFFLE", "SILLY", "INV_Feather_03" }, { "SNEEZE", "SILLY", "Spell_Nature_NullifyDisease" },
    { "SNORT", "SILLY", "INV_Misc_Food_55" }, { "SQUEAL", "SILLY", "INV_Misc_Food_55" },
    { "HICCUP", "SILLY", "INV_Drink_08" }, { "HISS", "SILLY", "Spell_Nature_GuardianWard" },
    { "BREATH", "SILLY", "Spell_Nature_Cyclone" }, { "BACKPACK", "SILLY", "INV_Misc_Bag_08" },
    { "ARM", "SILLY", "INV_Bracer_04" }, { "MAP", "SILLY", "INV_Misc_Map_01" },
    { "SEARCH", "SILLY", "INV_Misc_Spyglass_02" }, { "PULSE", "SILLY", "Spell_Nature_Lightning" },
    { "SNEAK", "SILLY", "Ability_Stealth" },
    { "SHIFTY", "SILLY", "Ability_Rogue_Disguise" }, { "SMACK", "SILLY", "INV_Gauntlets_10" },
    { "SNAP", "SILLY", "INV_Gauntlets_06" }, { "BRB", "SILLY", "INV_Misc_PocketWatch_01" },
    { "STINK", "SILLY", "Ability_Creature_Disease_02" }, { "SHAKE", "SILLY", "INV_Pants_06" },
    { "MOAN", "SILLY", "Spell_Shadow_SoothingKiss" },
    -- To battle
    { "ROAR", "WAR", "Ability_Druid_DemoralizingRoar" }, { "CHARGE", "WAR", "Ability_Warrior_Charge" },
    { "INCOMING", "WAR", "Ability_Hunter_SniperShot" }, { "FLEE", "WAR", "Ability_Rogue_Sprint" },
    { "HEALME", "WAR", "Spell_Holy_FlashHeal" }, { "OOM", "WAR", "INV_Potion_76" },
    { "RASP", "WAR", "Ability_Warrior_PunishingBlow" }, { "TAUNT", "WAR", "Spell_Nature_Reincarnation" },
    { "SURRENDER", "WAR", "INV_BannerPVP_01" }, { "HELPME", "WAR", "INV_Misc_Bell_01" },
    { "THREATEN", "WAR", "Ability_Warrior_Challange" }, { "GLOAT", "WAR", "INV_Misc_Head_Human_01" },
    { "GLARE", "WAR", "Spell_Shadow_EvilEye" }, { "GRIN", "WAR", "INV_Mask_04" }, { "SMIRK", "WAR", "INV_Mask_04" },
    { "POINT", "WAR", "INV_Misc_Bone_07" }, { "SHOUT", "WAR", "Ability_Warrior_BattleShout" },
    { "SNARL", "WAR", "Ability_Druid_DemoralizingRoar" }, { "GROWL", "WAR", "Ability_Druid_DemoralizingRoar" },
    { "SPIT", "WAR", "INV_Potion_19" }, { "INSULT", "WAR", "Ability_Warrior_PunishingBlow" },
    { "MOCK", "WAR", "INV_Mask_01" }, { "SNUB", "WAR", "Ability_Rogue_FeignDeath" },
    { "READY", "WAR", "Ability_DualWield" }, { "VETO", "WAR", "Spell_ChargeNegative" },
    { "OPENFIRE", "WAR", "Spell_Fire_Fireball02" }, { "ATTACKMYTARGET", "WAR", "Ability_Hunter_SniperShot" },
    { "FOLLOW", "WAR", "Ability_Tracking" }, { "WAIT", "WAR", "Spell_Holy_BorrowedTime" },
    { "BLAME", "WAR", "INV_Misc_Bone_07" }, { "BRANDISH", "WAR", "INV_Sword_27" },
    { "ENEMY", "WAR", "Ability_DualWield" }, { "CHALLENGE", "WAR", "Ability_Warrior_Challange" },
    { "GO", "WAR", "Ability_Rogue_Sprint" }, { "GOING", "WAR", "INV_Boots_05" },
    { "HURRY", "WAR", "Ability_Rogue_Sprint" }, { "GLOWER", "WAR", "Spell_Shadow_EvilEye" },
    { "PUNCH", "WAR", "INV_Gauntlets_04" }, { "REVENGE", "WAR", "Ability_Warrior_Revenge" },
    { "SCOFF", "WAR", "INV_Mask_02" }, { "SCOLD", "WAR", "Ability_Warrior_PunishingBlow" },
    { "SCOWL", "WAR", "Spell_Shadow_AntiShadow" }, { "SHAKEFIST", "WAR", "INV_Gauntlets_04" },
    { "SIGNAL", "WAR", "INV_Misc_Horn_02" }, { "SUSPICIOUS", "WAR", "INV_Misc_Eye_01" },
    { "WARN", "WAR", "INV_Misc_Bell_01" }, { "OBJECT", "WAR", "Spell_ChargeNegative" },
    { "GOODLUCK", "WAR", "INV_Misc_Coin_01" }, { "STOPATTACK", "WAR", "Ability_Warrior_Disarm" },
}

local UNKNOWN_ICON = "INV_Misc_QuestionMark"

-- The client's list is the one of modern WoW. Forever has the emotes of Classic, without these.
local MISSING = {
    READ = true, LEAN = true, WINCE = true, HUZZAH = true, IMPRESSED = true, MAGNIFICENT = true,
    QUACK = true, FORTHEALLIANCE = true, FORTHEHORDE = true, MOUNTSPECIAL = true,
}

-- Emotes the game has, but gives no command for. The addon adds two: a word of the client's language
-- (CMD_ in Locales) and this English one.
local HIDDEN = {
    TOAST = "/toast", GOODLUCK = "/goodluck", FAIL = "/fail", SERIOUS = "/serious",
    STOPATTACK = "/ceasefire", STINK = "/stink", SHAKE = "/shake", MOAN = "/moan",
}

-- The game has this gesture twice, with the same words. RASP is the one with a voice.
local TWINS = { RASP = "RUDE" }

-- The client lists an emote's commands in its own language and in English, in no fixed order.
-- English ones are the tokens and these words.
local ENGLISH = {}
for word in ([[
    applause attacktarget bad belch blood blow bravo brow cat catty ceasefire chew cong congrats disappointed
    disappointment doh doom excited eyeroll farewell fear feast fist flap followme food glad goodbye
    grats greetings hi holdit holler impatient knuckles lavish lay lie liedown lol mad objection pack
    palm peon pest pick pizza puzzled question rawr rdy retreat shindig shush silly sob sorry spoon
    strong strut thanks threat ty volunteer weep wicked wickedly woot wrath yay yes
]]):gmatch("%a+") do ENGLISH[word] = true end

------------------------------------------------------------------------
-- The items made from the client's own emotes: { key, token, name, command, search, ... }
------------------------------------------------------------------------
local byToken, owner = {}, {}   -- owner: [folded command] = token of the emote it plays
ns.emotes, ns.emotesByName, ns.byToken = {}, {}, byToken

-- Any command of the emote, in small or capital letters: "/dance", "/DANSER"...
function ns.ItemByCommand(command) return byToken[owner[ns.Fold(command)]] end

-- They are ordinary slash commands. A word the game already uses stays the game's.
local function AddHiddenCommands(commands)
    for token, english in pairs(HIDDEN) do
        if not commands[token] then   -- the client may list it one day
            ENGLISH[token:lower()] = true
            local list, name = {}, "EMOBAG_" .. token
            for _, command in ipairs({ L["CMD_" .. token], english }) do
                if not owner[ns.Fold(command)] then
                    owner[ns.Fold(command)] = token
                    list[#list + 1] = command
                    _G["SLASH_" .. name .. #list] = command
                end
            end
            if #list > 0 then
                commands[token] = list
                SlashCmdList[name] = function() ns.Play(byToken[token]) end
            end
        end
    end
end

-- token -> its commands. When two emotes share a command, the game plays the last one, even if
-- that one is missing.
local function ClientCommands()
    local commands, order = {}, {}
    for i = 1, MAXEMOTEINDEX or 700 do
        local token = _G["EMOTE" .. i .. "_TOKEN"]
        if token and token ~= "UNUSED" then
            ENGLISH[token:lower()] = true
            local j = 1
            local command = _G["EMOTE" .. i .. "_CMD1"]
            while command do
                if not commands[token] and not MISSING[token] then
                    commands[token] = {}
                    order[#order + 1] = token
                end
                if commands[token] then table.insert(commands[token], command) end
                owner[ns.Fold(command)] = token
                j = j + 1
                command = _G["EMOTE" .. i .. "_CMD" .. j]
            end
        end
    end
    AddHiddenCommands(commands)
    return commands, order
end

-- The command to show and to put in macros: one that plays this emote and no other, in the
-- client's language if there is one. Returns the best known English one too when it is not that one.
local function MainCommand(token, known)
    local own, english, best
    for _, command in ipairs(known) do
        if owner[ns.Fold(command)] == token then
            local word = command:sub(2):lower()
            if word == token:lower() then best = command end
            if ENGLISH[word] then
                english = english or command
            else
                own = own or command
            end
        end
    end
    return own or english or known[1], own and (best or english)
end

function ns.BuildEmotes()
    local commands, order = ClientCommands()
    local function add(token, category, icon, bind)
        local known = commands[token]
        if not known or byToken[token] then return end
        local own = ns.E[token]
        local command, english = MainCommand(token, known)
        local item = {
            key = token, token = token, category = category, icon = icon, bind = bind,
            command = command, english = english,
            name = own and own[1] or command, use = own and own[2],
        }
        item.search = ns.Fold(item.name .. "\n" .. table.concat(known, "\n") .. "\n" .. token)
        byToken[token] = item
        local twin = TWINS[token]
        if commands[twin] then
            item.search = item.search .. "\n" .. ns.Fold(table.concat(commands[twin], "\n"))
            byToken[twin] = item
        end
        table.insert(ns.emotes, item)
        table.insert(ns.emotesByName, item)
    end
    for _, e in ipairs(EMOTES) do add(e[1], e[2], e[3], e[4]) end
    for _, token in ipairs(order) do add(token, "SILLY", UNKNOWN_ICON) end   -- newer than this list
    table.sort(ns.emotesByName, function(a, b) return ns.Fold(a.command) < ns.Fold(b.command) end)
end

------------------------------------------------------------------------
-- What the game will write in the player's chat
------------------------------------------------------------------------
-- nil when nobody else is targeted.
local function TargetName()
    local name = UnitName("target")
    if ns.IsSecret(name) then return ns.WordLabel("target") end
    if name and name ~= UnitName("player") then return name end
end

-- nil when the game writes nothing, or when Sentences/ does not know the emote.
function ns.SentenceOf(item)
    local known = ns.sentences and ns.sentences[item.token]
    if not known then return end
    local alone, with = known[1], known[2]
    local target = TargetName()
    if with ~= "" and (target or alone == "") then
        return (with:gsub("%%s", function() return target or ns.WordLabel("target") end))
    end
    return alone ~= "" and alone or nil
end

------------------------------------------------------------------------
-- Playing an item
------------------------------------------------------------------------
-- PerformEmote returns true when the game refuses the emote. The hook in Quality.lua cannot
-- see it, so the bag counts its own plays.
function ns.Play(item)
    if item.line then
        ns.Say(item.line.text, item.key)
        return
    end
    local perform = C_ChatInfo and C_ChatInfo.PerformEmote or DoEmote
    ns.playing = true
    local refused = perform(item.token)
    ns.playing = false
    if refused then ns.Print(L.EMOTE_REFUSED:format(item.name)) else ns.CountPlay(item) end
end
