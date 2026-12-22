public import Carrier

extension Swift::UnsafeRawBufferPointer {

    @inlinable
    @unsafe
    public init(start: UnsafeRawPointer?, count: some Carrier::Carrier.`Protocol`<Cardinal>) {
        let length = Int(trapping: count.underlying, "Count is not representable as Int")
        unsafe self.init(start: start, count: length)
    }
}
