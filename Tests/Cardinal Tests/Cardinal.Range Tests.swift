import Cardinal
import Cardinal_Test_Support
import Testing

@Test func `inclusive and exclusive limits`() {
    let closed: ClosedRange<Cardinal> = 2...5
    let open: Range<Cardinal> = 2..<5
    #expect(closed.contains(5))
    #expect(!open.contains(5))
    #expect(closed.continues(after: 4))
    #expect(!closed.continues(after: 5))
    #expect(!open.continues(after: 4))
}
@Test func `unbounded ranges do not use a finite maximum`() {
    let range: PartialRangeFrom<Cardinal> = 2...
    #expect(range.bounds == .unbounded(minimum: 2))
    #expect(range.contains(2))
    #expect(range.continues(after: .max))
}
@Test func `empty and zero ranges are distinct`() {
    let empty: PartialRangeUpTo<Cardinal> = ..<0
    let zero: PartialRangeThrough<Cardinal> = ...0
    #expect(!empty.contains(0))
    #expect(zero.contains(0))
    #expect(!zero.continues(after: 0))
    #expect(empty.bounds == .empty)
    #expect(zero.bounds == .bounded(minimum: 0, maximum: 0))
}
@Test func `an empty half-open range reports no bounds and permits nothing`() {
    let empty: Range<Cardinal> = 5..<5
    #expect(empty.bounds == .empty)
    #expect(!empty.continues(after: 3))
    let open: Range<Cardinal> = 2..<5
    #expect(open.bounds == .bounded(minimum: 2, maximum: 4))
}
@Test func `every range keeps the bounds law`() {
    let counts: [Cardinal] = [0, 1, 2, 4, 5, 6, Cardinal(UInt.max - 1), .max]
    for count in counts {
        #expect(Cardinal.Laws.bounds(Cardinal(2)..<5, decide: count))
        #expect(Cardinal.Laws.bounds(Cardinal(5)..<5, decide: count))
        #expect(Cardinal.Laws.bounds(Cardinal(2)...5, decide: count))
        #expect(Cardinal.Laws.bounds(Cardinal(0)..., decide: count))
        #expect(Cardinal.Laws.bounds(Cardinal(5)..., decide: count))
        #expect(Cardinal.Laws.bounds(..<Cardinal(0), decide: count))
        #expect(Cardinal.Laws.bounds(..<Cardinal(5), decide: count))
        #expect(Cardinal.Laws.bounds(...Cardinal(0), decide: count))
        #expect(Cardinal.Laws.bounds(...Cardinal.max, decide: count))
    }
}
@Test func `every range continues after a count only below its maximum`() {
    let counts: [Cardinal] = [0, 1, 2, 4, 5, 6, Cardinal(UInt.max - 1), .max]
    for count in counts {
        #expect(Cardinal.Laws.continues(Cardinal(2)..<5, afterOnlyBelowItsMaximum: count))
        #expect(Cardinal.Laws.continues(Cardinal(5)..<5, afterOnlyBelowItsMaximum: count))
        #expect(Cardinal.Laws.continues(Cardinal(2)...5, afterOnlyBelowItsMaximum: count))
        #expect(Cardinal.Laws.continues(Cardinal(0)..., afterOnlyBelowItsMaximum: count))
        #expect(Cardinal.Laws.continues(Cardinal(5)..., afterOnlyBelowItsMaximum: count))
        #expect(Cardinal.Laws.continues(..<Cardinal(0), afterOnlyBelowItsMaximum: count))
        #expect(Cardinal.Laws.continues(..<Cardinal(5), afterOnlyBelowItsMaximum: count))
        #expect(Cardinal.Laws.continues(...Cardinal(0), afterOnlyBelowItsMaximum: count))
        #expect(Cardinal.Laws.continues(...Cardinal.max, afterOnlyBelowItsMaximum: count))
    }
}
