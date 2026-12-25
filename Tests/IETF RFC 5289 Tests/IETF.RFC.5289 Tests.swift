import IETF_RFC_5246
import IETF_RFC_9846
import Testing

@testable import IETF_RFC_5289

enum `IETF.RFC.5289 Tests` {}

extension `IETF.RFC.5289 Tests` {
    @Suite
    struct `Suites` {
        @Test
        func `Code points of section 3.2`() {
            #expect(IETF.RFC.`5289`.Suite.ecdheEcdsaWithAes128GcmSha256.cipherSuite == .init(rawValue: 0xC02B))
            #expect(IETF.RFC.`5289`.Suite.ecdheRsaWithAes128GcmSha256.cipherSuite == .init(rawValue: 0xC02F))
        }

        @Test
        func `A code point gives its suite, and others none`() {
            #expect(IETF.RFC.`5289`.Suite(.init(rawValue: 0xC02F)) == .ecdheRsaWithAes128GcmSha256)
            #expect(IETF.RFC.`5289`.Suite(.aes128GcmSha256) == nil)
        }

        @Test
        func `Both suites use the PRF over SHA-256 and AES-128-GCM keys`() {
            for suite in IETF.RFC.`5289`.Suite.allCases {
                #expect(suite.prfHash == .sha256)
                #expect(suite.keyBlockLengths.count == 40)
            }
            #expect(IETF.RFC.`5289`.Suite.ecdheEcdsaWithAes128GcmSha256.authentication == .ecdsa)
            #expect(IETF.RFC.`5289`.Suite.ecdheRsaWithAes128GcmSha256.authentication == .rsa)
        }
    }
}
