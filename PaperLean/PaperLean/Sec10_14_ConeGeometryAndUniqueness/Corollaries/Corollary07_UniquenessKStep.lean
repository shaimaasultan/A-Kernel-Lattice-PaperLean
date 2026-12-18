import Mathlib
import PaperLean.Basic.Definitions

/-!
# Corollary 7: Uniqueness of the `K`–Step Coordinate

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L4383
- **Formalization status**: Proved (affine uniqueness core, no `sorry`)
-/

namespace PaperLean

/-- Corollary 7: Any two affine linearizations of the same sequence `t_n`
with `α₁ ≠ 0` and `α₂ ≠ 0` differ by an affine transformation `s₂ = c * s₁ + d`. -/
theorem corollary07_uniqueness_kstep
    (s₁ s₂ : ℝ → ℝ) (t : ℕ → ℝ) (α₁ β₁ α₂ β₂ : ℝ) (hα₁ : α₁ ≠ 0)
    (h1 : ∀ n : ℕ, s₁ (t n) = α₁ * n + β₁)
    (h2 : ∀ n : ℕ, s₂ (t n) = α₂ * n + β₂) :
    ∃ c d : ℝ, ∀ n : ℕ, s₂ (t n) = c * s₁ (t n) + d := by
  refine ⟨α₂ / α₁, β₂ - (α₂ / α₁) * β₁, fun n => ?_⟩
  rw [h1 n, h2 n]
  field_simp [hα₁]
  ring

end PaperLean
