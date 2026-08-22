/-
Copyright (c) 2026 AletheAI Inc. All rights reserved.
Released under Apache 2.0 license.

# Cramér's decomposition theorem in Lean — a normal sum forces normal summands — locked statement

Specification for the Problem Market task "Cramér's decomposition theorem in Lean — a normal sum forces normal summands", one of the
boards in the group "Characterising the normal law — Cramér, Bernstein, and what they need". A submission closes the `sorry` below, keeping the
statement verbatim. Everything from the top of this file through the `:= by` is the
locked region. See tasks/CramerDecomposition.md for the full task.
-/
import Mathlib

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal Pointwise

namespace CramerDecomposition

theorem cramerDecomposition
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsProbabilityMeasure P]
    {X Y : Ω → ℝ} (hX : Measurable X) (hY : Measurable Y)
    (hXY : IndepFun X Y P)
    {m : ℝ} {v : ℝ≥0} (hsum : Measure.map (X + Y) P = gaussianReal m v) :
    ∃ (m₁ m₂ : ℝ) (v₁ v₂ : ℝ≥0),
      Measure.map X P = gaussianReal m₁ v₁ ∧ Measure.map Y P = gaussianReal m₂ v₂ := by
  sorry

end CramerDecomposition
