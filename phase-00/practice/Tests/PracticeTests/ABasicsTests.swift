// Phase 00 · Block A: basics, operators, strings
//
// Reading: TSPL: The Basics, Basic Operators, Strings and Characters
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
// - `7 / 2`, `-7 / 2`, `-7 % 2`, `7.0 / 2`
// - `Int.max &+ 1` (overflow operators); plain `+` traps instead (try it in a scratch
//   file)
// - `"🇺🇸".count`, `.unicodeScalars.count`, `.utf8.count`
// - String interpolation with a computed expression
// - Closed vs half-open ranges: `(1...3).count`, `(1..<3).count`
// - `??` with nil and non-nil

import Testing

@Test func arithmetic() {
  let a: Int = 7 / 2
  #expect(a == 3)
  let b: Int = -7 / 2
  #expect(b == -3)
  let c: Int = -7 % 2
  #expect(c == -1)
  let d: Double = 7.0 / 2
  #expect(d == 3.5)
}

@Test func stringCount() {
  let flag = "🇺🇸"
  #expect(flag.count == 1)
  #expect(flag.unicodeScalars.count == 2)
  #expect(flag.utf8.count == 8)

}
