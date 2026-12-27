public import Carrier

extension Swift::Dictionary {

    @inlinable
    public mutating func reserve(
        minimum minimumCapacity: some Carrier::Carrier.`Protocol`<Cardinal>
    ) {
        guard let capacity = Int(exactly: minimumCapacity.underlying) else { return }
        self.reserveCapacity(capacity)
    }

    @inlinable
    public init(minimumCapacity: some Carrier::Carrier.`Protocol`<Cardinal>) {
        self.init(minimumCapacity: Int(exactly: minimumCapacity.underlying) ?? 0)
    }
}
