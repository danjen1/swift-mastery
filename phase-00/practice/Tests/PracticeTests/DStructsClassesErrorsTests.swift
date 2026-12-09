// Phase 00 · Block D: structs, classes, errors (first look)
//
// Reading: TSPL: Structures and Classes, Error Handling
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
// - Struct copy vs class shared reference
// - `===` for classes
// - `do`/`catch` with a specific error case
// - `try?` turns an error into what?
// - `#expect(throws: MyError.self) { ... }`

import Testing
