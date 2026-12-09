// Phase 10 · URLSession with a stub
//
// Reading: Docs: URLSession, URLProtocol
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
// - A `URLProtocol` subclass that returns a canned 404: what does `data(for:)` return
//   (does it throw?)
// - Decoding a body with a wrong type: the `DecodingError` and its `codingPath`
// - A timeout: which error code?
//
// Add `import Foundation`.

import Testing
