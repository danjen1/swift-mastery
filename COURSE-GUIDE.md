# Course Guide

## Pace

About **545 focused hours** (Phase 00 refresh + 12 mastery phases). Each phase
lists an hour budget.
A “phase hour” is effort, not a deadline. If life or Python Mastery takes the
week, resume later — do not stack two phase budgets into one sitting.

Rough split inside a block of hours:

| Work | Share | Purpose |
|---|---:|---|
| Build | ~70% | Code, debug, refactor |
| Learn | ~15–20% | Docs and book chapters the phase names |
| Check | ~10–15% | `swift test`, `swift format`, short self-review |

Protect build time. Fluency comes from writing and fixing code.

## Definition of done

A phase is done when you can:

- Run the deliverable from a clean checkout
- Pass `swift test` and `swift format lint` for that work
- Explain the exit criteria out loud without notes
- Name one trade-off you made

Stretch goals never block moving on.

## Design before non-trivial work

If a task will take more than ~30 minutes, copy
[templates/design-note.md](templates/design-note.md), fill the short sections,
then build. Keep it to one page.

## AI without outsourcing the learning

Use AI to review your attempt, suggest tests, or challenge a design.

Do not paste a full solution you cannot explain. Do not treat green tests as
proof the design is sound.

## Tooling

Keep the loop small:

```bash
swift build
swift test
swift format lint --recursive Sources Tests
swift format --recursive Sources Tests   # rewrite in place when you want
```

- **SPM** + **`swift test`** — primary build and test
- **`swift format`** — Apple’s formatter (ships with the toolchain)
- **SwiftLint** — optional later for extra style/rules; not required in Phase 01
- **Xcode** — current stable; use for SwiftUI / SwiftData / device work
- **Simulator / Preview** — fine; prefer understanding over clicking alone

Add tools only when you understand their signal.

## Platforms

- **Course CLIs** target **macOS 27** (`platforms: [.macOS(.v27)]`; requires
  `swift-tools-version: 6.4`)
- **SwiftUI / SwiftData** (Phases 08–09): **iOS 27** and/or **macOS 27** — pick one platform for v1
- **Vapor** for one server phase (macOS 27 is enough to develop and test)
- Prefer portable SPM packages where the idea does not need UIKit/AppKit
- Use current stable **Xcode** / SDK that ships with those OS releases

## Quizzes

Only [Phase 00](phase-00/README.md) uses quizzes — short, self-graded, with
answers at the bottom. They never block moving on if the mini-project proves
the point. Later phases stay quiz-free.

## What we dropped (on purpose)

Session journals, weekly hour tables, formal review checklists, Core Data, and
a long App Store / OSS ladder. Optional notes can live under `journal/` if
useful.
