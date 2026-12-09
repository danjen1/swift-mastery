# Phase 12 — Reading Real Code & Polish

**Hours:** ~50 · **Build:** trace notes; two portfolio-ready projects

## Goal

Find your way around an unfamiliar codebase without reading it top to
bottom. Then close your weak spots and leave two projects you'd show anyone.

## Learn

- Pick **one**: [Vapor](https://github.com/vapor/vapor), [Swift Argument Parser](https://github.com/apple/swift-argument-parser), [swift-collections](https://github.com/apple/swift-collections), [SwiftNIO](https://github.com/apple/swift-nio), or [The Composable Architecture](https://github.com/pointfreeco/swift-composable-architecture)
- Use Xcode's "Jump to Definition" and "Find Call Hierarchy", plus breakpoints, to confirm what you read

## Build

**Part 1: trace (~20h).** Pick one behavior, e.g. "How does Argument Parser
turn `CommandLine.arguments` into my command's properties?" Write a one-page
note in `projects/12-trace/README.md`:

- Entry point and call path (file:function list)
- Key types and protocols, and who owns what
- Which tests pin the behavior
- One thing you'd change and why

**Part 2: polish (~30h).**

1. List three weak areas from Phases 00–11; do a focused drill or tiny spike for each
2. Bring **two** projects to portfolio quality (`NotesApp` is a good one): a
   README a stranger can follow, meaningful tests, `swift format` clean, no dead code
3. Optional: one small upstream docs or bug-fix PR

## Done when

- Your trace note lets you find the path again in 10 minutes
- Two projects run from a clean clone using only their README
- `PROGRESS.md` is fully up to date
