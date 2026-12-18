import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec10_14_ConeGeometryAndUniqueness.Theorems.Theorem21_KernelLatticeHeightWindow

/-!
# Theorem 22: Uniqueness of the Structural Window and Midpoint

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L4740
- **Formalization status**: Proved (no `sorry`)
-/

namespace PaperLean

/-- Theorem 22: Direct midpoint and vanishing-odd-projection characterization on `(0, 1)`. -/
theorem theorem22_uniqueness_window_midpoint
    (η : ℝ → ℝ)
    (hsym : ∀ s : ℝ, η (1 - s) = η s)
    (huniq : ∀ s₁ s₂ : ℝ,
      s₁ ∈ Set.Ioo (0 : ℝ) 1 → s₂ ∈ Set.Ioo (0 : ℝ) 1 →
      η s₁ = 0 → η s₂ = 0 → s₁ = s₂)
    (s : ℝ) (hs : s ∈ Set.Ioo (0 : ℝ) 1) (hzero : η s = 0) :
    s = (1 / 2 : ℝ) ∧ oddProj η s = 0 :=
  theorem21_kernel_lattice_height_window η hsym huniq s hs hzero

end PaperLean
