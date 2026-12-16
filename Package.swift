// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ietf-rfc-5289",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "IETF RFC 5289", targets: ["IETF RFC 5289"])
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5246", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-8446", branch: "main"),
    ],
    targets: [
        .target(
            name: "IETF RFC 5289",
            dependencies: [
                .product(name: "IETF RFC", package: "ietf-rfc"),
                .product(name: "IETF RFC 5246", package: "ietf-rfc-5246"),
                .product(name: "IETF RFC 8446", package: "ietf-rfc-8446"),
            ]
        ),
        .testTarget(
            name: "IETF RFC 5289 Tests",
            dependencies: [
                .target(name: "IETF RFC 5289"),
                .product(name: "IETF RFC 5246", package: "ietf-rfc-5246"),
                .product(name: "IETF RFC 8446", package: "ietf-rfc-8446"),
            ]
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
