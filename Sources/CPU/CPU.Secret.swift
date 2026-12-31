public import CPU_Shims

extension CPU {

    public enum Secret {}
}

extension CPU.Secret {

    @inlinable
    @inline(always)
    public static func mark<Word: FixedWidthInteger & UnsignedInteger>(_ word: Word) -> Word {
        var marked: Word = 0
        for shift in stride(from: 0, to: Word.bitWidth, by: 64) {
            marked |= Word(truncatingIfNeeded: swift_cpu_secret_mark_word_v1(UInt64(truncatingIfNeeded: word >> shift))) << shift
        }
        return marked
    }

    @inlinable
    @inline(always)
    public static func release<Word: FixedWidthInteger & UnsignedInteger>(_ word: Word) -> Word {
        var released: Word = 0
        for shift in stride(from: 0, to: Word.bitWidth, by: 64) {
            released |= Word(truncatingIfNeeded: swift_cpu_secret_release_word_v1(UInt64(truncatingIfNeeded: word >> shift))) << shift
        }
        return released
    }

    @inlinable
    @inline(always)
    public static func mark<Value: BitwiseCopyable>(_ value: inout Value) {
        withUnsafeMutableBytes(of: &value) { buffer in
            if let start = buffer.baseAddress { unsafe swift_cpu_secret_mark_bytes_v2(start, UInt64(buffer.count)) }
        }
    }

    @inlinable
    @inline(always)
    public static func release<Value: BitwiseCopyable>(_ value: inout Value) {
        withUnsafeMutableBytes(of: &value) { buffer in
            if let start = buffer.baseAddress { unsafe swift_cpu_secret_release_bytes_v2(start, UInt64(buffer.count)) }
        }
    }

    @inlinable
    @inline(always)
    public static func mark(_ bytes: RawSpan) {
        bytes.withUnsafeBytes { buffer in
            if let start = buffer.baseAddress { unsafe swift_cpu_secret_mark_bytes_v2(start, UInt64(buffer.count)) }
        }
    }

    @inlinable
    @inline(always)
    public static func release(_ bytes: RawSpan) {
        bytes.withUnsafeBytes { buffer in
            if let start = buffer.baseAddress { unsafe swift_cpu_secret_release_bytes_v2(start, UInt64(buffer.count)) }
        }
    }
}
