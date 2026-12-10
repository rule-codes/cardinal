public import Carrier

extension Swift::ContiguousArray {

    @inlinable
    public init(repeating repeatedValue: Element, count: some Carrier::Carrier.`Protocol`<Cardinal>) {
        guard let length = Int(exactly: count.underlying) else {
            preconditionFailure("Array count is not representable as Int")
        }
        self.init(repeating: repeatedValue, count: length)
    }

    @inlinable
    // swift-linter:disable:next unsafe pointer in public signature
    // REASON: the Cardinal-counted form of the standard library's own pointer API; the pointer is its signature.
    public init<C: Carrier::Carrier.`Protocol`<Cardinal>, E: Swift::Error>(
        unsafeUninitializedCapacity: C,
        initializingWith initializer: (
            _ buffer: inout UnsafeMutableBufferPointer<Element>,
            _ initializedCount: inout C
        ) throws(E) -> Void
    ) throws(E) {
        guard let capacity = Int(exactly: unsafeUninitializedCapacity.underlying) else {
            preconditionFailure("Array capacity is not representable as Int")
        }
        try unsafe self.init(
            unsafeUninitializedCapacity: capacity,
            initializingWith: { buffer, count throws(E) in
                var typedCount = C(Cardinal(UInt(count)))
                defer {
                    guard let initializedCount = Int(exactly: typedCount.underlying) else {
                        preconditionFailure("Initialized count is not representable as Int")
                    }
                    precondition(initializedCount <= capacity, "Initialized count exceeds capacity")
                    count = initializedCount
                }
                try unsafe initializer(&buffer, &typedCount)
            }
        )
    }
}
