import Cardinal
import Magnitude
import Tagged
import Testing

private enum UserCount {}

@Test
func `plus equals accumulates a bare count, a magnitude and a tagged magnitude`() {
    var count = Cardinal(2)
    count += Cardinal(3)
    #expect(count == Cardinal(5))

    var magnitude = Magnitude<Cardinal>(Cardinal(2))
    magnitude += Magnitude<Cardinal>(Cardinal(3))
    #expect(magnitude.value == Cardinal(5))

    var users = Tagged<UserCount, Magnitude<Cardinal>>(_unchecked: Magnitude<Cardinal>(Cardinal(2)))
    users += Tagged<UserCount, Magnitude<Cardinal>>(_unchecked: Magnitude<Cardinal>(Cardinal(3)))
    #expect(users.underlying.value == Cardinal(5))
}

@Test
func `tagged magnitude arithmetic stays in its domain`() throws(Cardinal.Error) {
    let three = Tagged<UserCount, Magnitude<Cardinal>>(_unchecked: Magnitude<Cardinal>(Cardinal(3)))
    let five = Tagged<UserCount, Magnitude<Cardinal>>(_unchecked: Magnitude<Cardinal>(Cardinal(5)))
    let maximum = Tagged<UserCount, Magnitude<Cardinal>>(_unchecked: Magnitude<Cardinal>(.max))

    #expect((three + five).underlying.value == Cardinal(8))
    #expect(try three.add.exact(five).underlying.value == Cardinal(8))
    #expect(maximum.add.saturating(three).underlying.value == .max)
    #expect(try five.subtract.exact(three).underlying.value == Cardinal(2))
    #expect(three.subtract.saturating(five).underlying.value == .zero)
    #expect(throws: Cardinal.Error.overflow) { try maximum.add.exact(three) }
    #expect(throws: Cardinal.Error.self) { try three.subtract.exact(five) }
}

@Test
func `a tagged count converts to Int only when Int can hold it`() throws(Cardinal.Error) {
    let users = Tagged<UserCount, Cardinal>(Cardinal(7))
    #expect(try Int(users) == 7)
    #expect(throws: Cardinal.Error.overflow) { try Int(Tagged<UserCount, Cardinal>(.max)) }
}

@Test
func `greater than orders counts by their value`() {
    #expect(Cardinal(3) > Cardinal(2))
    #expect(!(Cardinal(2) > Cardinal(2)))
}
