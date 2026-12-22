public import Carrier

extension Swift::Set {

    @inlinable
    public mutating func reserve(
        minimum minimumCapacity: some Carrier::Carrier.`Protocol`<Cardinal>
    ) {
        let capacity = Int(trapping: minimumCapacity.underlying, "Capacity is not representable as Int")
        self.reserveCapacity(capacity)
    }

    @inlinable
    public init(minimumCapacity: some Carrier::Carrier.`Protocol`<Cardinal>) {
        let capacity = Int(trapping: minimumCapacity.underlying, "Capacity is not representable as Int")
        self.init(minimumCapacity: capacity)
    }
}
