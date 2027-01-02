import Cardinal
import Testing

@Test
func `cardinal stores an unsigned count`() {
    let count = Cardinal(42 as UInt)
    #expect(count.rawValue == 42)
}

@Test
func `standard conformances are intrinsic`() {
    let two: Cardinal = 2
    let three = Cardinal(UInt8(3))

    #expect(two < three)
    #expect(Set([two, two, three]).count == 2)
    #expect(two.description == "2")
}

@Test
func `a cardinal ranges from zero through UInt.max`() {
    #expect(Cardinal.zero.rawValue == 0)
    #expect(Cardinal.max.rawValue == UInt.max)
    #expect(Cardinal(UInt.max) == .max)
}

@Test(arguments: [0, 1, 7])
func `the count of an array is its number of elements`(length: Int) {
    #expect(Cardinal(counting: [Int](repeating: 1, count: length)) == Cardinal(UInt(length)))
}

@Test
func `text counts its characters, and its units through a view`() {
    #expect(Cardinal(counting: "né") == 2)
    #expect(Cardinal(counting: "né".utf8) == 3)
}

@Test
func `sets, dictionaries, slices and lazy views are counted`() {
    #expect(Cardinal(counting: [1, 1, 2] as Set<Int>) == 2)
    #expect(Cardinal(counting: ["a": 1]) == 1)
    #expect(Cardinal(counting: [1, 2, 3].dropFirst()) == 2)
    #expect(Cardinal(counting: (1...4).lazy.filter { $0 > 1 }) == 3)
}

@Test
func `the plain count stays an Int without a stated type`() {
    let count = [1, 2].count
    #expect(type(of: count) == Int.self)
}
