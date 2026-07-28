# Design Note — `enum-cli`

## Problem

Practice enums with associated values by driving a tiny CLI from a `Command` (or similar) enum — not a pile of stringly `if`s.

## Scope

**In:**

- Enum for commands (at least three cases; one with associated data)
- Parse `CommandLine.arguments` into that enum (or a `Result`)
- Print something useful per case
- Non-zero exit on unknown input
- At least one unit test for parsing

**Out:**

- Real filesystem work, networking, packages beyond Foundation
- Fancy argument parsers (ArgumentParser is fine later — not required here)

## Interface

Define your own. Keep `--help` / `help` working.

## Design

Put parsing + enum in a small library target if you want tests without launching the process. CLI target only prints and exits.

## Failure behavior

Unknown command → clear message, exit `1` or `2`.

## Test strategy

Test parsing pure functions. Don’t require launching the executable in unit tests.

## Trade-off

One alternative you rejected and why.
