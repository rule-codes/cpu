internal import CPU_Shims

extension CPU.Atomic.Update {

    public enum Strength: Sendable {

        case strong

        case weak
    }
}

extension CPU.Atomic.Update.Strength {

    var strength: swift_cpu_atomic_strength {
        switch self {
        case .strong: .strong
        case .weak: .weak
        }
    }
}
