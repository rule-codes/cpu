#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import CPU
    import Ordinal
    import Testing

    extension Allocations {

        @Test
        func `Int conversions of CPU counts and identifiers allocate nothing`() {
            let logical = CPU.Logical.Count(_unchecked: Cardinal(4 as UInt))
            let core = CPU.Core.Count(_unchecked: Cardinal(2 as UInt))
            let id = CPU.Logical.ID(_unchecked: Ordinal(3 as UInt))
            Self.record("Swift.Int.init(_: CPU.Logical.Count)", expected: 0) {
                Benchmark.consume(Int(logical))
            }
            Self.record("Swift.Int.init(_: CPU.Core.Count)", expected: 0) {
                Benchmark.consume(Int(core))
            }
            Self.record("Swift.Int.init(_: CPU.Logical.ID)", expected: 0) {
                Benchmark.consume(Int(id))
            }
        }
    }
#endif
