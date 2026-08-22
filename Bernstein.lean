/-
Copyright (c) 2026 AletheAI Inc. All rights reserved.
Released under Apache 2.0 license.

# Bernstein's theorem in Lean — independence of sum and difference forces normality — locked statement

Specification for the Problem Market task "Bernstein's theorem in Lean — independence of sum and difference forces normality", one of the
boards in the group "Characterising the normal law — Cramér, Bernstein, and what they need". A submission closes the `sorry` below, keeping the
statement verbatim. Everything from the top of this file through the `:= by` is the
locked region. See tasks/Bernstein.md for the full task.
-/
import Mathlib

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal Pointwise

namespace Bernstein

theorem bernstein
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {P : Measure Ω} [IsProbabilityMeasure P]
    {X Y : Ω → ℝ} (hX : Measurable X) (hY : Measurable Y)
    (hXY : IndepFun X Y P)
    (hXsymm : Measure.map (-X) P = Measure.map X P)
    (hYsymm : Measure.map (-Y) P = Measure.map Y P)
    (hXmean : ∫ ω, X ω ∂P = 0) (hYmean : ∫ ω, Y ω ∂P = 0)
    (hXvar : variance X P = 1) (hYvar : variance Y P = 1)
    (hrot : IndepFun (X + Y) (X - Y) P) :
    Measure.map X P = gaussianReal 0 1 ∧ Measure.map Y P = gaussianReal 0 1 := by
  sorry

end Bernstein
