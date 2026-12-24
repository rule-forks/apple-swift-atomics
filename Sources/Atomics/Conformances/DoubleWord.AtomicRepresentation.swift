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

extension DoubleWord: AtomicValue {
    @frozen
    public struct AtomicRepresentation {
        public typealias Value = DoubleWord

        @usableFromInline
        internal typealias _Storage = _AtomicDoubleWordStorage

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

extension DoubleWord.AtomicRepresentation {
    @_transparent @_alwaysEmitIntoClient
    static func _decode(_ storage: _Storage) -> Value {
        return Value(storage._value)
    }

    @_transparent @_alwaysEmitIntoClient
    static func _encode(_ value: Value) -> _Storage {
        return _Storage(value._value)
    }
}

extension DoubleWord.AtomicRepresentation: AtomicStorage {
    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicLoad(
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicLoadOrdering
    ) -> DoubleWord {
        let r = unsafe pointer._extract._atomicLoad(ordering: ordering)
        return Self._decode(r)
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicStore(
        _ desired: DoubleWord,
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
        _ desired: DoubleWord,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> DoubleWord {
        let r = unsafe pointer._extract._atomicExchange(
            Self._encode(desired),
            ordering: ordering
        )
        return Self._decode(r)
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicCompareExchange(
        expected: DoubleWord,
        desired: DoubleWord,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> (exchanged: Bool, original: DoubleWord) {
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
        expected: DoubleWord,
        desired: DoubleWord,
        at pointer: UnsafeMutablePointer<Self>,
        successOrdering: AtomicUpdateOrdering,
        failureOrdering: AtomicLoadOrdering
    ) -> (exchanged: Bool, original: DoubleWord) {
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
        expected: DoubleWord,
        desired: DoubleWord,
        at pointer: UnsafeMutablePointer<Self>,
        successOrdering: AtomicUpdateOrdering,
        failureOrdering: AtomicLoadOrdering
    ) -> (exchanged: Bool, original: DoubleWord) {
        let r = unsafe pointer._extract._atomicWeakCompareExchange(
            expected: Self._encode(expected),
            desired: Self._encode(desired),
            successOrdering: successOrdering,
            failureOrdering: failureOrdering
        )
        return (r.exchanged, Self._decode(r.original))
    }
}
