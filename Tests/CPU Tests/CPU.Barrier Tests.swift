import Standard_Library_Extensions_Test_Support
import Testing

@testable import CPU

@Suite
struct `CPU.Barrier Tests` {
    @Suite struct Unit {}
    @Suite struct `Edge Case` {}
    @Suite struct Integration {}

    @Test
    func `compiler barrier alone does not synchronize threads`() {

        var value = 0
        CPU.Barrier.compiler()
        value = 1
        CPU.Barrier.compiler()
        #expect(value == 1)
    }
}

extension `CPU.Barrier Tests` {
    @Suite
    struct `Compiler Tests` {
        @Test
        func `compiler barrier completes without error`() {
            CPU.Barrier.compiler()
        }

        @Test
        func `compiler barrier can be called repeatedly`() {
            for _ in 0..<1000 {
                CPU.Barrier.compiler()
            }
        }
    }

    @Suite
    struct `Hardware Tests` {
        @Test
        func `full barrier completes without error`() {
            CPU.Barrier.hardware.full()
        }

        @Test
        func `load barrier completes without error`() {
            CPU.Barrier.hardware.load()
        }

        @Test
        func `store barrier completes without error`() {
            CPU.Barrier.hardware.store()
        }

        @Test
        func `barriers can be called in sequence`() {
            for _ in 0..<100 {
                CPU.Barrier.hardware.load()
                CPU.Barrier.hardware.store()
                CPU.Barrier.hardware.full()
            }
        }
    }
}

extension `CPU.Barrier Tests` {
    final class Shared: Sendable {
        let first = CPU.Cache.Padded<UInt64>(0)
        let second = CPU.Cache.Padded<UInt64>(0)
        let firstArrived = CPU.Cache.Padded<UInt64>(0)
        let secondArrived = CPU.Cache.Padded<UInt64>(0)
    }

    static func meet(arriving own: borrowing CPU.Cache.Padded<UInt64>, awaiting other: borrowing CPU.Cache.Padded<UInt64>) {
        store(own, 1)
        var spins = 0
        while load(other) == 0 && spins < 1_000_000 {
            CPU.Spin.hint()
            spins += 1
        }
    }

    static func load(_ cell: borrowing CPU.Cache.Padded<UInt64>) -> UInt64 {
        unsafe cell.withUnsafeMutablePointer { unsafe CPU.Atomic.load($0, ordering: .relaxed) }
    }

    static func store(_ cell: borrowing CPU.Cache.Padded<UInt64>, _ value: UInt64) {
        unsafe cell.withUnsafeMutablePointer { unsafe CPU.Atomic.store($0, value, ordering: .relaxed) }
    }

    static func rounds(
        _ count: UInt64,
        storing own: borrowing CPU.Cache.Padded<UInt64>,
        reading other: borrowing CPU.Cache.Padded<UInt64>
    ) -> [UInt64] {
        (0...count).map { round in
            store(own, round)
            CPU.Barrier.hardware.full()
            return load(other)
        }
    }

    @Test(.hang)
    func `after a full barrier on both sides, one of two threads sees the store of the other`() async {
        let count: UInt64 = 50_000
        var missed = 0
        for _ in 0..<40 {
            let shared = Shared()
            async let elsewhere = {
                Self.meet(arriving: shared.secondArrived, awaiting: shared.firstArrived)
                return Self.rounds(count, storing: shared.second, reading: shared.first)
            }()
            Self.meet(arriving: shared.firstArrived, awaiting: shared.secondArrived)
            let here = Self.rounds(count, storing: shared.first, reading: shared.second)
            let there = await elsewhere

            missed += (1...count).count { round in
                let next = here[Int(round)] + 1
                return next <= count && there[Int(next)] < round
            }
        }
        #expect(missed == 0)
    }

    @Test(.hang)
    func `a value stored before a store barrier is seen after a load barrier`() async {
        let shared = Shared()
        let count: UInt64 = 200_000
        async let written: Void = {
            for round in 1...count {
                Self.store(shared.first, round)
                CPU.Barrier.hardware.store()
                Self.store(shared.second, round)
            }
        }()
        let stale = (1...count).count { _ in
            let published = Self.load(shared.second)
            CPU.Barrier.hardware.load()
            return Self.load(shared.first) < published
        }
        await written
        #expect(stale == 0)
        #expect(Self.load(shared.first) == count)
    }
}
