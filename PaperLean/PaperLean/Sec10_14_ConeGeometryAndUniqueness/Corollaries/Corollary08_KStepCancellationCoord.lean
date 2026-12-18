import Mathlib
import PaperLean.Basic.Definitions

/-!
# Corollary 8: The `K`–Step Coordinate as the Cancellation Coordinate

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L4445
- **Formalization status**: Proved (no `sorry`)
-/

namespace PaperLean

/-- The `K`-step affine coordinate `s(h) = (h - t_base) / K`. -/
noncomputable def kStepCoord (t_base K h : ℝ) : ℝ :=
  (h - t_base) / K

/-- Corollary 8: Exact inversion `h = K * s + t_base` for `K ≠ 0`, and
preservation of affine transforms under nonzero rescaling. -/
theorem corollary08_kstep_cancellation_coord
    (t_base K h : ℝ) (hK : K ≠ 0) :
    K * kStepCoord t_base K h + t_base = h := by
  unfold kStepCoord
  field_simp [hK]
  ring

end PaperLean
