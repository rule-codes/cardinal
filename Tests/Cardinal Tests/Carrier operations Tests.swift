import Cardinal
import Testing

private enum Elements {}

private struct Count<Scope>: Carrier::Carrier.`Protocol`, Equatable {
    let underlying: Cardinal

    init(_ underlying: Cardinal) {
        self.underlying = underlying
    }
}

extension Count {
    typealias Domain = Scope
}

private struct Word<Value: FixedWidthInteger>: Carrier::Carrier.`Protocol` {
    let underlying: Value

    init(_ underlying: Value) {
        self.underlying = underlying
    }
}

private final class Deaths {
    var count = 0
}

private final class Element {
    let deaths: Deaths
    init(_ deaths: Deaths) { self.deaths = deaths }
    deinit { deaths.count += 1 }
}

private enum InitializerFailure: Swift::Error { case element }

enum `Carrier operations Tests` {}

extension `Carrier operations Tests` {
    @Suite struct `Cardinal operations preserve custom carriers` {
        @Test
        func `custom carriers preserve counts and arithmetic domains`() throws(Cardinal.Error) {
            typealias Size = Count<Elements>
            var count = Size.zero
            count = try count.add.exact(.one)
            #expect(count.cardinal == Cardinal(1 as UInt))
            #expect(count.count == Cardinal(1 as UInt))
            #expect(try count.add.exact(.one) == Size(Cardinal(2 as UInt)))
            let addition: Property::Property<Addition, Size> = count.add
            let subtraction: Property::Property<Subtraction, Size> = count.subtract
            #expect(try addition(.one) == Size(Cardinal(2 as UInt)))
            #expect(try subtraction(.one) == .zero)
        }

        @Test
        func `custom carriers retain explicit integer conversion semantics`() throws {
            let large = Count<Elements>(Cardinal(UInt.max))
            #expect(Int(bitPattern: large) == -1)
            #expect(try UInt32(Count<Elements>(Cardinal(UInt(UInt32.max)))) == UInt32.max)
            #expect(UInt(large) == UInt.max)
        }

        @Test
        func `collections accept domain typed counts and oversized representable slices`() throws {
            let two = Count<Elements>(Cardinal(2 as UInt))
            let large = Count<Elements>(Cardinal(UInt(Int.max)))
            var values = try Array(repeating: 7, count: two)
            #expect(values == [7, 7])
            #expect(try ContiguousArray(repeating: 7, count: two) == [7, 7])
            #expect(Array(values.prefix(large)) == values)
            #expect(values.dropFirst(large).isEmpty)
            values.reserve(minimum: two)
            try values.removeFirst(Count<Elements>.one)
            try values.removeLast(Count<Elements>.one)
            #expect(values.isEmpty)
            #expect(try String(repeating: "a", count: two) == "aa")
        }

        @Test(arguments: [false, true])
        func `typed factories return exactly their initialized prefix`(contiguous: Bool) {
            let capacity = Count<Elements>(Cardinal(3 as UInt))
            let initialize = {
                (buffer: inout UnsafeMutableBufferPointer<Int>, count: inout Count<Elements>) in
                unsafe buffer.baseAddress!.initialize(to: 23)
                count = .one
            }
            let values: [Int] =
                if contiguous {
                    unsafe Array(
                        ContiguousArray(
                            unsafeUninitializedCapacity: capacity,
                            initializingWith: initialize
                        )
                    )
                } else {
                    unsafe Array(
                        unsafeUninitializedCapacity: capacity,
                        initializingWith: initialize
                    )
                }
            #expect(values == [23])
        }

        @Test(arguments: [false, true])
        func `throwing typed factories destroy their initialized prefix`(contiguous: Bool) {
            let deaths = Deaths()
            let capacity = Count<Elements>(Cardinal(2 as UInt))
            let initialize = {
                (
                    buffer: inout UnsafeMutableBufferPointer<Element>,
                    count: inout Count<Elements>
                ) throws(InitializerFailure) in
                unsafe buffer.baseAddress!.initialize(to: Element(deaths))
                count = .one
                throw .element
            }
            #expect(throws: InitializerFailure.element) {
                if contiguous {
                    let _ = try unsafe ContiguousArray(
                        unsafeUninitializedCapacity: capacity,
                        initializingWith: initialize
                    )
                } else {
                    let _ = try unsafe Array(
                        unsafeUninitializedCapacity: capacity,
                        initializingWith: initialize
                    )
                }
            }
            #expect(deaths.count == 1)
        }
    }
}
