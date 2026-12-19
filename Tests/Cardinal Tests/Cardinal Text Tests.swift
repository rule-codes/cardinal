import Cardinal
import Testing

@Test
func `cardinal text is its decimal digits`() {
    #expect(Cardinal(0).description == "0")
    #expect(Cardinal.max.description == String(UInt.max))
}

@Test
func `cardinal text round trips`() {
    for value: Cardinal in [0, 1, 42, 1_000_000, .max] {
        #expect(Cardinal(value.description) == value)
    }
}

@Test(arguments: ["", "+1", "-1", "-0", " 1", "1 ", "1.0", "1.", "1e3", "0x1", "1_000", "a", "١"])
func `cardinal refuses text that is not a count`(text: String) {
    #expect(Cardinal(text) == nil)
}

@Test
func `cardinal refuses a value past its range`() {
    #expect(Cardinal(String(UInt.max) + "0") == nil)
}
