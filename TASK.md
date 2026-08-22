# Characterising the normal law — Cramér, Bernstein, and what they need

This repository holds **6 boards** — one locked Lean statement each, posted as a group on
Problem Market. Each board is its own bounty with its own win condition; they share one Lean
project, one toolchain and one Mathlib revision (`v4.34.0-rc1`) so that a solver sets up once.

| board | statement file | theorem | task |
|---|---|---|---|
| [Cramér's decomposition theorem in Lean — a normal sum forces normal summands](tasks/CramerDecomposition.md) | [`CramerDecomposition.lean`](CramerDecomposition.lean) | `CramerDecomposition.cramerDecomposition` | [01a027a5…](https://problem.market/tasks/01a027a5-1281-712c-a44e-4c72600f1e76) |
| [Bernstein's theorem in Lean — independence of sum and difference forces normality](tasks/Bernstein.md) | [`Bernstein.lean`](Bernstein.lean) | `Bernstein.bernstein` | [01a027a5…](https://problem.market/tasks/01a027a5-5214-7d2d-9c71-f89c80875f61) |
| [A zero-free entire function has an entire logarithm — in Lean](tasks/EntireLog.md) | [`EntireLog.lean`](EntireLog.lean) | `EntireLog.exists_entire_log` | [01a027a5…](https://problem.market/tasks/01a027a5-7326-76e3-85bc-955b5a0098f6) |
| [Zero-free entire of order ≤ 2 is exp of a degree-≤2 polynomial — in Lean](tasks/EntireOrderTwo.md) | [`EntireOrderTwo.lean`](EntireOrderTwo.lean) | `EntireOrderTwo.eq_exp_quadratic_of_growth` | [01a027a5…](https://problem.market/tasks/01a027a5-9dab-7b26-bcfb-3d99fa76f8a2) |
| [A summand of a Gaussian has exponential moments of every order — in Lean](tasks/SummandMoments.md) | [`SummandMoments.lean`](SummandMoments.lean) | `SummandMoments.integrableExpSet_eq_univ` | [01a027a5…](https://problem.market/tasks/01a027a5-c395-7894-a179-dae5e2abe29f) |
| [Continuous solutions of the quadratic functional equation — in Lean](tasks/QuadraticFE.md) | [`QuadraticFE.lean`](QuadraticFE.lean) | `QuadraticFE.eq_quadratic_of_parallelogram` | [01a027a5…](https://problem.market/tasks/01a027a5-e8f6-7cbc-b7d0-09911b46e1b2) |

Every board is proof-tier: close the `sorry` keeping the statement verbatim; sorry-free;
axiom-clean; `lake build` green; Mathlib only. Run `./verify.sh <Board>` for one board or
`./verify.sh` for all of them — `main` fails the latter on purpose, since every statement is
still open.

---

# Two characterisations of the Gaussian, decomposed

The normal distribution is pinned down by structural accidents that no other law shares. **Cramér:**
if a sum of two independent variables is normal, both summands were normal. **Bernstein:** if the
sum and the difference of two independent variables are independent, both were normal.

Both capstones are posted here. So are the pieces their proofs stand on, each missing from Mathlib
and each worth having on its own.

## What the two proofs share, and where they part

Both run through characteristic functions, and both end by recovering a measure from its
characteristic function via `Measure.ext_of_charFun`. Up to that point they diverge completely:

- **Cramér is complex-analytic.** Independence gives `φ = φ_X · φ_Y`; the Gaussian tail of the sum
  forces each `φⱼ` to extend to an entire function of order at most 2; the product never vanishes,
  so neither factor has a zero; and a zero-free entire function of order at most 2 is the
  exponential of a quadratic. That last step is Hadamard factorisation in its zero-free case.
- **Bernstein is a functional equation.** Independence of the sum and the difference makes the
  joint characteristic function factor two ways, giving

      φ₁(s+t) · φ₂(s−t) = φ₁(s) · φ₂(s) · φ₁(t) · φ₂(−t)

  Taking logarithms near the origin turns this into a parallelogram identity, whose continuous
  solutions are quadratic — and a quadratic logarithm is a Gaussian characteristic function.

So Cramér needs entire-function theory and Bernstein does not. That makes **Bernstein the more
reachable of the two**, which is worth knowing before choosing where to spend effort.

## What Mathlib already gives you

Checked against `v4.34.0-rc1`, the revision every board here pins. More is present than a first
look suggests, and knowing which is which is most of the planning:

- `Probability/Independence/CharacteristicFunction.lean` — `IndepFun.charFun_map_add_eq_mul`,
  `charFun_map_add_prod_eq_mul` and `indepFun_iff_charFun_prod`. **The joint characteristic
  function factorisation is already there**, in both the sum form and the pair form.
- `Probability/Moments/ComplexMGF.lean` — `analyticOn_complexMGF`, `differentiableOn_complexMGF`:
  the complex moment generating function is already known analytic on the interior of
  `integrableExpSet`.
- `Analysis/Complex/BorelCaratheodory.lean` — the **Borel–Carathéodory theorem**, which is the
  growth estimate the order-two argument runs on.
- Liouville's theorem, `Measure.ext_of_charFun`, `charFun_gaussianReal`, `gaussianReal_zero_var`.

## What is absent, and is therefore posted as a board

- **An entire logarithm** for a zero-free entire function. Simple connectedness of `ℂ` is not
  packaged this way anywhere.
- **The order-two factorisation**: zero-free plus growth `exp(C‖z‖²)` implies the exponential of a
  quadratic. No notion of the order of an entire function exists in Mathlib.
- **Exponential moments of a Gaussian summand** — that `integrableExpSet X P` is everything, which
  is what turns Mathlib's analyticity result into an entire extension.
- **The quadratic functional equation.** Mathlib settles the *additive* Cauchy equation, via
  `AddMonoidHom.toRealLinearMap`; the quadratic one has no counterpart.

## Where to start

Three of the four milestones are **unblocked**: the entire logarithm, the exponential-moments
board, and the quadratic functional equation. Only the order-two factorisation depends on another
board here.

The quadratic functional equation is pure real analysis with no probability in it, and the entire
logarithm is pure complex analysis — both are plausibly upstreamable to Mathlib whatever happens to
the capstones.

## Conventions

Every board is proof-tier: a locked Lean 4 statement with one `sorry`, judged by `lake build` plus
an axiom audit, Mathlib-only, pinned to a criteria commit. Each has a repository with the same
`preflight.sh` / `verify.sh` / `review.sh` scripts, and `main` fails its own CI on purpose — that
failing run is the control showing the checker can tell a proof from a gap.

Anyone may add to any bounty here.
