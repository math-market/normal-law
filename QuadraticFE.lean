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
  -- g 0 = 0
  have h0 : g 0 = 0 := by have := h 0 0; simp at this; linarith
  -- g is even
  have heven : ∀ t, g (-t) = g t := by
    intro t; have := h 0 t; simp [h0] at this; linarith
  -- g (n t) = n² g t for natural n, by two-step induction
  have hnat : ∀ (n : ℕ) (t : ℝ), g (n * t) = (n : ℝ) ^ 2 * g t := by
    intro n t
    induction n using Nat.twoStepInduction with
    | zero => simp [h0]
    | one => simp
    | more n ih0 ih1 =>
      have := h ((n + 1 : ℕ) * t) t
      have e1 : ((n + 1 : ℕ) : ℝ) * t + t = ((n + 2 : ℕ) : ℝ) * t := by push_cast; ring
      have e2 : ((n + 1 : ℕ) : ℝ) * t - t = (n : ℝ) * t := by push_cast; ring
      rw [e1, e2, ih0, ih1] at this
      push_cast at this ⊢
      linarith
  -- g (z t) = z² g t for integers, via evenness
  have hint : ∀ (z : ℤ) (t : ℝ), g (z * t) = (z : ℝ) ^ 2 * g t := by
    intro z t
    rcases Int.eq_nat_or_neg z with ⟨n, rfl | rfl⟩
    · exact_mod_cast hnat n t
    · have : ((-(n : ℤ) : ℤ) : ℝ) * t = -((n : ℝ) * t) := by push_cast; ring
      rw [this, heven, hnat]; push_cast; ring
  -- g q = q² g 1 for rationals
  have hrat : ∀ q : ℚ, g q = (q : ℝ) ^ 2 * g 1 := by
    intro q
    have hd : (q.den : ℝ) ≠ 0 := by exact_mod_cast q.den_nz
    have h1 : g ((q.den : ℝ) * (q : ℝ)) = (q.den : ℝ) ^ 2 * g q := by
      exact_mod_cast hnat q.den (q : ℝ)
    have h2 : (q.den : ℝ) * (q : ℝ) = (q.num : ℝ) := by
      have := Rat.mul_den_eq_num q
      rw [mul_comm]; exact_mod_cast this
    rw [h2] at h1
    have h3 : g (q.num : ℝ) = (q.num : ℝ) ^ 2 * g 1 := by
      have := hint q.num 1; simpa using this
    have hq : (q : ℝ) = (q.num : ℝ) / (q.den : ℝ) := by exact_mod_cast (Rat.num_div_den q).symm
    rw [h3] at h1
    have hd2 : (q.den : ℝ) ^ 2 ≠ 0 := pow_ne_zero _ hd
    have h4 : g q = ((q.num : ℝ) ^ 2 * g 1) / (q.den : ℝ) ^ 2 := by
      rw [eq_div_iff hd2]; linarith
    rw [h4, hq, div_pow]; ring
  refine ⟨g 1, ?_⟩
  -- continuity + density of ℚ
  have hcont : Continuous fun t : ℝ => g 1 * t ^ 2 := continuous_const.mul (continuous_pow 2)
  have := Rat.denseRange_cast.equalizer hg hcont (funext fun q => by
    simp only [Function.comp]; rw [hrat q]; ring)
  intro t
  exact congrFun this t

end QuadraticFE
