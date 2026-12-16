extension IETF.RFC.`5289`.Suite {
    @frozen public enum Authentication: Sendable, Hashable {
        case ecdsa

        case rsa
    }
}
