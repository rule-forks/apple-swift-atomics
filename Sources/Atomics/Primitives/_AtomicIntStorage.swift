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

#if _pointerBitWidth(_64)
    @usableFromInline internal typealias _AtomicIntStorage = _AtomicInt64Storage
    @usableFromInline internal typealias _AtomicDoubleWordStorage = _AtomicInt128Storage
#elseif _pointerBitWidth(_32)
    @usableFromInline internal typealias _AtomicIntStorage = _AtomicInt32Storage
    @usableFromInline internal typealias _AtomicDoubleWordStorage = _AtomicInt64Storage
#else
    #error("Unexpected pointer bit width")
#endif
