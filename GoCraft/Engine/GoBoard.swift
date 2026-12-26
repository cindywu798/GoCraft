import Foundation

public struct GoBoard: Hashable, Sendable {
    public let size: Int
    public private(set) var grid: [StoneColor?]
    public var toPlay: StoneColor
    public var koPoint: GoPoint?
    public var positionHistory: Set<[StoneColor?]>
    public var blackCaptures: Int
    public var whiteCaptures: Int
    public var consecutivePasses: Int
    public var lastMove: GoPoint?
    public var moveCount: Int
    public var komi: Double

    public init(
        size: Int = 9,
        toPlay: StoneColor = .black,
        komi: Double? = nil
    ) {
        self.size = size
        self.grid = Array(repeating: nil, count: size * size)
        self.toPlay = toPlay
        self.koPoint = nil
        self.positionHistory = [Array(repeating: nil, count: size * size)]
        self.blackCaptures = 0
        self.whiteCaptures = 0
        self.consecutivePasses = 0
        self.lastMove = nil
        self.moveCount = 0
        if let komi {
            self.komi = komi
        } else {
            switch size {
            case 9: self.komi = 5.5
            case 13: self.komi = 6.5
            default: self.komi = 7.5
            }
        }
    }

    public func isValid(_ point: GoPoint) -> Bool {
        point.row >= 0 && point.row < size && point.col >= 0 && point.col < size
    }

    public subscript(row: Int, col: Int) -> StoneColor? {
        get {
            guard row >= 0, row < size, col >= 0, col < size else { return nil }
            return grid[row * size + col]
        }
        set {
            guard row >= 0, row < size, col >= 0, col < size else { return }
            grid[row * size + col] = newValue
        }
    }

    public subscript(point: GoPoint) -> StoneColor? {
        get { self[point.row, point.col] }
        set { self[point.row, point.col] = newValue }
    }

    public var isGameOver: Bool {
        consecutivePasses >= 2
    }

    public static func fromASCII(
        _ rows: [String],
        toPlay: StoneColor = .black,
        koPoint: GoPoint? = nil,
        komi: Double = 5.5
    ) -> GoBoard {
        let cleaned = rows.map { $0.replacingOccurrences(of: " ", with: "") }
        let n = cleaned.count
        var board = GoBoard(size: n, toPlay: toPlay, komi: komi)
        for r in 0..<n {
            let chars = Array(cleaned[r])
            for c in 0..<min(n, chars.count) {
                switch chars[c] {
                case "X", "B", "x", "b":
                    board[r, c] = .black
                case "O", "W", "o", "w":
                    board[r, c] = .white
                default:
                    board[r, c] = nil
                }
            }
        }
        board.koPoint = koPoint
        board.positionHistory = [board.grid]
        return board
    }

    public static func standardHandicap(size: Int, handicap: Int) -> GoBoard {
        var board = GoBoard(size: size, toPlay: handicap >= 2 ? .white : .black, komi: handicap >= 2 ? 0.5 : (size == 9 ? 5.5 : 6.5))
        guard handicap >= 2 else { return board }

        let inset = size >= 13 ? 3 : 2
        let far = size - 1 - inset
        let mid = size / 2
        let corners: [GoPoint] = [
            GoPoint(row: inset, col: far),
            GoPoint(row: far, col: inset),
            GoPoint(row: far, col: far),
            GoPoint(row: inset, col: inset),
            GoPoint(row: mid, col: mid)
        ]
        for pt in corners.prefix(min(handicap, corners.count)) {
            board[pt] = .black
        }
        board.positionHistory = [board.grid]
        return board
    }

    public func starPoints() -> [GoPoint] {
        switch size {
        case 5:
            return [GoPoint(row: 2, col: 2)]
        case 7:
            return [
                GoPoint(row: 2, col: 2), GoPoint(row: 2, col: 4),
                GoPoint(row: 3, col: 3),
                GoPoint(row: 4, col: 2), GoPoint(row: 4, col: 4)
            ]
        case 9:
            return [
                GoPoint(row: 2, col: 2), GoPoint(row: 2, col: 6),
                GoPoint(row: 4, col: 4),
                GoPoint(row: 6, col: 2), GoPoint(row: 6, col: 6)
            ]
        case 13:
            return [
                GoPoint(row: 3, col: 3), GoPoint(row: 3, col: 9),
                GoPoint(row: 6, col: 6),
                GoPoint(row: 9, col: 3), GoPoint(row: 9, col: 9)
            ]
        case 19:
            let coords = [3, 9, 15]
            var pts: [GoPoint] = []
            for r in coords {
                for c in coords {
                    pts.append(GoPoint(row: r, col: c))
                }
            }
            return pts
        default:
            return [GoPoint(row: size / 2, col: size / 2)]
        }
    }

    /// Breadth-first flood fill returning the connected chain and all its orthogonal liberties.
    public func group(at start: GoPoint) -> GoGroup? {
        guard isValid(start), let color = self[start] else { return nil }
        var stones: Set<GoPoint> = [start]
        var liberties: Set<GoPoint> = []
        var queue: [GoPoint] = [start]
        var head = 0

        while head < queue.count {
            let current = queue[head]
            head += 1
            for nb in current.neighbors(boardSize: size) {
                if let nbColor = self[nb] {
                    if nbColor == color && !stones.contains(nb) {
                        stones.insert(nb)
                        queue.append(nb)
                    }
                } else {
                    liberties.insert(nb)
                }
            }
        }
        return GoGroup(color: color, stones: stones, liberties: liberties)
    }

    public func allGroups() -> [GoGroup] {
        var visited: Set<GoPoint> = []
        var result: [GoGroup] = []
        for r in 0..<size {
            for c in 0..<size {
                let pt = GoPoint(row: r, col: c)
                guard self[pt] != nil, !visited.contains(pt) else { continue }
                if let g = group(at: pt) {
                    visited.formUnion(g.stones)
                    result.append(g)
                }
            }
        }
        return result
    }

    public func groupsInAtari(color: StoneColor? = nil) -> [GoGroup] {
        allGroups().filter { group in
            group.isInAtari && (color == nil || group.color == color)
        }
    }

    public func validateMove(
        _ point: GoPoint,
        as explicitColor: StoneColor? = nil,
        enforceSuperko: Bool = false
    ) -> Result<(captured: [GoPoint], nextBoard: GoBoard), GoMoveError> {
        if isGameOver {
            return .failure(.gameOver)
        }
        guard isValid(point) else {
            return .failure(.outOfBounds)
        }
        guard self[point] == nil else {
            return .failure(.occupied)
        }
        if let ko = koPoint, ko == point {
            return .failure(.koViolation)
        }

        let player = explicitColor ?? toPlay
        let opponent = player.opposite
        var next = self
        next[point] = player

        // Capture any adjacent opponent chains with 0 liberties
        var capturedSet: Set<GoPoint> = []
        for nb in point.neighbors(boardSize: size) {
            if next[nb] == opponent && !capturedSet.contains(nb) {
                if let enemyGroup = next.group(at: nb), enemyGroup.liberties.isEmpty {
                    for deadStone in enemyGroup.stones {
                        capturedSet.insert(deadStone)
                    }
                }
            }
        }

        for dead in capturedSet {
            next[dead] = nil
        }

        // Check suicide rule on placed stone's own chain
        guard let ownGroup = next.group(at: point) else {
            return .failure(.suicide)
        }
        if ownGroup.liberties.isEmpty {
            return .failure(.suicide)
        }

        // Positional superko protection for full games
        if enforceSuperko && positionHistory.contains(next.grid) {
            return .failure(.koViolation)
        }

        // Simple Ko detection: exactly 1 stone captured, placed stone is a single-stone chain with 1 liberty
        if capturedSet.count == 1,
           ownGroup.stones.count == 1,
           ownGroup.liberties.count == 1,
           let recapturable = capturedSet.first,
           ownGroup.liberties.contains(recapturable) {
            next.koPoint = recapturable
        } else {
            next.koPoint = nil
        }

        if player == .black {
            next.blackCaptures += capturedSet.count
        } else {
            next.whiteCaptures += capturedSet.count
        }
        next.consecutivePasses = 0
        next.lastMove = point
        next.moveCount += 1
        next.toPlay = opponent
        next.positionHistory.insert(next.grid)

        return .success((captured: Array(capturedSet).sorted(), nextBoard: next))
    }

    public func applyingPass() -> GoBoard {
        var next = self
        next.koPoint = nil
        next.consecutivePasses += 1
        next.lastMove = nil
        next.moveCount += 1
        next.toPlay = toPlay.opposite
        return next
    }

    public func legalMoves(for explicitColor: StoneColor? = nil, enforceSuperko: Bool = false) -> [GoPoint] {
        var moves: [GoPoint] = []
        for r in 0..<size {
            for c in 0..<size {
                let pt = GoPoint(row: r, col: c)
                guard self[pt] == nil else { continue }
                if case .success = validateMove(pt, as: explicitColor, enforceSuperko: enforceSuperko) {
                    moves.append(pt)
                }
            }
        }
        return moves
    }

    /// Standard eye-shape heuristic: all orthogonal neighbors are `color`, and diagonal enemy count is 0 (edge/corner) or <= 1 (center).
    public func isTrueEye(_ point: GoPoint, for color: StoneColor) -> Bool {
        guard isValid(point), self[point] == nil else { return false }
        let orth = point.neighbors(boardSize: size)
        guard orth.allSatisfy({ self[$0] == color }) else { return false }

        let diags = point.diagonals(boardSize: size)
        let enemyDiags = diags.filter { self[$0] == color.opposite }.count
        if orth.count < 4 {
            return enemyDiags == 0
        }
        return enemyDiags <= 1
    }

    public func stoneCounts() -> (black: Int, white: Int) {
        var b = 0
        var w = 0
        for cell in grid {
            if cell == .black { b += 1 }
            else if cell == .white { w += 1 }
        }
        return (b, w)
    }

    /// Chinese Area Scoring (stones on board + surrounded territory + komi for White).
    public func scoreChinese(deadStones: Set<GoPoint> = []) -> GoScoreSummary {
        var working = self
        for dead in deadStones {
            working[dead] = nil
        }

        var blackStones = 0
        var whiteStones = 0
        for r in 0..<size {
            for c in 0..<size {
                if working[r, c] == .black { blackStones += 1 }
                else if working[r, c] == .white { whiteStones += 1 }
            }
        }

        var visited: Set<GoPoint> = []
        var blackTerritory = 0
        var whiteTerritory = 0
        var territoryMap: [GoPoint: StoneColor] = [:]

        for r in 0..<size {
            for c in 0..<size {
                let start = GoPoint(row: r, col: c)
                guard working[start] == nil, !visited.contains(start) else { continue }

                var region: [GoPoint] = []
                var queue: [GoPoint] = [start]
                visited.insert(start)
                var touchesBlack = false
                var touchesWhite = false
                var head = 0

                while head < queue.count {
                    let curr = queue[head]
                    head += 1
                    region.append(curr)
                    for nb in curr.neighbors(boardSize: size) {
                        if let st = working[nb] {
                            if st == .black { touchesBlack = true }
                            else { touchesWhite = true }
                        } else if !visited.contains(nb) {
                            visited.insert(nb)
                            queue.append(nb)
                        }
                    }
                }

                if touchesBlack && !touchesWhite {
                    blackTerritory += region.count
                    for pt in region { territoryMap[pt] = .black }
                } else if touchesWhite && !touchesBlack {
                    whiteTerritory += region.count
                    for pt in region { territoryMap[pt] = .white }
                }
            }
        }

        let blackTotal = Double(blackStones + blackTerritory)
        let whiteTotal = Double(whiteStones + whiteTerritory) + komi
        let winner: StoneColor = blackTotal >= whiteTotal ? .black : .white
        let margin = abs(blackTotal - whiteTotal)

        return GoScoreSummary(
            blackStones: blackStones,
            whiteStones: whiteStones,
            blackTerritory: blackTerritory,
            whiteTerritory: whiteTerritory,
            blackCaptures: blackCaptures,
            whiteCaptures: whiteCaptures,
            komi: komi,
            blackTotal: blackTotal,
            whiteTotal: whiteTotal,
            winner: winner,
            margin: margin,
            territoryMap: territoryMap
        )
    }

    /// Radiated influence heatmap for beginner-friendly territory visualization (+1.0 Black, -1.0 White).
    public func estimateInfluenceMap() -> [GoPoint: Double] {
        var raw = Array(repeating: 0.0, count: size * size)
        for r in 0..<size {
            for c in 0..<size {
                guard let st = self[r, c] else { continue }
                let sign = st == .black ? 1.0 : -1.0
                let groupLibs = group(at: GoPoint(row: r, col: c))?.liberties.count ?? 1
                let strength = groupLibs == 1 ? 0.45 : (groupLibs >= 3 ? 1.15 : 0.85)
                for rr in 0..<size {
                    for cc in 0..<size {
                        let dist = abs(rr - r) + abs(cc - c)
                        if dist <= 4 {
                            let falloff = pow(0.52, Double(dist))
                            raw[rr * size + cc] += sign * strength * falloff
                        }
                    }
                }
            }
        }

        var map: [GoPoint: Double] = [:]
        for r in 0..<size {
            for c in 0..<size {
                let pt = GoPoint(row: r, col: c)
                if self[pt] == nil {
                    let v = max(-1.0, min(1.0, raw[r * size + c] * 0.65))
                    if abs(v) >= 0.24 {
                        map[pt] = v
                    }
                }
            }
        }
        return map
    }

    /// Estimates probable score mid-game combining stones, enclosed territory, and strong influence.
    public func liveBalanceEstimate() -> Double {
        let exact = scoreChinese()
        let inf = estimateInfluenceMap()
        var blackInf = 0.0
        var whiteInf = 0.0
        for (pt, val) in inf {
            if exact.territoryMap[pt] == nil {
                if val > 0.35 { blackInf += val * 0.7 }
                else if val < -0.35 { whiteInf += (-val) * 0.7 }
            }
        }
        return (exact.blackTotal + blackInf) - (exact.whiteTotal + whiteInf)
    }
}
