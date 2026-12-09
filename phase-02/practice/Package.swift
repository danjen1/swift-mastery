// swift-tools-version: 6.4
// Phase 02 practice tests. Run: swift test --package-path phase-02/practice
import PackageDescription

let package = Package(
    name: "Practice02",
    platforms: [.macOS(.v27)],
    targets: [
        .testTarget(name: "PracticeTests", path: "Tests/PracticeTests")
    ]
)
