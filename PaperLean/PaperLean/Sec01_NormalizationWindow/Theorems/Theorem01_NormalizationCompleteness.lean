import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec01_NormalizationWindow.Lemmas.Lemma06_DualEvenOddCancellation
import PaperLean.Sec01_NormalizationWindow.Lemmas.Lemma07_EvenOddHeightInvariance

/-!
# Theorem 1: Normalization Completeness

- **Section group**: Section 1 — Normalization Window & Even–Odd Cancellation
- **Source line in extracted PDF text**: L1136
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Theorem 1 (Normalization Completeness). Assume η(s) = η_even(s) + η_odd(s) with
η_even(0) = 1, and define D(s) := ∫₀ˢ η_odd(u) du - (1 - η_even(s)). Then:
  1. D(s) = 0 ↔ ∫₀ˢ η_odd(u) du = 1 - η_even(s) (and D(0) = 0).
  2. This integral-minus-boundary template matches the trigonometric identity
     ∫₀ˢ sin(x) dx = 1 - cos(s) identically for all s ∈ ℝ.
```
-/

namespace PaperLean

/-- Template predicate representing an integral-minus-boundary cancellation pair `(odd, even)`. -/
def IntegralBoundaryTemplate (f_odd f_even : ℝ → ℝ) (B s : ℝ) : Prop :=
  (∫ u in (0 : ℝ)..s, f_odd u) = B - f_even s

/-- Theorem 1 (Normalization Completeness):
Combines the origin normalization `D(0) = 0`, the exact integral-minus-boundary
characterization for `η`, and the identical trigonometric template `sin / cos`. -/
theorem theorem01_normalization_completeness
    (η_odd η_even : ℝ → ℝ) (h0 : η_even 0 = 1) :
    dualCancelD η_odd η_even 1 0 = 0 ∧
    (∀ s : ℝ, dualCancelD η_odd η_even 1 s = 0 ↔ IntegralBoundaryTemplate η_odd η_even 1 s) ∧
    (∀ s : ℝ, IntegralBoundaryTemplate Real.sin Real.cos 1 s) := by
  refine ⟨lemma07_zero_at_origin η_odd η_even h0, ?_, ?_⟩
  · intro s
    exact lemma06_dual_cancellation_iff η_odd η_even 1 s
  · intro s
    unfold IntegralBoundaryTemplate
    simp [Real.integral_sin]

end PaperLean
