import SwiftUI

public enum GoSection: String, CaseIterable, Identifiable {
    case learn
    case tsumego
    case joseki
    case playAI
    case profile

    public var id: String { rawValue }

    public func title(_ lang: AppLanguage) -> String {
        switch self {
        case .learn: return lang.t("Learn", "学棋")
        case .tsumego: return lang.t("Tsumego", "死活题")
        case .joseki: return lang.t("Joseki", "定式")
        case .playAI: return lang.t("Play AI", "对弈")
        case .profile: return lang.t("Profile", "词典与档案")
        }
    }

    public func subtitle(_ lang: AppLanguage) -> String {
        switch self {
        case .learn: return lang.t("24 Guided Lessons", "24 节体系课程")
        case .tsumego: return lang.t("36 Verified Puzzles", "36 道精校死活")
        case .joseki: return lang.t("8 Classic Patterns", "8 套经典常型")
        case .playAI: return lang.t("9×9 & 13×13 AI", "9路/13路手谈")
        case .profile: return lang.t("Rank & Glossary", "段位 · 双语词典")
        }
    }

    public var iconName: String {
        switch self {
        case .learn: return "book.closed.fill"
        case .tsumego: return "puzzlepiece.fill"
        case .joseki: return "square.grid.3x3.topleft.filled"
        case .playAI: return "circle.grid.3x3.fill"
        case .profile: return "seal.fill"
        }
    }
}

public struct ContentView: View {
    @EnvironmentObject private var progress: ProgressStore
    @State private var selectedSection: GoSection = .learn

    public init() {}

    public var body: some View {
        GeometryReader { geo in
            if geo.size.width >= 820 {
                HStack(spacing: 0) {
                    iPadSidebar(isCompactRail: geo.size.width < 1020)
                    activeSectionView
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
                .background(GoTheme.washiPaper)
            } else {
                TabView(selection: $selectedSection) {
                    LearnTabView()
                        .tabItem { Label(GoSection.learn.title(progress.lang), systemImage: GoSection.learn.iconName) }
                        .tag(GoSection.learn)

                    TsumegoTabView()
                        .tabItem { Label(GoSection.tsumego.title(progress.lang), systemImage: GoSection.tsumego.iconName) }
                        .tag(GoSection.tsumego)

                    JosekiTabView()
                        .tabItem { Label(GoSection.joseki.title(progress.lang), systemImage: GoSection.joseki.iconName) }
                        .tag(GoSection.joseki)

                    PlayAITabView()
                        .tabItem { Label(GoSection.playAI.title(progress.lang), systemImage: GoSection.playAI.iconName) }
                        .tag(GoSection.playAI)

                    ProgressTabView()
                        .tabItem { Label(GoSection.profile.title(progress.lang), systemImage: GoSection.profile.iconName) }
                        .tag(GoSection.profile)
                }
                .tint(GoTheme.vermilion)
            }
        }
    }

    @ViewBuilder
    private var activeSectionView: some View {
        switch selectedSection {
        case .learn:
            LearnTabView()
        case .tsumego:
            TsumegoTabView()
        case .joseki:
            JosekiTabView()
        case .playAI:
            PlayAITabView()
        case .profile:
            ProgressTabView()
        }
    }

    private func iPadSidebar(isCompactRail: Bool) -> some View {
        VStack(alignment: isCompactRail ? .center : .leading, spacing: 0) {
            HStack(spacing: 12) {
                HankoSealBadge(character: "弈", size: 42, filled: true)
                if !isCompactRail {
                    VStack(alignment: .leading, spacing: 2) {
                        Text(progress.lang.t("GoCraft", "围棋工坊"))
                            .font(GoTheme.serifTitle(20))
                            .foregroundColor(.white)
                        Text(progress.lang.t("WEIQI ACADEMY", "GOCRAFT · 双语弈馆"))
                            .font(.system(size: 9, weight: .bold))
                            .tracking(1.2)
                            .foregroundColor(GoTheme.kayaSoft.opacity(0.85))
                    }
                }
            }
            .padding(.horizontal, isCompactRail ? 10 : 18)
            .padding(.top, 22)
            .padding(.bottom, 24)

            VStack(spacing: 6) {
                ForEach(GoSection.allCases) { section in
                    let isSelected = selectedSection == section
                    Button {
                        withAnimation(.easeOut(duration: 0.16)) {
                            selectedSection = section
                        }
                        HapticsManager.light(enabled: progress.hapticsEnabled)
                    } label: {
                        HStack(spacing: 12) {
                            Image(systemName: section.iconName)
                                .font(.system(size: 16, weight: .semibold))
                                .frame(width: 24)
                            if !isCompactRail {
                                VStack(alignment: .leading, spacing: 1) {
                                    Text(section.title(progress.lang))
                                        .font(.system(size: 15, weight: .semibold))
                                    Text(section.subtitle(progress.lang))
                                        .font(.caption2)
                                        .opacity(isSelected ? 0.9 : 0.65)
                                }
                                Spacer()
                            }
                        }
                        .foregroundColor(isSelected ? .white : GoTheme.kayaSoft.opacity(0.85))
                        .padding(.horizontal, isCompactRail ? 12 : 14)
                        .padding(.vertical, 12)
                        .frame(maxWidth: isCompactRail ? 54 : .infinity)
                        .background(
                            RoundedRectangle(cornerRadius: 13, style: .continuous)
                                .fill(isSelected ? GoTheme.vermilion : Color.white.opacity(0.001))
                        )
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal, isCompactRail ? 8 : 12)

            Spacer()

            if !isCompactRail {
                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(progress.rankBadgeCode)
                            .font(.caption.weight(.black).monospaced())
                            .foregroundColor(.white)
                            .padding(.horizontal, 7)
                            .padding(.vertical, 2)
                            .background(GoTheme.vermilion)
                            .clipShape(Capsule())
                        Text(progress.rankTitle)
                            .font(.caption.weight(.bold))
                            .foregroundColor(.white)
                            .lineLimit(1)
                    }
                    HStack {
                        Text("\(progress.data.completedLessonIDs.count)/\(LessonCatalog.allLessons.count) \(progress.lang.t("Lessons", "课"))")
                        Spacer()
                        Text("\(progress.data.solvedPuzzleIDs.count)/\(PuzzleCatalog.allPuzzles.count) \(progress.lang.t("Tsumego", "题"))")
                    }
                    .font(.caption2.monospacedDigit())
                    .foregroundColor(GoTheme.kayaSoft.opacity(0.8))
                }
                .padding(12)
                .background(Color.white.opacity(0.07))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 12, style: .continuous)
                        .stroke(GoTheme.kayaGold.opacity(0.32), lineWidth: 1)
                )
                .padding(14)
            }
        }
        .frame(width: isCompactRail ? 82 : 232)
        .frame(maxHeight: .infinity)
        .background(
            LinearGradient(
                colors: [GoTheme.sumiSidebar, Color(red: 0.082, green: 0.086, blue: 0.098)],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
        )
    }
}
