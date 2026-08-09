# Phase 00 — Scratch

Tiny SPM package for typing along while you read. Not a portfolio project —
throwaway experiments belong here; the real builds stay under
`projects/phase-00/`.

## Setup

```bash
cd phase-00/scratch
swift build
```

Open **this folder** (or its `Package.swift`) in Xcode if you prefer an editor
with autocomplete — not the course root.

## Run a block

| Block | Command | Source file |
|---|---|---|
| A | `swift run block-a` | `Sources/BlockA/main.swift` |
| B | `swift run block-b` | `Sources/BlockB/main.swift` |
| C | `swift run block-c` | `Sources/BlockC/main.swift` |
| D | `swift run block-d` | `Sources/BlockD/main.swift` |
| E | `swift run block-e` | `Sources/BlockE/main.swift` |

Edit the file for the block you are reading, save, re-run. Top-level statements
in `main.swift` run when the executable starts.

## How to use with the reading plan

1. Open the chapter links for the block in [reading-plan.md](../reading-plan.md).
2. Type the book’s examples (and your own twists) into that block’s `main.swift`.
3. `swift run block-…` often — compile errors are part of learning.
4. Take the quiz when the block feels explainable out loud.
5. Build the matching mini-project under `projects/phase-00/` only when the
   reading plan says so (Blocks B–D).

Skim sections you already know; spend the typing time on what feels rusty.
