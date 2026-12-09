// Phase 09 · Fluent (in-memory SQLite)
//
// Reading: Vapor docs: Fluent
//
// For every example you read or watch: write a test that checks what you
// *predict*, then run it. When it fails, fix your understanding first, then
// the expectation. Keep the wrong guess as a comment; it is the most useful line here.
//
// Write: @Test func name() { #expect(got == want) }
// "Won't compile" predictions: try them, then record the compiler error as a comment.
// Run:   swift test --package-path phase-09/practice
//
// Pin down:
// - A model saved then queried back
// - A siblings relation: attach and load
// - A transaction that throws: is the row saved?
// - A unique constraint violation: what is thrown?
// - Log the SQL Fluent generates for a filtered query
//
// Uncomment the Fluent dependencies in this phase's Package.swift. Practice uses
// in-memory SQLite; the project uses Postgres.

import Testing
