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

public protocol AtomicOptionalWrappable: AtomicValue {
    associatedtype AtomicOptionalRepresentation: AtomicStorage
    where AtomicOptionalRepresentation.Value == AtomicRepresentation.Value?
}

extension Optional: AtomicValue
where
    Wrapped: AtomicOptionalWrappable,
    Wrapped.AtomicRepresentation.Value == Wrapped
{
    public typealias AtomicRepresentation = Wrapped.AtomicOptionalRepresentation
}
