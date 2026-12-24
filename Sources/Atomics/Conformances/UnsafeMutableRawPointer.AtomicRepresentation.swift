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

extension UnsafeMutableRawPointer: AtomicValue {
    @frozen
    public struct AtomicRepresentation {
        public typealias Value = UnsafeMutableRawPointer

        @usableFromInline
        internal typealias _Storage = _AtomicIntStorage

        @usableFromInline
        internal let _storage: _Storage

        @_transparent @_alwaysEmitIntoClient
        public init(_ value: Value) {
            _storage = unsafe Self._encode(value)
        }

        @_transparent @_alwaysEmitIntoClient
        public func dispose() -> Value {
            return unsafe Self._decode(_storage)
        }
    }
}

extension UnsafeMutableRawPointer.AtomicRepresentation {
    @_transparent @_alwaysEmitIntoClient
    @usableFromInline
    internal static func _extract(
        _ ptr: UnsafeMutablePointer<Self>
    ) -> UnsafeMutablePointer<_Storage> {
        return unsafe UnsafeMutableRawPointer(ptr)
            .assumingMemoryBound(to: _Storage.self)
    }
}

extension UnsafeMutableRawPointer.AtomicRepresentation {
    @_transparent @_alwaysEmitIntoClient
    internal static func _decode(_ storage: _Storage) -> Value {
        let bits = Int(storage._value)
        return unsafe UnsafeMutableRawPointer(bitPattern: bits)._forced
    }

    @_transparent @_alwaysEmitIntoClient
    internal static func _encode(_ value: Value) -> _Storage {
        let bits = Int(bitPattern: value)
        return _Storage(bits._value)
    }
}

extension UnsafeMutableRawPointer.AtomicRepresentation: @unsafe AtomicStorage {
    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicLoad(
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicLoadOrdering
    ) -> Value {
        unsafe _decode(_extract(pointer)._atomicLoad(ordering: ordering))
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicStore(
        _ desired: Value,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicStoreOrdering
    ) {
        unsafe _extract(pointer)._atomicStore(_encode(desired), ordering: ordering)
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicExchange(
        _ desired: Value,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        let v = unsafe _extract(pointer)._atomicExchange(
            _encode(desired),
            ordering: ordering
        )
        return unsafe _decode(v)
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicCompareExchange(
        expected: Value,
        desired: Value,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> (exchanged: Bool, original: Value) {
        let (exchanged, original) = unsafe _extract(pointer)._atomicCompareExchange(
            expected: _encode(expected),
            desired: _encode(desired),
            ordering: ordering
        )
        return unsafe (exchanged, _decode(original))
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicCompareExchange(
        expected: Value,
        desired: Value,
        at pointer: UnsafeMutablePointer<Self>,
        successOrdering: AtomicUpdateOrdering,
        failureOrdering: AtomicLoadOrdering
    ) -> (exchanged: Bool, original: Value) {
        let (exchanged, original) = unsafe _extract(pointer)._atomicCompareExchange(
            expected: _encode(expected),
            desired: _encode(desired),
            successOrdering: successOrdering,
            failureOrdering: failureOrdering
        )
        return unsafe (exchanged, _decode(original))
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicWeakCompareExchange(
        expected: Value,
        desired: Value,
        at pointer: UnsafeMutablePointer<Self>,
        successOrdering: AtomicUpdateOrdering,
        failureOrdering: AtomicLoadOrdering
    ) -> (exchanged: Bool, original: Value) {
        let (exchanged, original) = unsafe _extract(pointer)._atomicWeakCompareExchange(
            expected: _encode(expected),
            desired: _encode(desired),
            successOrdering: successOrdering,
            failureOrdering: failureOrdering
        )
        return unsafe (exchanged, _decode(original))
    }
}
