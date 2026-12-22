public import Carrier

extension Swift::Span where Element: ~Copyable {

    @unsafe
    @_lifetime(borrow start)
    @inlinable
    public init(
        _unsafeStart start: UnsafePointer<Element>,
        count: some Carrier::Carrier.`Protocol`<Cardinal>
    ) {
        let length = Int(trapping: count.underlying, "Count is not representable as Int")
        unsafe self.init(
            _unsafeStart: start,
            count: length
        )
    }

    @inlinable
    @_lifetime(copy self)
    public func extracting(first maxLength: some Carrier::Carrier.`Protocol`<Cardinal>) -> Self {
        let length = Int(clamping: maxLength.underlying)
        return self.extracting(first: length)
    }

    @inlinable
    @_lifetime(copy self)
    public func extracting(droppingFirst k: some Carrier::Carrier.`Protocol`<Cardinal>) -> Self {
        let length = Int(clamping: k.underlying)
        return self.extracting(droppingFirst: length)
    }

    @inlinable
    @_lifetime(copy self)
    public func extracting(last maxLength: some Carrier::Carrier.`Protocol`<Cardinal>) -> Self {
        let length = Int(clamping: maxLength.underlying)
        return self.extracting(last: length)
    }

    @inlinable
    @_lifetime(copy self)
    public func extracting(droppingLast k: some Carrier::Carrier.`Protocol`<Cardinal>) -> Self {
        let length = Int(clamping: k.underlying)
        return self.extracting(droppingLast: length)
    }
}
