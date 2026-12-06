// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "ElectraDesignSystem",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v17),
    ],
    products: [
        .library(
            name: "ElectraDesignSystem",
            targets: ["ElectraDesignSystem"]
        ),
    ],
    targets: [
        .target(
            name: "ElectraDesignSystem",
            resources: [
                .process("Resources"),
            ]
        ),
        .testTarget(
            name: "ElectraDesignSystemTests",
            dependencies: ["ElectraDesignSystem"]
        ),
    ]
)
