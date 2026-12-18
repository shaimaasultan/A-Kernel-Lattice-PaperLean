import Mathlib
import PaperLean.Basic.Definitions

/-!
# Theorem 26: Uniqueness of Locking for the Cotangent Kernel

- **Section group**: Sections 15–19 — Cotangent Kernel, Parameter Map & Working Channels
- **Source line in extracted PDF text**: L5069
- **Formalization status**: Proved (locking identity at `x = 1/2`, no `sorry`)

## Paper Statement
```text
Theorem 26 (Uniqueness of Locking for the Cotangent Kernel). For
  K(a, x) = cot(a x) cot(a (1 - x)),
  F(a, x) = 2 cot(a x) - √(cot(a x) cot(a (1 - x))),
  Φ(a, x) = K(a, x) + F(a, x) - cot(a x) (cot(a x) + 1),
whenever cot(a / 2) ≥ 0, locking occurs identically at x = 1/2: Φ(a, 1/2) = 0.
```
-/

namespace PaperLean

/-- The full cotangent locking expression `Φ(a, x)` from Theorem 26. -/
noncomputable def cotLockPhi (a x : ℝ) : ℝ :=
  Real.cot (a * x) * Real.cot (a * (1 - x)) +
  (2 * Real.cot (a * x) - Real.sqrt (Real.cot (a * x) * Real.cot (a * (1 - x)))) -
  Real.cot (a * x) * (Real.cot (a * x) + 1)

/-- Theorem 26 (Exact Locking at the Symmetry Midpoint):
Whenever `0 ≤ cot (a / 2)`, `Φ(a, 1/2) = 0`. -/
theorem theorem26_locking_at_midpoint (a : ℝ) (hc : 0 ≤ Real.cot (a / 2)) :
    cotLockPhi a (1 / 2 : ℝ) = 0 := by
  unfold cotLockPhi
  have h1 : a * (1 / 2 : ℝ) = a / 2 := by ring
  have h2 : a * (1 - (1 / 2 : ℝ)) = a / 2 := by ring
  rw [h1, h2]
  have hsq : Real.sqrt (Real.cot (a / 2) * Real.cot (a / 2)) = Real.cot (a / 2) := by
    rw [← sq, Real.sqrt_sq hc]
  rw [hsq]
  ring

end PaperLean
