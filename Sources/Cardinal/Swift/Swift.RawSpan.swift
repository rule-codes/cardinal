public import Carrier

extension Swift::RawSpan {

    @unsafe
    @_lifetime(borrow pointer)
    @inlinable
    public init(
        _unsafeStart pointer: UnsafeRawPointer,
        byteCount: some Carrier::Carrier.`Protocol`<Cardinal>
    ) {
        let length = Int(trapping: byteCount.underlying, "Byte count is not representable as Int")
        unsafe self.init(
            _unsafeStart: pointer,
            byteCount: length
        )
    }
}
