public import Standard_Library_Extensions

extension Swift::Sequence {

    @inlinable
    @_disfavoredOverload
    public func min<Failure: Swift::Error>(
        count: Cardinal,
        by areInIncreasingOrder: (Element, Element) throws(Failure) -> Bool
    ) throws(Failure) -> [Element] {
        try first(count, ofLeast: true, by: areInIncreasingOrder)
    }

    @inlinable
    @_disfavoredOverload
    public func max<Failure: Swift::Error>(
        count: Cardinal,
        by areInIncreasingOrder: (Element, Element) throws(Failure) -> Bool
    ) throws(Failure) -> [Element] {
        try first(count, ofLeast: false, by: areInIncreasingOrder)
    }

    @inlinable
    func first<Failure: Swift::Error>(
        _ cardinal: Cardinal,
        ofLeast least: Bool,
        by areInIncreasingOrder: (Element, Element) throws(Failure) -> Bool
    ) throws(Failure) -> [Element] {
        let count = Int(clamping: cardinal)
        guard count > 0 else { return [] }
        var kept: [Element] = []
        var threshold: Element?
        let capacity = count > Int.max / 2 ? Int.max : count * 2
        var source = makeIterator()
        var next = source.next()
        if next != nil {
            let known = underestimatedCount
            kept.reserveCapacity(Swift::min(capacity, known > 0 ? known : 32))
        }
        func trim() throws(Failure) {
            try kept.sort(stably: areInIncreasingOrder)
            let excess = Swift::max(0, kept.count - count)
            if least {
                kept.removeLast(excess)
            } else {
                kept.removeFirst(excess)
            }
        }
        while let element = next {
            defer { next = source.next() }
            if let threshold {
                let admitted =
                    try least
                    ? areInIncreasingOrder(element, threshold)
                    : !areInIncreasingOrder(element, threshold)
                guard admitted else { continue }
            }
            kept.append(element)
            if kept.count == capacity {
                try trim()
                threshold = least ? kept.last : kept.first
            }
        }
        try trim()
        return kept
    }
}
