import CPU
import Testing

@Suite
struct `CPU.Secret Tests` {
    @Suite struct Unit {}
}

extension `CPU.Secret Tests`.Unit {
    @Test(arguments: [0, 1, 0x8000_0000_0000_0000, UInt64.max])
    func `marking or releasing a word gives the same word`(word: UInt64) {
        #expect(CPU.Secret.mark(word) == word)
        #expect(CPU.Secret.release(word) == word)
        #expect(CPU.Secret.mark(UInt8(truncatingIfNeeded: word)) == UInt8(truncatingIfNeeded: word))
    }

    @Test
    func `marking or releasing bytes leaves them as they are`() {
        let key: [UInt8] = [1, 2, 3]
        CPU.Secret.mark(key.span.bytes)
        CPU.Secret.release(key.span.bytes)
        CPU.Secret.mark([UInt8]().span.bytes)
        #expect(key == [1, 2, 3])
    }
}
