import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec10_14_ConeGeometryAndUniqueness.Lemmas.Lemma28_EvenOddHeightInvariance

/-!
# Lemma 32: No–Residue Window for `η`

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L3892
- **Formalization status**: Proved (no `sorry`)
-/

namespace PaperLean

/-- Lemma 32: If `S` is a unique zero of `C`, then any nonzero shift `S + Δ` (`Δ ≠ 0`)
produces a nonzero residue `C(S + Δ) ≠ 0`. -/
theorem lemma32_no_residue_window_shift
    (η_even η_odd : ℝ → ℝ) (S Δ : ℝ)
    (hS : halfCancelC η_even η_odd S = 0)
    (huniq : ∀ t : ℝ, halfCancelC η_even η_odd t = 0 → t = S)
    (hΔ : Δ ≠ 0) :
    halfCancelC η_even η_odd S = 0 ∧ halfCancelC η_even η_odd (S + Δ) ≠ 0 := by
  refine ⟨hS, ?_⟩
  intro hshift
  have heq := huniq (S + Δ) hshift
  apply hΔ
  linarith

end PaperLean
