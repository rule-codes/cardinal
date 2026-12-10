extension Cardinal {
    @frozen public enum Bounds: Hashable, Sendable {
        case empty

        case bounded(minimum: Cardinal, maximum: Cardinal)

        case unbounded(minimum: Cardinal)
    }
}
