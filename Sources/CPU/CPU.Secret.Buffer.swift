extension CPU.Secret {

    @safe public final class Buffer<Element: BitwiseCopyable & Sendable>: Sendable {
        // SAFETY: allocated and filled by `init`, read only until `deinit`, which runs once no other reference is left
        @usableFromInline
        nonisolated(unsafe) internal let storage: UnsafeMutableBufferPointer<Element>

        @inlinable
        public init(copying elements: [Element]) {
            unsafe storage = .allocate(capacity: elements.count)
            _ = unsafe storage.initialize(from: elements)
        }

        deinit {
            var bytes = unsafe MutableRawSpan(_unsafeBytes: UnsafeMutableRawBufferPointer(storage))
            CPU.Secret.wipe(&bytes)
            unsafe storage.deallocate()
        }
    }
}

extension CPU.Secret.Buffer {

    @inlinable
    public var elements: [Element] { unsafe Array(storage) }
}
