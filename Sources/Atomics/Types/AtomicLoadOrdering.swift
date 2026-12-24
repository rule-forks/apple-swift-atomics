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

@frozen
public struct AtomicLoadOrdering {

    @usableFromInline
    internal var _rawValue: Int

    @_semantics("constant_evaluable")
    @inlinable @_transparent
    internal init(_rawValue: Int) {
        self._rawValue = _rawValue
    }
}

extension AtomicLoadOrdering {

    @_semantics("constant_evaluable")
    @_alwaysEmitIntoClient
    @_transparent
    public static var relaxed: Self {
        Self(_rawValue: 0)
    }

    @_semantics("constant_evaluable")
    @_alwaysEmitIntoClient
    @_transparent
    public static var acquiring: Self {
        Self(_rawValue: 2)
    }

    @_semantics("constant_evaluable")
    @_alwaysEmitIntoClient
    @_transparent
    public static var sequentiallyConsistent: Self {
        Self(_rawValue: 5)
    }
}

extension AtomicLoadOrdering: Equatable {
    @_transparent
    public static func == (left: Self, right: Self) -> Bool {
        return left._rawValue == right._rawValue
    }
}

extension AtomicLoadOrdering: Hashable {
    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(_rawValue)
    }
}

extension AtomicLoadOrdering: CustomStringConvertible {
    public var description: String {
        switch self {
        case .relaxed: return "relaxed"
        case .acquiring: return "acquiring"
        case .sequentiallyConsistent: return "sequentiallyConsistent"
        default: return "AtomicLoadOrdering(\(_rawValue))"
        }
    }
}

extension AtomicLoadOrdering {
    @_semantics("constant_evaluable")
    @_semantics("atomics.requires_constant_orderings")
    @_transparent @_alwaysEmitIntoClient
    static func _failureOrdering(
        for ordering: AtomicUpdateOrdering
    ) -> AtomicLoadOrdering {
        switch ordering {
        case .relaxed: return .relaxed
        case .acquiring: return .acquiring
        case .releasing: return .relaxed
        case .acquiringAndReleasing: return .acquiring
        case .sequentiallyConsistent: return .sequentiallyConsistent
        default: fatalError("Unsupported ordering")
        }
    }
}

@_semantics("atomics.requires_constant_orderings")
@_transparent
public func atomicMemoryFence(
    ordering: AtomicUpdateOrdering
) {
    _atomicMemoryFence(ordering: ordering)
}
