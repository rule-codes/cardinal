import Cardinal
import Testing

@Test
func `cardinal errors identify their cause`() {
    #expect(Cardinal.Error.overflow != .underflow)
    #expect(Cardinal.Error.negativeSource(-1) == .negativeSource(-1))
}

@Test
func `cardinal initializes from a nonnegative Int`() throws {
    #expect(try Cardinal(Int(3)).rawValue == 3)
    #expect(throws: Cardinal.Error.negativeSource(-1)) {
        try Cardinal(Int(-1))
    }
}

@Test
func `cardinal takes a wider integer only when it can hold it`() throws {
    #expect(try Cardinal(UInt128(UInt.max)) == .max)
    #expect(throws: Cardinal.Error.overflow) { try Cardinal(UInt128(UInt.max) + 1) }
}

@Test
func `cardinal takes every narrower integer without failure`() {
    #expect(Cardinal(UInt8.max).rawValue == 255)
    #expect(Cardinal(UInt16.max).rawValue == 65535)
    #expect(Cardinal(UInt32.max).rawValue == 4_294_967_295)
}

@Test
func `a count converts to a narrower integer only when it can hold it`() throws {
    let largest = Cardinal(UInt(Int.max))
    #expect(Int(exactly: largest) == Int.max)
    #expect(Int(exactly: Cardinal(UInt(Int.max) + 1)) == nil)
    #expect(try Int(largest) == Int.max)
    #expect(throws: Cardinal.Error.overflow) { try Int(Cardinal(UInt(Int.max) + 1)) }
    #expect(try UInt32(Cardinal(UInt32.max)) == .max)
    #expect(throws: Cardinal.Error.overflow) { try UInt32(Cardinal(UInt(UInt32.max) + 1)) }
}
