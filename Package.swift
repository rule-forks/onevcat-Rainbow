// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "Rainbow",
    products: [
        .library(name: "Rainbow", targets: ["Rainbow"]),
    ],
    dependencies: [],
    targets: [
        .target(name: "Rainbow", dependencies: [], path: "Sources"),
        .target(
            name: "RainbowPlayground",
            dependencies: ["Rainbow"],
            path:"Playground"
        ),
        .testTarget(name: "RainbowTests", dependencies: ["Rainbow"], path: "Tests"),
    ],
    swiftLanguageModes: [.v5]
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
