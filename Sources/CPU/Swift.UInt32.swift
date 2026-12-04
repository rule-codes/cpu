extension Swift.UInt32 {

    @inlinable
    public init(_ checksum: CPU.Integrity.Cyclic.Checksum) {
        self = checksum.rawValue
    }
}
