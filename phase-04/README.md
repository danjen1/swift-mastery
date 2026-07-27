# Phase 04 — Protocols & Generics

**Hours:** ~40 · **Build:** protocol-oriented library

## Goal

Design small protocols with clear semantics; use generics and associated types
without drowning in type errors you can’t read.

## Learn

- *The Swift Programming Language*: Protocols; Generics; Opaque/existential types (basics)
- *Advanced Swift* protocol chapters selectively
- Docs: `some` vs `any`, primary associated types

## Build

A small reusable library (SPM target) — e.g. validation, pagination, or a
repository protocol with two concrete backends (in-memory + fake file).

Include:

- One protocol with an associated type
- One generic function constrained by that protocol
- A place you chose `some` over `any` (or the reverse) and why

## Done when

- You can read a protocol-witness / associated-type error and fix it without panic
- Library has tests against the protocol, not only one concrete type
- You can explain existential vs opaque at a practical level
