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

public import Builtin

#if _pointerBitWidth(_32)
    @frozen
    @_alignment(8)
    public struct DoubleWord {
        @usableFromInline
        internal typealias _Builtin = Builtin.Int64

        public var first: UInt
        public var second: UInt

        @inlinable @inline(__always)
        public init(first: UInt, second: UInt) {
            self.first = first
            self.second = second
        }
    }
#elseif _pointerBitWidth(_64)
    @frozen
    @_alignment(16)
    public struct DoubleWord {
        @usableFromInline
        internal typealias _Builtin = Builtin.Int128

        public var first: UInt
        public var second: UInt

        @inlinable @inline(__always)
        public init(first: UInt, second: UInt) {
            self.first = first
            self.second = second
        }
    }
#else
    #error("Unexpected pointer bit width")
#endif

extension DoubleWord {
    @_alwaysEmitIntoClient
    @_transparent
    internal init(_ builtin: _Builtin) {
        self = unsafe unsafeBitCast(builtin, to: DoubleWord.self)
    }

    @_alwaysEmitIntoClient
    @_transparent
    internal var _value: _Builtin {
        unsafe unsafeBitCast(self, to: _Builtin.self)
    }
}

extension DoubleWord {
    @available(*, deprecated, renamed: "init(first:second:)")
    @inlinable @inline(__always)
    public init(high: UInt, low: UInt) {
        self.init(first: low, second: high)
    }

    @available(*, deprecated, renamed: "second")
    @inlinable @inline(__always)
    public var high: UInt {
        get { second }
        set { second = newValue }
    }

    @available(*, deprecated, renamed: "first")
    @inlinable @inline(__always)
    public var low: UInt {
        get { first }
        set { first = newValue }
    }
}

extension DoubleWord: Equatable {
    @inlinable
    public static func == (left: Self, right: Self) -> Bool {
        left.first == right.first && left.second == right.second
    }
}

extension DoubleWord: Hashable {
    @inlinable
    public func hash(into hasher: inout Hasher) {
        hasher.combine(self.first)
        hasher.combine(self.second)
    }
}

extension DoubleWord: CustomStringConvertible {
    public var description: String {
        "DoubleWord(first: \(first), second: \(second))"
    }
}
