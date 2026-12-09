// swift-tools-version: 6.4
// Phase 10 practice tests. Run: swift test --package-path phase-10/practice
import PackageDescription

let package = Package(
    name: "Practice10",
    platforms: [.macOS(.v27)],
    targets: [
        .testTarget(name: "PracticeTests", path: "Tests/PracticeTests")
    ]
)
