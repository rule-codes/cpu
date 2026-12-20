#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import CPU
    import Testing

    extension Allocations {

        @Test
        func `CPU.Atomic on UInt8 allocates nothing`() {
            let padded = CPU.Cache.Padded<UInt8>(1)
            Self.record("CPU.Atomic.load(_: UnsafeMutablePointer<UInt8>, ordering: Load.Ordering)", expected: 0) {
                Benchmark.consume(unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.load($0, ordering: .acquiring) })
            }
            Self.record("CPU.Atomic.store(_: UnsafeMutablePointer<UInt8>, _: UInt8, ordering: Store.Ordering)", expected: 0) {
                unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.store($0, 2, ordering: .releasing) }
            }
            Self.record("CPU.Atomic.exchange(_: UnsafeMutablePointer<UInt8>, _: UInt8, ordering: Update.Ordering)", expected: 0) {
                Benchmark.consume(unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.exchange($0, 3, ordering: .acquiringAndReleasing) })
            }
            Self.record("CPU.Atomic.exchange(_: UnsafeMutablePointer<UInt8>, expected: UInt8, desired: UInt8, ordering: Update.Ordering, strength: Update.Strength)", expected: 0) {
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
            Self.record("CPU.Atomic.load(_: UnsafeMutablePointer<UInt16>, ordering: Load.Ordering)", expected: 0) {
                Benchmark.consume(unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.load($0, ordering: .acquiring) })
            }
            Self.record("CPU.Atomic.store(_: UnsafeMutablePointer<UInt16>, _: UInt16, ordering: Store.Ordering)", expected: 0) {
                unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.store($0, 2, ordering: .releasing) }
            }
            Self.record("CPU.Atomic.exchange(_: UnsafeMutablePointer<UInt16>, _: UInt16, ordering: Update.Ordering)", expected: 0) {
                Benchmark.consume(unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.exchange($0, 3, ordering: .acquiringAndReleasing) })
            }
            Self.record("CPU.Atomic.exchange(_: UnsafeMutablePointer<UInt16>, expected: UInt16, desired: UInt16, ordering: Update.Ordering, strength: Update.Strength)", expected: 0) {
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
            Self.record("CPU.Atomic.load(_: UnsafeMutablePointer<UInt32>, ordering: Load.Ordering)", expected: 0) {
                Benchmark.consume(unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.load($0, ordering: .acquiring) })
            }
            Self.record("CPU.Atomic.store(_: UnsafeMutablePointer<UInt32>, _: UInt32, ordering: Store.Ordering)", expected: 0) {
                unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.store($0, 2, ordering: .releasing) }
            }
            Self.record("CPU.Atomic.exchange(_: UnsafeMutablePointer<UInt32>, _: UInt32, ordering: Update.Ordering)", expected: 0) {
                Benchmark.consume(unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.exchange($0, 3, ordering: .acquiringAndReleasing) })
            }
            Self.record("CPU.Atomic.exchange(_: UnsafeMutablePointer<UInt32>, expected: UInt32, desired: UInt32, ordering: Update.Ordering, strength: Update.Strength)", expected: 0) {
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
            Self.record("CPU.Atomic.load(_: UnsafeMutablePointer<UInt64>, ordering: Load.Ordering)", expected: 0) {
                Benchmark.consume(unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.load($0, ordering: .acquiring) })
            }
            Self.record("CPU.Atomic.store(_: UnsafeMutablePointer<UInt64>, _: UInt64, ordering: Store.Ordering)", expected: 0) {
                unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.store($0, 2, ordering: .releasing) }
            }
            Self.record("CPU.Atomic.exchange(_: UnsafeMutablePointer<UInt64>, _: UInt64, ordering: Update.Ordering)", expected: 0) {
                Benchmark.consume(unsafe padded.withUnsafeMutablePointer { unsafe CPU.Atomic.exchange($0, 3, ordering: .acquiringAndReleasing) })
            }
            Self.record("CPU.Atomic.exchange(_: UnsafeMutablePointer<UInt64>, expected: UInt64, desired: UInt64, ordering: Update.Ordering, strength: Update.Strength)", expected: 0) {
                Benchmark.consume(
                    unsafe padded.withUnsafeMutablePointer {
                        unsafe CPU.Atomic.exchange($0, expected: 3, desired: 4, ordering: .acquiringAndReleasing).exchanged
                    }
                )
            }
        }
    }
#endif
