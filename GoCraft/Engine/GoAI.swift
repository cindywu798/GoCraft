import Foundation

public enum GoAIPersonality: String, Codable, CaseIterable, Identifiable, Sendable {
    case bamboo
    case celadon
    case crane
    case obsidian

    public var id: String { rawValue }

    public func name(_ lang: AppLanguage) -> String {
        switch self {
        case .bamboo: return lang.t("Bamboo (18k)", "小竹 · 18级")
        case .celadon: return lang.t("Celadon (12k)", "青岚 · 12级")
        case .crane: return lang.t("Crane (6k)", "云鹤 · 6级")
        case .obsidian: return lang.t("Obsidian (2k)", "玄石 · 2级")
        }
    }

    public func tagline(_ lang: AppLanguage) -> String {
        switch self {
        case .bamboo: return lang.t("Gentle beginner sparring", "温和启蒙，适合练习吃子")
        case .celadon: return lang.t("Defends atari & builds corners", "注重守角与基础攻防")
        case .crane: return lang.t("Tactical reading & connections", "精准计算手筋与连接")
        case .obsidian: return lang.t("Balanced territory & tactical depth", "全局官子与深度战术读秒")
        }
    }

    public var kyuLabel: String {
        switch self {
        case .bamboo: return "18k"
        case .celadon: return "12k"
        case .crane: return "6k"
        case .obsidian: return "2k"
        }
    }
}

public struct GoCoachHint: Equatable, Sendable {
    public let point: GoPoint?
    public let isPass: Bool
    public let headline: LText
    public let detail: LText

    public init(point: GoPoint?, isPass: Bool, headline: LText, detail: LText) {
        self.point = point
        self.isPass = isPass
        self.headline = headline
        self.detail = detail
    }
}

public struct GoAI: Sendable {
    public init() {}

    private struct EvaluatedMove {
        let point: GoPoint
        let score: Double
        let capturedCount: Int
        let savesAtariCount: Int
        let createsAtariCount: Int
        let connectsGroups: Bool
        let isOpeningCorner: Bool
        let isEndgameBoundary: Bool
    }

    /// Selects a move (or `nil` for Pass) for the current player on `board`.
    public func chooseMove(on board: GoBoard, personality: GoAIPersonality) -> GoPoint? {
        guard !board.isGameOver else { return nil }
        let candidates = evaluateCandidates(on: board, for: board.toPlay, enforceSuperko: true)
        guard !candidates.isEmpty else { return nil }

        // Pass cleanly if opponent just passed and we are ahead or only negative moves remain
        let bestHeuristic = candidates[0]
        if bestHeuristic.score < -18.0 {
            return nil
        }
        if board.consecutivePasses == 1 {
            let score = board.scoreChinese()
            let leading = (board.toPlay == .black && score.blackTotal > score.whiteTotal)
                || (board.toPlay == .white && score.whiteTotal > score.blackTotal)
            if leading && bestHeuristic.score < 22.0 {
                return nil
            }
        }

        switch personality {
        case .bamboo:
            let pool = Array(candidates.prefix(min(5, candidates.count)))
            let viable = pool.filter { $0.score > bestHeuristic.score - 28.0 }
            let pickPool = viable.isEmpty ? [bestHeuristic] : viable
            let idx = Int.random(in: 0..<pickPool.count)
            return pickPool[idx].point

        case .celadon:
            let pool = Array(candidates.prefix(min(3, candidates.count)))
            let viable = pool.filter { $0.score > bestHeuristic.score - 10.0 }
            return (viable.randomElement() ?? bestHeuristic).point

        case .crane:
            return chooseWithLookahead(on: board, candidates: Array(candidates.prefix(7)), rolloutsPerMove: 3)

        case .obsidian:
            return chooseWithLookahead(on: board, candidates: Array(candidates.prefix(9)), rolloutsPerMove: 6)
        }
    }

    /// Generates an educational bilingual Coach Hint explaining *why* a move is recommended.
    public func coachHint(on board: GoBoard) -> GoCoachHint {
        let player = board.toPlay
        let candidates = evaluateCandidates(on: board, for: player, enforceSuperko: true)
        guard let top = candidates.first, top.score >= -12.0 else {
            return GoCoachHint(
                point: nil,
                isPass: true,
                headline: LText(en: "Time to Pass", zh: "建议停一手"),
                detail: LText(
                    en: "All boundaries are settled and no profitable intersections remain. Pass to enter scoring.",
                    zh: "棋盘边界已定型，没有更有价值的落点，建议停一手进入终局数子。"
                )
            )
        }

        let refined = chooseWithLookahead(on: board, candidates: Array(candidates.prefix(6)), rolloutsPerMove: 3) ?? top.point
        let chosen = candidates.first(where: { $0.point == refined }) ?? top
        let coord = chosen.point.coordinateLabel(boardSize: board.size)

        if chosen.capturedCount > 0 {
            let n = chosen.capturedCount
            return GoCoachHint(
                point: chosen.point,
                isPass: false,
                headline: LText(en: "Capture at \(coord)", zh: "提子：落于 \(coord)"),
                detail: LText(
                    en: "Playing \(coord) immediately captures \(n) opponent stone\(n > 1 ? "s" : ""), securing territory and liberties.",
                    zh: "下在 \(coord) 可立刻提掉对方 \(n) 颗棋子，既扩大实地又增加己方气数。"
                )
            )
        }

        if chosen.savesAtariCount > 0 {
            return GoCoachHint(
                point: chosen.point,
                isPass: false,
                headline: LText(en: "Save Group at \(coord)", zh: "长出脱险：\(coord)"),
                detail: LText(
                    en: "Your stones are in atari (1 liberty left)! Extending at \(coord) rescues the group and creates breathing room.",
                    zh: "己方棋筋正处于打吃（仅剩 1 口气）！在 \(coord) 长出可立即脱险并增加气数。"
                )
            )
        }

        if chosen.createsAtariCount > 0 {
            return GoCoachHint(
                point: chosen.point,
                isPass: false,
                headline: LText(en: "Atari Attack at \(coord)", zh: "打吃进攻：\(coord)"),
                detail: LText(
                    en: "Playing \(coord) puts an opponent group into atari, forcing a passive reply and gaining sente.",
                    zh: "在 \(coord) 打吃对方棋子，迫使对手应对并掌握先手主动权。"
                )
            )
        }

        if chosen.connectsGroups {
            return GoCoachHint(
                point: chosen.point,
                isPass: false,
                headline: LText(en: "Solid Connection at \(coord)", zh: "稳固连接：\(coord)"),
                detail: LText(
                    en: "Connecting your groups at \(coord) removes cutting weaknesses and strengthens your shape.",
                    zh: "在 \(coord) 补强连接，消除断点并让己方棋形更厚实。"
                )
            )
        }

        if chosen.isOpeningCorner {
            return GoCoachHint(
                point: chosen.point,
                isPass: false,
                headline: LText(en: "Corner & Side Frame at \(coord)", zh: "金角银边：\(coord)"),
                detail: LText(
                    en: "Corners are easiest to surround with territory (\"Golden Corners, Silver Sides\"). Claim \(coord) on the 3rd or 4th line.",
                    zh: "围棋谚语“金角银边草肚皮”，抢占 \(coord) 附近的三四线角边效率最高。"
                )
            )
        }

        return GoCoachHint(
            point: chosen.point,
            isPass: false,
            headline: LText(en: "Key Territory Point \(coord)", zh: "实地要点：\(coord)"),
            detail: LText(
                en: "Playing \(coord) expands your territory while pressing against your opponent's boundary.",
                zh: "落子于 \(coord) 可兼顾围空与压迫对手边界，是当前全局的要点。"
            )
        )
    }

    private func chooseWithLookahead(on board: GoBoard, candidates: [EvaluatedMove], rolloutsPerMove: Int) -> GoPoint? {
        guard !candidates.isEmpty else { return nil }
        let player = board.toPlay
        var bestPoint = candidates[0].point
        var bestCombined = -Double.infinity

        for cand in candidates {
            guard case let .success((_, nextBoard)) = board.validateMove(cand.point, as: player, enforceSuperko: true) else {
                continue
            }

            // 1-ply opponent tactical reply check
            let oppReplies = evaluateCandidates(on: nextBoard, for: player.opposite, enforceSuperko: false)
            let worstOppGain = oppReplies.first?.score ?? 0.0

            // Fast semi-guided rollouts for territory expectation
            var rolloutSum = 0.0
            let maxPlies = board.size <= 9 ? 16 : 12
            for _ in 0..<rolloutsPerMove {
                rolloutSum += fastPlayoutScore(from: nextBoard, perspective: player, maxPlies: maxPlies)
            }
            let avgRollout = rolloutSum / Double(max(1, rolloutsPerMove))

            let combined = cand.score - worstOppGain * 0.48 + avgRollout * 2.2
            if combined > bestCombined {
                bestCombined = combined
                bestPoint = cand.point
            }
        }

        return bestPoint
    }

    private func fastPlayoutScore(from startBoard: GoBoard, perspective: StoneColor, maxPlies: Int) -> Double {
        var b = startBoard
        for _ in 0..<maxPlies {
            if b.isGameOver { break }
            let moves = evaluateCandidates(on: b, for: b.toPlay, enforceSuperko: false, quickMode: true)
            guard let first = moves.first, first.score > -16.0 else {
                b = b.applyingPass()
                continue
            }
            let topSlice = moves.prefix(min(3, moves.count))
            let chosen = topSlice.randomElement() ?? first
            if case let .success((_, next)) = b.validateMove(chosen.point, as: b.toPlay, enforceSuperko: false) {
                b = next
            } else {
                b = b.applyingPass()
            }
        }
        let balance = b.liveBalanceEstimate()
        return perspective == .black ? balance : -balance
    }

    private func evaluateCandidates(
        on board: GoBoard,
        for player: StoneColor,
        enforceSuperko: Bool,
        quickMode: Bool = false
    ) -> [EvaluatedMove] {
        let n = board.size
        let opponent = player.opposite
        let existingGroups = board.allGroups()
        var groupByStone: [GoPoint: GoGroup] = [:]
        for g in existingGroups {
            for s in g.stones {
                groupByStone[s] = g
            }
        }

        let isOpening = board.moveCount < (n == 9 ? 10 : 18)
        let starSet = Set(board.starPoints())
        var evaluated: [EvaluatedMove] = []

        for r in 0..<n {
            for c in 0..<n {
                let pt = GoPoint(row: r, col: c)
                guard board[pt] == nil else { continue }
                guard case let .success((captured, nextBoard)) = board.validateMove(pt, as: player, enforceSuperko: enforceSuperko) else {
                    continue
                }

                // Never fill own true eye unless capturing an enemy group!
                if captured.isEmpty && board.isTrueEye(pt, for: player) {
                    continue
                }

                var score = 0.0
                var savesAtariCount = 0
                var createsAtariCount = 0
                var connectsGroups = false
                var isOpeningCorner = false
                var isEndgameBoundary = false

                // 1. Immediate captures
                if !captured.isEmpty {
                    score += 48.0 + Double(captured.count) * 26.0
                }

                // 2. Inspect own group after playing
                let ownAfter = nextBoard.group(at: pt)
                let ownLibsAfter = ownAfter?.liberties.count ?? 0

                // Self-atari check (heavy penalty if no capture and leaves 1 liberty)
                if captured.isEmpty && ownLibsAfter == 1 {
                    let groupSize = ownAfter?.stones.count ?? 1
                    score -= 42.0 + Double(groupSize) * 14.0
                } else if captured.isEmpty && ownLibsAfter == 2 {
                    score += 2.0
                } else {
                    score += min(10.0, Double(ownLibsAfter) * 2.2)
                }

                // 3. Inspect adjacent friendly & enemy groups BEFORE this move
                let neighbors = pt.neighbors(boardSize: n)
                var adjFriendlyGroups: Set<GoGroup> = []
                var adjEnemyGroups: Set<GoGroup> = []
                for nb in neighbors {
                    if let g = groupByStone[nb] {
                        if g.color == player {
                            adjFriendlyGroups.insert(g)
                        } else {
                            adjEnemyGroups.insert(g)
                        }
                    }
                }

                // Saving own group in atari
                for fg in adjFriendlyGroups where fg.isInAtari {
                    if ownLibsAfter >= 2 {
                        savesAtariCount += fg.stones.count
                        score += 38.0 + Double(fg.stones.count) * 22.0
                    } else {
                        // Trying to escape into 1 liberty is usually pointless self-atari
                        score -= 18.0
                    }
                }

                // Connecting two separate friendly groups
                if adjFriendlyGroups.count >= 2 && ownLibsAfter >= 2 {
                    connectsGroups = true
                    score += 18.0 + Double(adjFriendlyGroups.count - 1) * 8.0
                    // Extra bonus if connecting weak groups (<= 2 liberties)
                    if adjFriendlyGroups.contains(where: { $0.liberties.count <= 2 }) {
                        score += 16.0
                    }
                }

                // Putting opponent groups in atari or reducing liberties
                var seenEnemyAfter: Set<GoGroup> = []
                for nb in neighbors {
                    if nextBoard[nb] == opponent, let egAfter = nextBoard.group(at: nb), !seenEnemyAfter.contains(egAfter) {
                        seenEnemyAfter.insert(egAfter)
                        if egAfter.isInAtari {
                            createsAtariCount += egAfter.stones.count
                            score += 24.0 + Double(egAfter.stones.count) * 10.0
                        } else if egAfter.liberties.count == 2 {
                            score += 9.0
                        }
                    }
                }

                // Cutting two separate enemy groups
                if adjEnemyGroups.count >= 2 && ownLibsAfter >= 2 {
                    score += 15.0
                }

                // 4. Geometry: line from edge (1st line = 0, 2nd = 1, 3rd = 2, 4th = 3)
                let edgeDist = min(min(r, n - 1 - r), min(c, n - 1 - c))
                let distRow = min(r, n - 1 - r)
                let distCol = min(c, n - 1 - c)

                if isOpening {
                    if starSet.contains(pt) {
                        score += 20.0
                        isOpeningCorner = true
                    } else if (distRow == 2 || distRow == 3) && (distCol == 2 || distCol == 3) {
                        score += 17.0
                        isOpeningCorner = true
                    } else if edgeDist == 2 || edgeDist == 3 {
                        score += 9.0
                    } else if edgeDist == 0 {
                        score -= 16.0
                    } else if edgeDist == 1 && adjEnemyGroups.isEmpty {
                        score -= 8.0
                    }
                } else {
                    if edgeDist == 0 {
                        // First-line play only good near contact/endgame
                        if !adjEnemyGroups.isEmpty && !adjFriendlyGroups.isEmpty {
                            isEndgameBoundary = true
                            score += 7.0
                        } else if adjEnemyGroups.isEmpty {
                            score -= 14.0
                        }
                    } else if edgeDist == 1 || edgeDist == 2 {
                        score += 4.0
                    }
                }

                // 5. Avoid playing inside already-settled friendly territory or empty triangle clumps
                if !quickMode {
                    let sameOrtho = neighbors.filter { board[$0] == player }.count
                    let enemyOrtho = neighbors.filter { board[$0] == opponent }.count
                    let diags = pt.diagonals(boardSize: n)
                    let sameDiag = diags.filter { board[$0] == player }.count
                    let enemyDiag = diags.filter { board[$0] == opponent }.count

                    // Good shape: Tiger's mouth / diagonal / hane near opponent
                    if enemyOrtho >= 1 && sameDiag >= 1 && ownLibsAfter >= 2 {
                        score += 7.0
                    }
                    if enemyOrtho >= 1 && sameOrtho >= 1 {
                        isEndgameBoundary = true
                        score += 6.5
                    }
                    // Empty triangle mild penalty when not urgent
                    if sameOrtho >= 2 && sameDiag >= 1 && enemyOrtho == 0 && !connectsGroups && captured.isEmpty {
                        score -= 8.5
                    }
                    // Playing deep inside pure friendly territory with no enemies nearby
                    if enemyOrtho == 0 && enemyDiag == 0 && sameOrtho >= 3 && captured.isEmpty && !connectsGroups {
                        score -= 22.0
                    }
                    // Proximity to last move encourages local fight responses
                    if let last = board.lastMove {
                        let d = abs(last.row - r) + abs(last.col - c)
                        if d == 1 || d == 2 {
                            score += 4.5
                        }
                    }
                }

                // Tiny deterministic jitter so identical symmetrical openings feel lively
                score += Double.random(in: -0.6...0.6)

                evaluated.append(EvaluatedMove(
                    point: pt,
                    score: score,
                    capturedCount: captured.count,
                    savesAtariCount: savesAtariCount,
                    createsAtariCount: createsAtariCount,
                    connectsGroups: connectsGroups,
                    isOpeningCorner: isOpeningCorner,
                    isEndgameBoundary: isEndgameBoundary
                ))
            }
        }

        return evaluated.sorted { $0.score > $1.score }
    }
}
