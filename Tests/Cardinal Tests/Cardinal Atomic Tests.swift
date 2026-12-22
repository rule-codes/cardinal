import Cardinal
import Synchronization
import Testing

@Test
func `an atomic cardinal keeps the count it is given`() {
    let atomic = Atomic<Cardinal>(Cardinal(3))
    #expect(atomic.load(ordering: .relaxed) == Cardinal(3))
    atomic.store(.max, ordering: .relaxed)
    #expect(atomic.load(ordering: .relaxed) == .max)
}
