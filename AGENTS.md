# AGENTS.md — instructions for an automated solver

This repository is a **task board group**, not a library. It holds 6 theorems, each
with its proof missing, each a separate bounty on Problem Market. Pick one; `boards.tsv` lists
them as `Board<TAB>file<TAB>theorem<TAB>taskId`, and `tasks/<Board>.md` is the full task text.

## The task in one line

Replace the single `sorry` in the statement file of the board you chose with a proof, changing
nothing else about the statement.

## Before you start

Run `./preflight.sh`. You need **elan**, **git** and **python3**, and about **8 GB** of free
disk — the Mathlib cache unpacks to roughly 7.4 GB. Then `lake exe cache get` once.

## The rules

- The statement is **locked**: everything from the top of the file through the `:= by` must
  stay byte-identical to the criteria commit. Adding a hypothesis is a different theorem, not
  a partial solution.
- No `sorry`, no `admit`, no `native_decide`. Enforced through the axiom report, which sees
  these transitively — a helper lemma in another file does not hide them.
- **Mathlib only.** Helper lemmas and new files are welcome; additional dependencies are not.
- Do not touch anything in `protectedPaths` (see `task.json`). A pull request that edits the
  machinery judging it is rejected without review.
- One board per pull request. Other boards' statement files stay untouched.

## Checking your work

```bash
./verify.sh <Board>          # e.g. ./verify.sh CramerDecomposition
```

The identical script CI runs. Exit 0 means the mechanical half of review passes for that board.

## Submitting

Fork, close the `sorry` on a branch, get `./verify.sh <Board>` to pass, open a pull request
against `math-market/normal-law`, and submit the PR URL as your solution on that board's task
page (the id is in `boards.tsv`).
