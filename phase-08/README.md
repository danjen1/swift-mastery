# Phase 08 — Server-side Swift (Vapor)

**Hours:** ~50 · **Project:** `notes-api` (in memory)

## Goal

Build a small, correct JSON API in Swift with Vapor: routing, `Content`
decoding and validation, status codes, errors, middleware, and tests
that don't need a running server.

## Learn

- [Vapor docs](https://docs.vapor.codes/): getting started, routing, content, validation, errors, middleware, testing
- [Swift on Server](https://www.swift.org/documentation/server/) guides
- Book option: *Server-Side Swift with Vapor* (Kodeco)
- [MDN: HTTP status codes](https://developer.mozilla.org/en-US/docs/Web/HTTP/Status)
- Alternative to know about: [Hummingbird](https://docs.hummingbird.codes/) (lighter framework)

## Practice

As you work through **Learn**, turn each example into a prediction test:
assert what you expect, run it, and fix your understanding when it fails.
Each file lists questions to pin down.

- [`AVaporTests.swift`](practice/Tests/PracticeTests/AVaporTests.swift)
- [`BValidationTests.swift`](practice/Tests/PracticeTests/BValidationTests.swift)

```bash
swift test --package-path phase-08/practice
```

## Build

### Project 08 — `notes-api`

`projects/08-notes-api` (start from `vapor new` or a plain package with the
Vapor dependency). The same API is built in every language course.

| Method | Path | Result |
|---|---|---|
| `POST` | `/notes` | 201 + note; 422 on invalid input |
| `GET` | `/notes?tag=x&limit=20&offset=0` | 200 + list |
| `GET` | `/notes/:id` | 200, or 404 |
| `PATCH` | `/notes/:id` | 200, 404, or 422 |
| `DELETE` | `/notes/:id` | 204, or 404 |
| `GET` | `/healthz` | 200 `{"status": "ok"}` |

A note: `id`, `title` (1–200 chars), `body`, `tags` (lowercase words),
`createdAt`, `updatedAt`.

- A `NotesRepository` protocol with an in-memory implementation (an `actor`)
- Request DTOs separate from the stored model; validation with Vapor's `Validatable`
- Errors use one JSON shape: `{"error": {"code": "not_found", "message": "..."}}` (custom `ErrorMiddleware` or `AbortError`)
- Logging middleware: method, path, status, duration
- Tests with `VaporTesting` (`app.testing().test(...)`): happy path, 404,
  validation error, tag filter, pagination

## Done when

- All endpoints behave as in the table, with tests
- You can trace a request: SwiftNIO → Vapor routing → middleware → your handler → response
- You can explain how `Content` decodes JSON and where validation runs
- You can explain 400 vs 404 vs 409 vs 422

## Skip

Databases (Phase 09), Leaf templates, WebSockets.
