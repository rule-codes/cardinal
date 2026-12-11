public import Cardinal

extension Cardinal {
    public enum Laws {}
}

extension Cardinal.Laws {
    @inlinable
    public static func bounds<R: Cardinal.Range>(_ range: R, decide count: Cardinal) -> Bool {
        switch range.bounds {
        case .empty:
            !range.contains(count)

        case .bounded(let minimum, let maximum):
            minimum <= maximum && range.contains(count) == (minimum <= count && count <= maximum)

        case .unbounded(let minimum):
            range.contains(count) == (minimum <= count)
        }
    }
}
