public import Addition
public import Carrier
public import Property
public import Subtraction

extension Property::Property
where Tag == Addition, Base: Carrier::Carrier.`Protocol`, Base.Underlying == Cardinal {

    @inlinable
    public func exact(_ other: Base) throws(Cardinal.Error) -> Base {
        try Base(base.cardinal.add.exact(other.cardinal))
    }

    @inlinable
    public func saturating(_ other: Base) -> Base {
        Base(base.cardinal.add.saturating(other.cardinal))
    }

    @inlinable
    public func callAsFunction(_ other: Base) throws(Cardinal.Error) -> Base {
        try exact(other)
    }
}

extension Property::Property
where Tag == Subtraction, Base: Carrier::Carrier.`Protocol`, Base.Underlying == Cardinal {

    @inlinable
    public func exact(_ other: Base) throws(Cardinal.Error) -> Base {
        try Base(base.cardinal.subtract.exact(other.cardinal))
    }

    @inlinable
    public func saturating(_ other: Base) -> Base {
        Base(base.cardinal.subtract.saturating(other.cardinal))
    }

    @inlinable
    public func callAsFunction(_ other: Base) throws(Cardinal.Error) -> Base {
        try exact(other)
    }
}
