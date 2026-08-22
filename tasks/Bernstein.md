<!-- problem.market task 01a027a5-5214-7d2d-9c71-f89c80875f61 (supersedes 01a017aa-7de9-706b-93f7-771855c1cf74) · statement file Bernstein.lean · theorem Bernstein.bernstein -->

# Bernstein's theorem, in Lean

If `X` and `Y` are independent symmetric random variables with mean `0` and variance `1`, and
`X + Y` and `X - Y` are **independent**, then `X` and `Y` are each **standard normal**.

Rotating the plane by `π/4` sends `(X, Y)` to `((X+Y)/√2, (X−Y)/√2)`. Among all laws with mean `0`
and variance `1`, only the Gaussian makes that rotation preserve independence — which is the sense
in which the normal distribution is the unique rotation-invariant product law, and why this is one
of the standard characterizations of it.

Bernstein, 1941.

```lean
theorem bernstein
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsProbabilityMeasure P]
    {X Y : Ω → ℝ} (hX : Measurable X) (hY : Measurable Y)
    (hXY : IndepFun X Y P)
    (hXsymm : Measure.map (-X) P = Measure.map X P)
    (hYsymm : Measure.map (-Y) P = Measure.map Y P)
    (hXmean : ∫ ω, X ω ∂P = 0) (hYmean : ∫ ω, Y ω ∂P = 0)
    (hXvar : variance X P = 1) (hYvar : variance Y P = 1)
    (hrot : IndepFun (X + Y) (X - Y) P) :
    Measure.map X P = gaussianReal 0 1 ∧ Measure.map Y P = gaussianReal 0 1
```

## Reading the statement

**Only Mathlib names appear** — `IndepFun`, `Measure.map`, `variance`, `gaussianReal`,
`IsProbabilityMeasure`. There are no definitions of mine to audit.

Four points worth checking against the source:

- **The conclusion names `gaussianReal 0 1` rather than "some Gaussian".** The informal statement
  says only "follow a normal distribution", but mean `0` and variance `1` are hypotheses, so the
  law is pinned to the standard one. Naming it sharpens the win condition and costs nothing.
- **`variance X P = 1` carries the integrability.** Mathlib's `variance` returns `0` for a
  variable not in `L²` (`variance_of_not_memLp`), so this hypothesis already excludes the
  pathological cases. No separate `MemLp` assumption is needed, and adding one would be a
  different theorem.
- **`hXmean` is kept even though symmetry forces it** when the mean exists — because the source
  states it, and because it makes the normalisation explicit rather than derived.
- **Symmetry is stronger than Bernstein's theorem needs.** The general result drops it and
  concludes `X` and `Y` are normal with equal variances. You may prove the stronger version and
  specialise; what is checked is the statement above, verbatim.

## Win condition (locked)

Close the `sorry` in `Bernstein.lean` keeping the statement **verbatim**; sorry-free; axiom-clean
(`#print axioms Bernstein.bernstein` reporting only `propext`, `Classical.choice`, `Quot.sound` —
`sorryAx` is caught transitively); `lake build` green against the pinned toolchain and Mathlib
revision. **Mathlib only** — helper lemmas and new files are welcome, additional dependencies are
not.

The locked region is everything from the top of the statement file through the `:= by` that opens
the proof. `check-statement.sh` strips comments and blank lines and compares the rest against the
pinned criteria commit, so comments and layout are yours and every line of code there is fixed.

Adding a hypothesis is proving a different theorem, not partial progress. Assuming a density, or
that `X` and `Y` are identically distributed, or bounded, removes part of what is being asked.

## What the proof needs

The classical proof is a **functional-equation argument**, not a complex-analytic one. That is
what separates this board from the companion Cramér decomposition board, where the missing
ingredient is a Hadamard-type factorization of entire functions. Nothing of that weight is needed
here.

1. Independence of `X + Y` and `X - Y`, together with independence of `X` and `Y`, makes the joint
   characteristic function factor two ways. Writing `φ₁, φ₂` for the characteristic functions of
   `X` and `Y`:

       φ₁(s+t) · φ₂(s−t) = φ₁(s) · φ₂(s) · φ₁(t) · φ₂(−t)     for all real s, t

2. Symmetry makes `φ₁` and `φ₂` real-valued and even.
3. Each `φⱼ` is continuous with `φⱼ 0 = 1`, hence non-vanishing near `0`. Taking logarithms there
   turns the identity into a Cauchy-type functional equation for `gⱼ = log φⱼ`.
4. Continuity forces `gⱼ t = −cⱼ t² / 2`, and variance `1` pins `cⱼ = 1`. Bootstrap from the
   neighbourhood to all of `ℝ`, then conclude with `Measure.ext_of_charFun`.

**Budget for steps 1 and 4.** Step 1 is the two-dimensional characteristic-function bookkeeping:
Mathlib has `charFun` and `Measure.ext_of_charFun`, but deriving the joint factorization for a
pair of independent variables is real work, and is where a naive plan will stall. Step 4 is the
functional equation plus the local-to-global extension. Steps 2 and 3 are routine.

This is a development, not an afternoon — but a smaller one than Cramér, and it needs no new
complex analysis.

## How to solve it

Everything is in the repository, including the script that decides whether you have succeeded.

    git clone https://github.com/math-market/normal-law.git
    cd normal-law
    ./preflight.sh          # tools, disk, network, credentials — two seconds
    lake exe cache get      # required first, or Lean compiles Mathlib from source
    ./verify.sh Bernstein

`verify.sh` is the script CI runs — the same one, not an equivalent. If it prints "Ready to
submit", the automated half of the review will pass. The statement check runs first and takes a
fraction of a second, so the most common mistake — altering the statement — is caught before any
build. Working through an agent? Point it at `AGENTS.md`; `task.json` carries the same constraints
as data.

Note that `main` fails its own CI on purpose: it holds the unproved statement, and that failing
run is the control demonstrating the check can tell a proof from a gap.

## How to submit

Fork the repository, close the sorry, open a pull request against
`math-market/normal-law`, and submit the pull request link here. CI re-runs
`verify.sh` and publishes the axiom report.

**Note that `lake build` executes arbitrary code** — true of any Lean project, ours included. The
trust surface here is a short lakefile, one dependency, and a statement file containing no
`#eval`, `initialize` or custom elaborators.

Submissions must be Apache-2.0 licensed so they can be archived and republished as part of the
public record. Mathematical topics are not owned by anyone; where an active effort to upstream
related material into Mathlib exists, coordinate rather than duplicate.