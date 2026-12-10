public import Carrier

extension Swift::UInt {

    @inlinable
    public init(_ cardinal: some Carrier::Carrier.`Protocol`<Cardinal>) {
        self = cardinal.underlying.rawValue
    }
}
