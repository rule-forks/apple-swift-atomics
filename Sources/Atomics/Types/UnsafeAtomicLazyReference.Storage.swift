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

extension UnsafeAtomicLazyReference {
    @frozen
    public struct Storage {
        @usableFromInline
        internal var _storage: _Rep

        @inlinable @inline(__always)
        public init() {
            _storage = unsafe _Rep(nil)
        }

        @inlinable @inline(__always)
        @discardableResult
        public mutating func dispose() -> Value {
            defer { _storage = unsafe _Rep(nil) }
            return unsafe _storage.dispose()?.takeRetainedValue()
        }
    }
}
