public import Carrier

extension Swift::UnsafeMutablePointer {

    @inlinable
    @unsafe
    public func initialize(
        from source: UnsafePointer<Pointee>,
        count: some Carrier::Carrier.`Protocol`<Cardinal>
    ) {
        let length = Int(trapping: count.underlying, "Count is not representable as Int")
        unsafe self.initialize(from: source, count: length)
    }
}

extension Swift::UnsafeMutablePointer where Pointee: ~Copyable {

    @inlinable
    @unsafe
    public func moveInitialize(
        from source: UnsafeMutablePointer,
        count: some Carrier::Carrier.`Protocol`<Cardinal>
    ) {
        let length = Int(trapping: count.underlying, "Count is not representable as Int")
        unsafe self.moveInitialize(from: source, count: length)
    }
}
