public import Carrier

extension Swift::OutputSpan where Element: ~Copyable {

    @unsafe
    @inlinable
    @_lifetime(borrow buffer)
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the Cardinal-counted form of the standard library's own pointer API; the pointer is its signature.
    public init(
        buffer: UnsafeMutableBufferPointer<Element>,
        initializedCount: some Carrier::Carrier.`Protocol`<Cardinal>
    ) {
        guard let length = Int(exactly: initializedCount.underlying) else {
            preconditionFailure("Initialized count is not representable as Int")
        }
        unsafe self.init(
            buffer: buffer,
            initializedCount: length
        )
    }

    @inlinable
    @_lifetime(self: copy self)
    // swift-linter:disable:next compound identifier
    // REASON: overload of Swift.OutputSpan.removeLast(_:) that takes a Cardinal carrier; the name is the standard library's.
    public mutating func removeLast(_ k: some Carrier::Carrier.`Protocol`<Cardinal>) {
        guard let length = Int(exactly: k.underlying) else {
            preconditionFailure("Count is not representable as Int")
        }
        removeLast(length)
    }
}

extension Swift::OutputSpan {

    @inlinable
    @_lifetime(self: copy self)
    public mutating func append(
        repeating repeatedValue: Element,
        count: some Carrier::Carrier.`Protocol`<Cardinal>
    ) {
        guard let length = Int(exactly: count.underlying) else {
            preconditionFailure("Count is not representable as Int")
        }
        append(repeating: repeatedValue, count: length)
    }
}
