# Projects

One Swift package per project, named `NN-name` after the phase that
introduces it (`00-wordcount`, `01-todo`, …). `NotesApp` (Phase 10) is an
Xcode project instead.

Typical package layout:

```text
projects/NN-name/
├── README.md              # from templates/project-readme.md
├── DESIGN.md              # optional; from templates/design-note.md
├── Package.swift
├── Sources/NameCore/      # library target: the logic (tested)
├── Sources/name/          # executable target: thin CLI
└── Tests/NameCoreTests/   # Swift Testing
```

The specs live in the phase READMEs. Build them yourself. There are no
hidden solutions in this repo.
