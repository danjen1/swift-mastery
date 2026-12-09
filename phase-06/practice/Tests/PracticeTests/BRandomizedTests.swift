// Phase 06 · Randomized property-style tests
//
// Reading: Docs: RandomNumberGenerator
//
// For every example you read or watch: write a test that checks what you
// *predict*, then run it. When it fails, fix your understanding first, then
// the expectation. Keep the wrong guess as a comment; it is the most useful line here.
//
// Write: @Test func name() { #expect(got == want) }
// "Won't compile" predictions: try them, then record the compiler error as a comment.
// Run:   swift test --package-path phase-06/practice
//
// Pin down:
// - A seeded generator you write (e.g. SplitMix64): same seed, same sequence
// - Sorting twice equals sorting once, over 1,000 random arrays
// - Reversing twice gives the original

import Testing
