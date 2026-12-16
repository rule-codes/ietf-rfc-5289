# ietf-rfc-5289

Use this package when a TLS 1.2 handshake offers or picks an ECDHE cipher suite with AES-128-GCM. Start from `IETF.RFC.`5289`.Suite`. For the PRF and the key block, use ietf-rfc-5246; for the GCM nonce, ietf-rfc-5288; for the key exchange messages, ietf-rfc-8422. It holds only the two suites a client needs, not the CBC or SHA-384 suites of RFC 5289.

## Laws

- TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256 is 0xC02B and TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 is 0xC02F, as an `IETF.RFC.`8446`.CipherSuite`.
- `IETF.RFC.`5289`.Suite.init(_:)` gives the suite of a code point, and nil for any other code point.
- Both suites use the TLS 1.2 PRF over HMAC-SHA-256.
- Both take a key block with no MAC keys, 16-byte keys and 4-byte IVs: 40 bytes.
- The suite's authentication names the certificate key that signs the ServerKeyExchange: ECDSA or RSA.
