-- Emobag - Locales: Italiano
local ADDON, ns = ...
if GetLocale() ~= "itIT" then return end
local L, E = ns.L, ns.E

L.SUMMARY          = "%d emote, di cui %d leggendarie"

L.CAT_ALL          = "Tutta la borsa"
L.CAT_MINE         = "I miei /me"
L.CAT_HELLO        = "Convenevoli"
L.CAT_TAVERN       = "Alla locanda"
L.CAT_DRAMA        = "Dramma"
L.CAT_SILLY        = "Sciocchezze"
L.CAT_WAR          = "In battaglia"
L.VIEW_ICONS       = "Mostra le icone"
L.VIEW_NAMES       = "Mostra i nomi"
L.SEARCH_RESULTS   = "Ricerca"
L.EMPTY_MINE       = "Ancora niente. Scrivi un /me qui sotto, poi crealo."
L.EMPTY_SEARCH     = "Nessuna emote corrisponde."

L.FAVORITES        = "Preferiti"
L.FAVORITE_EMPTY   = "Trascina qui un'emote per averla sempre a portata di mano."
L.FAVORITES_FULL   = "Le tue 8 caselle dei preferiti sono occupate. Trascina un'emote su una di esse per sostituirla."

L.TYPE_EMOTE       = "Emote"
L.TYPE_LINE        = "Fatto in casa"
L.BIND_SHAME       = "Si vincola facendo una figuraccia"
L.BIND_DRUNK       = "Si vincola da ubriachi"
L.BIND_FEELINGS    = "Si vincola quando ci si commuove"
L.PROGRESS         = "Usi: %d. Ancora %d per arrivare a: %s"
L.PROGRESS_MAX     = "Usi: %d. Non c'è niente oltre leggendario."
L.QUALITY_UP       = "%s sale di qualità: %s!"
L.HINT_CLICK       = "Clic: usa"
L.HINT_DRAG        = "Trascina: su una barra delle azioni o tra i preferiti"
L.HINT_DRAG_FAVORITE = "Trascina: su una barra delle azioni o un'altra casella"
L.HINT_MENU        = "Clic destro: altro"

L.MENU_PLAY        = "Usa"
L.MENU_FAVORITE    = "Aggiungi ai preferiti"
L.MENU_UNFAVORITE  = "Togli dai preferiti"
L.MENU_EDIT        = "Modifica"
L.MENU_DELETE      = "Butta via"
L.DELETE_CONFIRM   = "Buttare via questo /me?\n\n%s\n\nI suoi pulsanti sulle tue barre smetteranno di funzionare."

L.CRAFT_HINT       = "Scrivi il tuo /me..."
L.CRAFT_SAY        = "Usa"
L.CRAFT_MAKE       = "Crea"
L.CRAFT_SAVE       = "Salva"
L.CRAFT_ICON       = "Scegli un'icona"
L.CRAFT_WORDS      = "Parole che si riempiono da sole"
L.WORD_TARGET      = "bersaglio"
L.WORD_ZONE        = "zona"
L.WORD_PLACE       = "luogo"
L.WORD_WEAPON      = "arma"
L.NOBODY           = "qualcuno"
L.SOMEWHERE        = "da qualche parte"
L.BARE_HANDS       = "mani nude"
L.STARTER_BEER     = "offre una birra a {bersaglio} e contempla il panorama: {luogo}."
L.STARTER_WEAPON   = "lucida la sua arma preferita ({arma}) finché qualcuno non se ne accorge."

L.MADE             = "%s è nella tua borsa. Trascinalo su una barra delle azioni."
L.MACROS_FULL      = "Non c'è posto per una nuova macro. Eliminane una con /macro, poi riprova."
L.CHAT_LOCKED      = "Il gioco blocca la chat durante questo combattimento. Riprova dopo."
L.LINE_GONE        = "Questo /me non è più nella tua borsa."
L.EMOTE_REFUSED    = "Il gioco non permette questa emote in questo momento: %s."

L.MINIMAP_LEFT     = "Clic sinistro: apri la borsa"
L.MINIMAP_RIGHT    = "Clic destro: opzioni"
L.BIND_FAVORITE    = "Preferito %d"
L.OPT_BAG          = "Apri la borsa"
L.OPT_OPEN         = "Apri"
L.OPT_CLOSE        = "Chiudi la borsa dopo ogni emote"
L.OPT_CLOSE_TT     = "La borsa si chiude appena usi un'emote."
L.OPT_ANNOUNCE     = "Annuncia le nuove qualità"
L.OPT_ANNOUNCE_TT  = "Una riga nella tua chat quando un'emote diventa non comune, rara, epica o leggendaria. La vedi solo tu."
L.OPT_SOUND        = "Suoni"
L.OPT_SOUND_TT     = "I suoni della borsa e delle nuove qualità."
L.OPT_MINIMAP      = "Pulsante della minimappa"
L.OPT_MINIMAP_TT   = "Mostra il pulsante di Emobag sulla minimappa."
L.HELP_OPEN        = "/emobag: apri o chiudi la borsa"
L.HELP_ME          = "/emobag me <testo>: usa un /me una volta, con le sue {parole} riempite"
L.HELP_OPTIONS     = "/emobag options: apri le opzioni"
L.HELP_MINIMAP     = "/emobag minimap: nascondi o mostra il pulsante della minimappa"

-- What to type for the emotes the game has no command for: one word, not one of the game's
L.CMD_TOAST       = "/brindare"
L.CMD_GOODLUCK    = "/buonafortuna"
L.CMD_FAIL        = "/fallito"
L.CMD_SERIOUS     = "/serio"
L.CMD_STOPATTACK  = "/cessateilfuoco"
L.CMD_STINK       = "/puzzare"
L.CMD_SHAKE       = "/sculettare"
L.CMD_MOAN        = "/gemere"

-- Convenevoli
E.WAVE      = { "Saluto", "Attira l'attenzione della persona sbagliata. Raggio di 40 m." }
E.HELLO     = { "Ciao", "Inizia una conversazione che dovrai finire." }
E.BOW       = { "Inchino", "Aumenta l'eleganza di 5. Impedisce di vedere arrivare i murloc." }
E.SALUTE    = { "Saluto militare", "Ti fa sembrare una guardia. Tutti ti chiedono indicazioni." }
E.BYE       = { "Addio", "Dà inizio a un addio che dura 20 min." }
E.THANK     = { "Grazie", "Rigenera 10 punti di fiducia negli sconosciuti." }
E.HUG       = { "Abbraccio", "Immobilizza due giocatori per 5 s. L'armatura a piastre non aiuta." }
E.KISS      = { "Bacio", "30% di probabilità di ammaliare il bersaglio. 70% di mancarlo." }
E.FLIRT     = { "Corteggiamento", "Infligge imbarazzo a tutti entro 10 m." }
-- Alla locanda
E.DANCE     = { "Ballo", "Blocca la cassetta della posta finché non viene annullato." }
E.CHEER     = { "Esultanza", "Aumenta di 50 il rumore della locanda." }
E.APPLAUD   = { "Applauso", "Ricompensa uno sconosciuto con assolutamente niente." }
E.LAUGH     = { "Risata", "Cura il tuo orgoglio. Ferisce il suo." }
E.DRINK     = { "Bevuta", "Aumenta la sicurezza di 20. Riduce tutto il resto." }
E.EAT       = { "Spuntino", "Bisogna restare seduti. Ti sentono masticare nella zona accanto." }
E.SIT       = { "Pausa", "Conferisce Pausa tattica. L'incursione aspetta." }
E.SLEEP     = { "Pisolino", "Permette di assentarsi con stile." }
E.FLEX      = { "Bicipiti", "Aumenta di 100 la forza apparente. Quella vera non cambia." }
-- Dramma
E.CRY       = { "Lacrime", "Produce lacrime fresche. Nessun mercante le vuole." }
E.ANGRY     = { "Rabbia", "Genera rabbia. Solo i guerrieri sanno come spenderla." }
E.BEG       = { "Elemosina", "Converte la dignità in monete di rame." }
E.KNEEL     = { "In ginocchio", "Riduce la tua altezza a quella di uno gnomo." }
E.SIGH      = { "Sospiro", "Dice ad alta voce quello che pensa il guaritore." }
E.SHY       = { "Timidezza", "Riduce la minaccia. E la conversazione." }
E.FACEPALM  = { "Mano in faccia", "Reagisce all'ultimo pull. Cariche illimitate." }
E.VIOLIN    = { "Violino minuscolo", "Suona la melodia più piccola per la lamentela più grande." }
E.GOLFCLAP  = { "Applauso educato", "Si congratula con il bersaglio il meno possibile." }
-- Sciocchezze
E.CHICKEN   = { "Pollo", "Rimuove ogni dignità per 10 s. Non può essere dissolto." }
E.BURP      = { "Rutto", "Libera un cono di 5 m. Complimenti al cuoco." }
E.FART      = { "Peto", "Crea una nube per 8 s. Dai la colpa al famiglio del cacciatore." }
E.MOO       = { "Muu", "Parli taurahe correntemente. I tauren non sono d'accordo." }
E.TRAIN     = { "Trenino", "Ciuf ciuf. C'è sempre posto per un altro." }
E.NOSEPICK  = { "Dito nel naso", "Richiede Estrazione (1). Niente di raro là dentro." }
E.LICK      = { "Leccata", "Assaggia il bersaglio. Manca di sale." }
E.MOON      = { "Luna piena", "Mostra al bersaglio il tuo lato migliore." }
E.MEOW      = { "Miagolio", "Chiama tutti i gatti entro 30 m. Non ne verrà nessuno." }
-- In battaglia
E.ROAR      = { "Ruggito", "Intimidisce i nemici entro 10 m. Solo animaletti." }
E.CHARGE    = { "Carica!", "Inizia lo scontro prima che il guaritore abbia finito di bere." }
E.INCOMING  = { "Arrivano!", "Annuncia il pull che hai appena causato." }
E.FLEE      = { "Fuga", "Aumenta la tua velocità. Lascia indietro il difensore." }
E.HEALME    = { "Curatemi", "Il guaritore ha visto. Il guaritore sta scegliendo." }
E.OOM       = { "Mana finito", "Condivide il problema del guaritore con tutto il gruppo." }
E.RASP      = { "Gestaccio", "Si capisce in tutte le lingue, anche nell'altra fazione." }
E.TAUNT     = { "Provocazione", "Attira tutti i mostri tranne quello giusto." }
E.SURRENDER = { "Bandiera bianca", "Mette fine allo scontro. Forse il boss non è stato avvisato." }
