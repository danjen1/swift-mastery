# Quiz C — Structs, Classes, Properties, Methods, ARC

1. Default choice in Swift: `struct` or `class`? Why?
2. What happens when you assign one `struct` variable to another and mutate a property on the copy?
3. Same question for two `class` variables pointing at one instance.
4. Why can’t you call a `mutating` method on a `let` struct?
5. What is a stored property vs a computed property?
6. What does `lazy` mean on a stored property?
7. In one sentence, what problem does ARC solve?
8. What is a retain cycle, and how do `weak` / `unowned` relate?
9. When is a `class` the better tool than a `struct`?
10. Predict: does `person.age += 1` compile if `person` is a `let` binding to a `struct` with `var age`? What if `person` is a `let` class instance with `var age`?

---

## Answer key

1. Prefer `struct` (value semantics, fewer shared-mutation bugs) unless you need identity or shared mutable state.
2. You mutate only the copy; the original is unchanged.
3. Both names see the mutation — shared reference.
4. `let` forbids mutating the value; `mutating` methods write `self`.
5. Stored keeps memory for a value; computed calculates get/set from other state.
6. Initialized on first access, not at instance creation.
7. Automatically frees class instances when nothing strongly references them.
8. Two objects strongly reference each other so neither drops to zero; break with `weak`/`unowned` on one side.
9. Identity (`===`), inheritance (sparingly), or true shared mutable state (often an `actor` instead — later).
10. Struct + `let`: does **not** compile. Class + `let`: **does** compile — `let` fixes the reference, not the object’s `var` properties.
