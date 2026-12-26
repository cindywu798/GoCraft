import SwiftUI

public struct PlayAITabView: View {
    @EnvironmentObject private var progress: ProgressStore

    private let ai = GoAI()

    @State private var boardSizeOption: GoBoardSizeOption = .nine
    @State private var personality: GoAIPersonality = .celadon
    @State private var playerColor: StoneColor = .black
    @State private var handicap: Int = 0

    @State private var board: GoBoard = GoBoard(size: 9)
    @State private var history: [GoBoard] = []
    @State private var moveLog: [GoMoveRecord] = []
    @State private var moveNumbers: [GoPoint: Int] = [:]

    @State private var showMoveNumbers: Bool = false
    @State private var showTerritoryHeat: Bool = false
    @State private var isAIThinking: Bool = false
    @State private var statusBanner: String? = nil
    @State private var activeHint: GoCoachHint? = nil
    @State private var isScoringMode: Bool = false
    @State private var deadStones: Set<GoPoint> = []
    @State private var finalScore: GoScoreSummary? = nil
    @State private var gameRecorded: Bool = false
    @State private var showSetupSheet: Bool = false

    public init() {}

    private var activeMarkers: [BoardMarker] {
        if let hint = activeHint, let pt = hint.point {
            return [BoardMarker(point: pt, kind: .vitalGlow, tint: .gold)]
        }
        return []
    }

    private var currentTerritoryMap: [GoPoint: StoneColor] {
        if isScoringMode || finalScore != nil {
            return board.scoreChinese(deadStones: deadStones).territoryMap
        }
        return [:]
    }

    private var currentInfluenceMap: [GoPoint: Double] {
        if showTerritoryHeat && !isScoringMode && finalScore == nil {
            return board.estimateInfluenceMap()
        }
        return [:]
    }

    public var body: some View {
        NavigationStack {
            GeometryReader { geo in
                let isWide = geo.size.width >= 820
                ZStack {
                    GoTheme.washiPaper.ignoresSafeArea()
                    if isWide {
                        HStack(spacing: 22) {
                            boardColumn(maxSide: min(geo.size.height - 96, geo.size.width * 0.56))
                            studioSidePanel
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                        }
                        .padding(20)
                    } else {
                        ScrollView {
                            VStack(spacing: 14) {
                                compactScoreStrip
                                boardSurface
                                    .frame(maxWidth: 440)
                                actionBarCard
                                if let hint = activeHint {
                                    coachHintCard(hint)
                                }
                                if isScoringMode {
                                    scoringCard
                                }
                                moveHistoryStrip
                            }
                            .padding(.horizontal, 14)
                            .padding(.vertical, 10)
                        }
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        showSetupSheet = true
                    } label: {
                        Label(progress.lang.t("New Game", "新对局"), systemImage: "slider.horizontal.3")
                            .font(.subheadline.weight(.semibold))
                            .foregroundColor(GoTheme.sumiInk)
                    }
                }
                ToolbarItem(placement: .principal) {
                    Text(progress.lang.t("Play Go AI", "人机手谈对弈"))
                        .font(GoTheme.serifTitle(18))
                        .foregroundColor(GoTheme.sumiInk)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    LanguageTogglePill()
                }
            }
            .sheet(isPresented: $showSetupSheet) {
                gameSetupSheet
            }
        }
    }

    private func boardColumn(maxSide: CGFloat) -> some View {
        VStack(spacing: 12) {
            compactScoreStrip
                .frame(maxWidth: maxSide)
            boardSurface
                .frame(maxWidth: maxSide)
        }
        .frame(maxHeight: .infinity, alignment: .top)
    }

    private var studioSidePanel: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                opponentCard
                actionBarCard
                if let hint = activeHint {
                    coachHintCard(hint)
                }
                if isScoringMode {
                    scoringCard
                }
                moveHistoryStrip
            }
        }
    }

    private var boardSurface: some View {
        GoBoardView(
            board: board,
            theme: progress.boardTheme,
            showCoordinates: progress.showCoordinates,
            showAtariAlerts: progress.showAtariAlerts && !isScoringMode,
            markers: activeMarkers,
            moveNumbers: showMoveNumbers ? moveNumbers : [:],
            influenceMap: currentInfluenceMap,
            territoryMap: currentTerritoryMap,
            deadStones: deadStones,
            isInteractive: !isAIThinking && (isScoringMode || (!board.isGameOver && board.toPlay == playerColor)),
            onTapIntersection: handleBoardTap
        )
    }

    private var compactScoreStrip: some View {
        let balance = board.liveBalanceEstimate()
        return VStack(spacing: 8) {
            HStack {
                HStack(spacing: 6) {
                    Circle().fill(GoTheme.sumiInk).frame(width: 14, height: 14)
                    Text(playerColor == .black ? progress.lang.t("You", "执黑") : personality.kyuLabel)
                        .font(.caption.weight(.bold))
                    Text("· \(progress.lang.t("Cap", "提")) \(board.blackCaptures)")
                        .font(.caption2.monospacedDigit())
                        .foregroundColor(GoTheme.stoneGray)
                }

                Spacer()

                turnBadge

                Spacer()

                HStack(spacing: 6) {
                    Text("\(progress.lang.t("Cap", "提")) \(board.whiteCaptures) ·")
                        .font(.caption2.monospacedDigit())
                        .foregroundColor(GoTheme.stoneGray)
                    Text(playerColor == .white ? progress.lang.t("You", "执白") : personality.kyuLabel)
                        .font(.caption.weight(.bold))
                    Circle()
                        .fill(Color.white)
                        .overlay(Circle().stroke(GoTheme.sumiInk, lineWidth: 1))
                        .frame(width: 14, height: 14)
                }
            }

            // Territory balance indicator bar
            GeometryReader { barGeo in
                let clamped = max(-20.0, min(20.0, balance))
                let blackFraction = CGFloat((clamped + 20.0) / 40.0)
                ZStack(alignment: .leading) {
                    Capsule().fill(Color.white).overlay(Capsule().stroke(GoTheme.hairline, lineWidth: 1))
                    Capsule()
                        .fill(GoTheme.sumiInk)
                        .frame(width: max(8, barGeo.size.width * blackFraction))
                }
            }
            .frame(height: 6)

            if let msg = statusBanner {
                Text(msg)
                    .font(.caption.weight(.medium))
                    .foregroundColor(GoTheme.vermilion)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
        }
        .goCard(padding: 12, cornerRadius: 14)
    }

    private var turnBadge: some View {
        Group {
            if isScoringMode {
                Text(progress.lang.t("Scoring", "数子终局"))
                    .foregroundColor(GoTheme.celadonJade)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(GoTheme.celadonSoft)
                    .clipShape(Capsule())
            } else if isAIThinking {
                HStack(spacing: 5) {
                    ProgressView().scaleEffect(0.7)
                    Text(progress.lang.t("Thinking...", "思考中……"))
                }
                .foregroundColor(GoTheme.stoneGray)
            } else {
                Text(board.toPlay == playerColor
                     ? progress.lang.t("Your Turn", "轮到您落子")
                     : progress.lang.t("AI Turn", "对手思考"))
                    .foregroundColor(board.toPlay == playerColor ? GoTheme.vermilion : GoTheme.stoneGray)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(board.toPlay == playerColor ? GoTheme.vermilionSoft : GoTheme.cardSoft)
                    .clipShape(Capsule())
            }
        }
        .font(.caption2.weight(.bold))
    }

    private var opponentCard: some View {
        HStack(spacing: 12) {
            HankoSealBadge(character: "弈", size: 40, filled: true)
            VStack(alignment: .leading, spacing: 2) {
                Text(personality.name(progress.lang))
                    .font(GoTheme.serifTitle(16))
                    .foregroundColor(GoTheme.sumiInk)
                Text(personality.tagline(progress.lang))
                    .font(.caption)
                    .foregroundColor(GoTheme.stoneGray)
            }
            Spacer()
            Button {
                showSetupSheet = true
            } label: {
                Text(progress.lang.t("Setup", "设置"))
            }
            .buttonStyle(SecondaryPaperButtonStyle())
        }
        .goCard(padding: 14, cornerRadius: 16)
    }

    private var actionBarCard: some View {
        VStack(spacing: 10) {
            HStack(spacing: 8) {
                Button {
                    requestCoachHint()
                } label: {
                    Label(progress.lang.t("Coach Hint", "名师支招"), systemImage: "lightbulb.fill")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(PrimarySealButtonStyle(tint: GoTheme.kayaGold))
                .disabled(isAIThinking || isScoringMode || board.toPlay != playerColor)

                Button {
                    showTerritoryHeat.toggle()
                    HapticsManager.light(enabled: progress.hapticsEnabled)
                } label: {
                    Label(
                        progress.lang.t("Territory", "形势图"),
                        systemImage: showTerritoryHeat ? "map.fill" : "map"
                    )
                    .frame(maxWidth: .infinity)
                }
                .buttonStyle(SecondaryPaperButtonStyle())
            }

            HStack(spacing: 8) {
                Button {
                    undoLastTurn()
                } label: {
                    Label(progress.lang.t("Undo", "悔棋"), systemImage: "arrow.uturn.backward")
                }
                .buttonStyle(SecondaryPaperButtonStyle())
                .disabled(history.isEmpty || isAIThinking)

                Button {
                    playerPass()
                } label: {
                    Label(progress.lang.t("Pass", "停一手"), systemImage: "hand.raised")
                }
                .buttonStyle(SecondaryPaperButtonStyle())
                .disabled(isAIThinking || isScoringMode || board.toPlay != playerColor)

                Button {
                    showMoveNumbers.toggle()
                } label: {
                    Image(systemName: showMoveNumbers ? "number.circle.fill" : "number.circle")
                }
                .buttonStyle(SecondaryPaperButtonStyle())

                Spacer()

                Button {
                    enterScoringMode()
                } label: {
                    Label(progress.lang.t("Score", "数子"), systemImage: "flag.checkered")
                }
                .buttonStyle(PrimarySealButtonStyle(tint: GoTheme.celadonJade))
                .disabled(isAIThinking)
            }
        }
        .goCard(padding: 13, cornerRadius: 16)
    }

    private func coachHintCard(_ hint: GoCoachHint) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Image(systemName: "sparkles")
                .foregroundColor(GoTheme.kayaGold)
                .padding(.top, 2)
            VStack(alignment: .leading, spacing: 4) {
                Text(hint.headline.value(progress.lang))
                    .font(.subheadline.weight(.bold))
                    .foregroundColor(GoTheme.sumiInk)
                Text(hint.detail.value(progress.lang))
                    .font(.caption)
                    .foregroundColor(GoTheme.stoneGray)
                    .lineSpacing(3)
            }
            Spacer()
            Button {
                activeHint = nil
            } label: {
                Image(systemName: "xmark")
                    .font(.caption)
                    .foregroundColor(GoTheme.stoneGray)
            }
            .buttonStyle(.plain)
        }
        .padding(13)
        .background(GoTheme.kayaSoft)
        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).stroke(GoTheme.kayaGold.opacity(0.45), lineWidth: 1))
    }

    private var scoringCard: some View {
        let summary = board.scoreChinese(deadStones: deadStones)
        return VStack(alignment: .leading, spacing: 10) {
            HStack {
                Text(progress.lang.t("Chinese Area Scoring", "中国数子终局判定"))
                    .font(GoTheme.serifTitle(16))
                    .foregroundColor(GoTheme.sumiInk)
                Spacer()
                Text(summary.headline(progress.lang))
                    .font(.caption.weight(.bold))
                    .foregroundColor(GoTheme.celadonJade)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(GoTheme.celadonSoft)
                    .clipShape(Capsule())
            }

            Text(progress.lang.t(
                "Tap any dead stones on the board to mark/unmark them before confirming the result.",
                "点击棋盘上的死子可标记/取消死子，确认后自动统计最终胜负。"
            ))
            .font(.caption)
            .foregroundColor(GoTheme.stoneGray)

            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(progress.lang.t("Black Total", "黑棋总计"))
                        .font(.caption2)
                        .foregroundColor(GoTheme.stoneGray)
                    Text(String(format: "%.1f", summary.blackTotal))
                        .font(.title3.weight(.bold).monospacedDigit())
                    Text(progress.lang.t(
                        "\(summary.blackStones) stones + \(summary.blackTerritory) area",
                        "\(summary.blackStones) 子 + \(summary.blackTerritory) 空"
                    ))
                    .font(.caption2)
                    .foregroundColor(GoTheme.stoneGray)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(10)
                .background(GoTheme.cardSoft)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))

                VStack(alignment: .leading, spacing: 2) {
                    Text(progress.lang.t("White Total", "白棋总计"))
                        .font(.caption2)
                        .foregroundColor(GoTheme.stoneGray)
                    Text(String(format: "%.1f", summary.whiteTotal))
                        .font(.title3.weight(.bold).monospacedDigit())
                    Text(progress.lang.t(
                        "\(summary.whiteStones) stones + \(summary.whiteTerritory) area + \(String(format: "%.1f", summary.komi)) komi",
                        "\(summary.whiteStones) 子 + \(summary.whiteTerritory) 空 + 贴 \(String(format: "%.1f", summary.komi))"
                    ))
                    .font(.caption2)
                    .foregroundColor(GoTheme.stoneGray)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(10)
                .background(GoTheme.cardSoft)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            }

            HStack(spacing: 8) {
                Button {
                    isScoringMode = false
                    deadStones = []
                    finalScore = nil
                } label: {
                    Text(progress.lang.t("Resume", "继续下"))
                }
                .buttonStyle(SecondaryPaperButtonStyle())

                Button {
                    confirmScoreAndRecord(summary)
                } label: {
                    Text(gameRecorded
                         ? progress.lang.t("Start New Game", "再来一局")
                         : progress.lang.t("Confirm Result", "确认终局"))
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(PrimarySealButtonStyle(tint: GoTheme.celadonJade))
            }
        }
        .goCard(padding: 14, cornerRadius: 16)
    }

    private var moveHistoryStrip: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(progress.lang.t("Move Record (\(moveLog.count))", "棋谱记录（共 \(moveLog.count) 手）"))
                .font(.caption.weight(.bold))
                .foregroundColor(GoTheme.stoneGray)

            if moveLog.isEmpty {
                Text(progress.lang.t("Tap any intersection on the Goban to start your game.", "点击棋盘上的任意交叉点开始手谈对弈。"))
                    .font(.caption)
                    .foregroundColor(GoTheme.stoneGray)
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 6) {
                        ForEach(moveLog.suffix(16)) { rec in
                            HStack(spacing: 4) {
                                Circle()
                                    .fill(rec.color == .black ? GoTheme.sumiInk : Color.white)
                                    .overlay(Circle().stroke(GoTheme.sumiInk, lineWidth: 0.8))
                                    .frame(width: 9, height: 9)
                                Text("\(rec.moveNumber).\(rec.displayText(boardSize: board.size, lang: progress.lang))")
                                    .font(.caption2.monospaced())
                                    .foregroundColor(GoTheme.sumiInk)
                            }
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(GoTheme.cardSoft)
                            .clipShape(Capsule())
                        }
                    }
                }
            }
        }
        .goCard(padding: 12, cornerRadius: 14)
    }

    private var gameSetupSheet: some View {
        NavigationStack {
            Form {
                Section(progress.lang.t("Board Size", "棋盘路数")) {
                    Picker(progress.lang.t("Board Size", "棋盘路数"), selection: $boardSizeOption) {
                        ForEach(GoBoardSizeOption.allCases) { opt in
                            Text(opt.label(progress.lang)).tag(opt)
                        }
                    }
                    .pickerStyle(.segmented)
                }

                Section(progress.lang.t("AI Opponent", "选择 AI 棋手")) {
                    ForEach(GoAIPersonality.allCases) { bot in
                        Button {
                            personality = bot
                        } label: {
                            HStack {
                                VStack(alignment: .leading, spacing: 2) {
                                    Text(bot.name(progress.lang))
                                        .font(.subheadline.weight(.semibold))
                                        .foregroundColor(GoTheme.sumiInk)
                                    Text(bot.tagline(progress.lang))
                                        .font(.caption)
                                        .foregroundColor(GoTheme.stoneGray)
                                }
                                Spacer()
                                if personality == bot {
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(GoTheme.vermilion)
                                }
                            }
                        }
                    }
                }

                Section(progress.lang.t("Your Side & Handicap", "执子与让子")) {
                    Picker(progress.lang.t("Play As", "执棋颜色"), selection: $playerColor) {
                        Text(progress.lang.t("Black (First)", "执黑先行")).tag(StoneColor.black)
                        Text(progress.lang.t("White (Komi)", "执白贴目")).tag(StoneColor.white)
                    }
                    .pickerStyle(.segmented)

                    if playerColor == .black {
                        Picker(progress.lang.t("Handicap Stones", "让子数"), selection: $handicap) {
                            Text(progress.lang.t("Even (0)", "分先（不让子）")).tag(0)
                            Text(progress.lang.t("2 Stones", "让 2 子")).tag(2)
                            Text(progress.lang.t("3 Stones", "让 3 子")).tag(3)
                            Text(progress.lang.t("4 Stones", "让 4 子")).tag(4)
                        }
                    }
                }
            }
            .navigationTitle(progress.lang.t("New AI Match", "新建人机对局"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(progress.lang.t("Cancel", "取消")) {
                        showSetupSheet = false
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button(progress.lang.t("Start", "开局")) {
                        showSetupSheet = false
                        startNewGame()
                    }
                    .fontWeight(.bold)
                }
            }
        }
    }

    private func startNewGame() {
        let effectiveHandicap = playerColor == .black ? handicap : 0
        board = GoBoard.standardHandicap(size: boardSizeOption.rawValue, handicap: effectiveHandicap)
        history = []
        moveLog = []
        moveNumbers = [:]
        activeHint = nil
        statusBanner = nil
        isScoringMode = false
        deadStones = []
        finalScore = nil
        gameRecorded = false
        isAIThinking = false

        if board.toPlay != playerColor {
            triggerAIMove()
        }
    }

    private func handleBoardTap(_ point: GoPoint) {
        if isScoringMode {
            if let g = board.group(at: point) {
                if deadStones.contains(point) {
                    deadStones.subtract(g.stones)
                } else {
                    deadStones.formUnion(g.stones)
                }
                HapticsManager.light(enabled: progress.hapticsEnabled)
            }
            return
        }

        guard !isAIThinking, !board.isGameOver, board.toPlay == playerColor else { return }

        switch board.validateMove(point, as: playerColor, enforceSuperko: true) {
        case .failure(let err):
            statusBanner = err.message(progress.lang)
            SoundEngine.shared.play(.error, enabled: progress.soundEnabled)
            HapticsManager.error(enabled: progress.hapticsEnabled)
            return

        case .success(let (captured, nextBoard)):
            history.append(board)
            withAnimation(.easeOut(duration: 0.14)) {
                board = nextBoard
                activeHint = nil
                statusBanner = nil
                moveNumbers[point] = nextBoard.moveCount
                moveLog.append(GoMoveRecord(
                    moveNumber: nextBoard.moveCount,
                    color: playerColor,
                    point: point,
                    capturedCount: captured.count
                ))
            }
            playMoveAudio(color: playerColor, captured: captured.count, board: nextBoard)
            triggerAIMove()
        }
    }

    private func playerPass() {
        guard !isAIThinking, !isScoringMode, board.toPlay == playerColor else { return }
        history.append(board)
        let next = board.applyingPass()
        board = next
        activeHint = nil
        moveLog.append(GoMoveRecord(moveNumber: next.moveCount, color: playerColor, point: nil))
        statusBanner = progress.lang.t("You passed.", "您选择了停一手。")

        if next.isGameOver {
            enterScoringMode()
        } else {
            triggerAIMove()
        }
    }

    private func undoLastTurn() {
        guard !history.isEmpty, !isAIThinking else { return }
        isScoringMode = false
        deadStones = []
        finalScore = nil
        activeHint = nil
        statusBanner = nil

        if let prev = history.popLast() {
            board = prev
            moveLog = moveLog.filter { $0.moveNumber <= prev.moveCount }
            moveNumbers = moveNumbers.filter { $0.value <= prev.moveCount }
        }
        HapticsManager.light(enabled: progress.hapticsEnabled)
    }

    private func triggerAIMove() {
        guard !board.isGameOver else {
            enterScoringMode()
            return
        }
        let snapshot = board
        let bot = personality
        let aiColor = snapshot.toPlay
        let engine = ai
        isAIThinking = true

        Task.detached(priority: .userInitiated) {
            try? await Task.sleep(nanoseconds: 240_000_000)
            let chosen = engine.chooseMove(on: snapshot, personality: bot)

            await MainActor.run {
                isAIThinking = false
                if let pt = chosen, case let .success((captured, next)) = board.validateMove(pt, as: aiColor, enforceSuperko: true) {
                    withAnimation(.easeOut(duration: 0.14)) {
                        board = next
                        moveNumbers[pt] = next.moveCount
                        moveLog.append(GoMoveRecord(
                            moveNumber: next.moveCount,
                            color: aiColor,
                            point: pt,
                            capturedCount: captured.count
                        ))
                    }
                    playMoveAudio(color: aiColor, captured: captured.count, board: next)
                } else {
                    let next = board.applyingPass()
                    board = next
                    moveLog.append(GoMoveRecord(moveNumber: next.moveCount, color: aiColor, point: nil))
                    statusBanner = progress.lang.t("AI passed.", "AI 选择停一手。")
                    if next.isGameOver {
                        enterScoringMode()
                    }
                }
            }
        }
    }

    private func requestCoachHint() {
        let snapshot = board
        let engine = ai
        isAIThinking = true
        Task.detached(priority: .userInitiated) {
            let hint = engine.coachHint(on: snapshot)
            await MainActor.run {
                isAIThinking = false
                activeHint = hint
                HapticsManager.light(enabled: progress.hapticsEnabled)
            }
        }
    }

    private func enterScoringMode() {
        isScoringMode = true
        activeHint = nil
        finalScore = board.scoreChinese(deadStones: deadStones)
        HapticsManager.medium(enabled: progress.hapticsEnabled)
    }

    private func confirmScoreAndRecord(_ summary: GoScoreSummary) {
        if gameRecorded {
            startNewGame()
            return
        }
        finalScore = summary
        gameRecorded = true
        let won = summary.winner == playerColor
        progress.recordAIGame(won: won)
        SoundEngine.shared.play(won ? .success : .stoneWhite, enabled: progress.soundEnabled)
        HapticsManager.success(enabled: progress.hapticsEnabled)
    }

    private func playMoveAudio(color: StoneColor, captured: Int, board: GoBoard) {
        if captured > 0 {
            SoundEngine.shared.play(.capture, enabled: progress.soundEnabled)
            HapticsManager.medium(enabled: progress.hapticsEnabled)
        } else if !board.groupsInAtari().isEmpty && progress.showAtariAlerts {
            SoundEngine.shared.play(.atari, enabled: progress.soundEnabled)
            HapticsManager.light(enabled: progress.hapticsEnabled)
        } else {
            SoundEngine.shared.play(color == .black ? .stoneBlack : .stoneWhite, enabled: progress.soundEnabled)
            HapticsManager.light(enabled: progress.hapticsEnabled)
        }
    }
}
