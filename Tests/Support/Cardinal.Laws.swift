public import Cardinal

extension Cardinal {
    public enum Laws {}
}

extension Cardinal.Laws {
    @inlinable
    public static func bounds<R: Cardinal.Range>(_ range: R, decide count: Cardinal) -> Bool {
        switch range.bounds {
        case .empty:
            !range.contains(count)

        case .bounded(let minimum, let maximum):
            minimum <= maximum && range.contains(count) == (minimum <= count && count <= maximum)

        case .unbounded(let minimum):
            range.contains(count) == (minimum <= count)
        }
    }

    @inlinable
    public static func continues<R: Cardinal.Range>(_ range: R, afterOnlyBelowItsMaximum count: Cardinal) -> Bool {
        switch range.bounds {
        case .empty:
            !range.continues(after: count)

        case .bounded(_, let maximum):
            range.continues(after: count) == (count < maximum)

        case .unbounded:
            range.continues(after: count)
        }
    }

    @inlinable
    public static func carrier<C: Carrier::Carrier.`Protocol`>(
        _ base: C,
        addsAndSubtractsAsItsCardinal other: C
    ) -> Bool where C.Underlying == Cardinal {
        let sum: C = base.add.saturating(other)
        let difference: C = base.subtract.saturating(other)
        let exactSum: Result<C, Cardinal.Error> = Result { () throws(Cardinal.Error) in try base.add.exact(other) }
        let exactDifference: Result<C, Cardinal.Error> = Result { () throws(Cardinal.Error) in
            try base.subtract.exact(other)
        }
        let cardinalSum = Result { () throws(Cardinal.Error) in try base.cardinal.add.exact(other.cardinal) }
        let cardinalDifference = Result { () throws(Cardinal.Error) in
            try base.cardinal.subtract.exact(other.cardinal)
        }
        return sum.cardinal == base.cardinal.add.saturating(other.cardinal)
            && difference.cardinal == base.cardinal.subtract.saturating(other.cardinal)
            && exactSum.map(\.cardinal) == cardinalSum
            && exactDifference.map(\.cardinal) == cardinalDifference
    }
}
