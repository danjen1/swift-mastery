# Phase 08 — SwiftUI

**Hours:** ~55 · **Build:** one sharp multi-screen app

## Goal

Build UI as data-driven views: state ownership, navigation, and previews you
trust. Prefer understanding over stacking modifiers.

## Learn

- Apple SwiftUI tutorials / docs: state, binding, environment, navigation
- Optional: *Thinking in SwiftUI* for mental models
- Previews and `#Preview` as a feedback loop

## Build

One focused multi-screen app targeting **iOS 27** *or* **macOS 27** first;
don’t chase both platforms in v1. Examples: task list, habit tracker, cleaning
schedule viewer.

Must include:

- Clear ownership of source-of-truth state (`@State` / `@Observable` as appropriate)
- Navigation that you can explain
- At least one reusable view with a deliberate API
- Previews for main screens

Persistence can be fake in-memory until Phase 09.

## Done when

- You can explain where each piece of state lives and why
- App runs in Simulator or as a Mac app from a clean scheme
- You can rebuild a screen from the model upward without copying a tutorial
