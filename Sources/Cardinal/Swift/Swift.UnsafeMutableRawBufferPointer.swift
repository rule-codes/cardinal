public import Carrier

extension Swift::UnsafeMutableRawBufferPointer {

    @inlinable
    @unsafe
    public init(start: UnsafeMutableRawPointer?, count: some Carrier::Carrier.`Protocol`<Cardinal>) {
        let length = Int(trapping: count.underlying, "Count is not representable as Int")
        unsafe self.init(start: start, count: length)
    }

    @inlinable
    @unsafe
    public static func allocate(
        byteCount: some Carrier::Carrier.`Protocol`<Cardinal>,
        alignment: some Carrier::Carrier.`Protocol`<Cardinal>
    ) -> UnsafeMutableRawBufferPointer {
        let length = Int(trapping: byteCount.underlying, "Byte count is not representable as Int")
        let byteAlignment = Int(trapping: alignment.underlying, "Alignment is not representable as Int")
        return Self.allocate(
            byteCount: length,
            alignment: byteAlignment
        )
    }
}
