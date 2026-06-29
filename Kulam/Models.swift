import SwiftUI

/// A sport, with the color used for its tag/dot in the UI.
enum Sport: String, CaseIterable, Identifiable {
    case basketball = "Basketball"
    case soccer     = "Soccer"
    case pickleball = "Pickleball"
    case tennis     = "Tennis"
    case volleyball = "Volleyball"

    var id: String { rawValue }

    var color: Color {
        switch self {
        case .basketball: return KTheme.orange
        case .soccer:     return KTheme.green
        case .pickleball: return Color(hex: 0x2D6CDF)
        case .tennis:     return Color(hex: 0x8E44AD)
        case .volleyball: return Color(hex: 0xE67E22)
        }
    }
}

enum SkillLevel: String, CaseIterable, Identifiable {
    case beginner = "Beginner"
    case intermediate = "Intermediate"
    case advanced = "Advanced"
    case all = "All levels"
    var id: String { rawValue }
}

/// A person, with initials + avatar color for the roster bubbles.
struct Person: Identifiable, Hashable {
    let id = UUID()
    var initials: String
    var color: Color
    var verified: Bool = false
}

/// A pickup game shown in the feed.
struct Game: Identifiable {
    let id = UUID()
    var title: String
    var sport: Sport
    var skill: SkillLevel
    var date: Date
    var venue: String
    var distanceMiles: Double
    var host: Person
    var roster: [Person]      // who's already confirmed (besides host)
    var capacity: Int

    /// Confirmed players including the host.
    var playerCount: Int { roster.count + 1 }
    var spotsLeft: Int { max(0, capacity - playerCount) }
    var isAlmostFull: Bool { spotsLeft <= 1 }
}
