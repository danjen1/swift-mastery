// Phase 05 · Errors in depth
//
// Reading: TSPL: Error Handling
//
// For every example you read or watch: write a test that checks what you
// *predict*, then run it. When it fails, fix your understanding first, then
// the expectation. Keep the wrong guess as a comment; it is the most useful line here.
//
// Write: @Test func name() { #expect(got == want) }
// "Won't compile" predictions: try them, then record the compiler error as a comment.
// Run:   swift test --package-path phase-05/practice
//
// Pin down:
// - Typed throws `throws(ParseError)`: the `catch` is exhaustive
// - `rethrows` with a throwing and a non-throwing closure
// - `defer` order with three defers
// - `Result` from a throwing call with `Result { try f() }`
// - `LocalizedError.errorDescription` in `localizedDescription`
//
// Add `import Foundation`.

import Testing
