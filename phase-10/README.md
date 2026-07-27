# Phase 10 — Networking

**Hours:** ~40 · **Build:** Codable client with clear failures

## Goal

Fetch and decode remote data without spaghetti; surface failures so UI or CLI
can act.

## Learn

- Docs: `URLSession`, `async` bytes/data APIs, `Codable`, `JSONDecoder` strategies
- Error mapping: transport vs HTTP vs decode

## Build

A small client library + thin UI or CLI consumer. Use a public JSON API or a
local mock server.

Must include:

- Typed endpoints or resources
- Timeouts and non-2xx handling
- Decode errors that name the path/field when practical
- Tests with `URLProtocol` or a fake session — no live network required for CI

## Done when

- You can explain the request lifecycle end-to-end
- Offline / 4xx / bad JSON paths are tested
- UI/CLI never sees raw `Error` without a user-facing case
