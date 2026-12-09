# Phase 05 — Errors, Files & Foundation

**Hours:** ~40 · **Projects:** `organize`, `devcheck`

## Goal

Build tools that touch the real system with Foundation: files, URLs,
processes, dates, and logs, with errors a user can act on.

## Learn

- TSPL: [Error Handling](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/errorhandling) (again), including typed throws (`throws(MyError)`)
- Foundation: [`FileManager`](https://developer.apple.com/documentation/foundation/filemanager), [`URL`](https://developer.apple.com/documentation/foundation/url), [`Process`](https://developer.apple.com/documentation/foundation/process), [`Date`](https://developer.apple.com/documentation/foundation/date)
- [Swift System](https://github.com/apple/swift-system) and [Subprocess](https://github.com/swiftlang/swift-subprocess) (newer, nicer process API)
- [`swift-log`](https://github.com/apple/swift-log) or [`os.Logger`](https://developer.apple.com/documentation/os/logger)
- [`LocalizedError`](https://developer.apple.com/documentation/foundation/localizederror) for user-facing messages

## Practice

As you work through **Learn**, turn each example into a prediction test:
assert what you expect, run it, and fix your understanding when it fails.
Each file lists questions to pin down.

- [`AErrorsTests.swift`](practice/Tests/PracticeTests/AErrorsTests.swift)
- [`BFileManagerTests.swift`](practice/Tests/PracticeTests/BFileManagerTests.swift)
- [`CProcessTests.swift`](practice/Tests/PracticeTests/CProcessTests.swift)

```bash
swift test --package-path phase-05/practice
```

## Build

### Project 05a — `organize`

Tidies a folder by moving files into subfolders by type. `projects/05-organize`.

```text
$ swift run organize ~/Downloads
would move  report.pdf   -> documents/report.pdf
would move  photo.jpg    -> images/photo.jpg
skip        notes        (no extension)
3 files, 2 to move. Run with --apply to move them.
```

- **Dry run by default.** Only `--apply` changes anything.
- Rules (extension → folder) are built in, optionally overridden by a JSON file (`--rules`)
- Name collisions never overwrite; add a suffix (`photo (1).jpg`)
- An `OrganizeError` enum conforming to `LocalizedError`. Exit codes: 0 ok, 1 some files failed, 2 bad usage.
- `--verbose` logs each decision
- Tests use a temporary directory: dry run changes nothing, apply moves, collision gets a suffix, bad rules file gives a clear error

### Project 05b — `devcheck` (small, ~5h)

Checks this machine is ready for the course. `projects/05-devcheck`.

```text
$ swift run devcheck
[PASS] swift         6.4
[PASS] xcode-select  /Applications/Xcode-beta.app/Contents/Developer
[PASS] git           2.51.0
[FAIL] container     not found on PATH
```

- Each check runs a command and reports PASS or FAIL with what it found
- Checks: `swift --version`, `xcode-select -p` (must not be CommandLineTools), `git`, `container`
- Exit 0 only if every check passes; `--verbose` prints full output
- Test output parsing with plain strings; no real processes in unit tests

## Done when

- `organize` never changes anything without `--apply`, and tests prove it
- You can explain `throws`, `try?`, `try!`, `rethrows`, and typed throws
- You can explain `defer`
- `devcheck` passes on your machine

## Skip

File coordination, sandboxed app file access (that's for apps).
