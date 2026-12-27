#ifndef SWIFT_CPU_ATOMIC_SHIM_H
#define SWIFT_CPU_ATOMIC_SHIM_H

#include <stdatomic.h>
#include <stdint.h>

typedef enum __attribute__((enum_extensibility(closed))) {
    swift_cpu_atomic_order_relaxed,
    swift_cpu_atomic_order_acquire,
    swift_cpu_atomic_order_release,
    swift_cpu_atomic_order_acq_rel
} swift_cpu_atomic_order;

typedef enum __attribute__((enum_extensibility(closed))) {
    swift_cpu_atomic_strength_strong,
    swift_cpu_atomic_strength_weak
} swift_cpu_atomic_strength;

#define SWIFT_CPU_ATOMIC_INLINE static inline __attribute__((always_inline))

#define SWIFT_CPU_ATOMIC_COMPARE_EXCHANGE(strength, p, expected, desired, order) \
    switch (order) { \
    case swift_cpu_atomic_order_relaxed: \
        return atomic_compare_exchange_##strength##_explicit(p, expected, desired, memory_order_relaxed, memory_order_relaxed); \
    case swift_cpu_atomic_order_acquire: \
        return atomic_compare_exchange_##strength##_explicit(p, expected, desired, memory_order_acquire, memory_order_acquire); \
    case swift_cpu_atomic_order_release: \
        return atomic_compare_exchange_##strength##_explicit(p, expected, desired, memory_order_release, memory_order_relaxed); \
    case swift_cpu_atomic_order_acq_rel: \
        break; \
    } \
    return atomic_compare_exchange_##strength##_explicit(p, expected, desired, memory_order_acq_rel, memory_order_acquire)

#define SWIFT_CPU_ATOMIC_WIDTH(name, word) \
SWIFT_CPU_ATOMIC_INLINE word \
swift_cpu_atomic_load_##name##_v1(const word *_Nonnull p, swift_cpu_atomic_order order) { \
    if (order == swift_cpu_atomic_order_relaxed) { \
        return atomic_load_explicit((_Atomic const word *)p, memory_order_relaxed); \
    } \
    return atomic_load_explicit((_Atomic const word *)p, memory_order_acquire); \
} \
SWIFT_CPU_ATOMIC_INLINE void \
swift_cpu_atomic_store_##name##_v1(word *_Nonnull p, word v, swift_cpu_atomic_order order) { \
    if (order == swift_cpu_atomic_order_relaxed) { \
        atomic_store_explicit((_Atomic word *)p, v, memory_order_relaxed); \
    } else { \
        atomic_store_explicit((_Atomic word *)p, v, memory_order_release); \
    } \
} \
SWIFT_CPU_ATOMIC_INLINE word \
swift_cpu_atomic_exchange_##name##_v1(word *_Nonnull p, word v, swift_cpu_atomic_order order) { \
    switch (order) { \
    case swift_cpu_atomic_order_relaxed: \
        return atomic_exchange_explicit((_Atomic word *)p, v, memory_order_relaxed); \
    case swift_cpu_atomic_order_acquire: \
        return atomic_exchange_explicit((_Atomic word *)p, v, memory_order_acquire); \
    case swift_cpu_atomic_order_release: \
        return atomic_exchange_explicit((_Atomic word *)p, v, memory_order_release); \
    case swift_cpu_atomic_order_acq_rel: \
        break; \
    } \
    return atomic_exchange_explicit((_Atomic word *)p, v, memory_order_acq_rel); \
} \
SWIFT_CPU_ATOMIC_INLINE _Bool \
swift_cpu_atomic_compare_exchange_##name##_v1( \
    word *_Nonnull p, word *_Nonnull expected, word desired, \
    swift_cpu_atomic_order order, swift_cpu_atomic_strength strength) { \
    if (strength == swift_cpu_atomic_strength_weak) { \
        SWIFT_CPU_ATOMIC_COMPARE_EXCHANGE(weak, (_Atomic word *)p, expected, desired, order); \
    } \
    SWIFT_CPU_ATOMIC_COMPARE_EXCHANGE(strong, (_Atomic word *)p, expected, desired, order); \
}

SWIFT_CPU_ATOMIC_WIDTH(u8, uint8_t)
SWIFT_CPU_ATOMIC_WIDTH(u16, uint16_t)
SWIFT_CPU_ATOMIC_WIDTH(u32, uint32_t)
SWIFT_CPU_ATOMIC_WIDTH(u64, uint64_t)

#undef SWIFT_CPU_ATOMIC_WIDTH
#undef SWIFT_CPU_ATOMIC_COMPARE_EXCHANGE
#undef SWIFT_CPU_ATOMIC_INLINE

#endif
