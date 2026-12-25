extension Swift::Sequence where Element: Swift::Comparable {

    @inlinable
    @_disfavoredOverload
    public func min(count: Cardinal) -> [Element] {
        min(count: count, by: <)
    }

    @inlinable
    @_disfavoredOverload
    public func max(count: Cardinal) -> [Element] {
        max(count: count, by: <)
    }
}
