/-
Copyright (c) 2026 AletheAI Inc. All rights reserved.
Released under Apache 2.0 license.

# A zero-free entire function has an entire logarithm — in Lean — locked statement

Specification for the Problem Market task "A zero-free entire function has an entire logarithm — in Lean", one of the
boards in the group "Characterising the normal law — Cramér, Bernstein, and what they need". A submission closes the `sorry` below, keeping the
statement verbatim. Everything from the top of this file through the `:= by` is the
locked region. See tasks/EntireLog.md for the full task.
-/
import Mathlib

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal Pointwise

namespace EntireLog

theorem exists_entire_log {f : ℂ → ℂ} (hf : Differentiable ℂ f) (h0 : ∀ z, f z ≠ 0) :
    ∃ g : ℂ → ℂ, Differentiable ℂ g ∧ ∀ z, f z = Complex.exp (g z) := by
  -- The logarithmic derivative `f'/f` is entire because `f` never vanishes.
  have hq : Differentiable ℂ (fun z => deriv f z / f z) :=
    hf.deriv.div hf (fun z => h0 z)
  -- Entire functions have primitives on all of ℂ; normalise the primitive at `0`.
  obtain ⟨g, hg0, hg⟩ := hq.isExactOn_univ.with_val_at 0 (Complex.log (f 0))
  have hgd : ∀ z, HasDerivAt g (deriv f z / f z) z := fun z => hg z (Set.mem_univ z)
  have hgdiff : Differentiable ℂ g := fun z => (hgd z).differentiableAt
  -- `f · exp (-g)` has zero derivative, hence is constant.
  have hderiv : ∀ z, deriv (fun w => f w * Complex.exp (-g w)) z = 0 := by
    intro z
    have h1 : HasDerivAt (fun w => Complex.exp (-g w))
        (Complex.exp (-g z) * (-(deriv f z / f z))) z :=
      (hgd z).neg.cexp
    have h2 : HasDerivAt (fun w => f w * Complex.exp (-g w))
        (deriv f z * Complex.exp (-g z) + f z * (Complex.exp (-g z) * (-(deriv f z / f z)))) z :=
      (hf z).hasDerivAt.mul h1
    rw [h2.deriv]
    field_simp [h0 z]
    ring
  have hconst : ∀ z, f z * Complex.exp (-g z) = f 0 * Complex.exp (-g 0) := fun z =>
    is_const_of_deriv_eq_zero (hf.mul (hgdiff.neg.cexp)) hderiv z 0
  refine ⟨g, hgdiff, fun z => ?_⟩
  have hz := hconst z
  rw [hg0, Complex.exp_neg (Complex.log (f 0)), Complex.exp_log (h0 0), mul_inv_cancel₀ (h0 0),
    Complex.exp_neg] at hz
  -- `f z * (exp (g z))⁻¹ = 1`
  exact (mul_inv_eq_one₀ (Complex.exp_ne_zero _)).mp hz

end EntireLog
