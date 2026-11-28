import SwiftUI
import MapKit
import CoreLocation

struct CreateGameView: View {
    @EnvironmentObject var gameStore: GameStore
    @EnvironmentObject var locationManager: LocationManager
    @Environment(\.dismiss) private var dismiss

    @State private var title: String = ""
    @State private var location: String = ""
    @State private var date: Date = Date()
    @State private var coordinate: CLLocationCoordinate2D?
    @State private var cameraPosition = MapCameraPosition.region(
        MKCoordinateRegion(
            center: CLLocationCoordinate2D(latitude: 37.3349, longitude: -122.0090),
            span: MKCoordinateSpan(latitudeDelta: 0.05, longitudeDelta: 0.05)
        )
    )

    private var trimmedTitle: String {
        title.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var trimmedLocation: String {
        location.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    private var isValid: Bool {
        !trimmedTitle.isEmpty && !trimmedLocation.isEmpty
    }

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Game Details")) {
                    TextField("Title", text: $title)
                    TextField("Location name", text: $location)
                    DatePicker("Date and Time", selection: $date)
                }

                Section(
                    header: Text("Map Pin"),
                    footer: Text("Tap the map to drop a pin where the game is, or use your current location.")
                ) {
                    MapReader { proxy in
                        Map(position: $cameraPosition) {
                            if let coordinate {
                                Marker(trimmedLocation.isEmpty ? "Game" : trimmedLocation, coordinate: coordinate)
                            }
                        }
                        .frame(height: 220)
                        .onTapGesture(coordinateSpace: .local) { screenPoint in
                            if let tapped = proxy.convert(screenPoint, from: .local) {
                                coordinate = tapped
                            }
                        }
                    }
                    .listRowInsets(EdgeInsets())

                    Button {
                        guard let current = locationManager.location else { return }
                        coordinate = current
                        cameraPosition = .region(
                            MKCoordinateRegion(
                                center: current,
                                span: MKCoordinateSpan(latitudeDelta: 0.02, longitudeDelta: 0.02)
                            )
                        )
                    } label: {
                        Label("Use My Current Location", systemImage: "location.fill")
                    }
                    .disabled(locationManager.location == nil)
                }
            }
            .navigationTitle("Create Game")
            .onAppear {
                locationManager.requestPermission()
                locationManager.startUpdating()
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Save") {
                        gameStore.addGame(
                            title: trimmedTitle,
                            location: trimmedLocation,
                            date: date,
                            latitude: coordinate?.latitude,
                            longitude: coordinate?.longitude
                        )
                        dismiss()
                    }
                    .disabled(!isValid)
                }
            }
        }
    }
}
