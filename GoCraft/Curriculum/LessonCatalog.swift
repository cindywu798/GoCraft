import Foundation

public enum LessonCatalog {
    public static let chapters: [GoChapter] = [
        // MARK: - Chapter 1: First Stones & Liberties
        GoChapter(
            id: "ch1",
            number: 1,
            title: LText(en: "First Stones & Liberties", zh: "初识手谈 · 气与提子"),
            subtitle: LText(en: "Intersections, breathing space, atari, and capturing", zh: "交叉点落子、数气连接、打吃提子与禁入点"),
            sealChar: "气",
            iconName: "circle.circle.fill",
            lessons: [
                GoLesson(
                    id: "ch1_l1",
                    chapterNumber: 1,
                    orderInChapter: 1,
                    title: LText(en: "Intersections & Star Points", zh: "交叉点与星位"),
                    subtitle: LText(en: "Stones live on line crossings, never inside squares", zh: "棋子落在横竖线的交叉点上，星位是全局坐标"),
                    keyTerm: LText(en: "Hoshi (Star Point)", zh: "星位 · 天元"),
                    estimatedMinutes: 2,
                    steps: [
                        GoLessonStep(
                            id: "ch1_l1_s1",
                            boardRows: [
                                ".....",
                                ".....",
                                ".....",
                                ".....",
                                "....."
                            ],
                            title: LText(en: "Place Your First Stone on Tengen", zh: "第一手：落子天元"),
                            prompt: LText(
                                en: "In Go (Weiqi), stones sit on line intersections rather than inside squares. Tap the glowing center star point (Tengen) to place your first Black stone.",
                                zh: "围棋的棋子落在横竖线的交叉点上，而不是格子里。点击棋盘中央带标记的“天元”落第一颗黑子。"
                            ),
                            hint: LText(en: "Tap the exact center intersection (C3).", zh: "点击棋盘正中央的交叉点（C3）。"),
                            successNote: LText(en: "Beautiful! Black always plays first in an even game of Go.", zh: "漂亮！分先对局中，永远由黑棋先行第一手。"),
                            expectedMoves: [GoPoint(row: 2, col: 2)],
                            markers: [BoardMarker(point: GoPoint(row: 2, col: 2), kind: .vitalGlow, tint: .vermilion)]
                        ),
                        GoLessonStep(
                            id: "ch1_l1_s2",
                            boardRows: [
                                ".......",
                                ".......",
                                ".......",
                                ".......",
                                ".......",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Claim a Corner Star Point", zh: "抢占角部星位"),
                            prompt: LText(
                                en: "Corner star points (Hoshi) are the strongest opening anchors. Tap any of the 4 marked corner star points.",
                                zh: "角部星位（小黑点）是开局最稳健的战略据点。点击任意一个带标记的角部星位。"
                            ),
                            hint: LText(en: "Tap any of the four corner star dots (C5, E5, C3, or E3).", zh: "点击四个角上带有金圈标记的星位之一。"),
                            successNote: LText(en: "Well done! Star points balance fast corner territory and center influence.", zh: "很好！星位兼顾角部实地与外势发展，是最经典的开局落点。"),
                            expectedMoves: [
                                GoPoint(row: 2, col: 2), GoPoint(row: 2, col: 4),
                                GoPoint(row: 4, col: 2), GoPoint(row: 4, col: 4)
                            ],
                            markers: [
                                BoardMarker(point: GoPoint(row: 2, col: 2), kind: .circle, tint: .gold),
                                BoardMarker(point: GoPoint(row: 2, col: 4), kind: .circle, tint: .gold),
                                BoardMarker(point: GoPoint(row: 4, col: 2), kind: .circle, tint: .gold),
                                BoardMarker(point: GoPoint(row: 4, col: 4), kind: .circle, tint: .gold)
                            ]
                        )
                    ]
                ),
                GoLesson(
                    id: "ch1_l2",
                    chapterNumber: 1,
                    orderInChapter: 2,
                    title: LText(en: "Liberties & Connecting", zh: "数气与棋子连接"),
                    subtitle: LText(en: "Connected stones share liberties along straight lines", zh: "直线相连的同色棋子共享气数，连为一体"),
                    keyTerm: LText(en: "Liberty (Qi)", zh: "气 · 连接"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch1_l2_s1",
                            boardRows: [
                                ".....",
                                ".....",
                                "..X..",
                                ".....",
                                "....."
                            ],
                            title: LText(en: "Grow from 4 to 6 Liberties", zh: "连子增气：4口气变6口气"),
                            prompt: LText(
                                en: "This center stone has 4 empty neighbors — its 4 liberties (jade dots). Play on any liberty to connect into a 2-stone chain with 6 liberties!",
                                zh: "中央黑子上下左右共有 4 个紧邻空点，称为 4 口“气”（青色圆点）。点击任意一口气落子相连，让两子共享 6 口气！"
                            ),
                            hint: LText(en: "Tap directly up, down, left, or right of the Black stone.", zh: "点击黑子正上、下、左、右紧邻的任意交叉点。"),
                            successNote: LText(en: "Great! Orthogonally adjacent stones unite into one chain and share all liberties.", zh: "太棒了！直线相邻的同色棋子合为一体，共享彼此的所有气数。"),
                            expectedMoves: [
                                GoPoint(row: 1, col: 2), GoPoint(row: 3, col: 2),
                                GoPoint(row: 2, col: 1), GoPoint(row: 2, col: 3)
                            ],
                            markers: [
                                BoardMarker(point: GoPoint(row: 1, col: 2), kind: .libertyDot, tint: .jade),
                                BoardMarker(point: GoPoint(row: 3, col: 2), kind: .libertyDot, tint: .jade),
                                BoardMarker(point: GoPoint(row: 2, col: 1), kind: .libertyDot, tint: .jade),
                                BoardMarker(point: GoPoint(row: 2, col: 3), kind: .libertyDot, tint: .jade)
                            ]
                        ),
                        GoLessonStep(
                            id: "ch1_l2_s2",
                            boardRows: [
                                ".....",
                                "..O..",
                                ".X.X.",
                                "..O..",
                                "....."
                            ],
                            title: LText(en: "Bridge the Gap Solidly", zh: "粘住防断"),
                            prompt: LText(
                                en: "Separated stones do not share liberties! White threatens to slice right through the middle. Connect solidly between your two stones.",
                                zh: "隔开的两颗黑子并未相连！白棋正瞄准中间切入。点击中间的交叉点，将两颗黑子牢牢粘成一块！"
                            ),
                            hint: LText(en: "Connect solidly at the center point (C3).", zh: "落子在正中央（C3）将左右黑子粘连。"),
                            successNote: LText(en: "Solid connection! All three Black stones now breathe together as one safe group.", zh: "坚实连接！三颗黑子连成整体，彻底消除被切断的隐患。"),
                            expectedMoves: [GoPoint(row: 2, col: 2)],
                            markers: [BoardMarker(point: GoPoint(row: 2, col: 2), kind: .triangle, tint: .jade)]
                        )
                    ]
                ),
                GoLesson(
                    id: "ch1_l3",
                    chapterNumber: 1,
                    orderInChapter: 3,
                    title: LText(en: "Atari & Capture", zh: "打吃与提子"),
                    subtitle: LText(en: "Fill a group's last liberty to lift it off the board", zh: "填满对方棋块的最后一口气即可提走"),
                    keyTerm: LText(en: "Atari & Capture", zh: "打吃 · 提子"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch1_l3_s1",
                            boardRows: [
                                ".....",
                                "..X..",
                                ".XOX.",
                                ".....",
                                "....."
                            ],
                            title: LText(en: "Capture a Stone in Atari", zh: "提吃最后一口气"),
                            prompt: LText(
                                en: "The White stone is in Atari — only 1 liberty remains! Fill its final liberty to capture and remove it.",
                                zh: "中央白子只剩最后一口气，正处于“打吃”状态！填上它仅存的气将其提走。"
                            ),
                            hint: LText(en: "Tap right below the White stone (C2).", zh: "点击白子正下方的交叉点（C2）。"),
                            successNote: LText(en: "Captured! The White stone is immediately lifted from the goban.", zh: "提子成功！当棋块气数为零时，立刻从棋盘上提走。"),
                            expectedMoves: [GoPoint(row: 3, col: 2)],
                            markers: [BoardMarker(point: GoPoint(row: 3, col: 2), kind: .vitalGlow, tint: .vermilion)]
                        ),
                        GoLessonStep(
                            id: "ch1_l3_s2",
                            boardRows: [
                                "..X..",
                                ".XOX.",
                                ".XOX.",
                                ".....",
                                "....."
                            ],
                            title: LText(en: "Capture an Entire Chain", zh: "整块提吃两子"),
                            prompt: LText(
                                en: "Connected stones share one fate! These two White stones have only 1 liberty left together. Capture both in one move.",
                                zh: "相连的棋子同生死！这两颗白子合在一起只剩最后一口气，一手即可全部提掉。"
                            ),
                            hint: LText(en: "Close the final liberty directly beneath the two White stones (C2).", zh: "点击两颗白子最下方的最后一口气（C2）。"),
                            successNote: LText(en: "Double capture! Capturing a chain lifts every connected stone at once.", zh: "一口气提掉两子！这就是连通棋块“一荣俱荣，一损俱损”的道理。"),
                            expectedMoves: [GoPoint(row: 3, col: 2)],
                            markers: [BoardMarker(point: GoPoint(row: 3, col: 2), kind: .circle, tint: .vermilion)]
                        ),
                        GoLessonStep(
                            id: "ch1_l3_s3",
                            boardRows: [
                                ".XO..",
                                "..X..",
                                ".....",
                                ".....",
                                "....."
                            ],
                            title: LText(en: "Edge Stones Have Fewer Liberties", zh: "边线吃子：天然墙壁"),
                            prompt: LText(
                                en: "Stones on the edge start with only 3 liberties (corners only 2!). This edge White stone is already in atari — capture it!",
                                zh: "棋盘边缘也是天然的“墙壁”！边线单子天生只有 3 口气，此时白子仅剩一口气，立刻提吃！"
                            ),
                            hint: LText(en: "Tap on the top edge directly right of White (D5).", zh: "点击白子右侧的边线交叉点（D5）。"),
                            successNote: LText(en: "Smart! Using the edge of the board lets you capture with fewer stones.", zh: "漂亮！善用棋盘边缘与角落，可以用更少的棋子包围对手。"),
                            expectedMoves: [GoPoint(row: 0, col: 3)]
                        )
                    ]
                ),
                GoLesson(
                    id: "ch1_l4",
                    chapterNumber: 1,
                    orderInChapter: 4,
                    title: LText(en: "Escaping Atari & Capture Rule", zh: "长出逃子与提子优先"),
                    subtitle: LText(en: "Rescue stones in danger and learn why capture beats suicide", zh: "被打吃时如何长出增气，以及“提子非禁入”规则"),
                    keyTerm: LText(en: "Extend & Suicide Rule", zh: "长出 · 禁入点"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch1_l4_s1",
                            boardRows: [
                                ".....",
                                "..O..",
                                ".OX..",
                                "..O..",
                                "....."
                            ],
                            title: LText(en: "Escape Atari by Extending", zh: "长出逃生"),
                            prompt: LText(
                                en: "Your Black stone is in Atari with only 1 liberty! Play on your last liberty to extend and jump to 3 liberties.",
                                zh: "你的黑子已被白棋三面包围，只剩最后一口气！沿着唯一的气长出一步，气数立刻暴涨到 3 口！"
                            ),
                            hint: LText(en: "Extend one step to the right (D3).", zh: "向右长出一步（D3）。"),
                            successNote: LText(en: "Safe! Extending from 1 liberty to 3 rescues your stone cleanly.", zh: "脱险成功！从 1 口气长出变成 3 口气，再也不怕立刻被提。"),
                            expectedMoves: [GoPoint(row: 2, col: 3)],
                            markers: [BoardMarker(point: GoPoint(row: 2, col: 3), kind: .circle, tint: .jade)]
                        ),
                        GoLessonStep(
                            id: "ch1_l4_s2",
                            boardRows: [
                                ".OX..",
                                "OX...",
                                "X....",
                                ".....",
                                "....."
                            ],
                            title: LText(en: "Capture Overrides Suicide!", zh: "提子优先于禁入点"),
                            prompt: LText(
                                en: "Normally playing on a zero-liberty point is illegal (suicide). Here, however, playing the corner (A5) captures TWO White stones at once — making it completely legal!",
                                zh: "通常不能往毫无气数的“禁入点”落子；但如果落子能立刻提掉对方棋子，就完全合法！点击左上角（A5）一举提吃两颗白子！"
                            ),
                            hint: LText(en: "Tap the top-left corner intersection (A5).", zh: "点击最左上角的交叉点（A5）。"),
                            successNote: LText(en: "Exact! Capturing resolves before checking suicide, giving your new stone 2 fresh liberties.", zh: "精准！先提子后数气，黑子落角后立刻获得 2 口新气。"),
                            expectedMoves: [GoPoint(row: 0, col: 0)],
                            markers: [BoardMarker(point: GoPoint(row: 0, col: 0), kind: .vitalGlow, tint: .vermilion)]
                        )
                    ]
                )
            ]
        ),

        // MARK: - Chapter 2: Core Capture Techniques
        GoChapter(
            id: "ch2",
            number: 2,
            title: LText(en: "Core Capture Techniques", zh: "基本吃子手筋"),
            subtitle: LText(en: "Double Atari, Ladder, Net, and Snapback", zh: "围棋四大经典吃子法：双打吃、征子、枷吃与倒扑"),
            sealChar: "筋",
            iconName: "sparkles",
            lessons: [
                GoLesson(
                    id: "ch2_l1",
                    chapterNumber: 2,
                    orderInChapter: 1,
                    title: LText(en: "Double Atari", zh: "双打吃"),
                    subtitle: LText(en: "Threaten two separate groups with one devastating stone", zh: "一子两用，同时打吃对方两块棋令其顾此失彼"),
                    keyTerm: LText(en: "Double Atari", zh: "双打吃"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch2_l1_s1",
                            boardRows: [
                                ".......",
                                "...X...",
                                "...OX..",
                                "....OX.",
                                ".......",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Strike the Shared Liberty", zh: "瞄准共用之气"),
                            prompt: LText(
                                en: "Both White stones have 2 liberties and share one crucial intersection between them. Find the Double Atari move!",
                                zh: "两颗白子各自只剩 2 口气，且共用同一处关键气点。落下一子同时打吃两颗白子！"
                            ),
                            hint: LText(en: "Play at the intersection touching both White stones (D4).", zh: "落子在同时紧挨两颗白子的交叉点（D4）。"),
                            successNote: LText(en: "Double Atari! White can save at most one stone, leaving the other for you.", zh: "精彩的双打吃！白棋最多只能逃出一颗，另一颗必成囊中之物。"),
                            expectedMoves: [GoPoint(row: 3, col: 3)]
                        ),
                        GoLessonStep(
                            id: "ch2_l1_s2",
                            boardRows: [
                                ".......",
                                "..X.X..",
                                ".XO.OX.",
                                ".......",
                                ".......",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Wedge Double Atari", zh: "中间挖断双打吃"),
                            prompt: LText(
                                en: "Wedge directly between the two 2-liberty White stones to put both in Atari simultaneously!",
                                zh: "左右两颗白子均只有 2 口气。直接切入两者正中间，发动致命双打吃！"
                            ),
                            hint: LText(en: "Wedge right between the two White stones (D5).", zh: "直接楔入两颗白子正中间（D5）。"),
                            successNote: LText(en: "Clean! Your stone has 2 liberties while both White stones drop to 1 liberty.", zh: "干脆利落！黑子自身有 2 口气，左右白子同时告急。"),
                            expectedMoves: [GoPoint(row: 2, col: 3)]
                        )
                    ]
                ),
                GoLesson(
                    id: "ch2_l2",
                    chapterNumber: 2,
                    orderInChapter: 2,
                    title: LText(en: "The Ladder (Shicho)", zh: "征子（扭羊头）"),
                    subtitle: LText(en: "Chase an escaping stone diagonally into the board edge", zh: "连续斜向打吃，将逃子一路赶到边线全歼"),
                    keyTerm: LText(en: "Ladder (Shicho)", zh: "征子"),
                    estimatedMinutes: 4,
                    steps: [
                        GoLessonStep(
                            id: "ch2_l2_s1",
                            boardRows: [
                                ".......",
                                "..XX...",
                                ".XO....",
                                ".......",
                                ".......",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Start the Ladder in the Right Direction", zh: "选对方向发动征子"),
                            prompt: LText(
                                en: "White's stone has 2 liberties. Atari from BELOW so White is forced right beneath your helper stone at D6, launching a Ladder!",
                                zh: "白子有两口气。从下方打吃，把白棋逼向己方援子方向，发动经典的“征子”！"
                            ),
                            hint: LText(en: "Play directly below White (C4).", zh: "下在白子正下方（C4），把白棋往右侧逼迫。"),
                            successNote: LText(en: "Perfect! Even after White runs to D5, White STILL has only 2 liberties!", zh: "方向完全正确！白棋逃出一步后依然只有两口气，已落入征子轨道！"),
                            expectedMoves: [GoPoint(row: 3, col: 2)],
                            followUpMoves: [GoPoint(row: 2, col: 3)]
                        ),
                        GoLessonStep(
                            id: "ch2_l2_s2",
                            boardRows: [
                                ".......",
                                "..XX...",
                                ".XOO...",
                                "..X....",
                                ".......",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Keep Chasing Step by Step!", zh: "步步紧逼继续征子"),
                            prompt: LText(
                                en: "Continue the ladder! Keep White's chain stuck at 1 liberty by playing the next 2 zigzag ataris.",
                                zh: "趁胜追击！始终把白棋压在 1 口气，连续下出接下来的两步扭羊头征子！"
                            ),
                            hint: LText(en: "First block on the right (E5), then after White runs down, block below (D3).", zh: "先从右侧打吃（E5），白棋向下长出后再从下方打吃（D3）。"),
                            successNote: LText(en: "Textbook ladder! Alternating side and bottom ataris marches White straight into the edge.", zh: "教科书级的扭羊头征子！只要前方没有白方引征子，白棋插翅难逃。"),
                            expectedMoves: [GoPoint(row: 2, col: 4)],
                            followUpMoves: [GoPoint(row: 3, col: 3), GoPoint(row: 4, col: 3)]
                        )
                    ]
                ),
                GoLesson(
                    id: "ch2_l3",
                    chapterNumber: 2,
                    orderInChapter: 3,
                    title: LText(en: "The Net (Geta)", zh: "枷吃（关门吃）"),
                    subtitle: LText(en: "Trap a stone softly without touching it directly", zh: "凌空一罩封死退路，不紧气却让对手无路可逃"),
                    keyTerm: LText(en: "Net (Geta)", zh: "枷吃"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch2_l3_s1",
                            boardRows: [
                                ".......",
                                ".......",
                                "...XX..",
                                "..XO...",
                                "..X....",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Cast the Diagonal Net", zh: "凌空一枷罩死白子"),
                            prompt: LText(
                                en: "Instead of pushing White directly, cast a loose Net diagonally across White's escape path so every escape runs into a wall!",
                                zh: "不必直接贴身打吃！在白子的斜前方凌空落下一子（枷吃），无论白棋往右冲还是往下冲都会撞进包围网！"
                            ),
                            hint: LText(en: "Play diagonally down-right from the White stone (E3).", zh: "下在白子的右下方斜角交叉点（E3）。"),
                            successNote: LText(en: "Masterful Net! Both of White's escape doors now lead straight into dead ends.", zh: "妙手枷吃！白子左右两扇门都被轻轻罩住，彻底失去自由。"),
                            expectedMoves: [GoPoint(row: 4, col: 4)]
                        ),
                        GoLessonStep(
                            id: "ch2_l3_s2",
                            boardRows: [
                                ".......",
                                ".......",
                                "...XX..",
                                "..XOO..",
                                "..X.X..",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Close the Net Door", zh: "关门打狗：封锁突破口"),
                            prompt: LText(
                                en: "White tried to push out to the right! Block the head of White's push to put the group into Atari.",
                                zh: "白棋企图向右强行冲出枷吃包围网！立刻迎头挡住，将其打成一口气！"
                            ),
                            hint: LText(en: "Block directly in front of the pushing White stone (F4).", zh: "紧贴冲出来的白子右侧迎头挡住（F4）。"),
                            successNote: LText(en: "Sealed tight! White has nowhere left to run.", zh: "天罗地网！白棋两头受阻，整块棋已成瓮中之鳖。"),
                            expectedMoves: [GoPoint(row: 3, col: 5)]
                        )
                    ]
                ),
                GoLesson(
                    id: "ch2_l4",
                    chapterNumber: 2,
                    orderInChapter: 4,
                    title: LText(en: "Snapback (Uttegaeshi)", zh: "倒扑（弃子反提）"),
                    subtitle: LText(en: "Sacrifice one stone to recapture the whole enemy group", zh: "先弃一子送对方吃，紧接着反提整块白棋"),
                    keyTerm: LText(en: "Snapback", zh: "倒扑"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch2_l4_s1",
                            boardRows: [
                                "..OX.",
                                "OOOX.",
                                "XXX..",
                                ".....",
                                "....."
                            ],
                            title: LText(en: "Throw In & Snap Back!", zh: "一步扑入，反提五子！"),
                            prompt: LText(
                                en: "White's 4 stones have 2 liberties in the corner. Throw a Black stone onto B5! After White captures it, immediately play B5 again to capture ALL FIVE White stones!",
                                zh: "白棋四子在左上角仅有两口气。果断扑入 B5 送吃！待白棋提掉黑子后，立刻回提 B5，一举全歼五颗白子！"
                            ),
                            hint: LText(en: "Play B5 first; after White captures at A5, recapture immediately at B5!", zh: "先扑入 B5，白棋提吃后立刻在 B5 反提！"),
                            successNote: LText(en: "Incredible Snapback! Capturing 5 stones back does not repeat the board, so it is NOT a Ko.", zh: "精彩绝伦的倒扑！反提五子不会还原局面，不受打劫限制，可直接回提！"),
                            expectedMoves: [GoPoint(row: 0, col: 1)],
                            followUpMoves: [GoPoint(row: 0, col: 0), GoPoint(row: 0, col: 1)]
                        ),
                        GoLessonStep(
                            id: "ch2_l4_s2",
                            boardRows: [
                                ".......",
                                "..XXX..",
                                ".XOOOX.",
                                ".XO..X.",
                                ".XOOXX.",
                                "..XX...",
                                "......."
                            ],
                            title: LText(en: "Center Snapback", zh: "中腹倒扑手筋"),
                            prompt: LText(
                                en: "Snapbacks appear in the center too! Throw in at D4 to force White to capture, then immediately snap back to wipe out all 7 White stones.",
                                zh: "中腹同样常见倒扑！先向虎口扑入 D4 紧气，白棋提吃后立刻在 D4 回提全歼七子！"
                            ),
                            hint: LText(en: "Throw in at D4, then recapture at D4!", zh: "先扑入 D4，等白棋提吃后再回提 D4！"),
                            successNote: LText(en: "Awesome! Whenever an enemy Tiger's Mouth has no outside liberties, look for Snapback!", zh: "漂亮！只要对手虎口外围无气，随时留意“扑入倒扑”的杀招！"),
                            expectedMoves: [GoPoint(row: 3, col: 3)],
                            followUpMoves: [GoPoint(row: 3, col: 4), GoPoint(row: 3, col: 3)]
                        )
                    ]
                )
            ]
        ),

        // MARK: - Chapter 3: Ko & Tactical Combinations
        GoChapter(
            id: "ch3",
            number: 3,
            title: LText(en: "Ko & Tactical Tricks", zh: "打劫与进阶手筋"),
            subtitle: LText(en: "Ko rule, ko threats, rolling squeeze, and cutting", zh: "打劫禁全同、寻劫消劫、滚打包收与断连攻防"),
            sealChar: "劫",
            iconName: "arrow.triangle.2.circlepath",
            lessons: [
                GoLesson(
                    id: "ch3_l1",
                    chapterNumber: 3,
                    orderInChapter: 1,
                    title: LText(en: "Simple Ko & Recapture Rule", zh: "打劫与禁全同"),
                    subtitle: LText(en: "Why repeating the exact board position is forbidden", zh: "认识单子互提的“劫”，理解为何不能立刻提回"),
                    keyTerm: LText(en: "Ko (Dajie)", zh: "打劫"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch3_l1_s1",
                            boardRows: [
                                ".....",
                                ".XO..",
                                "XO.O.",
                                ".XO..",
                                "....."
                            ],
                            title: LText(en: "Initiate a Ko Capture", zh: "提劫形成打劫"),
                            prompt: LText(
                                en: "Black can capture the single White stone at B3 — creating a Ko! Tap C3 to capture it and notice how B3 becomes forbidden for White next turn.",
                                zh: "黑棋可以提掉 B3 的单颗白子形成“打劫”！点击 C3 提劫，注意提掉后原位会进入“禁全同”保护状态。"
                            ),
                            hint: LText(en: "Capture the White stone in atari by playing at C3.", zh: "落子于 C3 提掉正处于打吃的白子。"),
                            successNote: LText(en: "Ko captured! White cannot immediately retake at B3 — White must play a threat elsewhere first.", zh: "提劫成功！下一步白棋不得立刻在 B3 提回，必须先在别处寻劫。"),
                            expectedMoves: [GoPoint(row: 2, col: 2)],
                            markers: [BoardMarker(point: GoPoint(row: 2, col: 2), kind: .square, tint: .vermilion)]
                        ),
                        GoLessonStep(
                            id: "ch3_l1_s2",
                            boardRows: [
                                ".....",
                                ".XO..",
                                "X.XO.",
                                ".XO..",
                                "....."
                            ],
                            title: LText(en: "End the Ko (Connect!)", zh: "消劫：粘住彻底结束劫争"),
                            prompt: LText(
                                en: "Suppose White played elsewhere and it is Black's turn again! Fill the open Ko intersection to connect solidly and end the Ko forever.",
                                zh: "假设白棋脱先去了别处，现在又轮到黑棋！填上劫口牢牢粘住，彻底“消劫”！"
                            ),
                            hint: LText(en: "Connect on the empty Ko square B3.", zh: "填上空着的劫口 B3 完成消劫。"),
                            successNote: LText(en: "Ko resolved! Connecting ends the Ko battle permanently.", zh: "消劫成功！粘上之后劫争彻底结束，棋形固若金汤。"),
                            expectedMoves: [GoPoint(row: 2, col: 1)]
                        )
                    ]
                ),
                GoLesson(
                    id: "ch3_l2",
                    chapterNumber: 3,
                    orderInChapter: 2,
                    title: LText(en: "Playing a Ko Threat", zh: "找劫材（声东击西）"),
                    subtitle: LText(en: "Force an answer elsewhere before winning back the Ko", zh: "劫口禁入时，先在别处制造威胁逼迫对手应答"),
                    keyTerm: LText(en: "Ko Threat", zh: "劫材"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch3_l2_s1",
                            boardRows: [
                                ".......",
                                ".XO....",
                                "X.XO...",
                                ".XO....",
                                "....OO.",
                                "...OXO.",
                                "......."
                            ],
                            toPlay: .white,
                            koPoint: GoPoint(row: 2, col: 1),
                            title: LText(en: "Find a Ko Threat Elsewhere!", zh: "白棋寻劫：声东击西"),
                            prompt: LText(
                                en: "Black just took the Ko at C5, so B5 is marked forbidden for White right now! Play a Ko Threat in the bottom-right by capturing or threatening Black's trapped stone.",
                                zh: "黑棋刚刚提劫，现在白棋不能立刻回提带红叉的 B5！请在右下角打吃/提掉黑子，先在别处走一手！"
                            ),
                            hint: LText(en: "Play at E1 (row 6, col 4) to capture Black's stone at E2!", zh: "点击 E1 提掉右下角处于打吃的黑子！"),
                            successNote: LText(en: "Great Ko play! Because you played elsewhere, the Ko restriction lifts on your next turn.", zh: "漂亮！在别处下完一手后，劫口限制随即解除，下一轮就能合法提回！"),
                            expectedMoves: [GoPoint(row: 6, col: 4)],
                            markers: [BoardMarker(point: GoPoint(row: 2, col: 1), kind: .cross, tint: .vermilion)]
                        ),
                        GoLessonStep(
                            id: "ch3_l2_s2",
                            boardRows: [
                                ".......",
                                ".XO....",
                                "X.XO...",
                                ".XO....",
                                "....OO.",
                                "...O.O.",
                                "....O.."
                            ],
                            toPlay: .white,
                            title: LText(en: "Recapture the Ko!", zh: "提回劫口"),
                            prompt: LText(
                                en: "One turn has passed elsewhere, so the Ko point B5 is now LEGAL again! Recapture the Ko stone.",
                                zh: "经过别处一手交换后，劫口限制已经解除！立刻在 B5 提回黑子！"
                            ),
                            hint: LText(en: "Tap B5 to recapture the Ko.", zh: "点击 B5 提回劫子。"),
                            successNote: LText(en: "Well played! Now it is Black who must search for a Ko threat.", zh: "完美！现在轮到黑棋不能直接提回、必须去别处找劫材了。"),
                            expectedMoves: [GoPoint(row: 2, col: 1)]
                        )
                    ]
                ),
                GoLesson(
                    id: "ch3_l3",
                    chapterNumber: 3,
                    orderInChapter: 3,
                    title: LText(en: "Squeeze & Tightening", zh: "滚打包收与紧气"),
                    subtitle: LText(en: "Force enemy stones into a heavy clump with no liberties", zh: "步步紧气将对手压缩成笨重一团并全歼"),
                    keyTerm: LText(en: "Squeeze (Shibori)", zh: "紧气 · 滚打"),
                    estimatedMinutes: 4,
                    steps: [
                        GoLessonStep(
                            id: "ch3_l3_s1",
                            boardRows: [
                                ".......",
                                "..XXX..",
                                ".XOOX..",
                                ".XO.X..",
                                ".X..X..",
                                "..XX...",
                                "......."
                            ],
                            title: LText(en: "Atari & Finish the Squeeze", zh: "先打后紧：步步收网"),
                            prompt: LText(
                                en: "White's 3 stones have 2 liberties (D4 and C3). Atari from D4 so White is forced to extend into C3 with only 1 liberty left — then capture all 4!",
                                zh: "白棋三子仅剩 D4 与 C3 两口气。先在 D4 打吃，逼迫白棋长入 C3 自紧成一口气，再一举提光！"
                            ),
                            hint: LText(en: "First play D4; when White runs to C3, finish the capture at D3!", zh: "先落 D4 打吃，白棋逃到 C3 后立刻在 D3 提吃！"),
                            successNote: LText(en: "Textbook squeeze! White's escape actually left the entire group with 1 liberty.", zh: "行云流水！白棋越逃气越紧，最终整块被一网打尽。"),
                            expectedMoves: [GoPoint(row: 3, col: 3)],
                            followUpMoves: [GoPoint(row: 4, col: 2), GoPoint(row: 4, col: 3)]
                        ),
                        GoLessonStep(
                            id: "ch3_l3_s2",
                            boardRows: [
                                ".......",
                                ".XXXX..",
                                "XOOOX..",
                                "XO..X..",
                                "XOOOX..",
                                ".XXX...",
                                "......."
                            ],
                            title: LText(en: "Throw-In Squeeze", zh: "扑入紧气成倒扑"),
                            prompt: LText(
                                en: "White's 7 stones are sealed outside with only 2 inner liberties (C4 and D4). Throw in at C4 — when White captures at D4, snap right back to lift all 8 White stones!",
                                zh: "白棋七子外围全被封死，仅剩 C4、D4 两口内气。果断扑入 C4，待白棋提子后立即在 C4 回提全歼！"
                            ),
                            hint: LText(en: "Play inside at C4, then after White captures at D4, recapture at C4!", zh: "先扑入 C4，白棋在 D4 提吃后立刻回提 C4！"),
                            successNote: LText(en: "Dead on the spot! Throwing into a cramped 2-liberty space turns into an instant capture.", zh: "一剑封喉！向狭小两气空间扑入一子，直接瓦解对手整块棋。"),
                            expectedMoves: [GoPoint(row: 3, col: 2)],
                            followUpMoves: [GoPoint(row: 3, col: 3), GoPoint(row: 3, col: 2)]
                        )
                    ]
                ),
                GoLesson(
                    id: "ch3_l4",
                    chapterNumber: 3,
                    orderInChapter: 4,
                    title: LText(en: "Cut & Connect Fundamentals", zh: "断与连的攻防"),
                    subtitle: LText(en: "Protect your cutting points and slice through enemy gaps", zh: "补强己方断点防分裂，敏锐冲断对手薄弱连接"),
                    keyTerm: LText(en: "Cut & Connect", zh: "断 · 粘"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch3_l4_s1",
                            boardRows: [
                                ".......",
                                ".......",
                                "..XO...",
                                "...X...",
                                ".......",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Defend the Diagonal Cut", zh: "补断连成一体"),
                            prompt: LText(
                                en: "Your two diagonal Black stones are threatened by White at D5! Connect cleanly at C4 so White cannot split you in two.",
                                zh: "白棋在 D5 贴近，正准备在 C4 切断你的两颗斜连黑子！果断补在 C4 将己方连为整体。"
                            ),
                            hint: LText(en: "Connect underneath at C4 (row 3, col 2).", zh: "在 C4 稳稳粘上防断。"),
                            successNote: LText(en: "Connected! Now your three stones form a sturdy wall while White stands alone.", zh: "连成铁板一块！对手再也无法分断攻击你。"),
                            expectedMoves: [GoPoint(row: 3, col: 2)],
                            markers: [BoardMarker(point: GoPoint(row: 3, col: 2), kind: .triangle, tint: .jade)]
                        ),
                        GoLessonStep(
                            id: "ch3_l4_s2",
                            boardRows: [
                                ".......",
                                ".......",
                                "..O.O..",
                                "..XX...",
                                ".......",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Push Through & Cut!", zh: "果断冲断一间跳"),
                            prompt: LText(
                                en: "White's two stones are spaced one intersection apart (a one-space jump) while your Black stones stand right beneath. Push straight into the gap at D5 to split White!",
                                zh: "上方两颗白子隔一路“一间跳”，你的黑棋就在下方支援。直接冲入中间缺口 D5，把白棋一分为二！"
                            ),
                            hint: LText(en: "Play directly between the two White stones at D5.", zh: "落子于两颗白子正中间的 D5 冲断。"),
                            successNote: LText(en: "Clean cut! Splitting opponent stones forces them to defend two weak groups at once.", zh: "犀利冲断！把对手切成两块孤棋，就能展开缠绕攻击。"),
                            expectedMoves: [GoPoint(row: 2, col: 3)]
                        )
                    ]
                )
            ]
        ),

        // MARK: - Chapter 4: Life & Death
        GoChapter(
            id: "ch4",
            number: 4,
            title: LText(en: "Life & Death (Two Eyes)", zh: "死活与两眼活棋"),
            subtitle: LText(en: "True vs. false eyes, living shapes, vital points, and Seki", zh: "真眼假眼辨析、做两眼活棋、点眼杀棋与双活"),
            sealChar: "活",
            iconName: "eye.fill",
            lessons: [
                GoLesson(
                    id: "ch4_l1",
                    chapterNumber: 4,
                    orderInChapter: 1,
                    title: LText(en: "True Eye vs. False Eye", zh: "真眼与假眼"),
                    subtitle: LText(en: "Diagonal control decides whether an eye is real or fake", zh: "辨别眼位真假的关键：看斜角是否握在手中"),
                    keyTerm: LText(en: "True & False Eye", zh: "真眼 · 假眼"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch4_l1_s1",
                            boardRows: [
                                ".X.XO..",
                                "XX.XO..",
                                "XXXXO..",
                                "OOOOO..",
                                ".......",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Complete Your Second True Eye", zh: "补齐第二个真眼"),
                            prompt: LText(
                                en: "Black already has one true eye at A7, and an open eye frame at C7. Complete the bottom wall of C7 so Black has TWO unbreakable true eyes!",
                                zh: "黑棋在 A7 已有第一个真眼，C7 处还缺一口补墙。下在 C6 封口，立刻做出两个永远杀不死的真眼！"
                            ),
                            hint: LText(en: "Play at C6 (row 1, col 2) — never fill A7 or C7!", zh: "落子在 C6（切记不要填满自己的眼位 A7 或 C7）！"),
                            successNote: LText(en: "Alive forever! White can never fill both A7 and C7 in a single turn.", zh: "永远活棋！白棋无法在一手内同时填满 A7 和 C7 两处禁入点。"),
                            expectedMoves: [GoPoint(row: 1, col: 2)],
                            markers: [
                                BoardMarker(point: GoPoint(row: 0, col: 0), kind: .label("1"), tint: .jade),
                                BoardMarker(point: GoPoint(row: 0, col: 2), kind: .label("2"), tint: .jade)
                            ]
                        ),
                        GoLessonStep(
                            id: "ch4_l1_s2",
                            boardRows: [
                                ".O.OX..",
                                "OO.XX..",
                                "OOOX...",
                                "XXXX...",
                                ".......",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Expose the False Eye!", zh: "破假眼杀棋"),
                            prompt: LText(
                                en: "White thinks C7 is a second eye — look closer! Black controls the diagonal at D6, leaving White's D7 stone in Atari. Capture it to shatter the false eye!",
                                zh: "白棋以为 C7 是第二个眼——仔细看！黑棋早已占领斜角 D6，使白子 D7 仅剩一口气。落子 C7 提子破掉假眼！"
                            ),
                            hint: LText(en: "Play at C7 (row 0, col 2) to capture White's corner stone D7!", zh: "点击 C7 提掉白子 D7，证明那是假眼！"),
                            successNote: LText(en: "Shattered! White only has one real eye (A7) left, so the entire White group is dead.", zh: "假眼破灭！白棋只剩 A7 一个真眼，整块白棋已死。"),
                            expectedMoves: [GoPoint(row: 0, col: 2)]
                        )
                    ]
                ),
                GoLesson(
                    id: "ch4_l2",
                    chapterNumber: 4,
                    orderInChapter: 2,
                    title: LText(en: "Making Two Eyes to Live", zh: "做两眼活棋（直三与曲三）"),
                    subtitle: LText(en: "Divide a 3-point eye space at its center vital point", zh: "在直三、曲三的三格眼位中占领中心要点一分为二"),
                    keyTerm: LText(en: "Two Eyes (Iki)", zh: "两眼活棋"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch4_l2_s1",
                            boardRows: [
                                "...XO..",
                                "XXXXO..",
                                "OOOOO..",
                                ".......",
                                ".......",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Live with Straight Three", zh: "直三做活"),
                            prompt: LText(
                                en: "Black has 3 consecutive empty points along the top edge (Straight Three). Play the middle point to split the space into two separate eyes!",
                                zh: "黑棋在左上角拥有连续三格空位（直三）。占领正中要点，将空间一分为二做出两眼！"
                            ),
                            hint: LText(en: "Play the middle of the three spaces at B7 (row 0, col 1).", zh: "下在三格正中央的 B7。"),
                            successNote: LText(en: "Two clean eyes at A7 and C7 — 100% alive!", zh: "A7 与 C7 两个真眼赫然成形，净活！"),
                            expectedMoves: [GoPoint(row: 0, col: 1)]
                        ),
                        GoLessonStep(
                            id: "ch4_l2_s2",
                            boardRows: [
                                "..XO...",
                                ".XXO...",
                                "XXOO...",
                                "OOO....",
                                ".......",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Live with Bent Three", zh: "曲三做活"),
                            prompt: LText(
                                en: "Now Black's 3-point space bends around the corner (Bent Three). Play the corner bend to divide it into two eyes!",
                                zh: "黑棋在角部拥有弯折的三格空间（曲三）。占领拐角中心点，分成两个独立真眼！"
                            ),
                            hint: LText(en: "Play the corner intersection A7 (row 0, col 0).", zh: "落子在最左上角拐点 A7。"),
                            successNote: LText(en: "Alive! Both B7 and A6 are now independent true eyes.", zh: "做活成功！B7 和 A6 成为两个独立的真眼。"),
                            expectedMoves: [GoPoint(row: 0, col: 0)]
                        )
                    ]
                ),
                GoLesson(
                    id: "ch4_l3",
                    chapterNumber: 4,
                    orderInChapter: 3,
                    title: LText(en: "Vital Point: Killing Shapes", zh: "点眼杀棋：直三与丁四"),
                    subtitle: LText(en: "My opponent's vital point is my vital point!", zh: "敌之要点即我之要点：一击点死直三与丁四"),
                    keyTerm: LText(en: "Vital Point (Kyusho)", zh: "点眼 · 急所"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch4_l3_s1",
                            boardRows: [
                                "...OX..",
                                "OOOOX..",
                                "XXXXX..",
                                ".......",
                                ".......",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Kill Straight Three", zh: "点杀直三"),
                            prompt: LText(
                                en: "Now the roles are reversed! White has a Straight Three in the corner. Strike the exact vital point before White can divide it into two eyes!",
                                zh: "攻守易位！白棋在左上角有直三眼位，趁白棋尚未分眼，一举点中中心要点将其杀死！"
                            ),
                            hint: LText(en: "Play the middle of White's 3-point space at B7.", zh: "点入白棋直三的正中央 B7！"),
                            successNote: LText(en: "Killed! White can only ever end up with 1 eye and will be captured.", zh: "精准点杀！白棋再也做不出两眼，整块阵亡。"),
                            expectedMoves: [GoPoint(row: 0, col: 1)]
                        ),
                        GoLessonStep(
                            id: "ch4_l3_s2",
                            boardRows: [
                                "...OX..",
                                "O.OOX..",
                                "OOOOX..",
                                "XXXXX..",
                                ".......",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Kill Pyramid Four (T-Shape)", zh: "点杀丁四（笠帽四）"),
                            prompt: LText(
                                en: "White's 4-point space forms a T-shape (Pyramid Four). Only ONE intersection prevents White from making two eyes — find the vital point!",
                                zh: "白棋四格空位呈“丁”字形（丁四）。全盘只有唯一一个急所可以破灭两眼，请点杀！"
                            ),
                            hint: LText(en: "Strike the T-junction center at B7 (row 0, col 1).", zh: "点中“丁”字交叉核心点 B7！"),
                            successNote: LText(en: "Bullseye! Every T-shaped Pyramid Four dies to the center junction point.", zh: "一击毙命！丁四永远怕点在三叉核心点上。"),
                            expectedMoves: [GoPoint(row: 0, col: 1)]
                        )
                    ]
                ),
                GoLesson(
                    id: "ch4_l4",
                    chapterNumber: 4,
                    orderInChapter: 4,
                    title: LText(en: "Bulky Five & Seki", zh: "刀把五与双活"),
                    subtitle: LText(en: "Kill the 5-point cleaver shape and survive via mutual life", zh: "掌握“刀把五”的致命急所，认识奇妙的“双活”"),
                    keyTerm: LText(en: "Seki (Mutual Life)", zh: "刀把五 · 双活"),
                    estimatedMinutes: 4,
                    steps: [
                        GoLessonStep(
                            id: "ch4_l4_s1",
                            boardRows: [
                                "...OX..",
                                "..OOX..",
                                "OOOOX..",
                                "XXXXX..",
                                ".......",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Kill Bulky Five", zh: "点杀刀把五"),
                            prompt: LText(
                                en: "White's 5-point space looks like a meat cleaver (Bulky Five). Strike the single vital point at the hilt of the cleaver to kill White!",
                                zh: "白棋五格空位形似菜刀（刀把五）。点中刀柄与刀身交汇的唯一要点，全歼白棋！"
                            ),
                            hint: LText(en: "Play at B7 (row 0, col 1), the point touching three empty neighbors!", zh: "点在同时紧邻三个空点的交汇处 B7！"),
                            successNote: LText(en: "Pro-level kill! Even a 5-point eye space dies if its shape is Bulky Five and you hit the vital point.", zh: "专业级点杀！即便五格大空间，只要是刀把五，点中急所照样净死。"),
                            expectedMoves: [GoPoint(row: 0, col: 1)]
                        ),
                        GoLessonStep(
                            id: "ch4_l4_s2",
                            boardRows: [
                                "..OO.OX",
                                "XX.OOOX",
                                "OOOOOOX",
                                "XXXXXXX",
                                ".......",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Save Your Group via Seki!", zh: "巧做双活，绝处逢生"),
                            prompt: LText(
                                en: "Black only has room for 1 eye at A7 — normally fatal! Yet White also has only 1 eye at E7 plus 1 shared liberty at C6. Secure your eye at B7 to enter Seki (Mutual Life)!",
                                zh: "黑棋只够在 A7 做一个眼，似乎必死？其实白棋也只有 E7 一只眼，且双方共用 C6 一口公气！赶紧在 B7 围出真眼，达成“双活”保命！"
                            ),
                            hint: LText(en: "Play at B7 (row 0, col 1) so neither side dares fill the shared liberty C6!", zh: "落子于 B7！此后双方谁填 C6 谁先被提，和平共处双活！"),
                            successNote: LText(en: "Seki achieved! Neither Black nor White can play C6 without putting themselves in Atari — both groups live!", zh: "双活成立！黑棋 A7 一眼、白棋 E7 一眼、共用公气 C6，谁先动手谁先死，双方均活！"),
                            expectedMoves: [GoPoint(row: 0, col: 1)],
                            markers: [BoardMarker(point: GoPoint(row: 1, col: 2), kind: .label("公"), tint: .gold)]
                        )
                    ]
                )
            ]
        ),

        // MARK: - Chapter 5: Opening & Good Shape
        GoChapter(
            id: "ch5",
            number: 5,
            title: LText(en: "Opening & Good Shape", zh: "布局原则与好形"),
            subtitle: LText(en: "Corners first, 3-3 invasions, Tiger's Mouth, Bamboo Joint", zh: "金角银边、星位点三三、虎口竹节与避开愚形三角"),
            sealChar: "势",
            iconName: "square.grid.3x3.topleft.filled",
            lessons: [
                GoLesson(
                    id: "ch5_l1",
                    chapterNumber: 5,
                    orderInChapter: 1,
                    title: LText(en: "Golden Corners, Silver Sides", zh: "金角银边草肚皮"),
                    subtitle: LText(en: "Claim corners first, then expand onto open sides", zh: "开局效率口诀：先抢四角，再占边线，最后中腹"),
                    keyTerm: LText(en: "Fuseki (Opening)", zh: "布局 · 金角银边"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch5_l1_s1",
                            boardRows: [
                                ".........",
                                ".........",
                                "..O......",
                                ".........",
                                ".........",
                                ".........",
                                "......X..",
                                ".........",
                                "........."
                            ],
                            title: LText(en: "Claim an Empty Corner First!", zh: "大场优先：先占空角"),
                            prompt: LText(
                                en: "Two corners are taken and two corners remain wide open. Follow \"Golden Corners, Silver Sides\" — claim either open corner on its star point!",
                                zh: "棋盘上已占两角，还有两个空角无人问津。牢记“金角银边草肚皮”，抢先占据任意一个空角星位！"
                            ),
                            hint: LText(en: "Play on the top-right star point (G7) or bottom-left star point (C3).", zh: "落子于右上星位（G7）或左下星位（C3）。"),
                            successNote: LText(en: "Smart opening! Corners use two board edges as free walls, requiring the fewest stones to surround territory.", zh: "大局观极佳！角部自带两条棋盘边作为天然城墙，围空效率最高。"),
                            expectedMoves: [GoPoint(row: 2, col: 6), GoPoint(row: 6, col: 2)],
                            markers: [
                                BoardMarker(point: GoPoint(row: 2, col: 6), kind: .circle, tint: .gold),
                                BoardMarker(point: GoPoint(row: 6, col: 2), kind: .circle, tint: .gold)
                            ]
                        ),
                        GoLessonStep(
                            id: "ch5_l1_s2",
                            boardRows: [
                                ".........",
                                ".........",
                                "..O...X..",
                                ".........",
                                ".........",
                                ".........",
                                "..X...O..",
                                ".........",
                                "........."
                            ],
                            title: LText(en: "Expand to a Silver Side", zh: "四角占毕，转战银边"),
                            prompt: LText(
                                en: "All four corners are occupied! Now develop along an open side on the 3rd line to link your corner stones into a real territory base.",
                                zh: "四个金角全部占完！接下来在三路边线拆边扩展，为你的角部棋子建立“银边”阵地。"
                            ),
                            hint: LText(en: "Play on any 3rd-line side midpoint: E7, E3, C5, or G5.", zh: "落子于四条边线的三路中点（E7、E3、C5 或 G5）。"),
                            successNote: LText(en: "Harmonious Fuseki! Corners → Sides → Center is the timeless rhythm of Go.", zh: "布局节奏完美！先角、再边、后中腹，是亘古不变的围棋大局观。"),
                            expectedMoves: [
                                GoPoint(row: 2, col: 4), GoPoint(row: 6, col: 4),
                                GoPoint(row: 4, col: 2), GoPoint(row: 4, col: 6)
                            ]
                        )
                    ]
                ),
                GoLesson(
                    id: "ch5_l2",
                    chapterNumber: 5,
                    orderInChapter: 2,
                    title: LText(en: "Star Point & 3-3 Invasion", zh: "星位与点三三"),
                    subtitle: LText(en: "Invade underneath a 4-4 stone or block to build thickness", zh: "学会点入对方四四星位取角，以及挡出筑厚势"),
                    keyTerm: LText(en: "3-3 Invasion (San-San)", zh: "点三三"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch5_l2_s1",
                            boardRows: [
                                ".........",
                                ".........",
                                ".........",
                                ".....O...",
                                ".........",
                                ".........",
                                "..X......",
                                ".........",
                                "........."
                            ],
                            title: LText(en: "Invade Under the Star Point", zh: "直接点三三抢角"),
                            prompt: LText(
                                en: "White sits high on the top-right 4-4 point (F6). Dive right into the 3-3 intersection underneath to claim the corner territory!",
                                zh: "白棋高占右上角四四星位（F6），角部下方留有空隙。直接“点三三”潜入角内夺取实地！"
                            ),
                            hint: LText(en: "Play diagonally inside the corner at G7 (row 2, col 6).", zh: "落子在白子右上斜角的 G7（三三位）！"),
                            successNote: LText(en: "Sharp invasion! On 3-3, you almost always live comfortably inside the corner.", zh: "犀利点三三！现代围棋最流行的高效取角战术。"),
                            expectedMoves: [GoPoint(row: 2, col: 6)],
                            markers: [BoardMarker(point: GoPoint(row: 2, col: 6), kind: .vitalGlow, tint: .vermilion)]
                        ),
                        GoLessonStep(
                            id: "ch5_l2_s2",
                            boardRows: [
                                ".........",
                                ".........",
                                "......O..",
                                ".....X...",
                                ".........",
                                ".........",
                                "..X......",
                                ".........",
                                "........."
                            ],
                            title: LText(en: "Block to Build an Outside Wall", zh: "挡住筑起外势厚壁"),
                            prompt: LText(
                                en: "White just invaded your 4-4 stone at 3-3! Block on the left side (F7) so your future wall faces your friendly stone in the bottom-left!",
                                zh: "白棋点入你的三三！请从左侧 F7 挡住，让接下来筑起的厚势正对着你左下角的黑子形成大模样！"
                            ),
                            hint: LText(en: "Block immediately left of White's 3-3 stone at F7 (row 2, col 5).", zh: "紧贴白子左侧在 F7 挡住。"),
                            successNote: LText(en: "Great directional sense! Always block on the side where your outer wall supports your other stones.", zh: "大局方向感极佳！挡的方向永远要配合己方外围援军。"),
                            expectedMoves: [GoPoint(row: 2, col: 5)]
                        )
                    ]
                ),
                GoLesson(
                    id: "ch5_l3",
                    chapterNumber: 5,
                    orderInChapter: 3,
                    title: LText(en: "Tiger's Mouth & Bamboo Joint", zh: "虎口与竹节连接"),
                    subtitle: LText(en: "Master the two cleanest, strongest connecting shapes", zh: "用轻灵稳固的“虎口”与“竹节”替代笨重实粘"),
                    keyTerm: LText(en: "Tiger's Mouth & Bamboo", zh: "虎口 · 竹节"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch5_l3_s1",
                            boardRows: [
                                ".......",
                                ".......",
                                "..X....",
                                ".X.O...",
                                ".......",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Form a Tiger's Mouth", zh: "虎口补强"),
                            prompt: LText(
                                en: "White approaches from D4. Complete a classic Tiger's Mouth around C4 so if White ever steps in, White falls straight into Atari!",
                                zh: "白棋从 D4 逼近。落子补成“虎口”护住 C4，让白棋只要敢扑入虎口就立刻被打吃！"
                            ),
                            hint: LText(en: "Play below C4 at C3 (row 4, col 2) to form the 3-stone U-shape.", zh: "下在 C3，与 C5、B4 构成三面环抱的“虎口”。"),
                            successNote: LText(en: "Classic Tiger's Mouth! Flexible, connected, and full of eye potential.", zh: "标准好形虎口！既稳固防断，又隐含做眼弹性。"),
                            expectedMoves: [GoPoint(row: 4, col: 2)],
                            markers: [BoardMarker(point: GoPoint(row: 3, col: 2), kind: .circle, tint: .gold)]
                        ),
                        GoLessonStep(
                            id: "ch5_l3_s2",
                            boardRows: [
                                ".......",
                                ".......",
                                "..XX...",
                                "....O..",
                                "..X....",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Complete the Bamboo Joint", zh: "双（竹节连接）"),
                            prompt: LText(
                                en: "White threatens to split your upper and lower Black stones! Complete the famous 2×3 Bamboo Joint — one of Go's most uncuttable shapes.",
                                zh: "白棋在 E4 虎视眈眈企图冲断你的上下黑子！补全经典的“竹节（双）”棋形，牢不可破！"
                            ),
                            hint: LText(en: "Play at D3 (row 4, col 3) to mirror your upper pair (C5, D5).", zh: "落子于 D3，与上排 C5、D5 形成整齐的竹节连接！"),
                            successNote: LText(en: "Uncuttable Bamboo Joint! If White tries C4, you connect at D4 — and vice versa!", zh: "无坚不摧的竹节连接！白棋冲 C4 你连 D4，冲 D4 你连 C4，永远断不开！"),
                            expectedMoves: [GoPoint(row: 4, col: 3)]
                        )
                    ]
                ),
                GoLesson(
                    id: "ch5_l4",
                    chapterNumber: 5,
                    orderInChapter: 4,
                    title: LText(en: "Good Shape vs. Empty Triangle", zh: "好形与愚形三角"),
                    subtitle: LText(en: "Avoid heavy clumps and use Hane at the Head of Two", zh: "避开效率低下的“空三角”，学会威力巨大的“二子头必扳”"),
                    keyTerm: LText(en: "Good Shape (Katachi)", zh: "好形 · 二子头必扳"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch5_l4_s1",
                            boardRows: [
                                ".......",
                                ".......",
                                "..XX...",
                                ".......",
                                "...O...",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Avoid the Empty Triangle!", zh: "拒绝愚形空三角"),
                            prompt: LText(
                                en: "White sits at D3. Playing C4 (marked ×) would create a clumsy Empty Triangle with poor liberties! Instead, extend cleanly onto D4 to press White directly.",
                                zh: "白棋在 D3 逼近。若下在带红叉的 C4 会走出笨重的“愚形空三角”！请落子于 D4 稳健长出压制白子。"
                            ),
                            hint: LText(en: "Play at D4 (row 3, col 3), directly above White's stone.", zh: "下在 D4，既避免空三角又直接压迫白子！"),
                            successNote: LText(en: "Light, energetic shape! Reserve bent corners for when an enemy stone is actually sitting inside the bend.", zh: "轻灵舒展的好形！记住：拐角处没有白子时尽量不要走成空三角。"),
                            expectedMoves: [GoPoint(row: 3, col: 3)],
                            markers: [BoardMarker(point: GoPoint(row: 3, col: 2), kind: .cross, tint: .vermilion)]
                        ),
                        GoLessonStep(
                            id: "ch5_l4_s2",
                            boardRows: [
                                ".......",
                                ".......",
                                ".......",
                                "..XO...",
                                "..XO...",
                                ".......",
                                "......."
                            ],
                            title: LText(en: "Hane at the Head of Two Stones!", zh: "二子头必扳"),
                            prompt: LText(
                                en: "Black and White stand face-to-face in two parallel rows. Remember the famous Go proverb: \"Hane at the head of two stones!\" Wrap around either head of White's pair.",
                                zh: "黑白两排子并肩对峙。牢记围棋铁律：“二子头必扳”！抢先在白棋两子的上端或下端拐头扳住！"
                            ),
                            hint: LText(en: "Wrap diagonally around White's stones at D5 or D2.", zh: "落子于 D5 或 D2，扳住白棋两子之头！"),
                            successNote: LText(en: "Power move! Hane at the head of two stones cramps White's shape and claims massive territory.", zh: "威力十足！扳在二子头瞬间压扁白棋气势，占据主动。"),
                            expectedMoves: [GoPoint(row: 2, col: 3), GoPoint(row: 5, col: 3)]
                        )
                    ]
                )
            ]
        ),

        // MARK: - Chapter 6: Endgame & Scoring
        GoChapter(
            id: "ch6",
            number: 6,
            title: LText(en: "Endgame & Counting", zh: "官子收束与数子"),
            subtitle: LText(en: "Seal borders, first-line hane, sente first, and neutral points", zh: "封牢边界围空、一路扳粘、先手官子与收单官终局"),
            sealChar: "官",
            iconName: "flag.checkered",
            lessons: [
                GoLesson(
                    id: "ch6_l1",
                    chapterNumber: 6,
                    orderInChapter: 1,
                    title: LText(en: "Sealing Territory Borders", zh: "封牢边界围实地"),
                    subtitle: LText(en: "Territory only counts when completely sealed off from the opponent", zh: "只有完全密不透风的空地才算己方实地"),
                    keyTerm: LText(en: "Territory (Mu)", zh: "围空 · 实地"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch6_l1_s1",
                            boardRows: [
                                "..XO.",
                                "..XO.",
                                "...O.",
                                "..XO.",
                                "..XO."
                            ],
                            title: LText(en: "Plug the Border Leak!", zh: "封堵边界缺口"),
                            prompt: LText(
                                en: "Black's left-side territory is leaking through one open gap in the wall! Seal the border to lock in all 10 territory intersections.",
                                zh: "黑棋左侧大片空地中间还漏着一个缺口！一旦被白棋钻入就会前功尽弃，立刻堵住城墙缺口！"
                            ),
                            hint: LText(en: "Close the wall gap at C3 (row 2, col 2).", zh: "在正中缺口 C3 补上一子完成封口。"),
                            successNote: LText(en: "Locked in! Now every empty point on the left belongs 100% to Black (15 total area points!).", zh: "滴水不漏！左侧 10 个空点加 5 颗黑子共 15 点实地稳稳入袋！"),
                            expectedMoves: [GoPoint(row: 2, col: 2)]
                        ),
                        GoLessonStep(
                            id: "ch6_l1_s2",
                            boardRows: [
                                "...O.",
                                "..XO.",
                                "..XO.",
                                "..XO.",
                                "..XO."
                            ],
                            title: LText(en: "Close the First-Line Edge!", zh: "守住一路边线口"),
                            prompt: LText(
                                en: "Don't forget the 1st line! If you leave C5 open, White can sneak along the edge and ruin your entire territory. Close it cleanly!",
                                zh: "千万别漏看棋盘最边缘的一路！如果不补 C5，白棋会顺着一路长驱直入捣毁你的空地！"
                            ),
                            hint: LText(en: "Block on the top edge at C5 (row 0, col 2).", zh: "在顶边一路 C5 挡住封口。"),
                            successNote: LText(en: "Sealed! Always scan all 4 edges for open 1st-line leaks before passing.", zh: "完美封口！停一手终局前务必沿着四条边检查一路有没有漏风。"),
                            expectedMoves: [GoPoint(row: 0, col: 2)]
                        )
                    ]
                ),
                GoLesson(
                    id: "ch6_l2",
                    chapterNumber: 6,
                    orderInChapter: 2,
                    title: LText(en: "First-Line Hane & Connect", zh: "一路扳粘收官"),
                    subtitle: LText(en: "The quintessential endgame technique along the board edge", zh: "收官阶段最常见也最实用的边线增目技巧"),
                    keyTerm: LText(en: "Hane & Connect (Yose)", zh: "一路扳粘"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch6_l2_s1",
                            boardRows: [
                                ".......",
                                "..XO...",
                                "..XO...",
                                "..XO...",
                                "..XO...",
                                "..XO...",
                                "..XO..."
                            ],
                            title: LText(en: "Play the First-Line Hane & Connect", zh: "先扳后粘，多赚两目！"),
                            prompt: LText(
                                en: "Instead of passively blocking at C7, play the aggressive 1st-line Hane at D7! When White blocks at E7, connect back at C7 to steal extra points!",
                                zh: "与其消极地在 C7 挡住，不如主动向前一步在 D7“一路扳”！等白棋在 E7 挡住后，再从容粘回 C7，白赚实地！"
                            ),
                            hint: LText(en: "First hane at D7 (row 0, col 3); after White blocks at E7, connect at C7!", zh: "先下 D7 一路扳，白棋挡 E7 后再粘回 C7！"),
                            successNote: LText(en: "Classic Yose! Hane-and-connect on the 1st line gains precious points and often keeps initiative.", zh: "标准一路扳粘官子！比单纯退守多赚好几目，往往决定半目胜负！"),
                            expectedMoves: [GoPoint(row: 0, col: 3)],
                            followUpMoves: [GoPoint(row: 0, col: 4), GoPoint(row: 0, col: 2)]
                        ),
                        GoLessonStep(
                            id: "ch6_l2_s2",
                            boardRows: [
                                "..O....",
                                ".O.X...",
                                ".O.X...",
                                ".O.X...",
                                ".O.X...",
                                ".O.X...",
                                ".O.X..."
                            ],
                            title: LText(en: "Stop White's Edge Slide!", zh: "挡住一路滑入"),
                            prompt: LText(
                                en: "White just played a first-line hane at C7 trying to slip into your right-side territory! Block immediately at D7 to stop White's invasion.",
                                zh: "白棋在 C7 一路扳，企图顺着顶边溜进你的右侧领地！立刻在 D7 坚决挡住！"
                            ),
                            hint: LText(en: "Block right next to White on the top edge at D7 (row 0, col 3).", zh: "在白子右侧紧贴挡住（D7）。"),
                            successNote: LText(en: "Held firm! Now White must retreat to defend C7 while your territory stays intact.", zh: "守土有责！白棋必须回手粘连，你的右侧实地安然无恙。"),
                            expectedMoves: [GoPoint(row: 0, col: 3)]
                        )
                    ]
                ),
                GoLesson(
                    id: "ch6_l3",
                    chapterNumber: 6,
                    orderInChapter: 3,
                    title: LText(en: "Sente Before Gote", zh: "先手官子优先"),
                    subtitle: LText(en: "Play forcing moves first so you win BOTH sides of the board", zh: "先走迫使对手必须应答的先手官子，就能通吃两处大官子"),
                    keyTerm: LText(en: "Sente vs. Gote", zh: "先手 · 后手"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch6_l3_s1",
                            boardRows: [
                                "...O...",
                                "..XO...",
                                "..XO...",
                                "..XO...",
                                "..XO...",
                                "..XO...",
                                "......."
                            ],
                            title: LText(en: "Play Sente at the Top, Then Claim the Bottom!", zh: "先吃上方先手，再拿下方大官子"),
                            prompt: LText(
                                en: "Playing C7 at the top puts White's D7 stone in Atari (Sente — White MUST save it!). Play C7 FIRST, then after White connects at E7, grab D1 at the bottom too!",
                                zh: "上方 C7 可直接打吃白子 D7（先手，白棋必应）！先下 C7 逼白棋在 E7 应答，再回头抢占下方 D1，一举两得！"
                            ),
                            hint: LText(en: "Atari at C7 first (row 0, col 2), then after White answers at E7, play D1 (row 6, col 3)!", zh: "先下 C7 打吃先手，白棋连 E7 后立刻去下方 D1 一路扳！"),
                            successNote: LText(en: "Brilliant endgame order! Playing Sente first gave you BOTH the top and bottom edges!", zh: "完美的收官次序！先手优先让你把上下两处官子收入囊中！"),
                            expectedMoves: [GoPoint(row: 0, col: 2)],
                            followUpMoves: [GoPoint(row: 0, col: 4), GoPoint(row: 6, col: 3)]
                        ),
                        GoLessonStep(
                            id: "ch6_l3_s2",
                            boardRows: [
                                ".......",
                                "..XO...",
                                "..XO...",
                                "..XO...",
                                "..XO...",
                                "..XO...",
                                "..XO..."
                            ],
                            title: LText(en: "Claim the Double-Sente Edge", zh: "抢占双先要地"),
                            prompt: LText(
                                en: "Whichever player reaches the top edge first steals points in Sente! Strike D7 before White can hane at C7.",
                                zh: "顶边是“双方先手”的兵家必争之地，谁先抢到谁占大便宜！抢在白棋之前在 D7 扳下！"
                            ),
                            hint: LText(en: "Play the aggressive hane at D7 (row 0, col 3).", zh: "果断落子 D7 抢占双先！"),
                            successNote: LText(en: "Double-sente moves are worth DOUBLE their face value — always play them first!", zh: "双先官子的价值相当于后手的两倍，实战中看到一定要第一时间抢下！"),
                            expectedMoves: [GoPoint(row: 0, col: 3)]
                        )
                    ]
                ),
                GoLesson(
                    id: "ch6_l4",
                    chapterNumber: 6,
                    orderInChapter: 4,
                    title: LText(en: "Closing Neutral Points (Dame)", zh: "收单官与终局判定"),
                    subtitle: LText(en: "Finish neutral points under Chinese scoring without hurting your own territory", zh: "中国规则下收完单官加1分，且切勿往自己领地内填子"),
                    keyTerm: LText(en: "Dame & Passing", zh: "单官 · 停一手"),
                    estimatedMinutes: 3,
                    steps: [
                        GoLessonStep(
                            id: "ch6_l4_s1",
                            boardRows: [
                                ".XO..",
                                ".XO..",
                                ".X.O.",
                                ".XO..",
                                ".XO.."
                            ],
                            title: LText(en: "Fill the Last Neutral Point (Dame)", zh: "收掉最后一枚单官"),
                            prompt: LText(
                                en: "Both sides' territories are sealed, leaving 1 neutral point (Dame) at C3 between the borders. Under Chinese Area Rules, filling C3 adds +1 point to your score!",
                                zh: "双方实地已经围牢，边界之间还剩 C3 一处“单官”。在中国数子规则下，收单官多一子即多 1 分——立刻占领 C3！"
                            ),
                            hint: LText(en: "Play on the neutral intersection C3 (row 2, col 2) between Black and White.", zh: "落子于黑白边界之间的单官 C3。"),
                            successNote: LText(en: "Zero Dame left! Now both players can Pass consecutively to finish and count the game.", zh: "单官收尽！此时双方连续“停一手（Pass）”即可进入终局数子定胜负。"),
                            expectedMoves: [GoPoint(row: 2, col: 2)]
                        ),
                        GoLessonStep(
                            id: "ch6_l4_s2",
                            boardRows: [
                                ".XO..",
                                ".XO..",
                                ".XO..",
                                ".XO..",
                                ".X.O."
                            ],
                            title: LText(en: "Never Fill Your Own Territory!", zh: "收单官，莫填己空"),
                            prompt: LText(
                                en: "Playing on the A-file (inside your own sealed territory) gains 0 points! Find the single remaining neutral point on the border instead.",
                                zh: "往左侧 A 列自己的空地里填子是白白浪费一手（0收益）！找出边界上唯一剩下的单官并收掉它。"
                            ),
                            hint: LText(en: "Fill the neutral point at C1 (row 4, col 2) between Black and White.", zh: "落子于黑白交界处底部的单官 C1！"),
                            successNote: LText(en: "Graduate ready! You now know every core rule from liberties to endgame scoring. Time for Tsumego and AI games!", zh: "恭喜修完围棋工坊全部基础课程！现在就去死活题库与人机对弈一展身手吧！"),
                            expectedMoves: [GoPoint(row: 4, col: 2)]
                        )
                    ]
                )
            ]
        )
    ]

    public static var allLessons: [GoLesson] {
        chapters.flatMap(\.lessons)
    }

    public static func lesson(byID id: String) -> GoLesson? {
        allLessons.first { $0.id == id }
    }
}
