#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CPU
    import Testing

    extension Allocations {

        @Test
        func `CPU.Barrier allocates nothing`() {
            Self.record("CPU.Barrier.Compiler.callAsFunction()", expected: 0) {
                CPU.Barrier.compiler()
            }
            Self.record("CPU.Barrier.Hardware.full()", expected: 0) {
                CPU.Barrier.hardware.full()
            }
            Self.record("CPU.Barrier.Hardware.load()", expected: 0) {
                CPU.Barrier.hardware.load()
            }
            Self.record("CPU.Barrier.Hardware.store()", expected: 0) {
                CPU.Barrier.hardware.store()
            }
        }
    }
#endif
