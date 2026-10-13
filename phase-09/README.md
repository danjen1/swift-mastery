# Phase 09 — SwiftData

**Hours:** ~45 · **Build:** persist the Phase 08 app (or a sibling)

## Goal

Model data with SwiftData, migrate calmly, and keep UI code from knowing too
much about storage.

## Learn

- Apple SwiftData docs: models, `ModelContext`, queries, relationships
- Lightweight migration / versioning notes from Apple
- Not Core Data — only peek if a SwiftData limit forces you to understand why

## Build

Add SwiftData to the Phase 08 app (preferred) or build a small sibling that
shares the same domain. Keep the same OS target (**iOS 27** or **macOS 27**).

Include:

- At least two related models
- Create / read / update / delete paths exercised in UI
- One migration or model change you perform deliberately after the first schema
- A thin boundary so views don’t scatter raw fetch logic everywhere

## Done when

- Data survives relaunch
- You can explain the model graph and where fetches live
- You can describe what would break if you renamed a property carelessly
