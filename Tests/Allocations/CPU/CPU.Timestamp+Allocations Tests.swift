#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CPU
    import Testing

    extension Allocations {

        @Test
        func `CPU.Timestamp.Read allocates nothing`() {
            Self.record("CPU.Timestamp.Read.callAsFunction()", expected: 0) {
                Benchmark.consume(CPU.Timestamp.read())
            }
        }
    }
#endif
