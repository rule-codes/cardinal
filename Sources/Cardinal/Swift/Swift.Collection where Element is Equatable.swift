extension Swift::Collection where Element: Swift::Equatable {
    @inlinable
    public func distance(levenshtein other: some Swift::Collection<Element>) -> Cardinal {
        let width = other.count
        return withTemporaryAllocation(of: Swift::Int.self, capacity: width + 1) {
            (row: inout OutputSpan<Swift::Int>) -> Cardinal in
            for column in 0...width {
                row.append(column)
            }
            var cells = row.mutableSpan
            var rowNumber = 0
            for element in self {
                var diagonal = cells[0]
                rowNumber += 1
                cells[0] = rowNumber
                var column = 0
                for target in other {
                    column += 1
                    let above = cells[column]
                    cells[column] = Swift.min(
                        above + 1,
                        cells[column - 1] + 1,
                        diagonal + (element == target ? 0 : 1)
                    )
                    diagonal = above
                }
            }
            return Cardinal(Swift::UInt(cells[width]))
        }
    }
}
