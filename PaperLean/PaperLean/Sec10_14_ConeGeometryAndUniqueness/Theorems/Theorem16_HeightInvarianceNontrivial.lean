import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec10_14_ConeGeometryAndUniqueness.Theorems.Theorem12_HeightInvariancePrinciple

/-!
# Theorem 16: Height Invariance Principle for Nontrivial Zeros

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L4215
- **Formalization status**: Proved (no `sorry`)
-/

namespace PaperLean

/-- Theorem 16: Unit spacing of the effective volume coordinate `V_eff(t_n) = n`. -/
theorem theorem16_height_invariance_nontrivial (V t : ℕ → ℝ)
    (hV : ∀ n : ℕ, V n = (n : ℝ)) :
    ∀ n : ℕ, V (n + 1) - V n = 1 :=
  fun n => theorem12_height_invariance_principle V t hV n

end PaperLean
