#ifndef SWIFT_CPU_WIPE_SHIM_H
#define SWIFT_CPU_WIPE_SHIM_H

void swift_cpu_secret_wipe_v1(void* bytes, unsigned long long count);

// A wipe of a variable leaves the copies the compiler made of it. This one reaches them: it writes zeros over `count` bytes
// of the stack below the caller, where the calls it made before have left their frames, and on x86 and arm64 clears the
// registers a call may use. The work stands in a function that is never inlined and returns before it. The stack must have
// that much room left.
void swift_cpu_secret_wipe_stack_v1(unsigned long long count);

#endif
