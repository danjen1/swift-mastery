# Phase 06 — Testing in Depth

**Hours:** ~30 · **Build:** harden earlier projects

## Goal

Choose test boundaries on purpose. Use Swift Testing's parameterized tests,
traits, and suites well, and know when XCTest is still needed.

## Learn

- [Swift Testing docs](https://developer.apple.com/documentation/testing): parameterized tests, traits (`.tags`, `.disabled`, `.timeLimit`), suites, `confirmation`, exit tests
- WWDC video: "Go further with Swift Testing"
- [Migrating from XCTest](https://developer.apple.com/documentation/testing/migratingfromxctest)
- Code coverage: `swift test --enable-code-coverage` and `xcrun llvm-cov report`
- [swift-snapshot-testing](https://github.com/pointfreeco/swift-snapshot-testing) (optional)

## Practice

As you work through **Learn**, turn each example into a prediction test:
assert what you expect, run it, and fix your understanding when it fails.
Each file lists questions to pin down.

- [`ASwiftTestingDepthTests.swift`](practice/Tests/PracticeTests/ASwiftTestingDepthTests.swift)
- [`BRandomizedTests.swift`](practice/Tests/PracticeTests/BRandomizedTests.swift)

```bash
swift test --package-path phase-06/practice
```

## Build

Improve tests on **`todo`, `kvstore`, and `organize`**:

- Parameterized tests wherever there are several similar cases
- A **randomized property-style test** in each (Swift has no built-in property
  testing, so generate random inputs with a seeded generator), e.g.:
  - `kvstore`: random set/delete sequences leave both stores in the same state
  - `todo`: save then load returns the same list
  - `convert`: A → B → A returns the original (within tolerance)
- Tag slow or filesystem tests and run them separately (`swift test --filter`)
- Read a coverage report and close one gap that matters
- Rewrite one brittle test (it checks *how* rather than *what*)
- Add a **Test strategy** section to each project's README
- Optional: a GitHub Actions workflow on a macOS runner running `swift test`

## Done when

- Each of the three projects has a randomized test
- You can explain unit vs integration tests and when a fake beats a mock
- You can explain what coverage does and does not tell you

## Skip

UI tests (Phase 10), mocking frameworks.
