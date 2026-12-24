// ===----------------------------------------------------------------------===//
//
// This source file is part of the Swift Atomics open source project
//
// Copyright (c) 2020 - 2025 Apple Inc. and the Swift project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See https://swift.org/LICENSE.txt for license information
// See https://swift.org/CONTRIBUTORS.txt for the list of Swift project authors
//
// ===----------------------------------------------------------------------===//

// Changed by rule-forks from the original. The changes are in the history of this repository.

@frozen
public struct AtomicReferenceStorage<Value: AnyObject> {
    @usableFromInline
    internal var _storage: _AtomicReferenceStorage

    @inlinable
    public init(_ value: __owned Value) {
        _storage = .init(value)
    }
}

extension AtomicReferenceStorage {
    @inlinable @inline(__always)
    @_alwaysEmitIntoClient
    static func _extract(
        _ ptr: UnsafeMutablePointer<Self>
    ) -> UnsafeMutablePointer<_AtomicReferenceStorage> {
        return unsafe UnsafeMutableRawPointer(ptr)
            .assumingMemoryBound(to: _AtomicReferenceStorage.self)
    }
}

extension AtomicReferenceStorage: AtomicStorage {
    @inlinable @inline(__always)
    @_alwaysEmitIntoClient
    @_semantics("atomics.requires_constant_orderings")
    @unsafe public static func atomicLoad(
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicLoadOrdering
    ) -> Value {
        let result = unsafe _AtomicReferenceStorage.atomicLoad(at: Self._extract(pointer))
        return unsafe unsafeDowncast(result._forced, to: Value.self)
    }

    @inlinable @inline(__always)
    @_alwaysEmitIntoClient
    @_semantics("atomics.requires_constant_orderings")
    @unsafe public static func atomicStore(
        _ desired: __owned Value,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicStoreOrdering
    ) {
        _ = unsafe _AtomicReferenceStorage.atomicExchange(
            desired,
            at: _extract(pointer)
        )
    }

    @inlinable @inline(__always)
    @_alwaysEmitIntoClient
    @_semantics("atomics.requires_constant_orderings")
    @unsafe public static func atomicExchange(
        _ desired: __owned Value,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        let result = unsafe _AtomicReferenceStorage.atomicExchange(
            desired,
            at: _extract(pointer)
        )
        return unsafe unsafeDowncast(result._forced, to: Value.self)
    }

    @inlinable @inline(__always)
    @_alwaysEmitIntoClient
    @_semantics("atomics.requires_constant_orderings")
    @unsafe public static func atomicCompareExchange(
        expected: Value,
        desired: __owned Value,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> (exchanged: Bool, original: Value) {
        let result = unsafe _AtomicReferenceStorage.atomicCompareExchange(
            expected: expected,
            desired: desired,
            at: _extract(pointer)
        )
        return unsafe (result.exchanged, unsafeDowncast(result.original._forced, to: Value.self))
    }

    @inlinable @inline(__always)
    @_alwaysEmitIntoClient
    @_semantics("atomics.requires_constant_orderings")
    @unsafe public static func atomicCompareExchange(
        expected: Value,
        desired: __owned Value,
        at pointer: UnsafeMutablePointer<Self>,
        successOrdering: AtomicUpdateOrdering,
        failureOrdering: AtomicLoadOrdering
    ) -> (exchanged: Bool, original: Value) {
        let result = unsafe _AtomicReferenceStorage.atomicCompareExchange(
            expected: expected,
            desired: desired,
            at: _extract(pointer)
        )
        return unsafe (result.exchanged, unsafeDowncast(result.original._forced, to: Value.self))
    }

    @inlinable @inline(__always)
    @_alwaysEmitIntoClient
    @_semantics("atomics.requires_constant_orderings")
    @unsafe public static func atomicWeakCompareExchange(
        expected: Value,
        desired: __owned Value,
        at pointer: UnsafeMutablePointer<Self>,
        successOrdering: AtomicUpdateOrdering,
        failureOrdering: AtomicLoadOrdering
    ) -> (exchanged: Bool, original: Value) {
        let result = unsafe _AtomicReferenceStorage.atomicCompareExchange(
            expected: expected,
            desired: desired,
            at: _extract(pointer)
        )
        return unsafe (result.exchanged, unsafeDowncast(result.original._forced, to: Value.self))
    }
}

extension AtomicReferenceStorage {

    @inlinable
    public func dispose() -> Value {
        return unsafe unsafeDowncast(_storage.dispose()._forced, to: Value.self)
    }
}
