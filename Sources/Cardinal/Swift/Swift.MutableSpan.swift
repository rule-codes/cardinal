public import Carrier

extension Swift::MutableSpan where Element: ~Copyable {

    @unsafe
    @_lifetime(borrow start)
    @inlinable
    public init(
        _unsafeStart start: UnsafeMutablePointer<Element>,
        count: some Carrier::Carrier.`Protocol`<Cardinal>
    ) {
        let length = Int(trapping: count.underlying, "Count is not representable as Int")
        unsafe self.init(
            _unsafeStart: start,
            count: length
        )
    }

    @inlinable
    @_lifetime(&self)
    public mutating func extracting(
        first maxLength: some Carrier::Carrier.`Protocol`<Cardinal>
    ) -> Self {
        let length = Int(trapping: maxLength.underlying, "Length is not representable as Int")
        return self._mutatingExtracting(first: length)
    }

    @inlinable
    @_lifetime(&self)
    public mutating func extracting(
        droppingFirst k: some Carrier::Carrier.`Protocol`<Cardinal>
    ) -> Self {
        let length = Int(trapping: k.underlying, "Count is not representable as Int")
        return self._mutatingExtracting(droppingFirst: length)
    }

    @inlinable
    @_lifetime(&self)
    public mutating func extracting(
        last maxLength: some Carrier::Carrier.`Protocol`<Cardinal>
    ) -> Self {
        let length = Int(trapping: maxLength.underlying, "Length is not representable as Int")
        return self._mutatingExtracting(last: length)
    }

    @inlinable
    @_lifetime(&self)
    public mutating func extracting(
        droppingLast k: some Carrier::Carrier.`Protocol`<Cardinal>
    ) -> Self {
        let length = Int(trapping: k.underlying, "Count is not representable as Int")
        return self._mutatingExtracting(droppingLast: length)
    }
}
