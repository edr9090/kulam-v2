import Foundation
import CoreLocation

struct Game: Identifiable, Codable {
    let id: UUID
    var title: String
    var location: String
    var date: Date
    var latitude: Double?
    var longitude: Double?

    init(id: UUID = UUID(), title: String, location: String, date: Date, latitude: Double? = nil, longitude: Double? = nil) {
        self.id = id
        self.title = title
        self.location = location
        self.date = date
        self.latitude = latitude
        self.longitude = longitude
    }

    var coordinate: CLLocationCoordinate2D? {
        guard let latitude, let longitude else { return nil }
        return CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
    }
}
