// Phase 06 · Swift Testing in depth
//
// Reading: Swift Testing docs; WWDC "Go further with Swift Testing"
//
// For every example you read or watch: write a test that checks what you
// *predict*, then run it. When it fails, fix your understanding first, then
// the expectation. Keep the wrong guess as a comment; it is the most useful line here.
//
// Write: @Test func name() { #expect(got == want) }
// "Won't compile" predictions: try them, then record the compiler error as a comment.
// Run:   swift test --package-path phase-06/practice
//
// Pin down:
// - `@Test(arguments: zip(a, b))` vs two argument collections (how many cases?)
// - Tags and running only one tag
// - `withKnownIssue`
// - `confirmation(expectedCount:)` for a callback

import Testing
