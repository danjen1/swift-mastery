// swift-tools-version: 6.4
// Phase 03 practice tests. Run: swift test --package-path phase-03/practice
import PackageDescription

let package = Package(
    name: "Practice03",
    platforms: [.macOS(.v27)],
    targets: [
        .testTarget(name: "PracticeTests", path: "Tests/PracticeTests")
    ]
)
