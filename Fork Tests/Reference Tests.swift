// Added by rule-forks. This file is not in the original.

import Atomics
import Testing

@Suite
struct `Strong references of the fork` {
    @Test
    func `the storage has the size and the alignment of the original`() {
        #expect(MemoryLayout<AtomicReferenceStorage<Leaf>>.size == 2 * MemoryLayout<UInt>.size)
        #expect(MemoryLayout<AtomicReferenceStorage<Leaf>>.alignment == 2 * MemoryLayout<UInt>.size)
        #expect(MemoryLayout<AtomicOptionalReferenceStorage<Leaf>>.stride == 2 * MemoryLayout<UInt>.size)
    }

    @Test
    func `each operation keeps one reference for the cell and releases the one it replaces`() {
        let ended = ManagedAtomic<Int>(0)
        func leaf() -> Leaf { Leaf { ended.wrappingIncrement(ordering: .relaxed) } }
        do {
            let cell = ManagedAtomic<Leaf?>(leaf())
            cell.store(leaf(), ordering: .releasing)
            #expect(ended.load(ordering: .relaxed) == 1)
            #expect(!cell.compareExchange(expected: nil, desired: leaf(), ordering: .relaxed).exchanged)
            #expect(ended.load(ordering: .relaxed) == 2)
            #expect(cell.exchange(nil, ordering: .acquiring) != nil)
            #expect(ended.load(ordering: .relaxed) == 3)
            #expect(cell.compareExchange(expected: nil, desired: leaf(), ordering: .relaxed).exchanged)
        }
        #expect(ended.load(ordering: .relaxed) == 4)
    }

    @Test
    func `destroy gives the reference back`() {
        let ended = ManagedAtomic<Int>(0)
        do {
            let cell = UnsafeAtomic<Leaf>.create(Leaf { ended.wrappingIncrement(ordering: .relaxed) })
            let present = cell.destroy()
            #expect(ended.load(ordering: .relaxed) == 0)
            _ = consume present
        }
        #expect(ended.load(ordering: .relaxed) == 1)
    }
}
