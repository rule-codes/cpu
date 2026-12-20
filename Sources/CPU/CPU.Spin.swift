internal import CPU_Shims

extension CPU {

    public enum Spin {}
}

extension CPU.Spin {

    public static func hint() {
        swift_cpu_spin_hint_v1()
    }
}
