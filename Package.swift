// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "cpu",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "CPU", targets: ["CPU"]),
        .library(name: "CPU Binary Serializer", targets: ["CPU Binary Serializer"]),
    ],
    traits: [
        .trait(name: "BinarySerializer", description: "BinarySerializer integration")

    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),

        .package(
            url: "https://github.com/rule-codes/binary",
            branch: "main",
            traits: [.trait(name: "Serializer", condition: .when(traits: ["BinarySerializer"]))]
        ),

        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/ordinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),

    ],
    targets: [
        .target(
            name: "CPU",
            dependencies: [
                .target(name: "CPU Shims"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Ordinal", package: "ordinal"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Sources/CPU"
        ),
        .target(
            name: "CPU Binary Serializer",
            dependencies: [
                .target(name: "CPU"),
                .product(name: "Binary", package: "binary"),
            ],
            path: "Sources/CPU Binary Serializer"
        ),
        .target(
            name: "CPU Shims",
            path: "Sources/CPU Shims",
            publicHeadersPath: "include"
        ),
        .testTarget(
            name: "CPU Tests",
            dependencies: [
                .target(name: "CPU")
            ],
            path: "Tests/CPU Tests"
        ),
        .testTarget(
            name: "CPU Binary Serializer Tests",
            dependencies: [
                .target(name: "CPU Binary Serializer"),
                .product(name: "Binary", package: "binary"),
                .product(name: "Byte", package: "byte"),
            ],
            path: "Tests/CPU Binary Serializer Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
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
