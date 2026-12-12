#if BinarySerializer
    public import Binary
    public import CPU
    extension CPU.Timestamp: Binary.Serializable {}
#endif
