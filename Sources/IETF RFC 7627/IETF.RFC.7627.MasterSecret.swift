internal import CPU
public import IETF_RFC_5246

extension IETF.RFC.`7627` {
    public static let label = IETF.RFC.`5246`.PRF.Label("extended master secret")

    public static func masterSecret(
        preMasterSecret: [Byte],
        sessionHash: [Byte],
        prf: IETF.RFC.`5246`.PRF
    ) -> IETF.RFC.`5246`.MasterSecret {
        unsafe CPU.Secret.mark(preMasterSecret.span.bytes)
        return IETF.RFC.`5246`.MasterSecret(preMasterSecret: preMasterSecret, label: label, seed: sessionHash, prf: prf)
    }
}
