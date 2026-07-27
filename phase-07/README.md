# Phase 07 — Testing

**Hours:** ~35 · **Build:** harden prior packages

## Goal

Treat tests as a design tool: arrange clear fixtures, test behavior at the right
layer, and know when a test is brittle.

## Learn

- XCTest / Swift Testing docs (use Swift Testing if you prefer modern style)
- Docs: async tests, parameterized tests, expectations only when needed
- Optional: snapshot testing for SwiftUI later — not required here

## Build

Pick **two** earlier packages (not the SwiftUI app yet) and harden them:

- Missing edge cases
- Better failure messages
- One refactor driven by a failing test you wrote first

Add a short note in each project’s `DESIGN.md` under **Test strategy** describing
what you still do *not* test and why.

## Done when

- Both projects have a clearer test story than when you left them
- You can explain arrange/act/assert and one test smell you removed
- `swift test` is green for both
