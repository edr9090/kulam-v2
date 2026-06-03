import SwiftUI

/// Kulam's design system — one place to change the whole app's look.
/// Edit these and the entire app updates (watch it live in Xcode Previews).
enum KTheme {
    // Brand
    static let navy   = Color(hex: 0x0F1B2D)
    static let orange = Color(hex: 0xFF6B35)
    static let green  = Color(hex: 0x27AE60)

    // Neutrals
    static let ink    = Color(hex: 0x0F1B2D)
    static let sub    = Color(hex: 0x6B7787)
    static let line   = Color(hex: 0xECEFF3)
    static let bg     = Color(hex: 0xF5F7FA)
    static let card   = Color.white

    // Corner radius used across cards/pills
    static let cardRadius: CGFloat = 20
}

extension Color {
    /// Build a Color from a hex literal like 0xFF6B35.
    init(hex: UInt, alpha: Double = 1) {
        self.init(
            .sRGB,
            red:   Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue:  Double(hex & 0xFF) / 255,
            opacity: alpha
        )
    }
}
