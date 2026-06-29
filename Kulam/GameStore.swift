import Foundation
import SwiftUI
import Combine

/// Holds the app's games. Comes preloaded with sample data so the app
/// runs and looks real with zero backend/setup. Later this is where we'll
/// fetch from the Kulam API instead of using samples.
final class GameStore: ObservableObject {
    @Published var games: [Game]

    init(games: [Game]? = nil) {
        self.games = games ?? GameStore.sampleGames
    }

    func addGame(title: String, sport: Sport, skill: SkillLevel, venue: String, date: Date) {
        let newGame = Game(
            title: title.isEmpty ? "Pickup \(sport.rawValue)" : title,
            sport: sport,
            skill: skill,
            date: date,
            venue: venue.isEmpty ? "TBD" : venue,
            distanceMiles: 0.0,
            host: Person(initials: "ED", color: KTheme.navy, verified: true),
            roster: [],
            capacity: 10
        )
        games.insert(newGame, at: 0)
    }

    // MARK: - Sample data
    static var sampleGames: [Game] {
        let now = Date()
        return [
            Game(title: "Saturday Run @ Zilker",
                 sport: .basketball, skill: .intermediate,
                 date: now.addingTimeInterval(60*60*24),
                 venue: "Zilker Courts", distanceMiles: 1.2,
                 host: Person(initials: "MJ", color: Color(hex: 0x2D6CDF), verified: true),
                 roster: [Person(initials: "AR", color: Color(hex: 0x8E44AD)),
                          Person(initials: "TK", color: Color(hex: 0x16A085)),
                          Person(initials: "JL", color: Color(hex: 0xE67E22)),
                          Person(initials: "+5", color: Color(hex: 0xB0B7C3))],
                 capacity: 10),

            Game(title: "Sunday 5-a-side",
                 sport: .soccer, skill: .all,
                 date: now.addingTimeInterval(60*60*36),
                 venue: "Mueller Field", distanceMiles: 3.4,
                 host: Person(initials: "SC", color: Color(hex: 0xC0392B), verified: true),
                 roster: [Person(initials: "DM", color: Color(hex: 0x2980B9)),
                          Person(initials: "RW", color: Color(hex: 0x27AE60)),
                          Person(initials: "+3", color: Color(hex: 0xB0B7C3))],
                 capacity: 10),

            Game(title: "Evening Pickleball",
                 sport: .pickleball, skill: .beginner,
                 date: now.addingTimeInterval(60*60*6),
                 venue: "Pharr Tennis", distanceMiles: 0.8,
                 host: Person(initials: "KP", color: Color(hex: 0x27AE60), verified: true),
                 roster: [Person(initials: "LM", color: Color(hex: 0x8E44AD)),
                          Person(initials: "BN", color: Color(hex: 0xE67E22))],
                 capacity: 4),
        ]
    }
}
