internal import CPU_Shims

extension CPU.Barrier {

    public struct Hardware: Sendable {
        @usableFromInline
        internal init() {}
    }
}

extension CPU.Barrier.Hardware {

    public func full() {
        swift_cpu_barrier_full_v1()
    }

    public func load() {
        swift_cpu_barrier_load_v1()
    }

    public func store() {
        swift_cpu_barrier_store_v1()
    }
}

extension CPU.Barrier.Hardware: Swift.Equatable {}
extension CPU.Barrier.Hardware: Swift.Hashable {}
