import SwiftUI

public struct ProgressTabView: View {
    @EnvironmentObject private var progress: ProgressStore
    @State private var glossaryQuery: String = ""
    @State private var showResetConfirm: Bool = false

    public init() {}

    private var filteredGlossary: [GoGlossaryTerm] {
        let q = glossaryQuery.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard !q.isEmpty else { return GlossaryCatalog.allTerms }
        return GlossaryCatalog.allTerms.filter { term in
            term.chinese.lowercased().contains(q)
                || term.pinyin.lowercased().contains(q)
                || term.english.lowercased().contains(q)
                || term.japanese.lowercased().contains(q)
                || term.explanation.en.lowercased().contains(q)
                || term.explanation.zh.lowercased().contains(q)
        }
    }

    public var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    rankSealCard
                    metricsGrid
                    settingsCard
                    glossarySection
                }
                .padding(.horizontal, 18)
                .padding(.vertical, 16)
                .frame(maxWidth: 920)
                .frame(maxWidth: .infinity)
            }
            .background(GoTheme.washiPaper.ignoresSafeArea())
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(progress.lang.t("Rank, Glossary & Settings", "棋力档案 · 双语词典"))
                        .font(GoTheme.serifTitle(18))
                        .foregroundColor(GoTheme.sumiInk)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    LanguageTogglePill()
                }
            }
            .alert(
                progress.lang.t("Reset Learning Progress?", "重置学习进度？"),
                isPresented: $showResetConfirm
            ) {
                Button(progress.lang.t("Cancel", "取消"), role: .cancel) {}
                Button(progress.lang.t("Reset", "确认重置"), role: .destructive) {
                    progress.resetProgress()
                }
            } message: {
                Text(progress.lang.t(
                    "This clears completed lessons, solved Tsumego, rating, and AI game stats while preserving your language and theme settings.",
                    "这将清空已完成课程、死活题记录、棋力分与对局统计，但会保留语言和棋盘主题设置。"
                ))
            }
        }
    }

    private var rankSealCard: some View {
        HStack(spacing: 16) {
            ZStack {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(GoTheme.vermilion)
                    .frame(width: 68, height: 68)
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(GoTheme.cardSurface.opacity(0.6), lineWidth: 1.5)
                    .frame(width: 58, height: 58)
                Text(progress.rankBadgeCode)
                    .font(.system(size: 24, weight: .black, design: .serif))
                    .foregroundColor(.white)
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(progress.lang.t("CURRENT GO RANK", "当前段位评定"))
                    .font(.caption2.weight(.bold))
                    .tracking(1.1)
                    .foregroundColor(GoTheme.vermilion)
                Text(progress.rankTitle)
                    .font(GoTheme.serifTitle(22))
                    .foregroundColor(GoTheme.sumiInk)
                Text(progress.lang.t(
                    "\(progress.data.xp) Academy XP · Tsumego Rating \(progress.data.tsumegoRating)",
                    "学院经验 \(progress.data.xp) XP · 死活分 \(progress.data.tsumegoRating)"
                ))
                .font(.caption)
                .foregroundColor(GoTheme.stoneGray)
            }
            Spacer()
        }
        .goCard(padding: 18, cornerRadius: 20)
    }

    private var metricsGrid: some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 145), spacing: 12)], spacing: 12) {
            metricTile(
                icon: "book.closed.fill",
                tint: GoTheme.vermilion,
                value: "\(progress.data.completedLessonIDs.count)/\(LessonCatalog.allLessons.count)",
                title: progress.lang.t("Lessons", "已完成课程")
            )
            metricTile(
                icon: "puzzlepiece.fill",
                tint: GoTheme.celadonJade,
                value: "\(progress.data.solvedPuzzleIDs.count)/\(PuzzleCatalog.allPuzzles.count)",
                title: progress.lang.t("Tsumego", "已解死活题")
            )
            metricTile(
                icon: "sparkles",
                tint: GoTheme.kayaGold,
                value: "\(progress.data.studiedJosekiIDs.count)/\(JosekiCatalog.allPatterns.count)",
                title: progress.lang.t("Joseki", "已学定式")
            )
            metricTile(
                icon: "trophy.fill",
                tint: GoTheme.indigoWash,
                value: "\(progress.data.aiGamesWon)/\(progress.data.aiGamesPlayed)",
                title: progress.lang.t("AI Wins", "人机胜局")
            )
        }
    }

    private func metricTile(icon: String, tint: Color, value: String, title: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(tint)
            Text(value)
                .font(.title3.weight(.bold).monospacedDigit())
                .foregroundColor(GoTheme.sumiInk)
            Text(title)
                .font(.caption)
                .foregroundColor(GoTheme.stoneGray)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .goCard(padding: 14, cornerRadius: 16)
    }

    private var settingsCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(progress.lang.t("Preferences", "偏好设置"))
                .font(GoTheme.serifTitle(18))
                .foregroundColor(GoTheme.sumiInk)

            HStack {
                Text(progress.lang.t("Language / 语言", "界面语言 / Language"))
                    .font(.subheadline.weight(.medium))
                Spacer()
                Picker("", selection: $progress.data.language) {
                    ForEach(AppLanguage.allCases) { lang in
                        Text(lang.displayName).tag(lang)
                    }
                }
                .pickerStyle(.segmented)
                .frame(maxWidth: 190)
            }

            Divider()

            VStack(alignment: .leading, spacing: 8) {
                Text(progress.lang.t("Goban Wood Theme", "棋盘材质主题"))
                    .font(.subheadline.weight(.medium))
                HStack(spacing: 10) {
                    ForEach(GoBoardTheme.allCases) { theme in
                        let selected = progress.boardTheme == theme
                        Button {
                            progress.boardTheme = theme
                            HapticsManager.light(enabled: progress.hapticsEnabled)
                        } label: {
                            VStack(spacing: 6) {
                                RoundedRectangle(cornerRadius: 8, style: .continuous)
                                    .fill(GoTheme.boardBaseColor(for: theme))
                                    .frame(height: 30)
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                                            .stroke(selected ? GoTheme.vermilion : GoTheme.boardEdgeColor(for: theme), lineWidth: selected ? 2.5 : 1)
                                    )
                                Text(theme.title(progress.lang))
                                    .font(.caption2.weight(.semibold))
                                    .foregroundColor(selected ? GoTheme.vermilion : GoTheme.sumiInk)
                            }
                            .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.plain)
                    }
                }
            }

            Divider()

            Toggle(
                progress.lang.t("Bilingual Term Badges (中文 · EN)", "课程中显示中英双语术语标签"),
                isOn: $progress.data.showBilingualTerms
            )
            Toggle(
                progress.lang.t("Board Coordinates (A–N, 1–13)", "显示棋盘坐标（A–N, 1–13）"),
                isOn: $progress.data.showCoordinates
            )
            Toggle(
                progress.lang.t("Atari Warning Rings", "打吃（仅剩一口气）红圈预警"),
                isOn: $progress.data.showAtariAlerts
            )
            Toggle(
                progress.lang.t("Kaya Stone Sound Effects", "榧木落子音效"),
                isOn: $progress.data.soundEnabled
            )
            Toggle(
                progress.lang.t("Tactile Haptics", "触感震动反馈"),
                isOn: $progress.data.hapticsEnabled
            )

            Divider()

            Button(role: .destructive) {
                showResetConfirm = true
            } label: {
                Label(progress.lang.t("Reset Learning Progress", "重置学习进度"), systemImage: "trash")
                    .font(.subheadline.weight(.semibold))
            }
        }
        .tint(GoTheme.vermilion)
        .goCard(padding: 16, cornerRadius: 18)
    }

    private var glossarySection: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                HankoSealBadge(character: "词", size: 34, filled: false)
                VStack(alignment: .leading, spacing: 2) {
                    Text(progress.lang.t("Bilingual Weiqi / Go Glossary", "围棋中英日双语术语词典"))
                        .font(GoTheme.serifTitle(18))
                        .foregroundColor(GoTheme.sumiInk)
                    Text(progress.lang.t("22 essential Go terms across Chinese, English & Japanese", "精选 22 条核心围棋术语，附拼音、英文与日文对照"))
                        .font(.caption)
                        .foregroundColor(GoTheme.stoneGray)
                }
            }

            HStack(spacing: 8) {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(GoTheme.stoneGray)
                TextField(
                    progress.lang.t("Search Atari, Ko, Ladder, 打吃, 征子...", "搜索术语：如 打吃、征子、Atari、Ko..."),
                    text: $glossaryQuery
                )
                .textFieldStyle(.plain)
                if !glossaryQuery.isEmpty {
                    Button {
                        glossaryQuery = ""
                    } label: {
                        Image(systemName: "xmark.circle.fill")
                            .foregroundColor(GoTheme.stoneGray)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(10)
            .background(GoTheme.cardSoft)
            .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 270), spacing: 12)], spacing: 12) {
                ForEach(filteredGlossary) { term in
                    glossaryCard(term)
                }
            }
        }
        .goCard(padding: 16, cornerRadius: 18)
    }

    private func glossaryCard(_ term: GoGlossaryTerm) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack(alignment: .firstTextBaseline) {
                Text(term.chinese)
                    .font(GoTheme.serifTitle(18))
                    .foregroundColor(GoTheme.sumiInk)
                Text(term.pinyin)
                    .font(.caption)
                    .foregroundColor(GoTheme.stoneGray)
                Spacer()
                Text(term.category.value(progress.lang))
                    .font(.caption2.weight(.bold))
                    .foregroundColor(GoTheme.vermilion)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(GoTheme.vermilionSoft)
                    .clipShape(Capsule())
            }

            HStack(spacing: 6) {
                Text(term.english)
                    .font(.subheadline.weight(.bold))
                    .foregroundColor(GoTheme.celadonJade)
                Text("· \(term.japanese)")
                    .font(.caption)
                    .foregroundColor(GoTheme.stoneGray)
            }

            Text(term.explanation.value(progress.lang))
                .font(.caption)
                .foregroundColor(GoTheme.sumiInk)
                .lineSpacing(3)

            Text("💡 \(term.tip.value(progress.lang))")
                .font(.caption2.weight(.medium))
                .foregroundColor(GoTheme.stoneGray)
                .padding(.top, 2)
        }
        .padding(13)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(GoTheme.cardSoft.opacity(0.65))
        .clipShape(RoundedRectangle(cornerRadius: 13, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 13, style: .continuous)
                .stroke(GoTheme.hairline, lineWidth: 1)
        )
    }
}
