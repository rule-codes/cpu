#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CPU
    import Testing

    extension Allocations {

        @Test
        func `CPU.Cache.Prefetch allocates nothing`() {
            let padded = CPU.Cache.Padded<UInt64>(1)
            Self.record("CPU.Cache.Prefetch.read(_:)", expected: 0) {
                unsafe padded.withUnsafeMutablePointer { unsafe CPU.Cache.prefetch.read($0) }
            }
            Self.record("CPU.Cache.Prefetch.write(_:)", expected: 0) {
                unsafe padded.withUnsafeMutablePointer { unsafe CPU.Cache.prefetch.write($0) }
            }
        }
    }
#endif
