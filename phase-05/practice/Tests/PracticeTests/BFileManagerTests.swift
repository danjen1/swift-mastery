// Phase 05 · FileManager and URL
//
// Reading: Docs: FileManager, URL
//
// For every example you read or watch: write a test that checks what you
// *predict*, then run it. When it fails, fix your understanding first, then
// the expectation. Keep the wrong guess as a comment; it is the most useful line here.
//
// Write: @Test func name() { #expect(got == want) }
// "Won't compile" predictions: try them, then record the compiler error as a comment.
// Run:   swift test --package-path phase-05/practice
//
// Pin down:
// - `URL(filePath: "a/b.tar.gz")`: `lastPathComponent`, `pathExtension`,
//   `deletingPathExtension()`
// - `moveItem` onto an existing file: what is thrown?
// - `contentsOfDirectory` order
// - `createDirectory(withIntermediateDirectories: true)` twice
//
// Add `import Foundation`.

import Testing
