#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CPU
    import Testing

    extension Allocations {

        @Test
        func `CPU.Atomic on UInt8 allocates nothing`() {
            let padded = CPU.Cache.Padded<UInt8>(1)
            Self.record("CPU.Atomic.load(_:ordering:)", expected: 0) {
                Benchmark.consume(unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.load($0, ordering: .acquiring) })
            }
            Self.record("CPU.Atomic.store(_:_:ordering:)", expected: 0) {
                unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.store($0, 2, ordering: .releasing) }
            }
            Self.record("CPU.Atomic.exchange(_:_:ordering:)", expected: 0) {
                Benchmark.consume(unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.exchange($0, 3, ordering: .acquiringAndReleasing) })
            }
            Self.record("CPU.Atomic.exchange(_:expected:desired:ordering:strength:)", expected: 0) {
                Benchmark.consume(
                    unsafe padded.withUnsafeMutablePointer {
                        unsafe CPU.Atomic.exchange($0, expected: 3, desired: 4, ordering: .acquiringAndReleasing).exchanged
                    }
                )
            }
        }

        @Test
        func `CPU.Atomic on UInt16 allocates nothing`() {
            let padded = CPU.Cache.Padded<UInt16>(1)
            Self.record("CPU.Atomic.load(_:ordering:)", expected: 0) {
                Benchmark.consume(unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.load($0, ordering: .acquiring) })
            }
            Self.record("CPU.Atomic.store(_:_:ordering:)", expected: 0) {
                unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.store($0, 2, ordering: .releasing) }
            }
            Self.record("CPU.Atomic.exchange(_:_:ordering:)", expected: 0) {
                Benchmark.consume(unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.exchange($0, 3, ordering: .acquiringAndReleasing) })
            }
            Self.record("CPU.Atomic.exchange(_:expected:desired:ordering:strength:)", expected: 0) {
                Benchmark.consume(
                    unsafe padded.withUnsafeMutablePointer {
                        unsafe CPU.Atomic.exchange($0, expected: 3, desired: 4, ordering: .acquiringAndReleasing).exchanged
                    }
                )
            }
        }

        @Test
        func `CPU.Atomic on UInt32 allocates nothing`() {
            let padded = CPU.Cache.Padded<UInt32>(1)
            Self.record("CPU.Atomic.load(_:ordering:)", expected: 0) {
                Benchmark.consume(unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.load($0, ordering: .acquiring) })
            }
            Self.record("CPU.Atomic.store(_:_:ordering:)", expected: 0) {
                unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.store($0, 2, ordering: .releasing) }
            }
            Self.record("CPU.Atomic.exchange(_:_:ordering:)", expected: 0) {
                Benchmark.consume(unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.exchange($0, 3, ordering: .acquiringAndReleasing) })
            }
            Self.record("CPU.Atomic.exchange(_:expected:desired:ordering:strength:)", expected: 0) {
                Benchmark.consume(
                    unsafe padded.withUnsafeMutablePointer {
                        unsafe CPU.Atomic.exchange($0, expected: 3, desired: 4, ordering: .acquiringAndReleasing).exchanged
                    }
                )
            }
        }

        @Test
        func `CPU.Atomic on UInt64 allocates nothing`() {
            let padded = CPU.Cache.Padded<UInt64>(1)
            Self.record("CPU.Atomic.load(_:ordering:)", expected: 0) {
                Benchmark.consume(unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.load($0, ordering: .acquiring) })
            }
            Self.record("CPU.Atomic.store(_:_:ordering:)", expected: 0) {
                unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.store($0, 2, ordering: .releasing) }
            }
            Self.record("CPU.Atomic.exchange(_:_:ordering:)", expected: 0) {
                Benchmark.consume(unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.exchange($0, 3, ordering: .acquiringAndReleasing) })
            }
            Self.record("CPU.Atomic.exchange(_:expected:desired:ordering:strength:)", expected: 0) {
                Benchmark.consume(
                    unsafe padded.withUnsafeMutablePointer {
                        unsafe CPU.Atomic.exchange($0, expected: 3, desired: 4, ordering: .acquiringAndReleasing).exchanged
                    }
                )
            }
        }
    }
#endif
