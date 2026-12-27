public import Carrier

extension Swift::UInt32 {

    @inlinable
    public init(_ cardinal: some Carrier::Carrier.`Protocol`<Cardinal>) throws(Cardinal.Error) {
        guard let value = UInt32(exactly: cardinal.underlying.rawValue) else { throw .overflow }
        self = value
    }
}
