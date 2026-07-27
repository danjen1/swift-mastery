# Phase 02 — Optionals, Enums & Control Flow

**Hours:** ~35 · **Build:** small enum-driven CLI

## Goal

Make optionals, enums (especially with associated values), `Result`, and
pattern matching feel natural — not something you dodge with force unwraps.

## Learn

- *The Swift Programming Language*: Optionals; Enumerations; Control Flow; Error Handling intro
- Docs: `Optional`, `Result`, `guard` vs nested `if`

## Build

One small CLI (pick a domain you care about) where the **core model is an
enum** with associated values — e.g. commands, parse outcomes, or a tiny state
machine.

Also do:

- Rewrite a force-unwrap path into `guard` / `flatMap` / `Result`
- Exhaustive `switch` that the compiler enforces when you add a case
- Nested optional vs clearly named enum cases — pick the clearer one and say why

## Done when

- No force unwraps outside an explained test or truly impossible case
- You can explain `Optional` as an enum
- CLI has tests for success and failure paths
