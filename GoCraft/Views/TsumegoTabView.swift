import SwiftUI

public struct TsumegoTabView: View {
    @EnvironmentObject private var progress: ProgressStore

    @State private var selectedCategory: TsumegoCategory? = nil
    @State private var currentPuzzle: TsumegoPuzzle = PuzzleCatalog.dailyPuzzle()
    @State private var board: GoBoard = PuzzleCatalog.dailyPuzzle().makeBoard()
    @State private var lineCursor: Int = 0
    @State private var isSolved: Bool = false
    @State private var hintStage: Int = 0 // 0 = none, 1 = zone, 2 = exact move + text
    @State private var isAwaitingReply: Bool = false
    @State private var feedbackMessage: String? = nil
    @State private var feedbackIsPositive: Bool = false
    @State private var moveNumbers: [GoPoint: Int] = [:]

    public init() {}

    private var filteredPuzzles: [TsumegoPuzzle] {
        if let cat = selectedCategory {
            return PuzzleCatalog.puzzles(in: cat)
        }
        return PuzzleCatalog.allPuzzles
    }

    private var activeMarkers: [BoardMarker] {
        var list = currentPuzzle.markers
        if !isSolved && hintStage >= 1 {
            if hintStage == 1 {
                for pt in currentPuzzle.hintZone {
                    list.append(BoardMarker(point: pt, kind: .circle, tint: .gold))
                }
            } else if lineCursor < currentPuzzle.solutionLine.count {
                list.append(BoardMarker(point: currentPuzzle.solutionLine[lineCursor], kind: .vitalGlow, tint: .gold))
            }
        }
        return list
    }

    public var body: some View {
        NavigationStack {
            GeometryReader { geo in
                let isWide = geo.size.width >= 820
                ZStack {
                    GoTheme.washiPaper.ignoresSafeArea()
                    if isWide {
                        HStack(spacing: 22) {
                            leftBoardColumn(maxSide: min(geo.size.height - 96, geo.size.width * 0.50))
                            rightTsumegoPanel
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                        }
                        .padding(20)
                    } else {
                        ScrollView {
                            VStack(spacing: 16) {
                                statsStrip
                                categoryChips
                                boardContainer
                                    .frame(maxWidth: 430)
                                puzzleControlCard
                                puzzleBrowserList
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                        }
                    }
                }
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(progress.lang.t("Tsumego Studio", "死活与手筋题库"))
                        .font(GoTheme.serifTitle(18))
                        .foregroundColor(GoTheme.sumiInk)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    LanguageTogglePill()
                }
            }
        }
    }

    private func leftBoardColumn(maxSide: CGFloat) -> some View {
        VStack(spacing: 14) {
            statsStrip
            boardContainer
                .frame(maxWidth: maxSide)
            puzzleControlCard
                .frame(maxWidth: maxSide)
        }
        .frame(maxHeight: .infinity, alignment: .top)
    }

    private var rightTsumegoPanel: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 14) {
                categoryChips
                puzzleBrowserList
            }
        }
    }

    private var statsStrip: some View {
        HStack(spacing: 10) {
            statBadge(
                icon: "star.fill",
                tint: GoTheme.kayaGold,
                value: "\(progress.data.tsumegoRating)",
                label: progress.lang.t("Rating", "棋力分")
            )
            statBadge(
                icon: "flame.fill",
                tint: GoTheme.vermilion,
                value: "\(progress.data.solveStreak)",
                label: progress.lang.t("Streak", "连胜")
            )
            statBadge(
                icon: "checkmark.seal.fill",
                tint: GoTheme.celadonJade,
                value: "\(progress.data.solvedPuzzleIDs.count)/\(PuzzleCatalog.allPuzzles.count)",
                label: progress.lang.t("Solved", "已解")
            )
            Button {
                loadPuzzle(PuzzleCatalog.dailyPuzzle())
            } label: {
                VStack(spacing: 2) {
                    Image(systemName: "sun.max.fill")
                        .font(.caption.weight(.bold))
                        .foregroundColor(GoTheme.vermilion)
                    Text(progress.lang.t("Daily", "每日一题"))
                        .font(.caption2.weight(.bold))
                        .foregroundColor(GoTheme.sumiInk)
                }
                .padding(.horizontal, 10)
                .padding(.vertical, 8)
                .background(GoTheme.vermilionSoft)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }
            .buttonStyle(.plain)
        }
    }

    private func statBadge(icon: String, tint: Color, value: String, label: String) -> some View {
        HStack(spacing: 6) {
            Image(systemName: icon)
                .font(.caption)
                .foregroundColor(tint)
            VStack(alignment: .leading, spacing: 0) {
                Text(value)
                    .font(.subheadline.weight(.bold).monospacedDigit())
                    .foregroundColor(GoTheme.sumiInk)
                Text(label)
                    .font(.caption2)
                    .foregroundColor(GoTheme.stoneGray)
            }
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 7)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(GoTheme.cardSurface)
        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 12, style: .continuous).stroke(GoTheme.hairline, lineWidth: 1))
    }

    private var categoryChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                chipButton(
                    title: progress.lang.t("All (36)", "全部 (36)"),
                    selected: selectedCategory == nil
                ) {
                    selectedCategory = nil
                }
                ForEach(TsumegoCategory.allCases) { cat in
                    chipButton(
                        title: cat.title(progress.lang),
                        selected: selectedCategory == cat
                    ) {
                        selectedCategory = cat
                        if let first = PuzzleCatalog.puzzles(in: cat).first {
                            loadPuzzle(first)
                        }
                    }
                }
            }
        }
    }

    private func chipButton(title: String, selected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundColor(selected ? .white : GoTheme.sumiInk)
                .padding(.horizontal, 12)
                .padding(.vertical, 7)
                .background(selected ? GoTheme.sumiInk : GoTheme.cardSurface)
                .clipShape(Capsule())
                .overlay(Capsule().stroke(selected ? GoTheme.sumiInk : GoTheme.hairline, lineWidth: 1))
        }
        .buttonStyle(.plain)
    }

    private var boardContainer: some View {
        GoBoardView(
            board: board,
            theme: progress.boardTheme,
            showCoordinates: progress.showCoordinates,
            showAtariAlerts: progress.showAtariAlerts,
            markers: activeMarkers,
            moveNumbers: moveNumbers,
            isInteractive: !isSolved && !isAwaitingReply,
            onTapIntersection: handleTap
        )
    }

    private var puzzleControlCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(currentPuzzle.rankLabel)
                    .font(.caption.weight(.heavy).monospaced())
                    .foregroundColor(.white)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 4)
                    .background(GoTheme.vermilion)
                    .clipShape(Capsule())

                Text(currentPuzzle.title.value(progress.lang))
                    .font(GoTheme.serifTitle(17))
                    .foregroundColor(GoTheme.sumiInk)

                Spacer()

                if progress.data.solvedPuzzleIDs.contains(currentPuzzle.id) {
                    Image(systemName: "checkmark.seal.fill")
                        .foregroundColor(GoTheme.celadonJade)
                }
            }

            Text(currentPuzzle.goal.value(progress.lang))
                .font(.subheadline)
                .foregroundColor(GoTheme.stoneGray)

            if hintStage >= 2 && !isSolved {
                HStack(alignment: .top, spacing: 8) {
                    Image(systemName: "lightbulb.fill")
                        .foregroundColor(GoTheme.kayaGold)
                    Text(currentPuzzle.hintText.value(progress.lang))
                        .font(.caption)
                        .foregroundColor(GoTheme.sumiInk)
                }
                .padding(10)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(GoTheme.kayaSoft)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            }

            if let msg = feedbackMessage {
                HStack(alignment: .top, spacing: 8) {
                    Image(systemName: feedbackIsPositive ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .foregroundColor(feedbackIsPositive ? GoTheme.celadonJade : GoTheme.vermilion)
                    Text(msg)
                        .font(.caption.weight(.medium))
                        .foregroundColor(GoTheme.sumiInk)
                }
                .padding(10)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(feedbackIsPositive ? GoTheme.celadonSoft : GoTheme.vermilionSoft)
                .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
            }

            HStack(spacing: 8) {
                if !isSolved {
                    Button {
                        hintStage = min(2, hintStage + 1)
                        HapticsManager.light(enabled: progress.hapticsEnabled)
                    } label: {
                        Label(
                            hintStage == 0
                                ? progress.lang.t("Hint 1", "区域提示")
                                : progress.lang.t("Hint 2", "精准提示"),
                            systemImage: "lightbulb"
                        )
                    }
                    .buttonStyle(SecondaryPaperButtonStyle())

                    Button {
                        replaySolution()
                    } label: {
                        Label(progress.lang.t("Solution", "看正解"), systemImage: "eye")
                    }
                    .buttonStyle(SecondaryPaperButtonStyle())
                }

                Button {
                    loadPuzzle(currentPuzzle)
                } label: {
                    Image(systemName: "arrow.counterclockwise")
                }
                .buttonStyle(SecondaryPaperButtonStyle())

                Spacer()

                Button {
                    loadNextPuzzle()
                } label: {
                    Label(progress.lang.t("Next", "下一题"), systemImage: "arrow.right")
                }
                .buttonStyle(PrimarySealButtonStyle(tint: isSolved ? GoTheme.celadonJade : GoTheme.sumiInk))
            }
        }
        .goCard(padding: 14, cornerRadius: 16)
    }

    private var puzzleBrowserList: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(progress.lang.t("Puzzle Library", "题库列表"))
                .font(GoTheme.serifTitle(16))
                .foregroundColor(GoTheme.sumiInk)

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 155), spacing: 10)], spacing: 10) {
                ForEach(filteredPuzzles) { p in
                    let isSelected = p.id == currentPuzzle.id
                    let solved = progress.data.solvedPuzzleIDs.contains(p.id)
                    Button {
                        loadPuzzle(p)
                    } label: {
                        VStack(alignment: .leading, spacing: 5) {
                            HStack {
                                Text(p.rankLabel)
                                    .font(.caption2.weight(.bold).monospaced())
                                    .foregroundColor(isSelected ? .white : GoTheme.vermilion)
                                Spacer()
                                if solved {
                                    Image(systemName: "checkmark.circle.fill")
                                        .font(.caption)
                                        .foregroundColor(isSelected ? .white : GoTheme.celadonJade)
                                }
                            }
                            Text(p.title.value(progress.lang))
                                .font(.caption.weight(.bold))
                                .foregroundColor(isSelected ? .white : GoTheme.sumiInk)
                                .lineLimit(1)
                            Text(p.category.title(progress.lang))
                                .font(.caption2)
                                .foregroundColor(isSelected ? .white.opacity(0.85) : GoTheme.stoneGray)
                        }
                        .padding(11)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(isSelected ? GoTheme.sumiInk : GoTheme.cardSurface)
                        .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .stroke(isSelected ? GoTheme.sumiInk : GoTheme.hairline, lineWidth: 1)
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private func loadPuzzle(_ puzzle: TsumegoPuzzle) {
        currentPuzzle = puzzle
        board = puzzle.makeBoard()
        lineCursor = 0
        isSolved = false
        hintStage = 0
        isAwaitingReply = false
        feedbackMessage = nil
        moveNumbers = [:]
    }

    private func loadNextPuzzle() {
        let list = filteredPuzzles
        guard !list.isEmpty else { return }
        if let idx = list.firstIndex(where: { $0.id == currentPuzzle.id }) {
            loadPuzzle(list[(idx + 1) % list.count])
        } else {
            loadPuzzle(list[0])
        }
    }

    private func handleTap(_ point: GoPoint) {
        guard !isSolved, !isAwaitingReply, lineCursor < currentPuzzle.solutionLine.count else { return }

        switch board.validateMove(point) {
        case .failure(let err):
            SoundEngine.shared.play(.error, enabled: progress.soundEnabled)
            HapticsManager.error(enabled: progress.hapticsEnabled)
            feedbackIsPositive = false
            feedbackMessage = err.message(progress.lang)
            return

        case .success(let (captured, nextBoard)):
            let expected = currentPuzzle.solutionLine[lineCursor]
            let isAlternateFirst = (lineCursor == 0 && currentPuzzle.alternateFirstMoves.contains(point))

            guard point == expected || isAlternateFirst else {
                SoundEngine.shared.play(.error, enabled: progress.soundEnabled)
                HapticsManager.error(enabled: progress.hapticsEnabled)
                progress.recordPuzzleMistake()
                feedbackIsPositive = false
                let coord = point.coordinateLabel(boardSize: board.size)
                feedbackMessage = progress.lang.t(
                    "Not \(coord) — try reading one move deeper or tap Hint!",
                    "\(coord) 不是正解，再细算一步或点击提示！"
                )
                return
            }

            withAnimation(.easeOut(duration: 0.16)) {
                board = nextBoard
                moveNumbers[point] = lineCursor + 1
            }
            SoundEngine.shared.play(captured.isEmpty ? .stoneBlack : .capture, enabled: progress.soundEnabled)
            HapticsManager.medium(enabled: progress.hapticsEnabled)

            // If user played an alternate symmetric first move on a multi-move puzzle, consider solved cleanly
            if isAlternateFirst && point != expected {
                finishSolved()
                return
            }

            lineCursor += 1
            if lineCursor >= currentPuzzle.solutionLine.count {
                finishSolved()
                return
            }

            // Trigger automatic defender response
            let replyPoint = currentPuzzle.solutionLine[lineCursor]
            isAwaitingReply = true
            feedbackIsPositive = true
            feedbackMessage = progress.lang.t("Good first move! White resists...", "好手！看白棋顽强抵抗……")

            Task {
                try? await Task.sleep(nanoseconds: 420_000_000)
                await MainActor.run {
                    if case let .success((capReply, afterReply)) = board.validateMove(replyPoint) {
                        withAnimation(.easeOut(duration: 0.16)) {
                            board = afterReply
                            moveNumbers[replyPoint] = lineCursor + 1
                        }
                        SoundEngine.shared.play(capReply.isEmpty ? .stoneWhite : .capture, enabled: progress.soundEnabled)
                        lineCursor += 1
                    }
                    isAwaitingReply = false
                    if lineCursor >= currentPuzzle.solutionLine.count {
                        finishSolved()
                    } else {
                        feedbackMessage = progress.lang.t("Find the finishing blow!", "找出致命一击！")
                    }
                }
            }
        }
    }

    private func finishSolved() {
        isSolved = true
        feedbackIsPositive = true
        feedbackMessage = currentPuzzle.explanation.value(progress.lang)
        progress.recordPuzzleSolved(currentPuzzle.id, usedHint: hintStage > 0)
        SoundEngine.shared.play(.success, enabled: progress.soundEnabled)
        HapticsManager.success(enabled: progress.hapticsEnabled)
    }

    private func replaySolution() {
        board = currentPuzzle.makeBoard()
        moveNumbers = [:]
        lineCursor = 0
        isAwaitingReply = true
        isSolved = false
        hintStage = 2
        feedbackIsPositive = true
        feedbackMessage = currentPuzzle.explanation.value(progress.lang)

        let line = currentPuzzle.solutionLine
        Task {
            for (idx, pt) in line.enumerated() {
                try? await Task.sleep(nanoseconds: 480_000_000)
                await MainActor.run {
                    if case let .success((cap, nxt)) = board.validateMove(pt) {
                        withAnimation(.easeOut(duration: 0.16)) {
                            board = nxt
                            moveNumbers[pt] = idx + 1
                        }
                        SoundEngine.shared.play(cap.isEmpty ? (idx.isMultiple(of: 2) ? .stoneBlack : .stoneWhite) : .capture, enabled: progress.soundEnabled)
                    }
                }
            }
            await MainActor.run {
                lineCursor = line.count
                isAwaitingReply = false
                isSolved = true
            }
        }
    }
}
