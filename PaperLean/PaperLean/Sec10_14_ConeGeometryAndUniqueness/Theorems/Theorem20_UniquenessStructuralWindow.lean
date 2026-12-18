import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec01_NormalizationWindow.Corollaries.Corollary03_UniquenessCancellationPoint

/-!
# Theorem 20: Uniqueness of the Structural Window

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L4546
- **Formalization status**: Proved (no `sorry`)
-/

namespace PaperLean

/-- Theorem 20: Any reflection-symmetric cancellation functional with a unique
interior zero on `(0, 1)` forces that zero to lie at the midpoint `1/2`. -/
theorem theorem20_uniqueness_structural_window
    (C : ℝ → ℝ)
    (hsym : ∀ s : ℝ, C (1 - s) = C s)
    (huniq : ∀ s₁ s₂ : ℝ,
      s₁ ∈ Set.Ioo (0 : ℝ) 1 → s₂ ∈ Set.Ioo (0 : ℝ) 1 →
      C s₁ = 0 → C s₂ = 0 → s₁ = s₂)
    (s : ℝ) (hs : s ∈ Set.Ioo (0 : ℝ) 1) (hzero : C s = 0) :
    s = (1 / 2 : ℝ) :=
  corollary03_unique_cancellation_point C hsym huniq s hs hzero

end PaperLean
