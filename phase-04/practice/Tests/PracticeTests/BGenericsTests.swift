// Phase 04 · Generics and some/any
//
// Reading: TSPL: Generics, Opaque and Boxed Protocol Types
//
// For every example you read or watch: write a test that checks what you
// *predict*, then run it. When it fails, fix your understanding first, then
// the expectation. Keep the wrong guess as a comment; it is the most useful line here.
//
// Write: @Test func name() { #expect(got == want) }
// "Won't compile" predictions: try them, then record the compiler error as a comment.
// Run:   swift test --package-path phase-04/practice
//
// Pin down:
// - A generic function with a `where` clause
// - `some Collection` vs `any Collection`: what `type(of:)` reports
// - An associated type inferred from a method signature
// - `any Collection<Int>` (primary associated type)

import Testing
