# Workflow

1. Create a short-lived branch per project or slice.
2. Write a design note for anything non-trivial.
3. Write tests alongside the code.
4. Before committing: `swift format lint -r Sources Tests && swift test` in the project
5. Read your own diff.
6. Commit one coherent change with an imperative subject line.

Never commit secrets, `.env` files, `.build/`, `DerivedData/`, or `xcuserdata/`.
