// Phase 02 · Optionals
//
// Reading: TSPL: Optional Chaining; The Basics: Optionals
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
// - Optional chaining returns an optional even for a non-optional property
// - `Optional.map` vs `flatMap`
// - `if let x {` shorthand
// - Switching over an optional with `.some` / `.none`
// - Comparing `nil == nil` and `Optional(1) == 1`

import Testing
