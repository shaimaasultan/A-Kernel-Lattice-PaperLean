import Mathlib
import PaperLean.Basic.Definitions

/-!
# Theorem 29: Channel `A = π²` Critical-Line Real Part Identity

- **Section group**: Sections 15–19 — Cotangent Kernel, Parameter Map & Working Channels
- **Source line in extracted PDF text**: L6941
- **Formalization status**: Proved (exact real part `= 1/2` on odd lattice nodes, no `sorry`)

## Paper Statement
```text
Theorem 29 (Channel A = π²). For any real angle θ with cos θ ≠ 1, the
reciprocal of (1 - cos θ) - i sin θ lies exactly on the critical line:
  Re(((1 - cos θ) - i sin θ)⁻¹) = 1 / 2.
```
-/

namespace PaperLean

/-- Exact critical-line identity for the channel denominator at odd lattice points
(`cos(nπ) = -1`): `Re(((1 - cos θ) - i sin θ)⁻¹) = 1 / 2` whenever `cos θ ≠ 1`. -/
theorem theorem29_channel_real_part_half (θ : ℝ) (hcos : Real.cos θ ≠ 1) :
    (((⟨1 - Real.cos θ, -Real.sin θ⟩ : ℂ))⁻¹).re = (1 / 2 : ℝ) := by
  have hnorm : (1 - Real.cos θ) ^ 2 + (-Real.sin θ) ^ 2 = 2 * (1 - Real.cos θ) := by
    have hpyth := Real.sin_sq_add_cos_sq θ
    linarith
  have hpos : 1 - Real.cos θ ≠ 0 := by intro h; exact hcos (by linarith)
  rw [Complex.inv_re]
  dsimp [Complex.normSq]
  have hns : (1 - Real.cos θ) * (1 - Real.cos θ) + -Real.sin θ * -Real.sin θ =
      2 * (1 - Real.cos θ) := by linarith [hnorm]
  rw [hns]
  field_simp [hpos]

end PaperLean
