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
public struct AtomicOptionalReferenceStorage<Instance: AnyObject> {
    @usableFromInline
    internal var _storage: _AtomicReferenceStorage

    @inlinable
    public init(_ value: __owned Instance?) {
        _storage = .init(value)
    }
}

extension AtomicOptionalReferenceStorage {
    @inlinable @inline(__always)
    @_alwaysEmitIntoClient
    static func _extract(
        _ ptr: UnsafeMutablePointer<Self>
    ) -> UnsafeMutablePointer<_AtomicReferenceStorage> {
        return unsafe UnsafeMutableRawPointer(ptr)
            .assumingMemoryBound(to: _AtomicReferenceStorage.self)
    }
}

extension AtomicOptionalReferenceStorage: AtomicStorage {
    public typealias Value = Instance?

    @inlinable @inline(__always)
    @_alwaysEmitIntoClient
    @_semantics("atomics.requires_constant_orderings")
    @unsafe public static func atomicLoad(
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicLoadOrdering
    ) -> Instance? {
        let result = unsafe _AtomicReferenceStorage.atomicLoad(at: Self._extract(pointer))
        guard let r = result else { return nil }
        return unsafe unsafeDowncast(r, to: Instance.self)
    }

    @inlinable @inline(__always)
    @_alwaysEmitIntoClient
    @_semantics("atomics.requires_constant_orderings")
    @unsafe public static func atomicStore(
        _ desired: __owned Instance?,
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
        _ desired: __owned Instance?,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> Instance? {
        let result = unsafe _AtomicReferenceStorage.atomicExchange(
            desired,
            at: _extract(pointer)
        )
        guard let r = result else { return nil }
        return unsafe unsafeDowncast(r, to: Instance.self)
    }

    @inlinable @inline(__always)
    @_alwaysEmitIntoClient
    @_semantics("atomics.requires_constant_orderings")
    @unsafe public static func atomicCompareExchange(
        expected: Instance?,
        desired: __owned Instance?,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> (exchanged: Bool, original: Instance?) {
        let result = unsafe _AtomicReferenceStorage.atomicCompareExchange(
            expected: expected,
            desired: desired,
            at: _extract(pointer)
        )
        guard let original = result.original else { return (result.exchanged, nil) }
        return unsafe (result.exchanged, unsafeDowncast(original, to: Instance.self))
    }

    @inlinable @inline(__always)
    @_alwaysEmitIntoClient
    @_semantics("atomics.requires_constant_orderings")
    @unsafe public static func atomicCompareExchange(
        expected: Instance?,
        desired: __owned Instance?,
        at pointer: UnsafeMutablePointer<Self>,
        successOrdering: AtomicUpdateOrdering,
        failureOrdering: AtomicLoadOrdering
    ) -> (exchanged: Bool, original: Instance?) {
        let result = unsafe _AtomicReferenceStorage.atomicCompareExchange(
            expected: expected,
            desired: desired,
            at: _extract(pointer)
        )
        guard let original = result.original else { return (result.exchanged, nil) }
        return unsafe (result.exchanged, unsafeDowncast(original, to: Instance.self))
    }

    @inlinable @inline(__always)
    @_alwaysEmitIntoClient
    @_semantics("atomics.requires_constant_orderings")
    @unsafe public static func atomicWeakCompareExchange(
        expected: Instance?,
        desired: __owned Instance?,
        at pointer: UnsafeMutablePointer<Self>,
        successOrdering: AtomicUpdateOrdering,
        failureOrdering: AtomicLoadOrdering
    ) -> (exchanged: Bool, original: Instance?) {
        let result = unsafe _AtomicReferenceStorage.atomicCompareExchange(
            expected: expected,
            desired: desired,
            at: _extract(pointer)
        )
        guard let original = result.original else { return (result.exchanged, nil) }
        return unsafe (result.exchanged, unsafeDowncast(original, to: Instance.self))
    }
}

extension AtomicOptionalReferenceStorage {

    @inlinable
    public func dispose() -> Instance? {
        guard let value = _storage.dispose() else { return nil }
        return unsafe unsafeDowncast(value, to: Instance.self)
    }
}
