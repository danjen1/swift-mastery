# Contribution Workflow

1. Short-lived branch
2. Design note for non-trivial work
3. Tests with the implementation
4. `swift test` and `swift format lint --recursive Sources Tests` (plus the project’s own package when working under `projects/`)
5. Self-review the diff
6. Commit one coherent change (imperative subject)
7. Open a PR when you want a second set of eyes

Never commit secrets, `.env`, DerivedData, `.build/`, or editor junk.
