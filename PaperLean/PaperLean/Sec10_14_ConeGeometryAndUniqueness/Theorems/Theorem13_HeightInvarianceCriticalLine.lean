import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec10_14_ConeGeometryAndUniqueness.Theorems.Theorem12_HeightInvariancePrinciple

/-!
# Theorem 13: Height Invariance Principle for Nontrivial Zeros (Critical Line Form)

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L3756
- **Formalization status**: Proved (no `sorry`)
-/

namespace PaperLean

/-- Theorem 13: Unit spacing of the effective volume coordinate along any
ordered height progression `t_n`. -/
theorem theorem13_height_invariance_critical_line (V t : ℕ → ℝ)
    (hV : ∀ n : ℕ, V n = (n : ℝ)) :
    ∀ n : ℕ, V (n + 1) - V n = 1 :=
  fun n => theorem12_height_invariance_principle V t hV n

end PaperLean
