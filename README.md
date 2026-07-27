# Swift Mastery

A project-based path to a strong command of Swift — language first, then
SwiftUI, SwiftData, and one Vapor service.

**Pace:** about **520 focused hours** across **12 phases**. Work in **phase
hours**, not calendar weeks. You may run this beside Python Mastery; expect
Swift hours to stretch when Python takes most of a week.

You have some Swift / SwiftUI exposure. This course fills the gaps: value vs
reference semantics, ownership, protocols, generics, concurrency, testing, then
enough app and server work to read real code with confidence.

## Start here

1. Skim [COURSE-GUIDE.md](COURSE-GUIDE.md) (short).
2. Open [ROADMAP.md](ROADMAP.md) and begin [Phase 01](phase-01/README.md).
3. Check progress in [PROGRESS.md](PROGRESS.md).

```bash
swift build
swift run mastery status
swift test
swift format lint --recursive Sources Tests
```

## How each phase works

Each phase README has: **goal**, **learn**, **build**, **done when**, plus an
**hours** budget.

1. Read the phase README.
2. For non-trivial work, write a short [design note](templates/design-note.md).
3. Build in small runnable slices. Run checks often.
4. Stop when you meet the exit criteria — not when the hour budget ends.

No session journals, hour tables, quizzes, or review forms. Keep notes only
when they help *you*.

## Repository map

```text
.
├── COURSE-GUIDE.md   Pace, habits, AI use, books, tooling
├── ROADMAP.md        12 phases by hour budget
├── PROGRESS.md       Checklist
├── phase-01/ … 12/   One README each
├── projects/         Portfolio projects (start with project-00-devcheck)
├── journal/          Optional notes
├── templates/        DESIGN.md + README.md starters
├── Package.swift     Course `mastery` CLI
└── Sources/          Small helpers for the course CLI
```

## Current focus

**Phase 01 — Foundations & Tooling.** Build `devcheck`, then the value /
reference / ownership deep dive. See [PROGRESS.md](PROGRESS.md).
