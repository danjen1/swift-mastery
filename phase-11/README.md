# Phase 11 — Vapor

**Hours:** ~55 · **Build:** one small HTTP API

## Goal

Stand up a real server Swift service: routes, validation, persistence (Fluent
or a thin alternative), and tests. Enough to read and modify Vapor code with
confidence.

## Learn

- Vapor docs: routing, content, validation, Fluent (or equivalent), testing
- Align async habits with Phase 06

## Build

One small JSON API (e.g. jobs, notes, or inventory). Include:

- CRUD for one primary resource
- Input validation with clear 4xx bodies
- Persistence (SQLite is fine)
- Application tests that hit routes without manual clicking

Deploy is optional; local correctness matters more.

## Done when

- `swift test` covers happy path and validation failure
- You can explain request → route → model → response
- You know what you’d add next for auth — without building a full auth product
