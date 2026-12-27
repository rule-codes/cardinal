public import Carrier

extension Swift::RangeReplaceableCollection {

    @inlinable
    public mutating func reserve(
        minimum minimumCapacity: some Carrier::Carrier.`Protocol`<Cardinal>
    ) {
        guard let capacity = Int(exactly: minimumCapacity.underlying) else { return }
        self.reserveCapacity(capacity)
    }

    @inlinable
    public mutating func removeFirst(_ k: some Carrier::Carrier.`Protocol`<Cardinal>) throws(Cardinal.Error) {
        guard let length = Int(exactly: k.underlying), length <= count else { throw .underflow }
        self.removeFirst(length)
    }
}
