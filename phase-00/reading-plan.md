# Phase 00 — Reading Plan

Source: *[The Swift Programming Language](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/)* (Swift 6.x web edition).

Work in **blocks**, not calendar days. Rough total **~25 hours** including quizzes and the three mini-projects.

| Block | Hours | Read | Quiz | Build |
|---|---:|---|---|---|
| A | 4–5 | Basics; Basic Operators; Strings and Characters; Collection Types | [quiz-a](quizzes/quiz-a-basics.md) | — |
| B | 4–5 | Control Flow; Functions; Closures; Enumerations; (skim Error Handling intro if linked) | [quiz-b](quizzes/quiz-b-control-functions-enums.md) | [project-00a-enum-cli](../projects/phase-00/project-00a-enum-cli/) |
| C | 5–6 | Structures and Classes; Properties; Methods; Inheritance (light); Initialization; Automatic Reference Counting (practical parts) | [quiz-c](quizzes/quiz-c-types-memory.md) | [project-00b-value-lab](../projects/phase-00/project-00b-value-lab/) |
| D | 4–5 | Optional Chaining; Protocols; Generics; Error Handling; Access Control (skim) | [quiz-d](quizzes/quiz-d-protocols-generics-errors.md) | [project-00c-result-kit](../projects/phase-00/project-00c-result-kit/) |
| E | 3–4 | Concurrency (overview chapters only) | [quiz-e](quizzes/quiz-e-concurrency-overview.md) | One `async` function + test inside `result-kit` *or* a 20-line scratch file |

## Chapter links (start here)

- [The Basics](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/thebasics/)
- [Basic Operators](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/basicoperators/)
- [Strings and Characters](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/stringsandcharacters/)
- [Collection Types](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/collectiontypes/)
- [Control Flow](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/controlflow/)
- [Functions](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/functions/)
- [Closures](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/closures/)
- [Enumerations](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/enumerations/)
- [Structures and Classes](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/classesandstructures/)
- [Properties](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/properties/)
- [Methods](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/methods/)
- [Inheritance](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/inheritance/)
- [Initialization](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/initialization/)
- [Automatic Reference Counting](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/automaticreferencecounting/)
- [Optional Chaining](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/optionalchaining/)
- [Error Handling](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/errorhandling/)
- [Protocols](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/protocols/)
- [Generics](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/generics/)
- [Access Control](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/accesscontrol/)
- [Concurrency](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/concurrency/)

## Deliberately skip (for now)

Language Reference (full grammar), Attributes deep dive, Macros, advanced ownership / `~Copyable`, Memory Safety appendix, and any SwiftUI material. Return when a later phase needs them.

## How to read

- Code along in [`scratch/`](scratch/) — one runnable target per block (`swift run block-a`, …).
  Reading without typing fades fast.
- When the book shows two styles, pick one and say why.
- If a section feels redundant with something you already use daily, skim and spend the time on the quiz / build.
