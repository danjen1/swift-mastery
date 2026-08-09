# Phase 00 — Language Refresh

**Hours:** ~25 · **Build:** three tiny prove-it packages

## Goal

Refresh core Swift from *[The Swift Programming Language](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/)* before the mastery phases. Selective reading — not the whole book. Prove understanding with short quizzes and three mini-projects.

## How this phase works

1. Follow [reading-plan.md](reading-plan.md) block by block.
2. Type along in [`scratch/`](scratch/) (`swift run block-a` … `block-e`).
3. After each block, take the matching quiz under `quizzes/` (self-graded; answers at the bottom).
4. Build the mini-project named for that block when the plan says so.
5. Move on when you can explain the block out loud — a low quiz score is a signal to re-read, not a gate.

Quizzes exist **only in Phase 00**. The rest of the course stays quiz-free.

## Learn

Selective TSPL chapters listed in the reading plan. Skip the Language Reference / grammar appendix until a later phase cites a topic.

Scratch package (not portfolio): [`scratch/`](scratch/) — edit `Sources/BlockA/main.swift` (etc.) while you read.

## Build

Stubs live under `projects/phase-00/`:

| Project | After block | Idea |
|---|---|---|
| [`project-00a-enum-cli`](../projects/phase-00/project-00a-enum-cli/) | B | Enum-driven command CLI (SPM walkthrough) |
| [`project-00b-value-lab`](../projects/phase-00/project-00b-value-lab/) | C | Value vs reference demos |
| [`project-00c-result-kit`](../projects/phase-00/project-00c-result-kit/) | D | Small `throws` + protocol library |

Each stub has `README.md` + `DESIGN.md` + a minimal package. Fill them in; keep scope tiny.

## Done when

- Baseline filled: [`journal/01-baseline.md`](../journal/01-baseline.md)
- All five quizzes attempted (re-take weak spots once if you want)
- Three mini-projects build, have at least one real test each, and you can explain them without notes
- You can describe optionals-as-enums, `struct` vs `class`, a simple protocol + generic, and `async` at overview level

## Skip

Cover-to-cover TSPL, SwiftUI, SwiftData, Vapor, formal review forms. Those come later.
