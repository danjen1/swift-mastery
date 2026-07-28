# Design Note — `devcheck`

## Problem

Tell someone in this course repo whether the machine is ready to work: Swift
toolchain, Xcode, required tools, and course files. One labeled pass/fail line
per check; exit 0 only if every required check passes.

## Scope

**In:**

- Report Swift toolchain version (`swift --version`)
- Confirm Xcode / `xcodebuild` is usable
- Confirm `git` is on `PATH`
- Confirm current directory is a Git work tree
- Confirm course root `Package.swift` exists (`name: "swift-mastery"`)
- Labeled lines, exit 0 only when all pass, `--verbose` without changing rules
- Injectable process/FS boundaries for tests

**Out:**

- JSON output, color, config files, network checks, repair installers
- Mutating the repo or requiring a clean working tree
- Requiring SwiftLint (optional tool; not a gate)

**Status:** first slice done (Swift + `git`). Xcode, git work-tree, and
course-`Package.swift` checks still open (Phase 01).

## Interface

```bash
swift run devcheck
swift run devcheck --verbose
swift run devcheck --help
```

```text
[PASS] swift: Apple Swift version 6.4
[PASS] executable:git: found
```

## Design

- `DevcheckCore` owns checks and probing protocols
- `DevcheckCLI` parses flags and prints lines / exit codes
- `EnvironmentProbing` hides process and filesystem so tests inject fakes

## Failure behavior

- Missing toolchain or tools → `[FAIL]` line, exit `1`
- Unknown CLI flag → message + help, exit `2`

## Test strategy

- Unit-test each check with a fake probe
- Do not require a live Xcode install in unit tests
- Manual: run the real CLI once on your machine after each slice

## Trade-off

Chose SPM executable + library over a single script so checks stay testable and
match the course toolchain you will use everywhere else.
