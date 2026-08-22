/-
Copyright (c) 2026 AletheAI Inc. All rights reserved.
Released under Apache 2.0 license.

# Zero-free entire of order ≤ 2 is exp of a degree-≤2 polynomial — in Lean — locked statement

Specification for the Problem Market task "Zero-free entire of order ≤ 2 is exp of a degree-≤2 polynomial — in Lean", one of the
boards in the group "Characterising the normal law — Cramér, Bernstein, and what they need". A submission closes the `sorry` below, keeping the
statement verbatim. Everything from the top of this file through the `:= by` is the
locked region. See tasks/EntireOrderTwo.md for the full task.
-/
import Mathlib

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal Pointwise

namespace EntireOrderTwo

theorem eq_exp_quadratic_of_growth {f : ℂ → ℂ} (hf : Differentiable ℂ f) (h0 : ∀ z, f z ≠ 0)
    {C : ℝ} (hC : ∀ z, ‖f z‖ ≤ Real.exp (C * (1 + ‖z‖ ^ 2))) :
    ∃ a b c : ℂ, ∀ z, f z = Complex.exp (a * z ^ 2 + b * z + c) := by
  sorry

end EntireOrderTwo
