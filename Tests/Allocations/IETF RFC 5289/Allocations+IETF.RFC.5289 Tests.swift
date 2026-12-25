#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_5246
    import IETF_RFC_5289
    import IETF_RFC_9846
    import Testing

    extension Allocations {
        @Test
        func `Suite init by hand`() {
            let known = IETF.RFC.`9846`.CipherSuite(rawValue: 0xC02F)
            Self.record("IETF.RFC.`5289`.Suite.init(_:)", expected: 0) {
                Benchmark.consume(IETF.RFC.`5289`.Suite(known))
            }
        }
    }
#endif
