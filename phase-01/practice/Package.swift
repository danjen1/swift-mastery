// swift-tools-version: 6.4
// Phase 01 practice tests. Run: swift test --package-path phase-01/practice
import PackageDescription

let package = Package(
    name: "Practice01",
    platforms: [.macOS(.v27)],
    targets: [
        .testTarget(name: "PracticeTests", path: "Tests/PracticeTests")
    ]
)
