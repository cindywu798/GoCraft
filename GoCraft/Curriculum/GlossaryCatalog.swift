import Foundation

public enum GlossaryCatalog {
    public static let allTerms: [GoGlossaryTerm] = [
        GoGlossaryTerm(
            id: "liberty",
            chinese: "气",
            pinyin: "Qì",
            english: "Liberty",
            japanese: "Dame (ダメ)",
            category: LText(en: "Basics", zh: "基础"),
            explanation: LText(
                en: "An empty intersection directly adjacent (up, down, left, right) to a stone or connected group. When all liberties are filled, the group is captured.",
                zh: "与棋子或相连棋块在上下左右直线紧邻的空交叉点。棋块所有的气都被堵死时即被提走。"
            ),
            tip: LText(en: "Center stone = 4 liberties, Edge = 3, Corner = 2.", zh: "中腹单子 4 口气，边上 3 口气，角上仅 2 口气。")
        ),
        GoGlossaryTerm(
            id: "atari",
            chinese: "打吃",
            pinyin: "Dǎ chī",
            english: "Atari",
            japanese: "Atari (アタリ)",
            category: LText(en: "Basics", zh: "基础"),
            explanation: LText(
                en: "A move that reduces an opponent's stone or group to its very last liberty, threatening capture on the next turn.",
                zh: "落子后使对方棋子或棋块只剩下最后一口气，下一手即可提吃的状态。"
            ),
            tip: LText(en: "Check if escaping actually gains liberties before running!", zh: "被打吃时先算清楚长出后气数是否增加，避免“越跑越死”。")
        ),
        GoGlossaryTerm(
            id: "capture",
            chinese: "提子",
            pinyin: "Tí zǐ",
            english: "Capture",
            japanese: "Agehama (アゲハマ)",
            category: LText(en: "Basics", zh: "基础"),
            explanation: LText(
                en: "Removing opponent stones from the board immediately after filling their final liberty.",
                zh: "填满对方棋块的最后一口气后，将其立刻从棋盘上提走的动作。"
            ),
            tip: LText(en: "Capturing always resolves before suicide checks.", zh: "落子若能立刻提掉对方棋子，即使看似无气也是合法着法。")
        ),
        GoGlossaryTerm(
            id: "ko",
            chinese: "打劫",
            pinyin: "Dǎ jié",
            english: "Ko",
            japanese: "Kō (コウ)",
            category: LText(en: "Rules", zh: "规则"),
            explanation: LText(
                en: "A repeating single-stone capture loop. The Ko Rule forbids immediate recapture; you must play a Ko Threat elsewhere first.",
                zh: "黑白双方轮流单子互提形成循环的局面。按“禁全同”规则不可立即提回，必须先在别处找劫材。"
            ),
            tip: LText(en: "Play a big threat elsewhere (Ko Threat / 劫材) before recapturing!", zh: "打劫三步曲：寻劫材 → 对手应 → 提回劫。")
        ),
        GoGlossaryTerm(
            id: "ladder",
            chinese: "征子",
            pinyin: "Zhēng zǐ",
            english: "Ladder",
            japanese: "Shichō (シチョウ)",
            category: LText(en: "Tactics", zh: "吃子"),
            explanation: LText(
                en: "A zigzag sequence of consecutive ataris chasing a stone diagonally across the board until it hits the edge and is captured.",
                zh: "连续不断地扭羊头式打吃，逼迫对方棋子斜向逃跑直至撞到棋盘边缘被全歼的吃子技巧。"
            ),
            tip: LText(en: "Always scan the diagonal path for an enemy ladder-breaker!", zh: "发动征子前务必沿对角线看清前方是否有对方的“引征”子。")
        ),
        GoGlossaryTerm(
            id: "net",
            chinese: "枷吃",
            pinyin: "Jiā chī",
            english: "Net",
            japanese: "Geta (ゲタ)",
            category: LText(en: "Tactics", zh: "吃子"),
            explanation: LText(
                en: "Loosely surrounding an enemy stone without direct contact so every escape direction runs into a trap.",
                zh: "不直接紧气打吃，而是隔一路虚罩住对方棋子的逃跑方向，无论对方往哪冲都无法脱身。"
            ),
            tip: LText(en: "When a ladder fails, look for a Net!", zh: "征子不利时，往往可以改用枷吃轻松捕获。")
        ),
        GoGlossaryTerm(
            id: "snapback",
            chinese: "倒扑",
            pinyin: "Dào pū",
            english: "Snapback",
            japanese: "Uttegaeshi (ウッテガエシ)",
            category: LText(en: "Tactics", zh: "吃子"),
            explanation: LText(
                en: "Deliberately sacrificing one stone in atari so that when the opponent captures it, their entire group falls into 1 liberty and you immediately recapture them all.",
                zh: "主动弃一子送吃，对方提掉后整块棋反而自紧成一口气，己方随即反提全歼对手的妙手。"
            ),
            tip: LText(en: "Snapback is NOT a Ko because multiple stones are captured back!", zh: "倒扑不是打劫，反提多子后棋局不会还原，因此可以立即回提。")
        ),
        GoGlossaryTerm(
            id: "double_atari",
            chinese: "双打吃",
            pinyin: "Shuāng dǎ chī",
            english: "Double Atari",
            japanese: "Ryō-atari (両アタリ)",
            category: LText(en: "Tactics", zh: "吃子"),
            explanation: LText(
                en: "A single move that places two separate opponent groups into atari at the same time — the opponent can only save one.",
                zh: "一着棋同时将对方两块互不相连的棋打成只剩一口气，令对手顾此失彼。"
            ),
            tip: LText(en: "Watch for unprotected cutting points around two-liberty stones.", zh: "留意对方仅有两口气的相邻两块棋，中间往往藏着双打吃。")
        ),
        GoGlossaryTerm(
            id: "two_eyes",
            chinese: "两眼活棋",
            pinyin: "Liǎng yǎn huó qí",
            english: "Two Eyes (Living Group)",
            japanese: "Iki (生き)",
            category: LText(en: "Life & Death", zh: "死活"),
            explanation: LText(
                en: "A group enclosing two separate true eyes can never be captured, because the opponent cannot fill both final liberties in one move.",
                zh: "拥有两个独立真眼的棋块永远无法被杀死，因为对手无法在一手之内同时填满两处禁入点。"
            ),
            tip: LText(en: "Verify the diagonals! Too many enemy diagonal stones turn an eye false.", zh: "判断真假眼一定要看斜角：中腹眼位若有两个以上角被敌占，多为假眼。")
        ),
        GoGlossaryTerm(
            id: "false_eye",
            chinese: "假眼",
            pinyin: "Jiǎ yǎn",
            english: "False Eye",
            japanese: "Kake-me (欠け目)",
            category: LText(en: "Life & Death", zh: "死活"),
            explanation: LText(
                en: "An intersection surrounded orthogonally by friendly stones that are NOT safely connected around the diagonals, allowing the opponent to force you to fill it.",
                zh: "看似被己方四面包围，但因斜角被对方占领导致四边棋子不连，最终会被逼迫自己填掉的眼位。"
            ),
            tip: LText(en: "On the edge, even 1 enemy diagonal turns an eye false!", zh: "边上的眼只要一个斜角被对方占领且无法打吃对方，就容易变成假眼。")
        ),
        GoGlossaryTerm(
            id: "seki",
            chinese: "双活",
            pinyin: "Shuāng huó",
            english: "Seki (Mutual Life)",
            japanese: "Seki (セキ)",
            category: LText(en: "Life & Death", zh: "死活"),
            explanation: LText(
                en: "An impasse where neighboring Black and White groups share liberties and neither player can play inside without putting themselves in atari and dying.",
                zh: "黑白两块棋均未做成两眼，但谁先动手紧气谁就会先被提吃，因此双方相安无事共同存活。"
            ),
            tip: LText(en: "Shared liberties in Seki count as zero territory under Japanese rules.", zh: "双活中的公气不归任何一方，千万别手滑往里填子！")
        ),
        GoGlossaryTerm(
            id: "vital_point",
            chinese: "要点 / 急所",
            pinyin: "Yào diǎn",
            english: "Vital Point",
            japanese: "Kyūsho (急所)",
            category: LText(en: "Life & Death", zh: "死活"),
            explanation: LText(
                en: "The single intersection that both makes two eyes for the defender and destroys life for the attacker.",
                zh: "决定一块棋生死或棋形好坏的唯一关键交叉点，双方必争之地。"
            ),
            tip: LText(en: "Go proverb: \"My opponent's vital point is my vital point!\"", zh: "围棋格言：“敌之要点，即我之要点”。")
        ),
        GoGlossaryTerm(
            id: "tesuji",
            chinese: "手筋",
            pinyin: "Shǒu jīn",
            english: "Tesuji (Skillful Move)",
            japanese: "Tesuji (手筋)",
            category: LText(en: "Tactics", zh: "手筋"),
            explanation: LText(
                en: "A clever local tactical move — such as a wedge, clamp, throw-in, or under-the-stones — that extracts maximum efficiency from the stones.",
                zh: "局部战斗中最精妙高效的战术手段，如夹、挖、扑、滚打包收、金鸡独立等。"
            ),
            tip: LText(en: "Before pushing mechanically, look for a throw-in or wedge!", zh: "局部对杀气不够时，先找找有没有“扑”或“挤”的手筋。")
        ),
        GoGlossaryTerm(
            id: "tigers_mouth",
            chinese: "虎口",
            pinyin: "Hǔ kǒu",
            english: "Tiger's Mouth",
            japanese: "Kake-tsugi (掛け継ぎ)",
            category: LText(en: "Shape", zh: "棋形"),
            explanation: LText(
                en: "Three friendly stones forming a U-shape around one empty point; any enemy stone stepping inside is immediately in atari.",
                zh: "三颗己方棋子三面围住一个交叉点；对方一旦落入其中立刻被打吃，是极具弹性的好形。"
            ),
            tip: LText(en: "Great for both sturdy connection and eye-making potential.", zh: "虎口既能防断，又自带潜在眼位，常比笨重实粘更高效。")
        ),
        GoGlossaryTerm(
            id: "bamboo_joint",
            chinese: "双 / 竹节连接",
            pinyin: "Zhú jié",
            english: "Bamboo Joint",
            japanese: "Takefu (タケフ)",
            category: LText(en: "Shape", zh: "棋形"),
            explanation: LText(
                en: "Two parallel two-stone rows separated by one line (a 2×3 pattern). Virtually uncuttable because if the opponent wedges one point, you connect on the other.",
                zh: "两对并排棋子中间隔一路空位构成的形状（双）。对方点入其中一口，己方补另一口即牢不可破。"
            ),
            tip: LText(en: "One of the strongest, lightest connecting shapes in Go.", zh: "竹节连接比实粘更舒展，棋盘上几乎无法被切断。")
        ),
        GoGlossaryTerm(
            id: "empty_triangle",
            chinese: "愚形三角 / 空三角",
            pinyin: "Yú xíng sān jiǎo",
            english: "Empty Triangle",
            japanese: "Aki-sankaku (空き三角)",
            category: LText(en: "Shape", zh: "棋形"),
            explanation: LText(
                en: "Three stones clustered in an L-shape around an empty corner with no enemy stone there — inefficient because 3 stones gain only 7 liberties instead of 8.",
                zh: "三颗己方棋子在没有对方棋子逼迫的情况下拐成直角，中间留空；气少效率低，通常应避免。"
            ),
            tip: LText(en: "Make sure an enemy stone occupies the corner before bending!", zh: "拐角处没有白子时少走空三角，改用跳、飞或尖更舒展。")
        ),
        GoGlossaryTerm(
            id: "hane",
            chinese: "扳",
            pinyin: "Bān",
            english: "Hane",
            japanese: "Hane (ハネ)",
            category: LText(en: "Shape", zh: "棋形"),
            explanation: LText(
                en: "A diagonal move wrapping around the head of an adjacent opponent stone to restrict its liberties and claim territory.",
                zh: "贴着对方棋子斜向拐头，包抄对方出路并限制其气数的强力着法。"
            ),
            tip: LText(en: "Proverb: \"Hane at the head of two stones!\" (二子头必扳)", zh: "围棋谚语：“二子头必扳”——扳住对方两子之头往往威力巨大。")
        ),
        GoGlossaryTerm(
            id: "hoshi",
            chinese: "星位",
            pinyin: "Xīng wèi",
            english: "Star Point",
            japanese: "Hoshi (星)",
            category: LText(en: "Opening", zh: "布局"),
            explanation: LText(
                en: "Marked dots on the board (4-4 corner points on 13×13/19×19, 3-3 on 9×9) balancing corner territory and center influence.",
                zh: "棋盘上标有黑点的交叉点（19路/13路为四四，9路为三三），兼顾角部实地与外势发展的均衡开局点。"
            ),
            tip: LText(en: "4-4 favors speed and influence; 3-4 (Komoku) favors secure corner cash.", zh: "星位速度快、外势好；小目（三四）偏重角部实地。")
        ),
        GoGlossaryTerm(
            id: "joseki",
            chinese: "定式",
            pinyin: "Dìng shì",
            english: "Joseki",
            japanese: "Jōseki (定石)",
            category: LText(en: "Opening", zh: "布局"),
            explanation: LText(
                en: "A studied local corner sequence that gives both Black and White an approximately equal, fair result.",
                zh: "双方在角部攻防中经过千百年验证、彼此大致两分的标准局部走法。"
            ),
            tip: LText(en: "Understand the purpose of each move rather than memorizing blindly.", zh: "学定式贵在理解“为什么这么下”，切忌脱离全局死记硬背。")
        ),
        GoGlossaryTerm(
            id: "sente_gote",
            chinese: "先手 / 后手",
            pinyin: "Xiān shǒu / Hòu shǒu",
            english: "Sente & Gote",
            japanese: "Sente / Gote (先手・後手)",
            category: LText(en: "Strategy", zh: "全局"),
            explanation: LText(
                en: "Sente means keeping the initiative (your opponent must answer locally); Gote means ending a sequence passively so your opponent moves first elsewhere.",
                zh: "先手指对手必须应答、己方保留主动权；后手指局部收束完毕、主动权交到对方手中。"
            ),
            tip: LText(en: "In endgame, play Sente moves before Gote moves of equal size!", zh: "收官铁律：先走先手官子，再走双先，最后走大后手。")
        ),
        GoGlossaryTerm(
            id: "komi",
            chinese: "贴目",
            pinyin: "Tiē mù",
            english: "Komi",
            japanese: "Komi (コミ)",
            category: LText(en: "Rules", zh: "规则"),
            explanation: LText(
                en: "Compensation points awarded to White (e.g., 5.5 on 9×9, 6.5 on 13×13, 7.5 under Chinese 19×19 rules) to balance Black's first-move advantage.",
                zh: "为平衡黑棋先行优势而补偿给白棋的分数（9路通常贴5.5目，13路贴6.5目，中国19路规则贴3¾子即7.5目）。"
            ),
            tip: LText(en: "The .5 half-point guarantees every game has a decisive winner.", zh: "半目（0.5）设计保证了棋局绝不出现和棋。")
        ),
        GoGlossaryTerm(
            id: "dame",
            chinese: "单官 / 公气",
            pinyin: "Dān guān",
            english: "Dame (Neutral Point)",
            japanese: "Dame (ダメ)",
            category: LText(en: "Endgame", zh: "官子"),
            explanation: LText(
                en: "Empty intersections sitting between Black and White borders that belong to neither player's territory.",
                zh: "位于黑白双方边界之间、填上后既不增加己空也不减少敌空的公共交叉点。"
            ),
            tip: LText(en: "Under Chinese Area rules, filling a neutral point still adds 1 stone (+1 point)!", zh: "在中国规则（数子法）下，每填一个单官也多一颗活子（+1分），务必收完！")
        )
    ]
}
