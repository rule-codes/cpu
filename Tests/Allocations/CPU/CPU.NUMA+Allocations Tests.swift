#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import CPU
    import Ordinal
    import Testing

    extension Allocations {

        @Test
        func `CPU.NUMA.Node.init(id:processors:) allocates nothing`() {
            let processors: Set<CPU.Logical.ID> = [CPU.Logical.ID(_unchecked: Ordinal(0 as UInt))]
            let id = CPU.NUMA.Node.ID(_unchecked: Ordinal(0 as UInt))
            Self.record("CPU.NUMA.Node.init(id:processors:)", expected: 0) {
                Benchmark.consume(CPU.NUMA.Node(id: id, processors: processors))
            }
        }
    }
#endif
