import Foundation

public enum JosekiCatalog {
    public static let allPatterns: [JosekiPattern] = [
        // 1. Star Point 3-3 Invasion (9x9 compact top-right corner demonstration)
        JosekiPattern(
            id: "jos_star_33",
            boardSize: 9,
            category: LText(en: "Corner Joseki", zh: "角部定式"),
            name: LText(en: "Star Point 3-3 Invasion", zh: "星位点三三定式"),
            traditionalTerm: "星位点三三 · San-San Invasion",
            summary: LText(
                en: "The most iconic modern Go sequence: White takes corner cash at 3-3 while Black builds a powerful outward wall facing the center.",
                zh: "现代围棋最经典的定式：白棋深入三三直接活角取实地，黑棋在外围筑起厚壁辐射全局。"
            ),
            steps: [
                JosekiStep(
                    id: 1, point: GoPoint(row: 3, col: 5), color: .black,
                    title: LText(en: "Star Point (4-4)", zh: "黑占星位（4-4）"),
                    note: LText(en: "Black claims the corner on the 4-4 point, balancing speed and center influence.", zh: "黑棋占据右上四四位（星位），速度轻快，兼顾角与边。")
                ),
                JosekiStep(
                    id: 2, point: GoPoint(row: 2, col: 6), color: .white,
                    title: LText(en: "3-3 Invasion", zh: "白点三三"),
                    note: LText(en: "White immediately invades the 3-3 intersection underneath Black's stone to claim corner territory.", zh: "白棋直接潜入三三，瞄准角部实地，迫使黑棋决定阻挡方向。")
                ),
                JosekiStep(
                    id: 3, point: GoPoint(row: 2, col: 5), color: .black,
                    title: LText(en: "Block on the Wider Side", zh: "黑棋阻渡"),
                    note: LText(en: "Black blocks on the left side where Black wants to build an outward wall.", zh: "黑棋从宽阔的左侧挡住，准备朝左边构筑厚势。")
                ),
                JosekiStep(
                    id: 4, point: GoPoint(row: 3, col: 6), color: .white,
                    title: LText(en: "White Crawls Out", zh: "白棋长出"),
                    note: LText(en: "White extends downward to secure eye space along the right edge.", zh: "白棋顺势向下长出，确保角部与右边的眼位空间。")
                ),
                JosekiStep(
                    id: 5, point: GoPoint(row: 4, col: 5), color: .black,
                    title: LText(en: "Black Extends the Wall", zh: "黑棋长厚外势"),
                    note: LText(en: "Black stretches along the 4th line, creating a strong iron wall facing the center.", zh: "黑棋跟着长出，在中央筑起坚固的外势壁垒。")
                ),
                JosekiStep(
                    id: 6, point: GoPoint(row: 1, col: 5), color: .white,
                    title: LText(en: "2nd-Line Hane", zh: "白棋二路扳"),
                    note: LText(en: "White turns on the 2nd line to expand corner space and threaten to cut.", zh: "白棋二路扳，既扩大角部实地，又瞄准外围断点。")
                ),
                JosekiStep(
                    id: 7, point: GoPoint(row: 1, col: 4), color: .black,
                    title: LText(en: "Black Hanes Back", zh: "黑棋反扳"),
                    note: LText(en: "Black counters on the outside to seal White inside the corner.", zh: "黑棋顺势反扳，封锁白棋并压低白棋实地。")
                ),
                JosekiStep(
                    id: 8, point: GoPoint(row: 2, col: 4), color: .white,
                    title: LText(en: "Atari & Seal the Cut", zh: "白棋打吃"),
                    note: LText(en: "White plays atari to force Black to connect cleanly.", zh: "白棋先手打吃，借力定型角部。")
                ),
                JosekiStep(
                    id: 9, point: GoPoint(row: 3, col: 4), color: .black,
                    title: LText(en: "Solid Connection", zh: "黑棋粘住定型"),
                    note: LText(en: "Black connects solidly. White lives comfortably in the corner while Black keeps sente and towering thickness!", zh: "黑棋坚实粘上。白棋角部安稳做活，黑棋收获铁厚外势并保持先手，双方两分！")
                )
            ]
        ),

        // 2. 9x9 Tengen Opening & Crosscut Fight
        JosekiPattern(
            id: "jos_9x9_tengen",
            boardSize: 9,
            category: LText(en: "9×9 Classic", zh: "9路经典"),
            name: LText(en: "9×9 Center-Star Counterplay", zh: "9路天元星位定型"),
            traditionalTerm: "9路天元攻防 · 9×9 Tengen Opening",
            summary: LText(
                en: "The quintessential 9×9 opening: Black claims Tengen (center), White probes on the 4th line, and both sides split the board cleanly.",
                zh: "9路棋盘最经典的开局定型：黑占天元控制全局，白棋四线贴近反击，双方稳健分投。"
            ),
            steps: [
                JosekiStep(
                    id: 1, point: GoPoint(row: 4, col: 4), color: .black,
                    title: LText(en: "Tengen (Center Point)", zh: "黑占天元"),
                    note: LText(en: "On 9×9, the center radiates influence toward every corner at once.", zh: "在9路小棋盘上，天元一步即可辐射四个角部。")
                ),
                JosekiStep(
                    id: 2, point: GoPoint(row: 2, col: 4), color: .white,
                    title: LText(en: "Approach from Above", zh: "白三路挂靠"),
                    note: LText(en: "White stakes out the upper third line, challenging Black's center stone.", zh: "白棋在上方三路落子，抢占实地并试探黑棋方向。")
                ),
                JosekiStep(
                    id: 3, point: GoPoint(row: 4, col: 2), color: .black,
                    title: LText(en: "Claim the Left Side", zh: "黑守左边"),
                    note: LText(en: "Black anchors the left side with a one-space jump from Tengen.", zh: "黑棋从天元向左一间跳，稳固左侧领地。")
                ),
                JosekiStep(
                    id: 4, point: GoPoint(row: 2, col: 2), color: .white,
                    title: LText(en: "Press the Top-Left Corner", zh: "白占左上星位"),
                    note: LText(en: "White claims the top-left 3-3 point, linking with the upper stone.", zh: "白棋占左上三三，与上方白子呼应围空。")
                ),
                JosekiStep(
                    id: 5, point: GoPoint(row: 3, col: 2), color: .black,
                    title: LText(en: "Attach & Push Up", zh: "黑棋顶住"),
                    note: LText(en: "Black pushes upward to keep White from expanding into the left side.", zh: "黑棋向上顶住，阻止白棋继续向左边扩张。")
                ),
                JosekiStep(
                    id: 6, point: GoPoint(row: 3, col: 3), color: .white,
                    title: LText(en: "Hane Between Stones", zh: "白棋扳出"),
                    note: LText(en: "White plays a sharp hane to stay connected and pressure Black's center.", zh: "白棋扳出争先，保持上方联络的同时压迫黑棋中腹。")
                ),
                JosekiStep(
                    id: 7, point: GoPoint(row: 3, col: 4), color: .black,
                    title: LText(en: "Cross-Cut Counter", zh: "黑棋反断"),
                    note: LText(en: "Black cuts back directly! Both sides now enter a balanced tactical middlegame.", zh: "黑棋强硬反断，双方进入势均力敌的中盘攻防。")
                )
            ]
        ),

        // 3. Star Point Knight's Approach (13x13 corner)
        JosekiPattern(
            id: "jos_star_keima",
            boardSize: 13,
            category: LText(en: "Corner Joseki", zh: "角部定式"),
            name: LText(en: "Star Point Knight's Approach", zh: "星位小飞挂·小飞应"),
            traditionalTerm: "星位小飞挂 · Keima Approach",
            summary: LText(
                en: "The gentlest, most peaceful corner joseki in Go: Black defends the corner with a knight's move and White settles smoothly on the side.",
                zh: "最平和稳健的星位入门定式：黑棋小飞守角，白棋拆二安身，初学者实战最易掌握。"
            ),
            steps: [
                JosekiStep(
                    id: 1, point: GoPoint(row: 3, col: 9), color: .black,
                    title: LText(en: "Star Point (4-4)", zh: "黑占星位"),
                    note: LText(en: "Black opens on the upper-right star point.", zh: "黑棋占据右上星位。")
                ),
                JosekiStep(
                    id: 2, point: GoPoint(row: 2, col: 6), color: .white,
                    title: LText(en: "Knight's Approach (Keima)", zh: "白棋小飞挂"),
                    note: LText(en: "White approaches from a knight's-move distance along the 3rd line.", zh: "白棋在三路小飞挂角，轻灵地试探黑棋。")
                ),
                JosekiStep(
                    id: 3, point: GoPoint(row: 5, col: 10), color: .black,
                    title: LText(en: "Knight's Enclosure", zh: "黑棋小飞守角"),
                    note: LText(en: "Black secures the entire corner and right-side territory in one graceful move.", zh: "黑棋向右下方小飞守角，一举稳固右上角与右边实地。")
                ),
                JosekiStep(
                    id: 4, point: GoPoint(row: 2, col: 3), color: .white,
                    title: LText(en: "Two-Space Base (Hiraki)", zh: "白棋拆二安定"),
                    note: LText(en: "White extends two intersections along the 3rd line to form a stable eye-making base!", zh: "白棋顺势向左拆二，在三路建立稳固根据地，定型完成。")
                )
            ]
        ),

        // 4. Komoku (3-4) High Approach & Kick
        JosekiPattern(
            id: "jos_komoku_approach",
            boardSize: 13,
            category: LText(en: "Corner Joseki", zh: "角部定式"),
            name: LText(en: "Komoku (3-4) High Approach", zh: "小目一间高挂定型"),
            traditionalTerm: "小目高挂 · Komoku High Approach",
            summary: LText(
                en: "Against the territory-focused 3-4 point, White approaches high on the 4th line and builds flexible side shape.",
                zh: "面对注重实地的三四位小目，白棋采用四路一间高挂，构筑轻灵的边部阵形。"
            ),
            steps: [
                JosekiStep(
                    id: 1, point: GoPoint(row: 3, col: 10), color: .black,
                    title: LText(en: "Komoku (3-4 Point)", zh: "黑占小目（3-4）"),
                    note: LText(en: "Black occupies the 3-4 intersection, emphasizing solid corner territory.", zh: "黑棋占据小目，比星位更偏重守角实地。")
                ),
                JosekiStep(
                    id: 2, point: GoPoint(row: 3, col: 7), color: .white,
                    title: LText(en: "One-Space High Approach", zh: "白一间高挂"),
                    note: LText(en: "White approaches high on the 4th line to keep center influence.", zh: "白棋四路一间高挂，意图压制黑棋并向中腹发展。")
                ),
                JosekiStep(
                    id: 3, point: GoPoint(row: 2, col: 8), color: .black,
                    title: LText(en: "Diagonal Under-Defense", zh: "黑棋尖顶守角"),
                    note: LText(en: "Black slides under along the 3rd line to protect the corner.", zh: "黑棋在三路稳健补角，防止白棋点入角内。")
                ),
                JosekiStep(
                    id: 4, point: GoPoint(row: 2, col: 5), color: .white,
                    title: LText(en: "Knight's Extension", zh: "白棋拆边安定"),
                    note: LText(en: "White expands to the 3rd line to secure a comfortable base on top.", zh: "白棋顺势向左拆边，既安定自身又限制黑棋上边发展。")
                ),
                JosekiStep(
                    id: 5, point: GoPoint(row: 5, col: 10), color: .black,
                    title: LText(en: "One-Space Jump Down", zh: "黑棋拆边守势"),
                    note: LText(en: "Black completes a clean territory base down the right side.", zh: "黑棋沿右边拆一，角边实地扎实饱满。")
                )
            ]
        ),

        // 5. Cross-Cut & Extend Proverb
        JosekiPattern(
            id: "jos_crosscut",
            boardSize: 9,
            category: LText(en: "Fighting Shape", zh: "实战常型"),
            name: LText(en: "Extend from a Cross-Cut", zh: "扭十字长一方"),
            traditionalTerm: "扭十字长一方 · Extend from Crosscut",
            summary: LText(
                en: "One of Go's golden fighting proverbs: when four stones lock in a 2×2 cross-cut, extend rather than playing a hasty atari!",
                zh: "围棋格言“扭十字长一方”：当四子形成扭十字缠斗时，稳健长出增加气数往往远胜盲目打吃！"
            ),
            initialRows: [
                ".........",
                ".........",
                ".........",
                "...XO....",
                "...OX....",
                ".........",
                ".........",
                ".........",
                "........."
            ],
            steps: [
                JosekiStep(
                    id: 1, point: GoPoint(row: 4, col: 5), color: .black,
                    title: LText(en: "Extend to Gain Liberties", zh: "黑棋稳健长出"),
                    note: LText(en: "Extending gives Black's stone 5 liberties instead of 2 and threatens the White stone above!", zh: "黑棋向右长出，自身气数立刻暴增至5口气，同时威慑上方白子！")
                ),
                JosekiStep(
                    id: 2, point: GoPoint(row: 3, col: 5), color: .white,
                    title: LText(en: "White Extends in Parallel", zh: "白棋跟着长出"),
                    note: LText(en: "White must also extend to stay ahead in the liberty race.", zh: "白棋同样需要长出维持气数，避免被黑棋一口气包抄。")
                ),
                JosekiStep(
                    id: 3, point: GoPoint(row: 5, col: 3), color: .black,
                    title: LText(en: "Atari the Isolated Stone", zh: "黑棋顺势打吃孤子"),
                    note: LText(en: "Now that Black's right side is strong, Black pressures White's single stone on the left!", zh: "己方稳固后再回头打吃左侧落单白子，攻守节奏完美。")
                ),
                JosekiStep(
                    id: 4, point: GoPoint(row: 4, col: 2), color: .white,
                    title: LText(en: "White Escapes Left", zh: "白棋向左逃出"),
                    note: LText(en: "White extends away from atari to preserve fighting chances.", zh: "白棋长出脱险，双方各得其所。")
                ),
                JosekiStep(
                    id: 5, point: GoPoint(row: 2, col: 4), color: .black,
                    title: LText(en: "Hane at the Head of Two!", zh: "二子头必扳"),
                    note: LText(en: "Black finishes with the classic \"Hane at the head of two stones\", seizing center momentum!", zh: "黑棋顺势在白棋两子之头扳下（二子头必扳），全局气势如虹！")
                )
            ]
        ),

        // 6. Hane at the Head of Two Stones
        JosekiPattern(
            id: "jos_two_stone_hane",
            boardSize: 9,
            category: LText(en: "Fighting Shape", zh: "实战常型"),
            name: LText(en: "Hane at the Head of Two", zh: "二子头必扳常型"),
            traditionalTerm: "二子头必扳 · Head of Two Stones",
            summary: LText(
                en: "When two walls push side by side, bending around the head of two enemy stones cramps their shape and expands yours.",
                zh: "双方并行推进时，在对方两子之头果断拐头扳住，能大幅压缩对手气数并夺得外势。"
            ),
            initialRows: [
                ".........",
                ".........",
                ".........",
                "...XO....",
                "...XO....",
                ".........",
                ".........",
                ".........",
                "........."
            ],
            steps: [
                JosekiStep(
                    id: 1, point: GoPoint(row: 2, col: 4), color: .black,
                    title: LText(en: "Hane at the Head!", zh: "黑棋二子头扳"),
                    note: LText(en: "Black wraps around the top of White's two stones, cramping their liberties and claiming the upper sector.", zh: "黑棋精准扳在白棋两子之头，抢占高地并迫使白棋落入被动。")
                ),
                JosekiStep(
                    id: 2, point: GoPoint(row: 2, col: 3), color: .white,
                    title: LText(en: "White Counter-Hanes", zh: "白棋反扳抵抗"),
                    note: LText(en: "White tries to push back with a counter-hane.", zh: "白棋不甘被封锁，选择反扳抵抗。")
                ),
                JosekiStep(
                    id: 3, point: GoPoint(row: 1, col: 3), color: .black,
                    title: LText(en: "Black Extends Firmly", zh: "黑棋稳健长出"),
                    note: LText(en: "Black stays connected and pushes White's stones into a cramped shape.", zh: "黑棋顺势长出，保持自身无断点。")
                ),
                JosekiStep(
                    id: 4, point: GoPoint(row: 2, col: 5), color: .white,
                    title: LText(en: "White Must Fix the Cut", zh: "白棋被迫退守补断"),
                    note: LText(en: "White retreats to protect the cutting point, giving Black dominant outer shape!", zh: "白棋只得回手补断，黑棋成功占据宽广外势！")
                )
            ]
        ),

        // 7. Bamboo Joint & Tiger's Mouth Defense
        JosekiPattern(
            id: "jos_bamboo_shape",
            boardSize: 9,
            category: LText(en: "Shape Clinic", zh: "好形典范"),
            name: LText(en: "Bamboo Joint Connection", zh: "竹节连接与防断"),
            traditionalTerm: "双（竹节）· Bamboo Joint",
            summary: LText(
                en: "See why the Bamboo Joint is virtually uncuttable: whichever gap White probes, Black connects effortlessly on the other.",
                zh: "体会“竹节连接”为何固若金汤：无论白棋从哪一口冲断，黑棋补另一口即可稳稳相连。"
            ),
            initialRows: [
                ".........",
                ".........",
                "...X.X...",
                "...X.X...",
                ".........",
                ".........",
                ".........",
                ".........",
                "........."
            ],
            steps: [
                JosekiStep(
                    id: 1, point: GoPoint(row: 1, col: 4), color: .white,
                    title: LText(en: "White Peeps at the Top", zh: "白棋上方试探"),
                    note: LText(en: "White approaches the top gap of Black's Bamboo Joint trying to push through.", zh: "白棋从上方逼近黑棋竹节空口，企图强行冲断。")
                ),
                JosekiStep(
                    id: 2, point: GoPoint(row: 2, col: 4), color: .black,
                    title: LText(en: "Black Connects Solidly!", zh: "黑棋从容粘住"),
                    note: LText(en: "Black simply blocks on the probed side — now all 5 Black stones are united cleanly!", zh: "黑棋迎头挡住，五颗黑子立刻连成一体，白棋毫无破绽可乘。")
                ),
                JosekiStep(
                    id: 3, point: GoPoint(row: 4, col: 4), color: .white,
                    title: LText(en: "White Tests Underneath", zh: "白棋转攻下方"),
                    note: LText(en: "Even if White tries pushing from below as well, the lower gap is completely protected.", zh: "即便白棋再从下方试探，竹节的下口依然稳如泰山。")
                ),
                JosekiStep(
                    id: 4, point: GoPoint(row: 3, col: 4), color: .black,
                    title: LText(en: "Ironclad Connection", zh: "固若金汤"),
                    note: LText(en: "Black seals the lower point — notice how a Bamboo Joint guarantees connection without wasting moves prematurely!", zh: "黑棋稳稳补牢！记住：平常无需提前填满竹节，等对手来冲再应手即可。")
                )
            ]
        ),

        // 8. Kobayashi-Style 13x13 Balanced Opening
        JosekiPattern(
            id: "jos_13x13_opening",
            boardSize: 13,
            category: LText(en: "Full Opening", zh: "全局布局"),
            name: LText(en: "Golden Corners, Silver Sides", zh: "13路金角银边布局"),
            traditionalTerm: "金角银边布局 · Balanced Fuseki",
            summary: LText(
                en: "A model 6-move 13×13 opening demonstrating how both sides claim corners first, then expand into wide side extensions.",
                zh: "标准13路开局六手示范：先占四角（金角），再拆边构筑阵地（银边），节奏清晰明快。"
            ),
            steps: [
                JosekiStep(
                    id: 1, point: GoPoint(row: 3, col: 9), color: .black,
                    title: LText(en: "Corner 1: Star Point", zh: "第1手：右上星位"),
                    note: LText(en: "Open in a corner first — corners require the fewest stones to enclose territory.", zh: "开局先占角，角部只需两面围墙就能成空，效率最高。")
                ),
                JosekiStep(
                    id: 2, point: GoPoint(row: 9, col: 3), color: .white,
                    title: LText(en: "Corner 2: Opposite Star", zh: "第2手：左下星位"),
                    note: LText(en: "White claims the opposite corner symmetrically.", zh: "白棋占据对角星位，针锋相对。")
                ),
                JosekiStep(
                    id: 3, point: GoPoint(row: 9, col: 9), color: .black,
                    title: LText(en: "Corner 3: Komoku (3-4)", zh: "第3手：右下星位构成双星"),
                    note: LText(en: "Black takes two star points along the right side (Sanrensei / parallel framework).", zh: "黑棋连占右侧两星，准备向右边连片围空。")
                ),
                JosekiStep(
                    id: 4, point: GoPoint(row: 3, col: 3), color: .white,
                    title: LText(en: "Corner 4: Complete the Corners", zh: "第4手：左上星位"),
                    note: LText(en: "White takes the last open corner so neither side monopolizes three corners.", zh: "白棋占最后一个空角，防止黑棋形成三角阵势。")
                ),
                JosekiStep(
                    id: 5, point: GoPoint(row: 6, col: 9), color: .black,
                    title: LText(en: "Side Extension (Sanrensei!)", zh: "第5手：右边三连星"),
                    note: LText(en: "With all four corners occupied, Black expands onto the side to link both right corners!", zh: "四角占毕转战边线！黑棋落于右边星位，形成气势恢宏的“三连星”。")
                ),
                JosekiStep(
                    id: 6, point: GoPoint(row: 6, col: 3), color: .white,
                    title: LText(en: "White Mirrors on the Left", zh: "第6手：左边三连星"),
                    note: LText(en: "White establishes an equally harmonious framework on the left side — a textbook balanced opening!", zh: "白棋在左侧同样连成三连星，布局堂堂正正，接下来即可展开精彩中盘！")
                )
            ]
        )
    ]
}
