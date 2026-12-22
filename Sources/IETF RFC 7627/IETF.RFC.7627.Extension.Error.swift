extension IETF.RFC.`7627`.Extension {
    @frozen public enum Error: Swift.Error, Equatable {
        case trailingData(_ remaining: Int)
    }
}

extension IETF.RFC.`7627`.Extension.Error: Swift.Hashable {}
