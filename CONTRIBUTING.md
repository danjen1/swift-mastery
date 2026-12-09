# Workflow

One branch per phase. Inside it: one commit per practice block, small commits
for the project, then merge to `master` once every check passes.

Branches use a slash (`phase/00`) so they never share a name with the
`phase-00/` folder; `phase-00` would make commands like `git log` ambiguous.

## The flow at a glance

1. `git switch -c phase/NN` from an up-to-date `master`
2. One commit per practice block: `Practice NN-A: ...`, `Practice NN-B: ...`
3. Small project commits, one per working slice: `wordcount: ...`
4. Run every check, then tick the phase in `PROGRESS.md`
5. `git merge --no-ff phase/NN` into `master`, tag `phase-NN-done`, push, delete the branch

Practice blocks and project slices can interleave; the commit prefixes keep
them readable either way.

## Example: Phase 00

### 1. Start the phase branch

```bash
git switch master
git pull
git switch -c phase/00
git push -u origin phase/00          # optional: backs up your work as you go
```

Uncommitted work comes with you when you switch.

### 2. One commit per practice block

```bash
swift test --package-path phase-00/practice
git add phase-00/practice/Tests/PracticeTests/ABasicsTests.swift
git commit -m "Practice 00-A: basics, operators, strings"

git add phase-00/practice/Tests/PracticeTests/BCollectionsControlFlowTests.swift
git commit -m "Practice 00-B: collections and control flow"

git add phase-00/practice/Tests/PracticeTests/CFunctionsClosuresEnumsTests.swift
git commit -m "Practice 00-C: functions, closures, enums"

git add phase-00/practice/Tests/PracticeTests/DStructsClassesErrorsTests.swift
git commit -m "Practice 00-D: structs, classes, errors"
```

If a block takes several sessions, commit when you stop
(`"Practice 00-B: WIP ..."`) and `git push`.

### 3. The project, in small slices

```bash
mkdir -p projects/00-wordcount
(cd projects/00-wordcount && swift package init --type executable --name wordcount)
git add projects/00-wordcount
git commit -m "wordcount: scaffold"
```

Then one commit per thing that works on its own:

```bash
git add projects/00-wordcount
git commit -m "wordcount: count lines, words, chars with tests"
git commit -am "wordcount: per-file and total output"
git commit -am "wordcount: read stdin when no files given"
git commit -am "wordcount: -l/-w/-c flags"
git commit -am "wordcount: report missing files, exit 1"
git commit -am "wordcount: README"
```

`git commit -am` only picks up files Git already tracks; `git add` new files first.

### 4. Check everything

```bash
swift test --package-path phase-00/practice
(cd projects/00-wordcount && swift format -i -r Sources Tests && swift test)
git status                           # formatting may have changed files; commit them
```

Tick the phase and project in `PROGRESS.md`:

```bash
git commit -am "Mark phase 00 complete"
```

### 5. Merge to master

```bash
git switch master
git merge --no-ff phase/00 -m "Phase 00: language refresh and wordcount"
git tag phase-00-done
git push origin master --tags
git branch -d phase/00
git push origin --delete phase/00    # only if you pushed the branch
```

`--no-ff` keeps one merge commit per phase, so `git log --oneline --graph`
shows each phase as a group. Tags let you compare phases:
`git diff phase-00-done phase-01-done`.

## Before every merge

`swift format lint -r Sources Tests && swift test` in each package you touched, plus the phase's practice package must pass. Read your own diff (`git diff master...phase/NN`)
before merging.

## Habits

- **Switching branches with unfinished work:** commit it as WIP, or
  `git stash` then `git stash pop` later. Never `git checkout -f` or
  `git switch --discard-changes`: they delete uncommitted work.
- **Fixing the last commit before pushing:** stage the fix, then `git commit --amend`.
- **Commit messages:** imperative subject, prefixed `Practice NN-X:` or `<project>:`.
- **Never commit** secrets, `.env` files, `.build/`, `DerivedData/`, `xcuserdata/`, or editor files.
