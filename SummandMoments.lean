/-
Copyright (c) 2026 AletheAI Inc. All rights reserved.
Released under Apache 2.0 license.

# A summand of a Gaussian has exponential moments of every order — in Lean — locked statement

Specification for the Problem Market task "A summand of a Gaussian has exponential moments of every order — in Lean", one of the
boards in the group "Characterising the normal law — Cramér, Bernstein, and what they need". A submission closes the `sorry` below, keeping the
statement verbatim. Everything from the top of this file through the `:= by` is the
locked region. See tasks/SummandMoments.md for the full task.
-/
import Mathlib

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal Pointwise

namespace SummandMoments

theorem integrableExpSet_eq_univ
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsProbabilityMeasure P]
    {X Y : Ω → ℝ} (hX : Measurable X) (hY : Measurable Y) (hXY : IndepFun X Y P)
    {m : ℝ} {v : ℝ≥0} (hsum : Measure.map (X + Y) P = gaussianReal m v) :
    integrableExpSet X P = Set.univ := by
  sorry

end SummandMoments
