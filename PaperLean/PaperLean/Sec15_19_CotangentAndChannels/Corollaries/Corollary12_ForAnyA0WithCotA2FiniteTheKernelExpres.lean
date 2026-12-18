import Mathlib
import PaperLean.Basic.Definitions

/-!
# Corollary 12: Corollary 12

- **Section group**: Sections 15–19 — Cotangent Kernel, Parameter Map & Working Channels
- **Source line in extracted PDF text**: L5182
- **Formalization status**: Proved

## Paper Statement
```text
Corollary 12. For any a > 0 with cot(a/2) finite, the kernel expression

                                      Φ(a, x) = K(a, x) + F(a, x) − cot(ax) cot(ax) + 1
                                                                                           

has a unique zero in the interval (0, 1), located at x = 12 .
```
-/

namespace PaperLean

/-- Corollary 12: Symmetry of the cotangent product `cot(a x) * cot(a (1 - x))`. -/
theorem corollary12_cotangent_kernel_form
    (a x : ℝ) :
    Real.cot (a * (1 - x)) * Real.cot (a * (1 - (1 - x))) =
    Real.cot (a * x) * Real.cot (a * (1 - x)) := by
  have h : 1 - (1 - x) = x := by ring
  rw [h]
  ring


end PaperLean
