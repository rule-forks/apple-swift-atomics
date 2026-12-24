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
public struct AtomicUpdateOrdering {

    @usableFromInline
    internal var _rawValue: Int

    @_semantics("constant_evaluable")
    @inlinable @_transparent
    internal init(_rawValue: Int) {
        self._rawValue = _rawValue
    }
}

extension AtomicUpdateOrdering {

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
    public static var releasing: Self {
        Self(_rawValue: 3)
    }

    @_semantics("constant_evaluable")
    @_alwaysEmitIntoClient
    @_transparent
    public static var acquiringAndReleasing: Self {
        Self(_rawValue: 4)
    }

    @_semantics("constant_evaluable")
    @_alwaysEmitIntoClient
    @_transparent
    public static var sequentiallyConsistent: Self {
        Self(_rawValue: 5)
    }
}

extension AtomicUpdateOrdering: Equatable {
    @_transparent
    public static func == (left: Self, right: Self) -> Bool {
        return left._rawValue == right._rawValue
    }
}

extension AtomicUpdateOrdering: Hashable {
    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(_rawValue)
    }
}

extension AtomicUpdateOrdering: CustomStringConvertible {
    public var description: String {
        switch self {
        case .relaxed: return "relaxed"
        case .acquiring: return "acquiring"
        case .releasing: return "releasing"
        case .acquiringAndReleasing: return "acquiringAndReleasing"
        case .sequentiallyConsistent: return "sequentiallyConsistent"
        default: return "AtomicUpdateOrdering(\(_rawValue))"
        }
    }
}
