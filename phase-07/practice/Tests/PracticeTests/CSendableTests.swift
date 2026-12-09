// Phase 07 · Sendable and isolation
//
// Reading: Swift 6 migration guide
//
// For every example you read or watch: write a test that checks what you
// *predict*, then run it. When it fails, fix your understanding first, then
// the expectation. Keep the wrong guess as a comment; it is the most useful line here.
//
// Write: @Test func name() { #expect(got == want) }
// "Won't compile" predictions: try them, then record the compiler error as a comment.
// Run:   swift test --package-path phase-07/practice
//
// Pin down:
// - Passing a non-`Sendable` class into a `Task` (record the compiler error)
// - A `final class` with only `let` `Sendable` properties
// - `@MainActor` function called from a background task

import Testing
