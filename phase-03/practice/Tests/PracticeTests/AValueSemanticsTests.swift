// Phase 03 · Value semantics and copy-on-write
//
// Reading: TSPL: Structures and Classes; Advanced Swift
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
// - A `let` struct: calling a `mutating` method (record the compiler error)
// - Array of structs copied, then one element changed
// - A struct containing a class reference: what copying shares
// - Copy-on-write: `isKnownUniquelyReferenced` on your own box type

import Testing
