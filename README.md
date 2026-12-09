# Swift Mastery

A project-based path to a strong command of modern Swift (6.4). Thirteen
phases, about **530 focused hours**, one small project per phase. Finish a
phase when its **Done when** list is true. There is no calendar.

The same project ladder runs through the Python, Go, Rust, and C courses, so
you can compare how each language solves the same problem. Swift's specialty
phase builds a SwiftUI + SwiftData app on top of the server you write.

## Start here

1. Read [COURSE-GUIDE.md](COURSE-GUIDE.md) (short), including **Setup**.
2. Open [ROADMAP.md](ROADMAP.md) and start [Phase 00](phase-00/README.md).
3. Tick boxes in [PROGRESS.md](PROGRESS.md) as you go.

```bash
swift --version         # Swift 6.4 or newer
xcode-select -p         # should point into Xcode, not CommandLineTools
```

## How each phase works

Every phase README has the same sections: **Goal**, **Learn**, **Build**,
**Done when**, **Skip**.

1. Skim the phase README.
2. Do the *Learn* items, writing each example as a prediction test in the
   phase's `practice/` folder.
3. Build the project in small slices that each build and run.
4. Stop when **Done when** is true, then tick it in `PROGRESS.md`.

## Repository map

```text
.
├── COURSE-GUIDE.md   Setup, habits, tooling, AI use
├── ROADMAP.md        Phases, hours, projects, books
├── PROGRESS.md       Checklist
├── phase-00/ … 12/   One README per phase; practice/ holds your prediction tests
├── projects/         Your packages, one folder each
├── resources/        Books, courses, videos, drills
├── templates/        Project README + design note starters
└── tools/pg.sh       PostgreSQL in Apple `container` (Phase 09+)
```
