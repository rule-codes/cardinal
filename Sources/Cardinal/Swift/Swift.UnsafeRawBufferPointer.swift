public import Carrier

extension Swift::UnsafeRawBufferPointer {

    @inlinable
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the Cardinal-counted form of the standard library's own pointer API; the pointer is its signature.
    public init(start: UnsafeRawPointer?, count: some Carrier::Carrier.`Protocol`<Cardinal>) {
        guard let length = Int(exactly: count.underlying) else {
            preconditionFailure("Count is not representable as Int")
        }
        unsafe self.init(start: start, count: length)
    }
}
