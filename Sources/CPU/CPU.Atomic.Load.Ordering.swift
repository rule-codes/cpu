internal import CPU_Shims

extension CPU.Atomic.Load {

    public enum Ordering: Sendable {

        case relaxed

        case acquiring
    }
}

extension CPU.Atomic.Load.Ordering {

    var order: swift_cpu_atomic_order {
        switch self {
        case .relaxed: .relaxed
        case .acquiring: .acquire
        }
    }
}
