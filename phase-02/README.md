# Phase 02 — Functions, Closures, Optionals & Enums

**Hours:** ~35 · **Project:** `convert`

## Goal

Write clear functions and closures, use optionals without force-unwrapping,
and model choices with enums that carry data. Use collections and
higher-order functions (`map`, `filter`, `reduce`, `sorted(by:)`) fluently.

## Learn

- TSPL: [Closures](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/closures), [Enumerations](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/enumerations), [Optional Chaining](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/optionalchaining), [Collection Types](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/collectiontypes) (again)
- [Swift Standard Library: `Dictionary`](https://developer.apple.com/documentation/swift/dictionary), [`Result`](https://developer.apple.com/documentation/swift/result)
- Hacking with Swift: [100 Days of Swift](https://www.hackingwithswift.com/100) closures days
- Exercism Swift: `list-ops`, `flatten-array`, `sublist`

## Practice

As you work through **Learn**, turn each example into a prediction test:
assert what you expect, run it, and fix your understanding when it fails.
Each file lists questions to pin down.

- [`AOptionalsTests.swift`](practice/Tests/PracticeTests/AOptionalsTests.swift)
- [`BClosuresTests.swift`](practice/Tests/PracticeTests/BClosuresTests.swift)
- [`CEnumsTests.swift`](practice/Tests/PracticeTests/CEnumsTests.swift)
- [`DMeasurementTests.swift`](practice/Tests/PracticeTests/DMeasurementTests.swift)

```bash
swift test --package-path phase-02/practice
```

## Build

### Project 02 — `convert`

Unit converter. `projects/02-convert`.

```text
$ swift run convert 10 km mi
10 km = 6.21371 mi
$ swift run convert 100 F C
100 F = 37.7778 C
$ swift run convert --list
length: m, km, cm, mm, mi, ft, in
mass:   g, kg, lb, oz
temp:   C, F, K
```

- A **table** of units, not a chain of `if`s: `[String: Unit]` where each unit
  has a category (an `enum`) and a conversion
- Conversion is an enum with associated values:
  `.linear(factor: Double)` or `.custom(toBase: (Double) -> Double, fromBase: (Double) -> Double)`
- Converting across categories throws a typed error, never crashes
- No `!` force unwraps anywhere; use `guard let` and `??`
- `--list` prints categories in a stable order
- Parameterized tests (`@Test(arguments:)`)

Also compare with Foundation's [`Measurement`](https://developer.apple.com/documentation/foundation/measurement)
and write two sentences on when you'd use it instead.

## Done when

- `convert` passes parameterized tests, including errors
- You can explain escaping vs non-escaping closures and capture lists
- You can explain why an optional is just an enum (`.some`/`.none`)
- You can explain exhaustive `switch` and why it's a safety feature

## Skip

Generics beyond the standard library (Phase 04), result builders.
