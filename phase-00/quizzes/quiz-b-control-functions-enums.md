# Quiz B — Control Flow, Functions, Closures, Enums

1. When do you prefer `guard` over nested `if`? 
2. What does `fallthrough` do in a Swift `switch`? When would you use it?
3. Explain argument labels vs parameter names in a function signature.
4. What does `inout` mean, and what call-site syntax does it require?
5. Closures can capture variables. What is a capture, in plain words?
6. Why might you mark a closure `@escaping`?
7. Rewrite a tiny `if let` optional unwrap as a `guard let` that returns early.
8. What are associated values on an enum for?
9. Why does the compiler care that `switch` on an enum is exhaustive?
10. Sketch an enum for CLI commands `help`, `version`, and `run(path: String)`.

---

## Answer key

1. `guard` keeps the happy path unindented and forces an exit in the `else`.
2. Continues into the next case; rare — Swift switches don’t fall through by default.
3. Label is the external name at the call site; parameter name is used inside the function body (they can differ).
4. The parameter is an in-out alias to the caller’s variable; call with `&value`.
5. The closure holds onto variables from the surrounding scope so it can use them later.
6. When the closure is stored or called after the function returns (async callbacks, stored handlers).
7. Something like: `guard let x = optional else { return }; use(x)`.
8. To attach extra data to a particular case (not just a bare tag).
9. So adding a case forces you to handle it — fewer silent bugs.
10. Example:
    ```swift
    enum Command {
      case help
      case version
      case run(path: String)
    }
    ```
