import Testing

@testable import CPU

private let orderings: [CPU.Atomic.Update.Ordering] = [.relaxed, .acquiring, .releasing, .acquiringAndReleasing]

@Suite struct `CPU.Value Tests` {
    @Test func `an exchange of every width returns the previous value and stores the new one`() {
        for ordering in orderings {
            let word = CPU.Cache.Padded<UInt16>(1)
            let double = CPU.Cache.Padded<UInt32>(2)
            let quad = CPU.Cache.Padded<UInt64>(3)
            let previousWord = unsafe word.withUnsafeMutablePointer { unsafe CPU.Atomic.exchange($0, 4, ordering: ordering) }
            let previousDouble = unsafe double.withUnsafeMutablePointer { unsafe CPU.Atomic.exchange($0, 5, ordering: ordering) }
            let previousQuad = unsafe quad.withUnsafeMutablePointer { unsafe CPU.Atomic.exchange($0, 6, ordering: ordering) }
            #expect(previousWord == 1 && word.value == 4)
            #expect(previousDouble == 2 && double.value == 5)
            #expect(previousQuad == 3 && quad.value == 6)
        }
    }

    @Test func `a byte compare-exchange stores only over the expected value`() {
        let byte = CPU.Cache.Padded<UInt8>(1)
        for ordering in orderings {
            let refused = unsafe byte.withUnsafeMutablePointer {
                unsafe CPU.Atomic.exchange($0, expected: 9, desired: 2, ordering: ordering)
            }
            #expect(!refused.exchanged && refused.original == 1)
        }
        let accepted = unsafe byte.withUnsafeMutablePointer {
            unsafe CPU.Atomic.exchange($0, expected: 1, desired: 2, ordering: .relaxed)
        }
        #expect(accepted.exchanged && byte.value == 2)
    }

    @Test func `a padded value is changed in place`() {
        var padded = CPU.Cache.Padded<Int>(1)
        padded.value += 1
        #expect(padded.value == 2)
    }

    @Test func `checksums and timestamps keep their raw value and checksums order by it`() {
        let small = CPU.Integrity.Cyclic.Checksum(rawValue: 1)
        let large = CPU.Integrity.Cyclic.Checksum(rawValue: 2)
        #expect(small < large)
        #expect(!(large < small))
        #expect(CPU.Timestamp(rawValue: 7).rawValue == 7)
    }
}
