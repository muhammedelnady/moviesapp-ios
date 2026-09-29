/**
 * File: Theme.swift
 * Brief: Part of the Movies App Showcase project.
 * It follows Clean Architecture, SOLID, and Result patterns.
 */

import SwiftUI

public extension Color {

    init(argbHex argb: UInt32) {
        let a = Double((argb >> 24) & 0xFF) / 255
        let r = Double((argb >> 16) & 0xFF) / 255
        let g = Double((argb >> 8) & 0xFF) / 255
        let b = Double(argb & 0xFF) / 255
        self.init(.sRGB, red: r, green: g, blue: b, opacity: a)
    }
}

public let brandAccent = Color(argbHex: 0xFFF2542D)
public let brandAccentGlow = Color(argbHex: 0xFFFF6B4A)
public let brandAccentDark = Color(argbHex: 0xFFB33A1C)
public let brandAccentLight = Color(argbHex: 0xFFFF7A66)

public let spatialPurple = Color(argbHex: 0xFF9333EA)
public let spatialPurpleLight = Color(argbHex: 0xFFA855F7)
public let spatialIndigo = Color(argbHex: 0xFF6366F1)
public let spatialCyan = Color(argbHex: 0xFF06B6D4)
public let spatialCyanLight = Color(argbHex: 0xFF22D3EE)
public let spatialGold = Color(argbHex: 0xFFF59E0B)
public let spatialEmerald = Color(argbHex: 0xFF34D399)

public let darkSurface = Color(argbHex: 0xFF131313)
public let darkSurfaceLowest = Color(argbHex: 0xFF0E0E0E)
public let darkSurfaceContainer = Color(argbHex: 0xFF201F1F)
public let darkSurfaceContainerHigh = Color(argbHex: 0xFF2A2A2A)
public let darkSurfaceContainerHighest = Color(argbHex: 0xFF353534)
public let darkOnSurface = Color(argbHex: 0xFFE5E2E1)
public let darkOnSurfaceSecondary = Color(argbHex: 0xFFA0A0A0)
public let darkOnSurfaceMuted = Color(argbHex: 0xFF727272)
public let darkGlassBase = Color(argbHex: 0x14FFFFFF)
public let darkGlassBorder = Color(argbHex: 0x1FFFFFFF)
public let darkGlassHighlight = Color(argbHex: 0x38FFFFFF)

public let lightSurface = Color(argbHex: 0xFFF6F7F9)
public let lightSurfaceLowest = Color(argbHex: 0xFFFFFFFF)
public let lightSurfaceContainer = Color(argbHex: 0xFFFFFFFF)
public let lightSurfaceContainerHigh = Color(argbHex: 0xFFF0F2F6)
public let lightSurfaceContainerHighest = Color(argbHex: 0xFFE4E7EE)
public let lightOnSurface = Color(argbHex: 0xFF121316)
public let lightOnSurfaceSecondary = Color(argbHex: 0xFF5E636E)
public let lightOnSurfaceMuted = Color(argbHex: 0xFF8E93A0)
public let lightGlassBase = Color(argbHex: 0x0D000000)
public let lightGlassBorder = Color(argbHex: 0x1A000000)
public let lightGlassHighlight = Color(argbHex: 0x26000000)

public let lightPrimaryContainer = Color(argbHex: 0xFFFFEBEB)
public let lightOnPrimaryContainer = Color(argbHex: 0xFF8A000A)

public struct SpatialColors: Sendable {
    public var glassBase: Color
    public var glassBorder: Color
    public var glassHighlight: Color
    public var neonGlow: Color
    public var textSecondary: Color
    public var textMuted: Color
    public var spatialCyan: Color
    public var spatialPurple: Color

    public init(
        glassBase: Color,
        glassBorder: Color,
        glassHighlight: Color,
        neonGlow: Color,
        textSecondary: Color,
        textMuted: Color,
        spatialCyan: Color,
        spatialPurple: Color
    ) {
        self.glassBase = glassBase
        self.glassBorder = glassBorder
        self.glassHighlight = glassHighlight
        self.neonGlow = neonGlow
        self.textSecondary = textSecondary
        self.textMuted = textMuted
        self.spatialCyan = spatialCyan
        self.spatialPurple = spatialPurple
    }

    private static func make(
        glassBase: Color,
        glassBorder: Color,
        glassHighlight: Color,
        neonGlow: Color,
        textSecondary: Color,
        textMuted: Color,
        cyan: Color,
        purple: Color
    ) -> SpatialColors {

        SpatialColors(
            glassBase: glassBase,
            glassBorder: glassBorder,
            glassHighlight: glassHighlight,
            neonGlow: neonGlow,
            textSecondary: textSecondary,
            textMuted: textMuted,
            spatialCyan: cyan,
            spatialPurple: purple
        )
    }

    public static var dark: SpatialColors {
        make(
            glassBase: darkGlassBase,
            glassBorder: darkGlassBorder,
            glassHighlight: darkGlassHighlight,
            neonGlow: brandAccentGlow,
            textSecondary: darkOnSurfaceSecondary,
            textMuted: darkOnSurfaceMuted,
            cyan: MoviesApp.spatialCyan,
            purple: MoviesApp.spatialPurple
        )
    }

    public static var light: SpatialColors {
        make(
            glassBase: lightGlassBase,
            glassBorder: lightGlassBorder,
            glassHighlight: lightGlassHighlight,
            neonGlow: brandAccentGlow,
            textSecondary: lightOnSurfaceSecondary,
            textMuted: lightOnSurfaceMuted,
            cyan: MoviesApp.spatialCyan,
            purple: MoviesApp.spatialPurple
        )
    }
}

private struct SpatialColorsKey: EnvironmentKey {
    static let defaultValue = SpatialColors.dark
}

public extension EnvironmentValues {
    var spatialColors: SpatialColors {
        get { self[SpatialColorsKey.self] }
        set { self[SpatialColorsKey.self] = newValue }
    }
}

public extension AppThemeMode {

    var colorScheme: ColorScheme? {
        switch self {
        case .dark: return .dark
        case .light: return .light
        case .system: return nil
        }
    }
}

public struct MoviesAppTheme: ViewModifier {
    public var mode: AppThemeMode
    @Environment(\.colorScheme) private var systemScheme

    public init(mode: AppThemeMode) {
        self.mode = mode
    }

    private var isDark: Bool {
        switch mode {
        case .dark: return true
        case .light: return false
        case .system: return systemScheme == .dark
        }
    }

    public func body(content: Content) -> some View {
        content
            .environment(\.spatialColors, isDark ? .dark : .light)
            .preferredColorScheme(mode.colorScheme)
    }
}

public extension View {
    func moviesAppTheme(_ mode: AppThemeMode) -> some View {
        modifier(MoviesAppTheme(mode: mode))
    }
}

public enum SpatialTypography {
    public static let displayLargeSize: CGFloat = 38
    public static let displayMediumSize: CGFloat = 32
    public static let headlineLargeSize: CGFloat = 26
    public static let headlineMediumSize: CGFloat = 22
    public static let headlineSmallSize: CGFloat = 18
    public static let titleLargeSize: CGFloat = 18
    public static let titleMediumSize: CGFloat = 15
    public static let titleSmallSize: CGFloat = 13
    public static let bodyLargeSize: CGFloat = 16
    public static let bodyMediumSize: CGFloat = 14
    public static let bodySmallSize: CGFloat = 12
    public static let labelLargeSize: CGFloat = 14
    public static let labelMediumSize: CGFloat = 12
    public static let labelSmallSize: CGFloat = 10
}
