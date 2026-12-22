public import Carrier

extension Swift::ContiguousArray {

    @inlinable
    public init(repeating repeatedValue: Element, count: some Carrier::Carrier.`Protocol`<Cardinal>) {
        let length = Int(trapping: count.underlying, "Array count is not representable as Int")
        self.init(repeating: repeatedValue, count: length)
    }

    @inlinable
    @unsafe
    public init<C: Carrier::Carrier.`Protocol`<Cardinal>, E: Swift::Error>(
        unsafeUninitializedCapacity: C,
        initializingWith initializer: (
            _ buffer: inout UnsafeMutableBufferPointer<Element>,
            _ initializedCount: inout C
        ) throws(E) -> Void
    ) throws(E) {
        let capacity = Int(trapping: unsafeUninitializedCapacity.underlying, "Array capacity is not representable as Int")
        try unsafe self.init(
            unsafeUninitializedCapacity: capacity,
            initializingWith: { buffer, count throws(E) in
                try unsafe buffer.initialize(counting: &count, capacity: capacity, with: initializer)
            }
        )
    }
}
