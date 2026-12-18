import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec01_NormalizationWindow.Corollaries.Corollary03_UniquenessCancellationPoint

/-!
# Theorem 21: Kernel–Lattice Height Window and Midpoint

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L4657
- **Formalization status**: Proved (no `sorry`)
-/

namespace PaperLean

/-- Theorem 21: Even–odd decomposition preserves reflection symmetry on the
window and fixes the unique admissible interior cancellation point at `1/2`. -/
theorem theorem21_kernel_lattice_height_window
    (η : ℝ → ℝ)
    (hsym : ∀ s : ℝ, η (1 - s) = η s)
    (huniq : ∀ s₁ s₂ : ℝ,
      s₁ ∈ Set.Ioo (0 : ℝ) 1 → s₂ ∈ Set.Ioo (0 : ℝ) 1 →
      η s₁ = 0 → η s₂ = 0 → s₁ = s₂)
    (s : ℝ) (hs : s ∈ Set.Ioo (0 : ℝ) 1) (hzero : η s = 0) :
    s = (1 / 2 : ℝ) ∧ oddProj η s = 0 := by
  refine ⟨corollary03_unique_cancellation_point η hsym huniq s hs hzero, ?_⟩
  unfold oddProj
  rw [hsym s]
  ring

end PaperLean
