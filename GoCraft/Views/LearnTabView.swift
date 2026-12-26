import SwiftUI

public struct LearnTabView: View {
    @EnvironmentObject private var progress: ProgressStore
    @State private var activeLesson: GoLesson? = nil

    public init() {}

    private var completedCount: Int {
        progress.data.completedLessonIDs.count
    }

    private var totalCount: Int {
        LessonCatalog.allLessons.count
    }

    private var nextRecommendedLesson: GoLesson {
        LessonCatalog.allLessons.first { !progress.data.completedLessonIDs.contains($0.id) }
            ?? LessonCatalog.allLessons[0]
    }

    public var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    heroHeaderCard

                    ForEach(LessonCatalog.chapters) { chapter in
                        chapterSection(chapter)
                    }
                }
                .padding(.horizontal, 18)
                .padding(.vertical, 16)
                .frame(maxWidth: 960)
                .frame(maxWidth: .infinity)
            }
            .background(GoTheme.washiPaper.ignoresSafeArea())
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text(progress.lang.t("GoCraft Academy", "围棋工坊 · 棋道学院"))
                        .font(GoTheme.serifTitle(18))
                        .foregroundColor(GoTheme.sumiInk)
                }
                ToolbarItem(placement: .topBarTrailing) {
                    LanguageTogglePill()
                }
            }
            .fullScreenCover(item: $activeLesson) { lesson in
                LessonSessionView(lesson: lesson)
                    .environmentObject(progress)
            }
        }
    }

    private var heroHeaderCard: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(alignment: .center, spacing: 14) {
                HankoSealBadge(character: "弈", size: 52, filled: true)
                VStack(alignment: .leading, spacing: 4) {
                    Text(progress.lang.t("Master the Art of Weiqi", "从零精通围棋之道"))
                        .font(GoTheme.serifTitle(21))
                        .foregroundColor(GoTheme.sumiInk)
                    Text(progress.rankTitle)
                        .font(.subheadline.weight(.semibold))
                        .foregroundColor(GoTheme.vermilion)
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 2) {
                    Text("\(completedCount)/\(totalCount)")
                        .font(.system(size: 20, weight: .bold, design: .rounded))
                        .foregroundColor(GoTheme.sumiInk)
                    Text(progress.lang.t("Lessons", "已完成课程"))
                        .font(.caption2)
                        .foregroundColor(GoTheme.stoneGray)
                }
            }

            GeometryReader { barGeo in
                let ratio = totalCount > 0 ? CGFloat(completedCount) / CGFloat(totalCount) : 0
                ZStack(alignment: .leading) {
                    Capsule().fill(GoTheme.hairline)
                    Capsule()
                        .fill(LinearGradient(colors: [GoTheme.vermilion, GoTheme.kayaGold], startPoint: .leading, endPoint: .trailing))
                        .frame(width: max(12, barGeo.size.width * ratio))
                }
            }
            .frame(height: 8)

            Button {
                activeLesson = nextRecommendedLesson
                HapticsManager.light(enabled: progress.hapticsEnabled)
            } label: {
                HStack {
                    Image(systemName: "play.fill")
                    Text(completedCount == 0
                         ? progress.lang.t("Start Lesson 1: \(nextRecommendedLesson.title.en)", "开始第1课：\(nextRecommendedLesson.title.zh)")
                         : progress.lang.t("Continue: \(nextRecommendedLesson.title.en)", "继续学习：\(nextRecommendedLesson.title.zh)"))
                        .lineLimit(1)
                    Spacer()
                    Image(systemName: "chevron.right")
                }
                .frame(maxWidth: .infinity)
            }
            .buttonStyle(PrimarySealButtonStyle(tint: GoTheme.sumiInk))
        }
        .goCard(padding: 18, cornerRadius: 20)
    }

    private func chapterSection(_ chapter: GoChapter) -> some View {
        let doneInChapter = chapter.lessons.filter { progress.data.completedLessonIDs.contains($0.id) }.count

        return VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                HankoSealBadge(character: chapter.sealChar, size: 36, filled: doneInChapter == chapter.lessons.count)
                VStack(alignment: .leading, spacing: 2) {
                    Text(progress.lang.t("CHAPTER \(chapter.number)", "第 \(chapter.number) 章"))
                        .font(.caption2.weight(.bold))
                        .tracking(1.1)
                        .foregroundColor(GoTheme.vermilion)
                    Text(chapter.title.value(progress.lang))
                        .font(GoTheme.serifTitle(18))
                        .foregroundColor(GoTheme.sumiInk)
                    Text(chapter.subtitle.value(progress.lang))
                        .font(.caption)
                        .foregroundColor(GoTheme.stoneGray)
                }
                Spacer()
                Text("\(doneInChapter)/\(chapter.lessons.count)")
                    .font(.caption.weight(.bold).monospacedDigit())
                    .foregroundColor(doneInChapter == chapter.lessons.count ? GoTheme.celadonJade : GoTheme.stoneGray)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 5)
                    .background(doneInChapter == chapter.lessons.count ? GoTheme.celadonSoft : GoTheme.cardSoft)
                    .clipShape(Capsule())
            }

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 270), spacing: 12)], spacing: 12) {
                ForEach(chapter.lessons) { lesson in
                    lessonRowCard(lesson)
                }
            }
        }
        .goCard(padding: 16, cornerRadius: 20)
    }

    private func lessonRowCard(_ lesson: GoLesson) -> some View {
        let isDone = progress.data.completedLessonIDs.contains(lesson.id)

        return Button {
            activeLesson = lesson
            HapticsManager.light(enabled: progress.hapticsEnabled)
        } label: {
            VStack(alignment: .leading, spacing: 8) {
                HStack(alignment: .top) {
                    Text("\(lesson.chapterNumber).\(lesson.orderInChapter)")
                        .font(.caption.weight(.bold).monospacedDigit())
                        .foregroundColor(isDone ? GoTheme.celadonJade : GoTheme.vermilion)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 3)
                        .background(isDone ? GoTheme.celadonSoft : GoTheme.vermilionSoft)
                        .clipShape(Capsule())

                    if progress.showBilingualTerms {
                        Text(lesson.keyTerm.combined(primary: progress.lang, showSecondary: true))
                            .font(.caption2.weight(.semibold))
                            .foregroundColor(GoTheme.stoneGray)
                            .lineLimit(1)
                    }

                    Spacer()

                    Image(systemName: isDone ? "checkmark.circle.fill" : "chevron.right.circle")
                        .font(.system(size: 18))
                        .foregroundColor(isDone ? GoTheme.celadonJade : GoTheme.stoneGray.opacity(0.6))
                }

                Text(lesson.title.value(progress.lang))
                    .font(.system(size: 16, weight: .bold))
                    .foregroundColor(GoTheme.sumiInk)
                    .multilineTextAlignment(.leading)

                Text(lesson.subtitle.value(progress.lang))
                    .font(.caption)
                    .foregroundColor(GoTheme.stoneGray)
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)

                HStack(spacing: 12) {
                    Label(progress.lang.t("\(lesson.steps.count) drills", "\(lesson.steps.count) 步实战"), systemImage: "square.grid.3x3")
                    Label(progress.lang.t("\(lesson.estimatedMinutes) min", "\(lesson.estimatedMinutes) 分钟"), systemImage: "clock")
                }
                .font(.caption2.weight(.medium))
                .foregroundColor(GoTheme.stoneGray)
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(isDone ? GoTheme.celadonSoft.opacity(0.35) : GoTheme.cardSoft.opacity(0.65))
            .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(isDone ? GoTheme.celadonJade.opacity(0.35) : GoTheme.hairline, lineWidth: 1)
            )
        }
        .buttonStyle(.plain)
    }
}
