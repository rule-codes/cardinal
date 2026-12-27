import Cardinal
import Testing

@Suite
struct `Swift.Collection where Element is Equatable Tests` {
    @Test(
        arguments: [
            ("", "", 0),
            ("", "abc", 3),
            ("abc", "", 3),
            ("abc", "abc", 0),
            ("kitten", "sitting", 3),
            ("sitting", "kitten", 3),
            ("buld", "build", 1),
            ("cafe", "café", 1),
            ("é", "e\u{301}", 0),
        ] as [(Swift.String, Swift.String, Cardinal)]
    )
    func `The Levenshtein distance counts insertions, deletions and substitutions`(
        source: Swift.String,
        target: Swift.String,
        distance: Cardinal
    ) {
        #expect(source.distance(levenshtein: target) == distance)
    }

    @Test
    func `The Levenshtein distance takes any collection of the same element`() {
        #expect([1, 2, 3].distance(levenshtein: [1, 3]) == Cardinal.one)
        #expect([1, 2, 3][1...].distance(levenshtein: 2...3) == Cardinal.zero)
    }

    @Test(
        arguments: [
            ("", "", 0),
            ("", "abc", 3),
            ("abc", "", 3),
            ("abc", "abc", 0),
            ("form", "from", 1),
            ("ab", "ba", 1),
            ("abcd", "badc", 2),
            ("kitten", "sitting", 3),
            ("CA", "ABC", 3),
            ("a", "aa", 1),
            ("e\u{301}a", "aé", 1),
        ] as [(Swift.String, Swift.String, Cardinal)]
    )
    func `The optimal string alignment distance counts a swap of two neighbours as one edit`(
        source: Swift.String,
        target: Swift.String,
        distance: Cardinal
    ) {
        #expect(source.distance(optimalStringAlignment: target) == distance)
        #expect(target.distance(optimalStringAlignment: source) == distance)
    }

    @Test
    func `The optimal string alignment distance takes any collection of the same element`() {
        #expect([1, 2, 3].distance(optimalStringAlignment: [2, 1, 3]) == Cardinal.one)
        #expect([1, 2, 3][1...].distance(optimalStringAlignment: 2...3) == Cardinal.zero)
    }

    @Test
    func `Two repetitions of any length have the distance of their counts`() {
        for (source, target) in [(0, 200), (200, 0), (150, 200)] {
            let distance = Cardinal(Swift.UInt(Swift.max(source, target) - Swift.min(source, target)))
            #expect(repeatElement(1, count: source).distance(levenshtein: repeatElement(1, count: target)) == distance)
            #expect(repeatElement(1, count: source).distance(optimalStringAlignment: repeatElement(1, count: target)) == distance)
        }
    }

    @Test
    func `The optimal string alignment distance of seeded texts is that of its recursive definition`() {
        var state: Swift.UInt64 = 6001
        func random(below bound: Swift.UInt64) -> Swift.UInt64 {
            state = state &* 6_364_136_223_846_793_005 &+ 1_442_695_040_888_963_407
            return (state >> 33) % bound
        }
        func text() -> [Swift.UInt64] {
            (0..<random(below: 7)).map { _ in random(below: 3) }
        }
        func recursive(_ source: ArraySlice<Swift.UInt64>, _ target: ArraySlice<Swift.UInt64>) -> Swift.Int {
            guard let last = source.last, let other = target.last else { return source.count + target.count }
            let least = Swift.min(
                recursive(source.dropLast(), target) + 1,
                recursive(source, target.dropLast()) + 1,
                recursive(source.dropLast(), target.dropLast()) + (last == other ? 0 : 1)
            )
            guard source.count > 1, target.count > 1,
                last == target.dropLast().last, other == source.dropLast().last
            else { return least }
            return Swift.min(least, recursive(source.dropLast(2), target.dropLast(2)) + 1)
        }
        for _ in 0..<300 {
            let source = text()
            let target = text()
            let distance = source.distance(optimalStringAlignment: target)
            #expect(distance == Cardinal(Swift.UInt(recursive(source[...], target[...]))), "\(source) \(target)")
            #expect(distance == target.distance(optimalStringAlignment: source), "\(source) \(target)")
            #expect(distance <= source.distance(levenshtein: target), "\(source) \(target)")
        }
    }
}
