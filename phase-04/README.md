# Phase 04 — Protocols & Generics

**Hours:** ~40 · **Project:** `kvstore`

## Goal

Design with protocols: one protocol, several conforming types, generic code
over it. Know `some` (opaque) vs `any` (existential), associated types, and
protocol extensions.

## Learn

- TSPL: [Protocols](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/protocols), [Generics](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/generics), [Opaque and Boxed Protocol Types](https://docs.swift.org/swift-book/documentation/the-swift-programming-language/opaquetypes)
- *Advanced Swift*: the protocols and generics chapters
- WWDC videos: "Embrace Swift generics" and "Design protocol interfaces in Swift"
- Video: [Point-Free](https://www.pointfree.co/) episodes on protocol witnesses (optional, for a different view)

## Practice

As you work through **Learn**, turn each example into a prediction test:
assert what you expect, run it, and fix your understanding when it fails.
Each file lists questions to pin down.

- [`AProtocolsTests.swift`](practice/Tests/PracticeTests/AProtocolsTests.swift)
- [`BGenericsTests.swift`](practice/Tests/PracticeTests/BGenericsTests.swift)

```bash
swift test --package-path phase-04/practice
```

## Build

### Project 04 — `kvstore`

A key-value store library plus a thin CLI. `projects/04-kvstore` with targets
`KVStore` (library) and `kv` (executable).

```text
$ swift run kv set name Ada
$ swift run kv get name
Ada
$ swift run kv list
name
```

- A `Store` protocol: `func get(_ key: String) throws -> Data?`,
  `mutating func set(_ key: String, _ value: Data) throws`,
  `mutating func delete(_ key: String) throws -> Bool`, `func keys() throws -> [String]`
- Two conforming types:
  - `MemoryStore`: a dictionary
  - `FileStore`: an append-only log (one JSON record per line for set/delete);
    opening replays the log; `compact()` rewrites it
- A generic `TypedStore<Base: Store, Value: Codable>` that encodes and decodes values
- A protocol extension that adds `contains(_:)` to every `Store`
- One parameterized test suite run against **both** stores
- The CLI chooses a backend at runtime: `any Store`

You will reuse `Store` in `notes-api` (Phase 08).

## Done when

- The same tests pass against both stores
- You can explain `some Store` vs `any Store` and where you used each
- You can explain associated types and primary associated types
- You can explain static vs dynamic dispatch in protocol extensions

## Skip

Macros, result builders, deep generic type gymnastics.
