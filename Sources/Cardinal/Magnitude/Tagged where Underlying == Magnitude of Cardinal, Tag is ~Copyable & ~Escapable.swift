public import Addition
public import Magnitude
public import Property
public import Subtraction
public import Tagged

extension Tagged where Underlying == Magnitude::Magnitude<Cardinal>, Tag: ~Copyable & ~Escapable {

    @inlinable
    public var add: Property<Addition, Self> { Property(self) }

    @inlinable
    public var subtract: Property<Subtraction, Self> { Property(self) }
}
