-- Emobag - Locales: Português (Brasil)
local ADDON, ns = ...
if GetLocale() ~= "ptBR" and GetLocale() ~= "ptPT" then return end
local L, E = ns.L, ns.E

L.SUMMARY          = "%d emotes, %d deles lendários"

L.CAT_ALL          = "A bolsa inteira"
L.CAT_MINE         = "Meus /me"
L.CAT_HELLO        = "Gentilezas"
L.CAT_TAVERN       = "Na estalagem"
L.CAT_DRAMA        = "Drama"
L.CAT_SILLY        = "Bobagens"
L.CAT_WAR          = "Para a batalha"
L.VIEW_ICONS       = "Mostrar ícones"
L.VIEW_NAMES       = "Mostrar nomes"
L.SEARCH_RESULTS   = "Busca"
L.EMPTY_MINE       = "Nada por aqui ainda. Escreva um /me abaixo e crie-o."
L.EMPTY_SEARCH     = "Nenhum emote encontrado."

L.FAVORITES        = "Favoritos"
L.FAVORITE_EMPTY   = "Solte um emote aqui para tê-lo sempre à mão."
L.FAVORITES_FULL   = "Seus 8 espaços de favoritos estão ocupados. Arraste um emote sobre um deles para substituí-lo."

L.TYPE_EMOTE       = "Emote"
L.TYPE_LINE        = "Feito em casa"
L.BIND_SHAME       = "Vincula-se ao passar vergonha"
L.BIND_DRUNK       = "Vincula-se ao ficar bêbado"
L.BIND_FEELINGS    = "Vincula-se ao se emocionar"
L.PROGRESS         = "Usos: %d. Faltam %d para: %s"
L.PROGRESS_MAX     = "Usos: %d. Não há nada acima de lendário."
L.QUALITY_UP       = "%s subiu de qualidade: %s!"
L.HINT_CLICK       = "Clique: usar"
L.HINT_DRAG        = "Arrastar: para uma barra de ação ou para os favoritos"
L.HINT_DRAG_FAVORITE = "Arrastar: para uma barra de ação ou outro espaço"
L.HINT_MENU        = "Clique direito: mais"

L.MENU_PLAY        = "Usar"
L.MENU_FAVORITE    = "Adicionar aos favoritos"
L.MENU_UNFAVORITE  = "Remover dos favoritos"
L.MENU_EDIT        = "Editar"
L.MENU_DELETE      = "Jogar fora"
L.DELETE_CONFIRM   = "Jogar fora este /me?\n\n%s\n\nOs botões dele nas suas barras vão parar de funcionar."

L.CRAFT_HINT       = "Escreva seu próprio /me..."
L.CRAFT_SAY        = "Usar"
L.CRAFT_MAKE       = "Criar"
L.CRAFT_SAVE       = "Salvar"
L.CRAFT_ICON       = "Escolher um ícone"
L.CRAFT_WORDS      = "Palavras que se preenchem sozinhas"
L.WORD_TARGET      = "alvo"
L.WORD_ZONE        = "zona"
L.WORD_PLACE       = "lugar"
L.WORD_WEAPON      = "arma"
L.NOBODY           = "alguém"
L.SOMEWHERE        = "algum lugar"
L.BARE_HANDS       = "as próprias mãos"
L.STARTER_BEER     = "oferece uma cerveja a {alvo} e contempla a paisagem: {lugar}."
L.STARTER_WEAPON   = "lustra sua arma favorita ({arma}) até alguém reparar."

L.MADE             = "%s está na sua bolsa. Arraste para uma barra de ação."
L.MACROS_FULL      = "Não há espaço para uma nova macro. Apague uma com /macro e tente de novo."
L.CHAT_LOCKED      = "O jogo bloqueia o bate-papo durante esta luta. Tente de novo depois."
L.LINE_GONE        = "Este /me não está mais na sua bolsa."
L.EMOTE_REFUSED    = "O jogo não permite este emote no momento: %s."

L.MINIMAP_LEFT     = "Clique esquerdo: abrir a bolsa"
L.MINIMAP_RIGHT    = "Clique direito: opções"
L.BIND_FAVORITE    = "Favorito %d"
L.OPT_BAG          = "Abrir a bolsa"
L.OPT_OPEN         = "Abrir"
L.OPT_CLOSE        = "Fechar a bolsa após cada emote"
L.OPT_CLOSE_TT     = "A bolsa se fecha assim que você usa um emote."
L.OPT_ANNOUNCE     = "Anunciar novas qualidades"
L.OPT_ANNOUNCE_TT  = "Uma linha no seu bate-papo quando um emote se torna incomum, raro, épico ou lendário. Só você vê."
L.OPT_SOUND        = "Sons"
L.OPT_SOUND_TT     = "Os sons da bolsa e das novas qualidades."
L.OPT_MINIMAP      = "Botão do minimapa"
L.OPT_MINIMAP_TT   = "Mostra o botão do Emobag no minimapa."
L.HELP_OPEN        = "/emobag: abrir ou fechar a bolsa"
L.HELP_ME          = "/emobag me <texto>: usar um /me uma vez, com as {palavras} preenchidas"
L.HELP_OPTIONS     = "/emobag options: abrir as opções"
L.HELP_MINIMAP     = "/emobag minimap: ocultar ou mostrar o botão do minimapa"

-- What to type for the emotes the game has no command for: one word, not one of the game's
L.CMD_TOAST       = "/brinde"
L.CMD_GOODLUCK    = "/boasorte"
L.CMD_FAIL        = "/fracasso"
L.CMD_SERIOUS     = "/sério"
L.CMD_STOPATTACK  = "/cessarfogo"
L.CMD_STINK       = "/feder"
L.CMD_SHAKE       = "/rebolar"
L.CMD_MOAN        = "/gemido"

-- Gentilezas
E.WAVE      = { "Aceno", "Chama a atenção da pessoa errada. Alcance de 40 m." }
E.HELLO     = { "Olá", "Inicia uma conversa que você terá de terminar." }
E.BOW       = { "Reverência", "Aumenta a elegância em 5. Impede de ver os murlocs chegando." }
E.SALUTE    = { "Continência", "Faz você parecer um guarda. Todos lhe pedem informações." }
E.BYE       = { "Despedida", "Inicia uma despedida que dura 20 min." }
E.THANK     = { "Obrigado", "Restaura 10 de fé em estranhos." }
E.HUG       = { "Abraço", "Imobiliza dois jogadores por 5 s. Armadura de placas não ajuda." }
E.KISS      = { "Beijo", "30% de chance de encantar o alvo. 70% de chance de errar." }
E.FLIRT     = { "Paquera", "Causa vergonha alheia a todos num raio de 10 m." }
-- Na estalagem
E.DANCE     = { "Dança", "Bloqueia a caixa de correio até ser cancelada." }
E.CHEER     = { "Viva", "Aumenta em 50 o barulho da estalagem." }
E.APPLAUD   = { "Aplauso", "Recompensa um estranho com absolutamente nada." }
E.LAUGH     = { "Risada", "Cura o seu orgulho. Fere o dos outros." }
E.DRINK     = { "Rodada", "Aumenta a confiança em 20. Reduz todo o resto." }
E.EAT       = { "Lanche", "É preciso ficar sentado. Dá para ouvir você mastigar na zona vizinha." }
E.SIT       = { "Pausa", "Concede Pausa Tática. A raide está esperando." }
E.SLEEP     = { "Soneca", "Permite ficar ausente com estilo." }
E.FLEX      = { "Muque", "Aumenta em 100 a força aparente. A real não muda." }
-- Drama
E.CRY       = { "Lágrimas", "Produz lágrimas frescas. Nenhum comerciante as quer." }
E.ANGRY     = { "Raiva", "Gera raiva. Só os guerreiros sabem gastá-la." }
E.BEG       = { "Esmola", "Converte dignidade em moedas de cobre." }
E.KNEEL     = { "De joelhos", "Reduz sua altura à de um gnomo." }
E.SIGH      = { "Suspiro", "Diz em voz alta o que o curador está pensando." }
E.SHY       = { "Timidez", "Reduz a ameaça. E a conversa." }
E.FACEPALM  = { "Mão na testa", "Reage ao último pull. Cargas ilimitadas." }
E.VIOLIN    = { "Violino minúsculo", "Toca a menor melodia para a maior reclamação." }
E.GOLFCLAP  = { "Aplauso educado", "Parabeniza o alvo o mínimo possível." }
-- Bobagens
E.CHICKEN   = { "Galinha", "Remove toda a dignidade por 10 s. Não pode ser dissipado." }
E.BURP      = { "Arroto", "Libera um cone de 5 m. Parabéns ao cozinheiro." }
E.FART      = { "Pum", "Cria uma nuvem por 8 s. Ponha a culpa no ajudante do caçador." }
E.MOO       = { "Muu", "Você fala taurahe fluentemente. Os taurens discordam." }
E.TRAIN     = { "Trenzinho", "Piuí, tchu tchu. Sempre cabe mais um." }
E.NOSEPICK  = { "Dedo no nariz", "Requer Mineração (1). Nada raro lá dentro." }
E.LICK      = { "Lambida", "Prova o alvo. Falta sal." }
E.MOON      = { "Lua cheia", "Mostra ao alvo o seu melhor ângulo." }
E.MEOW      = { "Miado", "Chama todos os gatos num raio de 30 m. Nenhum virá." }
-- Para a batalha
E.ROAR      = { "Rugido", "Intimida inimigos num raio de 10 m. Só bichinhos." }
E.CHARGE    = { "Atacar!", "Começa a luta antes de o curador terminar de beber." }
E.INCOMING  = { "Lá vêm eles!", "Anuncia o pull que você acabou de causar." }
E.FLEE      = { "Fuga", "Aumenta a sua velocidade. Deixa o tanque para trás." }
E.HEALME    = { "Me cura", "O curador viu. O curador está escolhendo." }
E.OOM       = { "Sem mana", "Divide o problema do curador com o grupo todo." }
E.RUDE      = { "Gesto obsceno", "Compreendido em todas as línguas, até pela outra facção." }
E.TAUNT     = { "Provocação", "Atrai todos os monstros, menos o certo." }
E.SURRENDER = { "Bandeira branca", "Encerra a luta. Talvez o chefe não tenha sido avisado." }
