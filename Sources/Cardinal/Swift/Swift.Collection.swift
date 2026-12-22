public import Carrier

extension Swift::Collection {

    @inlinable
    public __consuming func prefix(
        _ maxLength: some Carrier::Carrier.`Protocol`<Cardinal>
    ) -> SubSequence {
        let length = Int(clamping: maxLength.underlying)
        return self.prefix(length)
    }

    @inlinable
    public __consuming func suffix(
        _ maxLength: some Carrier::Carrier.`Protocol`<Cardinal>
    ) -> SubSequence {
        let length = Int(clamping: maxLength.underlying)
        return self.suffix(length)
    }

    @inlinable
    public __consuming func dropFirst(
        _ k: some Carrier::Carrier.`Protocol`<Cardinal>
    ) -> SubSequence {
        let length = Int(clamping: k.underlying)
        return self.dropFirst(length)
    }

    @inlinable
    public __consuming func dropLast(_ k: some Carrier::Carrier.`Protocol`<Cardinal>) -> SubSequence {
        let length = Int(clamping: k.underlying)
        return self.dropLast(length)
    }
}
