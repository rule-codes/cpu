internal import CPU_Shims

extension CPU.Timestamp {

    public struct Read: Sendable {
        @usableFromInline
        internal init() {}
    }
}

extension CPU.Timestamp.Read {

    public func callAsFunction() -> CPU.Timestamp {
        .init(swift_cpu_timestamp_read_v1())
    }
}

extension CPU.Timestamp.Read: Swift.Equatable {}
extension CPU.Timestamp.Read: Swift.Hashable {}
