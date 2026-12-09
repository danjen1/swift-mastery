// Phase 07 · Actors
//
// Reading: WWDC "Protect mutable state with Swift actors"
//
// For every example you read or watch: write a test that checks what you
// *predict*, then run it. When it fails, fix your understanding first, then
// the expectation. Keep the wrong guess as a comment; it is the most useful line here.
//
// Write: @Test func name() { #expect(got == want) }
// "Won't compile" predictions: try them, then record the compiler error as a comment.
// Run:   swift test --package-path phase-07/practice
//
// Pin down:
// - An actor counter incremented from 100 tasks: final value
// - Calling an actor method requires `await` from outside
// - Reentrancy: state read before and after an `await` inside an actor method can differ

import Testing
