public import Carrier

extension Swift::RangeReplaceableCollection {

    @inlinable
    public mutating func reserveCapacity(
        _ minimumCapacity: some Carrier::Carrier.`Protocol`<Cardinal>
    ) {
        guard let capacity = Int(exactly: minimumCapacity.underlying) else {
            preconditionFailure("Capacity is not representable as Int")
        }
        self.reserveCapacity(capacity)
    }

    @inlinable
    // swift-linter:disable:next compound identifier
    // REASON: overload of Swift.RangeReplaceableCollection.removeFirst(_:) that takes a Cardinal carrier; the name is the standard library's.
    public mutating func removeFirst(_ k: some Carrier::Carrier.`Protocol`<Cardinal>) {
        guard let length = Int(exactly: k.underlying) else {
            preconditionFailure("Count is not representable as Int")
        }
        self.removeFirst(length)
    }
}
