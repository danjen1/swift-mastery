# Roadmap

~545 focused hours: **Phase 00 (~25h)** language refresh, then **12 mastery
phases (~520h)**. Advance when exit criteria are met, not when the hour budget
is spent. Budgets are guides; slip absorbs into later phases — do not double load.

| Hours | Phase | Focus | Build |
|---:|---|---|---|
| 25 | [00](phase-00/README.md) | Language refresh (selective TSPL) | Quizzes + 3 mini-projects |
| 40 | [01](phase-01/README.md) | Foundations & tooling | `devcheck`; ownership lab |
| 35 | [02](phase-02/README.md) | Optionals, enums, control flow | Small CLI on enums / `Result` |
| 35 | [03](phase-03/README.md) | Structs, classes, memory | Value-heavy domain model |
| 40 | [04](phase-04/README.md) | Protocols & generics | Protocol-oriented library |
| 35 | [05](phase-05/README.md) | Errors & stdlib | One solid Foundation CLI |
| 50 | [06](phase-06/README.md) | Concurrency | Structured-concurrency service |
| 35 | [07](phase-07/README.md) | Testing | Harden prior packages |
| 55 | [08](phase-08/README.md) | SwiftUI | One sharp multi-screen app |
| 45 | [09](phase-09/README.md) | SwiftData | Persist and migrate that app |
| 40 | [10](phase-10/README.md) | Networking | Codable client + clear failures |
| 55 | [11](phase-11/README.md) | Vapor | One small HTTP API |
| 55 | [12](phase-12/README.md) | Depth & polish | Fix weak spots; improve two projects |

## Portfolio (sharp, not huge)

**Phase 00 (refresh):**

- Enum CLI, value lab, result-kit (mini)

**Mastery:**

- `devcheck` — environment verifier
- Ownership / value-semantics lab CLI
- Enum-driven CLI (deeper than 00a)
- Protocol-oriented domain library
- Foundation CLI (files, dates, or process — pick one)
- Concurrent fetcher *or* chat-style service — pick one
- One SwiftUI app
- Same app (or sibling) with SwiftData
- One networking client
- One Vapor API
- Two polished revisits in Phase 12

No capstone SaaS. Separate product work stays outside this repo; use this course
so you can read and judge that code.

## Books (use when a phase cites them)

- *The Swift Programming Language* (Apple, free) — Phase 00 spine; later phases revisit
- *Swift Concurrency by Example* (Hacking with Swift) — Phase 06
- *Advanced Swift* (objc.io) — Phases 03–04, 06 as needed
- Apple SwiftUI / SwiftData docs and tutorials — Phases 08–09
- Vapor docs — Phase 11
- Optional: *Thinking in SwiftUI*, *Point-Free* episodes on a stuck topic
