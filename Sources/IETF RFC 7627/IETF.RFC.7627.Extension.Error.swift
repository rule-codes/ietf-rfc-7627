extension IETF.RFC.`7627`.Extension {
    @frozen public enum Error: Swift.Error, Sendable, Equatable {
        case trailingData(_ remaining: Int)
    }
}
