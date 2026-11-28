import SwiftUI

@main
struct KulamApp: App {
    @StateObject private var gameStore = GameStore()
    @StateObject private var locationManager = LocationManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(gameStore)
                .environmentObject(locationManager)
        }
    }
}
