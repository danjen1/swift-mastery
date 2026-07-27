// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "devcheck",
    platforms: [
        .macOS(.v14),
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
