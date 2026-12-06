public import Magnitude

extension Cardinal: Magnitude.Scalar {
    @inlinable
    public var isFinite: Bool { true }
}
