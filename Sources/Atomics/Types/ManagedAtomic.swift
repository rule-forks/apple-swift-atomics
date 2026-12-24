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
public class ManagedAtomic<Value: AtomicValue>
where Value.AtomicRepresentation.Value == Value {

    @usableFromInline
    internal var __storage: _Storage

    @inline(__always) @_alwaysEmitIntoClient
    public init(_ value: Value) {
        __storage = _Storage(value)
    }

    deinit {
        _ = unsafe _ptr.pointee.dispose()
    }
}

// SAFETY: every access to the storage is atomic, and what it holds is Sendable.
extension ManagedAtomic: @unchecked Sendable where Value: Sendable {}

extension ManagedAtomic {
    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func load(
        ordering: AtomicLoadOrdering
    ) -> Value {
        unsafe _Storage.atomicLoad(at: _ptr, ordering: ordering)
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func store(
        _ desired: __owned Value,
        ordering: AtomicStoreOrdering
    ) {
        unsafe _Storage.atomicStore(desired, at: _ptr, ordering: ordering)
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func exchange(
        _ desired: __owned Value,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        unsafe _Storage.atomicExchange(desired, at: _ptr, ordering: ordering)
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func compareExchange(
        expected: Value,
        desired: __owned Value,
        ordering: AtomicUpdateOrdering
    ) -> (exchanged: Bool, original: Value) {
        unsafe _Storage.atomicCompareExchange(
            expected: expected,
            desired: desired,
            at: _ptr,
            ordering: ordering
        )
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func compareExchange(
        expected: Value,
        desired: __owned Value,
        successOrdering: AtomicUpdateOrdering,
        failureOrdering: AtomicLoadOrdering
    ) -> (exchanged: Bool, original: Value) {
        unsafe _Storage.atomicCompareExchange(
            expected: expected,
            desired: desired,
            at: _ptr,
            successOrdering: successOrdering,
            failureOrdering: failureOrdering
        )
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func weakCompareExchange(
        expected: Value,
        desired: __owned Value,
        ordering: AtomicUpdateOrdering
    ) -> (exchanged: Bool, original: Value) {
        unsafe _Storage.atomicWeakCompareExchange(
            expected: expected,
            desired: desired,
            at: _ptr,
            ordering: ordering
        )
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func weakCompareExchange(
        expected: Value,
        desired: __owned Value,
        successOrdering: AtomicUpdateOrdering,
        failureOrdering: AtomicLoadOrdering
    ) -> (exchanged: Bool, original: Value) {
        unsafe _Storage.atomicWeakCompareExchange(
            expected: expected,
            desired: desired,
            at: _ptr,
            successOrdering: successOrdering,
            failureOrdering: failureOrdering
        )
    }
}

extension ManagedAtomic {

    @usableFromInline
    internal typealias _Storage = Value.AtomicRepresentation

    @_alwaysEmitIntoClient @inline(__always)
    internal var _ptr: UnsafeMutablePointer<_Storage> {
        unsafe _getUnsafePointerToStoredProperties(self)
            .assumingMemoryBound(to: _Storage.self)
    }
}
