// Phase 01 · Files and atomic writes
//
// Reading: Docs: FileManager, Data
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
// - `FileManager.default.temporaryDirectory` plus a UUID folder
// - `Data.write(to:options: .atomic)` then read back
// - Reading a missing file: the error type and code
// - `fileExists(atPath:isDirectory:)`
//
// Add `import Foundation`.

import Testing
