// Phase 07 · async/await and tasks
//
// Reading: TSPL: Concurrency; WWDC "Explore structured concurrency"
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
// - `async let` for three 50 ms sleeps: total time
// - Task group results arrive in completion order, not start order
// - A cancelled task: `Task.checkCancellation()` throws `CancellationError`
// - A throwing task group where one child fails: what happens to the others?

import Testing
