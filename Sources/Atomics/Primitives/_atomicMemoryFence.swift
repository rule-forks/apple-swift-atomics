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

internal import Builtin

@_alwaysEmitIntoClient
@_transparent
internal func _atomicMemoryFence(
    ordering: AtomicUpdateOrdering
) {
    switch ordering {
    case .relaxed:
        break

    case .acquiring:
        Builtin.fence_acquire()

    case .releasing:
        Builtin.fence_release()

    case .acquiringAndReleasing:
        Builtin.fence_acqrel()

    case .sequentiallyConsistent:
        Builtin.fence_seqcst()

    default:
        preconditionFailure("Unsupported ordering")
    }
}
