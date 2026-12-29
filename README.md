# ietf-rfc-7627

An independent implementation of IETF RFC 7627. Not affiliated with, endorsed by or certified by the IETF.

Use this package when you send the extended master secret extension of RFC 7627 or derive the TLS 1.2 master secret from the session hash.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-7627", branch: "main")`
- `.product(name: "IETF RFC 7627", package: "ietf-rfc-7627")`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `IETF RFC 7627` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_7627

- `IETF.RFC.7627` (enum)
- `IETF.RFC.7627.Extension` (struct)
- `IETF.RFC.7627.Extension.Error` (enum)

## Later documents

- Does not follow RFC 9846: It renames the extension and does not repeat how its secret is computed, which a client still needs for a server that speaks only TLS 1.2.

## Left out

RFC 9846 replaced RFC 7627 in July 2026. This package stays with RFC 7627 on purpose. RFC 9846 renames the extension and does not repeat how its secret is computed, and a client still needs that for a server that speaks only TLS 1.2.

- The new names of RFC 9846, section 11.1 and appendix D: `extended_main_secret` for `extended_master_secret`, and "main secret" for "master secret". This package keeps the names of RFC 7627. The code point and the PRF label stay the same, so no byte on the wire and no derived secret differs.
