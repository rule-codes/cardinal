public import Carrier

extension Swift::UnsafeMutableBufferPointer where Element: ~Copyable {

    @inlinable
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the Cardinal-counted form of the standard library's own pointer API; the pointer is its signature.
    public init(
        start: UnsafeMutablePointer<Element>?,
        count: some Carrier::Carrier.`Protocol`<Cardinal>
    ) {
        guard let length = Int(exactly: count.underlying) else {
            preconditionFailure("Count is not representable as Int")
        }
        unsafe self.init(start: start, count: length)
    }

    @inlinable
    public static func allocate(capacity: some Carrier::Carrier.`Protocol`<Cardinal>) -> Self {
        guard let length = Int(exactly: capacity.underlying) else {
            preconditionFailure("Capacity is not representable as Int")
        }
        return Self.allocate(capacity: length)
    }
}
