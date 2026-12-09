// Phase 03 · Classes and ARC
//
// Reading: TSPL: Automatic Reference Counting
//
// For every example you read or watch: write a test that checks what you
// *predict*, then run it. When it fails, fix your understanding first, then
// the expectation. Keep the wrong guess as a comment; it is the most useful line here.
//
// Write: @Test func name() { #expect(got == want) }
// "Won't compile" predictions: try them, then record the compiler error as a comment.
// Run:   swift test --package-path phase-03/practice
//
// Pin down:
// - `deinit` runs when the last strong reference goes away (set a flag)
// - A parent/child retain cycle: `deinit` never runs
// - `weak` reference becomes `nil`
// - Closure capturing `self` strongly vs `[weak self]`

import Testing
