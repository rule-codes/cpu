#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CPU
    import Testing

    extension Allocations {

        @Test
        func `CPU.Secret on bytes allocates nothing`() {
            let key: [UInt8] = [1, 2, 3]
            Self.record("CPU.Secret.mark(_: RawSpan)", expected: 0) {
                CPU.Secret.mark(key.span.bytes)
            }
            Self.record("CPU.Secret.release(_: RawSpan)", expected: 0) {
                CPU.Secret.release(key.span.bytes)
            }
        }
    }
#endif
