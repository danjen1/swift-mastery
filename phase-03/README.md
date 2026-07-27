# Phase 03 — Structs, Classes & Memory

**Hours:** ~35 · **Build:** one sharp domain model (value-heavy)

## Goal

Default to value types; reach for classes only when identity or shared mutable
state is real. Know enough ARC and CoW to predict cost and bugs.

## Learn

- *The Swift Programming Language*: Structures and Classes; Properties; Inheritance (light)
- *Advanced Swift* chapters on value semantics / CoW as needed
- Docs: `~Copyable` only if curious — not required to finish the phase

## Build

A small domain model (e.g. invoice line items, workout sets, cleaning jobs)
implemented mostly as `struct`s. Include:

- Clear boundaries for any `class` you still need
- Equatable / Hashable where it matters
- At least one CoW or copy-cost experiment recorded as a test or short note

## Done when

- You can justify every `class` in the project in one sentence
- Model has tests for equality and mutation boundaries
- You can explain when a large struct copy is cheap vs expensive in practice
