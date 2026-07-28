# Design Note — `value-lab`

## Problem

Make value vs reference semantics visible with small, testable demos so Phase 01’s deeper ownership lab is not your first contact.

## Scope

**In:**

- Struct copy vs class shared mutation (assert in tests)
- `mutating` method on a struct; show `let` vs `var` binding behavior
- One `inout` example
- One short class retain-cycle demo (create cycle, break with `weak`) — can be comments + test
- CLI optional: print labels for each demo

**Out:**

- Full ARC essay, actors deep dive, SwiftUI

## Interface

`swift test` is enough. Optional `swift run value-lab` that prints demo titles.

## Design

Keep demos as plain functions or types in a library target; tests call them.

## Failure behavior

N/A for demos — tests fail if predictions are wrong.

## Test strategy

Each demo has at least one assertion you wrote after predicting the outcome.

## Trade-off

One alternative you rejected and why.
