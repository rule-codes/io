// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "io",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "IO", targets: ["IO"]),
        .library(name: "IO Test Support", targets: ["IO Test Support"]),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main")
    ],
    targets: [
        .target(
            name: "IO",
            dependencies: [
                .product(name: "Standard Library Extensions", package: "standard-library-extensions")
            ],
            path: "Sources/IO"
        ),

        .target(
            name: "IO Test Support",
            dependencies: [
                .target(name: "IO")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "IO Tests",
            dependencies: [
                .target(name: "IO"),
                .target(name: "IO Test Support"),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions"),
            ],
            path: "Tests/IO Tests"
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
