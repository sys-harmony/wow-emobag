-- Emobag - Locales: English, used for whatever another language lacks
local ADDON, ns = ...
local L, E = {}, {}
ns.L, ns.E = L, E   -- E: the emotes with a name and an item text of their own

L.ADDON_NAME       = "Emobag"
L.SUMMARY          = "%d emotes, %d of them legendary"

L.CAT_ALL          = "The whole bag"
L.CAT_MINE         = "My own /me"
L.CAT_HELLO        = "Hello there"
L.CAT_TAVERN       = "At the inn"
L.CAT_DRAMA        = "Drama"
L.CAT_SILLY        = "Silly"
L.CAT_WAR          = "To battle"
L.VIEW_ICONS       = "Show icons"
L.VIEW_NAMES       = "Show names"
L.SEARCH_RESULTS   = "Search"
L.EMPTY_MINE       = "Nothing here yet. Write a /me below, then craft it."
L.EMPTY_SEARCH     = "No emote matches."

L.FAVORITES        = "Favorites"
L.FAVORITE_EMPTY   = "Drop an emote here to keep it at hand."
L.FAVORITES_FULL   = "Your 8 favorite slots are taken. Drag an emote onto one of them to replace it."

L.TYPE_EMOTE       = "Emote"
L.TYPE_LINE        = "Homemade"
L.BIND_SHAME       = "Binds when ridiculed"
L.BIND_DRUNK       = "Binds when drunk"
L.BIND_FEELINGS    = "Binds when emotional"
L.PROGRESS         = "Used %d times. %d more to reach: %s"
L.PROGRESS_MAX     = "Used %d times. There is nothing above legendary."
L.QUALITY_UP       = "%s has gained quality: %s!"
L.HINT_CLICK       = "Click: play it"
L.HINT_DRAG        = "Drag: to an action bar or a favorite slot"
L.HINT_DRAG_FAVORITE = "Drag: to an action bar or another slot"
L.HINT_MENU        = "Right-click: more"

L.MENU_PLAY        = "Play"
L.MENU_FAVORITE    = "Add to favorites"
L.MENU_UNFAVORITE  = "Remove from favorites"
L.MENU_EDIT        = "Edit"
L.MENU_DELETE      = "Throw away"
L.DELETE_CONFIRM   = "Throw this /me away?\n\n%s\n\nIts buttons on your bars will stop working."

L.CRAFT_HINT       = "Write your own /me..."
L.CRAFT_SAY        = "Play"
L.CRAFT_MAKE       = "Craft"
L.CRAFT_SAVE       = "Save"
L.CRAFT_ICON       = "Choose an icon"
L.CRAFT_WORDS      = "Words that fill themselves in"
L.WORD_TARGET      = "target"
L.WORD_ZONE        = "zone"
L.WORD_PLACE       = "place"
L.WORD_WEAPON      = "weapon"
L.NOBODY           = "someone"
L.SOMEWHERE        = "somewhere"
L.BARE_HANDS       = "bare hands"
L.STARTER_BEER     = "offers {target} a beer and stares at {place}."
L.STARTER_WEAPON   = "polishes {weapon} until someone notices."

L.MADE             = "%s is in your bag. Drag it to an action bar."
L.MACROS_FULL      = "No room for a new macro. Delete one with /macro, then try again."
L.CHAT_LOCKED      = "The game locks chat during this fight. Try again after it."
L.LINE_GONE        = "This /me is no longer in your bag."
L.EMOTE_REFUSED    = "The game will not play this emote right now: %s."

L.MINIMAP_LEFT     = "Left-click: open the bag"
L.MINIMAP_RIGHT    = "Right-click: options"
L.BIND_FAVORITE    = "Favorite %d"
L.OPT_BAG          = "Open the bag"
L.OPT_OPEN         = "Open"
L.OPT_CLOSE        = "Close the bag after each emote"
L.OPT_CLOSE_TT     = "The bag closes as soon as you play an emote from it."
L.OPT_ANNOUNCE     = "Announce new qualities"
L.OPT_ANNOUNCE_TT  = "A line in your chat when an emote becomes uncommon, rare, epic or legendary. Only you see it."
L.OPT_SOUND        = "Sounds"
L.OPT_SOUND_TT     = "The sounds of the bag and of new qualities."
L.OPT_MINIMAP      = "Minimap button"
L.OPT_MINIMAP_TT   = "Shows the Emobag button on the minimap."
L.HELP_OPEN        = "/emobag: open or close the bag"
L.HELP_ME          = "/emobag me <text>: play a /me once, its {words} filled in"
L.HELP_OPTIONS     = "/emobag options: open the options"
L.HELP_MINIMAP     = "/emobag minimap: hide or show the minimap button"

-- What to type for the emotes the game has no command for: one word, not one of the game's
L.CMD_TOAST       = "/toast"
L.CMD_GOODLUCK    = "/goodluck"
L.CMD_FAIL        = "/fail"
L.CMD_SERIOUS     = "/serious"
L.CMD_STOPATTACK  = "/ceasefire"
L.CMD_STINK       = "/stink"
L.CMD_SHAKE       = "/shake"
L.CMD_MOAN        = "/moan"

-- Hello there
E.WAVE      = { "Wave", "Catches the attention of the wrong person. 40 yd range." }
E.HELLO     = { "Hello", "Starts a conversation you will have to finish." }
E.BOW       = { "Bow", "Increases elegance by 5. You cannot see murlocs coming." }
E.SALUTE    = { "Salute", "Makes you look like a guard. People ask you for directions." }
E.BYE       = { "Goodbye", "Begins a farewell that lasts 20 min." }
E.THANK     = { "Thanks", "Restores 10 faith in strangers." }
E.HUG       = { "Hug", "Roots two players for 5 sec. Plate armor does not help." }
E.KISS      = { "Kiss", "30% chance to charm the target. 70% chance to miss." }
E.FLIRT     = { "Flirt", "Deals embarrassment damage to everyone within 10 yd." }
-- At the inn
E.DANCE     = { "Dance", "Blocks the mailbox until canceled." }
E.CHEER     = { "Cheer", "Increases the noise of the inn by 50." }
E.APPLAUD   = { "Applause", "Rewards a stranger with nothing at all." }
E.LAUGH     = { "Laugh", "Heals your pride. Damages theirs." }
E.DRINK     = { "Drink", "Increases confidence by 20. Reduces everything else." }
E.EAT       = { "Meal", "Must remain seated. The next zone can hear you chew." }
E.SIT       = { "Break", "Grants Tactical Break. The raid is waiting." }
E.SLEEP     = { "Nap", "Lets you go AFK with style." }
E.FLEX      = { "Flex", "Increases perceived strength by 100. Actual strength is unchanged." }
-- Drama
E.CRY       = { "Tears", "Produces fresh tears. No vendor wants them." }
E.ANGRY     = { "Anger", "Generates rage. Only warriors know how to spend it." }
E.BEG       = { "Beg", "Converts dignity into copper coins." }
E.KNEEL     = { "Kneel", "Reduces your height to that of a gnome." }
E.SIGH      = { "Sigh", "Says what the healer is thinking." }
E.SHY       = { "Shyness", "Reduces threat. And conversation." }
E.FACEPALM  = { "Facepalm", "Reacts to the last pull. Unlimited charges." }
E.VIOLIN    = { "Tiny Violin", "Plays the smallest tune for the biggest complaint." }
E.GOLFCLAP  = { "Golf Clap", "Congratulates the target as little as possible." }
-- Silly
E.CHICKEN   = { "Chicken", "Removes all dignity for 10 sec. Cannot be dispelled." }
E.BURP      = { "Burp", "Unleashes a 5 yd cone. Compliments to the cook." }
E.FART      = { "Fart", "Creates a cloud for 8 sec. Blame the hunter's pet." }
E.MOO       = { "Moo", "You speak fluent Taurahe. Tauren disagree." }
E.TRAIN     = { "Train", "Choo choo. There is always one more." }
E.NOSEPICK  = { "Nose Pick", "Requires Mining (1). Nothing rare in there." }
E.LICK      = { "Lick", "Tastes the target. Needs salt." }
E.MOON      = { "Full Moon", "Shows the target your best side." }
E.MEOW      = { "Meow", "Calls every cat within 30 yd. None of them will come." }
-- To battle
E.ROAR      = { "Roar", "Intimidates enemies within 10 yd. Critters only." }
E.CHARGE    = { "Charge!", "Starts the fight before the healer has had a drink." }
E.INCOMING  = { "Incoming!", "Announces the pull you just caused." }
E.FLEE      = { "Flee", "Increases your speed. Leaves the tank behind." }
E.HEALME    = { "Heal Me", "The healer has seen. The healer is choosing." }
E.OOM       = { "Out of Mana", "Shares the healer's problem with the whole group." }
E.RASP      = { "Rude Gesture", "Understood in every language, even by the other faction." }
E.TAUNT     = { "Taunt", "Attracts every monster but the right one." }
E.SURRENDER = { "White Flag", "Ends the fight. The boss may not have been told." }
