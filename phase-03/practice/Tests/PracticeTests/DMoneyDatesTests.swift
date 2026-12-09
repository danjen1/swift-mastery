// Phase 03 · Decimal and dates
//
// Reading: Docs: Decimal, Calendar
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
// - `Decimal(string: "0.1")! + Decimal(string: "0.2")!` vs the same with `Double`
// - `Calendar.current.date(byAdding: .day, value: 14, to:)`
// - Days between two dates with `dateComponents`
//
// Add `import Foundation`.

import Testing
