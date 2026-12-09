# Phase 07 — Concurrency

**Hours:** ~45 · **Project:** `logstats`

## Goal

Use structured concurrency: `async`/`await`, task groups, cancellation,
actors, and `Sendable`. Write code that passes Swift 6's data-race checks
without workarounds.

## Learn

- TSPL: [Concurrency](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/concurrency)
- *Swift Concurrency by Example* (Hacking with Swift), core chapters
- [Swift 6 migration guide: data-race safety](https://www.swift.org/migration/documentation/migrationguide/)
- WWDC videos: "Meet async/await in Swift", "Explore structured concurrency in Swift", "Protect mutable state with Swift actors", "Embracing Swift concurrency"
- Video: [Stanford CS193p](https://cs193p.stanford.edu/) multithreading lecture (optional)

## Practice

As you work through **Learn**, turn each example into a prediction test:
assert what you expect, run it, and fix your understanding when it fails.
Each file lists questions to pin down.

- [`AAsyncTests.swift`](practice/Tests/PracticeTests/AAsyncTests.swift)
- [`BActorsTests.swift`](practice/Tests/PracticeTests/BActorsTests.swift)
- [`CSendableTests.swift`](practice/Tests/PracticeTests/CSendableTests.swift)

```bash
swift test --package-path phase-07/practice
```

## Build

### Project 07 — `logstats`

Parses web access logs concurrently. `projects/07-logstats`.

Input lines use the Common Log Format:

```text
203.0.113.9 - - [08/Dec/2026:13:55:36 +0000] "GET /index.html HTTP/1.1" 200 2326
```

```text
$ swift run -c release logstats gen --lines 2000000 --seed 1 > big.log
$ swift run -c release logstats report --workers 8 big.log
requests   2,000,000   malformed 12
status     2xx 91.2%   3xx 3.1%   4xx 4.9%   5xx 0.8%
bytes      4.1 GB
top paths  /index.html 18%  /api/items 11%  ...
top ips    203.0.113.9 2%  ...
time       0.35 s (8 workers)
```

- `gen` writes a reproducible fake log (a seeded random number generator you write), with a few malformed lines
- `report` splits the file into chunks and parses them in a `withThrowingTaskGroup`
  with at most N child tasks running at once; partial results (`Sendable` structs) are merged
- `--workers 1` and `--workers N` print **identical** results (test this)
- Ctrl-C cancels the task tree; workers check `Task.isCancelled` and stop
- A progress counter held in an `actor`
- Parsing a line is a pure function with its own tests
- Swift 6 language mode with complete concurrency checking, and no `@unchecked Sendable`

## Done when

- 1 and N workers give the same report; the README has a timing table
- You can explain structured vs unstructured tasks (`Task {}`, `Task.detached`)
- You can explain actor isolation, `await` on actor calls, and actor reentrancy
- You can explain what `Sendable` guarantees and why the compiler enforces it

## Skip

Grand Central Dispatch (read only), locks, custom executors.
