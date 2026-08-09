// swift-tools-version: 6.0
import PackageDescription

// Code-along package for Phase 00 reading blocks.
// One executable per block — open the matching Sources/BlockX file and type.
let package = Package(
    name: "phase-00-scratch",
    platforms: [.macOS(.v14)],
    products: [
        .executable(name: "block-a", targets: ["BlockA"]),
        .executable(name: "block-b", targets: ["BlockB"]),
        .executable(name: "block-c", targets: ["BlockC"]),
        .executable(name: "block-d", targets: ["BlockD"]),
        .executable(name: "block-e", targets: ["BlockE"]),
    ],
    targets: [
        .executableTarget(name: "BlockA", path: "Sources/BlockA"),
        .executableTarget(name: "BlockB", path: "Sources/BlockB"),
        .executableTarget(name: "BlockC", path: "Sources/BlockC"),
        .executableTarget(name: "BlockD", path: "Sources/BlockD"),
        .executableTarget(name: "BlockE", path: "Sources/BlockE"),
    ]
)
