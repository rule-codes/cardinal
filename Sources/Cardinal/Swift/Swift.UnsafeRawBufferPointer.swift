public import Carrier

extension Swift::UnsafeRawBufferPointer {

    @inlinable
    @unsafe
    public init(start: UnsafeRawPointer?, count: some Carrier::Carrier.`Protocol`<Cardinal>) {
        guard let length = Int(exactly: count.underlying) else {
            preconditionFailure("Count is not representable as Int")
        }
        unsafe self.init(start: start, count: length)
    }
}
