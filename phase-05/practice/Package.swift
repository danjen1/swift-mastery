// swift-tools-version: 6.4
// Phase 05 practice tests. Run: swift test --package-path phase-05/practice
import PackageDescription

let package = Package(
    name: "Practice05",
    platforms: [.macOS(.v27)],
    targets: [
        .testTarget(name: "PracticeTests", path: "Tests/PracticeTests")
    ]
)
