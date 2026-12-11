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
