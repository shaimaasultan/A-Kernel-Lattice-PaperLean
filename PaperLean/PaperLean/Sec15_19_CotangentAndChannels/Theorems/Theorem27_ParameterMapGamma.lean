import Mathlib
import PaperLean.Basic.Definitions

/-!
# Theorem 27: Parameter Map `Γ(a)` and Admissible Inversion

- **Section group**: Sections 15–19 — Cotangent Kernel, Parameter Map & Working Channels
- **Source line in extracted PDF text**: L5188
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Theorem 27 (Parameter map Γ(a) and admissible inversion). Define
  Γ(a) = cot(a / 2) (cot(a / 2) + 1),
with the positive branch condition √(cot²(a / 2)) = cot(a / 2).
Then for the positive branch cot(a / 2) ≥ 0, Γ(a) satisfies the exact
completing-the-square identity (cot(a / 2) + 1/2)² = Γ(a) + 1/4, allowing
unique inversion cot(a / 2) = (-1 + √(1 + 4 Γ(a))) / 2.
```
-/

namespace PaperLean

/-- The parameter map `Γ(a) = cot(a / 2) * (cot(a / 2) + 1)`. -/
noncomputable def gammaMap (a : ℝ) : ℝ :=
  Real.cot (a / 2) * (Real.cot (a / 2) + 1)

/-- The positive branch condition `√(cot(a/2)²) = cot(a/2)` holds iff `0 ≤ cot(a/2)`. -/
theorem theorem27_branch_iff (a : ℝ) :
    Real.sqrt ((Real.cot (a / 2)) ^ 2) = Real.cot (a / 2) ↔ 0 ≤ Real.cot (a / 2) := by
  rw [Real.sqrt_sq_eq_abs, abs_eq_self]

/-- Completing-the-square identity for `Γ(a)`. -/
theorem theorem27_complete_square (a : ℝ) :
    (Real.cot (a / 2) + (1 / 2 : ℝ)) ^ 2 = gammaMap a + (1 / 4 : ℝ) := by
  unfold gammaMap
  ring

/-- Unique admissible inversion on the positive branch `0 ≤ cot(a / 2)`. -/
theorem theorem27_admissible_inversion (a : ℝ) (hc : 0 ≤ Real.cot (a / 2)) :
    Real.cot (a / 2) = (-1 + Real.sqrt (1 + 4 * gammaMap a)) / 2 := by
  have hsq : 1 + 4 * gammaMap a = (2 * Real.cot (a / 2) + 1) ^ 2 := by
    unfold gammaMap; ring
  rw [hsq, Real.sqrt_sq (by linarith)]
  ring

end PaperLean
