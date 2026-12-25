#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_5246
    import IETF_RFC_7627
    import IETF_RFC_9846
    import Testing

    extension Allocations {
        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let secret: [Byte] = [1, 2, 3, 4].map { Byte(bitPattern: $0) }
        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let hash: [Byte] = [5, 6, 7, 8].map { Byte(bitPattern: $0) }

        @Test
        func `IETF.RFC.7627.masterSecret(preMasterSecret:sessionHash:prf:) by hand`() {
            Self.record("IETF.RFC.7627.masterSecret(preMasterSecret:sessionHash:prf:)", expected: 4) {
                Benchmark.consume(
                    IETF.RFC.`7627`.masterSecret(
                        preMasterSecret: Self.secret,
                        sessionHash: Self.hash,
                        prf: IETF.RFC.`5246`.PRF { _, message in message }
                    )
                )
            }
        }

        @Test
        func `IETF.RFC.7627.Extension.extensionData by hand`() {
            Self.record("IETF.RFC.7627.Extension.extensionData", expected: 0) {
                do throws(IETF.RFC.`9846`.Extension.Data.Error) {
                    Benchmark.consume(try IETF.RFC.`7627`.Extension().extensionData)
                } catch {}
            }
        }
    }
#endif
