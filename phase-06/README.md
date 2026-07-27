# Phase 06 — Concurrency

**Hours:** ~50 · **Build:** one structured-concurrency service

## Goal

Write cancellation-safe concurrent code with `async`/`await`, tasks, and actors.
Read concurrent Swift without guessing who owns the state.

## Learn

- *Swift Concurrency by Example* (core chapters)
- Apple: structured concurrency, actors, `Sendable`
- *Advanced Swift* concurrency material selectively

## Build

**Choose one:**

- Concurrent URL fetcher (bounded concurrency, timeouts, clear failure report), or
- Small async chat-style in-process service (connect, broadcast, clean shutdown)

Focus on correctness under cancel, not feature count. Prefer actors or isolated
state over ad-hoc locks.

## Done when

- You can explain tasks vs threads at a practical level
- Shutdown / cancellation does not leak work in the happy path
- Tests cover at least one concurrency edge (timeout, cancel, or race you fixed)
- You can say why a type is `Sendable` (or why it isn’t)
