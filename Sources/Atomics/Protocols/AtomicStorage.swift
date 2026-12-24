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

public protocol AtomicStorage {
    associatedtype Value

    init(_ value: __owned Value)

    __consuming func dispose() -> Value

    @_semantics("atomics.requires_constant_orderings")
    @unsafe static func atomicLoad(
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicLoadOrdering
    ) -> Value

    @_semantics("atomics.requires_constant_orderings")
    @unsafe static func atomicStore(
        _ desired: __owned Value,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicStoreOrdering
    )

    @_semantics("atomics.requires_constant_orderings")
    @unsafe static func atomicExchange(
        _ desired: __owned Value,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> Value

    @_semantics("atomics.requires_constant_orderings")
    @unsafe static func atomicCompareExchange(
        expected: Value,
        desired: __owned Value,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> (exchanged: Bool, original: Value)

    @_semantics("atomics.requires_constant_orderings")
    @unsafe static func atomicCompareExchange(
        expected: Value,
        desired: __owned Value,
        at pointer: UnsafeMutablePointer<Self>,
        successOrdering: AtomicUpdateOrdering,
        failureOrdering: AtomicLoadOrdering
    ) -> (exchanged: Bool, original: Value)

    @_semantics("atomics.requires_constant_orderings")
    @unsafe static func atomicWeakCompareExchange(
        expected: Value,
        desired: __owned Value,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> (exchanged: Bool, original: Value)

    @_semantics("atomics.requires_constant_orderings")
    @unsafe static func atomicWeakCompareExchange(
        expected: Value,
        desired: __owned Value,
        at pointer: UnsafeMutablePointer<Self>,
        successOrdering: AtomicUpdateOrdering,
        failureOrdering: AtomicLoadOrdering
    ) -> (exchanged: Bool, original: Value)
}

extension AtomicStorage {
    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicCompareExchange(
        expected: Value,
        desired: __owned Value,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> (exchanged: Bool, original: Value) {
        unsafe atomicCompareExchange(
            expected: expected,
            desired: desired,
            at: pointer,
            successOrdering: ordering,
            failureOrdering: ._failureOrdering(for: ordering)
        )
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    @unsafe public static func atomicWeakCompareExchange(
        expected: Value,
        desired: __owned Value,
        at pointer: UnsafeMutablePointer<Self>,
        ordering: AtomicUpdateOrdering
    ) -> (exchanged: Bool, original: Value) {
        unsafe atomicWeakCompareExchange(
            expected: expected,
            desired: desired,
            at: pointer,
            successOrdering: ordering,
            failureOrdering: ._failureOrdering(for: ordering)
        )
    }
}
