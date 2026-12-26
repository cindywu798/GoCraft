import Foundation
import SwiftUI

public struct GoProgressData: Codable, Equatable {
    public var language: AppLanguage
    public var showBilingualTerms: Bool
    public var boardTheme: GoBoardTheme
    public var soundEnabled: Bool
    public var hapticsEnabled: Bool
    public var showCoordinates: Bool
    public var showAtariAlerts: Bool
    public var completedLessonIDs: Set<String>
    public var solvedPuzzleIDs: Set<String>
    public var studiedJosekiIDs: Set<String>
    public var drilledJosekiIDs: Set<String>
    public var tsumegoRating: Int
    public var solveStreak: Int
    public var bestStreak: Int
    public var aiGamesPlayed: Int
    public var aiGamesWon: Int
    public var xp: Int

    public init() {
        self.language = AppLanguage.systemDefault
        self.showBilingualTerms = true
        self.boardTheme = .kaya
        self.soundEnabled = true
        self.hapticsEnabled = true
        self.showCoordinates = true
        self.showAtariAlerts = true
        self.completedLessonIDs = []
        self.solvedPuzzleIDs = []
        self.studiedJosekiIDs = []
        self.drilledJosekiIDs = []
        self.tsumegoRating = 1000
        self.solveStreak = 0
        self.bestStreak = 0
        self.aiGamesPlayed = 0
        self.aiGamesWon = 0
        self.xp = 0
    }
}

@MainActor
public final class ProgressStore: ObservableObject {
    @Published public var data: GoProgressData {
        didSet { save() }
    }

    private let storageKey = "com.cindy.GoCraft.progress.v1"

    public init() {
        if let raw = UserDefaults.standard.data(forKey: storageKey),
           let decoded = try? JSONDecoder().decode(GoProgressData.self, from: raw) {
            self.data = decoded
        } else {
            self.data = GoProgressData()
        }
    }

    public var lang: AppLanguage {
        get { data.language }
        set { data.language = newValue }
    }

    public var showBilingualTerms: Bool {
        get { data.showBilingualTerms }
        set { data.showBilingualTerms = newValue }
    }

    public var boardTheme: GoBoardTheme {
        get { data.boardTheme }
        set { data.boardTheme = newValue }
    }

    public var soundEnabled: Bool {
        get { data.soundEnabled }
        set { data.soundEnabled = newValue }
    }

    public var hapticsEnabled: Bool {
        get { data.hapticsEnabled }
        set { data.hapticsEnabled = newValue }
    }

    public var showCoordinates: Bool {
        get { data.showCoordinates }
        set { data.showCoordinates = newValue }
    }

    public var showAtariAlerts: Bool {
        get { data.showAtariAlerts }
        set { data.showAtariAlerts = newValue }
    }

    public func toggleLanguage() {
        data.language = data.language.toggled
    }

    /// Computes authentic Go Kyu/Dan rank from combined academy XP and Tsumego rating.
    public var rankBadgeCode: String {
        let composite = data.xp + max(0, data.tsumegoRating - 950)
        switch composite {
        case ..<120: return "25k"
        case ..<260: return "20k"
        case ..<450: return "15k"
        case ..<700: return "10k"
        case ..<1050: return "6k"
        case ..<1450: return "3k"
        case ..<1900: return "1k"
        default: return "1d"
        }
    }

    public var rankTitle: String {
        let code = rankBadgeCode
        switch code {
        case "25k": return lang.t("Seedling · 25k", "初执黑白 · 25级")
        case "20k": return lang.t("Novice · 20k", "初识手谈 · 20级")
        case "15k": return lang.t("Apprentice · 15k", "小试锋芒 · 15级")
        case "10k": return lang.t("Club Player · 10k", "登堂入室 · 10级")
        case "6k": return lang.t("Tactician · 6k", "棋筋初成 · 6级")
        case "3k": return lang.t("Senior Kyu · 3k", "融会贯通 · 3级")
        case "1k": return lang.t("Master Candidate · 1k", "蓄势冲段 · 1级")
        default: return lang.t("Amateur Dan · 1d", "业余初段 · 1段")
        }
    }

    public func markLessonCompleted(_ id: String) {
        let inserted = data.completedLessonIDs.insert(id).inserted
        if inserted {
            data.xp += 60
        }
    }

    public func recordPuzzleSolved(_ id: String, usedHint: Bool) {
        let firstTime = data.solvedPuzzleIDs.insert(id).inserted
        data.solveStreak += 1
        data.bestStreak = max(data.bestStreak, data.solveStreak)
        let ratingGain = usedHint ? 8 : (firstTime ? 24 : 6)
        data.tsumegoRating = min(2200, data.tsumegoRating + ratingGain)
        data.xp += firstTime ? (usedHint ? 20 : 40) : 10
    }

    public func recordPuzzleMistake() {
        data.solveStreak = 0
        data.tsumegoRating = max(700, data.tsumegoRating - 8)
    }

    public func markJosekiStudied(_ id: String) {
        if data.studiedJosekiIDs.insert(id).inserted {
            data.xp += 25
        }
    }

    public func markJosekiDrilled(_ id: String) {
        if data.drilledJosekiIDs.insert(id).inserted {
            data.xp += 45
        }
    }

    public func recordAIGame(won: Bool) {
        data.aiGamesPlayed += 1
        if won {
            data.aiGamesWon += 1
            data.xp += 80
        } else {
            data.xp += 25
        }
    }

    public func resetProgress() {
        let preservedLang = data.language
        let preservedTheme = data.boardTheme
        var fresh = GoProgressData()
        fresh.language = preservedLang
        fresh.boardTheme = preservedTheme
        data = fresh
    }

    private func save() {
        if let encoded = try? JSONEncoder().encode(data) {
            UserDefaults.standard.set(encoded, forKey: storageKey)
        }
    }
}
