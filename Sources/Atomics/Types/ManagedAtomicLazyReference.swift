// ===----------------------------------------------------------------------===//
//
// This source file is part of the Swift Atomics open source project
//
// Copyright (c) 2020 - 2023 Apple Inc. and the Swift project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See https://swift.org/LICENSE.txt for license information
// See https://swift.org/CONTRIBUTORS.txt for the list of Swift project authors
//
// ===----------------------------------------------------------------------===//

// Changed by rule-forks from the original. The changes are in the history of this repository.

@_fixed_layout
public class ManagedAtomicLazyReference<Instance: AnyObject> {

    @usableFromInline
    internal let _storage: _Rep

    @inlinable
    public init() {
        _storage = unsafe _Rep(nil)
    }

    deinit {
        if let unmanaged = unsafe _ptr.pointee.dispose() {
            unsafe unmanaged.release()
        }
    }
}

// SAFETY: every access to the storage is atomic, and what it holds is Sendable.
extension ManagedAtomicLazyReference: @unchecked Sendable
where Instance: Sendable {}

extension ManagedAtomicLazyReference {
    public func storeIfNilThenLoad(_ desired: __owned Instance) -> Instance {
        let desiredUnmanaged = unsafe Unmanaged.passRetained(desired)
        let (exchanged, current) = unsafe _Rep.atomicCompareExchange(
            expected: nil,
            desired: desiredUnmanaged,
            at: _ptr,
            ordering: .acquiringAndReleasing
        )
        if !exchanged {
            unsafe desiredUnmanaged.release()
            return unsafe current._forced.takeUnretainedValue()
        }
        return unsafe desiredUnmanaged.takeUnretainedValue()
    }

    public func load() -> Instance? {
        let value = unsafe _Rep.atomicLoad(at: _ptr, ordering: .acquiring)
        return unsafe value?.takeUnretainedValue()
    }
}

extension ManagedAtomicLazyReference {
    public typealias Value = Instance?

    @usableFromInline
    internal typealias _Rep = Optional<Unmanaged<Instance>>.AtomicRepresentation

    @_alwaysEmitIntoClient @inline(__always)
    internal var _ptr: UnsafeMutablePointer<_Rep> {
        unsafe _getUnsafePointerToStoredProperties(self).assumingMemoryBound(to: _Rep.self)
    }
}
