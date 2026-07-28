# Design Note — `result-kit`

## Problem

Practice errors, a small protocol, and one generic without building a real product.

## Scope

**In:**

- `Error` enum with at least two cases
- Protocol describing a validator or transformer (your choice)
- Two concrete types conforming to it
- One generic helper (e.g. `firstTruthy`, `mapAll`, or `collect`)
- At least two tests: success + failure
- Optional Block E: one `async` API that wraps the sync path

**Out:**

- Networking, SwiftUI, persistence

## Interface

Library + thin CLI that prints success or a readable error.

## Design

Keep the protocol small. Prefer `throws` for the sync API unless you have a reason to return `Result`.

## Failure behavior

Map errors to a short CLI message; exit non-zero on failure.

## Test strategy

Test the library, not the process. Cover one happy path and two failures if you can.

## Trade-off

One alternative you rejected and why.
