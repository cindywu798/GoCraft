import Foundation

public enum StoneColor: Int, Codable, Hashable, CaseIterable, Sendable {
    case black = 1
    case white = 2

    public var opposite: StoneColor {
        self == .black ? .white : .black
    }

    public func name(_ lang: AppLanguage) -> String {
        switch self {
        case .black: return lang.t("Black", "黑棋")
        case .white: return lang.t("White", "白棋")
        }
    }

    public func stoneLabel(_ lang: AppLanguage) -> String {
        switch self {
        case .black: return lang.t("Black Stone", "黑子")
        case .white: return lang.t("White Stone", "白子")
        }
    }
}

public struct GoPoint: Codable, Hashable, Comparable, Identifiable, Sendable {
    public let row: Int
    public let col: Int

    public init(row: Int, col: Int) {
        self.row = row
        self.col = col
    }

    public var id: String { "\(row),\(col)" }

    public static func < (lhs: GoPoint, rhs: GoPoint) -> Bool {
        if lhs.row != rhs.row { return lhs.row < rhs.row }
        return lhs.col < rhs.col
    }

    private static let colLetters = Array("ABCDEFGHJKLMNOPQRST")

    public func coordinateLabel(boardSize: Int) -> String {
        guard col >= 0, col < Self.colLetters.count, row >= 0, row < boardSize else {
            return "(\(row),\(col))"
        }
        return "\(Self.colLetters[col])\(boardSize - row)"
    }

    public static func fromCoordinate(_ label: String, boardSize: Int) -> GoPoint? {
        let trimmed = label.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        guard let first = trimmed.first, let colIdx = colLetters.firstIndex(of: first) else {
            return nil
        }
        guard let rowNumber = Int(trimmed.dropFirst()), rowNumber >= 1, rowNumber <= boardSize else {
            return nil
        }
        let rowIdx = boardSize - rowNumber
        guard colIdx >= 0, colIdx < boardSize else { return nil }
        return GoPoint(row: rowIdx, col: colIdx)
    }

    public func neighbors(boardSize: Int) -> [GoPoint] {
        var result: [GoPoint] = []
        result.reserveCapacity(4)
        if row > 0 { result.append(GoPoint(row: row - 1, col: col)) }
        if row + 1 < boardSize { result.append(GoPoint(row: row + 1, col: col)) }
        if col > 0 { result.append(GoPoint(row: row, col: col - 1)) }
        if col + 1 < boardSize { result.append(GoPoint(row: row, col: col + 1)) }
        return result
    }

    public func diagonals(boardSize: Int) -> [GoPoint] {
        var result: [GoPoint] = []
        result.reserveCapacity(4)
        let offsets = [(-1, -1), (-1, 1), (1, -1), (1, 1)]
        for (dr, dc) in offsets {
            let nr = row + dr
            let nc = col + dc
            if nr >= 0, nr < boardSize, nc >= 0, nc < boardSize {
                result.append(GoPoint(row: nr, col: nc))
            }
        }
        return result
    }
}

public struct GoMoveRecord: Codable, Hashable, Identifiable, Sendable {
    public let id: UUID
    public let moveNumber: Int
    public let color: StoneColor
    public let point: GoPoint?
    public let capturedCount: Int

    public init(id: UUID = UUID(), moveNumber: Int, color: StoneColor, point: GoPoint?, capturedCount: Int = 0) {
        self.id = id
        self.moveNumber = moveNumber
        self.color = color
        self.point = point
        self.capturedCount = capturedCount
    }

    public func displayText(boardSize: Int, lang: AppLanguage) -> String {
        if let pt = point {
            return pt.coordinateLabel(boardSize: boardSize)
        }
        return lang.t("Pass", "停一手")
    }
}

public struct GoGroup: Hashable, Sendable {
    public let color: StoneColor
    public let stones: Set<GoPoint>
    public let liberties: Set<GoPoint>

    public var isInAtari: Bool {
        liberties.count == 1
    }
}

public enum GoMoveError: Error, Equatable, Sendable {
    case outOfBounds
    case occupied
    case suicide
    case koViolation
    case gameOver

    public func message(_ lang: AppLanguage) -> String {
        switch self {
        case .outOfBounds:
            return lang.t("Intersection is outside the board.", "落点超出棋盘范围。")
        case .occupied:
            return lang.t("There is already a stone on this intersection.", "该交叉点已有棋子。")
        case .suicide:
            return lang.t("Suicide move is illegal: a stone must have liberties or capture opponent stones.", "禁入点（自杀手）：落子后必须有气，或能立刻提掉对方棋子。")
        case .koViolation:
            return lang.t("Ko rule violation: you cannot immediately recapture the same board position.", "违反打劫规则（禁全同）：不能立刻提回，需先在别处寻劫。")
        case .gameOver:
            return lang.t("The game has already ended after two consecutive passes.", "双方连续停一手，本局已结束。")
        }
    }
}

public struct GoScoreSummary: Equatable, Sendable {
    public let blackStones: Int
    public let whiteStones: Int
    public let blackTerritory: Int
    public let whiteTerritory: Int
    public let blackCaptures: Int
    public let whiteCaptures: Int
    public let komi: Double
    public let blackTotal: Double
    public let whiteTotal: Double
    public let winner: StoneColor
    public let margin: Double
    public let territoryMap: [GoPoint: StoneColor]

    public func headline(_ lang: AppLanguage) -> String {
        let formatted = String(format: "%.1f", margin)
        switch winner {
        case .black:
            return lang.t("Black wins by \(formatted) pts", "黑棋胜 \(formatted) 子/目")
        case .white:
            return lang.t("White wins by \(formatted) pts", "白棋胜 \(formatted) 子/目")
        }
    }
}

public enum GoBoardTheme: String, Codable, CaseIterable, Identifiable, Sendable {
    case kaya
    case bamboo
    case slate

    public var id: String { rawValue }

    public func title(_ lang: AppLanguage) -> String {
        switch self {
        case .kaya: return lang.t("Golden Kaya", "本榧古木")
        case .bamboo: return lang.t("Zen Bamboo", "雅致青竹")
        case .slate: return lang.t("Ink Mist", "水墨石盘")
        }
    }
}

public enum BoardMarkerTint: Hashable, Sendable {
    case jade
    case vermilion
    case gold
    case indigo
    case ink
}

public enum BoardMarkerKind: Hashable, Sendable {
    case circle
    case triangle
    case square
    case cross
    case label(String)
    case vitalGlow
    case libertyDot
}

public struct BoardMarker: Identifiable, Hashable, Sendable {
    public let point: GoPoint
    public let kind: BoardMarkerKind
    public let tint: BoardMarkerTint

    public init(point: GoPoint, kind: BoardMarkerKind, tint: BoardMarkerTint = .vermilion) {
        self.point = point
        self.kind = kind
        self.tint = tint
    }

    public var id: String { "\(point.row)-\(point.col)-\(String(describing: kind))" }
}

public enum GoBoardSizeOption: Int, Codable, CaseIterable, Identifiable, Sendable {
    case nine = 9
    case thirteen = 13

    public var id: Int { rawValue }

    public func label(_ lang: AppLanguage) -> String {
        switch self {
        case .nine: return lang.t("9×9 Quick", "9路入门")
        case .thirteen: return lang.t("13×13 Club", "13路进阶")
        }
    }

    public var defaultKomi: Double {
        self == .nine ? 5.5 : 6.5
    }
}
