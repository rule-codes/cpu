internal import CPU_Shims

extension CPU.Atomic.Store {

    public enum Ordering: Sendable {

        case relaxed

        case releasing
    }
}

extension CPU.Atomic.Store.Ordering {

    var order: swift_cpu_atomic_order {
        switch self {
        case .relaxed: .relaxed
        case .releasing: .release
        }
    }
}
