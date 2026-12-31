#ifndef SWIFT_CPU_SECRET_SHIM_H
#define SWIFT_CPU_SECRET_SHIM_H

#include <stdint.h>

#if (defined(__clang__) || defined(__GNUC__)) && defined(__LP64__) && (defined(__x86_64__) || defined(__aarch64__))
    #if defined(__ELF__)
        #define SWIFT_CPU_SECRET_SECTION ".pushsection .rule.secret,\"e\"\n"
    #elif defined(__APPLE__)
        #define SWIFT_CPU_SECRET_SECTION ".pushsection __DWARF,__rule_secret,regular,debug\n"
    #endif
#endif

#if defined(SWIFT_CPU_SECRET_SECTION)
    #define SWIFT_CPU_SECRET_RECORD(kind) "771:\n" SWIFT_CPU_SECRET_SECTION ".quad 771b\n.asciz \"" kind " %0\"\n.popsection"
    #define SWIFT_CPU_SECRET_WORD(kind, word) __asm__ __volatile__(SWIFT_CPU_SECRET_RECORD(kind) : "+r"(word))
    #define SWIFT_CPU_SECRET_BYTES(kind, bytes) __asm__ __volatile__(SWIFT_CPU_SECRET_RECORD(kind) : : "r"(bytes) : "memory")
#else
    #define SWIFT_CPU_SECRET_WORD(kind, word) (void)(word)
    #define SWIFT_CPU_SECRET_BYTES(kind, bytes) (void)(bytes)
#endif

#if defined(SWIFT_CPU_SECRET_VALGRIND)
    #include <valgrind/memcheck.h>
    #define SWIFT_CPU_SECRET_UNDEFINE(start, count) \
        do { \
            (void)VALGRIND_MAKE_MEM_UNDEFINED(start, count); \
            (void)VALGRIND_CHECK_MEM_IS_DEFINED(start, count); \
        } while (0)
    #define SWIFT_CPU_SECRET_DEFINE(start, count) \
        do { \
            (void)VALGRIND_CHECK_MEM_IS_DEFINED(start, count); \
            (void)VALGRIND_MAKE_MEM_DEFINED(start, count); \
        } while (0)
#else
    #define SWIFT_CPU_SECRET_UNDEFINE(start, count) (void)(count)
    #define SWIFT_CPU_SECRET_DEFINE(start, count) (void)(count)
#endif

static inline __attribute__((always_inline)) uint64_t swift_cpu_secret_mark_word_v1(uint64_t word) {
    SWIFT_CPU_SECRET_UNDEFINE(&word, sizeof(word));
    SWIFT_CPU_SECRET_WORD("mark-word", word);
    return word;
}

static inline __attribute__((always_inline)) uint64_t swift_cpu_secret_release_word_v1(uint64_t word) {
    SWIFT_CPU_SECRET_DEFINE(&word, sizeof(word));
    SWIFT_CPU_SECRET_WORD("release-word", word);
    return word;
}

static inline __attribute__((always_inline)) void swift_cpu_secret_mark_bytes_v2(const void* bytes, uint64_t count) {
    SWIFT_CPU_SECRET_UNDEFINE(bytes, count);
    SWIFT_CPU_SECRET_BYTES("mark-bytes", bytes);
}

static inline __attribute__((always_inline)) void swift_cpu_secret_release_bytes_v2(const void* bytes, uint64_t count) {
    SWIFT_CPU_SECRET_DEFINE(bytes, count);
    SWIFT_CPU_SECRET_BYTES("release-bytes", bytes);
}

#endif
