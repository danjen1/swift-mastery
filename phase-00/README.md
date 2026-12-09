# Phase 00 — Language Refresh

**Hours:** ~25 · **Project:** `wordcount`

## Goal

Get comfortable writing small Swift programs: constants and variables,
strings, arrays, dictionaries, control flow, functions, optionals, and
reading a file. Prove it with one tiny, tested command-line tool.

## Learn

*The Swift Programming Language* (free in Apple Books, or online), selectively:

| Block | Hours | Read | Drill (Exercism Swift) |
|---|---:|---|---|
| A | 6 | [The Basics](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/thebasics), [Basic Operators](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/basicoperators), [Strings and Characters](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/stringsandcharacters) | `hello-world`, `leap`, `raindrops` |
| B | 6 | [Collection Types](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/collectiontypes), [Control Flow](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/controlflow) | `isogram`, `pangram`, `word-count` |
| C | 6 | [Functions](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/functions), [Closures](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/closures), [Enumerations](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/enumerations) | `acronym`, `grains` |
| D | 4 | [Structures and Classes](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/classesandstructures), [Error Handling](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/errorhandling) (first look) | `bank-account` |

- Video (optional): [Hacking with Swift: 100 Days of Swift](https://www.hackingwithswift.com/100) days 1–15, or [Sean Allen](https://www.youtube.com/@seanallen) for any topic that doesn't click
- Swift Playgrounds or a scratch `swift run` package is fine for typing examples

## Build

### Project 00 — `wordcount`

A small `wc`-style tool. `projects/00-wordcount` (`swift package init --type executable --name wordcount`).

```text
$ swift run wordcount notes.txt todo.txt
  12   87   512 notes.txt
   4   20   101 todo.txt
  16  107   613 total
```

- Count **lines, words, characters** for each file given
- Print a `total` row when there is more than one file
- Read standard input when no files are given (`readLine()` in a loop)
- Flags `-l`, `-w`, `-c` to show only some columns (parse `CommandLine.arguments` by hand this time)
- A missing file prints an error to stderr, the others still print, exit code 1
- Put counting in `func count(_ text: String) -> Counts` in a library target
  (`WordCountCore`) and test it with Swift Testing: empty text, no trailing newline, many spaces

**Stretch:** `--top N` prints the N most common words.

## Done when

- `wordcount` works on files and stdin, with tests passing
- You can explain `let` vs `var`, and optionals (`if let`, `guard let`, `??`)
- You can explain why `String.count` counts grapheme clusters (try `"🇺🇸".count`)
- You can explain what `Package.swift` declares

## Skip

Protocols beyond what you need, concurrency, SwiftUI.
