import Cardinal
import Standard_Library_Extensions_Test_Support
import Testing

enum `Storage limits Tests` {}

extension `Storage limits Tests` {
    @Suite(.serialized, .hang)
    struct `Storage counts must be representable before use` {
        @Test(
            arguments: [
                "array-capacity", "contiguous-capacity",
                "span-count", "mutable-span-count",
                "raw-span", "mutable-raw-span", "buffer-count", "mutable-buffer-count",
                "buffer-allocation",
                "raw-buffer-count", "mutable-raw-buffer-count", "raw-allocation-bytes",
                "raw-allocation-alignment",
                "initialize", "move-initialize", "output-count",
            ],
            [UInt(Int.max) + 1, UInt.max]
        )
        func `large counts fail at the exact conversion boundary`(
            operation: String,
            raw: UInt
        ) async throws {
            let result = try await #require(
                processExitsWith: .failure,
                observing: [\.standardErrorContent]
            ) { [operation = operation as String, raw = raw as UInt] in
                perform(operation, count: Cardinal(raw))
            }
            #if DEBUG
                let diagnostic = String(decoding: result.standardErrorContent, as: UTF8.self)
                #expect(diagnostic.contains("not representable as Int"), "\(diagnostic)")
            #else
                _ = result
            #endif
        }

        @Test
        func `an allocation of more bytes than Int holds stops`() async {
            await #expect(processExitsWith: .failure) {
                let buffer = unsafe UnsafeMutableBufferPointer<Int>.allocate(capacity: Cardinal(UInt(Int.max)))
                unsafe buffer.deallocate()
            }
        }

        @Test
        func `an allocation at an alignment that is no power of two stops`() async {
            await #expect(processExitsWith: .failure) {
                let buffer = unsafe UnsafeMutableRawBufferPointer.allocate(byteCount: Cardinal(48), alignment: Cardinal(24))
                unsafe buffer.deallocate()
            }
        }

        @Test(
            arguments: ["array-return", "array-throw", "contiguous-return", "contiguous-throw"],
            [UInt(3), UInt(Int.max) + 1, UInt.max]
        )
        func `initialized counts are checked on return and throw`(
            operation: String,
            raw: UInt
        ) async throws {
            let result = try await #require(
                processExitsWith: .failure,
                observing: [\.standardErrorContent]
            ) { [operation = operation as String, raw = raw as UInt] in
                do {
                    if operation.hasPrefix("array") {
                        let _: [Int] = try unsafe Array(unsafeUninitializedCapacity: Cardinal(2)) { _, initialized throws(InitializerFailure) in
                            initialized = Cardinal(raw)
                            if operation.hasSuffix("throw") { throw .element }
                        }
                    } else {
                        let _: ContiguousArray<Int> = try unsafe ContiguousArray(
                            unsafeUninitializedCapacity: Cardinal(2)
                        ) { _, initialized throws(InitializerFailure) in
                            initialized = Cardinal(raw)
                            if operation.hasSuffix("throw") { throw .element }
                        }
                    }
                } catch {}
            }
            #if DEBUG
                let diagnostic = String(decoding: result.standardErrorContent, as: UTF8.self)
                let expected =
                    raw > UInt(Int.max)
                    ? "not representable as Int" : "Initialized count exceeds capacity"
                #expect(diagnostic.contains(expected), "\(diagnostic)")
            #else
                _ = result
            #endif
        }
    }
}

extension `Storage limits Tests` {
    @Suite struct `A count no collection can hold changes nothing` {
        static let large = [Cardinal(UInt(Int.max) + 1), .max]

        @Test(arguments: large)
        func `repeating a value throws overflow`(_ count: Cardinal) {
            #expect(throws: Cardinal.Error.overflow) { try Array(repeating: 1, count: count) }
            #expect(throws: Cardinal.Error.overflow) { try ContiguousArray(repeating: 1, count: count) }
            #expect(throws: Cardinal.Error.overflow) { try String(repeating: "a", count: count) }
        }

        @Test(arguments: [Cardinal(3), Cardinal(UInt(Int.max))] + large)
        func `removing more than there is throws underflow and removes nothing`(_ count: Cardinal) {
            var values = [10, 20]
            #expect(throws: Cardinal.Error.underflow) { try values.removeFirst(count) }
            #expect(throws: Cardinal.Error.underflow) { try values.removeLast(count) }
            #expect(values == [10, 20])
        }

        @Test
        func `removing all there is leaves nothing`() throws {
            var first = [10, 20]
            try first.removeFirst(Cardinal(2))
            #expect(first.isEmpty)
            var last = [10, 20]
            try last.removeLast(Cardinal(2))
            #expect(last.isEmpty)
        }

        @Test(arguments: large)
        func `reserving room keeps the elements`(_ count: Cardinal) {
            var set: Set = [1]
            set.reserve(minimum: count)
            #expect(set == [1])
            #expect(Set<Int>(minimumCapacity: count).isEmpty)
            var dictionary = [1: 2]
            dictionary.reserve(minimum: count)
            #expect(dictionary == [1: 2])
            #expect([Int: Int](minimumCapacity: count).isEmpty)
        }

        @Test
        func `an output span gives up all its elements and fills all its room`() throws {
            let values = try [Int](capacity: 2) { output throws(Cardinal.Error) in
                try output.append(repeating: 1, count: Cardinal(2))
                try output.removeLast(Cardinal(2))
                let left = output.count
                #expect(left == 0)
                try output.append(repeating: 2, count: Cardinal(2))
            }
            #expect(values == [2, 2])
        }

        @Test(arguments: [Cardinal(2), Cardinal(UInt(Int.max))] + large)
        func `an output span refuses more than its room and more than its elements`(_ count: Cardinal) throws {
            let values = try [Int](capacity: 2) { output throws(Cardinal.Error) in
                output.append(1)
                do throws(Cardinal.Error) {
                    try output.append(repeating: 2, count: count)
                    Issue.record("the output span has changed")
                } catch {
                    #expect(error == .overflow)
                }
                do throws(Cardinal.Error) {
                    try output.removeLast(count)
                    Issue.record("the output span has changed")
                } catch {
                    #expect(error == .underflow)
                }
                try output.append(repeating: 3, count: Cardinal.one)
            }
            #expect(values == [1, 3])
        }
    }
}

private enum InitializerFailure: Swift::Error { case element }

private func perform(_ operation: String, count: Cardinal) {
    switch operation {
    case "array-capacity":
        let _: [Int] = unsafe Array(unsafeUninitializedCapacity: count) { _, _ in
            preconditionFailure("The initializer must not run")
        }

    case "contiguous-capacity":
        let _: ContiguousArray<Int> = unsafe ContiguousArray(unsafeUninitializedCapacity: count) { _, _ in
            preconditionFailure("The initializer must not run")
        }

    default: performMemory(operation, count: count)
    }
}

private func performMemory(_ operation: String, count: Cardinal) {
    if operation == "buffer-allocation" {
        let buffer = unsafe UnsafeMutableBufferPointer<Int>.allocate(capacity: count)
        unsafe buffer.deallocate()
        return
    }
    if operation == "raw-allocation-bytes" || operation == "raw-allocation-alignment" {
        let buffer = unsafe UnsafeMutableRawBufferPointer.allocate(
            byteCount: operation == "raw-allocation-bytes" ? count : Cardinal(1),
            alignment: operation == "raw-allocation-alignment" ? count : Cardinal(1)
        )
        unsafe buffer.deallocate()
        return
    }
    let source = UnsafeMutablePointer<Int>.allocate(capacity: 2)
    unsafe source.initialize(repeating: 10, count: 2)
    switch operation {
    case "initialize", "move-initialize":
        let target = UnsafeMutablePointer<Int>.allocate(capacity: 2)
        if operation == "initialize" {
            unsafe target.initialize(from: UnsafePointer(source), count: count)
        } else {
            unsafe target.moveInitialize(from: source, count: count)
        }

    case "buffer-count":
        let buffer = unsafe UnsafeBufferPointer(start: UnsafePointer(source), count: count)
        precondition(buffer.count >= 0)

    case "mutable-buffer-count":
        let buffer = unsafe UnsafeMutableBufferPointer(start: source, count: count)
        precondition(buffer.count >= 0)

    case "raw-buffer-count":
        let buffer = unsafe UnsafeRawBufferPointer(
            start: UnsafeRawPointer(source),
            count: count
        )
        precondition(buffer.count >= 0)

    case "mutable-raw-buffer-count":
        let buffer = unsafe UnsafeMutableRawBufferPointer(
            start: UnsafeMutableRawPointer(source),
            count: count
        )
        precondition(buffer.count >= 0)

    case "raw-span":
        let span = unsafe RawSpan(_unsafeStart: UnsafeRawPointer(source), byteCount: count)
        precondition(span.byteCount >= 0)

    case "mutable-raw-span":
        let span = unsafe MutableRawSpan(
            _unsafeStart: UnsafeMutableRawPointer(source),
            byteCount: count
        )
        precondition(span.byteCount >= 0)

    case "output-count":
        let buffer = unsafe UnsafeMutableBufferPointer(start: source, count: 2)
        let output = unsafe OutputSpan(buffer: buffer, initializedCount: count)
        _ = unsafe output.finalize(for: buffer)

    case "mutable-span-count":
        let span = unsafe MutableSpan(_unsafeStart: source, count: count)
        precondition(span.count >= 0)

    case "span-count":
        let span = unsafe Span(_unsafeStart: UnsafePointer(source), count: count)
        precondition(span.count >= 0)

    default: break
    }
}
