// Added by rule-forks. This file is not in the original.

import Atomics

// Compiles only while the fork keeps the module Synchronization out of the view of its users: Synchronization also
// declares `AtomicRepresentation` in these types, and the names below would be ambiguous.
struct Node {
    let next: UnsafeMutablePointer<UnsafeMutableRawPointer?.AtomicRepresentation>
    let count: Int.AtomicRepresentation
    let bits: UInt64.AtomicRepresentation
    let flag: Bool.AtomicRepresentation
}
