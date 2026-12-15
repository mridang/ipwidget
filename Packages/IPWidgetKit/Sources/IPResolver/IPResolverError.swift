/// Errors thrown while resolving the public IP or its geolocation.
public struct IPResolverError: Error, CustomStringConvertible, Sendable {
    /// Human-readable description of why resolution failed.
    public let message: String

    /// A numeric code for the failure.
    public let code: Int

    /// Creates an `IPResolverError` with the given `message`.
    public init(message: String, code: Int) {
        self.message = message
        self.code = code
    }

    public var description: String { "IPResolverError: \(message)" }
}
