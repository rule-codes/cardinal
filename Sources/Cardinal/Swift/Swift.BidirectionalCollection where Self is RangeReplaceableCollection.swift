public import Carrier

extension Swift::BidirectionalCollection where Self: RangeReplaceableCollection {

    @inlinable
    // swift-linter:disable:next compound identifier
    // REASON: overload of Swift.BidirectionalCollection.removeLast(_:) that takes a Cardinal carrier; the name is the standard library's.
    public mutating func removeLast(_ k: some Carrier::Carrier.`Protocol`<Cardinal>) {
        guard let length = Int(exactly: k.underlying) else {
            preconditionFailure("Count is not representable as Int")
        }
        self.removeLast(length)
    }
}
