public import CPU_Shims

extension CPU {

    @frozen public enum Secret {}
}

extension CPU.Secret {

    @inlinable
    @inline(always)
    public static func mark<Word: FixedWidthInteger & UnsignedInteger>(_ word: Word) -> Word {
        Word(truncatingIfNeeded: swift_cpu_secret_mark_word_v1(UInt64(truncatingIfNeeded: word)))
    }

    @inlinable
    @inline(always)
    public static func release<Word: FixedWidthInteger & UnsignedInteger>(_ word: Word) -> Word {
        Word(truncatingIfNeeded: swift_cpu_secret_release_word_v1(UInt64(truncatingIfNeeded: word)))
    }

    @inlinable
    @inline(always)
    public static func mark(_ bytes: RawSpan) {
        bytes.withUnsafeBytes { buffer in
            if let start = buffer.baseAddress { unsafe swift_cpu_secret_mark_bytes_v1(start) }
        }
    }

    @inlinable
    @inline(always)
    public static func release(_ bytes: RawSpan) {
        bytes.withUnsafeBytes { buffer in
            if let start = buffer.baseAddress { unsafe swift_cpu_secret_release_bytes_v1(start) }
        }
    }
}
