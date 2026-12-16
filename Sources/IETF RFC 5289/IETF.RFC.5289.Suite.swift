public import IETF_RFC_5246
public import IETF_RFC_8446

extension IETF.RFC.`5289` {
    @frozen public enum Suite: Sendable, Hashable, CaseIterable {
        case ecdheEcdsaWithAes128GcmSha256

        case ecdheRsaWithAes128GcmSha256
    }
}

extension IETF.RFC.`5289`.Suite {
    public init?(_ cipherSuite: IETF.RFC.`8446`.CipherSuite) {
        guard let suite = Self.allCases.first(where: { $0.cipherSuite == cipherSuite }) else { return nil }
        self = suite
    }

    public var cipherSuite: IETF.RFC.`8446`.CipherSuite {
        switch self {
        case .ecdheEcdsaWithAes128GcmSha256: IETF.RFC.`8446`.CipherSuite(rawValue: 0xC02B)
        case .ecdheRsaWithAes128GcmSha256: IETF.RFC.`8446`.CipherSuite(rawValue: 0xC02F)
        }
    }

    public var authentication: Authentication {
        switch self {
        case .ecdheEcdsaWithAes128GcmSha256: .ecdsa
        case .ecdheRsaWithAes128GcmSha256: .rsa
        }
    }

    public var prfHash: Hash { .sha256 }

    public var keyBlockLengths: IETF.RFC.`5246`.KeyBlock.Lengths {
        IETF.RFC.`5246`.KeyBlock.Lengths(macKey: 0, key: 16, iv: 4)
    }
}
