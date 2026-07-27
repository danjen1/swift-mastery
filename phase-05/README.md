# Phase 05 — Errors & Standard Library

**Hours:** ~35 · **Build:** one solid Foundation CLI

## Goal

Throw and handle errors cleanly; use enough Foundation / standard library to
build tools without grabbing a package for every chore.

## Learn

- *The Swift Programming Language*: Error Handling; nested types as needed
- Docs: `FileManager`, `Data`, `URL`, `Date`/`Calendar`, `Process` (as needed)
- Typed throws only if your toolchain makes them natural — don’t force fashion

## Build

**Choose one** Foundation-heavy CLI:

- Backup / sync a folder with a dry-run mode, or
- Log / CSV summarizer, or
- Static file indexer

Focus on clear error surfaces (`LocalizedError` or equivalent), exit codes, and
tests with temporary directories.

## Done when

- Failures are typed or enumerated enough to test
- Happy path and at least two failure modes have tests
- You can explain when to use `Result` vs `throws` in this project
