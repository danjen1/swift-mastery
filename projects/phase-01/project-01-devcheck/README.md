# `devcheck`

Answers one question: is this machine ready to work on the Swift Mastery
course? Prints one labeled pass/fail line per check; exits 0 only when every
required check passes.

## Install

From this directory:

```bash
swift build
```

## Usage

```bash
swift run devcheck
swift run devcheck --verbose
swift run devcheck --help
```

Run from anywhere inside the course repo once the course-package check lands.
Until then, the first slice only checks Swift and `git`.

## Example

```text
[PASS] swift: Apple Swift version 6.4
[PASS] executable:git: found
```

Exit codes: `0` all pass · `1` check failure · `2` bad CLI usage.

## Status

| Check | Status |
|---|---|
| Swift toolchain version | Done (first slice) |
| `git` on `PATH` | Done (first slice) |
| Xcode / `xcodebuild` usable | Open (Phase 01) |
| Git work tree | Open (Phase 01) |
| Course `Package.swift` present | Open (Phase 01) |

Design: [DESIGN.md](DESIGN.md). Phase work: [Phase 01](../../../phase-01/README.md).

SPM layout: see [project-00a-enum-cli](../../phase-00/project-00a-enum-cli/README.md) if targets are new to you.
