# `enum-cli` (Phase 00)

Tiny CLI whose **core model is an enum** with associated values. Parse simple
arguments into cases, print a result, exit non-zero on bad input.

## From Xcode to the command line (read this once)

In Xcode, “targets,” “products,” and folders are mostly created by templates.
Here **you** declare them in `Package.swift`. That file is the recipe Swift
Package Manager (SPM) uses when you run `swift build` / `swift test` / open the
folder in Xcode (File → Open → this directory).

| SPM idea | Rough Xcode equivalent |
|---|---|
| Package (`Package.swift`) | The project / workspace recipe |
| Target | A build target (app, framework, test bundle) |
| Product | What others can run or link (`enum-cli` binary, `EnumCLICore` library) |
| `Sources/SomeTarget/` | The group of source files for that target |
| `Tests/SomeTargetTests/` | A unit-test target |

This package has **three targets**:

1. **`EnumCLICore`** (library) — enums + parser. Testable without launching a process.
2. **`EnumCLICLI`** (executable) — `@main`, reads argv, prints, exits. Depends on Core.
3. **`EnumCLICoreTests`** — XCTest against Core only.

```text
project-00a-enum-cli/
├── Package.swift          ← recipe (products + targets)
├── Sources/
│   ├── EnumCLICore/       ← library code
│   └── EnumCLICLI/        ← command-line entry point
└── Tests/
    └── EnumCLICoreTests/  ← unit tests
```

### Commands (run from *this* directory)

```bash
cd projects/phase-00/project-00a-enum-cli

swift build                 # compile all targets
swift test                  # build + run EnumCLICoreTests
swift run enum-cli help     # build (if needed) + run the executable product
swift run enum-cli --help
```

Open **this folder** (or its `Package.swift`) in Xcode — not the course root —
or you will only see the course `mastery` package.

## Install

```bash
swift build
```

## Usage

```bash
swift run enum-cli help
swift run enum-cli version
swift run enum-cli run ./path
```

## Example

```text
$ swift run enum-cli help
enum-cli — tiny enum-driven CLI (Phase 00)

Usage:
  enum-cli help
  enum-cli version
  enum-cli run <path>

Flags:
  -h, --help       same as help
  -v, --version    same as version

$ swift run enum-cli version
enum-cli 0.1.0

$ swift run enum-cli run ./src
would run at: ./src

$ swift run enum-cli nope
error: unknown command 'nope' (try: help)
# exit code 2
```

## Status

Done — reference implementation for Phase 00 layout (library + CLI + tests).

Design: [DESIGN.md](DESIGN.md). Phase: [Phase 00](../../../phase-00/README.md).
