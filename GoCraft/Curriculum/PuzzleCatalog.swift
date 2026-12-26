import Foundation

public enum PuzzleCatalog {
    public static let allPuzzles: [TsumegoPuzzle] = [
        // MARK: - 1. Captures (吃子入门) — 6 Puzzles
        TsumegoPuzzle(
            id: "cap_01",
            category: .capture,
            rankLabel: "20k",
            title: LText(en: "Corner Trap", zh: "角部关门吃"),
            goal: LText(en: "Black to play and capture 2 White stones.", zh: "黑先，提吃角上两颗白子。"),
            boardRows: [
                "OOX..",
                "X....",
                ".....",
                ".....",
                "....."
            ],
            solutionLine: [GoPoint(row: 1, col: 1)],
            hintZone: [GoPoint(row: 1, col: 1)],
            hintText: LText(en: "Fill the single remaining liberty directly beneath White's second stone (B4).", zh: "填满两颗白子仅存的最后一口气（B4）！"),
            explanation: LText(en: "Corner stones have very few liberties; sealing B4 captures both White stones at once.", zh: "角部气数天然偏少，封死 B4 最后一口气即可整块提吃两子。")
        ),
        TsumegoPuzzle(
            id: "cap_02",
            category: .capture,
            rankLabel: "19k",
            title: LText(en: "Two-Stone Squeeze", zh: "双子打吃提光"),
            goal: LText(en: "Black to play and capture White's pair in 2 moves.", zh: "黑先，两步内提吃中央白棋。"),
            boardRows: [
                ".......",
                "..XXX..",
                ".XOOX..",
                ".X..X..",
                "..X.X..",
                "...X...",
                "......."
            ],
            solutionLine: [GoPoint(row: 3, col: 2), GoPoint(row: 3, col: 3), GoPoint(row: 4, col: 3)],
            hintZone: [GoPoint(row: 3, col: 2)],
            hintText: LText(en: "Atari from C4 first; when White extends into D4, capture all 3 stones at D3!", zh: "先在 C4 打吃白棋两子，白棋逃入 D4 后立刻在 D3 全歼！"),
            explanation: LText(en: "Driving White against your enclosing wall shrinks its liberties to one.", zh: "将白棋赶向己方铁壁，令其越逃气越短。")
        ),
        TsumegoPuzzle(
            id: "cap_03",
            category: .capture,
            rankLabel: "18k",
            title: LText(en: "Classic Double Atari", zh: "经典双打吃"),
            goal: LText(en: "Black to play a Double Atari threatening two White groups.", zh: "黑先，一步双打吃两块白棋。"),
            boardRows: [
                ".......",
                "..X....",
                ".XO.X..",
                "..XOX..",
                "...X...",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 2, col: 3)],
            hintZone: [GoPoint(row: 2, col: 3)],
            hintText: LText(en: "Find the single empty intersection touching BOTH White stones!", zh: "找到同时紧邻两颗白子的公共气点！"),
            explanation: LText(en: "D5 puts both C5 and D4 into Atari simultaneously — White can only save one.", zh: "D5 同时打吃 C5 与 D4 两颗白子，白棋顾此失彼。")
        ),
        TsumegoPuzzle(
            id: "cap_04",
            category: .capture,
            rankLabel: "17k",
            title: LText(en: "Edge Ladder Chase", zh: "边线征子"),
            goal: LText(en: "Black to play and ladder White into the right edge.", zh: "黑先，发动征子将白棋赶向右边缘。"),
            boardRows: [
                ".......",
                "...XX..",
                "..XO...",
                ".......",
                ".......",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 3, col: 3), GoPoint(row: 2, col: 4), GoPoint(row: 2, col: 5)],
            hintZone: [GoPoint(row: 3, col: 3)],
            hintText: LText(en: "Atari from BELOW (D4) to drive White right toward your helper stone at E6!", zh: "从下方 D4 打吃，把白子往右侧边线逼迫！"),
            explanation: LText(en: "Once driven toward the nearby edge, the ladder ends in just two moves.", zh: "往近边方向打吃，只需两步便撞边全歼。")
        ),
        TsumegoPuzzle(
            id: "cap_05",
            category: .capture,
            rankLabel: "16k",
            title: LText(en: "Golden Net (Geta)", zh: "凌空枷吃"),
            goal: LText(en: "Black to play and trap White's cutting stone in a Net.", zh: "黑先，用枷吃罩住中央白子。"),
            boardRows: [
                ".......",
                ".......",
                "..XX...",
                ".XO....",
                ".X.....",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 4, col: 3)],
            hintZone: [GoPoint(row: 4, col: 3)],
            hintText: LText(en: "Don't touch White directly — place a diagonal Net stone at D3!", zh: "不要贴身打吃！在白子斜下方 D3 凌空一枷。"),
            explanation: LText(en: "D3 seals both escape corridors simultaneously (classic Geta).", zh: "D3 凌空虚罩，白子无论向右还是向下冲出均被封死。")
        ),
        TsumegoPuzzle(
            id: "cap_06",
            category: .capture,
            rankLabel: "15k",
            title: LText(en: "Corner Snapback", zh: "角部倒扑全歼"),
            goal: LText(en: "Black to play and capture 4 White stones by Snapback.", zh: "黑先，运用倒扑吃掉左上角四颗白子。"),
            boardRows: [
                "..OX...",
                "OOOX...",
                "XXX....",
                ".......",
                ".......",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 0, col: 1), GoPoint(row: 0, col: 0), GoPoint(row: 0, col: 1)],
            hintZone: [GoPoint(row: 0, col: 1)],
            hintText: LText(en: "Sacrifice 1 stone at B7; when White captures, snap right back on B7!", zh: "先弃子扑入 B7，白棋提吃后立刻在 B7 反提！"),
            explanation: LText(en: "White's capture reduces White's own 5-stone group to 1 liberty — instant Snapback!", zh: "白棋提子后整块五子反剩一口气，黑棋直接倒扑回提！")
        ),

        // MARK: - 2. Make Life (做活两眼) — 6 Puzzles
        TsumegoPuzzle(
            id: "life_01",
            category: .makeLife,
            rankLabel: "18k",
            title: LText(en: "Straight Three Life", zh: "直三做活"),
            goal: LText(en: "Black to play and live with two true eyes.", zh: "黑先做活，做出两个独立真眼。"),
            boardRows: [
                "...XO..",
                "XXXXO..",
                "OOOOO..",
                ".......",
                ".......",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 0, col: 1)],
            hintZone: [GoPoint(row: 0, col: 1)],
            hintText: LText(en: "Split the 3-point space in half right at its center!", zh: "占领三格空间的正中央，一分为二！"),
            explanation: LText(en: "B7 creates two separate true eyes at A7 and C7.", zh: "落子 B7 立即分出 A7 和 C7 两个真眼，净活。")
        ),
        TsumegoPuzzle(
            id: "life_02",
            category: .makeLife,
            rankLabel: "17k",
            title: LText(en: "Bent Three Life", zh: "曲三做活"),
            goal: LText(en: "Black to play and make two eyes in the corner.", zh: "黑先，在角部曲三中做出两眼活棋。"),
            boardRows: [
                "..XO...",
                ".XXO...",
                "XXOO...",
                "OOO....",
                ".......",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 0, col: 0)],
            hintZone: [GoPoint(row: 0, col: 0)],
            hintText: LText(en: "Play the corner vertex (A7) to divide the bent 3-point space!", zh: "占领最角落的拐点 A7 即可分成两眼！"),
            explanation: LText(en: "A7 separates B7 and A6 into two independent true eyes.", zh: "A7 一子把 B7 与 A6 隔成两个互不相连的真眼。")
        ),
        TsumegoPuzzle(
            id: "life_03",
            category: .makeLife,
            rankLabel: "16k",
            title: LText(en: "Edge Straight Three", zh: "边线直三做活"),
            goal: LText(en: "Black to play and live along the top edge.", zh: "黑先，在顶边做出两眼净活。"),
            boardRows: [
                "OX...XO",
                "OXXXXXO",
                "OOOOOOO",
                ".......",
                ".......",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 0, col: 3)],
            hintZone: [GoPoint(row: 0, col: 3)],
            hintText: LText(en: "Find the midpoint of the 3 empty edge intersections (C7-D7-E7).", zh: "找到边上三格空位（C7-D7-E7）的正中要点。"),
            explanation: LText(en: "D7 cleanly divides the edge pocket into true eyes at C7 and E7.", zh: "D7 将边线眼位一分为二，C7、E7 两眼净活。")
        ),
        TsumegoPuzzle(
            id: "life_04",
            category: .makeLife,
            rankLabel: "14k",
            title: LText(en: "Pyramid Four Life", zh: "丁四做活"),
            goal: LText(en: "Black to play and live against White's encirclement.", zh: "黑先，抢占丁四核心要点净活。"),
            boardRows: [
                "...XO..",
                "X.XXO..",
                "XXXXO..",
                "OOOOO..",
                ".......",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 0, col: 1)],
            hintZone: [GoPoint(row: 0, col: 1)],
            hintText: LText(en: "Take the T-junction vital point before White does!", zh: "抢在白棋之前占领“丁”字交汇中心！"),
            explanation: LText(en: "Playing B7 yields three separate true eyes (A7, C7, B6) — completely invulnerable!", zh: "占领 B7 一下分出三个真眼，固若金汤！")
        ),
        TsumegoPuzzle(
            id: "life_05",
            category: .makeLife,
            rankLabel: "13k",
            title: LText(en: "Bulky Five Life", zh: "刀把五做活"),
            goal: LText(en: "Black to play and make two sure eyes in Bulky Five.", zh: "黑先，占领刀把五急所做活。"),
            boardRows: [
                "...XO..",
                "..XXO..",
                "XXXXO..",
                "OOOOO..",
                ".......",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 0, col: 1)],
            hintZone: [GoPoint(row: 0, col: 1)],
            hintText: LText(en: "Play the vital point at B7 so both A7/A6 and C7 become independent eyes!", zh: "下在 B7，左侧与右侧立刻各成真眼！"),
            explanation: LText(en: "B7 is the sole vital point of Bulky Five — whoever plays it decides life and death.", zh: "B7 是刀把五的唯一急所，先占者得胜。")
        ),
        TsumegoPuzzle(
            id: "life_06",
            category: .makeLife,
            rankLabel: "11k",
            title: LText(en: "Repair the False Eye", zh: "化假眼为真眼"),
            goal: LText(en: "Black to play and turn the threatened corner into two true eyes.", zh: "黑先，修补角部斜角缺陷做出两眼。"),
            boardRows: [
                ".X.XO..",
                "XX.XO..",
                "XXXXO..",
                "OOOOO..",
                ".......",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 1, col: 2)],
            hintZone: [GoPoint(row: 1, col: 2)],
            hintText: LText(en: "Seal the missing wall beneath C7 without filling C7 itself!", zh: "补齐 C7 下方的墙面，千万不要填死自己的眼位！"),
            explanation: LText(en: "Connecting at C6 turns C7 into a rock-solid second true eye beside A7.", zh: "C6 粘实后，A7 与 C7 成为两个牢不可破的真眼。")
        ),

        // MARK: - 3. Kill Group (破眼杀棋) — 6 Puzzles
        TsumegoPuzzle(
            id: "kill_01",
            category: .killGroup,
            rankLabel: "17k",
            title: LText(en: "Kill Straight Three", zh: "点杀直三"),
            goal: LText(en: "Black to play and kill White's corner group.", zh: "黑先，点中要点杀死左上角白棋。"),
            boardRows: [
                "...OX..",
                "OOOOX..",
                "XXXXX..",
                ".......",
                ".......",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 0, col: 1)],
            hintZone: [GoPoint(row: 0, col: 1)],
            hintText: LText(en: "Play right in the center of White's 3-point eye space!", zh: "直插白棋直三的正中央！"),
            explanation: LText(en: "B7 prevents White from ever splitting into two eyes.", zh: "点中 B7 后白棋再也无法分出第二只眼，净死。")
        ),
        TsumegoPuzzle(
            id: "kill_02",
            category: .killGroup,
            rankLabel: "16k",
            title: LText(en: "Kill Bent Three", zh: "点杀曲三"),
            goal: LText(en: "Black to play and prevent White from living in the corner.", zh: "黑先，点入曲三急所杀白。"),
            boardRows: [
                "..OX...",
                ".OOX...",
                "OOXX...",
                "XXX....",
                ".......",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 0, col: 0)],
            hintZone: [GoPoint(row: 0, col: 0)],
            hintText: LText(en: "Strike the exact corner bend intersection (A7)!", zh: "果断点入最角落拐点 A7！"),
            explanation: LText(en: "A7 is White's vital point — occupying it destroys White's second eye.", zh: "敌之要点即我之要点，A7 一击点死曲三。")
        ),
        TsumegoPuzzle(
            id: "kill_03",
            category: .killGroup,
            rankLabel: "15k",
            title: LText(en: "Shatter the False Eye", zh: "打吃破假眼"),
            goal: LText(en: "Black to play and prove White's second eye is false.", zh: "黑先，击破白棋假眼净杀全块。"),
            boardRows: [
                ".O.OX..",
                "OO.XX..",
                "OOOX...",
                "XXXX...",
                ".......",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 0, col: 2)],
            hintZone: [GoPoint(row: 0, col: 2)],
            hintText: LText(en: "Capture the lone White stone on the edge (D7) by playing C7!", zh: "在 C7 提掉边上仅剩一口气的白子 D7！"),
            explanation: LText(en: "Capturing D7 collapses C7 into a false eye, leaving White with only one eye at A7.", zh: "提掉 D7 后白棋只剩 A7 一只眼，整块死亡。")
        ),
        TsumegoPuzzle(
            id: "kill_04",
            category: .killGroup,
            rankLabel: "13k",
            title: LText(en: "Kill Pyramid Four", zh: "点杀丁四"),
            goal: LText(en: "Black to play and kill White's T-shaped eye space.", zh: "黑先，一击点死白棋丁四。"),
            boardRows: [
                "...OX..",
                "O.OOX..",
                "OOOOX..",
                "XXXXX..",
                ".......",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 0, col: 1)],
            hintZone: [GoPoint(row: 0, col: 1)],
            hintText: LText(en: "Play the T-junction center point (B7).", zh: "点中“丁”字三叉核心点 B7。"),
            explanation: LText(en: "B7 denies White's only way to form two separate eyes.", zh: "丁四遇点中心必死无疑。")
        ),
        TsumegoPuzzle(
            id: "kill_05",
            category: .killGroup,
            rankLabel: "11k",
            title: LText(en: "Kill Bulky Five", zh: "点杀刀把五"),
            goal: LText(en: "Black to play and kill White's 5-point corner group.", zh: "黑先，点杀角部刀把五。"),
            boardRows: [
                "...OX..",
                "..OOX..",
                "OOOOX..",
                "XXXXX..",
                ".......",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 0, col: 1)],
            hintZone: [GoPoint(row: 0, col: 1)],
            hintText: LText(en: "Strike the inner junction at B7 (row 0, col 1).", zh: "点入刀把五的交汇急所 B7！"),
            explanation: LText(en: "B7 collapses Bulky Five into a single doomed eye.", zh: "占领 B7 后白棋无论如何应对都只能做出一只眼。")
        ),
        TsumegoPuzzle(
            id: "kill_06",
            category: .killGroup,
            rankLabel: "9k",
            title: LText(en: "Kill Flower Six (Rabbity Six)", zh: "点杀梅花六"),
            goal: LText(en: "Black to play and kill White's 6-point Rabbity Six shape!", zh: "黑先，点杀经典“梅花六（葡萄六）”！"),
            boardRows: [
                "XO...OX",
                "XO.O.OX",
                "XOOOOOX",
                "XXXXXXX",
                ".......",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 0, col: 3)],
            hintZone: [GoPoint(row: 0, col: 3)],
            hintText: LText(en: "Look at the central symmetry axis on the top edge (D7)!", zh: "直击正中对称轴上的急所 D7！"),
            explanation: LText(en: "D7 is the heart of the shape — after D7, White can never build two separate eyes!", zh: "正中一点破开全局对称，白棋两边眼位均被牵制而死。")
        ),

        // MARK: - 4. Tesuji (手筋妙手) — 6 Puzzles
        TsumegoPuzzle(
            id: "tes_01",
            category: .tesuji,
            rankLabel: "14k",
            title: LText(en: "Throw-In Snapback", zh: "一扑倒扑手筋"),
            goal: LText(en: "Black to play a sacrifice throw-in that captures 7 White stones via Snapback.", zh: "黑先，扑入虎口发动倒扑全歼七颗白子。"),
            boardRows: [
                ".......",
                "..XXX..",
                ".XOOOX.",
                ".XO..X.",
                ".XOOXX.",
                "..XX...",
                "......."
            ],
            solutionLine: [GoPoint(row: 3, col: 3), GoPoint(row: 3, col: 4), GoPoint(row: 3, col: 3)],
            hintZone: [GoPoint(row: 3, col: 3)],
            hintText: LText(en: "Throw in at D4 to force White to capture, then immediately snap back at D4!", zh: "果断扑入 D4，等白棋提吃后再在 D4 倒扑反提！"),
            explanation: LText(en: "A classic throw-in tesuji turning White's Tiger's Mouth into a 7-stone Snapback capture.", zh: "经典的虎口扑入倒扑手筋，一举全歼七子。")
        ),
        TsumegoPuzzle(
            id: "tes_02",
            category: .tesuji,
            rankLabel: "13k",
            title: LText(en: "Edge Throw-In Snapback", zh: "边线扑吃手筋"),
            goal: LText(en: "Black to play and capture White's 6-stone group along the top edge.", zh: "黑先，利用边线扑入倒扑吃掉顶边六颗白子。"),
            boardRows: [
                "XO..OX.",
                "XOOOOX.",
                ".XXXX..",
                ".......",
                ".......",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 0, col: 2), GoPoint(row: 0, col: 3), GoPoint(row: 0, col: 2)],
            alternateFirstMoves: [GoPoint(row: 0, col: 3)],
            hintZone: [GoPoint(row: 0, col: 2), GoPoint(row: 0, col: 3)],
            hintText: LText(en: "Throw into C7 (or D7); when White captures, White's whole chain drops to 1 liberty!", zh: "直接扑入白棋边线两口内气之一（C7），迫使白棋提吃自紧成一口气！"),
            explanation: LText(en: "White's 6-stone group has no outside liberties, so throwing into the 2-space gap triggers an unstoppable Snapback!", zh: "白棋外围无气，扑入后白棋提子反而只剩一口气，直接反提全歼！")
        ),
        TsumegoPuzzle(
            id: "tes_03",
            category: .tesuji,
            rankLabel: "12k",
            title: LText(en: "Wedge & Double Atari", zh: "挖断双打吃手筋"),
            goal: LText(en: "Black to play a sharp wedge creating an unstoppable Double Atari.", zh: "黑先，犀利一挖形成双打吃。"),
            boardRows: [
                ".......",
                "..X.X..",
                ".XO.OX.",
                ".......",
                ".......",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 2, col: 3)],
            hintZone: [GoPoint(row: 2, col: 3)],
            hintText: LText(en: "Wedge straight between the two White stones at D5!", zh: "直接挖入两颗白子正中央的 D5！"),
            explanation: LText(en: "The wedge simultaneously puts both White stones in Atari while keeping 2 liberties.", zh: "一挖两断，同时打吃左右两颗白子。")
        ),
        TsumegoPuzzle(
            id: "tes_04",
            category: .tesuji,
            rankLabel: "11k",
            title: LText(en: "Twin Atari Cut", zh: "穿心双打手筋"),
            goal: LText(en: "Black to play and double-atari White's two cutting stones!", zh: "黑先，穿入中心同时打吃两颗白子！"),
            boardRows: [
                ".......",
                "..XX...",
                ".XO.X..",
                "..XO...",
                "...X...",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 2, col: 3)],
            hintZone: [GoPoint(row: 2, col: 3)],
            hintText: LText(en: "Strike D5 right between White's two stones — both drop to 1 liberty!", zh: "落子于两颗白子中间的 D5，同时打吃两子！"),
            explanation: LText(en: "D5 splits White's stones and places both in immediate Atari.", zh: "D5 切入腹心，两颗白子同时告急。")
        ),
        TsumegoPuzzle(
            id: "tes_05",
            category: .tesuji,
            rankLabel: "10k",
            title: LText(en: "Rolling Squeeze", zh: "滚打包收紧气"),
            goal: LText(en: "Black to play and squeeze White's 3 stones into capture in 2 moves.", zh: "黑先，两步滚打包收吃掉三颗白子。"),
            boardRows: [
                ".......",
                "..XXX..",
                ".XOOX..",
                ".XO.X..",
                ".X..X..",
                "..XX...",
                "......."
            ],
            solutionLine: [GoPoint(row: 3, col: 3), GoPoint(row: 4, col: 2), GoPoint(row: 4, col: 3)],
            hintZone: [GoPoint(row: 3, col: 3)],
            hintText: LText(en: "Atari from D4 first; after White runs to C3, finish the capture at D3!", zh: "先从 D4 打吃，白棋长入 C3 后再在 D3 一网打尽！"),
            explanation: LText(en: "Always atari from the direction that forces White into a self-atari extension.", zh: "选对打吃方向，让对手每逃一步反而气数减半。")
        ),
        TsumegoPuzzle(
            id: "tes_06",
            category: .tesuji,
            rankLabel: "8k",
            title: LText(en: "Saving by Counter-Capture", zh: "反提棋筋解危"),
            goal: LText(en: "Your Black stone at C5 is in Atari — rescue it by capturing White's cutting stone!", zh: "黑子 C5 正被打吃！不要盲目逃跑，反提白棋棋筋一举解危！"),
            boardRows: [
                ".......",
                "..OX...",
                "..XOX..",
                "..O.X..",
                "...X...",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 3, col: 3)],
            hintZone: [GoPoint(row: 3, col: 3)],
            hintText: LText(en: "White's cutting stone at D5 has only 1 liberty left (D4) — capture it!", zh: "白棋关键断子 D5 也仅剩 D4 一口气，立刻反提！"),
            explanation: LText(en: "Capturing D5 immediately connects your group and rescues C5 in one stroke!", zh: "反提 D5 后黑棋瞬间连成铁板一块，危机迎刃而解。")
        ),

        // MARK: - 5. Capturing Race (对杀紧气) — 6 Puzzles
        TsumegoPuzzle(
            id: "sem_01",
            category: .semiai,
            rankLabel: "16k",
            title: LText(en: "2 Liberties vs. 2 Liberties", zh: "两气对杀：先紧者胜"),
            goal: LText(en: "Both groups have 2 liberties! Black to play and win the capturing race.", zh: "黑白双方各剩 2 口气！黑先抢紧白气赢得对杀。"),
            boardRows: [
                ".XO.XX.",
                ".XOO.X.",
                "XXOOOX.",
                "OOOOOX.",
                "XXXXXX.",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 0, col: 3), GoPoint(row: 0, col: 0), GoPoint(row: 1, col: 4)],
            alternateFirstMoves: [GoPoint(row: 1, col: 4)],
            hintZone: [GoPoint(row: 0, col: 3), GoPoint(row: 1, col: 4)],
            hintText: LText(en: "Put White's 11-stone group in Atari at D7 (or E6), then capture when White tries to race!", zh: "先在 D7 打吃白棋大龙，白棋紧你气时直接提光全部白子！"),
            explanation: LText(en: "In an equal-liberty capturing race with no shared liberties, whoever tightens first wins by one tempo!", zh: "对杀中双方外气相等且无公气时，先动手紧气的一方快一气获胜！")
        ),
        TsumegoPuzzle(
            id: "sem_02",
            category: .semiai,
            rankLabel: "15k",
            title: LText(en: "Fill Outside Liberty First!", zh: "对杀口诀：先紧外气"),
            goal: LText(en: "Black and White share 1 liberty (C7) plus 1 outside liberty each — play the winning move!", zh: "双方各有一口外气加一口公气 C7！牢记“先紧外气”一击致胜！"),
            boardRows: [
                ".X.OX..",
                "XXOO.X.",
                "XXOOOX.",
                "OOOOOX.",
                "XXXXXX.",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 1, col: 4)],
            hintZone: [GoPoint(row: 1, col: 4)],
            hintText: LText(en: "NEVER fill the shared liberty C7 first (White would capture you at A7)! Fill White's OUTSIDE liberty at E6!", zh: "千万别先填公气 C7（否则白棋立刻在 A7 反提黑棋）！先紧白棋外气 E6！"),
            explanation: LText(en: "Golden Semeai rule: fill outside liberties before shared liberties — E6 puts White in fatal Atari while leaving Black safe!", zh: "对杀第一口诀“先紧外气，后紧公气”：落子 E6 把白棋打成一口死气，黑棋稳胜！")
        ),
        TsumegoPuzzle(
            id: "sem_03",
            category: .semiai,
            rankLabel: "14k",
            title: LText(en: "Connect & Atari Together", zh: "连回兼打吃双收"),
            goal: LText(en: "Black to play — rescue your left group and put White's 4 stones in fatal Atari at once!", zh: "黑先，一石二鸟：连回左侧黑棋同时把白棋四子打成死棋！"),
            boardRows: [
                "XOO.X..",
                ".OOXX..",
                "XX.XX..",
                ".OOXX..",
                "OOOXX..",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 2, col: 2)],
            hintZone: [GoPoint(row: 2, col: 2)],
            hintText: LText(en: "Bridge across at C5 to unite with your safe wall AND leave White's top group in Atari!", zh: "在 C5 一粘，既把左侧黑棋连回大部队，又直接打吃上方四颗白子！"),
            explanation: LText(en: "C5 links your endangered stones to full safety while trapping White's 4 stones with a suicide-only liberty at D7!", zh: "C5 一举两得：己方彻底连回安全区，上方白棋仅剩 D7 禁入气必死无疑。")
        ),
        TsumegoPuzzle(
            id: "sem_04",
            category: .semiai,
            rankLabel: "12k",
            title: LText(en: "Big Eye Beats Small Eye", zh: "有眼杀无眼"),
            goal: LText(en: "Black has an eye while White has none — tighten White from the outside to win!", zh: "黑棋有眼、白棋无眼！运用“有眼杀无眼”紧气获胜。"),
            boardRows: [
                ".XO.O..",
                "XXO.O..",
                "XXOOO..",
                "OOOOX..",
                "XXXXX..",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 0, col: 3)],
            hintZone: [GoPoint(row: 0, col: 3)],
            hintText: LText(en: "Play inside White's 2-point liberty pocket (D7) so White cannot form an eye!", zh: "占领 D7 破坏白棋成眼机会！"),
            explanation: LText(en: "Denying White an eye lets Black's single eye win the capturing race cleanly.", zh: "阻止白棋做眼，己方凭一只真眼稳赢对杀。")
        ),
        TsumegoPuzzle(
            id: "sem_05",
            category: .semiai,
            rankLabel: "10k",
            title: LText(en: "Avoid Self-Atari in Semeai", zh: "对杀切忌自紧气"),
            goal: LText(en: "Black to play — save your 2-stone chain by capturing White's 2 stones first!", zh: "黑先，抢先提吃白棋两子，切忌误入自紧陷阱！"),
            boardRows: [
                ".......",
                "..XXX..",
                ".XOOX..",
                ".XXOX..",
                "..OO...",
                "...X...",
                "......."
            ],
            solutionLine: [GoPoint(row: 4, col: 1)],
            hintZone: [GoPoint(row: 4, col: 1)],
            hintText: LText(en: "Count liberties of White's 5-stone group — only 2 liberties (B3 and E3)! Atari from B3!", zh: "白棋五子仅剩 B3、E3 两口气！先紧气打吃！"),
            explanation: LText(en: "Putting White in Atari forces White to respond and seals the race.", zh: "先手打吃抢占对杀制高点。")
        ),
        TsumegoPuzzle(
            id: "sem_06",
            category: .semiai,
            rankLabel: "9k",
            title: LText(en: "Save via Mutual Life (Seki)", zh: "对杀绝境求双活"),
            goal: LText(en: "Black cannot out-count White, so secure Seki (Mutual Life) instead!", zh: "气数不够无法杀白，请走成“双活”保住角部黑棋！"),
            boardRows: [
                "..OO.OX",
                "XX.OOOX",
                "OOOOOOX",
                "XXXXXXX",
                ".......",
                ".......",
                "......."
            ],
            solutionLine: [GoPoint(row: 0, col: 1)],
            hintZone: [GoPoint(row: 0, col: 1)],
            hintText: LText(en: "Make one eye at A7 by playing B7 — then neither player can safely play C6!", zh: "在 B7 做出 A7 单眼，此后双方均不敢填公气 C6！"),
            explanation: LText(en: "Seki rescues the entire Black corner when winning a straight capturing race is impossible.", zh: "无法净杀时谋求双活，是高级死活与对杀中的重要思维。")
        ),

        // MARK: - 6. Endgame (官子收束) — 6 Puzzles
        TsumegoPuzzle(
            id: "end_01",
            category: .endgame,
            rankLabel: "18k",
            title: LText(en: "Seal the Leaking Wall", zh: "堵住官子漏洞"),
            goal: LText(en: "Black to play and protect 8 points of left-side territory.", zh: "黑先，堵住城墙缺口守住左侧实地。"),
            boardRows: [
                "..XO.",
                "..XO.",
                "...O.",
                "..XO.",
                "..XO."
            ],
            solutionLine: [GoPoint(row: 2, col: 2)],
            hintZone: [GoPoint(row: 2, col: 2)],
            hintText: LText(en: "Plug the single gap in your vertical border at C3.", zh: "补上竖排边界正中的缺口 C3。"),
            explanation: LText(en: "Closing C3 immediately locks in the entire left half of the board.", zh: "补上 C3 后左侧全部空地稳稳归黑。")
        ),
        TsumegoPuzzle(
            id: "end_02",
            category: .endgame,
            rankLabel: "16k",
            title: LText(en: "First-Line Hane & Connect", zh: "一路扳粘经典官子"),
            goal: LText(en: "Black to play the optimal 2-move endgame sequence on the top edge.", zh: "黑先，在顶边走出最优的一路扳粘官子。"),
            boardRows: [
                ".......",
                "..XO...",
                "..XO...",
                "..XO...",
                "..XO...",
                "..XO...",
                "..XO..."
            ],
            solutionLine: [GoPoint(row: 0, col: 3), GoPoint(row: 0, col: 4), GoPoint(row: 0, col: 2)],
            hintZone: [GoPoint(row: 0, col: 3)],
            hintText: LText(en: "Hane onto White's column on the 1st line (D7), then connect at C7!", zh: "先在 D7 一路扳，白棋挡住后再粘回 C7！"),
            explanation: LText(en: "First-line hane-and-connect gains 2+ extra points over passively blocking at C7.", zh: "一路扳粘比退守 C7 多赚 2 目以上，是收官必修基本功。")
        ),
        TsumegoPuzzle(
            id: "end_03",
            category: .endgame,
            rankLabel: "15k",
            title: LText(en: "Sente Before Gote", zh: "先手官子占尽便宜"),
            goal: LText(en: "Black to play Sente at the top FIRST, then claim the bottom edge too!", zh: "黑先，先走上方先手打吃，再顺手收掉下方大官子！"),
            boardRows: [
                "...O...",
                "..XO...",
                "..XO...",
                "..XO...",
                "..XO...",
                "..XO...",
                "......."
            ],
            solutionLine: [GoPoint(row: 0, col: 2), GoPoint(row: 0, col: 4), GoPoint(row: 6, col: 3)],
            hintZone: [GoPoint(row: 0, col: 2)],
            hintText: LText(en: "Play C7 first to put White's D7 stone in Atari, then play D1 at the bottom!", zh: "先下 C7 打吃先手，再抢下方 D1 一路扳！"),
            explanation: LText(en: "Playing Sente before Gote wins BOTH edges instead of splitting them 1-to-1.", zh: "先手优先原则让你同时拿下上下两处官子。")
        ),
        TsumegoPuzzle(
            id: "end_04",
            category: .endgame,
            rankLabel: "13k",
            title: LText(en: "Clamp on the Edge", zh: "边线一路点入收官"),
            goal: LText(en: "Black to play and block White's first-line slide into your territory.", zh: "黑先，果断挡住白棋的一路侵入。"),
            boardRows: [
                "..O....",
                ".O.X...",
                ".O.X...",
                ".O.X...",
                ".O.X...",
                ".O.X...",
                ".O.X..."
            ],
            solutionLine: [GoPoint(row: 0, col: 3)],
            hintZone: [GoPoint(row: 0, col: 3)],
            hintText: LText(en: "Block immediately to the right of White's 1st-line stone (D7).", zh: "在白子右侧 D7 坚决挡住。"),
            explanation: LText(en: "Blocking at D7 forces White back to connect at B7 and saves your entire side.", zh: "D7 一挡迫使白棋回补，牢牢守住右侧实地。")
        ),
        TsumegoPuzzle(
            id: "end_05",
            category: .endgame,
            rankLabel: "11k",
            title: LText(en: "Sente Atari on the Border", zh: "边界先手提子官子"),
            goal: LText(en: "Black to play and capture White's overextended border stone!", zh: "黑先，吃掉白棋深入边界的过分之子！"),
            boardRows: [
                "..OX...",
                "..XXO..",
                "..XXO..",
                "...XO..",
                "...XO..",
                "...XO..",
                "...XO.."
            ],
            solutionLine: [GoPoint(row: 0, col: 1)],
            hintZone: [GoPoint(row: 0, col: 1)],
            hintText: LText(en: "White's stone at C7 has only 1 liberty left — capture it immediately!", zh: "白棋顶边 C7 只剩最后一口气，立刻提吃！"),
            explanation: LText(en: "Capturing C7 instantly flips the corner points into Black's column.", zh: "提吃 C7 立刻把左上边角实地全部收入囊中。")
        ),
        TsumegoPuzzle(
            id: "end_06",
            category: .endgame,
            rankLabel: "10k",
            title: LText(en: "Last Neutral Point (+1 Chinese Rule)", zh: "最后一枚单官（中国规则+1）"),
            goal: LText(en: "All borders are sealed — claim the final neutral point instead of filling your own territory!", zh: "边界全部定型！找出最后一枚单官并占领，切忌误填己空。"),
            boardRows: [
                ".XO..",
                ".XO..",
                ".XO..",
                ".XO..",
                ".X.O."
            ],
            solutionLine: [GoPoint(row: 4, col: 2)],
            hintZone: [GoPoint(row: 4, col: 2)],
            hintText: LText(en: "Fill the open border intersection at C1 (row 4, col 2).", zh: "填上底边黑白之间的单官 C1！"),
            explanation: LText(en: "Under Chinese Area Scoring, claiming the last Dame gives you +1 vital point!", zh: "中国数子法下，收下最后一枚单官相当于净赚 1 分！")
        )
    ]

    public static func puzzles(in category: TsumegoCategory) -> [TsumegoPuzzle] {
        allPuzzles.filter { $0.category == category }
    }

    public static func dailyPuzzle(date: Date = Date()) -> TsumegoPuzzle {
        let dayIndex = Calendar.current.ordinality(of: .day, in: .year, for: date) ?? 1
        return allPuzzles[dayIndex % allPuzzles.count]
    }
}
