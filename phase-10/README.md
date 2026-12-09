# Phase 10 — Swift Specialty: SwiftUI + SwiftData App

**Hours:** ~70 · **Project:** `NotesApp`

## Goal

Build a real app for Apple platforms: SwiftUI views and navigation,
`@Observable` state, a networking layer for your own `notes-api`, and
SwiftData for an offline cache. This is where everything earlier comes together.

## Learn

- [Stanford CS193p](https://cs193p.stanford.edu/) (free lectures on YouTube): the best single SwiftUI course. Watch lectures selectively.
- [Apple: SwiftUI tutorials](https://developer.apple.com/tutorials/swiftui) and [Develop in Swift](https://developer.apple.com/tutorials/develop-in-swift)
- [Hacking with Swift: 100 Days of SwiftUI](https://www.hackingwithswift.com/100/swiftui) (free), for drills on any topic
- *Thinking in SwiftUI* (objc.io): the mental model (view identity, state, layout)
- [Observation](https://developer.apple.com/documentation/observation), [SwiftData](https://developer.apple.com/documentation/swiftdata), [`URLSession`](https://developer.apple.com/documentation/foundation/urlsession)
- WWDC videos: "Discover Observation in SwiftUI", "Meet SwiftData", "Demystify SwiftUI"
- Coursera (optional): [Meta iOS Developer](https://www.coursera.org/professional-certificates/meta-ios-developer), the SwiftUI courses only

## Practice

As you work through **Learn**, turn each example into a prediction test:
assert what you expect, run it, and fix your understanding when it fails.
Each file lists questions to pin down.

- [`AObservationTests.swift`](practice/Tests/PracticeTests/AObservationTests.swift)
- [`BSwiftDataTests.swift`](practice/Tests/PracticeTests/BSwiftDataTests.swift)
- [`CURLSessionTests.swift`](practice/Tests/PracticeTests/CURLSessionTests.swift)

```bash
swift test --package-path phase-10/practice
```

## Build

### Project 10 — `NotesApp`

An Xcode project in `projects/10-NotesApp`. Pick **macOS 27** or **iOS 27** for version 1.

1. **UI with fake data (~20h):** list of notes with tag filter and search →
   detail → edit sheet. `@Observable` view model; previews for every screen;
   one reusable view with a deliberate API (e.g. a tag chip editor).
2. **Networking (~20h):** a `NotesClient` for your Phase 09 API using
   `URLSession` + `async`/`await` + `Codable`. Typed endpoints; timeouts; maps
   transport errors, HTTP status, and decode failures to clear user-facing
   messages. Tests use a fake client or a `URLProtocol` stub, never the live server.
3. **Offline cache (~20h):** SwiftData `@Model`s mirror notes. The app shows
   cached data instantly, refreshes from the server, and queues edits made
   while the server is down. Perform one deliberate schema migration
   (`VersionedSchema` + `SchemaMigrationPlan`).
4. **Polish (~10h):** loading, empty, and error states; accessibility labels; keyboard shortcuts (macOS) or swipe actions (iOS).

Run the server with `swift run` (or in Apple `container`) and Postgres via `tools/pg.sh up`.

## Done when

- The app lists, creates, edits, and deletes notes against your API
- With the server stopped, the app still shows cached notes and explains what's wrong
- You can explain `@State` vs `@Binding` vs `@Observable` vs `@Environment`, and where your source of truth lives
- You can explain SwiftUI view identity and why it matters for state
- View-model and client logic have tests

## Skip

Both platforms at once, App Store submission, widgets, CloudKit sync.
