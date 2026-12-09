// swift-tools-version: 6.4
// Phase 04 practice tests. Run: swift test --package-path phase-04/practice
import PackageDescription

let package = Package(
    name: "Practice04",
    platforms: [.macOS(.v27)],
    targets: [
        .testTarget(name: "PracticeTests", path: "Tests/PracticeTests")
    ]
)
