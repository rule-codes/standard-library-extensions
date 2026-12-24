// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "testing",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    dependencies: [
        .package(path: "..")
    ],
    targets: [
        .target(
            name: "Rival",
            path: "Rival"
        ),
        // Swift 5 without MemberImportVisibility: here the members of every loaded module are in sight.
        .testTarget(
            name: "Standard Library Extensions Integration Tests",
            dependencies: [
                .target(name: "Rival"),
                .product(name: "Standard Library Extensions", package: "standard-library-extensions"),
            ],
            path: "Standard Library Extensions Integration Tests",
            swiftSettings: [.swiftLanguageMode(.v5)]
        ),
    ],
    swiftLanguageModes: [.v6]
)
