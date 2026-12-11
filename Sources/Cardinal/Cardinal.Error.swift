extension Cardinal {

    // UNFROZEN: the kinds of failure grow with the operations of the type.
    public enum Error: Swift::Error, Hashable, Sendable {

        case overflow

        case underflow

        case negativeSource(Int)

        case negativeMagnitude(UInt)
    }
}
