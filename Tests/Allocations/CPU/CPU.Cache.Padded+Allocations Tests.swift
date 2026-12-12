#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CPU
    import Testing

    extension Allocations {

        // CEILING: A padded value lives in its own allocation, aligned to a cache line: that allocation is the type.
        @Test
        func `CPU.Cache.Padded.init(_:) allocates its line`() {
            Self.record("CPU.Cache.Padded.init(_:)", expected: 1) {
                let padded = CPU.Cache.Padded(1)
                Benchmark.consume(padded.value)
            }
        }
    }
#endif
