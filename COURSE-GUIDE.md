# Course Guide

## Setup

Xcode is installed at `/Applications/Xcode-beta.app`, but the command-line
tools may still point at the standalone Command Line Tools. Point them at
Xcode once (needed for SwiftUI, previews, Instruments, and `xcodebuild`):

```bash
sudo xcode-select -s /Applications/Xcode-beta.app/Contents/Developer
xcode-select -p       # /Applications/Xcode-beta.app/Contents/Developer
swift --version
```

## Pace

About **530 focused hours** across 13 phases. A phase's hours are a budget,
not a minimum. If the exit criteria are solid, move on early. If a gap is
real, take longer.

| Work | Share | Purpose |
|---|---:|---|
| Build | ~70% | Write, build, debug, refactor |
| Learn | ~20% | Readings and videos, written up as prediction tests in `practice/` |
| Check | ~10% | `swift test`, `swift format lint`, reading your own diff |

## How to use books, courses, and videos

- **The Swift Programming Language** (free in Apple Books) is the spine.
- **Videos** ([Stanford CS193p](https://cs193p.stanford.edu/), [Hacking with Swift](https://www.hackingwithswift.com/), [Sean Allen](https://www.youtube.com/@seanallen))
  when a topic doesn't click.
- **Drills** ([Exercism Swift track](https://exercism.org/tracks/swift)) when a phase suggests them.
- **The project** is the proof.

## Definition of done

A phase is done when:

- The project builds and runs from a clean checkout following its README
- `swift test` passes and `swift format lint -r Sources Tests` is clean
- You can explain every **Done when** item out loud without notes

## Practice: prediction tests

While you read or watch, don't type examples and print them. Turn each one
into a **test that asserts what you predict**, then run it. A failing test
means your mental model was wrong; that is the most valuable moment in the
course. Fix your understanding first, then the assert, and keep the wrong
guess as a comment.

Each phase has a `practice/` folder with one file per reading block. Every
file starts with the reading it goes with and a **Pin down** list of
questions; the tests are yours to write.

```swift
// phase-00/practice/Tests/PracticeTests/BCollectionsControlFlowTests.swift
@Test func arraysAreValues() {
    let a = [1, 2, 3]
    var b = a
    b.append(4)
    #expect(a.count == 3)  // predicted 4: thought arrays were shared like classes
}
```

```bash
swift test --package-path phase-00/practice
```

Each phase's `practice/` folder is a small test-only Swift package. Phases
08–09 list their dependencies (Vapor, Fluent) commented out in
`Package.swift`; uncomment them when you start that phase's practice.

## Layout

Each project is its own Swift package under `projects/`. Split logic into a
library target so tests can reach it, and keep the executable thin:

```bash
mkdir -p projects/00-wordcount && cd projects/00-wordcount
swift package init --type executable --name wordcount
swift run wordcount --help
swift test
```

A later package can depend on an earlier one by path:
`.package(path: "../04-kvstore")`.

Copy [templates/project-readme.md](templates/project-readme.md) into each
project. For anything over ~30 minutes of work, fill in
[templates/design-note.md](templates/design-note.md) first.

## Platforms

- CLIs and the server: macOS 27 (`platforms: [.macOS(.v27)]`)
- `NotesApp` (Phase 10): pick **macOS 27** or **iOS 27** for version 1. Don't do both.

## Tooling

```bash
swift build
swift test
swift format lint -r Sources Tests      # check
swift format -i -r Sources Tests        # rewrite
```

PostgreSQL (Phase 09 onward) runs in Apple's `container` runtime, not Docker:

```bash
container system start     # once per boot
tools/pg.sh up             # creates databases `notes` and `notes_test` on port 5437
eval "$(tools/pg.sh env)"  # exports DATABASE_URL and TEST_DATABASE_URL
tools/pg.sh psql
tools/pg.sh down
```

## Using AI without skipping the learning

Use AI to review your attempt, explain a compiler error, suggest tests, or
challenge a design. Don't paste in a solution you can't explain, and don't
silence concurrency errors with `@unchecked Sendable` or `nonisolated(unsafe)`.
