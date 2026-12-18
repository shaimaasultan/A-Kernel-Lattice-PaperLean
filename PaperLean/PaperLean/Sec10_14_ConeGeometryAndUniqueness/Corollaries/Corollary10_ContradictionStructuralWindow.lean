import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec01_NormalizationWindow.Lemmas.Lemma01_SymmetryContradiction

/-!
# Corollary 10: Contradiction Corollary — Uniqueness of the Structural Window

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L4687
- **Formalization status**: Proved (no `sorry`)
-/

namespace PaperLean

/-- Corollary 10: Contradiction whenever a reflection-symmetric remainder with
at most one interior zero in `(0, 1)` vanishes at `s₀ ≠ 1/2`. -/
theorem corollary10_contradiction_structural_window
    (η : ℝ → ℝ)
    (hsym : ∀ s : ℝ, η (1 - s) = η s)
    (huniq : ∀ s₁ s₂ : ℝ,
      s₁ ∈ Set.Ioo (0 : ℝ) 1 → s₂ ∈ Set.Ioo (0 : ℝ) 1 →
      η s₁ = 0 → η s₂ = 0 → s₁ = s₂)
    (s₀ : ℝ) (hs₀ : s₀ ∈ Set.Ioo (0 : ℝ) 1)
    (hzero : η s₀ = 0) (hne : s₀ ≠ (1 / 2 : ℝ)) : False :=
  lemma01_symmetry_contradiction η hsym huniq s₀ hs₀ hzero hne

end PaperLean
