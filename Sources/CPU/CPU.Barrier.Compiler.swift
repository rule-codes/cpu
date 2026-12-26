internal import CPU_Shims

extension CPU.Barrier {

    public struct Compiler: Sendable {
        @usableFromInline
        internal init() {}
    }
}

extension CPU.Barrier.Compiler {

    public func callAsFunction() {
        swift_cpu_barrier_compiler_v1()
    }
}

extension CPU.Barrier.Compiler: Swift.Equatable {}
extension CPU.Barrier.Compiler: Swift.Hashable {}
