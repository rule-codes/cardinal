@frozen public struct Cardinal {

    public let rawValue: UInt
}

extension Cardinal {

    @inlinable
    public init(_ value: UInt) {
        self.rawValue = value
    }
}

extension Cardinal {

    @inlinable
    public static var zero: Cardinal { Cardinal(UInt.zero) }

    @inlinable
    public static var one: Cardinal { Cardinal(UInt(1)) }

    @inlinable
    public static var max: Cardinal { Cardinal(UInt.max) }
}

extension Cardinal {

    @inlinable
    public static func + (lhs: Self, rhs: Self) -> Self {
        let result = lhs.rawValue.addingReportingOverflow(rhs.rawValue)
        precondition(!result.overflow, "Cardinal overflow in addition")
        return Cardinal(result.partialValue)
    }

    @inlinable
    public static func += (lhs: inout Self, rhs: Self) {
        lhs = lhs + rhs
    }

    @inlinable
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue == rhs.rawValue
    }

    @inlinable
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }

    @inlinable
    public static func <= (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue <= rhs.rawValue
    }

    @inlinable
    public static func > (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue > rhs.rawValue
    }

    @inlinable
    public static func >= (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue >= rhs.rawValue
    }
}

extension Cardinal {
    @inlinable
    public init(_ value: UInt8) {
        self.init(UInt(value))
    }

    @inlinable
    public init(_ value: UInt16) {
        self.init(UInt(value))
    }

    @inlinable
    public init(_ value: UInt32) {
        self.init(UInt(value))
    }

    @inlinable
    public init<T: UnsignedInteger>(_ value: T) throws(Self.Error) {
        guard let value = UInt(exactly: value) else { throw .overflow }
        self.init(value)
    }
}

extension Cardinal {
    @inlinable
    public init(_ value: Swift::Int) throws(Self.Error) {
        guard value >= .zero else {
            throw .negativeSource(value)
        }
        self.init(UInt(value))
    }
}

extension Cardinal: Swift::CustomStringConvertible {

    public var description: String { rawValue.description }
}

extension Cardinal: Swift::LosslessStringConvertible {

    public init?(_ description: Swift::String) {
        let utf8 = description.utf8
        guard !utf8.isEmpty, utf8.allSatisfy({ $0 >= 0x30 && $0 <= 0x39 }),
            let value = UInt(description)
        else { return nil }
        self.init(value)
    }
}

extension Cardinal: Swift::ExpressibleByIntegerLiteral {

    @_disfavoredOverload
    @inlinable
    public init(integerLiteral value: UInt) {
        self.init(value)
    }
}

extension Cardinal: Swift::Hashable, Swift::Comparable {

    @inlinable
    public borrowing func hash(into hasher: inout Hasher) {
        hasher.combine(rawValue)
    }
}
