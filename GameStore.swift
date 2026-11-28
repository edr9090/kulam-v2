import Foundation
import Combine

class GameStore: ObservableObject {
    @Published var games: [Game] {
        didSet {
            save()
        }
    }

    private static let storageKey = "games"

    init() {
        self.games = Self.load()
    }

    func addGame(title: String, location: String, date: Date, latitude: Double? = nil, longitude: Double? = nil) {
        let game = Game(title: title, location: location, date: date, latitude: latitude, longitude: longitude)
        games.append(game)
    }

    func removeGame(at offsets: IndexSet) {
        games.remove(atOffsets: offsets)
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(games) else { return }
        UserDefaults.standard.set(data, forKey: Self.storageKey)
    }

    private static func load() -> [Game] {
        guard let data = UserDefaults.standard.data(forKey: storageKey),
              let games = try? JSONDecoder().decode([Game].self, from: data) else {
            return []
        }
        return games
    }
}
