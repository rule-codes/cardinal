public import Carrier

extension Swift::Collection {

    @inlinable
    public __consuming func prefix(
        _ maxLength: some Carrier::Carrier.`Protocol`<Cardinal>
    ) -> SubSequence {
        guard let length = Int(exactly: maxLength.underlying) else {
            preconditionFailure("Length is not representable as Int")
        }
        return self.prefix(length)
    }

    @inlinable
    public __consuming func suffix(
        _ maxLength: some Carrier::Carrier.`Protocol`<Cardinal>
    ) -> SubSequence {
        guard let length = Int(exactly: maxLength.underlying) else {
            preconditionFailure("Length is not representable as Int")
        }
        return self.suffix(length)
    }

    @inlinable
    // swift-linter:disable:next compound identifier
    // REASON: overload of Swift.Collection.dropFirst(_:) that takes a Cardinal carrier; the name is the standard library's.
    public __consuming func dropFirst(
        _ k: some Carrier::Carrier.`Protocol`<Cardinal>
    ) -> SubSequence {
        guard let length = Int(exactly: k.underlying) else {
            preconditionFailure("Count is not representable as Int")
        }
        return self.dropFirst(length)
    }

    @inlinable
    // swift-linter:disable:next compound identifier
    // REASON: overload of Swift.Collection.dropLast(_:) that takes a Cardinal carrier; the name is the standard library's.
    public __consuming func dropLast(_ k: some Carrier::Carrier.`Protocol`<Cardinal>) -> SubSequence {
        guard let length = Int(exactly: k.underlying) else {
            preconditionFailure("Count is not representable as Int")
        }
        return self.dropLast(length)
    }
}
