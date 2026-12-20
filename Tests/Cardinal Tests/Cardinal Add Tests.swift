import Cardinal
import Testing

@Test
func `saturating addition clamps at the maximum`() {
    let maximum = Cardinal(UInt.max)
    let one = Cardinal(1 as UInt)
    #expect(maximum.add.saturating(one) == maximum)
}

@Test(.timeLimit(.minutes(1)))
func `plus traps on an overflowing sum that is used`() async {
    await #expect(processExitsWith: .failure) {
        let sum = Cardinal.max + .one
        print(sum)
    }
}
