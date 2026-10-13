// swift-tools-version: 6.4
import PackageDescription

// Same layout as project-00a-enum-cli (library + executable + tests).
// Read that package's Package.swift + README for the Xcode→SPM walkthrough.
let package = Package(
    name: "result-kit",
    platforms: [.macOS(.v27)],
    products: [
        .executable(name: "result-kit", targets: ["ResultKitCLI"]),
        .library(name: "ResultKitCore", targets: ["ResultKitCore"]),
    ],
    targets: [
        .target(name: "ResultKitCore", path: "Sources/ResultKitCore"),
        .executableTarget(
            name: "ResultKitCLI",
            dependencies: ["ResultKitCore"],
            path: "Sources/ResultKitCLI"
        ),
        .testTarget(
            name: "ResultKitCoreTests",
            dependencies: ["ResultKitCore"],
            path: "Tests/ResultKitCoreTests"
        ),
    ]
)
