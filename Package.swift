// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "swift-mastery",
    platforms: [
        .macOS(.v27),
    ],
    products: [
        .executable(name: "mastery", targets: ["MasteryCLI"]),
        .library(name: "MasteryCore", targets: ["MasteryCore"]),
    ],
    targets: [
        .target(
            name: "MasteryCore",
            path: "Sources/MasteryCore"
        ),
        .executableTarget(
            name: "MasteryCLI",
            dependencies: ["MasteryCore"],
            path: "Sources/MasteryCLI"
        ),
        .testTarget(
            name: "MasteryCoreTests",
            dependencies: ["MasteryCore"],
            path: "Tests/MasteryCoreTests"
        ),
    ]
)
