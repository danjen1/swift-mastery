// swift-tools-version: 6.4
// Phase 06 practice tests. Run: swift test --package-path phase-06/practice
import PackageDescription

let package = Package(
    name: "Practice06",
    platforms: [.macOS(.v27)],
    targets: [
        .testTarget(name: "PracticeTests", path: "Tests/PracticeTests")
    ]
)
