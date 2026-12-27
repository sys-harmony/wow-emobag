-- Emobag - Locales: Deutsch
local ADDON, ns = ...
if GetLocale() ~= "deDE" then return end
local L, E = ns.L, ns.E

L.SUMMARY          = "%d Emotes, davon %d legendär"

L.CAT_ALL          = "Die ganze Tasche"
L.CAT_MINE         = "Meine /me"
L.CAT_HELLO        = "Höflichkeiten"
L.CAT_TAVERN       = "Im Gasthaus"
L.CAT_DRAMA        = "Drama"
L.CAT_SILLY        = "Blödsinn"
L.CAT_WAR          = "In die Schlacht"
L.VIEW_ICONS       = "Symbole anzeigen"
L.VIEW_NAMES       = "Namen anzeigen"
L.SEARCH_RESULTS   = "Suche"
L.EMPTY_MINE       = "Noch nichts da. Schreib unten ein /me und stell es her."
L.EMPTY_SEARCH     = "Kein passendes Emote."

L.FAVORITES        = "Favoriten"
L.FAVORITE_EMPTY   = "Zieh ein Emote hierher, um es griffbereit zu haben."
L.FAVORITES_FULL   = "Deine 8 Favoritenplätze sind belegt. Zieh ein Emote auf einen davon, um ihn zu ersetzen."

L.TYPE_EMOTE       = "Emote"
L.TYPE_LINE        = "Hausgemacht"
L.BIND_SHAME       = "Wird beim Blamieren gebunden"
L.BIND_DRUNK       = "Wird beim Trinken gebunden"
L.BIND_FEELINGS    = "Wird bei Rührung gebunden"
L.PROGRESS         = "%d-mal benutzt. Noch %d bis: %s"
L.PROGRESS_MAX     = "%d-mal benutzt. Über legendär gibt es nichts mehr."
L.QUALITY_UP       = "%s steigt in der Qualität: %s!"
L.HINT_CLICK       = "Klick: ausführen"
L.HINT_DRAG        = "Ziehen: auf eine Aktionsleiste oder zu den Favoriten"
L.HINT_DRAG_FAVORITE = "Ziehen: auf eine Aktionsleiste oder einen anderen Platz"
L.HINT_MENU        = "Rechtsklick: mehr"

L.MENU_PLAY        = "Ausführen"
L.MENU_FAVORITE    = "Zu den Favoriten"
L.MENU_UNFAVORITE  = "Aus den Favoriten entfernen"
L.MENU_EDIT        = "Bearbeiten"
L.MENU_DELETE      = "Wegwerfen"
L.DELETE_CONFIRM   = "Dieses /me wegwerfen?\n\n%s\n\nSeine Tasten auf deinen Leisten funktionieren dann nicht mehr."

L.CRAFT_HINT       = "Schreib dein eigenes /me..."
L.CRAFT_SAY        = "Ausführen"
L.CRAFT_MAKE       = "Herstellen"
L.CRAFT_SAVE       = "Speichern"
L.CRAFT_ICON       = "Symbol auswählen"
L.CRAFT_WORDS      = "Wörter, die sich selbst ausfüllen"
L.WORD_TARGET      = "ziel"
L.WORD_ZONE        = "zone"
L.WORD_PLACE       = "ort"
L.WORD_WEAPON      = "waffe"
L.NOBODY           = "irgendwem"
L.SOMEWHERE        = "irgendwo"
L.BARE_HANDS       = "bloße Hände"
L.STARTER_BEER     = "spendiert {ziel} ein Bier und genießt die Aussicht ({ort})."
L.STARTER_WEAPON   = "poliert die Lieblingswaffe ({waffe}), bis es jemand bemerkt."

L.MADE             = "%s liegt in deiner Tasche. Zieh es auf eine Aktionsleiste."
L.MACROS_FULL      = "Kein Platz für ein neues Makro. Lösche eines mit /macro und versuch es noch einmal."
L.CHAT_LOCKED      = "Das Spiel sperrt den Chat während dieses Kampfes. Versuch es danach noch einmal."
L.LINE_GONE        = "Dieses /me ist nicht mehr in deiner Tasche."
L.EMOTE_REFUSED    = "Das Spiel lässt dieses Emote gerade nicht zu: %s."

L.MINIMAP_LEFT     = "Linksklick: Tasche öffnen"
L.MINIMAP_RIGHT    = "Rechtsklick: Optionen"
L.BIND_FAVORITE    = "Favorit %d"
L.OPT_BAG          = "Tasche öffnen"
L.OPT_OPEN         = "Öffnen"
L.OPT_CLOSE        = "Tasche nach jedem Emote schließen"
L.OPT_CLOSE_TT     = "Die Tasche schließt sich, sobald du ein Emote daraus benutzt."
L.OPT_ANNOUNCE     = "Neue Qualitäten ankündigen"
L.OPT_ANNOUNCE_TT  = "Eine Zeile in deinem Chat, wenn ein Emote ungewöhnlich, selten, episch oder legendär wird. Nur du siehst sie."
L.OPT_SOUND        = "Töne"
L.OPT_SOUND_TT     = "Die Töne der Tasche und neuer Qualitäten."
L.OPT_MINIMAP      = "Minikartensymbol"
L.OPT_MINIMAP_TT   = "Zeigt das Symbol von Emobag an der Minikarte."
L.HELP_OPEN        = "/emobag: Tasche öffnen oder schließen"
L.HELP_ME          = "/emobag me <Text>: ein /me einmal ausführen, mit ausgefüllten {Wörtern}"
L.HELP_OPTIONS     = "/emobag options: Optionen öffnen"
L.HELP_MINIMAP     = "/emobag minimap: Minikartensymbol aus- oder einblenden"

-- What to type for the emotes the game has no command for: one word, not one of the game's
L.CMD_TOAST       = "/anstoßen"
L.CMD_GOODLUCK    = "/vielglück"
L.CMD_FAIL        = "/versagt"
L.CMD_SERIOUS     = "/ernst"
L.CMD_STOPATTACK  = "/feuerpause"
L.CMD_STINK       = "/stinken"
L.CMD_SHAKE       = "/wackeln"
L.CMD_MOAN        = "/stöhn"

-- Höflichkeiten
E.WAVE      = { "Winken", "Erregt die Aufmerksamkeit der falschen Person. 40 Meter Reichweite." }
E.HELLO     = { "Hallo", "Beginnt ein Gespräch, das Ihr auch beenden müsst." }
E.BOW       = { "Verbeugung", "Erhöht die Eleganz um 5. Ihr seht keine Murlocs mehr kommen." }
E.SALUTE    = { "Salutieren", "Lässt Euch wie eine Wache aussehen. Man fragt Euch nach dem Weg." }
E.BYE       = { "Abschied", "Leitet einen Abschied ein, der 20 Min. dauert." }
E.THANK     = { "Danke", "Stellt 10 Vertrauen in Fremde wieder her." }
E.HUG       = { "Umarmung", "Hält zwei Spieler 5 Sek. lang fest. Plattenrüstung hilft nicht." }
E.KISS      = { "Kuss", "30% Chance, das Ziel zu bezaubern. 70% Chance zu verfehlen." }
E.FLIRT     = { "Flirt", "Fügt allen im Umkreis von 10 Metern Fremdscham zu." }
-- Im Gasthaus
E.DANCE     = { "Tanz", "Blockiert den Briefkasten bis zum Abbruch." }
E.CHEER     = { "Jubel", "Erhöht den Lärm im Gasthaus um 50." }
E.APPLAUD   = { "Applaus", "Belohnt einen Fremden mit rein gar nichts." }
E.LAUGH     = { "Lachen", "Heilt Euren Stolz. Verletzt den der anderen." }
E.DRINK     = { "Umtrunk", "Erhöht das Selbstvertrauen um 20. Verringert alles andere." }
E.EAT       = { "Mahlzeit", "Ihr müsst sitzen bleiben. Man hört Euch bis ins Nachbargebiet kauen." }
E.SIT       = { "Pause", "Gewährt Taktische Pause. Der Schlachtzug wartet." }
E.SLEEP     = { "Nickerchen", "Ermöglicht es, mit Stil AFK zu gehen." }
E.FLEX      = { "Muskelspiel", "Erhöht die gefühlte Stärke um 100. Die echte bleibt gleich." }
-- Drama
E.CRY       = { "Tränen", "Erzeugt frische Tränen. Kein Händler will sie haben." }
E.ANGRY     = { "Wut", "Erzeugt Wut. Nur Krieger wissen etwas damit anzufangen." }
E.BEG       = { "Betteln", "Wandelt Würde in Kupfermünzen um." }
E.KNEEL     = { "Kniefall", "Verringert Eure Größe auf die eines Gnoms." }
E.SIGH      = { "Seufzer", "Spricht aus, was der Heiler denkt." }
E.SHY       = { "Schüchternheit", "Verringert die Bedrohung. Und das Gespräch." }
E.FACEPALM  = { "Hand vors Gesicht", "Reaktion auf den letzten Pull. Unbegrenzte Aufladungen." }
E.VIOLIN    = { "Winzige Geige", "Spielt das kleinste Lied zur größten Beschwerde." }
E.GOLFCLAP  = { "Höflicher Applaus", "Gratuliert dem Ziel so wenig wie möglich." }
-- Blödsinn
E.CHICKEN   = { "Huhn", "Entfernt 10 Sek. lang jede Würde. Kann nicht gebannt werden." }
E.BURP      = { "Rülpser", "Entfesselt einen Kegel von 5 Metern. Lob an die Küche." }
E.FART      = { "Furz", "Erzeugt 8 Sek. lang eine Wolke. Schuld ist das Tier des Jägers." }
E.MOO       = { "Muh", "Ihr sprecht fließend Taurahe. Die Tauren sehen das anders." }
E.TRAIN     = { "Eisenbahn", "Tschu tschu. Einer geht immer noch." }
E.NOSEPICK  = { "Nasebohren", "Benötigt Bergbau (1). Nichts Seltenes zu finden." }
E.LICK      = { "Schlecken", "Kostet das Ziel. Da fehlt Salz." }
E.MOON      = { "Vollmond", "Zeigt dem Ziel Eure Schokoladenseite." }
E.MEOW      = { "Miauen", "Ruft alle Katzen im Umkreis von 30 m. Keine wird kommen." }
-- In die Schlacht
E.ROAR      = { "Gebrüll", "Schüchtert Feinde im Umkreis von 10 Metern ein. Nur Kleintiere." }
E.CHARGE    = { "Angriff!", "Beginnt den Kampf, bevor der Heiler ausgetrunken hat." }
E.INCOMING  = { "Sie kommen!", "Verkündet den Pull, den Ihr gerade verursacht habt." }
E.FLEE      = { "Flucht", "Erhöht Euer Tempo. Lässt den Tank zurück." }
E.HEALME    = { "Heilt mich", "Der Heiler hat es gesehen. Der Heiler wählt aus." }
E.OOM       = { "Kein Mana", "Teilt das Problem des Heilers mit der ganzen Gruppe." }
E.RASP      = { "Unflätige Geste", "Wird in jeder Sprache verstanden, sogar von der anderen Fraktion." }
E.TAUNT     = { "Spott", "Lockt jedes Monster an, nur nicht das richtige." }
E.SURRENDER = { "Weiße Fahne", "Beendet den Kampf. Der Boss weiß womöglich nichts davon." }
