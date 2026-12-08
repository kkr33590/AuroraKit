
 // swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "AuroraKit",

    platforms: [
        .iOS(.v17),
        .macOS(.v14)
    ],

    products: [
        .library(
            name: "AuroraKit",
            targets: ["AuroraKit"]
        )
    ],

    dependencies: [
        .package(
            url: "https://github.com/tornikegomareli/Aurora.git",
            from: "0.5.0"
        )
    ],

    targets: [
        .target(
            name: "AuroraKit",
            dependencies: [
                .product(
                    name: "Aurora",
                    package: "Aurora"
                )
            ],
            resources: [
                .process("Resources")
            ]
        ),

        .testTarget(
            name: "AuroraKitTests",
            dependencies: ["AuroraKit"]
        )
    ]
)
