// Phase 00 · Block B: collections and control flow
//
// Reading: TSPL: Collection Types, Control Flow
//
// For every example you read or watch: write a test that checks what you
// *predict*, then run it. When it fails, fix your understanding first, then
// the expectation. Keep the wrong guess as a comment; it is the most useful line here.
//
// Write: @Test func name() { #expect(got == want) }
// "Won't compile" predictions: try them, then record the compiler error as a comment.
// Run:   swift test --package-path phase-00/practice
//
// Pin down:
// - Arrays are values: copy, change the copy, check the original
// - `dict["missing"]` type and value
// - `Set` operations `union`, `intersection`, `subtracting`
// - `switch` on a tuple with `where` and ranges
// - `stride(from: 10, to: 0, by: -3)`
// - Labeled `break` out of nested loops

import Testing
