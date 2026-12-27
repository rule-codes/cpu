internal import CPU_Shims

extension CPU {

    public enum Atomic {}
}

extension CPU.Atomic {

    @unsafe
    public static func load(
        _ pointer: UnsafeMutablePointer<UInt8>,
        ordering: Load.Ordering
    ) -> UInt8 {
        unsafe swift_cpu_atomic_load_u8_v1(pointer, ordering.order)
    }
}

extension CPU.Atomic {

    @unsafe
    public static func load(
        _ pointer: UnsafeMutablePointer<UInt16>,
        ordering: Load.Ordering
    ) -> UInt16 {
        unsafe swift_cpu_atomic_load_u16_v1(pointer, ordering.order)
    }
}

extension CPU.Atomic {

    @unsafe
    public static func load(
        _ pointer: UnsafeMutablePointer<UInt32>,
        ordering: Load.Ordering
    ) -> UInt32 {
        unsafe swift_cpu_atomic_load_u32_v1(pointer, ordering.order)
    }
}

extension CPU.Atomic {

    @unsafe
    public static func load(
        _ pointer: UnsafeMutablePointer<UInt64>,
        ordering: Load.Ordering
    ) -> UInt64 {
        unsafe swift_cpu_atomic_load_u64_v1(pointer, ordering.order)
    }
}

extension CPU.Atomic {

    @unsafe
    public static func store(
        _ pointer: UnsafeMutablePointer<UInt8>,
        _ value: UInt8,
        ordering: Store.Ordering
    ) {
        unsafe swift_cpu_atomic_store_u8_v1(pointer, value, ordering.order)
    }
}

extension CPU.Atomic {

    @unsafe
    public static func store(
        _ pointer: UnsafeMutablePointer<UInt16>,
        _ value: UInt16,
        ordering: Store.Ordering
    ) {
        unsafe swift_cpu_atomic_store_u16_v1(pointer, value, ordering.order)
    }
}

extension CPU.Atomic {

    @unsafe
    public static func store(
        _ pointer: UnsafeMutablePointer<UInt32>,
        _ value: UInt32,
        ordering: Store.Ordering
    ) {
        unsafe swift_cpu_atomic_store_u32_v1(pointer, value, ordering.order)
    }
}

extension CPU.Atomic {

    @unsafe
    public static func store(
        _ pointer: UnsafeMutablePointer<UInt64>,
        _ value: UInt64,
        ordering: Store.Ordering
    ) {
        unsafe swift_cpu_atomic_store_u64_v1(pointer, value, ordering.order)
    }
}

extension CPU.Atomic {

    @unsafe
    public static func exchange(
        _ pointer: UnsafeMutablePointer<UInt8>,
        _ value: UInt8,
        ordering: Update.Ordering
    ) -> UInt8 {
        unsafe swift_cpu_atomic_exchange_u8_v1(pointer, value, ordering.order)
    }
}

extension CPU.Atomic {

    @unsafe
    public static func exchange(
        _ pointer: UnsafeMutablePointer<UInt16>,
        _ value: UInt16,
        ordering: Update.Ordering
    ) -> UInt16 {
        unsafe swift_cpu_atomic_exchange_u16_v1(pointer, value, ordering.order)
    }
}

extension CPU.Atomic {

    @unsafe
    public static func exchange(
        _ pointer: UnsafeMutablePointer<UInt32>,
        _ value: UInt32,
        ordering: Update.Ordering
    ) -> UInt32 {
        unsafe swift_cpu_atomic_exchange_u32_v1(pointer, value, ordering.order)
    }
}

extension CPU.Atomic {

    @unsafe
    public static func exchange(
        _ pointer: UnsafeMutablePointer<UInt64>,
        _ value: UInt64,
        ordering: Update.Ordering
    ) -> UInt64 {
        unsafe swift_cpu_atomic_exchange_u64_v1(pointer, value, ordering.order)
    }
}

extension CPU.Atomic {

    @unsafe
    public static func exchange(
        _ pointer: UnsafeMutablePointer<UInt8>,
        expected: UInt8,
        desired: UInt8,
        ordering: Update.Ordering,
        strength: Update.Strength = .strong
    ) -> (exchanged: Bool, original: UInt8) {
        var original = expected
        let exchanged = unsafe swift_cpu_atomic_compare_exchange_u8_v1(
            pointer,
            &original,
            desired,
            ordering.order,
            strength.strength
        )
        return (exchanged, original)
    }
}

extension CPU.Atomic {

    @unsafe
    public static func exchange(
        _ pointer: UnsafeMutablePointer<UInt16>,
        expected: UInt16,
        desired: UInt16,
        ordering: Update.Ordering,
        strength: Update.Strength = .strong
    ) -> (exchanged: Bool, original: UInt16) {
        var original = expected
        let exchanged = unsafe swift_cpu_atomic_compare_exchange_u16_v1(
            pointer,
            &original,
            desired,
            ordering.order,
            strength.strength
        )
        return (exchanged, original)
    }
}

extension CPU.Atomic {

    @unsafe
    public static func exchange(
        _ pointer: UnsafeMutablePointer<UInt32>,
        expected: UInt32,
        desired: UInt32,
        ordering: Update.Ordering,
        strength: Update.Strength = .strong
    ) -> (exchanged: Bool, original: UInt32) {
        var original = expected
        let exchanged = unsafe swift_cpu_atomic_compare_exchange_u32_v1(
            pointer,
            &original,
            desired,
            ordering.order,
            strength.strength
        )
        return (exchanged, original)
    }
}

extension CPU.Atomic {

    @unsafe
    public static func exchange(
        _ pointer: UnsafeMutablePointer<UInt64>,
        expected: UInt64,
        desired: UInt64,
        ordering: Update.Ordering,
        strength: Update.Strength = .strong
    ) -> (exchanged: Bool, original: UInt64) {
        var original = expected
        let exchanged = unsafe swift_cpu_atomic_compare_exchange_u64_v1(
            pointer,
            &original,
            desired,
            ordering.order,
            strength.strength
        )
        return (exchanged, original)
    }
}
