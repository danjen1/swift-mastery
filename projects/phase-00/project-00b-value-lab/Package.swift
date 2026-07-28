// swift-tools-version: 6.0
import PackageDescription

// Same layout as project-00a-enum-cli (library + executable + tests).
// Read that package's Package.swift + README for the Xcode→SPM walkthrough.
let package = Package(
    name: "value-lab",
    platforms: [.macOS(.v14)],
    products: [
        .executable(name: "value-lab", targets: ["ValueLabCLI"]),
        .library(name: "ValueLabCore", targets: ["ValueLabCore"]),
    ],
    targets: [
        .target(name: "ValueLabCore", path: "Sources/ValueLabCore"),
        .executableTarget(
            name: "ValueLabCLI",
            dependencies: ["ValueLabCore"],
            path: "Sources/ValueLabCLI"
        ),
        .testTarget(
            name: "ValueLabCoreTests",
            dependencies: ["ValueLabCore"],
            path: "Tests/ValueLabCoreTests"
        ),
    ]
)
