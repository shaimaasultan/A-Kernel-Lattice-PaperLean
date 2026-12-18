import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 6: Dual Even–Odd Cancellation Pattern for η

- **Section group**: Section 1 — Normalization Window & Even–Odd Cancellation
- **Source line in extracted PDF text**: L1025
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 6 (Dual Even–Odd Cancellation Pattern for η). Assume η(s) = η_even(s) +
η_odd(s) and fix a baseline constant B. Define
  D(s) := ∫₀ˢ η_odd(u) du - (B - η_even(s)).
Then D(s) = 0 ↔ ∫₀ˢ η_odd(u) du = B - η_even(s).
```
-/

namespace PaperLean

/-- The dual even–odd cancellation functional `D(s) = ∫₀ˢ η_odd(u) du - (B - η_even(s))`. -/
noncomputable def dualCancelD (η_odd η_even : ℝ → ℝ) (B s : ℝ) : ℝ :=
  (∫ u in (0 : ℝ)..s, η_odd u) - (B - η_even s)

/-- Lemma 6: Exact equivalence characterizing the dual cancellation condition. -/
theorem lemma06_dual_cancellation_iff (η_odd η_even : ℝ → ℝ) (B s : ℝ) :
    dualCancelD η_odd η_even B s = 0 ↔
      (∫ u in (0 : ℝ)..s, η_odd u) = B - η_even s := by
  unfold dualCancelD
  exact sub_eq_zero

/-- The trigonometric instance (`η_odd = sin`, `η_even = cos`, `B = 1`) vanishes identically. -/
theorem lemma06_trig_analogue (s : ℝ) :
    dualCancelD Real.sin Real.cos 1 s = 0 := by
  unfold dualCancelD
  simp [Real.integral_sin]

end PaperLean
