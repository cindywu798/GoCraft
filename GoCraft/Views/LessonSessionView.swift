import SwiftUI

public struct LessonSessionView: View {
    @EnvironmentObject private var progress: ProgressStore
    @Environment(\.dismiss) private var dismiss

    public let lesson: GoLesson

    @State private var stepIndex: Int = 0
    @State private var board: GoBoard
    @State private var followUpCursor: Int = 0
    @State private var stepSolved: Bool = false
    @State private var showHint: Bool = false
    @State private var feedbackMessage: String? = nil
    @State private var feedbackIsPositive: Bool = false
    @State private var isAwaitingAutoReply: Bool = false
    @State private var lessonFinished: Bool = false
    @State private var moveNumbers: [GoPoint: Int] = [:]
    @State private var sequenceCount: Int = 0

    public init(lesson: GoLesson) {
        self.lesson = lesson
        let initialBoard = lesson.steps.first?.makeBoard() ?? GoBoard(size: 5)
        _board = State(initialValue: initialBoard)
    }

    private var currentStep: GoLessonStep {
        lesson.steps[min(stepIndex, max(0, lesson.steps.count - 1))]
    }

    private var activeMarkers: [BoardMarker] {
        var list = currentStep.markers
        if showHint && !stepSolved {
            if let target = nextExpectedMove() {
                list.append(BoardMarker(point: target, kind: .vitalGlow, tint: .gold))
            }
        }
        return list
    }

    public var body: some View {
        NavigationStack {
            GeometryReader { geo in
                let isWide = geo.size.width >= 760
                ZStack {
                    GoTheme.washiPaper.ignoresSafeArea()
                    if isWide {
                        HStack(spacing: 24) {
                            boardArea
                                .frame(maxWidth: min(geo.size.height - 64, geo.size.width * 0.56))
                            coachingPanel
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                        }
                        .padding(24)
                    } else {
                        ScrollView {
                            VStack(spacing: 16) {
                                stepProgressBar
                                boardArea
                                    .frame(maxWidth: 440)
                                coachingCard
                            }
                            .padding(.horizontal, 16)
                            .padding(.vertical, 12)
                        }
                    }
                }
            }
            .navigationTitle(lesson.title.value(progress.lang))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button(progress.lang.t("Close", "关闭")) {
                        dismiss()
                    }
                    .foregroundColor(GoTheme.sumiInk)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    LanguageTogglePill()
                }
            }
        }
    }

    private var boardArea: some View {
        VStack(spacing: 10) {
            GoBoardView(
                board: board,
                theme: progress.boardTheme,
                showCoordinates: progress.showCoordinates,
                showAtariAlerts: progress.showAtariAlerts,
                markers: activeMarkers,
                moveNumbers: moveNumbers,
                isInteractive: !stepSolved && !isAwaitingAutoReply,
                onTapIntersection: handleTap
            )

            HStack {
                Label(
                    board.toPlay == .black
                        ? progress.lang.t("Black to Play", "黑棋先行")
                        : progress.lang.t("White to Play", "白棋先行"),
                    systemImage: board.toPlay == .black ? "circle.fill" : "circle"
                )
                .font(.caption.weight(.semibold))
                .foregroundColor(GoTheme.stoneGray)

                Spacer()

                if progress.showBilingualTerms {
                    Text(lesson.keyTerm.combined(primary: progress.lang, showSecondary: true))
                        .font(.caption.weight(.semibold))
                        .foregroundColor(GoTheme.vermilion)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 4)
                        .background(GoTheme.vermilionSoft)
                        .clipShape(Capsule())
                }
            }
        }
    }

    private var coachingPanel: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                stepProgressBar
                coachingCard
            }
        }
    }

    private var stepProgressBar: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Text(progress.lang.t(
                    "Drill \(stepIndex + 1) of \(lesson.steps.count)",
                    "实战演练第 \(stepIndex + 1) / \(lesson.steps.count) 步"
                ))
                .font(.caption.weight(.bold))
                .foregroundColor(GoTheme.stoneGray)

                Spacer()

                if stepSolved {
                    Label(progress.lang.t("Completed", "已完成"), systemImage: "checkmark.seal.fill")
                        .font(.caption.weight(.bold))
                        .foregroundColor(GoTheme.celadonJade)
                }
            }

            HStack(spacing: 6) {
                ForEach(0..<lesson.steps.count, id: \.self) { idx in
                    Capsule()
                        .fill(idx < stepIndex || (idx == stepIndex && stepSolved)
                              ? GoTheme.celadonJade
                              : (idx == stepIndex ? GoTheme.vermilion : GoTheme.hairline))
                        .frame(height: 6)
                }
            }
        }
    }

    private var coachingCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 12) {
                HankoSealBadge(character: "师", size: 38, filled: true)
                VStack(alignment: .leading, spacing: 2) {
                    Text(currentStep.title.value(progress.lang))
                        .font(GoTheme.serifTitle(19))
                        .foregroundColor(GoTheme.sumiInk)
                    Text(lesson.subtitle.value(progress.lang))
                        .font(.caption)
                        .foregroundColor(GoTheme.stoneGray)
                }
            }

            Text(currentStep.prompt.value(progress.lang))
                .font(.system(size: 15, weight: .regular))
                .foregroundColor(GoTheme.sumiInk)
                .lineSpacing(4)

            if showHint && !stepSolved {
                HStack(alignment: .top, spacing: 8) {
                    Image(systemName: "lightbulb.fill")
                        .foregroundColor(GoTheme.kayaGold)
                        .padding(.top, 2)
                    Text(currentStep.hint.value(progress.lang))
                        .font(.subheadline)
                        .foregroundColor(GoTheme.sumiInk)
                }
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(GoTheme.kayaSoft)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }

            if let msg = feedbackMessage {
                HStack(alignment: .top, spacing: 8) {
                    Image(systemName: feedbackIsPositive ? "checkmark.circle.fill" : "exclamationmark.triangle.fill")
                        .foregroundColor(feedbackIsPositive ? GoTheme.celadonJade : GoTheme.vermilion)
                        .padding(.top, 2)
                    Text(msg)
                        .font(.subheadline.weight(.medium))
                        .foregroundColor(GoTheme.sumiInk)
                }
                .padding(12)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(feedbackIsPositive ? GoTheme.celadonSoft : GoTheme.vermilionSoft)
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
            }

            if lessonFinished {
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Image(systemName: "rosette")
                            .font(.title2)
                            .foregroundColor(GoTheme.kayaGold)
                        Text(progress.lang.t("Lesson Mastered! +60 XP", "恭喜通关本课！+60 经验"))
                            .font(GoTheme.serifTitle(17))
                            .foregroundColor(GoTheme.celadonJade)
                    }
                    Button {
                        dismiss()
                    } label: {
                        Text(progress.lang.t("Back to Academy", "返回棋道学院"))
                            .frame(maxWidth: .infinity)
                    }
                    .buttonStyle(PrimarySealButtonStyle(tint: GoTheme.celadonJade))
                }
                .padding(14)
                .background(GoTheme.celadonSoft)
                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            } else {
                HStack(spacing: 10) {
                    if !stepSolved {
                        Button {
                            showHint = true
                            HapticsManager.light(enabled: progress.hapticsEnabled)
                        } label: {
                            Label(progress.lang.t("Hint", "提示"), systemImage: "lightbulb")
                        }
                        .buttonStyle(SecondaryPaperButtonStyle())

                        Button {
                            resetCurrentStep()
                        } label: {
                            Label(progress.lang.t("Reset", "重置"), systemImage: "arrow.counterclockwise")
                        }
                        .buttonStyle(SecondaryPaperButtonStyle())
                    } else {
                        Button {
                            advanceStep()
                        } label: {
                            Text(stepIndex + 1 < lesson.steps.count
                                 ? progress.lang.t("Next Drill", "下一步演练")
                                 : progress.lang.t("Finish Lesson", "完成本课"))
                                .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(PrimarySealButtonStyle(tint: GoTheme.celadonJade))
                    }
                }
            }
        }
        .goCard()
    }

    private func nextExpectedMove() -> GoPoint? {
        if followUpCursor == 0 {
            return currentStep.expectedMoves.first
        }
        let followIndex = followUpCursor - 1
        guard followIndex >= 0, followIndex < currentStep.followUpMoves.count else { return nil }
        return currentStep.followUpMoves[followIndex]
    }

    private func handleTap(_ point: GoPoint) {
        guard !stepSolved, !isAwaitingAutoReply else { return }

        let accepted: [GoPoint]
        if followUpCursor == 0 {
            accepted = currentStep.expectedMoves
        } else if let expected = nextExpectedMove() {
            accepted = [expected]
        } else {
            accepted = []
        }

        switch board.validateMove(point) {
        case .failure(let err):
            SoundEngine.shared.play(.error, enabled: progress.soundEnabled)
            HapticsManager.error(enabled: progress.hapticsEnabled)
            feedbackIsPositive = false
            feedbackMessage = err.message(progress.lang)
            return

        case .success(let (captured, nextBoard)):
            guard accepted.contains(point) else {
                SoundEngine.shared.play(.error, enabled: progress.soundEnabled)
                HapticsManager.error(enabled: progress.hapticsEnabled)
                feedbackIsPositive = false
                let coord = point.coordinateLabel(boardSize: board.size)
                feedbackMessage = progress.lang.t(
                    "\(coord) is legal, but not the key move for this drill. Tap Hint if you need a nudge!",
                    "\(coord) 虽然合法，但不是本步的关键要点。再想想或点击“提示”！"
                )
                return
            }

            withAnimation(.easeOut(duration: 0.16)) {
                board = nextBoard
                sequenceCount += 1
                moveNumbers[point] = sequenceCount
            }
            SoundEngine.shared.play(captured.isEmpty ? (nextBoard.toPlay == .white ? .stoneBlack : .stoneWhite) : .capture, enabled: progress.soundEnabled)
            HapticsManager.medium(enabled: progress.hapticsEnabled)

            // Check if opponent auto-reply exists
            let replyIndex = followUpCursor
            if replyIndex < currentStep.followUpMoves.count {
                let replyPoint = currentStep.followUpMoves[replyIndex]
                followUpCursor += 1
                isAwaitingAutoReply = true
                feedbackIsPositive = true
                feedbackMessage = progress.lang.t("Nice move! Watch the opponent's reply...", "好棋！观察对手的应对……")

                Task {
                    try? await Task.sleep(nanoseconds: 420_000_000)
                    await MainActor.run {
                        if case let .success((replyCap, afterReply)) = board.validateMove(replyPoint) {
                            withAnimation(.easeOut(duration: 0.16)) {
                                board = afterReply
                                sequenceCount += 1
                                moveNumbers[replyPoint] = sequenceCount
                            }
                            SoundEngine.shared.play(replyCap.isEmpty ? .stoneWhite : .capture, enabled: progress.soundEnabled)
                            followUpCursor += 1
                        }
                        isAwaitingAutoReply = false
                        // If no more player follow-ups remain, step is complete!
                        if followUpCursor - 1 >= currentStep.followUpMoves.count {
                            completeCurrentStep()
                        } else {
                            feedbackMessage = progress.lang.t("Keep going! Find the winning follow-up.", "趁胜追击！找出下一步杀招。")
                        }
                    }
                }
            } else {
                completeCurrentStep()
            }
        }
    }

    private func completeCurrentStep() {
        stepSolved = true
        showHint = false
        feedbackIsPositive = true
        feedbackMessage = currentStep.successNote.value(progress.lang)
        SoundEngine.shared.play(.success, enabled: progress.soundEnabled)
        HapticsManager.success(enabled: progress.hapticsEnabled)

        if stepIndex + 1 >= lesson.steps.count {
            progress.markLessonCompleted(lesson.id)
            lessonFinished = true
        }
    }

    private func resetCurrentStep() {
        board = currentStep.makeBoard()
        followUpCursor = 0
        stepSolved = false
        showHint = false
        feedbackMessage = nil
        isAwaitingAutoReply = false
        moveNumbers = [:]
        sequenceCount = 0
    }

    private func advanceStep() {
        if stepIndex + 1 < lesson.steps.count {
            stepIndex += 1
            resetCurrentStep()
        } else {
            progress.markLessonCompleted(lesson.id)
            lessonFinished = true
        }
    }
}
