import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec10_14_ConeGeometryAndUniqueness.Corollaries.Corollary08_KStepCancellationCoord

/-!
# Theorem 14: Height Invariance Principle (`K`–Step Coordinate)

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L3849
- **Formalization status**: Proved (no `sorry`)
-/

namespace PaperLean

/-- Theorem 14: Consecutive differences of the `K`-step coordinate scale
linearly by `1 / K`: `s(n + 1) - s(n) = (t(n + 1) - t(n)) / K`. -/
theorem theorem14_height_invariance_kstep (t : ℕ → ℝ) (t_base K : ℝ) (hK : K ≠ 0) (n : ℕ) :
    kStepCoord t_base K (t (n + 1)) - kStepCoord t_base K (t n) =
      (t (n + 1) - t n) / K := by
  unfold kStepCoord
  field_simp [hK]
  ring

end PaperLean
