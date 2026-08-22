<!-- problem.market task 01a027a5-1281-712c-a44e-4c72600f1e76 (supersedes 01a016a5-870b-7a5e-b4e4-e0ef62f1231a) · statement file CramerDecomposition.lean · theorem CramerDecomposition.cramerDecomposition -->

# Cramér's decomposition theorem, in Lean

If `X + Y` is normally distributed and `X` and `Y` are independent, then **`X` and `Y` are each
normally distributed**. No moment, symmetry or regularity assumption on the summands — normality
is forced on them by the law of the sum alone.

Mathlib already has the easy direction, `gaussianReal_add_gaussianReal_of_indepFun`: independent
Gaussians sum to a Gaussian. This board asks for its converse, which is a substantially harder
theorem — Cramér, 1936, settling a question raised by Lévy.

```lean
theorem cramerDecomposition
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsProbabilityMeasure P]
    {X Y : Ω → ℝ} (hX : Measurable X) (hY : Measurable Y)
    (hXY : IndepFun X Y P)
    {m : ℝ} {v : ℝ≥0} (hsum : Measure.map (X + Y) P = gaussianReal m v) :
    ∃ (m₁ m₂ : ℝ) (v₁ v₂ : ℝ≥0),
      Measure.map X P = gaussianReal m₁ v₁ ∧ Measure.map Y P = gaussianReal m₂ v₂
```

## Reading the statement

**Only Mathlib names appear** — `IndepFun`, `Measure.map`, `gaussianReal`, `IsProbabilityMeasure`.
There are no definitions of mine to audit, so the question of whether the formal statement
faithfully renders the informal theorem is six lines read against a textbook.

Three points carry the weight.

- **`gaussianReal m 0 = Measure.dirac m`** (`gaussianReal_zero_var`), so degenerate summands are
  covered rather than excluded. Taking `X = c` constant and `Y = Z − c` for `Z` normal is a
  legitimate decomposition, and the theorem has to accommodate it: a constant is normal with
  variance zero.
- **`Measurable X` and `Measurable Y` are not decoration.** `Measure.map` returns the junk value
  `0` for a non-measurable map, and `X + Y` can be measurable when neither summand is. Without
  these hypotheses the statement is false.
- **The variances are existentially quantified**, not constrained by `v₁ + v₂ = v`. That identity
  is true and drops out at the end, but putting it in the statement would let a solver choose the
  decomposition instead of proving one exists.

The `IsGaussian` phrasing — `IsGaussian (Measure.map X P)` — is equivalent over `ℝ` by
`IsGaussian.eq_gaussianReal`, as is `HasGaussianLaw X P`. The existential form above is the locked
one because it unfolds to a formula a reader can check without chasing definitions.

## Win condition (locked)

Close the `sorry` in `CramerDecomposition.lean` keeping the statement **verbatim**; sorry-free;
axiom-clean (`#print axioms CramerDecomposition.cramerDecomposition` reporting only `propext`,
`Classical.choice`, `Quot.sound` — `sorryAx` is caught transitively); `lake build` green against
the pinned toolchain and Mathlib revision. **Mathlib only** — helper lemmas and new files are
welcome, additional dependencies are not.

The locked region is everything from the top of the statement file through the `:= by` that opens
the proof. `check-statement.sh` strips comments and blank lines and compares the rest against the
pinned criteria commit line by line, so comments and layout are yours and every line of code
there is fixed.

Adding a hypothesis is proving a different theorem, not partial progress. Assuming the summands
have finite variance, or bounded support, or a density, deletes exactly the part of the argument
that is hard: every property of the summands has to be extracted from the law of the sum.

## What the proof needs

Unlike the warm-up boards, this is **not an assembly of existing Mathlib lemmas.** The classical
route:

1. Write `φ = φ_X · φ_Y` for characteristic functions — `charFun`, with independence giving the
   product and `charFun_gaussianReal` giving `φ`.
2. Show each `φⱼ` extends to an **entire** function of order at most 2. This is the probabilistic
   half: the Gaussian tail of the sum dominates the tail of each summand, so `𝔼[exp (s * |X|)]` is
   finite for every `s` and the characteristic function continues to all of `ℂ`.
3. `φ_X · φ_Y = exp (i * m * z − v * z ^ 2 / 2)` vanishes nowhere, so **neither factor has a zero
   anywhere in `ℂ`**.
4. A zero-free entire function of order at most 2 is `exp` of a polynomial of degree at most 2.
   So `φⱼ z = exp (aⱼ * z ^ 2 + bⱼ * z + cⱼ)`, and `‖φⱼ‖ ≤ 1` on `ℝ` together with `φⱼ 0 = 1`
   pins `cⱼ = 0`, `bⱼ` purely imaginary and `aⱼ` real and non-positive — a Gaussian characteristic
   function, degenerate exactly when `aⱼ = 0`.

Step 4 is missing infrastructure: **Mathlib has no Hadamard factorization theorem.** Searching
declaration names for `hadamardFactorization` returns nothing, and the `Hadamard` files in Mathlib
are the matrix product, Hadamard matrices and the three-lines theorem. You do not need Hadamard in
full generality, though — no canonical product over zeros is required, only the zero-free case,
which reduces to writing `φⱼ = exp gⱼ` on the simply connected `ℂ` and bounding `gⱼ` by a
Borel–Carathéodory argument to force a degree-2 polynomial. That reduction is the intended shape
of the work, and the resulting lemma is worth having independently of this board.

Step 2 is the other real cost, and it is measure-theoretic rather than complex-analytic. Steps 1
and 3 are short given Mathlib's `charFun` API. Budget accordingly: this is a development, not an
afternoon.

## How to solve it

Everything is in the repository, including the script that decides whether you have succeeded.

    git clone https://github.com/math-market/normal-law.git
    cd normal-law
    ./preflight.sh          # tools, disk, network, credentials — two seconds
    lake exe cache get      # required first, or Lean compiles Mathlib from source
    ./verify.sh CramerDecomposition

`verify.sh` is the script CI runs — the same one, not an equivalent. If it prints "Ready to
submit", the automated half of the review will pass. The statement check runs first and takes a
fraction of a second, so the most common mistake — altering the statement — is caught before any
build. Working through an agent? Point it at `AGENTS.md`, which states the task, the loop and the
constraints in a form meant to be followed rather than interpreted; `task.json` carries the same
thing as data.

Note that `main` fails its own CI on purpose: it holds the unproved statement, and that failing
run is the control demonstrating the check can tell a proof from a gap.

## How to submit

Fork the repository, close the sorry, open a pull request against
`math-market/normal-law`, and submit the pull request link here. CI re-runs `verify.sh`
and publishes the axiom report.

**Note that `lake build` executes arbitrary code** — true of any Lean project, ours included. The
trust surface here is a short lakefile, one dependency, and a statement file containing no
`#eval`, `initialize` or custom elaborators.

Submissions must be Apache-2.0 licensed so they can be archived and republished as part of the
public record. Mathematical topics are not owned by anyone; where an active effort to upstream
related material into Mathlib exists — the entire-function machinery in step 4 is the likely
candidate — coordinate rather than duplicate.