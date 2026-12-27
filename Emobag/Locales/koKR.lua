-- Emobag - Locales: 한국어
local ADDON, ns = ...
if GetLocale() ~= "koKR" then return end
local L, E = ns.L, ns.E

L.SUMMARY          = "감정 표현 %d개, 그중 전설 %d개"

L.CAT_ALL          = "가방 전체"
L.CAT_MINE         = "나만의 /me"
L.CAT_HELLO        = "인사"
L.CAT_TAVERN       = "여관에서"
L.CAT_DRAMA        = "드라마"
L.CAT_SILLY        = "장난"
L.CAT_WAR          = "전투"
L.VIEW_ICONS       = "아이콘으로 보기"
L.VIEW_NAMES       = "이름으로 보기"
L.SEARCH_RESULTS   = "검색"
L.EMPTY_MINE       = "아직 비어 있습니다. 아래에 /me를 쓰고 제작해 보세요."
L.EMPTY_SEARCH     = "일치하는 감정 표현이 없습니다."

L.FAVORITES        = "즐겨찾기"
L.FAVORITE_EMPTY   = "자주 쓰는 감정 표현을 여기에 끌어다 놓으세요."
L.FAVORITES_FULL   = "즐겨찾기 8칸이 모두 찼습니다. 바꾸고 싶은 칸 위에 감정 표현을 끌어다 놓으세요."

L.TYPE_EMOTE       = "감정 표현"
L.TYPE_LINE        = "수제품"
L.BIND_SHAME       = "망신당하면 귀속"
L.BIND_DRUNK       = "취하면 귀속"
L.BIND_FEELINGS    = "감동하면 귀속"
L.PROGRESS         = "%d회 사용. %d회 더 쓰면: %s"
L.PROGRESS_MAX     = "%d회 사용. 전설보다 높은 등급은 없습니다."
L.QUALITY_UP       = "%s의 등급이 올랐습니다: %s!"
L.HINT_CLICK       = "클릭: 사용"
L.HINT_DRAG        = "끌기: 행동 단축바나 즐겨찾기로"
L.HINT_DRAG_FAVORITE = "끌기: 행동 단축바나 다른 칸으로"
L.HINT_MENU        = "오른쪽 클릭: 더 보기"

L.MENU_PLAY        = "사용"
L.MENU_FAVORITE    = "즐겨찾기에 추가"
L.MENU_UNFAVORITE  = "즐겨찾기에서 제거"
L.MENU_EDIT        = "편집"
L.MENU_DELETE      = "버리기"
L.DELETE_CONFIRM   = "이 /me를 버리시겠습니까?\n\n%s\n\n단축바에 있는 버튼은 더 이상 작동하지 않습니다."

L.CRAFT_HINT       = "나만의 /me를 써 보세요..."
L.CRAFT_SAY        = "사용"
L.CRAFT_MAKE       = "제작"
L.CRAFT_SAVE       = "저장"
L.CRAFT_ICON       = "아이콘 선택"
L.CRAFT_WORDS      = "저절로 채워지는 단어"
L.WORD_TARGET      = "대상"
L.WORD_ZONE        = "지역"
L.WORD_PLACE       = "장소"
L.WORD_WEAPON      = "무기"
L.NOBODY           = "누군가"
L.SOMEWHERE        = "어딘가"
L.BARE_HANDS       = "맨손"
L.STARTER_BEER     = "맥주잔을 들고 먼 곳을 바라봅니다. 함께한 이: {대상}. 장소: {장소}."
L.STARTER_WEAPON   = "누군가 알아봐 줄 때까지 아끼는 무기({무기})를 닦습니다."

L.MADE             = "%s: 가방에 넣었습니다. 행동 단축바로 끌어다 놓으세요."
L.MACROS_FULL      = "매크로를 더 만들 수 없습니다. /매크로에서 하나를 지우고 다시 시도하세요."
L.CHAT_LOCKED      = "이 전투 중에는 대화가 제한됩니다. 끝난 뒤 다시 시도하세요."
L.LINE_GONE        = "이 /me는 더 이상 가방에 없습니다."
L.EMOTE_REFUSED    = "지금은 게임에서 이 감정 표현을 쓸 수 없습니다: %s"

L.MINIMAP_LEFT     = "왼쪽 클릭: 가방 열기"
L.MINIMAP_RIGHT    = "오른쪽 클릭: 설정"
L.BIND_FAVORITE    = "즐겨찾기 %d"
L.OPT_BAG          = "가방 열기"
L.OPT_OPEN         = "열기"
L.OPT_CLOSE        = "감정 표현을 쓰면 가방 닫기"
L.OPT_CLOSE_TT     = "가방에서 감정 표현을 쓰면 바로 가방이 닫힙니다."
L.OPT_ANNOUNCE     = "새 등급 알림"
L.OPT_ANNOUNCE_TT  = "감정 표현이 고급, 희귀, 영웅, 전설 등급이 되면 대화창에 알려 줍니다. 나에게만 보입니다."
L.OPT_SOUND        = "소리"
L.OPT_SOUND_TT     = "가방 소리와 새 등급 소리입니다."
L.OPT_MINIMAP      = "미니맵 버튼"
L.OPT_MINIMAP_TT   = "미니맵에 Emobag 버튼을 표시합니다."
L.HELP_OPEN        = "/emobag: 가방 열기 또는 닫기"
L.HELP_ME          = "/emobag me <글>: {단어}를 채워 /me를 한 번 사용"
L.HELP_OPTIONS     = "/emobag options: 설정 열기"
L.HELP_MINIMAP     = "/emobag minimap: 미니맵 버튼 숨기기 또는 표시"

-- What to type for the emotes the game has no command for: one word, not one of the game's
L.CMD_TOAST       = "/짠"
L.CMD_GOODLUCK    = "/행운을"
L.CMD_FAIL        = "/실패"
L.CMD_SERIOUS     = "/진지"
L.CMD_STOPATTACK  = "/사격중지"
L.CMD_STINK       = "/냄새"
L.CMD_SHAKE       = "/엉덩이"
-- In Korean, the game's sentence offers a handshake
L.CMD_MOAN        = "/악수"

-- 인사
E.WAVE      = { "손 흔들기", "엉뚱한 사람의 눈길을 끕니다. 사정거리 40미터." }
E.HELLO     = { "안녕", "스스로 끝내야 하는 대화를 시작합니다." }
E.BOW       = { "절", "품위가 5만큼 증가합니다. 다가오는 멀록을 볼 수 없습니다." }
E.SALUTE    = { "경례", "경비병처럼 보입니다. 사람들이 길을 묻습니다." }
E.BYE       = { "작별", "20분 동안 이어지는 작별 인사를 시작합니다." }
E.THANK     = { "감사", "낯선 이에 대한 믿음을 10만큼 회복합니다." }
E.HUG       = { "포옹", "5초 동안 두 플레이어를 묶습니다. 판금 갑옷은 도움이 안 됩니다." }
E.KISS      = { "입맞춤", "30% 확률로 대상을 매혹합니다. 70% 확률로 빗나갑니다." }
E.FLIRT     = { "추파", "10미터 안의 모두에게 민망함 피해를 입힙니다." }
-- 여관에서
E.DANCE     = { "춤", "취소할 때까지 우체통을 가로막습니다." }
E.CHEER     = { "환호", "여관의 소음을 50만큼 높입니다." }
E.APPLAUD   = { "박수", "낯선 이에게 아무것도 아닌 것을 상으로 줍니다." }
E.LAUGH     = { "웃음", "내 자존심을 치유합니다. 상대의 자존심에는 피해를 줍니다." }
E.DRINK     = { "한잔", "자신감이 20만큼 증가합니다. 나머지는 모두 감소합니다." }
E.EAT       = { "식사", "앉아 있어야 합니다. 옆 지역까지 씹는 소리가 들립니다." }
E.SIT       = { "휴식", "전술적 휴식 효과를 얻습니다. 공격대가 기다립니다." }
E.SLEEP     = { "낮잠", "멋지게 자리를 비웁니다." }
E.FLEX      = { "근육 자랑", "겉보기 힘이 100만큼 증가합니다. 실제 힘은 그대로입니다." }
-- 드라마
E.CRY       = { "눈물", "신선한 눈물을 만듭니다. 사 주는 상인은 없습니다." }
E.ANGRY     = { "분노", "분노를 생성합니다. 쓸 줄 아는 건 전사뿐입니다." }
E.BEG       = { "구걸", "품위를 동전으로 바꿉니다." }
E.KNEEL     = { "무릎 꿇기", "키가 노움만큼 작아집니다." }
E.SIGH      = { "한숨", "치유사의 속마음을 대신 말해 줍니다." }
E.SHY       = { "수줍음", "위협 수준이 감소합니다. 대화도 감소합니다." }
E.FACEPALM  = { "이마 짚기", "방금 그 풀링에 대한 반응입니다. 충전 횟수 무제한." }
E.VIOLIN    = { "작은 바이올린", "가장 큰 불평에 가장 작은 곡을 연주합니다." }
E.GOLFCLAP  = { "예의상 박수", "대상을 최대한 조금만 축하합니다." }
-- 장난
E.CHICKEN   = { "닭", "10초 동안 모든 품위를 잃습니다. 해제할 수 없습니다." }
E.BURP      = { "트림", "5미터 원뿔 범위로 내뿜습니다. 요리사에게 찬사를." }
E.FART      = { "방귀", "8초 동안 구름을 만듭니다. 사냥꾼의 야수 탓으로 돌리세요." }
E.MOO       = { "음매", "타우라헤를 유창하게 합니다. 타우렌은 동의하지 않습니다." }
E.TRAIN     = { "기차놀이", "칙칙폭폭. 언제나 한 명 더 탈 수 있습니다." }
E.NOSEPICK  = { "코 파기", "채광 (1) 필요. 희귀한 건 나오지 않습니다." }
E.LICK      = { "핥기", "대상을 맛봅니다. 간이 싱겁습니다." }
E.MOON      = { "보름달", "대상에게 가장 자신 있는 쪽을 보여 줍니다." }
E.MEOW      = { "야옹", "30미터 내의 모든 고양이를 부릅니다. 아무도 오지 않습니다." }
-- 전투
E.ROAR      = { "포효", "10미터 안의 적을 위협합니다. 작은 동물에게만 통합니다." }
E.CHARGE    = { "돌격!", "치유사가 물을 다 마시기 전에 전투를 시작합니다." }
E.INCOMING  = { "적이 온다!", "방금 내가 저지른 풀링을 알립니다." }
E.FLEE      = { "도망", "이동 속도가 증가합니다. 방어 담당은 뒤에 남습니다." }
E.HEALME    = { "치유해 주세요", "치유사가 봤습니다. 치유사가 고민 중입니다." }
E.OOM       = { "마나 부족", "치유사의 문제를 파티 전체와 나눕니다." }
E.RASP      = { "무례한 손짓", "모든 언어로 통합니다. 상대 진영에게도요." }
E.TAUNT     = { "도발", "잡아야 할 놈만 빼고 모든 괴물을 끌어들입니다." }
E.SURRENDER = { "백기", "전투를 끝냅니다. 우두머리는 못 들었을 수도 있습니다." }
