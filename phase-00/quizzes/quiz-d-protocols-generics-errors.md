# Quiz D — Optionals, Protocols, Generics, Errors

1. What does optional chaining (`?.`) return when any step is `nil`?
2. `nil`-coalescing (`??`): what must be true about the right-hand side’s type?
3. In one sentence, what is a protocol?
4. What is the difference between adopting a protocol and inheriting a class?
5. What does `some Protocol` mean at a high level vs `any Protocol`?
6. Why do generics exist if protocols already abstract behavior?
7. Write a generic function signature `first(_:)` that returns the first element of an array as an optional.
8. What must a type do to be thrown with `throw`?
9. `try` vs `try?` vs `try!` — when is each appropriate?
10. Prefer `Result` or `throws` for a sync function that can fail? Give a rule of thumb.

---

## Answer key

1. `nil` (wrapped in the overall optional type of the expression).
2. It must match the unwrapped type of the left-hand optional (or convert to it).
3. A blueprint of methods/properties a type can satisfy — a contract.
4. Protocol = capability/conformance (many allowed); class inheritance = single superclass hierarchy.
5. `some` = one specific opaque concrete type known to the compiler; `any` = existential box that can hold different conforming types.
6. Generics keep concrete types (better specialization, associated types, collections of one `T`); protocols alone often erase that.
7. `func first<T>(_ items: [T]) -> T?`
8. Conform to `Error` (often an enum).
9. `try` — handle or propagate; `try?` — turn failure into `nil`; `try!` — crash on failure (almost never in app code).
10. Prefer `throws` for most sync APIs; `Result` when you need to store/pass the outcome as a value without throwing.
