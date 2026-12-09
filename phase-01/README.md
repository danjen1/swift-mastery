# Phase 01 — SwiftPM, Modules & First Tests

**Hours:** ~30 · **Project:** `todo`

## Goal

Understand Swift packages, targets, products, dependencies, and access
control. Ship a small CLI with a separate, tested storage module.

## Learn

- [Swift Package Manager docs](https://docs.swift.org/swiftpm/documentation/packagemanagerdocs/): packages, targets, dependencies
- TSPL: [Access Control](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/accesscontrol)
- [Swift Argument Parser](https://swiftpackageindex.com/apple/swift-argument-parser/documentation/argumentparser)
- [Swift Testing](https://developer.apple.com/documentation/testing): `@Test`, `#expect`, `#require`
- [`Codable`](https://developer.apple.com/documentation/swift/codable) and [`JSONEncoder`](https://developer.apple.com/documentation/foundation/jsonencoder)
- WWDC video: "Meet Swift Testing"

## Practice

As you work through **Learn**, turn each example into a prediction test:
assert what you expect, run it, and fix your understanding when it fails.
Each file lists questions to pin down.

- [`ACodableTests.swift`](practice/Tests/PracticeTests/ACodableTests.swift)
- [`BSwiftTestingTests.swift`](practice/Tests/PracticeTests/BSwiftTestingTests.swift)
- [`CFilesTests.swift`](practice/Tests/PracticeTests/CFilesTests.swift)

```bash
swift test --package-path phase-01/practice
```

## Build

### Project 01 — `todo`

File-backed TODO list. `projects/01-todo` with targets `TodoCore` (library)
and `todo` (executable).

```text
$ swift run todo add "write DESIGN.md"
added 1
$ swift run todo list
[ ] 1 write DESIGN.md
$ swift run todo done 1
```

- Subcommands `add`, `list`, `done`, `remove` with Swift Argument Parser
- Store tasks as JSON with `Codable` (default `~/.todo.json`, override with `--file`)
- `TodoCore` loads, saves, adds, completes, removes. The executable only parses and prints.
- A missing file means an empty list. A corrupt file is an error, and the tool
  never overwrites a file it could not parse.
- Write safely: `Data.write(to:options: .atomic)`
- Swift Testing tests for `TodoCore` using a temporary directory

## Done when

- `todo` works end to end with tests passing
- You can explain package vs target vs product vs module
- You can explain `internal` (the default), `public`, `private`, `fileprivate`, and `@testable import`
- You can explain why `.atomic` writes are safer

## Skip

Publishing packages, plugins, macros.
