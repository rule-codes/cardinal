public import Carrier

extension Swift::UnsafeBufferPointer where Element: ~Copyable {

    @inlinable
    @unsafe
    public init(start: UnsafePointer<Element>?, count: some Carrier::Carrier.`Protocol`<Cardinal>) {
        guard let length = Int(exactly: count.underlying) else {
            preconditionFailure("Count is not representable as Int")
        }
        unsafe self.init(start: start, count: length)
    }
}
