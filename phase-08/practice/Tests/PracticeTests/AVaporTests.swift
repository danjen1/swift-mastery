// Phase 08 · Vapor routing and content
//
// Reading: Vapor docs: routing, content, testing
//
// For every example you read or watch: write a test that checks what you
// *predict*, then run it. When it fails, fix your understanding first, then
// the expectation. Keep the wrong guess as a comment; it is the most useful line here.
//
// Write: @Test func name() { #expect(got == want) }
// "Won't compile" predictions: try them, then record the compiler error as a comment.
// Run:   swift test --package-path phase-08/practice
//
// Pin down:
// - A route with a parameter `:id`: `req.parameters.get("id", as: Int.self)` with
//   `"abc"`
// - Decoding a `Content` body with a missing field: status code
// - `Abort(.notFound)`: the default JSON body
// - A route that does not exist: status
//
// Uncomment the Vapor dependency in this phase's Package.swift.

import Testing
