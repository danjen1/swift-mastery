// Phase 01 · Codable and JSON
//
// Reading: Docs: Codable, JSONEncoder, JSONDecoder
//
// For every example you read or watch: write a test that checks what you
// *predict*, then run it. When it fails, fix your understanding first, then
// the expectation. Keep the wrong guess as a comment; it is the most useful line here.
//
// Write: @Test func name() { #expect(got == want) }
// "Won't compile" predictions: try them, then record the compiler error as a comment.
// Run:   swift test --package-path phase-01/practice
//
// Pin down:
// - Encode a struct with `.sortedKeys` and `.prettyPrinted`
// - Decoding with a missing required key: which `DecodingError` case?
// - A missing optional field decodes as `nil`
// - `CodingKeys` to rename a field
// - `Date` with `.iso8601` strategy round-trip
//
// Add `import Foundation`.

import Testing
