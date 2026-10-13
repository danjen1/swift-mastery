# Projects

Independently runnable portfolio work, grouped by phase folder. Every project
uses the **same file layout and the same section headings**; fill them with
that project's facts.

```text
projects/
├── phase-00/
│   ├── project-00a-enum-cli/
│   ├── project-00b-value-lab/
│   └── project-00c-result-kit/
└── phase-01/
    └── project-01-devcheck/
```

Inside each project:

```text
project-NN-short-name/
├── README.md       # How to install, run, and use it
├── DESIGN.md       # Copy from templates/design-note.md, then fill in
├── Package.swift   # (or an .xcodeproj for app targets)
├── Sources/
└── Tests/
```

**New to SPM?** Start with
[phase-00/project-00a-enum-cli/README.md](phase-00/project-00a-enum-cli/README.md)
(“From Xcode to the command line”) and its commented `Package.swift`.

App phases (SwiftUI / SwiftData) may use an Xcode project or SPM app target for
**iOS 27** or **macOS 27** — still keep `README.md` + `DESIGN.md` at the project
root. Course CLIs use `.macOS(.v27)`.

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

Do not import hidden solutions.

**Phase 00 first:** [`project-00a-enum-cli`](phase-00/project-00a-enum-cli/),
[`project-00b-value-lab`](phase-00/project-00b-value-lab/),
[`project-00c-result-kit`](phase-00/project-00c-result-kit/).

**Then Phase 01:** [`project-01-devcheck`](phase-01/project-01-devcheck/).
