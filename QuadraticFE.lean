/-
Copyright (c) 2026 AletheAI Inc. All rights reserved.
Released under Apache 2.0 license.

# Continuous solutions of the quadratic functional equation — in Lean — locked statement

Specification for the Problem Market task "Continuous solutions of the quadratic functional equation — in Lean", one of the
boards in the group "Characterising the normal law — Cramér, Bernstein, and what they need". A submission closes the `sorry` below, keeping the
statement verbatim. Everything from the top of this file through the `:= by` is the
locked region. See tasks/QuadraticFE.md for the full task.
-/
import Mathlib

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal Pointwise

namespace QuadraticFE

theorem eq_quadratic_of_parallelogram {g : ℝ → ℝ} (hg : Continuous g)
    (h : ∀ s t : ℝ, g (s + t) + g (s - t) = 2 * g s + 2 * g t) :
    ∃ c : ℝ, ∀ t : ℝ, g t = c * t ^ 2 := by
  sorry

end QuadraticFE
