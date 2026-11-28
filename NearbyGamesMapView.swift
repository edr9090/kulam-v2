import SwiftUI
import MapKit

struct NearbyGamesMapView: View {
    @EnvironmentObject var gameStore: GameStore
    @EnvironmentObject var locationManager: LocationManager
    @State private var cameraPosition: MapCameraPosition = .automatic

    var body: some View {
        Map(position: $cameraPosition) {
            UserAnnotation()
            ForEach(gameStore.games) { game in
                if let coordinate = game.coordinate {
                    Marker(game.title, coordinate: coordinate)
                }
            }
        }
        .navigationTitle("Nearby Games")
        .onAppear {
            locationManager.requestPermission()
            locationManager.startUpdating()
        }
    }
}
