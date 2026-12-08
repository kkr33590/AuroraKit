
import SwiftUI

public struct AuroraTheme {

    public let background: Color
    public let surface: Color
    public let primary: Color
    public let secondary: Color
    public let accent: Color
    public let text: Color
    public let muted: Color

    // Shared custom typography
    public var typography: AuroraTypography.Type {
        AuroraTypography.self
    }

    public init(
        background: Color,
        surface: Color,
        primary: Color,
        secondary: Color,
        accent: Color,
        text: Color,
        muted: Color
    ) {
        self.background = background
        self.surface = surface
        self.primary = primary
        self.secondary = secondary
        self.accent = accent
        self.text = text
        self.muted = muted
    }

    // Dark premium theme
    public static let midnight = AuroraTheme(
        background: Color(hex: 0x080A12),
        surface: Color(hex: 0x171B2A),
        primary: Color(hex: 0x8B5CF6),
        secondary: Color(hex: 0x22D3EE),
        accent: Color(hex: 0xA78BFA),
        text: .white,
        muted: Color(hex: 0x9299AD)
    )

    // Ocean theme
    public static let ocean = AuroraTheme(
        background: Color(hex: 0x07131E),
        surface: Color(hex: 0x102A3B),
        primary: Color(hex: 0x06B6D4),
        secondary: Color(hex: 0x3B82F6),
        accent: Color(hex: 0x67E8F9),
        text: .white,
        muted: Color(hex: 0x94A3B8)
    )

    // Light theme
    public static let light = AuroraTheme(
        background: Color(hex: 0xF5F6FA),
        surface: .white,
        primary: Color(hex: 0x7048E8),
        secondary: Color(hex: 0x0891B2),
        accent: Color(hex: 0x7C3AED),
        text: Color(hex: 0x171923),
        muted: Color(hex: 0x667085)
    )
}

// Hex color support
public extension Color {

    init(hex: UInt32) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: 1
        )
    }
}
