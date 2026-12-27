public import Carrier

extension Swift::Collection {

    @inlinable
    public __consuming func prefix(
        _ maxLength: some Carrier::Carrier.`Protocol`<Cardinal>
    ) -> SubSequence {
        let length = Int(Swift::min(maxLength.underlying.rawValue, UInt(Int.max)))
        return self.prefix(length)
    }

    @inlinable
    public __consuming func suffix(
        _ maxLength: some Carrier::Carrier.`Protocol`<Cardinal>
    ) -> SubSequence {
        let length = Int(Swift::min(maxLength.underlying.rawValue, UInt(Int.max)))
        return self.suffix(length)
    }

    @inlinable
    public __consuming func dropFirst(
        _ k: some Carrier::Carrier.`Protocol`<Cardinal>
    ) -> SubSequence {
        let length = Int(Swift::min(k.underlying.rawValue, UInt(Int.max)))
        return self.dropFirst(length)
    }

    @inlinable
    public __consuming func dropLast(_ k: some Carrier::Carrier.`Protocol`<Cardinal>) -> SubSequence {
        let length = Int(Swift::min(k.underlying.rawValue, UInt(Int.max)))
        return self.dropLast(length)
    }

    @inlinable
    public func forEach<Failure: Swift::Error>(
        maximum count: some Carrier::Carrier.`Protocol`<Cardinal>,
        _ body: (SubSequence) throws(Failure) -> Void
    ) throws(Failure) {
        let step = Swift.max(1, Int(clamping: count.underlying))
        var start = startIndex
        while start != endIndex {
            let end = index(start, offsetBy: step, limitedBy: endIndex) ?? endIndex
            try body(self[start..<end])
            start = end
        }
    }
}
