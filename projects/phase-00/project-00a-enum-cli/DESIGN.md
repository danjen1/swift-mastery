# Design Note — `enum-cli`

## Problem

Practice enums with associated values by driving a tiny CLI from a `Command`
enum — not a pile of stringly `if`s.

## Scope

**In:**

- `Command` enum with three cases; `version` and `run` carry associated data
- `CommandParser.parse` maps argv → `Result<Command, ParseError>`
- `CommandOutput` turns each case into a printable string
- Non-zero exit (`2`) on bad input
- Unit tests for parsing and output (library only)

**Out:**

- Real filesystem work, networking, packages beyond Foundation
- Fancy argument parsers (ArgumentParser is fine later — not required here)

## Interface

```text
enum-cli help | --help | -h
enum-cli version | --version | -v
enum-cli run <path>
```

Unknown / empty / `run` without a path → `error: …` on stderr, exit `2`.

## Design

| Piece | Role |
|---|---|
| `EnumCLICore` | `Command`, `ParseError`, `CommandParser`, `CommandOutput` |
| `EnumCLICLI` | Drop argv[0], parse, print or exit |
| `EnumCLICoreTests` | Call parser/output directly — no process spawn |

Flow: argv → `CommandParser` → `Command` → `CommandOutput.message` → stdout.

## Failure behavior

| Input | Result |
|---|---|
| no args | `.empty` |
| unknown token | `.unknown` |
| `run` with no path | `.missingArgument` |

All failures print `error: <description>` and exit `2`.

## Test strategy

Test pure parse + message helpers. Do not launch the executable in unit tests.

## Trade-off

Rejected putting parse + print in one `@main` file. A library target lets tests
assert on `Result` values without spawning a process or scraping stdout.
