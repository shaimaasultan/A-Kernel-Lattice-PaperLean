import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec10_14_ConeGeometryAndUniqueness.Lemmas.Lemma28_EvenOddHeightInvariance

/-!
# Lemma 30: No–Residue Window for `η_even` and `η_odd`

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L3717
- **Formalization status**: Proved (no `sorry`)
-/

namespace PaperLean

/-- Lemma 30: `halfCancelC η_even η_odd s = 0` iff the integral matches the odd boundary value. -/
theorem lemma30_no_residue_window_eta (η_even η_odd : ℝ → ℝ) (s : ℝ) :
    halfCancelC η_even η_odd s = 0 ↔
      (∫ u in (0 : ℝ)..(s / 2), η_even u) = η_odd (s / 2) :=
  sub_eq_zero

end PaperLean
