public import Carrier

extension Swift::RangeReplaceableCollection {

    @inlinable
    public mutating func reserve(
        minimum minimumCapacity: some Carrier::Carrier.`Protocol`<Cardinal>
    ) {
        let capacity = Int(trapping: minimumCapacity.underlying, "Capacity is not representable as Int")
        self.reserveCapacity(capacity)
    }

    @inlinable
    public mutating func removeFirst(_ k: some Carrier::Carrier.`Protocol`<Cardinal>) {
        let length = Int(trapping: k.underlying, "Count is not representable as Int")
        self.removeFirst(length)
    }
}
