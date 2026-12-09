// Phase 10 · Observation
//
// Reading: Docs: Observation; WWDC "Discover Observation in SwiftUI"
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
// - `withObservationTracking`: `onChange` fires for a property you read, not one you
//   didn't
// - Does it fire twice for two changes?

import Testing
