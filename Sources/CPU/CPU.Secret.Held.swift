extension CPU.Secret {

    @safe public final class Held<Value: BitwiseCopyable & Sendable>: Sendable {
        // SAFETY: written only by `init` and by `deinit`, which runs once no other reference is left
        nonisolated(unsafe) private var storage: Value

        public init(_ value: Value) {
            unsafe storage = value
        }

        deinit {
            unsafe CPU.Secret.wipe(&storage)
        }
    }
}

extension CPU.Secret.Held {

    public var value: Value { unsafe storage }
}
