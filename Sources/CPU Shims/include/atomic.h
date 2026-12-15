#ifndef SWIFT_CPU_ATOMIC_SHIM_H
#define SWIFT_CPU_ATOMIC_SHIM_H

#include <stdatomic.h>
#include <stdint.h>

static inline uint8_t
swift_cpu_atomic_load_acquire_u8_v1(const uint8_t *_Nonnull p) {
    return atomic_load_explicit(
        (_Atomic const uint8_t *)p, memory_order_acquire);
}

static inline void
swift_cpu_atomic_store_release_u8_v1(uint8_t *_Nonnull p, uint8_t v) {
    atomic_store_explicit(
        (_Atomic uint8_t *)p, v, memory_order_release);
}

static inline uint8_t
swift_cpu_atomic_load_relaxed_u8_v1(const uint8_t *_Nonnull p) {
    return atomic_load_explicit(
        (_Atomic const uint8_t *)p, memory_order_relaxed);
}

static inline void
swift_cpu_atomic_store_relaxed_u8_v1(uint8_t *_Nonnull p, uint8_t v) {
    atomic_store_explicit(
        (_Atomic uint8_t *)p, v, memory_order_relaxed);
}

static inline uint16_t
swift_cpu_atomic_load_acquire_u16_v1(const uint16_t *_Nonnull p) {
    return atomic_load_explicit(
        (_Atomic const uint16_t *)p, memory_order_acquire);
}

static inline void
swift_cpu_atomic_store_release_u16_v1(uint16_t *_Nonnull p, uint16_t v) {
    atomic_store_explicit(
        (_Atomic uint16_t *)p, v, memory_order_release);
}

static inline uint16_t
swift_cpu_atomic_load_relaxed_u16_v1(const uint16_t *_Nonnull p) {
    return atomic_load_explicit(
        (_Atomic const uint16_t *)p, memory_order_relaxed);
}

static inline void
swift_cpu_atomic_store_relaxed_u16_v1(uint16_t *_Nonnull p, uint16_t v) {
    atomic_store_explicit(
        (_Atomic uint16_t *)p, v, memory_order_relaxed);
}

static inline uint32_t
swift_cpu_atomic_load_acquire_u32_v1(const uint32_t *_Nonnull p) {
    return atomic_load_explicit(
        (_Atomic const uint32_t *)p, memory_order_acquire);
}

static inline void
swift_cpu_atomic_store_release_u32_v1(uint32_t *_Nonnull p, uint32_t v) {
    atomic_store_explicit(
        (_Atomic uint32_t *)p, v, memory_order_release);
}

static inline uint32_t
swift_cpu_atomic_load_relaxed_u32_v1(const uint32_t *_Nonnull p) {
    return atomic_load_explicit(
        (_Atomic const uint32_t *)p, memory_order_relaxed);
}

static inline void
swift_cpu_atomic_store_relaxed_u32_v1(uint32_t *_Nonnull p, uint32_t v) {
    atomic_store_explicit(
        (_Atomic uint32_t *)p, v, memory_order_relaxed);
}

static inline uint64_t
swift_cpu_atomic_load_acquire_u64_v1(const uint64_t *_Nonnull p) {
    return atomic_load_explicit(
        (_Atomic const uint64_t *)p, memory_order_acquire);
}

static inline void
swift_cpu_atomic_store_release_u64_v1(uint64_t *_Nonnull p, uint64_t v) {
    atomic_store_explicit(
        (_Atomic uint64_t *)p, v, memory_order_release);
}

static inline uint64_t
swift_cpu_atomic_load_relaxed_u64_v1(const uint64_t *_Nonnull p) {
    return atomic_load_explicit(
        (_Atomic const uint64_t *)p, memory_order_relaxed);
}

static inline void
swift_cpu_atomic_store_relaxed_u64_v1(uint64_t *_Nonnull p, uint64_t v) {
    atomic_store_explicit(
        (_Atomic uint64_t *)p, v, memory_order_relaxed);
}

static inline uint8_t
swift_cpu_atomic_exchange_relaxed_u8_v1(uint8_t *_Nonnull p, uint8_t v) {
    return atomic_exchange_explicit(
        (_Atomic uint8_t *)p, v, memory_order_relaxed);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_strong_relaxed_u8_v1(
    uint8_t *_Nonnull p, uint8_t *_Nonnull expected, uint8_t desired) {
    return atomic_compare_exchange_strong_explicit(
        (_Atomic uint8_t *)p, expected, desired, memory_order_relaxed, memory_order_relaxed);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_weak_relaxed_u8_v1(
    uint8_t *_Nonnull p, uint8_t *_Nonnull expected, uint8_t desired) {
    return atomic_compare_exchange_weak_explicit(
        (_Atomic uint8_t *)p, expected, desired, memory_order_relaxed, memory_order_relaxed);
}

static inline uint8_t
swift_cpu_atomic_exchange_acquire_u8_v1(uint8_t *_Nonnull p, uint8_t v) {
    return atomic_exchange_explicit(
        (_Atomic uint8_t *)p, v, memory_order_acquire);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_strong_acquire_u8_v1(
    uint8_t *_Nonnull p, uint8_t *_Nonnull expected, uint8_t desired) {
    return atomic_compare_exchange_strong_explicit(
        (_Atomic uint8_t *)p, expected, desired, memory_order_acquire, memory_order_acquire);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_weak_acquire_u8_v1(
    uint8_t *_Nonnull p, uint8_t *_Nonnull expected, uint8_t desired) {
    return atomic_compare_exchange_weak_explicit(
        (_Atomic uint8_t *)p, expected, desired, memory_order_acquire, memory_order_acquire);
}

static inline uint8_t
swift_cpu_atomic_exchange_release_u8_v1(uint8_t *_Nonnull p, uint8_t v) {
    return atomic_exchange_explicit(
        (_Atomic uint8_t *)p, v, memory_order_release);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_strong_release_u8_v1(
    uint8_t *_Nonnull p, uint8_t *_Nonnull expected, uint8_t desired) {
    return atomic_compare_exchange_strong_explicit(
        (_Atomic uint8_t *)p, expected, desired, memory_order_release, memory_order_relaxed);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_weak_release_u8_v1(
    uint8_t *_Nonnull p, uint8_t *_Nonnull expected, uint8_t desired) {
    return atomic_compare_exchange_weak_explicit(
        (_Atomic uint8_t *)p, expected, desired, memory_order_release, memory_order_relaxed);
}

static inline uint8_t
swift_cpu_atomic_exchange_acq_rel_u8_v1(uint8_t *_Nonnull p, uint8_t v) {
    return atomic_exchange_explicit(
        (_Atomic uint8_t *)p, v, memory_order_acq_rel);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_strong_acq_rel_u8_v1(
    uint8_t *_Nonnull p, uint8_t *_Nonnull expected, uint8_t desired) {
    return atomic_compare_exchange_strong_explicit(
        (_Atomic uint8_t *)p, expected, desired, memory_order_acq_rel, memory_order_acquire);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_weak_acq_rel_u8_v1(
    uint8_t *_Nonnull p, uint8_t *_Nonnull expected, uint8_t desired) {
    return atomic_compare_exchange_weak_explicit(
        (_Atomic uint8_t *)p, expected, desired, memory_order_acq_rel, memory_order_acquire);
}

static inline uint16_t
swift_cpu_atomic_exchange_relaxed_u16_v1(uint16_t *_Nonnull p, uint16_t v) {
    return atomic_exchange_explicit(
        (_Atomic uint16_t *)p, v, memory_order_relaxed);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_strong_relaxed_u16_v1(
    uint16_t *_Nonnull p, uint16_t *_Nonnull expected, uint16_t desired) {
    return atomic_compare_exchange_strong_explicit(
        (_Atomic uint16_t *)p, expected, desired, memory_order_relaxed, memory_order_relaxed);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_weak_relaxed_u16_v1(
    uint16_t *_Nonnull p, uint16_t *_Nonnull expected, uint16_t desired) {
    return atomic_compare_exchange_weak_explicit(
        (_Atomic uint16_t *)p, expected, desired, memory_order_relaxed, memory_order_relaxed);
}

static inline uint16_t
swift_cpu_atomic_exchange_acquire_u16_v1(uint16_t *_Nonnull p, uint16_t v) {
    return atomic_exchange_explicit(
        (_Atomic uint16_t *)p, v, memory_order_acquire);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_strong_acquire_u16_v1(
    uint16_t *_Nonnull p, uint16_t *_Nonnull expected, uint16_t desired) {
    return atomic_compare_exchange_strong_explicit(
        (_Atomic uint16_t *)p, expected, desired, memory_order_acquire, memory_order_acquire);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_weak_acquire_u16_v1(
    uint16_t *_Nonnull p, uint16_t *_Nonnull expected, uint16_t desired) {
    return atomic_compare_exchange_weak_explicit(
        (_Atomic uint16_t *)p, expected, desired, memory_order_acquire, memory_order_acquire);
}

static inline uint16_t
swift_cpu_atomic_exchange_release_u16_v1(uint16_t *_Nonnull p, uint16_t v) {
    return atomic_exchange_explicit(
        (_Atomic uint16_t *)p, v, memory_order_release);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_strong_release_u16_v1(
    uint16_t *_Nonnull p, uint16_t *_Nonnull expected, uint16_t desired) {
    return atomic_compare_exchange_strong_explicit(
        (_Atomic uint16_t *)p, expected, desired, memory_order_release, memory_order_relaxed);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_weak_release_u16_v1(
    uint16_t *_Nonnull p, uint16_t *_Nonnull expected, uint16_t desired) {
    return atomic_compare_exchange_weak_explicit(
        (_Atomic uint16_t *)p, expected, desired, memory_order_release, memory_order_relaxed);
}

static inline uint16_t
swift_cpu_atomic_exchange_acq_rel_u16_v1(uint16_t *_Nonnull p, uint16_t v) {
    return atomic_exchange_explicit(
        (_Atomic uint16_t *)p, v, memory_order_acq_rel);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_strong_acq_rel_u16_v1(
    uint16_t *_Nonnull p, uint16_t *_Nonnull expected, uint16_t desired) {
    return atomic_compare_exchange_strong_explicit(
        (_Atomic uint16_t *)p, expected, desired, memory_order_acq_rel, memory_order_acquire);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_weak_acq_rel_u16_v1(
    uint16_t *_Nonnull p, uint16_t *_Nonnull expected, uint16_t desired) {
    return atomic_compare_exchange_weak_explicit(
        (_Atomic uint16_t *)p, expected, desired, memory_order_acq_rel, memory_order_acquire);
}

static inline uint32_t
swift_cpu_atomic_exchange_relaxed_u32_v1(uint32_t *_Nonnull p, uint32_t v) {
    return atomic_exchange_explicit(
        (_Atomic uint32_t *)p, v, memory_order_relaxed);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_strong_relaxed_u32_v1(
    uint32_t *_Nonnull p, uint32_t *_Nonnull expected, uint32_t desired) {
    return atomic_compare_exchange_strong_explicit(
        (_Atomic uint32_t *)p, expected, desired, memory_order_relaxed, memory_order_relaxed);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_weak_relaxed_u32_v1(
    uint32_t *_Nonnull p, uint32_t *_Nonnull expected, uint32_t desired) {
    return atomic_compare_exchange_weak_explicit(
        (_Atomic uint32_t *)p, expected, desired, memory_order_relaxed, memory_order_relaxed);
}

static inline uint32_t
swift_cpu_atomic_exchange_acquire_u32_v1(uint32_t *_Nonnull p, uint32_t v) {
    return atomic_exchange_explicit(
        (_Atomic uint32_t *)p, v, memory_order_acquire);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_strong_acquire_u32_v1(
    uint32_t *_Nonnull p, uint32_t *_Nonnull expected, uint32_t desired) {
    return atomic_compare_exchange_strong_explicit(
        (_Atomic uint32_t *)p, expected, desired, memory_order_acquire, memory_order_acquire);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_weak_acquire_u32_v1(
    uint32_t *_Nonnull p, uint32_t *_Nonnull expected, uint32_t desired) {
    return atomic_compare_exchange_weak_explicit(
        (_Atomic uint32_t *)p, expected, desired, memory_order_acquire, memory_order_acquire);
}

static inline uint32_t
swift_cpu_atomic_exchange_release_u32_v1(uint32_t *_Nonnull p, uint32_t v) {
    return atomic_exchange_explicit(
        (_Atomic uint32_t *)p, v, memory_order_release);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_strong_release_u32_v1(
    uint32_t *_Nonnull p, uint32_t *_Nonnull expected, uint32_t desired) {
    return atomic_compare_exchange_strong_explicit(
        (_Atomic uint32_t *)p, expected, desired, memory_order_release, memory_order_relaxed);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_weak_release_u32_v1(
    uint32_t *_Nonnull p, uint32_t *_Nonnull expected, uint32_t desired) {
    return atomic_compare_exchange_weak_explicit(
        (_Atomic uint32_t *)p, expected, desired, memory_order_release, memory_order_relaxed);
}

static inline uint32_t
swift_cpu_atomic_exchange_acq_rel_u32_v1(uint32_t *_Nonnull p, uint32_t v) {
    return atomic_exchange_explicit(
        (_Atomic uint32_t *)p, v, memory_order_acq_rel);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_strong_acq_rel_u32_v1(
    uint32_t *_Nonnull p, uint32_t *_Nonnull expected, uint32_t desired) {
    return atomic_compare_exchange_strong_explicit(
        (_Atomic uint32_t *)p, expected, desired, memory_order_acq_rel, memory_order_acquire);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_weak_acq_rel_u32_v1(
    uint32_t *_Nonnull p, uint32_t *_Nonnull expected, uint32_t desired) {
    return atomic_compare_exchange_weak_explicit(
        (_Atomic uint32_t *)p, expected, desired, memory_order_acq_rel, memory_order_acquire);
}

static inline uint64_t
swift_cpu_atomic_exchange_relaxed_u64_v1(uint64_t *_Nonnull p, uint64_t v) {
    return atomic_exchange_explicit(
        (_Atomic uint64_t *)p, v, memory_order_relaxed);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_strong_relaxed_u64_v1(
    uint64_t *_Nonnull p, uint64_t *_Nonnull expected, uint64_t desired) {
    return atomic_compare_exchange_strong_explicit(
        (_Atomic uint64_t *)p, expected, desired, memory_order_relaxed, memory_order_relaxed);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_weak_relaxed_u64_v1(
    uint64_t *_Nonnull p, uint64_t *_Nonnull expected, uint64_t desired) {
    return atomic_compare_exchange_weak_explicit(
        (_Atomic uint64_t *)p, expected, desired, memory_order_relaxed, memory_order_relaxed);
}

static inline uint64_t
swift_cpu_atomic_exchange_acquire_u64_v1(uint64_t *_Nonnull p, uint64_t v) {
    return atomic_exchange_explicit(
        (_Atomic uint64_t *)p, v, memory_order_acquire);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_strong_acquire_u64_v1(
    uint64_t *_Nonnull p, uint64_t *_Nonnull expected, uint64_t desired) {
    return atomic_compare_exchange_strong_explicit(
        (_Atomic uint64_t *)p, expected, desired, memory_order_acquire, memory_order_acquire);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_weak_acquire_u64_v1(
    uint64_t *_Nonnull p, uint64_t *_Nonnull expected, uint64_t desired) {
    return atomic_compare_exchange_weak_explicit(
        (_Atomic uint64_t *)p, expected, desired, memory_order_acquire, memory_order_acquire);
}

static inline uint64_t
swift_cpu_atomic_exchange_release_u64_v1(uint64_t *_Nonnull p, uint64_t v) {
    return atomic_exchange_explicit(
        (_Atomic uint64_t *)p, v, memory_order_release);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_strong_release_u64_v1(
    uint64_t *_Nonnull p, uint64_t *_Nonnull expected, uint64_t desired) {
    return atomic_compare_exchange_strong_explicit(
        (_Atomic uint64_t *)p, expected, desired, memory_order_release, memory_order_relaxed);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_weak_release_u64_v1(
    uint64_t *_Nonnull p, uint64_t *_Nonnull expected, uint64_t desired) {
    return atomic_compare_exchange_weak_explicit(
        (_Atomic uint64_t *)p, expected, desired, memory_order_release, memory_order_relaxed);
}

static inline uint64_t
swift_cpu_atomic_exchange_acq_rel_u64_v1(uint64_t *_Nonnull p, uint64_t v) {
    return atomic_exchange_explicit(
        (_Atomic uint64_t *)p, v, memory_order_acq_rel);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_strong_acq_rel_u64_v1(
    uint64_t *_Nonnull p, uint64_t *_Nonnull expected, uint64_t desired) {
    return atomic_compare_exchange_strong_explicit(
        (_Atomic uint64_t *)p, expected, desired, memory_order_acq_rel, memory_order_acquire);
}

static inline _Bool
swift_cpu_atomic_compare_exchange_weak_acq_rel_u64_v1(
    uint64_t *_Nonnull p, uint64_t *_Nonnull expected, uint64_t desired) {
    return atomic_compare_exchange_weak_explicit(
        (_Atomic uint64_t *)p, expected, desired, memory_order_acq_rel, memory_order_acquire);
}

#endif
