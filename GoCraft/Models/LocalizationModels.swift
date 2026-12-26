import Foundation

public enum AppLanguage: String, Codable, CaseIterable, Identifiable, Sendable {
    case zhHans = "zh-Hans"
    case en = "en"

    public var id: String { rawValue }

    public static var systemDefault: AppLanguage {
        if let first = Locale.preferredLanguages.first?.lowercased(), first.hasPrefix("zh") {
            return .zhHans
        }
        return .en
    }

    public var displayName: String {
        switch self {
        case .zhHans: return "简体中文"
        case .en: return "English"
        }
    }

    public var shortBadge: String {
        switch self {
        case .zhHans: return "中"
        case .en: return "EN"
        }
    }

    public var toggled: AppLanguage {
        self == .zhHans ? .en : .zhHans
    }

    public func t(_ en: String, _ zh: String) -> String {
        self == .zhHans ? zh : en
    }
}

public struct LText: Codable, Hashable, Sendable {
    public let en: String
    public let zh: String

    public init(en: String, zh: String) {
        self.en = en
        self.zh = zh
    }

    public func value(_ lang: AppLanguage) -> String {
        lang == .zhHans ? zh : en
    }

    public func combined(primary: AppLanguage, showSecondary: Bool) -> String {
        guard showSecondary else { return value(primary) }
        return primary == .zhHans ? "\(zh) · \(en)" : "\(en) · \(zh)"
    }
}
