// ===----------------------------------------------------------------------===//
//
// This source file is part of the Swift.org open source project
//
// Copyright (c) 2023 - 2025 Apple Inc. and the Swift project authors
// Licensed under Apache License v2.0 with Runtime Library Exception
//
// See https://swift.org/LICENSE.txt for license information
// See https://swift.org/CONTRIBUTORS.txt for the list of Swift project authors
//
// ===----------------------------------------------------------------------===//

// Changed by rule-forks from the original. The changes are in the history of this repository.

public import Builtin

@usableFromInline
@frozen
@_alignment(4)
internal struct _AtomicInt32Storage {
    @usableFromInline
    internal var _value: Builtin.Int32

    @_alwaysEmitIntoClient @_transparent
    internal init(_ value: Builtin.Int32) {
        self._value = value
    }
}

extension UnsafeMutablePointer where Pointee == _AtomicInt32Storage {
    @_semantics("atomics.requires_constant_orderings")
    @_alwaysEmitIntoClient
    @_transparent
    internal func _atomicLoad(ordering: AtomicLoadOrdering) -> _AtomicInt32Storage {
        switch ordering {
        case .relaxed:
            return _AtomicInt32Storage(Builtin.atomicload_monotonic_Int32(_rawValue))

        case .acquiring:
            return _AtomicInt32Storage(Builtin.atomicload_acquire_Int32(_rawValue))

        case .sequentiallyConsistent:
            return _AtomicInt32Storage(Builtin.atomicload_seqcst_Int32(_rawValue))

        default:
            preconditionFailure("Unsupported ordering")
        }
    }

    @_semantics("atomics.requires_constant_orderings")
    @_alwaysEmitIntoClient
    @_transparent
    internal func _atomicStore(
        _ desired: _AtomicInt32Storage,
        ordering: AtomicStoreOrdering
    ) {
        switch ordering {
        case .relaxed:
            Builtin.atomicstore_monotonic_Int32(_rawValue, desired._value)

        case .releasing:
            Builtin.atomicstore_release_Int32(_rawValue, desired._value)

        case .sequentiallyConsistent:
            Builtin.atomicstore_seqcst_Int32(_rawValue, desired._value)

        default:
            preconditionFailure("Unsupported ordering")
        }
    }

    @_semantics("atomics.requires_constant_orderings")
    @_alwaysEmitIntoClient
    @_transparent
    internal func _atomicExchange(
        _ desired: _AtomicInt32Storage,
        ordering: AtomicUpdateOrdering
    ) -> _AtomicInt32Storage {
        switch ordering {
        case .relaxed:
            let oldValue = Builtin.atomicrmw_xchg_monotonic_Int32(
                _rawValue,
                desired._value
            )
            return _AtomicInt32Storage(oldValue)

        case .acquiring:
            let oldValue = Builtin.atomicrmw_xchg_acquire_Int32(
                _rawValue,
                desired._value
            )
            return _AtomicInt32Storage(oldValue)

        case .releasing:
            let oldValue = Builtin.atomicrmw_xchg_release_Int32(
                _rawValue,
                desired._value
            )
            return _AtomicInt32Storage(oldValue)

        case .acquiringAndReleasing:
            let oldValue = Builtin.atomicrmw_xchg_acqrel_Int32(
                _rawValue,
                desired._value
            )
            return _AtomicInt32Storage(oldValue)

        case .sequentiallyConsistent:
            let oldValue = Builtin.atomicrmw_xchg_seqcst_Int32(
                _rawValue,
                desired._value
            )
            return _AtomicInt32Storage(oldValue)

        default:
            preconditionFailure("Unsupported ordering")
        }
    }

    @_semantics("atomics.requires_constant_orderings")
    @_alwaysEmitIntoClient
    @_transparent
    internal func _atomicCompareExchange(
        expected: _AtomicInt32Storage,
        desired: _AtomicInt32Storage,
        ordering: AtomicUpdateOrdering
    ) -> (exchanged: Bool, original: _AtomicInt32Storage) {
        switch ordering {
        case .relaxed:
            let (oldValue, won) = Builtin.cmpxchg_monotonic_monotonic_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case .acquiring:
            let (oldValue, won) = Builtin.cmpxchg_acquire_acquire_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case .releasing:
            let (oldValue, won) = Builtin.cmpxchg_release_monotonic_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case .acquiringAndReleasing:
            let (oldValue, won) = Builtin.cmpxchg_acqrel_acquire_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case .sequentiallyConsistent:
            let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        default:
            preconditionFailure("Unsupported ordering")
        }
    }

    @_semantics("atomics.requires_constant_orderings")
    @_alwaysEmitIntoClient
    @_transparent
    internal func _atomicCompareExchange(
        expected: _AtomicInt32Storage,
        desired: _AtomicInt32Storage,
        successOrdering: AtomicUpdateOrdering,
        failureOrdering: AtomicLoadOrdering
    ) -> (exchanged: Bool, original: _AtomicInt32Storage) {
        switch (successOrdering, failureOrdering) {
        case (.relaxed, .relaxed):
            let (oldValue, won) = Builtin.cmpxchg_monotonic_monotonic_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.relaxed, .acquiring):
            let (oldValue, won) = Builtin.cmpxchg_acquire_acquire_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.relaxed, .sequentiallyConsistent):
            let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.acquiring, .relaxed):
            let (oldValue, won) = Builtin.cmpxchg_acquire_monotonic_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.acquiring, .acquiring):
            let (oldValue, won) = Builtin.cmpxchg_acquire_acquire_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.acquiring, .sequentiallyConsistent):
            let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.releasing, .relaxed):
            let (oldValue, won) = Builtin.cmpxchg_release_monotonic_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.releasing, .acquiring):
            let (oldValue, won) = Builtin.cmpxchg_acqrel_acquire_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.releasing, .sequentiallyConsistent):
            let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.acquiringAndReleasing, .relaxed):
            let (oldValue, won) = Builtin.cmpxchg_acqrel_monotonic_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.acquiringAndReleasing, .acquiring):
            let (oldValue, won) = Builtin.cmpxchg_acqrel_acquire_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.acquiringAndReleasing, .sequentiallyConsistent):
            let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.sequentiallyConsistent, .relaxed):
            let (oldValue, won) = Builtin.cmpxchg_seqcst_monotonic_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.sequentiallyConsistent, .acquiring):
            let (oldValue, won) = Builtin.cmpxchg_seqcst_acquire_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.sequentiallyConsistent, .sequentiallyConsistent):
            let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        default:
            preconditionFailure("Unsupported orderings")
        }
    }

    @_semantics("atomics.requires_constant_orderings")
    @_alwaysEmitIntoClient
    @_transparent
    internal func _atomicWeakCompareExchange(
        expected: _AtomicInt32Storage,
        desired: _AtomicInt32Storage,
        successOrdering: AtomicUpdateOrdering,
        failureOrdering: AtomicLoadOrdering
    ) -> (exchanged: Bool, original: _AtomicInt32Storage) {
        switch (successOrdering, failureOrdering) {
        case (.relaxed, .relaxed):
            let (oldValue, won) = Builtin.cmpxchg_monotonic_monotonic_weak_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.relaxed, .acquiring):
            let (oldValue, won) = Builtin.cmpxchg_acquire_acquire_weak_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.relaxed, .sequentiallyConsistent):
            let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_weak_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.acquiring, .relaxed):
            let (oldValue, won) = Builtin.cmpxchg_acquire_monotonic_weak_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.acquiring, .acquiring):
            let (oldValue, won) = Builtin.cmpxchg_acquire_acquire_weak_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.acquiring, .sequentiallyConsistent):
            let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_weak_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.releasing, .relaxed):
            let (oldValue, won) = Builtin.cmpxchg_release_monotonic_weak_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.releasing, .acquiring):
            let (oldValue, won) = Builtin.cmpxchg_acqrel_acquire_weak_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.releasing, .sequentiallyConsistent):
            let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_weak_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.acquiringAndReleasing, .relaxed):
            let (oldValue, won) = Builtin.cmpxchg_acqrel_monotonic_weak_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.acquiringAndReleasing, .acquiring):
            let (oldValue, won) = Builtin.cmpxchg_acqrel_acquire_weak_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.acquiringAndReleasing, .sequentiallyConsistent):
            let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_weak_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.sequentiallyConsistent, .relaxed):
            let (oldValue, won) = Builtin.cmpxchg_seqcst_monotonic_weak_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.sequentiallyConsistent, .acquiring):
            let (oldValue, won) = Builtin.cmpxchg_seqcst_acquire_weak_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        case (.sequentiallyConsistent, .sequentiallyConsistent):
            let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_weak_Int32(
                _rawValue,
                expected._value,
                desired._value
            )
            return (Bool(won), _AtomicInt32Storage(oldValue))

        default:
            preconditionFailure("Unsupported orderings")
        }
    }

    @_semantics("atomics.requires_constant_orderings")
    @_alwaysEmitIntoClient
    @_transparent
    internal func _atomicLoadThenWrappingIncrement(
        by operand: _AtomicInt32Storage,
        ordering: AtomicUpdateOrdering
    ) -> _AtomicInt32Storage {
        switch ordering {
        case .relaxed:
            let value = Builtin.atomicrmw_add_monotonic_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .acquiring:
            let value = Builtin.atomicrmw_add_acquire_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .releasing:
            let value = Builtin.atomicrmw_add_release_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .acquiringAndReleasing:
            let value = Builtin.atomicrmw_add_acqrel_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .sequentiallyConsistent:
            let value = Builtin.atomicrmw_add_seqcst_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        default:
            preconditionFailure("Unsupported ordering")
        }
    }

    @_semantics("atomics.requires_constant_orderings")
    @_alwaysEmitIntoClient
    @_transparent
    internal func _atomicLoadThenWrappingDecrement(
        by operand: _AtomicInt32Storage,
        ordering: AtomicUpdateOrdering
    ) -> _AtomicInt32Storage {
        switch ordering {
        case .relaxed:
            let value = Builtin.atomicrmw_sub_monotonic_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .acquiring:
            let value = Builtin.atomicrmw_sub_acquire_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .releasing:
            let value = Builtin.atomicrmw_sub_release_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .acquiringAndReleasing:
            let value = Builtin.atomicrmw_sub_acqrel_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .sequentiallyConsistent:
            let value = Builtin.atomicrmw_sub_seqcst_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        default:
            preconditionFailure("Unsupported ordering")
        }
    }

    @_semantics("atomics.requires_constant_orderings")
    @_alwaysEmitIntoClient
    @_transparent
    internal func _atomicLoadThenBitwiseAnd(
        with operand: _AtomicInt32Storage,
        ordering: AtomicUpdateOrdering
    ) -> _AtomicInt32Storage {
        switch ordering {
        case .relaxed:
            let value = Builtin.atomicrmw_and_monotonic_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .acquiring:
            let value = Builtin.atomicrmw_and_acquire_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .releasing:
            let value = Builtin.atomicrmw_and_release_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .acquiringAndReleasing:
            let value = Builtin.atomicrmw_and_acqrel_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .sequentiallyConsistent:
            let value = Builtin.atomicrmw_and_seqcst_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        default:
            preconditionFailure("Unsupported ordering")
        }
    }

    @_semantics("atomics.requires_constant_orderings")
    @_alwaysEmitIntoClient
    @_transparent
    internal func _atomicLoadThenBitwiseOr(
        with operand: _AtomicInt32Storage,
        ordering: AtomicUpdateOrdering
    ) -> _AtomicInt32Storage {
        switch ordering {
        case .relaxed:
            let value = Builtin.atomicrmw_or_monotonic_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .acquiring:
            let value = Builtin.atomicrmw_or_acquire_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .releasing:
            let value = Builtin.atomicrmw_or_release_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .acquiringAndReleasing:
            let value = Builtin.atomicrmw_or_acqrel_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .sequentiallyConsistent:
            let value = Builtin.atomicrmw_or_seqcst_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        default:
            preconditionFailure("Unsupported ordering")
        }
    }

    @_semantics("atomics.requires_constant_orderings")
    @_alwaysEmitIntoClient
    @_transparent
    internal func _atomicLoadThenBitwiseXor(
        with operand: _AtomicInt32Storage,
        ordering: AtomicUpdateOrdering
    ) -> _AtomicInt32Storage {
        switch ordering {
        case .relaxed:
            let value = Builtin.atomicrmw_xor_monotonic_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .acquiring:
            let value = Builtin.atomicrmw_xor_acquire_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .releasing:
            let value = Builtin.atomicrmw_xor_release_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .acquiringAndReleasing:
            let value = Builtin.atomicrmw_xor_acqrel_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        case .sequentiallyConsistent:
            let value = Builtin.atomicrmw_xor_seqcst_Int32(
                _rawValue,
                operand._value
            )
            return _AtomicInt32Storage(value)

        default:
            preconditionFailure("Unsupported ordering")
        }
    }
}
