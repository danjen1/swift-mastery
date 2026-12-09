// Phase 04 · Protocols
//
// Reading: TSPL: Protocols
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
// - A protocol extension default implementation, overridden in one type
// - A method only in the extension (not a requirement), called through `any P` vs the
//   concrete type
// - Conformance added in an extension
// - Synthesized `Equatable` and `Hashable`; use in a `Set`

import Testing
