import Cardinal
import Testing

@Suite
struct `Swift.Collection Tests` {
    struct Stop: Swift.Error {}

    static let three: Cardinal = 3
    static let two: Cardinal = 2

    @Test
    func `Elements come in order, in runs of at most the count`() {
        var runs: [[Int]] = []
        Array(1...7).forEach(maximum: Self.three) { runs.append(Array($0)) }
        #expect(runs == [[1, 2, 3], [4, 5, 6], [7]])
    }

    @Test
    func `No elements means no call`() {
        var calls = 0
        [Int]().forEach(maximum: Self.three) { _ in calls += 1 }
        #expect(calls == 0)
    }

    @Test
    func `A count of zero is one`() {
        var runs: [[Int]] = []
        [1, 2].forEach(maximum: Cardinal.zero) { runs.append(Array($0)) }
        #expect(runs == [[1], [2]])
    }

    @Test
    func `A count past every length takes all elements in one run`() {
        var runs: [[Int]] = []
        [1, 2].forEach(maximum: Cardinal.max) { runs.append(Array($0)) }
        #expect(runs == [[1, 2]])
    }

    @Test
    func `A collection indexed by something other than a number is walked too`() {
        var runs: [Swift.String] = []
        "abcde".forEach(maximum: Self.two) { runs.append(Swift.String($0)) }
        #expect(runs == ["ab", "cd", "e"])
    }

    @Test
    func `An error from the body stops the walk`() {
        var seen = 0
        #expect(throws: Stop.self) {
            try Array(1...9).forEach(maximum: Self.two) { (_: ArraySlice<Int>) throws(Stop) in
                seen += 1
                if seen == 2 { throw Stop() }
            }
        }
        #expect(seen == 2)
    }
}
