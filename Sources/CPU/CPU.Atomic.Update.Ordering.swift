internal import CPU_Shims

extension CPU.Atomic.Update {

    public enum Ordering: Sendable {

        case relaxed

        case acquiring

        case releasing

        case acquiringAndReleasing
    }
}

extension CPU.Atomic.Update.Ordering {

    var order: swift_cpu_atomic_order {
        switch self {
        case .relaxed: .relaxed
        case .acquiring: .acquire
        case .releasing: .release
        case .acquiringAndReleasing: .acq_rel
        }
    }
}
