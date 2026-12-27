extension Swift::Collection where Element: Swift::Equatable {
    @inlinable
    public func distance(levenshtein other: some Swift::Collection<Element>) -> Cardinal {
        Self.row(other.count) { cells in
            var distance = Swift::UInt(cells.count)
            var rowNumber: Swift::UInt = 0
            for element in self {
                var diagonal = rowNumber
                rowNumber &+= 1
                distance = rowNumber
                for (column, target) in zip(cells.indices, other) {
                    let above = cells[column]
                    distance = Swift.min(
                        above &+ 1,
                        distance &+ 1,
                        diagonal &+ (element == target ? 0 : 1)
                    )
                    cells[column] = distance
                    diagonal = above
                }
            }
            return Cardinal(distance)
        }
    }

    @inlinable
    public func distance(optimalStringAlignment other: some Swift::Collection<Element>) -> Cardinal {
        Self.row(other.count) { cells in
            Self.row(cells.count) { earlier in
                var distance = Swift::UInt(cells.count)
                var rowNumber: Swift::UInt = 0
                var earlierRowNumber: Swift::UInt = 0
                var previousElement: Element?
                for element in self {
                    var diagonal = rowNumber
                    var beforeSwap: Swift::UInt = 0
                    var nextBeforeSwap = earlierRowNumber
                    earlierRowNumber = rowNumber
                    rowNumber &+= 1
                    distance = rowNumber
                    var previousTarget: Element?
                    for (column, target) in zip(cells.indices, other) {
                        let above = cells[column]
                        distance = Swift.min(
                            above &+ 1,
                            distance &+ 1,
                            diagonal &+ (element == target ? 0 : 1)
                        )
                        if let previousElement, let previousTarget,
                            element == previousTarget, previousElement == target
                        {
                            distance = Swift.min(distance, beforeSwap &+ 1)
                        }
                        cells[column] = distance
                        beforeSwap = nextBeforeSwap
                        nextBeforeSwap = earlier[column]
                        earlier[column] = above
                        diagonal = above
                        previousTarget = target
                    }
                    previousElement = element
                }
                return Cardinal(distance)
            }
        }
    }

    @inlinable
    static func row(
        _ width: Swift::Int,
        _ body: (inout MutableSpan<Swift::UInt>) -> Cardinal
    ) -> Cardinal {
        withTemporaryAllocation(of: Swift::UInt.self, capacity: width) {
            (row: inout OutputSpan<Swift::UInt>) -> Cardinal in
            while !row.isFull { row.append(Swift::UInt(row.count) &+ 1) }
            var cells = row.mutableSpan
            return body(&cells)
        }
    }
}
