#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import Synchronization
    import Testing

    extension Allocations {
        enum Label {}

        typealias Count = Tagged<Label, Cardinal>
        typealias Length = Tagged<Label, Magnitude<Cardinal>>

        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let three = Cardinal(3 as Swift.UInt)
        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let count = Count(3 as Swift.UInt)
        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let size = Magnitude<Cardinal>(Cardinal(3 as Swift.UInt))
        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let length = Length(_unchecked: Magnitude<Cardinal>(Cardinal(3 as Swift.UInt)))
        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let word: Swift.UInt = 0b1011
        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let bits = Tagged<Label, Swift.UInt>(0b1011)

        @Test
        func `Cardinal.decodeAtomicRepresentation(_:)`() {
            Self.record("Cardinal.decodeAtomicRepresentation(_:)", expected: 0) {
                Benchmark.consume(Cardinal.decodeAtomicRepresentation(Cardinal.encodeAtomicRepresentation(Self.three)))
            }
        }

        @Test
        func `Property.exact(_:)`() {
            Self.record("Property.exact(_:)", expected: 0) {
                do throws(Cardinal.Error) {
                    Benchmark.consume(try Self.three.add.exact(Self.three))
                    Benchmark.consume(try Self.size.add.exact(Self.size))
                    Benchmark.consume(try Self.size.subtract.exact(Self.size))
                    Benchmark.consume(try Self.length.add.exact(Self.length))
                    Benchmark.consume(try Self.length.subtract.exact(Self.length))
                } catch {}
            }
        }

        @Test
        func `Property.saturating(_:)`() {
            Self.record("Property.saturating(_:)", expected: 0) {
                Benchmark.consume(Self.three.add.saturating(Self.three))
                Benchmark.consume(Self.size.add.saturating(Self.size))
                Benchmark.consume(Self.size.subtract.saturating(Self.size))
                Benchmark.consume(Self.length.add.saturating(Self.length))
                Benchmark.consume(Self.length.subtract.saturating(Self.length))
            }
        }

        @Test
        func `Property::Property.exact(_:)`() {
            Self.record("Property::Property.exact(_:)", expected: 0) {
                do throws(Cardinal.Error) {
                    Benchmark.consume(try Self.three.subtract.exact(Self.three))
                    Benchmark.consume(try Self.count.add.exact(Self.count))
                    Benchmark.consume(try Self.count.subtract.exact(Self.count))
                } catch {}
            }
        }

        @Test
        func `Property::Property.saturating(_:)`() {
            Self.record("Property::Property.saturating(_:)", expected: 0) {
                Benchmark.consume(Self.three.subtract.saturating(Self.three))
                Benchmark.consume(Self.count.add.saturating(Self.count))
                Benchmark.consume(Self.count.subtract.saturating(Self.count))
            }
        }

        @Test
        func `Property::Property.callAsFunction(_:)`() {
            Self.record("Property::Property.callAsFunction(_:)", expected: 0) {
                do throws(Cardinal.Error) {
                    Benchmark.consume(try Self.count.add(Self.count))
                    Benchmark.consume(try Self.count.subtract(Self.count))
                } catch {}
            }
        }

        @Test
        func `Swift::Int.init(_:)`() {
            Self.record("Swift::Int.init(_:)", expected: 0) {
                do throws(Cardinal.Error) {
                    Benchmark.consume(try Swift.Int(Self.three))
                    Benchmark.consume(try Swift.Int(Self.count))
                } catch {}
            }
        }

        @Test
        func `Swift::Int.init(bitPattern:)`() {
            Self.record("Swift::Int.init(bitPattern:)", expected: 0) {
                Benchmark.consume(Swift.Int(bitPattern: Self.three))
                Benchmark.consume(Swift.Int(bitPattern: Self.count))
            }
        }

        @Test
        func `Swift::Int.init(clamping:)`() {
            Self.record("Swift::Int.init(clamping:)", expected: 0) {
                Benchmark.consume(Swift.Int(clamping: Self.three))
                Benchmark.consume(Swift.Int(clamping: Self.count))
            }
        }

        @Test
        func `Swift::Int.init(exactly:)`() {
            Self.record("Swift::Int.init(exactly:)", expected: 0) {
                Benchmark.consume(Swift.Int(exactly: Self.three))
                Benchmark.consume(Swift.Int(exactly: Self.count))
            }
        }

        @Test
        func `Swift::UInt.init(_:)`() {
            Self.record("Swift::UInt.init(_:)", expected: 0) { Benchmark.consume(Swift.UInt(Self.count)) }
        }

        @Test
        func `Swift::UInt32.init(_:)`() {
            Self.record("Swift::UInt32.init(_:)", expected: 0) { Benchmark.consume(Swift.UInt32(Self.count)) }
        }

        @Test
        func `Swift.PartialRangeFrom.bounds`() {
            Self.record("Swift.PartialRangeFrom.bounds", expected: 0) { Benchmark.consume((Self.three...).bounds) }
        }

        @Test
        func `Swift.PartialRangeThrough.bounds`() {
            Self.record("Swift.PartialRangeThrough.bounds", expected: 0) { Benchmark.consume((...Self.three).bounds) }
        }

        @Test
        func `Swift.PartialRangeUpTo.bounds`() {
            Self.record("Swift.PartialRangeUpTo.bounds", expected: 0) { Benchmark.consume((..<Self.three).bounds) }
        }

        @Test
        func `<<(_:_:)`() {
            Self.record("<<(_:_:)", expected: 0) {
                Benchmark.consume(Self.word << Self.count)
                Benchmark.consume(Self.bits << Self.count)
            }
        }

        @Test
        func `>>(_:_:)`() {
            Self.record(">>(_:_:)", expected: 0) {
                Benchmark.consume(Self.word >> Self.count)
                Benchmark.consume(Self.bits >> Self.count)
            }
        }

        @Test
        func `<<=(_:_:)`() {
            Self.record("<<=(_:_:)", expected: 0) {
                var word = Self.word
                word <<= Self.count
                var bits = Self.bits
                bits <<= Self.count
                Benchmark.consume(word)
                Benchmark.consume(bits)
            }
        }

        @Test
        func `>>=(_:_:)`() {
            Self.record(">>=(_:_:)", expected: 0) {
                var word = Self.word
                word >>= Self.count
                var bits = Self.bits
                bits >>= Self.count
                Benchmark.consume(word)
                Benchmark.consume(bits)
            }
        }

        @Test
        func `Carrier.Protocol.+(_:_:)`() {
            Self.record("Carrier::Carrier.`Protocol`.+(_:_:)", expected: 0) { Benchmark.consume(Self.count + Self.count) }
        }

        @Test
        func `Carrier.Protocol.+=(_:_:)`() {
            Self.record("Carrier::Carrier.`Protocol`.+=(_:_:)", expected: 0) {
                var count = Self.count
                count += Self.count
                Benchmark.consume(count)
            }
        }

        @Test
        func `Carrier.Protocol.add`() {
            Self.record("Carrier::Carrier.`Protocol`.add", expected: 0) { Benchmark.consume(Self.count.add) }
        }

        @Test
        func `Carrier.Protocol.subtract`() {
            Self.record("Carrier::Carrier.`Protocol`.subtract", expected: 0) { Benchmark.consume(Self.count.subtract) }
        }

        @Test
        func `Carrier.Protocol.cardinal`() {
            Self.record("Carrier::Carrier.`Protocol`.cardinal", expected: 0) { Benchmark.consume(Self.count.cardinal) }
        }

        @Test
        func `Carrier.Protocol.count`() {
            Self.record("Carrier::Carrier.`Protocol`.count", expected: 0) { Benchmark.consume(Self.count.count) }
        }

        @Test
        func `Carrier.Protocol.zero`() {
            Self.record("Carrier::Carrier.`Protocol`.zero", expected: 0) { Benchmark.consume(Count.zero) }
        }

        @Test
        func `Carrier.Protocol.one`() {
            Self.record("Carrier::Carrier.`Protocol`.one", expected: 0) { Benchmark.consume(Count.one) }
        }

        @Test
        func `Tagged.+(_:_:)`() {
            Self.record("Tagged.+(_:_:)", expected: 0) { Benchmark.consume(Self.length + Self.length) }
        }

        @Test
        func `Tagged.+=(_:_:)`() {
            Self.record("Tagged.+=(_:_:)", expected: 0) {
                var length = Self.length
                length += Self.length
                Benchmark.consume(length)
            }
        }

        @Test
        func `Tagged.add`() {
            Self.record("Tagged.add", expected: 0) { Benchmark.consume(Self.length.add) }
        }

        @Test
        func `Tagged.subtract`() {
            Self.record("Tagged.subtract", expected: 0) { Benchmark.consume(Self.length.subtract) }
        }

        @Test
        func `Tagged::Tagged.init(_:)`() {
            Self.record("Tagged::Tagged.init(_:)", expected: 0) {
                Benchmark.consume(Count(Self.word))
                do throws(Cardinal.Error) {
                    Benchmark.consume(try Count(Swift.Int(bitPattern: Self.word)))
                } catch {}
            }
        }
    }
#endif
