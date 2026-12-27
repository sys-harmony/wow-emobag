-- Emobag - Locales: 繁體中文
local ADDON, ns = ...
if GetLocale() ~= "zhTW" then return end
local L, E = ns.L, ns.E

L.SUMMARY          = "%d 個表情，其中 %d 個為傳說"

L.CAT_ALL          = "整個背包"
L.CAT_MINE         = "我的 /me"
L.CAT_HELLO        = "打招呼"
L.CAT_TAVERN       = "旅店時光"
L.CAT_DRAMA        = "內心戲"
L.CAT_SILLY        = "胡鬧"
L.CAT_WAR          = "上戰場"
L.VIEW_ICONS       = "顯示圖示"
L.VIEW_NAMES       = "顯示名稱"
L.SEARCH_RESULTS   = "搜尋"
L.EMPTY_MINE       = "這裡還是空的。在下方寫一句 /me，然後製作它。"
L.EMPTY_SEARCH     = "沒有符合的表情。"

L.FAVORITES        = "最愛"
L.FAVORITE_EMPTY   = "把表情拖到這裡，隨時可用。"
L.FAVORITES_FULL   = "8 個最愛欄位都滿了。把表情拖到其中一格上即可替換。"

L.TYPE_EMOTE       = "表情"
L.TYPE_LINE        = "手工自製"
L.BIND_SHAME       = "出糗後綁定"
L.BIND_DRUNK       = "喝醉後綁定"
L.BIND_FEELINGS    = "感動後綁定"
L.PROGRESS         = "已使用 %d 次。再 %d 次可達：%s"
L.PROGRESS_MAX     = "已使用 %d 次。傳說之上別無他物。"
L.QUALITY_UP       = "%s 的品質提升了：%s！"
L.HINT_CLICK       = "點擊：使用"
L.HINT_DRAG        = "拖曳：放到快捷列或最愛"
L.HINT_DRAG_FAVORITE = "拖曳：放到快捷列或其他欄位"
L.HINT_MENU        = "右鍵：更多"

L.MENU_PLAY        = "使用"
L.MENU_FAVORITE    = "加入最愛"
L.MENU_UNFAVORITE  = "從最愛移除"
L.MENU_EDIT        = "編輯"
L.MENU_DELETE      = "丟掉"
L.DELETE_CONFIRM   = "要丟掉這句 /me 嗎？\n\n%s\n\n快捷列上的按鈕將會失效。"

L.CRAFT_HINT       = "寫一句自己的 /me..."
L.CRAFT_SAY        = "使用"
L.CRAFT_MAKE       = "製作"
L.CRAFT_SAVE       = "儲存"
L.CRAFT_ICON       = "選擇圖示"
L.CRAFT_WORDS      = "會自動填入的詞"
L.WORD_TARGET      = "目標"
L.WORD_ZONE        = "區域"
L.WORD_PLACE       = "地點"
L.WORD_WEAPON      = "武器"
L.NOBODY           = "某人"
L.SOMEWHERE        = "某處"
L.BARE_HANDS       = "赤手空拳"
L.STARTER_BEER     = "請{目標}喝了一杯啤酒，然後望著{地點}發呆。"
L.STARTER_WEAPON   = "不停擦拭{武器}，直到有人注意到為止。"

L.MADE             = "%s 已放入背包。把它拖到快捷列上吧。"
L.MACROS_FULL      = "巨集已滿。請用 /macro 刪除一個再試。"
L.CHAT_LOCKED      = "這場戰鬥中遊戲會鎖定聊天。請在戰鬥後再試。"
L.LINE_GONE        = "這句 /me 已不在你的背包裡。"
L.EMOTE_REFUSED    = "遊戲目前不允許這個表情：%s"

L.MINIMAP_LEFT     = "左鍵：打開背包"
L.MINIMAP_RIGHT    = "右鍵：選項"
L.BIND_FAVORITE    = "最愛 %d"
L.OPT_BAG          = "打開背包"
L.OPT_OPEN         = "打開"
L.OPT_CLOSE        = "使用表情後關閉背包"
L.OPT_CLOSE_TT     = "從背包使用表情後，背包會立刻關閉。"
L.OPT_ANNOUNCE     = "提示新的品質"
L.OPT_ANNOUNCE_TT  = "當表情變為優秀、精良、史詩或傳說時，在聊天視窗顯示一行訊息。只有你看得到。"
L.OPT_SOUND        = "音效"
L.OPT_SOUND_TT     = "背包與新品質的音效。"
L.OPT_MINIMAP      = "小地圖按鈕"
L.OPT_MINIMAP_TT   = "在小地圖上顯示 Emobag 按鈕。"
L.HELP_OPEN        = "/emobag：打開或關閉背包"
L.HELP_ME          = "/emobag me <文字>：使用一次 /me，並填入其中的 {詞}"
L.HELP_OPTIONS     = "/emobag options：打開選項"
L.HELP_MINIMAP     = "/emobag minimap：隱藏或顯示小地圖按鈕"

-- What to type for the emotes the game has no command for: one word, not one of the game's
L.CMD_TOAST       = "/敬酒"
L.CMD_GOODLUCK    = "/祝好運"
L.CMD_FAIL        = "/失敗"
L.CMD_SERIOUS     = "/嚴肅"
L.CMD_STOPATTACK  = "/停火"
L.CMD_STINK       = "/臭味"
L.CMD_SHAKE       = "/扭屁股"
L.CMD_MOAN        = "/哀號"

-- 打招呼
E.WAVE      = { "揮手", "引起錯誤的人注意。40碼距離。" }
E.HELLO     = { "哈囉", "開啟一段你必須自己收尾的對話。" }
E.BOW       = { "鞠躬", "優雅提高5點。看不見正在靠近的魚人。" }
E.SALUTE    = { "敬禮", "讓你看起來像守衛。路人紛紛向你問路。" }
E.BYE       = { "道別", "開始一場長達20分鐘的道別。" }
E.THANK     = { "感謝", "恢復10點對陌生人的信心。" }
E.HUG       = { "擁抱", "使兩名玩家定身5秒。鎧甲幫不上忙。" }
E.KISS      = { "親吻", "30%機率魅惑目標。70%機率未命中。" }
E.FLIRT     = { "調情", "對10碼內所有人造成尷尬傷害。" }
-- 旅店時光
E.DANCE     = { "跳舞", "堵住郵箱，直到取消為止。" }
E.CHEER     = { "歡呼", "旅店的噪音提高50點。" }
E.APPLAUD   = { "鼓掌", "獎勵陌生人什麼都沒有。" }
E.LAUGH     = { "大笑", "治療你的自尊。傷害對方的。" }
E.DRINK     = { "乾杯", "自信提高20點。其他一切降低。" }
E.EAT       = { "用餐", "必須保持坐姿。隔壁區域都聽得到你咀嚼。" }
E.SIT       = { "休息", "獲得戰術休息效果。整個團隊都在等你。" }
E.SLEEP     = { "小睡", "讓你暫離得很有格調。" }
E.FLEX      = { "秀肌肉", "看起來的力量提高100點。真正的力量不變。" }
-- 內心戲
E.CRY       = { "眼淚", "製造新鮮的眼淚。沒有商人想收。" }
E.ANGRY     = { "生氣", "產生怒氣。只有戰士知道怎麼用。" }
E.BEG       = { "乞討", "把尊嚴轉換成銅幣。" }
E.KNEEL     = { "下跪", "使你的身高降到和地精一樣。" }
E.SIGH      = { "嘆氣", "說出治療者的心聲。" }
E.SHY       = { "害羞", "降低威脅值。也降低話題。" }
E.FACEPALM  = { "扶額", "對上一次開怪的反應。無限次數。" }
E.VIOLIN    = { "迷你小提琴", "為最大的抱怨演奏最小的曲子。" }
E.GOLFCLAP  = { "禮貌性鼓掌", "以最低限度恭喜目標。" }
-- 胡鬧
E.CHICKEN   = { "小雞", "失去所有尊嚴，持續10秒。無法驅散。" }
E.BURP      = { "打嗝", "釋放5碼錐形衝擊。向廚師致敬。" }
E.FART      = { "放屁", "製造一團雲霧，持續8秒。都怪獵人的寵物。" }
E.MOO       = { "哞", "你能說流利的牛頭人語。牛頭人不同意。" }
E.TRAIN     = { "小火車", "嘟嘟。永遠還能再上一個人。" }
E.NOSEPICK  = { "挖鼻孔", "需要採礦（1）。裡面沒有稀有物品。" }
E.LICK      = { "舔", "品嚐目標。還缺點鹽。" }
E.MOON      = { "滿月", "向目標展示你最好看的一面。" }
E.MEOW      = { "喵喵", "呼喚30碼內所有的貓。一隻都不會來。" }
-- 上戰場
E.ROAR      = { "咆哮", "威嚇10碼內的敵人。僅限小動物。" }
E.CHARGE    = { "衝鋒！", "在治療者喝完水之前就開打。" }
E.INCOMING  = { "敵人來了！", "宣布你剛剛引來的怪。" }
E.FLEE      = { "逃跑", "提高你的速度。把坦克留在後面。" }
E.HEALME    = { "快治療我", "治療者看到了。治療者正在選擇。" }
E.OOM       = { "沒法力了", "把治療者的煩惱分享給整個隊伍。" }
E.RUDE      = { "粗魯手勢", "任何語言都看得懂，連敵對陣營也是。" }
E.TAUNT     = { "嘲諷", "引來所有怪物，除了該引的那隻。" }
E.SURRENDER = { "白旗", "結束戰鬥。首領可能還沒收到通知。" }
