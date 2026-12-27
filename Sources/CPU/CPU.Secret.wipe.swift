public import CPU_Shims

extension CPU.Secret {

    @inlinable
    public static func wipe(_ bytes: inout MutableRawSpan) {
        bytes.withUnsafeMutableBytes { buffer in
            if let start = buffer.baseAddress {
                unsafe swift_cpu_secret_wipe_v1(start, UInt64(buffer.count))
            }
        }
    }

    @inlinable
    public static func wipe<Value: BitwiseCopyable>(_ value: inout Value) {
        withUnsafeMutableBytes(of: &value) { buffer in
            if let start = buffer.baseAddress {
                unsafe swift_cpu_secret_wipe_v1(start, UInt64(buffer.count))
            }
        }
    }

    @inlinable
    public static func wipe<Element: BitwiseCopyable>(_ elements: inout [Element]) {
        elements.withUnsafeMutableBytes { buffer in
            if let start = buffer.baseAddress {
                unsafe swift_cpu_secret_wipe_v1(start, UInt64(buffer.count))
            }
        }
    }
}
