extension IETF.RFC.`5289`.Suite {
    @frozen public enum Authentication: Hashable {
        case ecdsa

        case rsa
    }
}
