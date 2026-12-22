public import Carrier

extension Swift::BidirectionalCollection where Self: RangeReplaceableCollection {

    @inlinable
    public mutating func removeLast(_ k: some Carrier::Carrier.`Protocol`<Cardinal>) {
        let length = Int(trapping: k.underlying, "Count is not representable as Int")
        self.removeLast(length)
    }
}
