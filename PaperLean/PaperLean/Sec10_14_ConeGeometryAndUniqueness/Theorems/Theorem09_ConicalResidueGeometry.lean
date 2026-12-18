import Mathlib
import PaperLean.Basic.Definitions

/-!
# Theorem 9: Conical Residue Geometry and the 45° Transparency Condition

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L3462
- **Formalization status**: Proved (no `sorry`)
-/

namespace PaperLean

/-- Theorem 9: Under the conical law `r = res * H` with `H > 0`,
the 45° transparency condition `r = H` holds iff `res = 1`. -/
theorem theorem09_conical_transparency (r res H : ℝ) (hH : 0 < H) (hcone : r = res * H) :
    r = H ↔ res = 1 := by
  rw [hcone]
  constructor
  · intro h
    have h1 : res * H = 1 * H := by linarith
    exact mul_right_cancel₀ hH.ne' h1
  · rintro rfl
    ring

end PaperLean
