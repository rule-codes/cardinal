public import Carrier

extension Swift::UnsafeMutableBufferPointer where Element: ~Copyable {

    @inlinable
    @unsafe
    public init(
        start: UnsafeMutablePointer<Element>?,
        count: some Carrier::Carrier.`Protocol`<Cardinal>
    ) {
        let length = Int(trapping: count.underlying, "Count is not representable as Int")
        unsafe self.init(start: start, count: length)
    }

    @inlinable
    @unsafe
    public static func allocate(capacity: some Carrier::Carrier.`Protocol`<Cardinal>) -> Self {
        let length = Int(trapping: capacity.underlying, "Capacity is not representable as Int")
        return Self.allocate(capacity: length)
    }
}

extension Swift::UnsafeMutableBufferPointer {

    @inlinable
    internal mutating func initialize<C: Carrier::Carrier.`Protocol`<Cardinal>, E: Swift::Error>(
        counting count: inout Swift::Int,
        capacity: Swift::Int,
        with initializer: (
            _ buffer: inout Self,
            _ initializedCount: inout C
        ) throws(E) -> Void
    ) throws(E) {
        var typedCount = C(Cardinal.zero)
        defer {
            let initializedCount = Int(trapping: typedCount.underlying, "Initialized count is not representable as Int")
            precondition(initializedCount <= capacity, "Initialized count exceeds capacity")
            count = initializedCount
        }
        try unsafe initializer(&self, &typedCount)
    }
}
