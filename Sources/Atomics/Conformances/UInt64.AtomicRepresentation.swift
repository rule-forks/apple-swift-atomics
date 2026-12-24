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

extension UInt64: AtomicValue {
    @frozen
    public struct AtomicRepresentation {
        public typealias Value = UInt64

        @usableFromInline
        internal typealias _Storage = _AtomicInt64Storage

        @usableFromInline
        internal var _storage: _Storage

        @_transparent @_alwaysEmitIntoClient
        public init(_ value: Value) {
            _storage = Self._encode(value)
        }

        @_transparent @_alwaysEmitIntoClient
        public func dispose() -> Value {
            return Self._decode(_storage)
        }
    }
}

extension UInt64.AtomicRepresentation {
    @_transparent @_alwaysEmitIntoClient
    static func _decode(_ storage: _Storage) -> Value {
        return Value(storage._value)
    }

    @_transparent @_alwaysEmitIntoClient
    static func _encode(_ value: Value) -> _Storage {
        return _Storage(value._value)
    }
}

extension UInt64.AtomicRepresentation: AtomicStorage {
    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicLoad(
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicLoadOrdering
    ) -> UInt64 {
        let r = unsafe pointer._extract._atomicLoad(ordering: ordering)
        return Self._decode(r)
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicStore(
        _ desired: UInt64,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicStoreOrdering
    ) {
        unsafe pointer._extract._atomicStore(
            Self._encode(desired),
            ordering: ordering
        )
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicExchange(
        _ desired: UInt64,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> UInt64 {
        let r = unsafe pointer._extract._atomicExchange(
            Self._encode(desired),
            ordering: ordering
        )
        return Self._decode(r)
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicCompareExchange(
        expected: UInt64,
        desired: UInt64,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> (exchanged: Bool, original: UInt64) {
        let r = unsafe pointer._extract._atomicCompareExchange(
            expected: Self._encode(expected),
            desired: Self._encode(desired),
            ordering: ordering
        )
        return (r.exchanged, Self._decode(r.original))
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicCompareExchange(
        expected: UInt64,
        desired: UInt64,
        at pointer: UnsafeMutablePointer<Self>,
        successOrdering: AtomicUpdateOrdering,
        failureOrdering: AtomicLoadOrdering
    ) -> (exchanged: Bool, original: UInt64) {
        let r = unsafe pointer._extract._atomicCompareExchange(
            expected: Self._encode(expected),
            desired: Self._encode(desired),
            successOrdering: successOrdering,
            failureOrdering: failureOrdering
        )
        return (r.exchanged, Self._decode(r.original))
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicWeakCompareExchange(
        expected: UInt64,
        desired: UInt64,
        at pointer: UnsafeMutablePointer<Self>,
        successOrdering: AtomicUpdateOrdering,
        failureOrdering: AtomicLoadOrdering
    ) -> (exchanged: Bool, original: UInt64) {
        let r = unsafe pointer._extract._atomicWeakCompareExchange(
            expected: Self._encode(expected),
            desired: Self._encode(desired),
            successOrdering: successOrdering,
            failureOrdering: failureOrdering
        )
        return (r.exchanged, Self._decode(r.original))
    }
}

extension UInt64.AtomicRepresentation: AtomicIntegerStorage {
    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @discardableResult
    @unsafe public static func atomicLoadThenWrappingIncrement(
        by operand: UInt64 = 1,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> UInt64 {
        let r = unsafe pointer._extract._atomicLoadThenWrappingIncrement(
            by: Self._encode(operand),
            ordering: ordering
        )
        return Self._decode(r)
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @discardableResult
    @unsafe public static func atomicLoadThenWrappingDecrement(
        by operand: UInt64 = 1,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> UInt64 {
        let r = unsafe pointer._extract._atomicLoadThenWrappingDecrement(
            by: Self._encode(operand),
            ordering: ordering
        )
        return Self._decode(r)
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @discardableResult
    @unsafe public static func atomicLoadThenBitwiseAnd(
        with operand: UInt64 = 1,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> UInt64 {
        let r = unsafe pointer._extract._atomicLoadThenBitwiseAnd(
            with: Self._encode(operand),
            ordering: ordering
        )
        return Self._decode(r)
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @discardableResult
    @unsafe public static func atomicLoadThenBitwiseOr(
        with operand: UInt64 = 1,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> UInt64 {
        let r = unsafe pointer._extract._atomicLoadThenBitwiseOr(
            with: Self._encode(operand),
            ordering: ordering
        )
        return Self._decode(r)
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @discardableResult
    @unsafe public static func atomicLoadThenBitwiseXor(
        with operand: UInt64 = 1,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> UInt64 {
        let r = unsafe pointer._extract._atomicLoadThenBitwiseXor(
            with: Self._encode(operand),
            ordering: ordering
        )
        return Self._decode(r)
    }

}
