# Swift Mastery

A project-based path to a strong command of Swift — language first, then
SwiftUI, SwiftData, and one Vapor service.

**Pace:** about **545 focused hours** across **Phase 00 + 12 mastery phases**.
Work in **phase hours**, not calendar weeks. You may run this beside Python
Mastery; expect Swift hours to stretch when Python takes most of a week.

You have some Swift / SwiftUI exposure. Start with a selective language
refresh, then fill the gaps: ownership, protocols, generics, concurrency,
testing, and enough app/server work to read real code with confidence.

## Start here

1. Skim [COURSE-GUIDE.md](COURSE-GUIDE.md) (short).
2. Open [ROADMAP.md](ROADMAP.md) and begin [Phase 00](phase-00/README.md).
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

No session journals, hour tables, or review forms. **Quizzes exist only in
Phase 00** (self-graded). Keep other notes only when they help *you*.

## Repository map

```text
.
├── COURSE-GUIDE.md   Pace, habits, AI use, books, tooling
├── ROADMAP.md        Phase 00 + 12 phases by hour budget
├── PROGRESS.md       Checklist
├── phase-00/         Language refresh (reading plan + quizzes)
├── phase-01/ … 12/   Mastery phases
├── projects/         phase-00/ … phase-NN/ project folders
├── journal/          Optional notes + baseline
├── templates/        DESIGN.md + README.md starters
├── Package.swift     Course `mastery` CLI
└── Sources/          Small helpers for the course CLI
```

## Current focus

**Phase 00 — Language Refresh.** Follow
[phase-00/reading-plan.md](phase-00/reading-plan.md). See [PROGRESS.md](PROGRESS.md).
