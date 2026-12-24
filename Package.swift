// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "apple-swift-atomics",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Atomics", targets: ["Atomics"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/reference", branch: "main")
    ],
    targets: [
        .target(
            name: "_AtomicsShims"
        ),
        .target(
            name: "_AtomicsReferences",
            dependencies: [
                .target(name: "_AtomicsShims"),
                .product(name: "Reference", package: "reference"),
            ]
        ),
        .target(
            name: "Atomics",
            dependencies: [
                .target(name: "_AtomicsReferences"),
                .target(name: "_AtomicsShims"),
            ],
            swiftSettings: [
                .enableExperimentalFeature("BuiltinModule")
            ]
        ),
        .testTarget(
            name: "AtomicsTests",
            dependencies: [
                .target(name: "Atomics")
            ],
            exclude: [
                "main.swift",
                "Basics/BasicTests.gyb-template",
                "Basics/BasicAtomicBoolTests.swift.gyb",
                "Basics/BasicAtomicDoubleWordTests.swift.gyb",
                "Basics/BasicAtomicInt16Tests.swift.gyb",
                "Basics/BasicAtomicInt32Tests.swift.gyb",
                "Basics/BasicAtomicInt64Tests.swift.gyb",
                "Basics/BasicAtomicInt8Tests.swift.gyb",
                "Basics/BasicAtomicIntTests.swift.gyb",
                "Basics/BasicAtomicMutablePointerTests.swift.gyb",
                "Basics/BasicAtomicMutableRawPointerTests.swift.gyb",
                "Basics/BasicAtomicOptionalMutablePointerTests.swift.gyb",
                "Basics/BasicAtomicOptionalMutableRawPointerTests.swift.gyb",
                "Basics/BasicAtomicOptionalPointerTests.swift.gyb",
                "Basics/BasicAtomicOptionalRawPointerTests.swift.gyb",
                "Basics/BasicAtomicOptionalRawRepresentableTests.swift.gyb",
                "Basics/BasicAtomicOptionalReferenceTests.swift.gyb",
                "Basics/BasicAtomicOptionalUnmanagedTests.swift.gyb",
                "Basics/BasicAtomicPointerTests.swift.gyb",
                "Basics/BasicAtomicRawPointerTests.swift.gyb",
                "Basics/BasicAtomicRawRepresentableTests.swift.gyb",
                "Basics/BasicAtomicReferenceTests.swift.gyb",
                "Basics/BasicAtomicUInt16Tests.swift.gyb",
                "Basics/BasicAtomicUInt32Tests.swift.gyb",
                "Basics/BasicAtomicUInt64Tests.swift.gyb",
                "Basics/BasicAtomicUInt8Tests.swift.gyb",
                "Basics/BasicAtomicUIntTests.swift.gyb",
                "Basics/BasicAtomicUnmanagedTests.swift.gyb",
            ],
            swiftSettings: [
                .enableExperimentalFeature("BuiltinModule"),
                .swiftLanguageMode(.v5),
            ]
        ),
        .testTarget(
            name: "Atomics Fork Tests",
            dependencies: [
                .target(name: "Atomics")
            ],
            path: "Fork Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro, .test].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
