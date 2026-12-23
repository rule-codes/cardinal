#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import Testing

    extension Allocations {
        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let two = Cardinal(2 as Swift.UInt)
        // WHY: never mutated after init; the count reads it so the call is not folded at compile time.
        nonisolated(unsafe) static let numbers: [Swift.Int] = [1, 2, 3, 4, 5, 6, 7, 8]
        // WHY: never mutated after init; one row of its distance fits the 1,024 bytes a temporary allocation takes from
        // the stack, and two rows in one allocation do not.
        nonisolated(unsafe) static let hundred = [Swift.Int](0..<100)
        // WHY: allocated once and never freed; the pointer calls read and write its eight integers.
        nonisolated(unsafe) static let storage: UnsafeMutableBufferPointer<Swift.Int> = {
            let buffer = UnsafeMutableBufferPointer<Swift.Int>.allocate(capacity: 8)
            buffer.initialize(repeating: 0)
            return buffer
        }()
        // WHY: allocated once and never freed; the pointer calls copy from its eight integers.
        nonisolated(unsafe) static let source: UnsafeMutableBufferPointer<Swift.Int> = {
            let buffer = UnsafeMutableBufferPointer<Swift.Int>.allocate(capacity: 8)
            buffer.initialize(repeating: 1)
            return buffer
        }()

        static var start: UnsafeMutablePointer<Swift.Int> { Self.storage.baseAddress! }

        @Test
        func `Swift::Array.init(repeating:count:)`() {
            Self.record("Swift::Array.init(repeating:count:)", expected: 1) {
                Benchmark.consume([Swift.Int](repeating: 1, count: Self.two))
            }
        }

        @Test
        func `Swift::ContiguousArray.init(repeating:count:)`() {
            Self.record("Swift::ContiguousArray.init(repeating:count:)", expected: 1) {
                Benchmark.consume(ContiguousArray<Swift.Int>(repeating: 1, count: Self.two))
            }
        }

        @Test
        func `Swift::Array.init(unsafeUninitializedCapacity:initializingWith:)`() {
            Self.record("Swift::Array.init(unsafeUninitializedCapacity:initializingWith:)", expected: 1) {
                Benchmark.consume(
                    [Swift.Int](unsafeUninitializedCapacity: Self.two) { buffer, count in
                        buffer.initialize(repeating: 1)
                        count = Self.two
                    }
                )
            }
        }

        @Test
        func `Swift::ContiguousArray.init(unsafeUninitializedCapacity:initializingWith:)`() {
            Self.record("Swift::ContiguousArray.init(unsafeUninitializedCapacity:initializingWith:)", expected: 1) {
                Benchmark.consume(
                    ContiguousArray<Swift.Int>(unsafeUninitializedCapacity: Self.two) { buffer, count in
                        buffer.initialize(repeating: 1)
                        count = Self.two
                    }
                )
            }
        }

        @Test
        func `Swift::String.init(repeating:count:)`() {
            Self.record("Swift::String.init(repeating:count:)", expected: 1) {
                Benchmark.consume(Swift.String(repeating: "ab", count: Self.two))
            }
        }

        @Test
        func `Swift::Collection.prefix(_:)`() {
            Self.record("Swift::Collection.prefix(_:)", expected: 1) { Benchmark.consume(Self.numbers.prefix(Self.two)) }
        }

        @Test
        func `Swift::Collection.suffix(_:)`() {
            Self.record("Swift::Collection.suffix(_:)", expected: 1) { Benchmark.consume(Self.numbers.suffix(Self.two)) }
        }

        @Test
        func `Swift::Collection.dropFirst(_:)`() {
            Self.record("Swift::Collection.dropFirst(_:)", expected: 1) { Benchmark.consume(Self.numbers.dropFirst(Self.two)) }
        }

        @Test
        func `Swift::Collection.distance(levenshtein:)`() {
            Self.record("Swift::Collection.distance(levenshtein:)", expected: 0) {
                Benchmark.consume(Self.numbers.distance(levenshtein: Self.numbers))
            }
        }

        @Test
        func `Swift::Collection.distance(optimalStringAlignment:)`() {
            Self.record("Swift::Collection.distance(optimalStringAlignment:)", expected: 0) {
                Benchmark.consume(Self.hundred.distance(optimalStringAlignment: Self.hundred))
            }
        }

        @Test
        func `Swift::Collection.dropLast(_:)`() {
            Self.record("Swift::Collection.dropLast(_:)", expected: 1) { Benchmark.consume(Self.numbers.dropLast(Self.two)) }
        }

        @Test
        func `Swift::BidirectionalCollection.removeLast(_:)`() {
            Self.record("Swift::BidirectionalCollection.removeLast(_:)", expected: 1) {
                var numbers = Self.numbers
                numbers.removeLast(Self.two)
                Benchmark.consume(numbers)
            }
        }

        @Test
        func `Swift::RangeReplaceableCollection.removeFirst(_:)`() {
            Self.record("Swift::RangeReplaceableCollection.removeFirst(_:)", expected: 1) {
                var numbers = Self.numbers
                numbers.removeFirst(Self.two)
                Benchmark.consume(numbers)
            }
        }

        @Test
        func `Swift::RangeReplaceableCollection.reserve(minimum:)`() {
            Self.record("Swift::RangeReplaceableCollection.reserve(minimum:)", expected: 1) {
                var numbers: [Swift.Int] = []
                numbers.reserve(minimum: Self.two)
                Benchmark.consume(numbers)
            }
        }

        @Test
        func `Swift::Dictionary.init(minimumCapacity:)`() {
            Self.record("Swift::Dictionary.init(minimumCapacity:)", expected: 1) {
                Benchmark.consume([Swift.Int: Swift.Int](minimumCapacity: Self.two))
            }
        }

        @Test
        func `Swift::Dictionary.reserve(minimum:)`() {
            Self.record("Swift::Dictionary.reserve(minimum:)", expected: 1) {
                var table: [Swift.Int: Swift.Int] = [:]
                table.reserve(minimum: Self.two)
                Benchmark.consume(table)
            }
        }

        @Test
        func `Swift::Set.init(minimumCapacity:)`() {
            Self.record("Swift::Set.init(minimumCapacity:)", expected: 1) {
                Benchmark.consume(Set<Swift.Int>(minimumCapacity: Self.two))
            }
        }

        @Test
        func `Swift::Set.reserve(minimum:)`() {
            Self.record("Swift::Set.reserve(minimum:)", expected: 1) {
                var members: Set<Swift.Int> = []
                members.reserve(minimum: Self.two)
                Benchmark.consume(members)
            }
        }

        @Test
        func `Swift::Span.init(_unsafeStart:count:)`() {
            Self.record("Swift::Span.init(_unsafeStart:count:)", expected: 0) {
                let span = Span(_unsafeStart: UnsafePointer(Self.start), count: Self.two)
                Benchmark.consume(span.count)
            }
        }

        @Test
        func `Swift::Span.extracting(first:)`() {
            Self.record("Swift::Span.extracting(first:)", expected: 0) {
                Benchmark.consume(Self.numbers.span.extracting(first: Self.two).count)
            }
        }

        @Test
        func `Swift::Span.extracting(last:)`() {
            Self.record("Swift::Span.extracting(last:)", expected: 0) {
                Benchmark.consume(Self.numbers.span.extracting(last: Self.two).count)
            }
        }

        @Test
        func `Swift::Span.extracting(droppingFirst:)`() {
            Self.record("Swift::Span.extracting(droppingFirst:)", expected: 0) {
                Benchmark.consume(Self.numbers.span.extracting(droppingFirst: Self.two).count)
            }
        }

        @Test
        func `Swift::Span.extracting(droppingLast:)`() {
            Self.record("Swift::Span.extracting(droppingLast:)", expected: 0) {
                Benchmark.consume(Self.numbers.span.extracting(droppingLast: Self.two).count)
            }
        }

        @Test
        func `Swift::MutableSpan.init(_unsafeStart:count:)`() {
            Self.record("Swift::MutableSpan.init(_unsafeStart:count:)", expected: 0) {
                let span = MutableSpan(_unsafeStart: Self.start, count: Self.two)
                Benchmark.consume(span.count)
            }
        }

        @Test
        func `Swift::MutableSpan.extracting(first:)`() {
            Self.record("Swift::MutableSpan.extracting(first:)", expected: 0) {
                var span = MutableSpan(_unsafeStart: Self.start, count: 8)
                Benchmark.consume(span.extracting(first: Self.two).count)
            }
        }

        @Test
        func `Swift::MutableSpan.extracting(last:)`() {
            Self.record("Swift::MutableSpan.extracting(last:)", expected: 0) {
                var span = MutableSpan(_unsafeStart: Self.start, count: 8)
                Benchmark.consume(span.extracting(last: Self.two).count)
            }
        }

        @Test
        func `Swift::MutableSpan.extracting(droppingFirst:)`() {
            Self.record("Swift::MutableSpan.extracting(droppingFirst:)", expected: 0) {
                var span = MutableSpan(_unsafeStart: Self.start, count: 8)
                Benchmark.consume(span.extracting(droppingFirst: Self.two).count)
            }
        }

        @Test
        func `Swift::MutableSpan.extracting(droppingLast:)`() {
            Self.record("Swift::MutableSpan.extracting(droppingLast:)", expected: 0) {
                var span = MutableSpan(_unsafeStart: Self.start, count: 8)
                Benchmark.consume(span.extracting(droppingLast: Self.two).count)
            }
        }

        @Test
        func `Swift::RawSpan.init(_unsafeStart:byteCount:)`() {
            Self.record("Swift::RawSpan.init(_unsafeStart:byteCount:)", expected: 0) {
                let span = RawSpan(_unsafeStart: UnsafeRawPointer(Self.start), byteCount: Self.two)
                Benchmark.consume(span.byteCount)
            }
        }

        @Test
        func `Swift::MutableRawSpan.init(_unsafeStart:byteCount:)`() {
            Self.record("Swift::MutableRawSpan.init(_unsafeStart:byteCount:)", expected: 0) {
                let span = MutableRawSpan(_unsafeStart: UnsafeMutableRawPointer(Self.start), byteCount: Self.two)
                Benchmark.consume(span.byteCount)
            }
        }

        @Test
        func `Swift::OutputSpan.init(buffer:initializedCount:)`() {
            Self.record("Swift::OutputSpan.init(buffer:initializedCount:)", expected: 0) {
                var output = OutputSpan(buffer: Self.storage, initializedCount: Self.two)
                Benchmark.consume(output.count)
                Benchmark.consume(output.finalize(for: Self.storage))
            }
        }

        @Test
        func `Swift::OutputSpan.append(repeating:count:)`() {
            Self.record("Swift::OutputSpan.append(repeating:count:)", expected: 0) {
                var output = OutputSpan(buffer: Self.storage, initializedCount: 0)
                output.append(repeating: 1, count: Self.two)
                Benchmark.consume(output.finalize(for: Self.storage))
            }
        }

        @Test
        func `Swift::OutputSpan.removeLast(_:)`() {
            Self.record("Swift::OutputSpan.removeLast(_:)", expected: 0) {
                var output = OutputSpan(buffer: Self.storage, initializedCount: 4)
                output.removeLast(Self.two)
                Benchmark.consume(output.finalize(for: Self.storage))
            }
        }

        @Test
        func `Swift::UnsafeBufferPointer.init(start:count:)`() {
            Self.record("Swift::UnsafeBufferPointer.init(start:count:)", expected: 0) {
                Benchmark.consume(UnsafeBufferPointer(start: UnsafePointer(Self.start), count: Self.two).count)
            }
        }

        @Test
        func `Swift::UnsafeMutableBufferPointer.init(start:count:)`() {
            Self.record("Swift::UnsafeMutableBufferPointer.init(start:count:)", expected: 0) {
                Benchmark.consume(UnsafeMutableBufferPointer(start: Self.start, count: Self.two).count)
            }
        }

        @Test
        func `Swift::UnsafeRawBufferPointer.init(start:count:)`() {
            Self.record("Swift::UnsafeRawBufferPointer.init(start:count:)", expected: 0) {
                Benchmark.consume(UnsafeRawBufferPointer(start: UnsafeRawPointer(Self.start), count: Self.two).count)
            }
        }

        @Test
        func `Swift::UnsafeMutableRawBufferPointer.init(start:count:)`() {
            Self.record("Swift::UnsafeMutableRawBufferPointer.init(start:count:)", expected: 0) {
                Benchmark.consume(UnsafeMutableRawBufferPointer(start: UnsafeMutableRawPointer(Self.start), count: Self.two).count)
            }
        }

        @Test
        func `Swift::UnsafeMutableBufferPointer.allocate(capacity:)`() {
            Self.record("Swift::UnsafeMutableBufferPointer.allocate(capacity:)", expected: 1) {
                let buffer = UnsafeMutableBufferPointer<Swift.Int>.allocate(capacity: Self.two)
                Benchmark.consume(buffer.count)
                buffer.deallocate()
            }
        }

        @Test
        func `Swift::UnsafeMutableRawBufferPointer.allocate(byteCount:alignment:)`() {
            Self.record("Swift::UnsafeMutableRawBufferPointer.allocate(byteCount:alignment:)", expected: 1) {
                let buffer = UnsafeMutableRawBufferPointer.allocate(byteCount: Self.two, alignment: Self.two)
                Benchmark.consume(buffer.count)
                buffer.deallocate()
            }
        }

        @Test
        func `Swift::UnsafeMutablePointer.initialize(from:count:)`() {
            Self.record("Swift::UnsafeMutablePointer.initialize(from:count:)", expected: 0) {
                Self.start.initialize(from: UnsafePointer(Self.source.baseAddress!), count: Self.two)
                Benchmark.consume(Self.start.pointee)
            }
        }

        @Test
        func `Swift::UnsafeMutablePointer.moveInitialize(from:count:)`() {
            Self.record("Swift::UnsafeMutablePointer.moveInitialize(from:count:)", expected: 0) {
                Self.start.moveInitialize(from: Self.source.baseAddress!, count: Self.two)
                Benchmark.consume(Self.start.pointee)
            }
        }
    }
#endif
