extension Cardinal {

    // UNFROZEN: the kinds of failure grow with the operations of the type.
    public enum Error: Swift::Error, Hashable {

        case overflow

        case underflow

        case negativeSource(Int)

        case negativeMagnitude(UInt)
    }
}
