extension Cardinal {

    @frozen public enum Error: Swift::Error, Hashable, Sendable {

        case overflow

        case underflow

        case negativeSource(Int)

        case negativeMagnitude(UInt)
    }
}
