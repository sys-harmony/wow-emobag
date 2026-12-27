-- Emobag - Locales: Español (España y México)
local ADDON, ns = ...
if GetLocale() ~= "esES" and GetLocale() ~= "esMX" then return end
local L, E = ns.L, ns.E

L.SUMMARY          = "%d gestos, %d de ellos legendarios"

L.CAT_ALL          = "Toda la bolsa"
L.CAT_MINE         = "Mis /me"
L.CAT_HELLO        = "Cortesías"
L.CAT_TAVERN       = "En la posada"
L.CAT_DRAMA        = "Drama"
L.CAT_SILLY        = "Tonterías"
L.CAT_WAR          = "A la batalla"
L.VIEW_ICONS       = "Mostrar iconos"
L.VIEW_NAMES       = "Mostrar nombres"
L.SEARCH_RESULTS   = "Búsqueda"
L.EMPTY_MINE       = "Aún no hay nada. Escribe un /me abajo y fabrícalo."
L.EMPTY_SEARCH     = "Ningún gesto coincide."

L.FAVORITES        = "Favoritos"
L.FAVORITE_EMPTY   = "Suelta un gesto aquí para tenerlo a mano."
L.FAVORITES_FULL   = "Tus 8 casillas de favoritos están ocupadas. Arrastra un gesto sobre una de ellas para sustituirlo."

L.TYPE_EMOTE       = "Gesto"
L.TYPE_LINE        = "Casero"
L.BIND_SHAME       = "Se liga al hacer el ridículo"
L.BIND_DRUNK       = "Se liga al emborracharse"
L.BIND_FEELINGS    = "Se liga al emocionarse"
L.PROGRESS         = "Usos: %d. Faltan %d para: %s"
L.PROGRESS_MAX     = "Usos: %d. No hay nada por encima de legendario."
L.QUALITY_UP       = "%s gana calidad: ¡%s!"
L.HINT_CLICK       = "Clic: usar"
L.HINT_DRAG        = "Arrastrar: a una barra de acción o a favoritos"
L.HINT_DRAG_FAVORITE = "Arrastrar: a una barra de acción o a otra casilla"
L.HINT_MENU        = "Clic derecho: más"

L.MENU_PLAY        = "Usar"
L.MENU_FAVORITE    = "Añadir a favoritos"
L.MENU_UNFAVORITE  = "Quitar de favoritos"
L.MENU_EDIT        = "Editar"
L.MENU_DELETE      = "Tirar"
L.DELETE_CONFIRM   = "¿Tirar este /me?\n\n%s\n\nSus botones en tus barras dejarán de funcionar."

L.CRAFT_HINT       = "Escribe tu propio /me..."
L.CRAFT_SAY        = "Usar"
L.CRAFT_MAKE       = "Fabricar"
L.CRAFT_SAVE       = "Guardar"
L.CRAFT_ICON       = "Elegir un icono"
L.CRAFT_WORDS      = "Palabras que se rellenan solas"
L.WORD_TARGET      = "objetivo"
L.WORD_ZONE        = "zona"
L.WORD_PLACE       = "lugar"
L.WORD_WEAPON      = "arma"
L.NOBODY           = "alguien"
L.SOMEWHERE        = "algún lugar"
L.BARE_HANDS       = "las manos desnudas"
L.STARTER_BEER     = "invita a {objetivo} a una cerveza y contempla el paisaje: {lugar}."
L.STARTER_WEAPON   = "saca brillo a su arma favorita ({arma}) hasta que alguien se fija."

L.MADE             = "%s está en tu bolsa. Arrástralo a una barra de acción."
L.MACROS_FULL      = "No queda sitio para otra macro. Borra una con /macro y vuelve a intentarlo."
L.CHAT_LOCKED      = "El juego bloquea el chat durante este combate. Inténtalo cuando acabe."
L.LINE_GONE        = "Este /me ya no está en tu bolsa."
L.EMOTE_REFUSED    = "El juego no permite este gesto ahora mismo: %s."

L.MINIMAP_LEFT     = "Clic izquierdo: abrir la bolsa"
L.MINIMAP_RIGHT    = "Clic derecho: opciones"
L.BIND_FAVORITE    = "Favorito %d"
L.OPT_BAG          = "Abrir la bolsa"
L.OPT_OPEN         = "Abrir"
L.OPT_CLOSE        = "Cerrar la bolsa tras cada gesto"
L.OPT_CLOSE_TT     = "La bolsa se cierra en cuanto usas un gesto."
L.OPT_ANNOUNCE     = "Anunciar las nuevas calidades"
L.OPT_ANNOUNCE_TT  = "Una línea en tu chat cuando un gesto pasa a ser poco común, raro, épico o legendario. Solo la ves tú."
L.OPT_SOUND        = "Sonidos"
L.OPT_SOUND_TT     = "Los sonidos de la bolsa y de las nuevas calidades."
L.OPT_MINIMAP      = "Botón del minimapa"
L.OPT_MINIMAP_TT   = "Muestra el botón de Emobag en el minimapa."
L.HELP_OPEN        = "/emobag: abrir o cerrar la bolsa"
L.HELP_ME          = "/emobag me <texto>: usar un /me una vez, con sus {palabras} rellenas"
L.HELP_OPTIONS     = "/emobag options: abrir las opciones"
L.HELP_MINIMAP     = "/emobag minimap: ocultar o mostrar el botón del minimapa"

-- What to type for the emotes the game has no command for: one word, not one of the game's
L.CMD_TOAST       = "/brindar"
L.CMD_GOODLUCK    = "/buenasuerte"
L.CMD_FAIL        = "/fracaso"
L.CMD_SERIOUS     = "/serio"
L.CMD_STOPATTACK  = "/altoelfuego"
L.CMD_STINK       = "/peste"
L.CMD_SHAKE       = "/sacudirse"
L.CMD_MOAN        = "/gemir"

-- Cortesías
E.WAVE      = { "Saludo", "Llama la atención de la persona equivocada. Alcance de 40 m." }
E.HELLO     = { "Hola", "Inicia una conversación que tendrás que terminar." }
E.BOW       = { "Reverencia", "Aumenta la elegancia 5 p. Impide ver venir a los múrlocs." }
E.SALUTE    = { "Saludo militar", "Te hace parecer un guardia. Te preguntan por direcciones." }
E.BYE       = { "Despedida", "Inicia una despedida que dura 20 min." }
E.THANK     = { "Gracias", "Restaura 10 p. de fe en los desconocidos." }
E.HUG       = { "Abrazo", "Inmoviliza a dos jugadores durante 5 s. La armadura de placas no ayuda." }
E.KISS      = { "Beso", "30% de probabilidad de embelesar al objetivo. 70% de fallar." }
E.FLIRT     = { "Coqueteo", "Inflige vergüenza ajena a todos en un radio de 10 m." }
-- En la posada
E.DANCE     = { "Baile", "Bloquea el buzón hasta que se cancele." }
E.CHEER     = { "Vítores", "Aumenta 50 p. el ruido de la posada." }
E.APPLAUD   = { "Aplauso", "Recompensa a un desconocido con absolutamente nada." }
E.LAUGH     = { "Risa", "Sana tu orgullo. Daña el suyo." }
E.DRINK     = { "Ronda", "Aumenta la confianza 20 p. Reduce todo lo demás." }
E.EAT       = { "Merienda", "Debes permanecer sentado. Te oyen masticar en la zona de al lado." }
E.SIT       = { "Descanso", "Otorga Pausa táctica. La banda está esperando." }
E.SLEEP     = { "Siesta", "Permite ausentarse con estilo." }
E.FLEX      = { "Músculos", "Aumenta 100 p. la fuerza aparente. La real no cambia." }
-- Drama
E.CRY       = { "Lágrimas", "Produce lágrimas frescas. Ningún vendedor las quiere." }
E.ANGRY     = { "Enfado", "Genera ira. Solo los guerreros saben gastarla." }
E.BEG       = { "Limosna", "Convierte la dignidad en monedas de cobre." }
E.KNEEL     = { "De rodillas", "Reduce tu altura a la de un gnomo." }
E.SIGH      = { "Suspiro", "Dice en voz alta lo que piensa el sanador." }
E.SHY       = { "Timidez", "Reduce la amenaza. Y la conversación." }
E.FACEPALM  = { "Mano a la cara", "Reacciona al último pull. Cargas ilimitadas." }
E.VIOLIN    = { "Violín diminuto", "Toca la melodía más pequeña para la queja más grande." }
E.GOLFCLAP  = { "Aplauso cortés", "Felicita al objetivo lo menos posible." }
-- Tonterías
E.CHICKEN   = { "Gallina", "Elimina toda la dignidad durante 10 s. No se puede disipar." }
E.BURP      = { "Eructo", "Libera un cono de 5 m. Felicitaciones a la cocina." }
E.FART      = { "Pedo", "Crea una nube durante 8 s. Échale la culpa a la mascota del cazador." }
E.MOO       = { "Mu", "Hablas taurahe con fluidez. Los tauren no están de acuerdo." }
E.TRAIN     = { "Trenecito", "Chu, chu. Siempre cabe uno más." }
E.NOSEPICK  = { "Hurgarse la nariz", "Requiere Minería (1). No hay nada raro ahí dentro." }
E.LICK      = { "Lametón", "Prueba al objetivo. Le falta sal." }
E.MOON      = { "Luna llena", "Muestra al objetivo tu mejor perfil." }
E.MEOW      = { "Maullido", "Llama a todos los gatos a menos de 30 m. No vendrá ninguno." }
-- A la batalla
E.ROAR      = { "Rugido", "Intimida a los enemigos en un radio de 10 m. Solo alimañas." }
E.CHARGE    = { "¡A la carga!", "Empieza el combate antes de que el sanador acabe de beber." }
E.INCOMING  = { "¡Ya vienen!", "Anuncia el pull que acabas de provocar." }
E.FLEE      = { "Huida", "Aumenta tu velocidad. Deja atrás al tanque." }
E.HEALME    = { "Curadme", "El sanador lo ha visto. El sanador está eligiendo." }
E.OOM       = { "Sin maná", "Comparte el problema del sanador con todo el grupo." }
E.RASP      = { "Gesto grosero", "Se entiende en todos los idiomas, incluso en la otra facción." }
E.TAUNT     = { "Provocación", "Atrae a todos los monstruos menos al correcto." }
E.SURRENDER = { "Bandera blanca", "Pone fin al combate. Quizá el jefe no esté enterado." }
