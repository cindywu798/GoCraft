import Foundation

public struct GoLessonStep: Identifiable, Hashable, Sendable {
    public let id: String
    public let boardRows: [String]
    public let toPlay: StoneColor
    public let koPoint: GoPoint?
    public let title: LText
    public let prompt: LText
    public let hint: LText
    public let successNote: LText
    /// Accepted primary moves by the learner.
    public let expectedMoves: [GoPoint]
    /// Optional alternating continuation after the first expected move: [opponentReply, playerMove2, opponentReply2, ...].
    public let followUpMoves: [GoPoint]
    public let markers: [BoardMarker]

    public init(
        id: String,
        boardRows: [String],
        toPlay: StoneColor = .black,
        koPoint: GoPoint? = nil,
        title: LText,
        prompt: LText,
        hint: LText,
        successNote: LText,
        expectedMoves: [GoPoint],
        followUpMoves: [GoPoint] = [],
        markers: [BoardMarker] = []
    ) {
        self.id = id
        self.boardRows = boardRows
        self.toPlay = toPlay
        self.koPoint = koPoint
        self.title = title
        self.prompt = prompt
        self.hint = hint
        self.successNote = successNote
        self.expectedMoves = expectedMoves
        self.followUpMoves = followUpMoves
        self.markers = markers
    }

    public func makeBoard() -> GoBoard {
        GoBoard.fromASCII(boardRows, toPlay: toPlay, koPoint: koPoint)
    }
}

public struct GoLesson: Identifiable, Hashable, Sendable {
    public let id: String
    public let chapterNumber: Int
    public let orderInChapter: Int
    public let title: LText
    public let subtitle: LText
    public let keyTerm: LText
    public let estimatedMinutes: Int
    public let steps: [GoLessonStep]

    public init(
        id: String,
        chapterNumber: Int,
        orderInChapter: Int,
        title: LText,
        subtitle: LText,
        keyTerm: LText,
        estimatedMinutes: Int = 3,
        steps: [GoLessonStep]
    ) {
        self.id = id
        self.chapterNumber = chapterNumber
        self.orderInChapter = orderInChapter
        self.title = title
        self.subtitle = subtitle
        self.keyTerm = keyTerm
        self.estimatedMinutes = estimatedMinutes
        self.steps = steps
    }
}

public struct GoChapter: Identifiable, Hashable, Sendable {
    public let id: String
    public let number: Int
    public let title: LText
    public let subtitle: LText
    public let sealChar: String
    public let iconName: String
    public let lessons: [GoLesson]

    public init(
        id: String,
        number: Int,
        title: LText,
        subtitle: LText,
        sealChar: String,
        iconName: String,
        lessons: [GoLesson]
    ) {
        self.id = id
        self.number = number
        self.title = title
        self.subtitle = subtitle
        self.sealChar = sealChar
        self.iconName = iconName
        self.lessons = lessons
    }
}

public enum TsumegoCategory: String, Codable, CaseIterable, Identifiable, Sendable {
    case capture
    case makeLife
    case killGroup
    case tesuji
    case semiai
    case endgame

    public var id: String { rawValue }

    public func title(_ lang: AppLanguage) -> String {
        switch self {
        case .capture: return lang.t("Captures", "吃子入门")
        case .makeLife: return lang.t("Make Life", "做活两眼")
        case .killGroup: return lang.t("Kill Group", "破眼杀棋")
        case .tesuji: return lang.t("Tesuji", "手筋妙手")
        case .semiai: return lang.t("Capturing Race", "对杀紧气")
        case .endgame: return lang.t("Endgame", "官子收束")
        }
    }

    public var iconName: String {
        switch self {
        case .capture: return "circle.grid.cross.fill"
        case .makeLife: return "eye.fill"
        case .killGroup: return "bolt.fill"
        case .tesuji: return "sparkles"
        case .semiai: return "flame.fill"
        case .endgame: return "flag.checkered"
        }
    }
}

public struct TsumegoPuzzle: Identifiable, Hashable, Sendable {
    public let id: String
    public let category: TsumegoCategory
    public let rankLabel: String
    public let title: LText
    public let goal: LText
    public let boardRows: [String]
    public let toPlay: StoneColor
    public let koPoint: GoPoint?
    /// Alternating sequence: [playerMove1, autoReply1, playerMove2, autoReply2, playerMove3].
    public let solutionLine: [GoPoint]
    public let alternateFirstMoves: [GoPoint]
    public let hintZone: [GoPoint]
    public let hintText: LText
    public let explanation: LText
    public let markers: [BoardMarker]

    public init(
        id: String,
        category: TsumegoCategory,
        rankLabel: String,
        title: LText,
        goal: LText,
        boardRows: [String],
        toPlay: StoneColor = .black,
        koPoint: GoPoint? = nil,
        solutionLine: [GoPoint],
        alternateFirstMoves: [GoPoint] = [],
        hintZone: [GoPoint] = [],
        hintText: LText,
        explanation: LText,
        markers: [BoardMarker] = []
    ) {
        self.id = id
        self.category = category
        self.rankLabel = rankLabel
        self.title = title
        self.goal = goal
        self.boardRows = boardRows
        self.toPlay = toPlay
        self.koPoint = koPoint
        self.solutionLine = solutionLine
        self.alternateFirstMoves = alternateFirstMoves
        self.hintZone = hintZone
        self.hintText = hintText
        self.explanation = explanation
        self.markers = markers
    }

    public func makeBoard() -> GoBoard {
        GoBoard.fromASCII(boardRows, toPlay: toPlay, koPoint: koPoint)
    }
}

public struct JosekiStep: Identifiable, Hashable, Sendable {
    public let id: Int
    public let point: GoPoint
    public let color: StoneColor
    public let title: LText
    public let note: LText
    public let markers: [BoardMarker]

    public init(
        id: Int,
        point: GoPoint,
        color: StoneColor,
        title: LText,
        note: LText,
        markers: [BoardMarker] = []
    ) {
        self.id = id
        self.point = point
        self.color = color
        self.title = title
        self.note = note
        self.markers = markers
    }
}

public struct JosekiPattern: Identifiable, Hashable, Sendable {
    public let id: String
    public let boardSize: Int
    public let category: LText
    public let name: LText
    public let traditionalTerm: String
    public let summary: LText
    public let initialRows: [String]?
    public let steps: [JosekiStep]

    public init(
        id: String,
        boardSize: Int = 9,
        category: LText,
        name: LText,
        traditionalTerm: String,
        summary: LText,
        initialRows: [String]? = nil,
        steps: [JosekiStep]
    ) {
        self.id = id
        self.boardSize = boardSize
        self.category = category
        self.name = name
        self.traditionalTerm = traditionalTerm
        self.summary = summary
        self.initialRows = initialRows
        self.steps = steps
    }

    public func startingBoard() -> GoBoard {
        if let rows = initialRows {
            let firstColor = steps.first?.color ?? .black
            return GoBoard.fromASCII(rows, toPlay: firstColor)
        }
        return GoBoard(size: boardSize, toPlay: steps.first?.color ?? .black)
    }
}

public struct GoGlossaryTerm: Identifiable, Hashable, Sendable {
    public let id: String
    public let chinese: String
    public let pinyin: String
    public let english: String
    public let japanese: String
    public let category: LText
    public let explanation: LText
    public let tip: LText

    public init(
        id: String,
        chinese: String,
        pinyin: String,
        english: String,
        japanese: String,
        category: LText,
        explanation: LText,
        tip: LText
    ) {
        self.id = id
        self.chinese = chinese
        self.pinyin = pinyin
        self.english = english
        self.japanese = japanese
        self.category = category
        self.explanation = explanation
        self.tip = tip
    }
}
