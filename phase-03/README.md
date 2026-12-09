# Phase 03 — Structs vs Classes, Value Semantics & ARC

**Hours:** ~35 · **Project:** `library`

## Goal

Model a domain mostly with value types. Know exactly when copying happens,
what `mutating` means, when a `class` (reference type) is the right tool,
and how ARC manages memory, including retain cycles and `weak`.

## Learn

- TSPL: [Structures and Classes](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/classesandstructures), [Properties](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/properties), [Methods](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/methods), [Initialization](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/initialization), [Automatic Reference Counting](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/automaticreferencecounting)
- *Advanced Swift*: the structs and classes chapter (value semantics, copy-on-write)
- WWDC video: "Understanding Swift Performance" (value vs reference types)
- Stanford [CS193p](https://cs193p.stanford.edu/) lecture on model design (optional)

## Practice

As you work through **Learn**, turn each example into a prediction test:
assert what you expect, run it, and fix your understanding when it fails.
Each file lists questions to pin down.

- [`AValueSemanticsTests.swift`](practice/Tests/PracticeTests/AValueSemanticsTests.swift)
- [`BClassesARCTests.swift`](practice/Tests/PracticeTests/BClassesARCTests.swift)
- [`CInitializationTests.swift`](practice/Tests/PracticeTests/CInitializationTests.swift)
- [`DMoneyDatesTests.swift`](practice/Tests/PracticeTests/DMoneyDatesTests.swift)

```bash
swift test --package-path phase-03/practice
```

## Build

### Project 03 — `library`

An in-memory library system as a **library package with tests**. `projects/03-library`.

Rules to enforce:

- A `Book` has copies. Each copy's status is an enum: `.available`,
  `.onLoan(LoanID)`, or `.lost`.
- A `Member` can hold at most 3 loans and cannot borrow while they owe fees.
- A `Loan` is due 14 days after checkout. Returning late adds a fee of
  25 cents per day, capped at $10.
- `Library.checkout(member:isbn:today:)` and `Library.returnCopy(_:today:)` are
  the only ways state changes (`mutating` methods on a `struct Library`)
- Reports: overdue loans as of a date; a member's loans and fees

Design rules:

- Pass `today` in; never call `Date()` inside the model
- Value types everywhere except where you can explain why identity matters
- Typed IDs (`struct MemberID: Hashable`) so you can't mix them up
- Money as `Decimal` or integer cents, never `Double`
- Errors as an enum conforming to `Error`; failing initializers or throwing `init` validate
- `Equatable`/`Hashable` where they matter

Also, in [`practice/`](practice/) (`BClassesARCTests.swift`): build a tiny parent/child class pair
with a retain cycle, prove it leaks (`deinit` never runs), then fix it with `weak`.

## Done when

- Every rule has a test that would fail if the rule broke
- You can explain value vs reference semantics, and why `let` on a struct blocks mutation
- You can explain copy-on-write for `Array`
- You can explain ARC, retain cycles, and `weak` vs `unowned`

## Skip

Persistence, inheritance hierarchies, `~Copyable` (read about it; optional).
