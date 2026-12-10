public import Carrier

extension Swift::MutableRawSpan {

    @unsafe
    @_lifetime(borrow pointer)
    @inlinable
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the Cardinal-counted form of the standard library's own pointer API; the pointer is its signature.
    public init(
        _unsafeStart pointer: UnsafeMutableRawPointer,
        byteCount: some Carrier::Carrier.`Protocol`<Cardinal>
    ) {
        guard let length = Int(exactly: byteCount.underlying) else {
            preconditionFailure("Byte count is not representable as Int")
        }
        unsafe self.init(
            _unsafeStart: pointer,
            byteCount: length
        )
    }
}
