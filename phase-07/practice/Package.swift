// swift-tools-version: 6.4
// Phase 07 practice tests. Run: swift test --package-path phase-07/practice
import PackageDescription

let package = Package(
    name: "Practice07",
    platforms: [.macOS(.v27)],
    targets: [
        .testTarget(name: "PracticeTests", path: "Tests/PracticeTests")
    ]
)
