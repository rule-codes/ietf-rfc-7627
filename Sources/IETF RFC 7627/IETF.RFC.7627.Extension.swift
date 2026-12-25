public import Binary
public import IETF_RFC_9846

extension IETF.RFC.`7627` {
    @frozen public struct Extension: Hashable {
        public init() {}
    }
}

extension IETF.RFC.`7627`.Extension {
    public static let extensionType = IETF.RFC.`9846`.ExtensionType(rawValue: 23)

    public var extensionData: IETF.RFC.`9846`.Extension.Data {
        get throws(IETF.RFC.`9846`.Extension.Data.Error) {
            try IETF.RFC.`9846`.Extension.Data(type: Self.extensionType, data: bytes)
        }
    }
}

extension IETF.RFC.`7627`.Extension: Binary.Serializable {
    public static func serialize<Buffer: RangeReplaceableCollection>(
        _ value: borrowing Self,
        into buffer: inout Buffer
    ) where Buffer.Element == Byte {}

    public init<Bytes: Swift.Collection>(binary bytes: Bytes) throws(Error)
    where Bytes.Element == Byte {
        guard bytes.isEmpty else { throw .trailingData(bytes.count) }
        self.init()
    }
}
