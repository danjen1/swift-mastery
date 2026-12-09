# Phase 09 — Databases (Fluent + PostgreSQL)

**Hours:** ~45 · **Project:** `notes-api` + Postgres

## Goal

Persist `notes-api` in PostgreSQL with Fluent: models, migrations,
relations, transactions, and tests against a real database. Postgres runs
in Apple's `container` runtime.

## Learn

- SQL refresh: [PostgreSQL tutorial](https://www.postgresql.org/docs/current/tutorial.html) (Part I) and [SQLBolt](https://sqlbolt.com/)
- [Vapor: Fluent overview, models, relations, migrations, query, transactions](https://docs.vapor.codes/fluent/overview/)
- [Fluent PostgreSQL driver](https://github.com/vapor/fluent-postgres-driver); raw SQL via [`SQLKit`](https://github.com/vapor/sql-kit) when you need it
- [Use The Index, Luke](https://use-the-index-luke.com/) (free): indexing basics
- Apple container: [command reference](https://github.com/apple/container/blob/main/docs/command-reference.md)

## Setup

```bash
container system start
tools/pg.sh up                  # databases: notes (dev) and notes_test (tests), port 5437
eval "$(tools/pg.sh env)"       # DATABASE_URL, TEST_DATABASE_URL
tools/pg.sh psql
```

## Practice

As you work through **Learn**, turn each example into a prediction test:
assert what you expect, run it, and fix your understanding when it fails.
Each file lists questions to pin down.

- [`AFluentTests.swift`](practice/Tests/PracticeTests/AFluentTests.swift)

```bash
swift test --package-path phase-09/practice
```

## Build

Add a Fluent implementation of `NotesRepository` and choose it by config.

- Models `Note`, `Tag`, and a `NoteTag` pivot (siblings relation). Creating a
  note with tags is **one transaction** (`db.transaction { ... }`).
- Migrations, including one later migration that changes the schema on
  purpose (e.g. add `archivedAt`)
- An index that serves `GET /notes?tag=x` (via a raw SQL migration if needed);
  show `EXPLAIN` before and after in the README
- Simple auth: `Authorization: Bearer <token>`, tokens stored **hashed** in
  an `api_tokens` table; 401 without a valid token (Vapor `BearerAuthenticator`)
- Tests use `TEST_DATABASE_URL`, run migrations up and down around each test,
  and pass the same repository suite as the in-memory version
- Config from environment variables (`Environment.get`), never hard-coded

## Done when

- The API works against Postgres and all tests pass against `notes_test`
- You can point to where each write transaction starts and ends
- You can explain what Fluent generates for a siblings query (log the SQL)
- You can explain your index with `EXPLAIN` output

## Skip

Deploying to a cloud host, Redis, queues.
