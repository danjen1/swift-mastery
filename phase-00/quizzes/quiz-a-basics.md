# Quiz A — Basics, Operators, Strings, Collections

Answer on paper or in a scratch note. Then check the answer key at the bottom.

1. What is the difference between `let` and `var`? `let` is immutable binding; `var` can be reassigned (and for value types, mutated if the binding is `var`).
2. Why does Swift favor type inference, and when would you write an explicit type? Inference keeps code short when the type is obvious; spell the type when the literal is ambiguous, for API clarity, or to force a protocol/existential shape.
3. What does `Optional` represent in one sentence? A value that may be present (`.some`) or absent (`.none`) — itself an enum.
4. Predict the type of `let x = 3 + 0.5` and explain why. `Double` (integer literal is promoted to work with `0.5`).
5. What is the difference between `==` and identity comparison for classes (`===`)? `==` is equality of value (if `Equatable`); `===` is “same object instance” for classes.
6. Give one example where string interpolation is clearer than concatenation. e.g. `"Hello, \(name)!"` vs building with `+`.
7. How do you safely get a value out of a dictionary when the key might be missing? Subscript returns `Optional`; use `if let`, `guard let`, or nil-coalescing.
8. Arrays are value types. What does that imply when you pass an array into a function and append inside that function (parameter is not `inout`)?  The function gets a copy (CoW may delay the real copy); the caller’s array is unchanged unless `inout`.
9. When would you choose a `Set` over an `Array`?  Uniqueness / membership testing without caring about order.
10. Write a one-liner that filters even numbers from `[1, 2, 3, 4, 5]`.  `[1, 2, 3, 4, 5].filter { $0 % 2 == 0 }`

---

## Answer key

1. `let` is immutable binding; `var` can be reassigned (and for value types, mutated if the binding is `var`).
2. 
3. 
4. 
5. 
6.
7. 
8.
9.
10.
