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

#if _pointerBitWidth(_64)
    @usableFromInline
    @frozen
    @_alignment(16)
    internal struct _AtomicInt128Storage {
        @usableFromInline
        internal var _value: Builtin.Int128

        @_alwaysEmitIntoClient @_transparent
        internal init(_ value: Builtin.Int128) {
            self._value = value
        }
    }

    extension UnsafeMutablePointer where Pointee == _AtomicInt128Storage {
        @_semantics("atomics.requires_constant_orderings")
        @_alwaysEmitIntoClient
        @_transparent
        internal func _atomicLoad(ordering: AtomicLoadOrdering) -> _AtomicInt128Storage {
            switch ordering {
            case .relaxed:
                return _AtomicInt128Storage(Builtin.atomicload_monotonic_Int128(_rawValue))

            case .acquiring:
                return _AtomicInt128Storage(Builtin.atomicload_acquire_Int128(_rawValue))

            case .sequentiallyConsistent:
                return _AtomicInt128Storage(Builtin.atomicload_seqcst_Int128(_rawValue))

            default:
                preconditionFailure("Unsupported ordering")
            }
        }

        @_semantics("atomics.requires_constant_orderings")
        @_alwaysEmitIntoClient
        @_transparent
        internal func _atomicStore(
            _ desired: _AtomicInt128Storage,
            ordering: AtomicStoreOrdering
        ) {
            switch ordering {
            case .relaxed:
                Builtin.atomicstore_monotonic_Int128(_rawValue, desired._value)

            case .releasing:
                Builtin.atomicstore_release_Int128(_rawValue, desired._value)

            case .sequentiallyConsistent:
                Builtin.atomicstore_seqcst_Int128(_rawValue, desired._value)

            default:
                preconditionFailure("Unsupported ordering")
            }
        }

        @_semantics("atomics.requires_constant_orderings")
        @_alwaysEmitIntoClient
        @_transparent
        internal func _atomicExchange(
            _ desired: _AtomicInt128Storage,
            ordering: AtomicUpdateOrdering
        ) -> _AtomicInt128Storage {
            switch ordering {
            case .relaxed:
                let oldValue = Builtin.atomicrmw_xchg_monotonic_Int128(
                    _rawValue,
                    desired._value
                )
                return _AtomicInt128Storage(oldValue)

            case .acquiring:
                let oldValue = Builtin.atomicrmw_xchg_acquire_Int128(
                    _rawValue,
                    desired._value
                )
                return _AtomicInt128Storage(oldValue)

            case .releasing:
                let oldValue = Builtin.atomicrmw_xchg_release_Int128(
                    _rawValue,
                    desired._value
                )
                return _AtomicInt128Storage(oldValue)

            case .acquiringAndReleasing:
                let oldValue = Builtin.atomicrmw_xchg_acqrel_Int128(
                    _rawValue,
                    desired._value
                )
                return _AtomicInt128Storage(oldValue)

            case .sequentiallyConsistent:
                let oldValue = Builtin.atomicrmw_xchg_seqcst_Int128(
                    _rawValue,
                    desired._value
                )
                return _AtomicInt128Storage(oldValue)

            default:
                preconditionFailure("Unsupported ordering")
            }
        }

        @_semantics("atomics.requires_constant_orderings")
        @_alwaysEmitIntoClient
        @_transparent
        internal func _atomicCompareExchange(
            expected: _AtomicInt128Storage,
            desired: _AtomicInt128Storage,
            ordering: AtomicUpdateOrdering
        ) -> (exchanged: Bool, original: _AtomicInt128Storage) {
            switch ordering {
            case .relaxed:
                let (oldValue, won) = Builtin.cmpxchg_monotonic_monotonic_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case .acquiring:
                let (oldValue, won) = Builtin.cmpxchg_acquire_acquire_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case .releasing:
                let (oldValue, won) = Builtin.cmpxchg_release_monotonic_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case .acquiringAndReleasing:
                let (oldValue, won) = Builtin.cmpxchg_acqrel_acquire_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case .sequentiallyConsistent:
                let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            default:
                preconditionFailure("Unsupported ordering")
            }
        }

        @_semantics("atomics.requires_constant_orderings")
        @_alwaysEmitIntoClient
        @_transparent
        internal func _atomicCompareExchange(
            expected: _AtomicInt128Storage,
            desired: _AtomicInt128Storage,
            successOrdering: AtomicUpdateOrdering,
            failureOrdering: AtomicLoadOrdering
        ) -> (exchanged: Bool, original: _AtomicInt128Storage) {
            switch (successOrdering, failureOrdering) {
            case (.relaxed, .relaxed):
                let (oldValue, won) = Builtin.cmpxchg_monotonic_monotonic_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.relaxed, .acquiring):
                let (oldValue, won) = Builtin.cmpxchg_acquire_acquire_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.relaxed, .sequentiallyConsistent):
                let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.acquiring, .relaxed):
                let (oldValue, won) = Builtin.cmpxchg_acquire_monotonic_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.acquiring, .acquiring):
                let (oldValue, won) = Builtin.cmpxchg_acquire_acquire_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.acquiring, .sequentiallyConsistent):
                let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.releasing, .relaxed):
                let (oldValue, won) = Builtin.cmpxchg_release_monotonic_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.releasing, .acquiring):
                let (oldValue, won) = Builtin.cmpxchg_acqrel_acquire_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.releasing, .sequentiallyConsistent):
                let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.acquiringAndReleasing, .relaxed):
                let (oldValue, won) = Builtin.cmpxchg_acqrel_monotonic_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.acquiringAndReleasing, .acquiring):
                let (oldValue, won) = Builtin.cmpxchg_acqrel_acquire_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.acquiringAndReleasing, .sequentiallyConsistent):
                let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.sequentiallyConsistent, .relaxed):
                let (oldValue, won) = Builtin.cmpxchg_seqcst_monotonic_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.sequentiallyConsistent, .acquiring):
                let (oldValue, won) = Builtin.cmpxchg_seqcst_acquire_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.sequentiallyConsistent, .sequentiallyConsistent):
                let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            default:
                preconditionFailure("Unsupported orderings")
            }
        }

        @_semantics("atomics.requires_constant_orderings")
        @_alwaysEmitIntoClient
        @_transparent
        internal func _atomicWeakCompareExchange(
            expected: _AtomicInt128Storage,
            desired: _AtomicInt128Storage,
            successOrdering: AtomicUpdateOrdering,
            failureOrdering: AtomicLoadOrdering
        ) -> (exchanged: Bool, original: _AtomicInt128Storage) {
            switch (successOrdering, failureOrdering) {
            case (.relaxed, .relaxed):
                let (oldValue, won) = Builtin.cmpxchg_monotonic_monotonic_weak_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.relaxed, .acquiring):
                let (oldValue, won) = Builtin.cmpxchg_acquire_acquire_weak_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.relaxed, .sequentiallyConsistent):
                let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_weak_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.acquiring, .relaxed):
                let (oldValue, won) = Builtin.cmpxchg_acquire_monotonic_weak_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.acquiring, .acquiring):
                let (oldValue, won) = Builtin.cmpxchg_acquire_acquire_weak_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.acquiring, .sequentiallyConsistent):
                let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_weak_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.releasing, .relaxed):
                let (oldValue, won) = Builtin.cmpxchg_release_monotonic_weak_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.releasing, .acquiring):
                let (oldValue, won) = Builtin.cmpxchg_acqrel_acquire_weak_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.releasing, .sequentiallyConsistent):
                let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_weak_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.acquiringAndReleasing, .relaxed):
                let (oldValue, won) = Builtin.cmpxchg_acqrel_monotonic_weak_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.acquiringAndReleasing, .acquiring):
                let (oldValue, won) = Builtin.cmpxchg_acqrel_acquire_weak_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.acquiringAndReleasing, .sequentiallyConsistent):
                let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_weak_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.sequentiallyConsistent, .relaxed):
                let (oldValue, won) = Builtin.cmpxchg_seqcst_monotonic_weak_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.sequentiallyConsistent, .acquiring):
                let (oldValue, won) = Builtin.cmpxchg_seqcst_acquire_weak_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            case (.sequentiallyConsistent, .sequentiallyConsistent):
                let (oldValue, won) = Builtin.cmpxchg_seqcst_seqcst_weak_Int128(
                    _rawValue,
                    expected._value,
                    desired._value
                )
                return (Bool(won), _AtomicInt128Storage(oldValue))

            default:
                preconditionFailure("Unsupported orderings")
            }
        }
    }
#endif
