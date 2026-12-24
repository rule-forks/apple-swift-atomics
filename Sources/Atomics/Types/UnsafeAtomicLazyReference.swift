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

@frozen
@safe
public struct UnsafeAtomicLazyReference<Instance: AnyObject> {

    @usableFromInline
    internal let _ptr: UnsafeMutablePointer<_Rep>

    @_transparent
    @unsafe public init(@_nonEphemeral at pointer: UnsafeMutablePointer<Storage>) {
        unsafe _ptr = unsafe UnsafeMutableRawPointer(pointer).assumingMemoryBound(to: _Rep.self)
    }
}

// SAFETY: every access to the storage is atomic, and what it holds is Sendable.
extension UnsafeAtomicLazyReference: @unchecked Sendable
where Instance: Sendable {}

extension UnsafeAtomicLazyReference {
    @inlinable
    public static func create() -> Self {
        let ptr = UnsafeMutablePointer<Storage>.allocate(capacity: 1)
        unsafe ptr.initialize(to: Storage())
        return unsafe Self(at: ptr)
    }

    @discardableResult
    @inlinable
    public func destroy() -> Value {
        let address = unsafe UnsafeMutableRawPointer(_ptr)
            .assumingMemoryBound(to: Storage.self)
        defer { unsafe address.deallocate() }
        return unsafe address.pointee.dispose()
    }
}

extension UnsafeAtomicLazyReference {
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

extension UnsafeAtomicLazyReference {
    public typealias Value = Instance?

    @usableFromInline
    internal typealias _Rep = Optional<Unmanaged<Instance>>.AtomicRepresentation
}
