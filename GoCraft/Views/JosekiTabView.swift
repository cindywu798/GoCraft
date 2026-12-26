import SwiftUI

public struct JosekiTabView: View {
    @EnvironmentObject private var progress: ProgressStore

    private enum StudyMode: String, CaseIterable {
        case guided
        case drill
    }

    @State private var selectedPattern: JosekiPattern = JosekiCatalog.allPatterns[0]
    @State private var mode: StudyMode = .guided
    @State private var board: GoBoard = JosekiCatalog.allPatterns[0].startingBoard()
    @State private var currentStepIndex: Int = 0
    @State private var moveNumbers: [GoPoint: Int] = [:]
    @State private var drillFeedback: String? = nil
    @State private var drillCompleted: Bool = false
    @State private var showDrillHint: Bool = false

    public init() {}

    private var activeMarkers: [BoardMarker] {
        var list: [BoardMarker] = []
        if mode == .guided && currentStepIndex > 0 && currentStepIndex <= selectedPattern.steps.count {
            list.append(contentsOf: selectedPattern.steps[currentStepIndex - 1].markers)
        }
        if mode == .drill && showDrillHint && currentStepIndex < selectedPattern.steps.count {
            list.append(BoardMarker(point: selectedPattern.steps[currentStepIndex].point, kind: .vitalGlow, tint: .gold))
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
                            rightCatalogColumn
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                        }
                        .padding(20)
                    } else {
                        ScrollView {
                            VStack(spacing: 16) {
                                modePicker
                                boardView
                                    .frame(maxWidth: 430)
                                annotationCard
                                patternListSection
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
                    Text(progress.lang.t("Joseki & Shapes", "经典定式与常型"))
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
            modePicker
                .frame(maxWidth: maxSide)
            boardView
                .frame(maxWidth: maxSide)
            annotationCard
                .frame(maxWidth: maxSide)
        }
        .frame(maxHeight: .infinity, alignment: .top)
    }

    private var rightCatalogColumn: some View {
        ScrollView {
            patternListSection
        }
    }

    private var modePicker: some View {
        Picker("", selection: $mode) {
            Text(progress.lang.t("Guided Study", "名师精讲")).tag(StudyMode.guided)
            Text(progress.lang.t("Memory Drill", "默摆演练")).tag(StudyMode.drill)
        }
        .pickerStyle(.segmented)
        .onChange(of: mode) { _ in
            resetPattern()
        }
    }

    private var boardView: some View {
        GoBoardView(
            board: board,
            theme: progress.boardTheme,
            showCoordinates: progress.showCoordinates,
            showAtariAlerts: false,
            markers: activeMarkers,
            moveNumbers: moveNumbers,
            isInteractive: mode == .drill && !drillCompleted,
            onTapIntersection: handleDrillTap
        )
    }

    private var annotationCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(selectedPattern.category.value(progress.lang))
                    .font(.caption2.weight(.bold))
                    .foregroundColor(GoTheme.vermilion)
                    .padding(.horizontal, 9)
                    .padding(.vertical, 4)
                    .background(GoTheme.vermilionSoft)
                    .clipShape(Capsule())

                Spacer()

                Text("\(currentStepIndex) / \(selectedPattern.steps.count)")
                    .font(.caption.weight(.bold).monospacedDigit())
                    .foregroundColor(GoTheme.stoneGray)
            }

            Text(selectedPattern.name.value(progress.lang))
                .font(GoTheme.serifTitle(18))
                .foregroundColor(GoTheme.sumiInk)

            if mode == .guided {
                guidedStepBody
                guidedControls
            } else {
                drillStepBody
                drillControls
            }
        }
        .goCard(padding: 15, cornerRadius: 16)
    }

    @ViewBuilder
    private var guidedStepBody: some View {
        if currentStepIndex == 0 {
            Text(selectedPattern.summary.value(progress.lang))
                .font(.subheadline)
                .foregroundColor(GoTheme.stoneGray)
                .lineSpacing(3)
        } else {
            let step = selectedPattern.steps[currentStepIndex - 1]
            let coord = step.point.coordinateLabel(boardSize: selectedPattern.boardSize)
            VStack(alignment: .leading, spacing: 6) {
                HStack(spacing: 6) {
                    Circle()
                        .fill(step.color == .black ? GoTheme.sumiInk : Color.white)
                        .overlay(Circle().stroke(GoTheme.sumiInk, lineWidth: 1))
                        .frame(width: 14, height: 14)
                    Text("\(step.title.value(progress.lang)) (\(coord))")
                        .font(.subheadline.weight(.bold))
                        .foregroundColor(GoTheme.sumiInk)
                }
                Text(step.note.value(progress.lang))
                    .font(.subheadline)
                    .foregroundColor(GoTheme.stoneGray)
                    .lineSpacing(3)
            }
        }
    }

    private var guidedControls: some View {
        HStack(spacing: 8) {
            Button {
                resetPattern()
            } label: {
                Image(systemName: "backward.end.fill")
            }
            .buttonStyle(SecondaryPaperButtonStyle())
            .disabled(currentStepIndex == 0)

            Button {
                stepBackward()
            } label: {
                Label(progress.lang.t("Prev", "上一步"), systemImage: "chevron.left")
            }
            .buttonStyle(SecondaryPaperButtonStyle())
            .disabled(currentStepIndex == 0)

            Spacer()

            Button {
                stepForward()
            } label: {
                Label(
                    currentStepIndex >= selectedPattern.steps.count
                        ? progress.lang.t("Replay", "重播")
                        : progress.lang.t("Next Move", "下一步"),
                    systemImage: currentStepIndex >= selectedPattern.steps.count ? "arrow.counterclockwise" : "chevron.right"
                )
            }
            .buttonStyle(PrimarySealButtonStyle(tint: GoTheme.sumiInk))
        }
    }

    @ViewBuilder
    private var drillStepBody: some View {
        if drillCompleted {
            HStack(spacing: 8) {
                Image(systemName: "checkmark.seal.fill")
                    .foregroundColor(GoTheme.celadonJade)
                Text(progress.lang.t("Perfect recall! You rehearsed the entire sequence (+45 XP).", "默摆全对！完整掌握本定式（+45 经验）。"))
                    .font(.subheadline.weight(.semibold))
                    .foregroundColor(GoTheme.celadonJade)
            }
            .padding(10)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(GoTheme.celadonSoft)
            .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
        } else if currentStepIndex < selectedPattern.steps.count {
            let expected = selectedPattern.steps[currentStepIndex]
            Text(progress.lang.t(
                "Move \(currentStepIndex + 1): Play \(expected.color.name(.en))'s next stone from memory.",
                "第 \(currentStepIndex + 1) 手：请凭记忆落下\(expected.color.name(.zhHans))的下一手。"
            ))
            .font(.subheadline.weight(.medium))
            .foregroundColor(GoTheme.sumiInk)
        }

        if let fb = drillFeedback, !drillCompleted {
            Text(fb)
                .font(.caption.weight(.medium))
                .foregroundColor(GoTheme.vermilion)
        }
    }

    private var drillControls: some View {
        HStack(spacing: 8) {
            if !drillCompleted {
                Button {
                    showDrillHint = true
                    HapticsManager.light(enabled: progress.hapticsEnabled)
                } label: {
                    Label(progress.lang.t("Show Hint", "提示落点"), systemImage: "lightbulb")
                }
                .buttonStyle(SecondaryPaperButtonStyle())
            }
            Button {
                resetPattern()
            } label: {
                Label(progress.lang.t("Restart Drill", "重新默摆"), systemImage: "arrow.counterclockwise")
            }
            .buttonStyle(SecondaryPaperButtonStyle())
        }
    }

    private var patternListSection: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(progress.lang.t("Classic Patterns (8)", "精选定式与常型（8 套）"))
                .font(GoTheme.serifTitle(16))
                .foregroundColor(GoTheme.sumiInk)

            ForEach(JosekiCatalog.allPatterns) { pattern in
                let isSelected = pattern.id == selectedPattern.id
                let studied = progress.data.studiedJosekiIDs.contains(pattern.id)
                let drilled = progress.data.drilledJosekiIDs.contains(pattern.id)

                Button {
                    selectedPattern = pattern
                    resetPattern()
                    HapticsManager.light(enabled: progress.hapticsEnabled)
                } label: {
                    HStack(spacing: 12) {
                        VStack(alignment: .leading, spacing: 3) {
                            HStack(spacing: 6) {
                                Text(pattern.name.value(progress.lang))
                                    .font(.subheadline.weight(.bold))
                                    .foregroundColor(isSelected ? .white : GoTheme.sumiInk)
                                Text("\(pattern.boardSize)×\(pattern.boardSize)")
                                    .font(.caption2.monospaced())
                                    .foregroundColor(isSelected ? .white.opacity(0.8) : GoTheme.stoneGray)
                            }
                            Text(pattern.traditionalTerm)
                                .font(.caption2)
                                .foregroundColor(isSelected ? .white.opacity(0.82) : GoTheme.stoneGray)
                        }
                        Spacer()
                        HStack(spacing: 6) {
                            if studied {
                                Image(systemName: "book.fill")
                                    .font(.caption)
                                    .foregroundColor(isSelected ? GoTheme.kayaSoft : GoTheme.kayaGold)
                            }
                            if drilled {
                                Image(systemName: "checkmark.seal.fill")
                                    .font(.caption)
                                    .foregroundColor(isSelected ? .white : GoTheme.celadonJade)
                            }
                        }
                    }
                    .padding(13)
                    .background(isSelected ? GoTheme.sumiInk : GoTheme.cardSurface)
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .stroke(isSelected ? GoTheme.sumiInk : GoTheme.hairline, lineWidth: 1)
                    )
                }
                .buttonStyle(.plain)
            }
        }
    }

    private func resetPattern() {
        board = selectedPattern.startingBoard()
        currentStepIndex = 0
        moveNumbers = [:]
        drillFeedback = nil
        drillCompleted = false
        showDrillHint = false
    }

    private func rebuildBoard(to stepCount: Int) {
        var b = selectedPattern.startingBoard()
        var nums: [GoPoint: Int] = [:]
        for idx in 0..<min(stepCount, selectedPattern.steps.count) {
            let st = selectedPattern.steps[idx]
            if case let .success((_, next)) = b.validateMove(st.point, as: st.color) {
                b = next
                nums[st.point] = idx + 1
            }
        }
        withAnimation(.easeOut(duration: 0.14)) {
            board = b
            moveNumbers = nums
            currentStepIndex = stepCount
        }
    }

    private func stepForward() {
        if currentStepIndex >= selectedPattern.steps.count {
            resetPattern()
            return
        }
        let nextIdx = currentStepIndex + 1
        rebuildBoard(to: nextIdx)
        let st = selectedPattern.steps[nextIdx - 1]
        SoundEngine.shared.play(st.color == .black ? .stoneBlack : .stoneWhite, enabled: progress.soundEnabled)
        HapticsManager.light(enabled: progress.hapticsEnabled)

        if nextIdx == selectedPattern.steps.count {
            progress.markJosekiStudied(selectedPattern.id)
        }
    }

    private func stepBackward() {
        guard currentStepIndex > 0 else { return }
        rebuildBoard(to: currentStepIndex - 1)
    }

    private func handleDrillTap(_ point: GoPoint) {
        guard mode == .drill, !drillCompleted, currentStepIndex < selectedPattern.steps.count else { return }
        let expected = selectedPattern.steps[currentStepIndex]

        if point == expected.point {
            if case let .success((cap, next)) = board.validateMove(point, as: expected.color) {
                withAnimation(.easeOut(duration: 0.15)) {
                    board = next
                    moveNumbers[point] = currentStepIndex + 1
                    currentStepIndex += 1
                    showDrillHint = false
                    drillFeedback = nil
                }
                SoundEngine.shared.play(cap.isEmpty ? (expected.color == .black ? .stoneBlack : .stoneWhite) : .capture, enabled: progress.soundEnabled)
                HapticsManager.medium(enabled: progress.hapticsEnabled)

                if currentStepIndex >= selectedPattern.steps.count {
                    drillCompleted = true
                    progress.markJosekiDrilled(selectedPattern.id)
                    SoundEngine.shared.play(.success, enabled: progress.soundEnabled)
                    HapticsManager.success(enabled: progress.hapticsEnabled)
                }
            }
        } else {
            SoundEngine.shared.play(.error, enabled: progress.soundEnabled)
            HapticsManager.error(enabled: progress.hapticsEnabled)
            drillFeedback = progress.lang.t(
                "Not quite — tap Show Hint to see move \(currentStepIndex + 1).",
                "不对哦，再想想第 \(currentStepIndex + 1) 手，或点击“提示落点”。"
            )
        }
    }
}
