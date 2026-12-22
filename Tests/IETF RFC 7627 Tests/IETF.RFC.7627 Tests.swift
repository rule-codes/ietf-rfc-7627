import Binary
import Cardinal
import IETF_RFC_2104
import IETF_RFC_5246
import IETF_RFC_8446
import Testing

@testable import IETF_RFC_7627

enum `IETF.RFC.7627 Tests` {}

extension `IETF.RFC.7627 Tests` {
    enum Hash {
        case sha256
        case sha384
        case sha512

        var prf: IETF.RFC.`5246`.PRF {
            let hmac: IETF.RFC.`2104`.HMAC
            switch self {
            case .sha256: hmac = IETF.RFC.`2104`.HMAC(.sha256)
            case .sha384: hmac = IETF.RFC.`2104`.HMAC(.sha384)
            case .sha512: hmac = IETF.RFC.`2104`.HMAC(.sha512)
            }
            return IETF.RFC.`5246`.PRF { key, message in
                hmac.code(for: message.map(\.underlying), key: key.map(\.underlying)).map(Byte.init(bitPattern:))
            }
        }
    }

    struct Vector: Sendable {
        let hash: Hash
        let keyBlockLength: Cardinal
        let preMasterSecret: String
        let sessionHash: String
        let clientRandom: String
        let serverRandom: String
        let masterSecret: String
        let keyBlock: String
    }

    static func bytes(_ hex: String) -> [Byte] {
        let digits = Array(hex.utf8)
        func value(_ digit: UInt8) -> UInt8 {
            switch digit {
            case UInt8(ascii: "0")...UInt8(ascii: "9"): digit - UInt8(ascii: "0")
            case UInt8(ascii: "a")...UInt8(ascii: "f"): digit - UInt8(ascii: "a") + 10
            default: digit - UInt8(ascii: "A") + 10
            }
        }
        return stride(from: 0, to: digits.count, by: 2).map { index in
            Byte((value(digits[index]) << 4) | value(digits[index + 1]))
        }
    }
}

extension `IETF.RFC.7627 Tests` {
    @Suite
    struct `ACVP RFC7627 key derivation` {
        @Test(arguments: `IETF.RFC.7627 Tests`.acvp.indices)
        func `Extended session secret and key block match the ACVP vector`(index: Int) throws {
            let vector = `IETF.RFC.7627 Tests`.acvp[index]
            let prf = vector.hash.prf
            let secret = IETF.RFC.`7627`.masterSecret(
                preMasterSecret: `IETF.RFC.7627 Tests`.bytes(vector.preMasterSecret),
                sessionHash: `IETF.RFC.7627 Tests`.bytes(vector.sessionHash),
                prf: prf
            )
            #expect(secret.bytes == `IETF.RFC.7627 Tests`.bytes(vector.masterSecret))

            let keyBlock = secret.keyBlock(
                serverRandom: try IETF.RFC.`5246`.Random(`IETF.RFC.7627 Tests`.bytes(vector.serverRandom)),
                clientRandom: try IETF.RFC.`5246`.Random(`IETF.RFC.7627 Tests`.bytes(vector.clientRandom)),
                count: vector.keyBlockLength,
                prf: prf
            )
            #expect(keyBlock == `IETF.RFC.7627 Tests`.bytes(vector.keyBlock))
        }

        @Test
        func `Every group of the ACVP file is present`() {
            #expect(`IETF.RFC.7627 Tests`.acvp.count == 120)
        }
    }

    @Suite
    struct `Extension` {
        @Test
        func `The extension is type 23 with an empty body`() throws {
            let data = try IETF.RFC.`7627`.Extension().extensionData
            #expect(data.type == IETF.RFC.`8446`.ExtensionType(rawValue: 23))
            #expect(data.bytes == `IETF.RFC.7627 Tests`.bytes("00170000"))
            #expect(try IETF.RFC.`7627`.Extension(binary: data.data) == IETF.RFC.`7627`.Extension())
        }

        @Test
        func `A body that is not empty is refused`() {
            #expect(throws: IETF.RFC.`7627`.Extension.Error.trailingData(1)) {
                try IETF.RFC.`7627`.Extension(binary: [Byte(0)])
            }
        }
    }
}
