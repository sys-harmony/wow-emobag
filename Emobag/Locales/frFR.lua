-- Emobag - Locales: Français
local ADDON, ns = ...
if GetLocale() ~= "frFR" then return end
local L, E = ns.L, ns.E

L.SUMMARY          = "%d emotes, dont %d légendaires"

L.CAT_ALL          = "Tout le sac"
L.CAT_MINE         = "Mes /me"
L.CAT_HELLO        = "Politesses"
L.CAT_TAVERN       = "À l'auberge"
L.CAT_DRAMA        = "Drame"
L.CAT_SILLY        = "Bêtises"
L.CAT_WAR          = "Au combat"
L.VIEW_ICONS       = "Afficher les icônes"
L.VIEW_NAMES       = "Afficher les noms"
L.SEARCH_RESULTS   = "Recherche"
L.EMPTY_MINE       = "Rien pour l'instant. Écris un /me ci-dessous, puis fabrique-le."
L.EMPTY_SEARCH     = "Aucune emote ne correspond."

L.FAVORITES        = "Favoris"
L.FAVORITE_EMPTY   = "Dépose une emote ici pour la garder sous la main."
L.FAVORITES_FULL   = "Tes 8 cases de favoris sont prises. Fais glisser une emote sur l'une d'elles pour la remplacer."

L.TYPE_EMOTE       = "Emote"
L.TYPE_LINE        = "Fait maison"
L.BIND_SHAME       = "Lié quand ridiculisé"
L.BIND_DRUNK       = "Lié quand ivre"
L.BIND_FEELINGS    = "Lié quand ému"
L.PROGRESS         = "Utilisations : %d. Encore %d avant : %s"
L.PROGRESS_MAX     = "Utilisations : %d. Il n'y a rien au-dessus de légendaire."
L.QUALITY_UP       = "%s gagne en qualité : %s !"
L.HINT_CLICK       = "Clic : jouer"
L.HINT_DRAG        = "Glisser : vers une barre d'action ou un favori"
L.HINT_DRAG_FAVORITE = "Glisser : vers une barre d'action ou une autre case"
L.HINT_MENU        = "Clic droit : plus"

L.MENU_PLAY        = "Jouer"
L.MENU_FAVORITE    = "Ajouter aux favoris"
L.MENU_UNFAVORITE  = "Retirer des favoris"
L.MENU_EDIT        = "Modifier"
L.MENU_DELETE      = "Jeter"
L.DELETE_CONFIRM   = "Jeter ce /me ?\n\n%s\n\nSes boutons sur tes barres ne marcheront plus."

L.CRAFT_HINT       = "Écris ton propre /me..."
L.CRAFT_SAY        = "Jouer"
L.CRAFT_MAKE       = "Fabriquer"
L.CRAFT_SAVE       = "Enregistrer"
L.CRAFT_ICON       = "Choisir une icône"
L.CRAFT_WORDS      = "Mots qui se remplissent tout seuls"
L.WORD_TARGET      = "cible"
L.WORD_ZONE        = "zone"
L.WORD_PLACE       = "lieu"
L.WORD_WEAPON      = "arme"
L.NOBODY           = "quelqu'un"
L.SOMEWHERE        = "quelque part"
L.BARE_HANDS       = "mains nues"
L.STARTER_BEER     = "offre une bière à {cible} et contemple le paysage ({lieu})."
L.STARTER_WEAPON   = "astique son arme préférée ({arme}) jusqu'à ce que quelqu'un le remarque."

L.MADE             = "%s est dans ton sac. Fais-le glisser vers une barre d'action."
L.MACROS_FULL      = "Plus de place pour une nouvelle macro. Supprimes-en une avec /macro, puis réessaie."
L.CHAT_LOCKED      = "Le jeu bloque le chat pendant ce combat. Réessaie après."
L.LINE_GONE        = "Ce /me n'est plus dans ton sac."
L.EMOTE_REFUSED    = "Le jeu refuse cette emote pour l'instant : %s."

L.MINIMAP_LEFT     = "Clic gauche : ouvrir le sac"
L.MINIMAP_RIGHT    = "Clic droit : options"
L.BIND_FAVORITE    = "Favori %d"
L.OPT_BAG          = "Ouvrir le sac"
L.OPT_OPEN         = "Ouvrir"
L.OPT_CLOSE        = "Fermer le sac après chaque emote"
L.OPT_CLOSE_TT     = "Le sac se ferme dès que tu joues une emote."
L.OPT_ANNOUNCE     = "Annoncer les nouvelles qualités"
L.OPT_ANNOUNCE_TT  = "Une ligne dans ton chat quand une emote devient inhabituelle, rare, épique ou légendaire. Toi seul la vois."
L.OPT_SOUND        = "Sons"
L.OPT_SOUND_TT     = "Les sons du sac et des nouvelles qualités."
L.OPT_MINIMAP      = "Bouton de la minicarte"
L.OPT_MINIMAP_TT   = "Affiche le bouton d'Emobag sur la minicarte."
L.HELP_OPEN        = "/emobag : ouvrir ou fermer le sac"
L.HELP_ME          = "/emobag me <texte> : jouer un /me une fois, ses {mots} remplis"
L.HELP_OPTIONS     = "/emobag options : ouvrir les options"
L.HELP_MINIMAP     = "/emobag minimap : masquer ou afficher le bouton de la minicarte"

-- What to type for the emotes the game has no command for: one word, not one of the game's
L.CMD_TOAST       = "/trinquer"
L.CMD_GOODLUCK    = "/bonnechance"
L.CMD_FAIL        = "/échec"
L.CMD_SERIOUS     = "/sérieux"
L.CMD_STOPATTACK  = "/cessezlefeu"
L.CMD_STINK       = "/pue"
L.CMD_SHAKE       = "/tortille"
L.CMD_MOAN        = "/gémir"

-- Politesses
E.WAVE      = { "Coucou", "Attire l'attention de la mauvaise personne. Portée : 40 m." }
E.HELLO     = { "Bonjour", "Lance une conversation qu'il faudra finir." }
E.BOW       = { "Révérence", "Augmente l'élégance de 5. Empêche de voir venir les murlocs." }
E.SALUTE    = { "Garde-à-vous", "Vous fait passer pour un garde. On vous demande votre chemin." }
E.BYE       = { "Au revoir", "Lance des adieux d'une durée de 20 min." }
E.THANK     = { "Merci", "Rend 10 points de confiance envers les inconnus." }
E.HUG       = { "Câlin", "Immobilise deux joueurs pendant 5 s. L'armure en plaques n'aide pas." }
E.KISS      = { "Bisou", "30 % de chances de charmer la cible. 70 % de chances de rater." }
E.FLIRT     = { "Drague", "Inflige de la gêne à tout le monde à moins de 10 m." }
-- À l'auberge
E.DANCE     = { "Danse", "Bloque la boîte aux lettres jusqu'à annulation." }
E.CHEER     = { "Acclamation", "Augmente de 50 le bruit de l'auberge." }
E.APPLAUD   = { "Ovation", "Récompense un inconnu avec absolument rien." }
E.LAUGH     = { "Rire", "Soigne votre fierté. Blesse la sienne." }
E.DRINK     = { "Tournée", "Augmente la confiance de 20. Réduit tout le reste." }
E.EAT       = { "Casse-croûte", "Vous devez rester assis. On vous entend mâcher dans la zone voisine." }
E.SIT       = { "Pause", "Confère Pause tactique. Le raid attend." }
E.SLEEP     = { "Sieste", "Permet d'être ABS avec style." }
E.FLEX      = { "Gonflette", "Augmente la force perçue de 100. La force réelle ne bouge pas." }
-- Drame
E.CRY       = { "Larmes", "Produit des larmes fraîches. Aucun marchand n'en veut." }
E.ANGRY     = { "Colère", "Génère de la rage. Seuls les guerriers savent la dépenser." }
E.BEG       = { "Aumône", "Convertit la dignité en pièces de cuivre." }
E.KNEEL     = { "À genoux", "Réduit votre taille à celle d'un gnome." }
E.SIGH      = { "Soupir", "Dit tout haut ce que pense le soigneur." }
E.SHY       = { "Timidité", "Réduit la menace. Et la conversation." }
E.FACEPALM  = { "Consternation", "Réagit au dernier pull. Charges illimitées." }
E.VIOLIN    = { "Petit violon", "Joue le plus petit air pour la plus grosse plainte." }
E.GOLFCLAP  = { "Bravo poli", "Félicite la cible aussi peu que possible." }
-- Bêtises
E.CHICKEN   = { "Poulet", "Retire toute dignité pendant 10 s. Ne peut pas être dissipé." }
E.BURP      = { "Rot", "Libère un cône de 5 m. Compliments au chef." }
E.FART      = { "Pet", "Crée un nuage pendant 8 s. Accusez le familier du chasseur." }
E.MOO       = { "Meuh", "Vous parlez couramment le taurahe. Les taurens ne sont pas d'accord." }
E.TRAIN     = { "Petit train", "Tchou tchou. Il en faut toujours un de plus." }
E.NOSEPICK  = { "Crotte de nez", "Requiert Minage (1). Rien de rare là-dedans." }
E.LICK      = { "Léchouille", "Goûte la cible. Ça manque de sel." }
E.MOON      = { "Pleine lune", "Montre à la cible votre meilleur profil." }
E.MEOW      = { "Miaulement", "Appelle tous les chats à moins de 30 m. Aucun ne viendra." }
-- Au combat
E.ROAR      = { "Rugissement", "Intimide les ennemis à moins de 10 m. Bestioles uniquement." }
E.CHARGE    = { "Chargez !", "Lance le combat avant que le soigneur ait fini de boire." }
E.INCOMING  = { "Ils arrivent !", "Annonce le pull que vous venez de provoquer." }
E.FLEE      = { "Fuite", "Augmente votre vitesse. Laisse le tank derrière." }
E.HEALME    = { "Soignez-moi", "Le soigneur a vu. Le soigneur fait son choix." }
E.OOM       = { "Plus de mana", "Partage le problème du soigneur avec tout le groupe." }
E.RUDE      = { "Geste grossier", "Compris dans toutes les langues, même par l'autre faction." }
E.TAUNT     = { "Provocation", "Attire tous les monstres sauf le bon." }
E.SURRENDER = { "Drapeau blanc", "Met fin au combat. Le boss n'a peut-être pas été prévenu." }
