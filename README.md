# swift-atomics

Building this package gives a work under the AGPL 3.0 (`LICENSE`) or under rule.codes' commercial licence, sold at https://rule.codes.

A fork of `apple/swift-atomics`. Not affiliated with `apple`.

The API of Apple's [swift-atomics](https://github.com/apple/swift-atomics) 1.3.1, with its atomic strong references over rule.codes' [reference](https://github.com/rule-codes/reference).

Code that is written against Apple's library builds against this one when its manifest changes the lines below. The module is still `Atomics`, and Apple's own tests pass against it.

| Apple's name | What gives it here |
|---|---|
| `AtomicReference`, `AtomicReferenceStorage`, `AtomicOptionalReferenceStorage`, and so each `ManagedAtomic` and `UnsafeAtomic` of a class | `Reference.Atomic` of reference: a cell that threads read and replace without a lock |
| `AtomicValue`, `AtomicStorage`, `AtomicInteger`, `ManagedAtomic`, `UnsafeAtomic`, the lazy references, the orderings, `DoubleWord` and the atomic form of integers, pointers and `Bool` | Apple's code, over the compiler's own atomic instructions |

Swift's own module `Synchronization` has the same instructions, and this package does not build `Atomics` on it. Each module that imports it, directly or through another, brings its names into view of its users. `Int.AtomicRepresentation`, which Apple's documentation tells you to write, would then mean two types and not compile. For the same reason `Atomics` reaches `Reference.Atomic` through C declarations in `_AtomicsShims`, which the target `_AtomicsReferences` implements.

```swift
// Apple's package
.package(url: "https://github.com/apple/swift-atomics", from: "1.3.1")
.product(name: "Atomics", package: "swift-atomics")

// This fork
.package(url: "https://github.com/rule-forks/swift-atomics", branch: "main")
.product(name: "Atomics", package: "swift-atomics")
```

On Apple platforms the manifest also declares at least version 27 for each platform it builds for, because this package does:

```swift
platforms: [.macOS("27.0"), .iOS("27.0")]
```

SwiftPM names a package by the last part of its URL, which is the same for this fork and for Apple's package, so the `package:` names stay and only the URL changes. Where another dependency still takes `https://github.com/apple/swift-atomics`, the root package also sets a mirror, and SwiftPM fetches this fork in its place. SwiftPM reads the address with `.git` at its end as another one, so there is a line for each form:

```sh
swift package config set-mirror --original https://github.com/apple/swift-atomics --mirror https://github.com/rule-forks/swift-atomics
swift package config set-mirror --original https://github.com/apple/swift-atomics.git --mirror https://github.com/rule-forks/swift-atomics
```

A dependency that names a version of the upstream then takes this fork's `main` as well, because the root package names that branch. A scratch package on Linux with Swift 6.4.4 that also takes Apple's swift-nio 2.106.1 proved these lines on 25 December 2026: with both mirrors it builds and runs. Without them it builds with this fork as well, but SwiftPM warns that two addresses give one package name and that a later version will refuse this.

On Apple platforms a mirror helps only where the package that takes the original declares version 27 too: SwiftPM refuses a package that depends on one with a higher minimum version than its own. Most libraries declare a lower one, and such a library needs a fork of its own before it can stand beside this one there. Linux has no such limit.

Name the branch `main`: there are no version tags until rule.codes' packages have theirs. It builds with Swift 6.4 for Linux and for macOS, iOS, tvOS, watchOS and visionOS 27.

The fork's own tests, in `Fork Tests`, cover what Apple's tests do not reach: that the names above keep one meaning for a user of `Atomics`, and that each operation on a strong reference releases what it replaces.

No rule.codes package depends on this one.

## License

This package's own code is under AGPL 3.0 only, in `LICENSE`. rule.codes sells a commercial licence for it at https://rule.codes. The names, tests and the code marked above as Apple's are Apple's and the Swift project authors', under the Apache 2.0 licence with Runtime Library Exception in `LICENSE-APACHE`. Each file that comes from the upstream keeps its header, and a changed one says so.
