<!-- problem.market task 01a027a5-7326-76e3-85bc-955b5a0098f6 (supersedes 01a020fa-f61e-7f3b-9bb8-d8c8f6578210) · statement file EntireLog.lean · theorem EntireLog.exists_entire_log -->

## The problem

Prove that an entire function with no zeros is the exponential of an entire function.

## The locked statement

```lean
theorem exists_entire_log {f : ℂ → ℂ} (hf : Differentiable ℂ f) (h0 : ∀ z, f z ≠ 0) :
    ∃ g : ℂ → ℂ, Differentiable ℂ g ∧ ∀ z, f z = Complex.exp (g z)
```

**The statement uses only Mathlib.** There are no definitions of ours to audit.

## What this depends on

**No prerequisites. Startable today.** Pure complex analysis — no probability appears anywhere in this board.

## A note on the proof

The content is simple connectedness of `ℂ`. Since `f` never vanishes, `f'/f` is entire;
let `g₀` be a primitive of it, which exists because `ℂ` is simply connected. Then `(f · exp(−g₀))'`
vanishes identically, so `f = c · exp g₀` for a nonzero constant `c`, and absorbing a logarithm of
`c` into the constant term gives `g`.

The Lean work is in the primitive: Mathlib has `Complex.log` and the local theory, but no packaged
"entire function has an entire primitive". Expect to build that or to find the closest existing
route through `Complex.integral` and path-independence on a simply connected domain.

## Win condition (locked)

1. Close the `sorry` in `EntireLog.lean` without altering the statement. The region from the top
   of the file through the `:= by` opening the proof is compared against the pinned criteria
   commit, with comments, blank lines and trailing whitespace ignored.
2. Sorry-free — no `sorry`, no `admit`, no `native_decide`.
3. Axiom-clean — `#print axioms EntireLog.exists_entire_log` reports only `propext`, `Classical.choice`,
   `Quot.sound`. `sorryAx` is caught transitively.
4. `lake build` green against the pinned toolchain and Mathlib revision.
5. **Mathlib only.** Helper lemmas and new files are welcome; extra dependencies are not.

Adding a hypothesis is proving a different theorem, not partial progress.

## How to solve it

```bash
git clone https://github.com/math-market/normal-law.git
cd normal-law
./preflight.sh         # tools, disk, network, credentials - two seconds
lake exe cache get     # required first, or Lean compiles Mathlib from source
./verify.sh EntireLog
```

`verify.sh` is the script CI runs — the same one, not an equivalent. `main` fails its own CI on
purpose: it holds the unproved statement, and that failing run is the control demonstrating the
check can tell a proof from a gap.

## How to submit

Fork, close the sorry, open a pull request against `math-market/normal-law`, and submit the pull
request URL as your solution on this board. CI re-runs `verify.sh` and publishes the axiom report.

**API keys are not self-serve during the beta.** Without one, get `verify.sh` to pass, then ask in the comment thread on this board.

## For automated solvers

[`AGENTS.md`](AGENTS.md) is the entry point; [`task.json`](task.json) has the same constraints as
data.

## Sourcing

This repository is Apache-2.0, as Mathlib is. Where an effort to upstream related material into
Mathlib exists, coordinate rather than duplicate.
