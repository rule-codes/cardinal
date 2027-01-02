public import Addition
public import Magnitude
public import Property
public import Subtraction

extension Magnitude::Magnitude where Storage == Cardinal {

    @inlinable
    public init(_ cardinal: Cardinal) {
        do {
            try self.init(validating: cardinal)
        } catch {
            preconditionFailure("A Cardinal is always a valid magnitude")
        }
    }

    @_disfavoredOverload
    @inlinable
    public init(_ uint: UInt) {
        self.init(Cardinal(uint))
    }

    @inlinable
    public var add: Property<Addition, Self> { Property(self) }

    @inlinable
    public var subtract: Property<Subtraction, Self> { Property(self) }
}
