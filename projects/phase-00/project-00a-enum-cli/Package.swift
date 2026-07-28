// swift-tools-version: 6.0
// ↑ First line matters: tells SPM which PackageDescription API this file uses.

import PackageDescription

// Package.swift is the recipe Xcode would otherwise generate for you.
// You declare: name, platforms, products (what you ship), targets (what you compile).
let package = Package(
    // Package name — used in identity; does not have to match the folder name.
    name: "enum-cli",

    // Minimum OS this package supports. macOS 14 is fine for course CLIs.
    platforms: [.macOS(.v14)],

    // Products = things a *dependent* package (or `swift run`) can use.
    // Targets = compilation units. Products point at one or more targets.
    products: [
        // Builds a runnable binary named `enum-cli` from the EnumCLICLI target.
        // `swift run enum-cli` looks up this product name.
        .executable(name: "enum-cli", targets: ["EnumCLICLI"]),

        // Optional but useful: expose the library so tests (and later packages) can import it.
        .library(name: "EnumCLICore", targets: ["EnumCLICore"]),
    ],

    targets: [
        // Library target: pure logic, no @main.
        // Default source path would be Sources/EnumCLICore; we set path explicitly for clarity.
        .target(name: "EnumCLICore", path: "Sources/EnumCLICore"),

        // Executable target: must contain exactly one @main entry point.
        // `dependencies` means "link against / allow `import EnumCLICore`".
        .executableTarget(
            name: "EnumCLICLI",
            dependencies: ["EnumCLICore"],
            path: "Sources/EnumCLICLI"
        ),

        // Test target: compiled only for `swift test`. Imports EnumCLICore, not the CLI.
        .testTarget(
            name: "EnumCLICoreTests",
            dependencies: ["EnumCLICore"],
            path: "Tests/EnumCLICoreTests"
        ),
    ]
)
