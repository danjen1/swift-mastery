# Phase 11 — Performance

**Hours:** ~35 · **Build:** profile-guided fix on an earlier project

## Goal

Measure first, change second, and state the trade-off. Learn where Swift
spends time: ARC traffic, copies, existential boxing, allocation, and main-thread work.

## Learn

- Instruments: Time Profiler, Allocations, and the SwiftUI template (`xcrun xctrace` or Xcode → Product → Profile)
- [package-benchmark](https://github.com/ordo-one/package-benchmark) for repeatable benchmarks
- WWDC videos: "Explore Swift performance", "Analyze heap memory", "Demystify SwiftUI performance"
- Release builds: `swift build -c release`; whole-module optimization
- [hyperfine](https://github.com/sharkdp/hyperfine) for whole-command timing

## Build

Pick **`logstats`** (recommended) or a slow screen in **`NotesApp`**:

1. Add a repeatable benchmark (fixed-seed input, or a scripted UI scenario)
2. Profile with Instruments and find the real hotspot
3. Fix it: fewer copies, `some` instead of `any`, less ARC churn, UTF-8 views
   instead of `String` operations, or moving work off the main actor
4. Re-measure. Add a before/after table and one paragraph on the trade-off to the README.

## Done when

- The benchmark is repeatable and shows the change
- The change is backed by profiler evidence
- You can say what got worse (memory, readability, complexity)

## Skip

`unsafe` pointers for speed without evidence.
