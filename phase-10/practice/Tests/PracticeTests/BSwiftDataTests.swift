// Phase 10 · SwiftData
//
// Reading: Docs: SwiftData; WWDC "Meet SwiftData"
//
// For every example you read or watch: write a test that checks what you
// *predict*, then run it. When it fails, fix your understanding first, then
// the expectation. Keep the wrong guess as a comment; it is the most useful line here.
//
// Write: @Test func name() { #expect(got == want) }
// "Won't compile" predictions: try them, then record the compiler error as a comment.
// Run:   swift test --package-path phase-10/practice
//
// Pin down:
// - An in-memory `ModelContainer`: insert then fetch with `FetchDescriptor`
// - A `#Predicate` filter
// - Delete rule `.cascade` vs `.nullify` on a relationship

import Testing
