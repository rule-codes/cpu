#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CPU
    import Testing

    extension Allocations {

        @Test
        func `CPU.Integrity.Cyclic.Castagnoli.compute allocates nothing`() {
            let padded = CPU.Cache.Padded<UInt64>(1)
            Self.record("CPU.Integrity.Cyclic.Castagnoli.compute(_:seed:)", expected: 0) {
                unsafe padded.withUnsafeMutablePointer {
                    let buffer = unsafe UnsafeRawBufferPointer(start: $0, count: 8)
                    Benchmark.consume(unsafe CPU.Integrity.Cyclic.Castagnoli.compute(buffer))
                }
            }
        }
    }
#endif
