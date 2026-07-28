# Quiz E — Concurrency Overview

Keep this light. Deep actors / isolation come in Phase 06.

1. What problem does `async`/`await` solve compared to nested callbacks?
2. What does `await` mean at the call site?
3. What is a `Task` in one sentence?
4. Structured concurrency: why prefer a parent/child task relationship over fire-and-forget?
5. What is an `actor` for?
6. What does `Sendable` roughly mean?
7. Can you call a synchronous function from an `async` function? The reverse without care?
8. Name one risk of using `Task.detached` casually.
9. Where should you *not* block (e.g. `sleep` / heavy sync I/O) in concurrent Swift?
10. After this overview, what will you deliberately revisit in Phase 06?

---

## Answer key

1. It lets asynchronous code read top-to-bottom instead of pyramid callbacks.
2. Suspension may happen here; the function can resume later with a result.
3. A unit of asynchronous work the runtime can schedule.
4. Cancellation and lifetimes propagate; work doesn’t outlive the scope that owns it by accident.
5. Protect mutable state by serializing access — safer shared mutability.
6. Values that can cross concurrency domains without introducing data races (roughly: safe to send).
7. Yes, async may call sync. Sync cannot simply call async without creating a task / bridging — easy to get wrong.
8. You lose structured cancellation/lifetime; easier to leak work or race on shared state.
9. On the main actor / UI thread, and generally on cooperative thread-pool threads that expect non-blocking work.
10. Tasks, cancellation, actors, `Sendable`, and a real concurrent project with tests.
