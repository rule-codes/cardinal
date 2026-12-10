public import Carrier

extension Swift::UnsafeBufferPointer where Element: ~Copyable {

    @inlinable
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the Cardinal-counted form of the standard library's own pointer API; the pointer is its signature.
    public init(start: UnsafePointer<Element>?, count: some Carrier::Carrier.`Protocol`<Cardinal>) {
        guard let length = Int(exactly: count.underlying) else {
            preconditionFailure("Count is not representable as Int")
        }
        unsafe self.init(start: start, count: length)
    }
}
