import Cardinal
import Testing

@Suite
struct `Swift.Sequence Tests` {

    struct Item: Equatable {
        let key: Int
        let position: Int
    }

    struct Refused: Swift::Error, Equatable {}

    struct Seeded: Swift::RandomNumberGenerator {
        var state: UInt64

        mutating func next() -> UInt64 {
            state &+= 0x9E37_79B9_7F4A_7C15
            var mixed = state
            mixed = (mixed ^ (mixed >> 30)) &* 0xBF58_476D_1CE4_E5B9
            mixed = (mixed ^ (mixed >> 27)) &* 0x94D0_49BB_1331_11EB
            return mixed ^ (mixed >> 31)
        }
    }

    static func ascends(_ left: Item, _ right: Item) -> Bool {
        left.key < right.key
    }

    static func refuse(_: Int, _: Int) throws(Refused) -> Bool {
        throw Refused()
    }

    @Test(arguments: [0, 1, 2, 7, 64, 200])
    func `least and greatest match a stable sort`(_ length: Int) {
        var generator = Seeded(state: UInt64(length))
        let array = (0..<length).map { Item(key: Int.random(in: 0..<5, using: &generator), position: $0) }
        let sorted = array.sorted { ($0.key, $0.position) < ($1.key, $1.position) }
        for count in [0, 1, 2, 3, length / 2, length, length + 3] {
            #expect(array.min(count: Cardinal(UInt(count)), by: Self.ascends) == Array(sorted.prefix(count)))
            #expect(array.max(count: Cardinal(UInt(count)), by: Self.ascends) == Array(sorted.suffix(count)))
        }
    }

    @Test
    func `the least few cost about one comparison for each element`() {
        var generator = Seeded(state: 7)
        let numbers = (0..<10_000).map { _ in Int.random(in: 0..<1_000_000, using: &generator) }
        var comparisons = 0
        let least = numbers.min(count: 10) {
            comparisons += 1
            return $0 < $1
        }
        #expect(least == Array(numbers.sorted().prefix(10)))
        #expect(comparisons < 12_000)
    }

    @Test
    func `an order that cannot throw gives the few without try`() {
        let least: [Int] = [3, 1, 2].min(count: 2, by: { $0 < $1 })
        let greatest: [Int] = [3, 1, 2].max(count: 2, by: { $0 < $1 })
        #expect(least == [1, 2])
        #expect(greatest == [2, 3])
    }

    @Test
    func `the error of the order is passed on`() {
        #expect(throws: Refused.self) { try [3, 1, 2].min(count: 2, by: Self.refuse) }
        #expect(throws: Refused.self) { try [3, 1, 2].max(count: 2, by: Self.refuse) }
    }

    @Test
    func `comparable elements need no order`() {
        let numbers = [3, 1, 2, 1]
        #expect(numbers.min(count: 2) == [1, 1])
        #expect(numbers.max(count: 2) == [2, 3])
        #expect(numbers.min(count: .max) == [1, 1, 2, 3])
    }

    @Test
    func `a sequence that does not know its length gives the same few`() {
        let numbers = sequence(first: 40, next: { $0 > 1 ? $0 - 1 : nil })
        #expect(numbers.underestimatedCount == 0)
        #expect(numbers.min(count: 3) == [1, 2, 3])
        #expect(numbers.max(count: 3) == [38, 39, 40])
    }
}
