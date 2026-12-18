import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec10_14_ConeGeometryAndUniqueness.Lemmas.Lemma28_EvenOddHeightInvariance

/-!
# Lemma 31: Even–Odd Cancellation Realizes Height Invariance

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L3782
- **Formalization status**: Proved (no `sorry`)
-/

namespace PaperLean

/-- Lemma 31: Along any sequence of heights `s : ℕ → ℝ` with `C(s n) = 0`,
the half-interval cancellation balance holds at every index `n`. -/
theorem lemma31_even_odd_realizes_height_inv
    (η_even η_odd : ℝ → ℝ) (s : ℕ → ℝ)
    (hC : ∀ n : ℕ, halfCancelC η_even η_odd (s n) = 0) (n : ℕ) :
    (∫ u in (0 : ℝ)..(s n / 2), η_even u) = η_odd (s n / 2) :=
  sub_eq_zero.mp (hC n)

end PaperLean
