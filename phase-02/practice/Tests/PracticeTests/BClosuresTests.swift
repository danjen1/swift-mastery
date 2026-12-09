// Phase 02 · Closures
//
// Reading: TSPL: Closures
//
// For every example you read or watch: write a test that checks what you
// *predict*, then run it. When it fails, fix your understanding first, then
// the expectation. Keep the wrong guess as a comment; it is the most useful line here.
//
// Write: @Test func name() { #expect(got == want) }
// "Won't compile" predictions: try them, then record the compiler error as a comment.
// Run:   swift test --package-path phase-02/practice
//
// Pin down:
// - Capture of a `var` vs a capture list `[x]` snapshot
// - An escaping closure stored and called later
// - `reduce(into:)` building a dictionary
// - `map`, `compactMap`, `flatMap` on arrays
// - `lazy.map`: when does the closure run?

import Testing
