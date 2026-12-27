public import Carrier

extension Swift::OutputSpan where Element: ~Copyable {

    @unsafe
    @inlinable
    @_lifetime(borrow buffer)
    public init(
        buffer: UnsafeMutableBufferPointer<Element>,
        initializedCount: some Carrier::Carrier.`Protocol`<Cardinal>
    ) {
        let length = Int(trapping: initializedCount.underlying, "Initialized count is not representable as Int")
        unsafe self.init(
            buffer: buffer,
            initializedCount: length
        )
    }

    @inlinable
    @_lifetime(self: copy self)
    public mutating func removeLast(_ k: some Carrier::Carrier.`Protocol`<Cardinal>) throws(Cardinal.Error) {
        guard let length = Int(exactly: k.underlying), length <= count else { throw .underflow }
        removeLast(length)
    }
}

extension Swift::OutputSpan {

    @inlinable
    @_lifetime(self: copy self)
    public mutating func append(
        repeating repeatedValue: Element,
        count: some Carrier::Carrier.`Protocol`<Cardinal>
    ) throws(Cardinal.Error) {
        guard let length = Int(exactly: count.underlying), length <= freeCapacity else { throw .overflow }
        append(repeating: repeatedValue, count: length)
    }
}
