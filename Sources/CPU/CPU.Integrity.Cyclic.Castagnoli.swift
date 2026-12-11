public import CPU_Shims

extension CPU.Integrity.Cyclic {

    public enum Castagnoli {}
}

extension CPU.Integrity.Cyclic.Castagnoli {

    @unsafe
    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the checksum is computed over raw bytes at an address; a `RawSpan` form needs its direct users repaired with it.
    public static func compute(
        _ data: UnsafeRawBufferPointer,
        seed: CPU.Integrity.Cyclic.Checksum = 0
    ) -> CPU.Integrity.Cyclic.Checksum {
        guard let baseAddress = data.baseAddress else { return seed }
        return .init(
            unsafe swift_cpu_integrity_cyclic_castagnoli_v1(
                baseAddress,
                UInt64(data.count),

                UInt32(seed)
            )
        )
    }

    @unsafe
    @inline(always)
    static func software(
        _ data: UnsafeRawBufferPointer,
        seed: CPU.Integrity.Cyclic.Checksum = 0
    ) -> CPU.Integrity.Cyclic.Checksum {
        guard let baseAddress = data.baseAddress else { return seed }
        return .init(
            unsafe swift_cpu_integrity_cyclic_castagnoli_software_v1(
                baseAddress,
                UInt64(data.count),

                UInt32(seed)
            )
        )
    }
}
