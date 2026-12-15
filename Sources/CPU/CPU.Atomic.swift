public import CPU_Shims

extension CPU {

    public enum Atomic {}
}

extension CPU.Atomic {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: an atomic operation acts on the memory a pointer names; a span has no address that an atomic may use.
    public static func load(
        _ pointer: UnsafeMutablePointer<UInt8>,
        ordering: Load.Ordering
    ) -> UInt8 {
        switch ordering {
        case .relaxed:
            return unsafe swift_cpu_atomic_load_relaxed_u8_v1(pointer)

        case .acquiring:
            return unsafe swift_cpu_atomic_load_acquire_u8_v1(pointer)
        }
    }
}

extension CPU.Atomic {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: an atomic operation acts on the memory a pointer names; a span has no address that an atomic may use.
    public static func load(
        _ pointer: UnsafeMutablePointer<UInt16>,
        ordering: Load.Ordering
    ) -> UInt16 {
        switch ordering {
        case .relaxed:
            return unsafe swift_cpu_atomic_load_relaxed_u16_v1(pointer)

        case .acquiring:
            return unsafe swift_cpu_atomic_load_acquire_u16_v1(pointer)
        }
    }
}

extension CPU.Atomic {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: an atomic operation acts on the memory a pointer names; a span has no address that an atomic may use.
    public static func load(
        _ pointer: UnsafeMutablePointer<UInt32>,
        ordering: Load.Ordering
    ) -> UInt32 {
        switch ordering {
        case .relaxed:
            return unsafe swift_cpu_atomic_load_relaxed_u32_v1(pointer)

        case .acquiring:
            return unsafe swift_cpu_atomic_load_acquire_u32_v1(pointer)
        }
    }
}

extension CPU.Atomic {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: an atomic operation acts on the memory a pointer names; a span has no address that an atomic may use.
    public static func load(
        _ pointer: UnsafeMutablePointer<UInt64>,
        ordering: Load.Ordering
    ) -> UInt64 {
        switch ordering {
        case .relaxed:
            return unsafe swift_cpu_atomic_load_relaxed_u64_v1(pointer)

        case .acquiring:
            return unsafe swift_cpu_atomic_load_acquire_u64_v1(pointer)
        }
    }
}

extension CPU.Atomic {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: an atomic operation acts on the memory a pointer names; a span has no address that an atomic may use.
    public static func store(
        _ pointer: UnsafeMutablePointer<UInt8>,
        _ value: UInt8,
        ordering: Store.Ordering
    ) {
        switch ordering {
        case .relaxed:
            unsafe swift_cpu_atomic_store_relaxed_u8_v1(pointer, value)

        case .releasing:
            unsafe swift_cpu_atomic_store_release_u8_v1(pointer, value)
        }
    }
}

extension CPU.Atomic {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: an atomic operation acts on the memory a pointer names; a span has no address that an atomic may use.
    public static func store(
        _ pointer: UnsafeMutablePointer<UInt16>,
        _ value: UInt16,
        ordering: Store.Ordering
    ) {
        switch ordering {
        case .relaxed:
            unsafe swift_cpu_atomic_store_relaxed_u16_v1(pointer, value)

        case .releasing:
            unsafe swift_cpu_atomic_store_release_u16_v1(pointer, value)
        }
    }
}

extension CPU.Atomic {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: an atomic operation acts on the memory a pointer names; a span has no address that an atomic may use.
    public static func store(
        _ pointer: UnsafeMutablePointer<UInt32>,
        _ value: UInt32,
        ordering: Store.Ordering
    ) {
        switch ordering {
        case .relaxed:
            unsafe swift_cpu_atomic_store_relaxed_u32_v1(pointer, value)

        case .releasing:
            unsafe swift_cpu_atomic_store_release_u32_v1(pointer, value)
        }
    }
}

extension CPU.Atomic {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: an atomic operation acts on the memory a pointer names; a span has no address that an atomic may use.
    public static func store(
        _ pointer: UnsafeMutablePointer<UInt64>,
        _ value: UInt64,
        ordering: Store.Ordering
    ) {
        switch ordering {
        case .relaxed:
            unsafe swift_cpu_atomic_store_relaxed_u64_v1(pointer, value)

        case .releasing:
            unsafe swift_cpu_atomic_store_release_u64_v1(pointer, value)
        }
    }
}

extension CPU.Atomic {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: an atomic operation acts on the memory a pointer names; a span has no address that an atomic may use.
    public static func exchange(
        _ pointer: UnsafeMutablePointer<UInt8>,
        _ value: UInt8,
        ordering: Update.Ordering
    ) -> UInt8 {
        switch ordering {
        case .relaxed:
            return unsafe swift_cpu_atomic_exchange_relaxed_u8_v1(pointer, value)

        case .acquiring:
            return unsafe swift_cpu_atomic_exchange_acquire_u8_v1(pointer, value)

        case .releasing:
            return unsafe swift_cpu_atomic_exchange_release_u8_v1(pointer, value)

        case .acquiringAndReleasing:
            return unsafe swift_cpu_atomic_exchange_acq_rel_u8_v1(pointer, value)
        }
    }
}

extension CPU.Atomic {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: an atomic operation acts on the memory a pointer names; a span has no address that an atomic may use.
    public static func exchange(
        _ pointer: UnsafeMutablePointer<UInt16>,
        _ value: UInt16,
        ordering: Update.Ordering
    ) -> UInt16 {
        switch ordering {
        case .relaxed:
            return unsafe swift_cpu_atomic_exchange_relaxed_u16_v1(pointer, value)

        case .acquiring:
            return unsafe swift_cpu_atomic_exchange_acquire_u16_v1(pointer, value)

        case .releasing:
            return unsafe swift_cpu_atomic_exchange_release_u16_v1(pointer, value)

        case .acquiringAndReleasing:
            return unsafe swift_cpu_atomic_exchange_acq_rel_u16_v1(pointer, value)
        }
    }
}

extension CPU.Atomic {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: an atomic operation acts on the memory a pointer names; a span has no address that an atomic may use.
    public static func exchange(
        _ pointer: UnsafeMutablePointer<UInt32>,
        _ value: UInt32,
        ordering: Update.Ordering
    ) -> UInt32 {
        switch ordering {
        case .relaxed:
            return unsafe swift_cpu_atomic_exchange_relaxed_u32_v1(pointer, value)

        case .acquiring:
            return unsafe swift_cpu_atomic_exchange_acquire_u32_v1(pointer, value)

        case .releasing:
            return unsafe swift_cpu_atomic_exchange_release_u32_v1(pointer, value)

        case .acquiringAndReleasing:
            return unsafe swift_cpu_atomic_exchange_acq_rel_u32_v1(pointer, value)
        }
    }
}

extension CPU.Atomic {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: an atomic operation acts on the memory a pointer names; a span has no address that an atomic may use.
    public static func exchange(
        _ pointer: UnsafeMutablePointer<UInt64>,
        _ value: UInt64,
        ordering: Update.Ordering
    ) -> UInt64 {
        switch ordering {
        case .relaxed:
            return unsafe swift_cpu_atomic_exchange_relaxed_u64_v1(pointer, value)

        case .acquiring:
            return unsafe swift_cpu_atomic_exchange_acquire_u64_v1(pointer, value)

        case .releasing:
            return unsafe swift_cpu_atomic_exchange_release_u64_v1(pointer, value)

        case .acquiringAndReleasing:
            return unsafe swift_cpu_atomic_exchange_acq_rel_u64_v1(pointer, value)
        }
    }
}

extension CPU.Atomic {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: an atomic operation acts on the memory a pointer names; a span has no address that an atomic may use.
    public static func exchange(
        _ pointer: UnsafeMutablePointer<UInt8>,
        expected: UInt8,
        desired: UInt8,
        ordering: Update.Ordering,
        strength: Update.Strength = .strong
    ) -> (exchanged: Bool, original: UInt8) {
        var original = expected
        let exchanged: Bool
        switch (strength, ordering) {
        case (.strong, .relaxed):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_strong_relaxed_u8_v1(pointer, &original, desired)

        case (.strong, .acquiring):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_strong_acquire_u8_v1(pointer, &original, desired)

        case (.strong, .releasing):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_strong_release_u8_v1(pointer, &original, desired)

        case (.strong, .acquiringAndReleasing):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_strong_acq_rel_u8_v1(pointer, &original, desired)

        case (.weak, .relaxed):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_weak_relaxed_u8_v1(pointer, &original, desired)

        case (.weak, .acquiring):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_weak_acquire_u8_v1(pointer, &original, desired)

        case (.weak, .releasing):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_weak_release_u8_v1(pointer, &original, desired)

        case (.weak, .acquiringAndReleasing):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_weak_acq_rel_u8_v1(pointer, &original, desired)
        }
        return (exchanged, original)
    }
}

extension CPU.Atomic {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: an atomic operation acts on the memory a pointer names; a span has no address that an atomic may use.
    public static func exchange(
        _ pointer: UnsafeMutablePointer<UInt16>,
        expected: UInt16,
        desired: UInt16,
        ordering: Update.Ordering,
        strength: Update.Strength = .strong
    ) -> (exchanged: Bool, original: UInt16) {
        var original = expected
        let exchanged: Bool
        switch (strength, ordering) {
        case (.strong, .relaxed):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_strong_relaxed_u16_v1(pointer, &original, desired)

        case (.strong, .acquiring):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_strong_acquire_u16_v1(pointer, &original, desired)

        case (.strong, .releasing):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_strong_release_u16_v1(pointer, &original, desired)

        case (.strong, .acquiringAndReleasing):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_strong_acq_rel_u16_v1(pointer, &original, desired)

        case (.weak, .relaxed):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_weak_relaxed_u16_v1(pointer, &original, desired)

        case (.weak, .acquiring):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_weak_acquire_u16_v1(pointer, &original, desired)

        case (.weak, .releasing):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_weak_release_u16_v1(pointer, &original, desired)

        case (.weak, .acquiringAndReleasing):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_weak_acq_rel_u16_v1(pointer, &original, desired)
        }
        return (exchanged, original)
    }
}

extension CPU.Atomic {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: an atomic operation acts on the memory a pointer names; a span has no address that an atomic may use.
    public static func exchange(
        _ pointer: UnsafeMutablePointer<UInt32>,
        expected: UInt32,
        desired: UInt32,
        ordering: Update.Ordering,
        strength: Update.Strength = .strong
    ) -> (exchanged: Bool, original: UInt32) {
        var original = expected
        let exchanged: Bool
        switch (strength, ordering) {
        case (.strong, .relaxed):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_strong_relaxed_u32_v1(pointer, &original, desired)

        case (.strong, .acquiring):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_strong_acquire_u32_v1(pointer, &original, desired)

        case (.strong, .releasing):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_strong_release_u32_v1(pointer, &original, desired)

        case (.strong, .acquiringAndReleasing):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_strong_acq_rel_u32_v1(pointer, &original, desired)

        case (.weak, .relaxed):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_weak_relaxed_u32_v1(pointer, &original, desired)

        case (.weak, .acquiring):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_weak_acquire_u32_v1(pointer, &original, desired)

        case (.weak, .releasing):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_weak_release_u32_v1(pointer, &original, desired)

        case (.weak, .acquiringAndReleasing):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_weak_acq_rel_u32_v1(pointer, &original, desired)
        }
        return (exchanged, original)
    }
}

extension CPU.Atomic {

    @inline(always)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: an atomic operation acts on the memory a pointer names; a span has no address that an atomic may use.
    public static func exchange(
        _ pointer: UnsafeMutablePointer<UInt64>,
        expected: UInt64,
        desired: UInt64,
        ordering: Update.Ordering,
        strength: Update.Strength = .strong
    ) -> (exchanged: Bool, original: UInt64) {
        var original = expected
        let exchanged: Bool
        switch (strength, ordering) {
        case (.strong, .relaxed):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_strong_relaxed_u64_v1(pointer, &original, desired)

        case (.strong, .acquiring):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_strong_acquire_u64_v1(pointer, &original, desired)

        case (.strong, .releasing):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_strong_release_u64_v1(pointer, &original, desired)

        case (.strong, .acquiringAndReleasing):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_strong_acq_rel_u64_v1(pointer, &original, desired)

        case (.weak, .relaxed):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_weak_relaxed_u64_v1(pointer, &original, desired)

        case (.weak, .acquiring):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_weak_acquire_u64_v1(pointer, &original, desired)

        case (.weak, .releasing):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_weak_release_u64_v1(pointer, &original, desired)

        case (.weak, .acquiringAndReleasing):
            exchanged = unsafe swift_cpu_atomic_compare_exchange_weak_acq_rel_u64_v1(pointer, &original, desired)
        }
        return (exchanged, original)
    }
}
