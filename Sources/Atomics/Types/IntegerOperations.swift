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

extension UnsafeAtomic where Value: AtomicInteger {
    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func loadThenWrappingIncrement(
        by operand: Value = 1,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        unsafe _Storage.atomicLoadThenWrappingIncrement(
            by: operand,
            at: _ptr,
            ordering: ordering
        )
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func loadThenWrappingDecrement(
        by operand: Value = 1,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        unsafe _Storage.atomicLoadThenWrappingDecrement(
            by: operand,
            at: _ptr,
            ordering: ordering
        )
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func loadThenBitwiseAnd(
        with operand: Value,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        unsafe _Storage.atomicLoadThenBitwiseAnd(
            with: operand,
            at: _ptr,
            ordering: ordering
        )
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func loadThenBitwiseOr(
        with operand: Value,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        unsafe _Storage.atomicLoadThenBitwiseOr(
            with: operand,
            at: _ptr,
            ordering: ordering
        )
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func loadThenBitwiseXor(
        with operand: Value,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        unsafe _Storage.atomicLoadThenBitwiseXor(
            with: operand,
            at: _ptr,
            ordering: ordering
        )
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func wrappingIncrementThenLoad(
        by operand: Value = 1,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        let original = unsafe _Storage.atomicLoadThenWrappingIncrement(
            by: operand,
            at: _ptr,
            ordering: ordering
        )
        return original &+ operand
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func wrappingDecrementThenLoad(
        by operand: Value = 1,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        let original = unsafe _Storage.atomicLoadThenWrappingDecrement(
            by: operand,
            at: _ptr,
            ordering: ordering
        )
        return original &- operand
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func bitwiseAndThenLoad(
        with operand: Value,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        let original = unsafe _Storage.atomicLoadThenBitwiseAnd(
            with: operand,
            at: _ptr,
            ordering: ordering
        )
        return original & operand
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func bitwiseOrThenLoad(
        with operand: Value,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        let original = unsafe _Storage.atomicLoadThenBitwiseOr(
            with: operand,
            at: _ptr,
            ordering: ordering
        )
        return original | operand
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func bitwiseXorThenLoad(
        with operand: Value,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        let original = unsafe _Storage.atomicLoadThenBitwiseXor(
            with: operand,
            at: _ptr,
            ordering: ordering
        )
        return original ^ operand
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func wrappingIncrement(
        by operand: Value = 1,
        ordering: AtomicUpdateOrdering
    ) {
        _ = unsafe _Storage.atomicLoadThenWrappingIncrement(
            by: operand,
            at: _ptr,
            ordering: ordering
        )
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func wrappingDecrement(
        by operand: Value = 1,
        ordering: AtomicUpdateOrdering
    ) {
        _ = unsafe _Storage.atomicLoadThenWrappingDecrement(
            by: operand,
            at: _ptr,
            ordering: ordering
        )
    }
}
extension ManagedAtomic where Value: AtomicInteger {
    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func loadThenWrappingIncrement(
        by operand: Value = 1,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        unsafe _Storage.atomicLoadThenWrappingIncrement(
            by: operand,
            at: _ptr,
            ordering: ordering
        )
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func loadThenWrappingDecrement(
        by operand: Value = 1,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        unsafe _Storage.atomicLoadThenWrappingDecrement(
            by: operand,
            at: _ptr,
            ordering: ordering
        )
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func loadThenBitwiseAnd(
        with operand: Value,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        unsafe _Storage.atomicLoadThenBitwiseAnd(
            with: operand,
            at: _ptr,
            ordering: ordering
        )
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func loadThenBitwiseOr(
        with operand: Value,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        unsafe _Storage.atomicLoadThenBitwiseOr(
            with: operand,
            at: _ptr,
            ordering: ordering
        )
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func loadThenBitwiseXor(
        with operand: Value,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        unsafe _Storage.atomicLoadThenBitwiseXor(
            with: operand,
            at: _ptr,
            ordering: ordering
        )
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func wrappingIncrementThenLoad(
        by operand: Value = 1,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        let original = unsafe _Storage.atomicLoadThenWrappingIncrement(
            by: operand,
            at: _ptr,
            ordering: ordering
        )
        return original &+ operand
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func wrappingDecrementThenLoad(
        by operand: Value = 1,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        let original = unsafe _Storage.atomicLoadThenWrappingDecrement(
            by: operand,
            at: _ptr,
            ordering: ordering
        )
        return original &- operand
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func bitwiseAndThenLoad(
        with operand: Value,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        let original = unsafe _Storage.atomicLoadThenBitwiseAnd(
            with: operand,
            at: _ptr,
            ordering: ordering
        )
        return original & operand
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func bitwiseOrThenLoad(
        with operand: Value,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        let original = unsafe _Storage.atomicLoadThenBitwiseOr(
            with: operand,
            at: _ptr,
            ordering: ordering
        )
        return original | operand
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func bitwiseXorThenLoad(
        with operand: Value,
        ordering: AtomicUpdateOrdering
    ) -> Value {
        let original = unsafe _Storage.atomicLoadThenBitwiseXor(
            with: operand,
            at: _ptr,
            ordering: ordering
        )
        return original ^ operand
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func wrappingIncrement(
        by operand: Value = 1,
        ordering: AtomicUpdateOrdering
    ) {
        _ = unsafe _Storage.atomicLoadThenWrappingIncrement(
            by: operand,
            at: _ptr,
            ordering: ordering
        )
    }

    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    public func wrappingDecrement(
        by operand: Value = 1,
        ordering: AtomicUpdateOrdering
    ) {
        _ = unsafe _Storage.atomicLoadThenWrappingDecrement(
            by: operand,
            at: _ptr,
            ordering: ordering
        )
    }
}
