import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 29: Uniqueness of the No–Residue Window for `cos`

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L3699
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 29. Define F(a, b) := ∫ₐᵇ cos(x) dx - (sin(b) - sin(a)).
Then F(a, b) = 0 for all a, b ∈ ℝ, and in particular F(0, 1/2) = 0 and F(0, 1) = 0.
```
-/

namespace PaperLean

/-- The cosine no-residue functional `F(a, b)`. -/
noncomputable def cosNoResidueF (a b : ℝ) : ℝ :=
  (∫ x in a..b, Real.cos x) - (Real.sin b - Real.sin a)

/-- Lemma 29: `F(a, b)` vanishes identically for all `a, b ∈ ℝ`. -/
theorem lemma29_no_residue_cos (a b : ℝ) :
    cosNoResidueF a b = 0 := by
  unfold cosNoResidueF
  simp [Real.integral_cos]

/-- Particular evaluations `F(0, 1/2) = 0` and `F(0, 1) = 0`. -/
theorem lemma29_window_evals :
    cosNoResidueF 0 (1 / 2 : ℝ) = 0 ∧ cosNoResidueF 0 1 = 0 :=
  ⟨lemma29_no_residue_cos 0 (1 / 2), lemma29_no_residue_cos 0 1⟩

end PaperLean
