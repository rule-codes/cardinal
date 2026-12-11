import Addition
import Cardinal
import Cardinal_Test_Support
import Carrier
import Property
import Subtraction
import Tagged
import Testing

private struct Word: Carrier::Carrier.`Protocol` {
    let underlying: UInt8

    init(_ underlying: UInt8) {
        self.underlying = underlying
    }
}

private struct Count<Scope>: Carrier::Carrier.`Protocol`, Equatable {
    let underlying: Cardinal

    init(_ underlying: Cardinal) {
        self.underlying = underlying
    }
}

extension Count {
    typealias Domain = Scope
}

private enum Files {}

@Test
func `cardinal is its own carrier`() {
    let count = Cardinal(7 as UInt)
    #expect(count.cardinal == count)
}

@Test
func `carrier shifts retain a typed Cardinal count`() {
    let shift = Cardinal(1 as UInt)
    #expect((Word(4) << shift).underlying == 8)
    #expect((Word(4) >> shift).underlying == 2)
}

@Test
func `shared operation identities preserve a carrier domain`() throws {
    let two = Count<Files>(Cardinal(2 as UInt))
    let five = Count<Files>(Cardinal(5 as UInt))
    let addition: Property<Addition, Count<Files>> = two.add
    let subtraction: Property<Subtraction, Count<Files>> = five.subtract

    let seven: Count<Files> = try addition.exact(five)
    let three: Count<Files> = try subtraction.exact(two)

    #expect(seven == Count(Cardinal(7 as UInt)))
    #expect(three == Count(Cardinal(3 as UInt)))
}

@Test
func `every cardinal carrier adds and subtracts as its cardinal`() {
    let counts: [Cardinal] = [.zero, .one, Cardinal(5 as UInt), Cardinal(UInt.max - 1), .max]
    for base in counts {
        for other in counts {
            #expect(Cardinal.Laws.carrier(base, addsAndSubtractsAsItsCardinal: other))
            #expect(
                Cardinal.Laws.carrier(Count<Files>(base), addsAndSubtractsAsItsCardinal: Count<Files>(other))
            )
            #expect(
                Cardinal.Laws.carrier(
                    Tagged::Tagged<Files, Cardinal>(base),
                    addsAndSubtractsAsItsCardinal: Tagged::Tagged<Files, Cardinal>(other)
                )
            )
        }
    }
}
