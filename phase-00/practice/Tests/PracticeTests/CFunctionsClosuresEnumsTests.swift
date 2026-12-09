// Phase 00 · Block C: functions, closures, enums
//
// Reading: TSPL: Functions, Closures, Enumerations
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
// - Argument labels and `_`: which calls compile?
// - `inout` parameters with `&`
// - A closure capturing a variable that changes later
// - `sorted(by: >)` and trailing closure syntax
// - Enum raw values: `Planet(rawValue: 9)`
// - `CaseIterable.allCases.count`

import Testing
