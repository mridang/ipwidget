/// Resolves the public IP and its geolocation.
///
/// Geolocation is best-effort: if it fails, `resolve()` still returns the IP,
/// just without country/coordinate — losing the map is better than losing the
/// one thing that matters most, the address itself.
public struct IPResolver: Sendable {
    private let ipProvider: PublicIPProviding
    private let geolocator: IPGeolocating

    public init(
        ipProvider: PublicIPProviding = IpifyPublicIPProvider(),
        geolocator: IPGeolocating = IPWhoIsLocator()
    ) {
        self.ipProvider = ipProvider
        self.geolocator = geolocator
    }

    public func resolve() async -> IPInfo? {
        guard let address = try? await ipProvider.fetchPublicIP() else { return nil }

        guard let geo = try? await geolocator.locate(address: address) else {
            return IPInfo(ip: address)
        }
        return IPInfo(ip: address, countryCode: geo.countryCode)
    }
}
