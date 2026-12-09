// swift-tools-version: 6.4
// Phase 00 practice tests. Run: swift test --package-path phase-00/practice
import PackageDescription

let package = Package(
    name: "Practice00",
    platforms: [.macOS(.v27)],
    targets: [
        .testTarget(name: "PracticeTests", path: "Tests/PracticeTests")
    ]
)
