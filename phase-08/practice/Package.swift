// swift-tools-version: 6.4
// Phase 08 practice tests. Run: swift test --package-path phase-08/practice
import PackageDescription

let package = Package(
    name: "Practice08",
    platforms: [.macOS(.v27)],
    dependencies: [
        // Uncomment when you start this phase's practice:
        // .package(url: "https://github.com/vapor/vapor.git", from: "4.115.0"),
    ],
    targets: [
        .testTarget(
            name: "PracticeTests",
            dependencies: [
                // .product(name: "Vapor", package: "vapor"),
                // .product(name: "VaporTesting", package: "vapor"),
            ],
            path: "Tests/PracticeTests"
        )
    ]
)
