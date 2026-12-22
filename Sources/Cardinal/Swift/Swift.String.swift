public import Carrier

extension Swift::String {

    @inlinable
    public init(repeating repeatedValue: String, count: some Carrier::Carrier.`Protocol`<Cardinal>) {
        let length = Int(trapping: count.underlying, "Count is not representable as Int")
        self.init(repeating: repeatedValue, count: length)
    }
}
