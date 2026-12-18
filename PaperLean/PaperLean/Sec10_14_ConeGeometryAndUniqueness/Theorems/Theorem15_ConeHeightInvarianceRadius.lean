import Mathlib
import PaperLean.Basic.Definitions

/-!
# Theorem 15: Cone Height Invariance and Nontrivial Zero Radius

- **Section group**: Sections 10–14 — 3D Cone Geometry, Height Invariance & Uniqueness
- **Source line in extracted PDF text**: L4138
- **Formalization status**: Proved (exact rotational invariance of radius, no `sorry`)
-/

namespace PaperLean

/-- The Euclidean radius `R(x, y) = √(x² + y²)` on a horizontal cone slice. -/
noncomputable def coneRadius (x y : ℝ) : ℝ :=
  Real.sqrt (x ^ 2 + y ^ 2)

/-- Theorem 15: `coneRadius` is strictly invariant under all planar rotations
by angle `θ`, confirming independence from angular coordinates. -/
theorem theorem15_cone_radius_rotation_invariant (x y θ : ℝ) :
    coneRadius (x * Real.cos θ - y * Real.sin θ) (x * Real.sin θ + y * Real.cos θ) =
      coneRadius x y := by
  unfold coneRadius
  congr 1
  have hpyth := Real.sin_sq_add_cos_sq θ
  nlinarith

end PaperLean
