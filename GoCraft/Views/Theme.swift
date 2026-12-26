import SwiftUI

public enum GoTheme {
    // Sumi Ink, Washi Paper, Kaya Wood & Vermilion Hanko Seal Palette
    public static let washiPaper = Color(red: 0.965, green: 0.949, blue: 0.914)      // #F6F2E9
    public static let cardSurface = Color(red: 0.996, green: 0.992, blue: 0.976)     // #FEFDF9
    public static let cardSoft = Color(red: 0.949, green: 0.925, blue: 0.878)        // #F2ECE0
    public static let hairline = Color(red: 0.886, green: 0.851, blue: 0.784)        // #E2D9C8

    public static let sumiInk = Color(red: 0.106, green: 0.110, blue: 0.122)         // #1B1C1F
    public static let sumiSidebar = Color(red: 0.122, green: 0.129, blue: 0.141)     // #1F2124
    public static let stoneGray = Color(red: 0.396, green: 0.373, blue: 0.341)       // #655F57

    public static let vermilion = Color(red: 0.733, green: 0.220, blue: 0.173)       // #BB382C
    public static let vermilionSoft = Color(red: 0.984, green: 0.918, blue: 0.906)   // #FBEAE7

    public static let celadonJade = Color(red: 0.173, green: 0.424, blue: 0.333)     // #2C6C55
    public static let celadonSoft = Color(red: 0.906, green: 0.957, blue: 0.933)     // #E7F4EE

    public static let kayaGold = Color(red: 0.776, green: 0.584, blue: 0.275)        // #C69546
    public static let kayaSoft = Color(red: 0.965, green: 0.922, blue: 0.831)        // #F6EBD4
    public static let indigoWash = Color(red: 0.208, green: 0.325, blue: 0.478)      // #35537A
    public static let indigoSoft = Color(red: 0.910, green: 0.937, blue: 0.973)

    public static func boardBaseColor(for theme: GoBoardTheme) -> Color {
        switch theme {
        case .kaya: return Color(red: 0.875, green: 0.725, blue: 0.447)   // Golden Kaya
        case .bamboo: return Color(red: 0.882, green: 0.824, blue: 0.659) // Pale Zen Bamboo
        case .slate: return Color(red: 0.796, green: 0.780, blue: 0.733)  // Serene Ink Mist
        }
    }

    public static func boardEdgeColor(for theme: GoBoardTheme) -> Color {
        switch theme {
        case .kaya: return Color(red: 0.576, green: 0.408, blue: 0.196)
        case .bamboo: return Color(red: 0.580, green: 0.522, blue: 0.369)
        case .slate: return Color(red: 0.420, green: 0.412, blue: 0.396)
        }
    }

    public static func boardGrainColor(for theme: GoBoardTheme) -> Color {
        switch theme {
        case .kaya: return Color(red: 0.690, green: 0.502, blue: 0.235).opacity(0.18)
        case .bamboo: return Color(red: 0.660, green: 0.590, blue: 0.410).opacity(0.15)
        case .slate: return Color(red: 0.480, green: 0.470, blue: 0.450).opacity(0.12)
        }
    }

    public static func markerColor(for tint: BoardMarkerTint) -> Color {
        switch tint {
        case .jade: return celadonJade
        case .vermilion: return vermilion
        case .gold: return Color(red: 0.82, green: 0.58, blue: 0.14)
        case .indigo: return indigoWash
        case .ink: return sumiInk
        }
    }

    public static func serifTitle(_ size: CGFloat, weight: Font.Weight = .bold) -> Font {
        .system(size: size, weight: weight, design: .serif)
    }
}

public struct GoCardModifier: ViewModifier {
    var padding: CGFloat = 16
    var cornerRadius: CGFloat = 18

    public func body(content: Content) -> some View {
        content
            .padding(padding)
            .background(GoTheme.cardSurface)
            .clipShape(RoundedRectangle(cornerRadius: cornerRadius, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: cornerRadius, style: .continuous)
                    .stroke(GoTheme.hairline, lineWidth: 1)
            )
            .shadow(color: GoTheme.sumiInk.opacity(0.05), radius: 10, x: 0, y: 4)
    }
}

public extension View {
    func goCard(padding: CGFloat = 16, cornerRadius: CGFloat = 18) -> some View {
        modifier(GoCardModifier(padding: padding, cornerRadius: cornerRadius))
    }
}

/// Traditional carved Vermilion Hanko seal emblem for chapters and rank badges.
public struct HankoSealBadge: View {
    public let character: String
    public var size: CGFloat = 38
    public var filled: Bool = true

    public init(character: String, size: CGFloat = 38, filled: Bool = true) {
        self.character = character
        self.size = size
        self.filled = filled
    }

    public var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: size * 0.22, style: .continuous)
                .fill(filled ? GoTheme.vermilion : GoTheme.vermilionSoft)
            RoundedRectangle(cornerRadius: size * 0.22, style: .continuous)
                .stroke(GoTheme.vermilion, lineWidth: filled ? 1.5 : 1.8)
            Text(character)
                .font(.system(size: size * 0.52, weight: .bold, design: .serif))
                .foregroundColor(filled ? GoTheme.cardSurface : GoTheme.vermilion)
        }
        .frame(width: size, height: size)
    }
}

/// Instant one-tap bilingual toggle pill (`中 / EN`) available across tabs.
public struct LanguageTogglePill: View {
    @EnvironmentObject private var progress: ProgressStore

    public init() {}

    public var body: some View {
        Button {
            withAnimation(.easeOut(duration: 0.16)) {
                progress.toggleLanguage()
            }
            HapticsManager.light(enabled: progress.hapticsEnabled)
        } label: {
            HStack(spacing: 5) {
                Image(systemName: "globe")
                    .font(.system(size: 12, weight: .semibold))
                Text(progress.lang == .zhHans ? "中 / EN" : "EN / 中")
                    .font(.system(size: 12, weight: .bold))
            }
            .foregroundColor(GoTheme.sumiInk)
            .padding(.horizontal, 11)
            .padding(.vertical, 6)
            .background(GoTheme.cardSurface)
            .clipShape(Capsule())
            .overlay(
                Capsule()
                    .stroke(GoTheme.hairline, lineWidth: 1.2)
            )
        }
        .buttonStyle(.plain)
        .accessibilityLabel(progress.lang.t("Switch Language", "切换中英文"))
    }
}

public struct PrimarySealButtonStyle: ButtonStyle {
    var tint: Color = GoTheme.sumiInk

    public init(tint: Color = GoTheme.sumiInk) {
        self.tint = tint
    }

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 15, weight: .semibold))
            .foregroundColor(.white)
            .padding(.horizontal, 18)
            .padding(.vertical, 11)
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(tint.opacity(configuration.isPressed ? 0.82 : 1.0))
            )
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
            .animation(.easeOut(duration: 0.13), value: configuration.isPressed)
    }
}

public struct SecondaryPaperButtonStyle: ButtonStyle {
    public init() {}

    public func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.system(size: 14, weight: .semibold))
            .foregroundColor(GoTheme.sumiInk)
            .padding(.horizontal, 14)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(configuration.isPressed ? GoTheme.hairline.opacity(0.6) : GoTheme.cardSoft)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(GoTheme.hairline, lineWidth: 1.1)
            )
            .scaleEffect(configuration.isPressed ? 0.98 : 1.0)
            .animation(.easeOut(duration: 0.13), value: configuration.isPressed)
    }
}
