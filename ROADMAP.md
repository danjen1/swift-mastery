# Roadmap

Thirteen phases, about **530 focused hours**. Hours are a planning guide, not
a deadline. Move on when the exit criteria are met.

| Hours | Phase | Focus | Project |
|---:|---|---|---|
| 25 | [00](phase-00/README.md) | Language refresh | `wordcount` |
| 30 | [01](phase-01/README.md) | SwiftPM, modules, first tests | `todo` |
| 35 | [02](phase-02/README.md) | Functions, closures, optionals & enums | `convert` |
| 35 | [03](phase-03/README.md) | Structs vs classes, value semantics & ARC | `library` |
| 40 | [04](phase-04/README.md) | Protocols & generics | `kvstore` |
| 40 | [05](phase-05/README.md) | Errors, files & Foundation | `organize` + `devcheck` |
| 30 | [06](phase-06/README.md) | Testing in depth (Swift Testing) | Harden earlier projects |
| 45 | [07](phase-07/README.md) | Concurrency (async/await, actors, Swift 6 data-race safety) | `logstats` |
| 50 | [08](phase-08/README.md) | Server-side Swift (Vapor) | `notes-api` |
| 45 | [09](phase-09/README.md) | Databases (Fluent + PostgreSQL) | `notes-api` + Postgres |
| 70 | [10](phase-10/README.md) | Swift specialty: SwiftUI + SwiftData app | `NotesApp` |
| 35 | [11](phase-11/README.md) | Performance (Instruments, benchmarks) | Profile-guided fix |
| 50 | [12](phase-12/README.md) | Reading real code & polish | Trace notes; two polished projects |

## The project ladder

| Project | What it is |
|---|---|
| `wordcount` | `wc`-style counter for lines, words, and characters |
| `todo` | File-backed TODO CLI: add, list, done, remove |
| `convert` | Unit converter driven by a table of units |
| `library` | Domain model: books, members, loans, and late fees |
| `kvstore` | Key-value store with one protocol and two backends |
| `organize` | Sorts a folder's files; dry-run by default |
| `devcheck` | Small tool that checks your toolchain is installed |
| `logstats` | Parses access logs concurrently and reports statistics |
| `notes-api` | JSON HTTP API for notes (Vapor); Postgres in Phase 09 |
| `NotesApp` | SwiftUI app for macOS (or iOS) that talks to `notes-api` and caches with SwiftData |

## Core books

- *The Swift Programming Language* (Apple), free in Apple Books and [online](https://docs.swift.org/swift-book/): the spine
- *Advanced Swift* (objc.io): Phases 03–04, 07
- *Swift Concurrency by Example* (Hacking with Swift): Phase 07
- *Thinking in SwiftUI* (objc.io): Phase 10

Full list with courses, videos, and drills: [resources/README.md](resources/README.md).
