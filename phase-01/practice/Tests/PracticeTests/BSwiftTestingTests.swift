// Phase 01 · Swift Testing
//
// Reading: Swift Testing docs; WWDC "Meet Swift Testing"
//
// For every example you read or watch: write a test that checks what you
// *predict*, then run it. When it fails, fix your understanding first, then
// the expectation. Keep the wrong guess as a comment; it is the most useful line here.
//
// Write: @Test func name() { #expect(got == want) }
// "Won't compile" predictions: try them, then record the compiler error as a comment.
// Run:   swift test --package-path phase-01/practice
//
// Pin down:
// - `#expect` vs `#require`: does the test continue after a failure?
// - `@Test(arguments:)` with three inputs
// - `#expect(throws:)` with a specific error value
// - `@Suite` with `init` running before each test: prove a fresh instance per test

import Testing
