/// The resolved identity of a public IP address: the address itself plus
/// whatever geolocation could be determined for it.
public struct IPInfo: Sendable, Equatable {
    public let ip: String
    public let countryCode: String?
    public let countryName: String?

    public init(
        ip: String,
        countryCode: String? = nil,
        countryName: String? = nil
    ) {
        self.ip = ip
        self.countryCode = countryCode
        self.countryName = countryName
    }
}

/// A plain latitude/longitude pair. Deliberately not `CLLocationCoordinate2D`:
/// this module has no CoreLocation/MapKit dependency at all, so callers that
/// do use MapKit convert at their own call site.
public struct Coordinate: Sendable, Equatable {
    public let latitude: Float
    public let longitude: Float

    public init(latitude: Float, longitude: Float) {
        self.latitude = latitude
        self.longitude = longitude
    }
}
