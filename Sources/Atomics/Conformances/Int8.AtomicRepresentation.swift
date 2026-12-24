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

extension Int8: AtomicValue {
    @frozen
    public struct AtomicRepresentation {
        public typealias Value = Int8

        @usableFromInline
        internal typealias _Storage = _AtomicInt8Storage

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

extension UnsafeMutablePointer
where Pointee == Int8.AtomicRepresentation {
    @_transparent @_alwaysEmitIntoClient
    internal var _extract: UnsafeMutablePointer<Pointee._Storage> {
        unsafe UnsafeMutableRawPointer(self).assumingMemoryBound(to: Pointee._Storage.self)
    }
}

extension Int8.AtomicRepresentation {
    @_transparent @_alwaysEmitIntoClient
    static func _decode(_ storage: _Storage) -> Value {
        return Value(storage._value)
    }

    @_transparent @_alwaysEmitIntoClient
    static func _encode(_ value: Value) -> _Storage {
        return _Storage(value._value)
    }
}

extension Int8.AtomicRepresentation: AtomicStorage {
    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicLoad(
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicLoadOrdering
    ) -> Int8 {
        let r = unsafe pointer._extract._atomicLoad(ordering: ordering)
        return Self._decode(r)
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicStore(
        _ desired: Int8,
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
        _ desired: Int8,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> Int8 {
        let r = unsafe pointer._extract._atomicExchange(
            Self._encode(desired),
            ordering: ordering
        )
        return Self._decode(r)
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicCompareExchange(
        expected: Int8,
        desired: Int8,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> (exchanged: Bool, original: Int8) {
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
        expected: Int8,
        desired: Int8,
        at pointer: UnsafeMutablePointer<Self>,
        successOrdering: AtomicUpdateOrdering,
        failureOrdering: AtomicLoadOrdering
    ) -> (exchanged: Bool, original: Int8) {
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
        expected: Int8,
        desired: Int8,
        at pointer: UnsafeMutablePointer<Self>,
        successOrdering: AtomicUpdateOrdering,
        failureOrdering: AtomicLoadOrdering
    ) -> (exchanged: Bool, original: Int8) {
        let r = unsafe pointer._extract._atomicWeakCompareExchange(
            expected: Self._encode(expected),
            desired: Self._encode(desired),
            successOrdering: successOrdering,
            failureOrdering: failureOrdering
        )
        return (r.exchanged, Self._decode(r.original))
    }
}

extension Int8: AtomicInteger {}

extension Int8.AtomicRepresentation: AtomicIntegerStorage {
    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @discardableResult
    @unsafe public static func atomicLoadThenWrappingIncrement(
        by operand: Int8 = 1,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> Int8 {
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
        by operand: Int8 = 1,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> Int8 {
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
        with operand: Int8 = 1,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> Int8 {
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
        with operand: Int8 = 1,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> Int8 {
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
        with operand: Int8 = 1,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> Int8 {
        let r = unsafe pointer._extract._atomicLoadThenBitwiseXor(
            with: Self._encode(operand),
            ordering: ordering
        )
        return Self._decode(r)
    }

}

extension UnsafeMutablePointer
where Pointee == Int16.AtomicRepresentation {
    @_transparent @_alwaysEmitIntoClient
    internal var _extract: UnsafeMutablePointer<Pointee._Storage> {
        unsafe UnsafeMutableRawPointer(self).assumingMemoryBound(to: Pointee._Storage.self)
    }
}

extension Int16: AtomicInteger {}

extension UnsafeMutablePointer
where Pointee == Int32.AtomicRepresentation {
    @_transparent @_alwaysEmitIntoClient
    internal var _extract: UnsafeMutablePointer<Pointee._Storage> {
        unsafe UnsafeMutableRawPointer(self).assumingMemoryBound(to: Pointee._Storage.self)
    }
}

extension Int32: AtomicInteger {}

extension UnsafeMutablePointer
where Pointee == Int64.AtomicRepresentation {
    @_transparent @_alwaysEmitIntoClient
    internal var _extract: UnsafeMutablePointer<Pointee._Storage> {
        unsafe UnsafeMutableRawPointer(self).assumingMemoryBound(to: Pointee._Storage.self)
    }
}

extension Int64: AtomicInteger {}

extension UnsafeMutablePointer
where Pointee == UInt8.AtomicRepresentation {
    @_transparent @_alwaysEmitIntoClient
    internal var _extract: UnsafeMutablePointer<Pointee._Storage> {
        unsafe UnsafeMutableRawPointer(self).assumingMemoryBound(to: Pointee._Storage.self)
    }
}

extension UInt8: AtomicInteger {}

extension UnsafeMutablePointer
where Pointee == UInt16.AtomicRepresentation {
    @_transparent @_alwaysEmitIntoClient
    internal var _extract: UnsafeMutablePointer<Pointee._Storage> {
        unsafe UnsafeMutableRawPointer(self).assumingMemoryBound(to: Pointee._Storage.self)
    }
}

extension UInt16: AtomicInteger {}

extension UnsafeMutablePointer
where Pointee == UInt32.AtomicRepresentation {
    @_transparent @_alwaysEmitIntoClient
    internal var _extract: UnsafeMutablePointer<Pointee._Storage> {
        unsafe UnsafeMutableRawPointer(self).assumingMemoryBound(to: Pointee._Storage.self)
    }
}

extension UInt32: AtomicInteger {}

extension UnsafeMutablePointer
where Pointee == UInt64.AtomicRepresentation {
    @_transparent @_alwaysEmitIntoClient
    internal var _extract: UnsafeMutablePointer<Pointee._Storage> {
        unsafe UnsafeMutableRawPointer(self).assumingMemoryBound(to: Pointee._Storage.self)
    }
}

extension UInt64: AtomicInteger {}

extension UnsafeMutablePointer
where Pointee == Int.AtomicRepresentation {
    @_transparent @_alwaysEmitIntoClient
    internal var _extract: UnsafeMutablePointer<Pointee._Storage> {
        unsafe UnsafeMutableRawPointer(self).assumingMemoryBound(to: Pointee._Storage.self)
    }
}

extension Int: AtomicInteger {}

extension UnsafeMutablePointer
where Pointee == UInt.AtomicRepresentation {
    @_transparent @_alwaysEmitIntoClient
    internal var _extract: UnsafeMutablePointer<Pointee._Storage> {
        unsafe UnsafeMutableRawPointer(self).assumingMemoryBound(to: Pointee._Storage.self)
    }
}

extension UInt: AtomicInteger {}

extension UnsafeMutablePointer
where Pointee == DoubleWord.AtomicRepresentation {
    @_transparent @_alwaysEmitIntoClient
    internal var _extract: UnsafeMutablePointer<Pointee._Storage> {
        unsafe UnsafeMutableRawPointer(self).assumingMemoryBound(to: Pointee._Storage.self)
    }
}
