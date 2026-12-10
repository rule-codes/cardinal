public import Carrier

extension Swift::UnsafeMutableRawBufferPointer {

    @inlinable
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the Cardinal-counted form of the standard library's own pointer API; the pointer is its signature.
    public init(start: UnsafeMutableRawPointer?, count: some Carrier::Carrier.`Protocol`<Cardinal>) {
        guard let length = Int(exactly: count.underlying) else {
            preconditionFailure("Count is not representable as Int")
        }
        unsafe self.init(start: start, count: length)
    }

    @inlinable
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the Cardinal-counted form of the standard library's own pointer API; the pointer is its signature.
    public static func allocate(
        byteCount: some Carrier::Carrier.`Protocol`<Cardinal>,
        alignment: some Carrier::Carrier.`Protocol`<Cardinal>
    ) -> UnsafeMutableRawBufferPointer {
        guard let length = Int(exactly: byteCount.underlying) else {
            preconditionFailure("Byte count is not representable as Int")
        }
        guard let byteAlignment = Int(exactly: alignment.underlying) else {
            preconditionFailure("Alignment is not representable as Int")
        }
        return Self.allocate(
            byteCount: length,
            alignment: byteAlignment
        )
    }
}
