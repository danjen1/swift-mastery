// swift-tools-version: 6.4
import PackageDescription

// Same layout as projects/phase-00/project-00a-enum-cli (library + CLI + tests).
// See that package's commented Package.swift if SPM targets are new to you.
let package = Package(
    name: "devcheck",
    platforms: [
        .macOS(.v27),
    ],
    products: [
        .executable(name: "devcheck", targets: ["DevcheckCLI"]),
        .library(name: "DevcheckCore", targets: ["DevcheckCore"]),
    ],
    targets: [
        .target(
            name: "DevcheckCore",
            path: "Sources/DevcheckCore"
        ),
        .executableTarget(
            name: "DevcheckCLI",
            dependencies: ["DevcheckCore"],
            path: "Sources/DevcheckCLI"
        ),
        .testTarget(
            name: "DevcheckCoreTests",
            dependencies: ["DevcheckCore"],
            path: "Tests/DevcheckCoreTests"
        ),
    ]
)
