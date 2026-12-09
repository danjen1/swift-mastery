// Phase 08 · Vapor validation
//
// Reading: Vapor docs: validation
//
// For every example you read or watch: write a test that checks what you
// *predict*, then run it. When it fails, fix your understanding first, then
// the expectation. Keep the wrong guess as a comment; it is the most useful line here.
//
// Write: @Test func name() { #expect(got == want) }
// "Won't compile" predictions: try them, then record the compiler error as a comment.
// Run:   swift test --package-path phase-08/practice
//
// Pin down:
// - `Validatable` with `.count(1...200)` on a title: the error message
// - Two failing validations: one error or two?

import Testing
