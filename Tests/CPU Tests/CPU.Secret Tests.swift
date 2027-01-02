import CPU
import Standard_Library_Extensions_Test_Support
import Testing

#if canImport(Darwin)
    import Darwin
#elseif canImport(Glibc)
    import Glibc
#endif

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

    @Test
    func `marking or releasing a value in place leaves it as it is`() {
        var key: InlineArray<32, UInt8> = InlineArray { UInt8($0) }
        CPU.Secret.mark(&key)
        CPU.Secret.release(&key)
        for index in key.indices { #expect(key[index] == UInt8(index)) }
    }

    @Test(arguments: [0, 1, UInt128(1) << 64, UInt128(1) << 127, UInt128.max])
    func `marking or releasing a word wider than a register keeps its high half`(word: UInt128) {
        #expect(CPU.Secret.mark(word) == word)
        #expect(CPU.Secret.release(word) == word)
    }
}

extension `CPU.Secret Tests`.Unit {
    @Test
    func `wiping bytes leaves zeros`() {
        var key: [UInt8] = [1, 2, 3, 4]
        var span = key.mutableSpan
        var bytes = span.mutableBytes
        CPU.Secret.wipe(&bytes)
        #expect(key == [0, 0, 0, 0])
    }

    @Test
    func `wiping a value or an array leaves zeros`() {
        var word = UInt64.max
        CPU.Secret.wipe(&word)
        #expect(word == 0)
        var words: [UInt32] = [1, 2]
        CPU.Secret.wipe(&words)
        #expect(words == [0, 0])
        var none: [UInt8] = []
        CPU.Secret.wipe(&none)
        #expect(none.isEmpty)
    }

    @Test
    func `a held value or buffer reads as it was given`() {
        #expect(CPU.Secret.Held(UInt64.max).value == UInt64.max)
        #expect(CPU.Secret.Buffer<UInt8>(copying: [1, 2, 3]).elements == [1, 2, 3])
        #expect(CPU.Secret.Buffer<UInt8>(copying: []).elements.isEmpty)
    }

    #if canImport(Glibc)
        @Test
        func `a wipe of the stack leaves nothing of an earlier call`() {
            #expect(Self.words(after: { Self.fill() }) >= 1024)
            #expect(
                Self.words(after: {
                    Self.fill()
                    CPU.Secret.wipe(stack: 1 << 16)
                }) == 0
            )
        }

        static let pattern: UInt64 = 0x5ec2_e75e_c2e7_5ec2

        @inline(never)
        static func fill() {
            var words = InlineArray<4096, UInt64>(repeating: pattern)
            CPU.Secret.mark(&words)
        }

        static func words(after work: @escaping () -> Void) -> Int {
            let size = 1 << 20
            let stack = UnsafeMutableRawBufferPointer.allocate(byteCount: size, alignment: 1 << 14)
            defer { unsafe stack.deallocate() }
            unsafe stack.initializeMemory(as: UInt8.self, repeating: 0)
            let attributes = UnsafeMutablePointer<pthread_attr_t>.allocate(capacity: 1)
            unsafe pthread_attr_init(attributes)
            defer {
                unsafe pthread_attr_destroy(attributes)
                unsafe attributes.deallocate()
            }
            guard unsafe pthread_attr_setstack(attributes, stack.baseAddress!, size) == 0 else { return -1 }
            var thread = pthread_t()
            let held = unsafe Unmanaged.passRetained(Work(run: work))
            let created = unsafe pthread_create(
                &thread,
                attributes,
                { argument in
                    unsafe Unmanaged<Work>.fromOpaque(argument!).takeRetainedValue().run()
                    return nil
                },
                held.toOpaque()
            )
            guard created == 0 else { return -1 }
            pthread_join(thread, nil)
            return unsafe stack.bindMemory(to: UInt64.self).count { word in word == pattern }
        }

        final class Work {
            let run: () -> Void

            init(run: @escaping () -> Void) { self.run = run }
        }
    #endif

    #if canImport(Darwin) || canImport(Glibc)
        @Test(.hang)
        func `a wipe writes memory that nothing reads again`() async {
            await #expect(processExitsWith: .failure) {
                let length = Int(getpagesize())
                guard let page = unsafe mmap(nil, length, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0),
                    unsafe page != MAP_FAILED,
                    unsafe mprotect(page, length, PROT_READ) == 0
                else { return }
                var bytes = unsafe MutableRawSpan(_unsafeStart: page, byteCount: 32)
                CPU.Secret.wipe(&bytes)
                _ = unsafe munmap(page, length)
            }
        }
    #endif
}
