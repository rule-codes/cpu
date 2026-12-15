import Foundation
import Testing

@testable import CPU

@Suite
struct `CPU.Atomic.Update Tests` {

    final class Counter: Sendable {
        let padded = CPU.Cache.Padded<UInt64>(0)
        let finished = CPU.Cache.Padded<UInt64>(0)
    }

    @Test
    func `compare-exchange on a padded value succeeds when the expected value matches`() {
        let padded = CPU.Cache.Padded<UInt64>(7)
        let result = unsafe padded.withUnsafeMutablePointer { pointer in
            unsafe CPU.Atomic.exchange(pointer, expected: 7, desired: 9, ordering: .acquiringAndReleasing)
        }
        #expect(result.exchanged)
        #expect(result.original == 7)
        #expect(padded.value == 9)
    }

    @Test
    func `compare-exchange on a padded value fails and returns the present value when it does not match`() {
        let padded = CPU.Cache.Padded<UInt32>(7)
        let result = unsafe padded.withUnsafeMutablePointer { pointer in
            unsafe CPU.Atomic.exchange(pointer, expected: 3, desired: 9, ordering: .acquiring)
        }
        #expect(!result.exchanged)
        #expect(result.original == 7)
        #expect(padded.value == 7)
    }

    @Test
    func `weak compare-exchange succeeds within a retry loop`() {
        let padded = CPU.Cache.Padded<UInt16>(1)
        var exchanged = false
        while !exchanged {
            exchanged = unsafe padded.withUnsafeMutablePointer { pointer in
                unsafe CPU.Atomic.exchange(pointer, expected: 1, desired: 2, ordering: .relaxed, strength: .weak).exchanged
            }
        }
        #expect(padded.value == 2)
    }

    @Test
    func `exchange returns the old value`() {
        let padded = CPU.Cache.Padded<UInt8>(5)
        let old = unsafe padded.withUnsafeMutablePointer { pointer in
            unsafe CPU.Atomic.exchange(pointer, 6, ordering: .releasing)
        }
        #expect(old == 5)
        #expect(padded.value == 6)
    }

    @Test
    func `eight threads that each add 100000 by compare-exchange end at 800000`() {
        let counter = Counter()
        for _ in 0..<8 {
            let thread = Thread {
                unsafe counter.padded.withUnsafeMutablePointer { pointer in
                    for _ in 0..<100_000 {
                        var present = unsafe CPU.Atomic.load(pointer, ordering: .relaxed)
                        while true {
                            let result = unsafe CPU.Atomic.exchange(
                                pointer,
                                expected: present,
                                desired: present + 1,
                                ordering: .acquiringAndReleasing,
                                strength: .weak
                            )
                            if result.exchanged { break }
                            present = result.original
                        }
                    }
                }
                unsafe counter.finished.withUnsafeMutablePointer { pointer in
                    var present = unsafe CPU.Atomic.load(pointer, ordering: .relaxed)
                    while true {
                        let result = unsafe CPU.Atomic.exchange(
                            pointer,
                            expected: present,
                            desired: present + 1,
                            ordering: .releasing
                        )
                        if result.exchanged { break }
                        present = result.original
                    }
                }
            }
            thread.start()
        }
        unsafe counter.finished.withUnsafeMutablePointer { pointer in
            while unsafe CPU.Atomic.load(pointer, ordering: .acquiring) < 8 {}
        }
        let total = unsafe counter.padded.withUnsafeMutablePointer { pointer in
            unsafe CPU.Atomic.load(pointer, ordering: .acquiring)
        }
        #expect(total == 800_000)
    }
}
