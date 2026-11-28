import SwiftUI
import CoreLocation

struct ContentView: View {
    @EnvironmentObject var gameStore: GameStore
    @EnvironmentObject var locationManager: LocationManager
    @State private var showingCreateGame = false

    private var sortedGames: [Game] {
        guard let userLocation = locationManager.location else { return gameStore.games }
        return gameStore.games.sorted {
            distanceMeters(from: userLocation, to: $0.coordinate) < distanceMeters(from: userLocation, to: $1.coordinate)
        }
    }

    private func distanceMeters(from user: CLLocationCoordinate2D, to coordinate: CLLocationCoordinate2D?) -> CLLocationDistance {
        guard let coordinate else { return .greatestFiniteMagnitude }
        return CLLocation(latitude: user.latitude, longitude: user.longitude)
            .distance(from: CLLocation(latitude: coordinate.latitude, longitude: coordinate.longitude))
    }

    private func distanceLabel(for game: Game) -> String? {
        guard let userLocation = locationManager.location, let coordinate = game.coordinate else { return nil }
        let miles = distanceMeters(from: userLocation, to: coordinate) / 1609.34
        return String(format: "%.1f mi away", miles)
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(sortedGames) { game in
                    VStack(alignment: .leading) {
                        Text(game.title)
                            .font(.headline)
                        Text(game.location)
                        Text(game.date, style: .date)
                        Text(game.date, style: .time)
                        if let distanceLabel = distanceLabel(for: game) {
                            Text(distanceLabel)
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }
                .onDelete { offsets in
                    gameStore.removeGame(at: offsets)
                }
            }
            .navigationTitle("Kulam Games")
            .onAppear {
                locationManager.requestPermission()
                locationManager.startUpdating()
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    NavigationLink {
                        NearbyGamesMapView()
                    } label: {
                        Image(systemName: "map")
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        showingCreateGame = true
                    }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingCreateGame) {
                CreateGameView()
                    .environmentObject(gameStore)
                    .environmentObject(locationManager)
            }
        }
    }
}
