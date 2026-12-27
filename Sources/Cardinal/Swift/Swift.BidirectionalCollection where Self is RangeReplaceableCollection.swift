public import Carrier

extension Swift::BidirectionalCollection where Self: RangeReplaceableCollection {

    @inlinable
    public mutating func removeLast(_ k: some Carrier::Carrier.`Protocol`<Cardinal>) throws(Cardinal.Error) {
        guard let length = Int(exactly: k.underlying), length <= count else { throw .underflow }
        self.removeLast(length)
    }
}
