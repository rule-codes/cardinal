extension Swift.Range: Cardinal.Range where Bound == Cardinal {
    public var bounds: Cardinal.Bounds {
        upperBound.rawValue > lowerBound.rawValue
            ? .bounded(minimum: lowerBound, maximum: Cardinal(upperBound.rawValue - 1)) : .empty
    }
}
