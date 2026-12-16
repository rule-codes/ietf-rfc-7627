# ietf-rfc-7627

Use this package when a TLS 1.2 handshake uses the extended master secret, which binds the master secret to the whole handshake. Start from `IETF.RFC.`7627`.masterSecret(preMasterSecret:sessionHash:prf:)` for the secret and `IETF.RFC.`7627`.Extension` for the extension. For the PRF, the key block and the rest of TLS 1.2, use ietf-rfc-5246; for the extension envelope, ietf-rfc-8446.

## Laws

- The master secret is the PRF of the pre-master secret with the label "extended master secret" and the session hash as its seed, cut to 48 bytes. It does no cryptography itself: the PRF carries the HMAC you pass to ietf-rfc-5246.
- The session hash is the hash of every handshake message up to and including the ClientKeyExchange; the package takes it as bytes and does not compute it.
- The extension is type 23 and its body is empty. A body that is not empty is refused as trailing data.
