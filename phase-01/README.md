# Phase 01 — Foundations & Tooling

**Hours:** ~40 · **Build:** `devcheck`; ownership lab

## Goal

Get a reliable toolchain and a correct mental model of value types, reference
types, mutability, and ownership. Setup is not a separate phase — build the
verifier here, then go deep on the language.

## Learn

- Revisit TSPL Structures and Classes / Properties / Methods / ARC as needed
  (Phase 00 should already cover first contact)
- Docs: value vs reference semantics, ARC at a practical level, modules/packages
- Tool docs only as needed: SPM, `swift test`, `swift format`, Xcode

## Build

### 1. `devcheck`

Project: [`projects/phase-01/project-01-devcheck/`](../projects/phase-01/project-01-devcheck/).

Answers: is this machine ready to work on Swift Mastery?

Target behavior:

- Report Swift toolchain version
- Confirm `xcodebuild` / Xcode developer dir is usable
- Confirm `git` on `PATH`
- Confirm current dir is a Git work tree (walk up as needed)
- Confirm course root `Package.swift` exists (`name: "swift-mastery"`)
- One labeled line per check; exit 0 only if all required checks pass
- `--verbose` without changing pass/fail
- Injectable process/FS boundaries for tests

Ship a first slice early (Swift version + `git` is enough), then finish the rest.

### 2. Ownership lab

CLI or test suite that demonstrates and reports:

1. `struct` copy vs `class` shared identity
2. `mutating` methods and why `let` blocks them on structs
3. `inout` aliasing — predict, then verify
4. Weak/unowned vs strong in a tiny retain-cycle demo (class only)
5. When you’d pick `actor` instead of `class` (one paragraph + tiny example)

## Done when

- You can explain SPM layout, `.build/`, and why the course package exists
- `devcheck` meets the behavior above with green checks
- You can explain value vs reference, mutation rules, and ARC trade-offs without notes
- Ownership lab runs with tests

## Skip

Hour logs, session journals, formal review forms. Optional notes under
`journal/` if you want them.
