extension Cardinal {
    public protocol Range {
        var bounds: Cardinal.Bounds { get }
        func contains(_ count: Cardinal) -> Bool
    }
}

extension Cardinal.Range {
    public func continues(after count: Cardinal) -> Bool {
        switch bounds {
        case .empty: false
        case .bounded(_, let maximum): count < maximum
        case .unbounded: true
        }
    }

    @available(*, deprecated, renamed: "continues(after:)")
    public func permitsAnother(after count: Cardinal) -> Bool {
        continues(after: count)
    }
}
