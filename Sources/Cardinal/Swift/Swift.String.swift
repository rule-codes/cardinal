public import Carrier

extension Swift::String {

    @inlinable
    public init(repeating repeatedValue: String, count: some Carrier::Carrier.`Protocol`<Cardinal>) throws(Cardinal.Error) {
        self.init(repeating: repeatedValue, count: try Int(count.underlying))
    }
}
