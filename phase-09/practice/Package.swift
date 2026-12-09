// swift-tools-version: 6.4
// Phase 09 practice tests. Run: swift test --package-path phase-09/practice
import PackageDescription

let package = Package(
    name: "Practice09",
    platforms: [.macOS(.v27)],
    dependencies: [
        // Uncomment when you start this phase's practice:
        // .package(url: "https://github.com/vapor/fluent.git", from: "4.12.0"),
        // .package(url: "https://github.com/vapor/fluent-sqlite-driver.git", from: "4.8.0"),
    ],
    targets: [
        .testTarget(
            name: "PracticeTests",
            dependencies: [
                // .product(name: "Fluent", package: "fluent"),
                // .product(name: "FluentSQLiteDriver", package: "fluent-sqlite-driver"),
            ],
            path: "Tests/PracticeTests"
        )
    ]
)
