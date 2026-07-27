# Projects

Independently runnable portfolio work. Every project uses the **same file
layout and the same section headings**; fill them with that project's facts.

```text
project-NN-short-name/
├── README.md       # How to install, run, and use it
├── DESIGN.md       # Copy from templates/design-note.md, then fill in
├── Package.swift   # (or an .xcodeproj / Xcode package for app targets)
├── Sources/
└── Tests/
```

App phases (SwiftUI / SwiftData) may use an Xcode project or SPM iOS/macOS
app target — still keep `README.md` + `DESIGN.md` at the project root.

## README.md (shared outline)

Copy [templates/project-readme.md](../templates/project-readme.md):

1. **What** — one short paragraph
2. **Install**
3. **Usage**
4. **Example**
5. **Status** — done vs still open (keep brief)
6. Link to `DESIGN.md`

## DESIGN.md (shared outline)

Copy [templates/design-note.md](../templates/design-note.md). Keep it to about
one page. Update scope when you finish a slice; do not grow a second novel.

Do not import hidden solutions. Start by building
[`project-00-devcheck`](project-00-devcheck/) in Phase 01.
