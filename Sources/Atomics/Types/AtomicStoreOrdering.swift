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
public struct AtomicStoreOrdering {

    @usableFromInline
    internal var _rawValue: Int

    @_semantics("constant_evaluable")
    @inlinable @_transparent
    internal init(_rawValue: Int) {
        self._rawValue = _rawValue
    }
}

extension AtomicStoreOrdering {

    @_semantics("constant_evaluable")
    @_alwaysEmitIntoClient
    @_transparent
    public static var relaxed: Self {
        Self(_rawValue: 0)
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
    public static var sequentiallyConsistent: Self {
        Self(_rawValue: 5)
    }
}

extension AtomicStoreOrdering: Equatable {
    @_transparent
    public static func == (left: Self, right: Self) -> Bool {
        return left._rawValue == right._rawValue
    }
}

extension AtomicStoreOrdering: Hashable {
    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(_rawValue)
    }
}

extension AtomicStoreOrdering: CustomStringConvertible {
    public var description: String {
        switch self {
        case .relaxed: return "relaxed"
        case .releasing: return "releasing"
        case .sequentiallyConsistent: return "sequentiallyConsistent"
        default: return "AtomicStoreOrdering(\(_rawValue))"
        }
    }
}
