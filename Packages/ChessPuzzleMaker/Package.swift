// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "ChessPuzzleMaker",
    platforms: [.iOS(.v18)],
    products: [
        .library(name: "ChessPuzzleMaker", targets: ["ChessPuzzleMaker"]),
        .library(name: "ChessEngineClient", targets: ["ChessEngineClient"]),
    ],
    dependencies: [
        .package(url: "https://github.com/pointfreeco/swift-composable-architecture.git", .upToNextMajor(from: "1.23.0")),
        .package(url: "https://github.com/pointfreeco/swift-dependencies", .upToNextMajor(from: "1.10.0")),
        .package(url: "https://github.com/NSStudent/fischer-core.git", branch: "main"),
        .package(url: "https://github.com/pointfreeco/swift-tagged", .upToNextMajor(from: "0.10.0")),
        .package(url: "https://github.com/pointfreeco/sqlite-data.git", .upToNextMajor(from: "1.2.0")),
        .package(url: "https://github.com/chesskit-app/chesskit-engine.git", .upToNextMajor(from: "0.7.0"))
    ],
    targets: [
        .target(
            name: "ChessEngineClient",
            dependencies: [
                .product(name: "ComposableArchitecture", package: "swift-composable-architecture"),
                .product(name: "Dependencies", package: "swift-dependencies"),
                .product(name: "DependenciesMacros", package: "swift-dependencies"),
                .product(name: "ChessKitEngine", package: "chesskit-engine")
            ],
            path: "Sources/Clients/ChessEngineClient",
            resources: [
                .process("Resources")
            ],
            swiftSettings: [
                .unsafeFlags(["-disable-experimental-feature", "SendNonSendable"])
            ]
        ),
        .target(
            name: "ChessPuzzleMaker"
        ),
        .testTarget(
            name: "ChessPuzzleMakerTests",
            dependencies: ["ChessPuzzleMaker"]
        ),
    ]
)
