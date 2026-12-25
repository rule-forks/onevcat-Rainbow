// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "onevcat-Rainbow",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Rainbow", targets: ["Rainbow"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ecma", branch: "main"),
        .package(url: "https://github.com/rule-codes/ecma-48", branch: "main"),
        .package(url: "https://github.com/rule-codes/iec", branch: "main"),
        .package(url: "https://github.com/rule-codes/iec-61966-2", branch: "main"),
        .package(url: "https://github.com/rule-codes/iec-61966-2-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-9899", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-9945", branch: "main", traits: ["Terminal"]),
        .package(url: "https://github.com/rule-codes/microsoft-windows-32", branch: "main", traits: ["Terminal"]),
        .package(url: "https://github.com/rule-codes/terminal", branch: "main"),
    ],
    targets: [
        .target(
            name: "Rainbow",
            dependencies: [
                .product(name: "ECMA", package: "ecma"),
                .product(name: "ECMA 48", package: "ecma-48"),
                .product(name: "IEC", package: "iec"),
                .product(name: "IEC 61966-2", package: "iec-61966-2"),
                .product(name: "IEC 61966-2-1", package: "iec-61966-2-1"),
                .product(name: "ISO", package: "iso"),
                .product(name: "ISO 9899", package: "iso-9899"),
                .product(
                    name: "ISO 9945 Kernel Terminal",
                    package: "iso-9945",
                    condition: .when(platforms: [.macOS, .iOS, .tvOS, .watchOS, .visionOS, .linux])
                ),
                .product(
                    name: "Microsoft Windows 32 Kernel Terminal",
                    package: "microsoft-windows-32",
                    condition: .when(platforms: [.windows])
                ),
                .product(name: "Terminal", package: "terminal"),
            ],
            path: "Sources"
        ),
        .testTarget(
            name: "RainbowTests",
            dependencies: [
                .target(name: "Rainbow")
            ],
            path: "Tests/RainbowTests",
            swiftSettings: [.swiftLanguageMode(.v5)]
        ),
        // The original's sources at 4.2.2 with `package` for `public`, so that they add nothing to this package's API.
        .testTarget(
            name: "Original",
            path: "Tests/Original",
            swiftSettings: [.swiftLanguageMode(.v5)]
        ),
        .testTarget(
            name: "Rainbow Adapter Tests",
            dependencies: [
                .target(name: "Original"),
                .target(name: "Rainbow"),
            ],
            path: "Tests/Adapter",
            swiftSettings: [.enableUpcomingFeature("MemberImportVisibility")]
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
