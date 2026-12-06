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

    @inlinable
    public static func + (lhs: Self, rhs: Self) -> Self {
        do { return try lhs.add.exact(rhs) } catch {
            preconditionFailure("Magnitude overflow in addition")
        }
    }

    @inlinable
    public static func += (lhs: inout Self, rhs: Self) { lhs = lhs + rhs }

    @inlinable
    public var add: Property<Addition, Self> { Property(self) }

    @inlinable
    public var subtract: Property<Subtraction, Self> { Property(self) }
}
