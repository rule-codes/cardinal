import Cardinal
import Testing

@Test
func `saturating addition clamps at the maximum`() {
    let maximum = Cardinal(UInt.max)
    let one = Cardinal(1 as UInt)
    #expect(maximum.add.saturating(one) == maximum)
}

@Test
func `exact addition refuses a sum above the maximum`() throws(Cardinal.Error) {
    let below = Cardinal(UInt.max - 1)
    #expect(try below.add.exact(.one) == .max)
    #expect(throws: Cardinal.Error.overflow) { try Cardinal.max.add.exact(.one) }
}
