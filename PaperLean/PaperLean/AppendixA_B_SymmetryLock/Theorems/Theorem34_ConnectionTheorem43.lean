import Mathlib
import PaperLean.Basic.Definitions

/-!
# Theorem 34: Connection to Theorem 4.3

- **Section group**: Appendices A–B — Symmetry–Lock Deformation & Dependency Map
- **Source line in extracted PDF text**: L7547
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Theorem 34 (Connection to Theorem 4.3). Given the explicit-formula splitting
A = Z + E with E even under reflection x ↦ 1 - x, the odd projection of A
isolates the odd projection of the zero-sum Z:
  oddProj A x = oddProj Z x.
```
-/

namespace PaperLean

/-- Theorem 34: An even remainder `E` drops out completely under `oddProj`,
so `oddProj (Z + E) x = oddProj Z x`. -/
theorem theorem34_connection_theorem43
    (A Z E : ℝ → ℝ)
    (hdecomp : ∀ x : ℝ, A x = Z x + E x)
    (hE_even : ∀ x : ℝ, E (1 - x) = E x)
    (x : ℝ) :
    oddProj A x = oddProj Z x := by
  unfold oddProj
  rw [hdecomp x, hdecomp (1 - x), hE_even x]
  ring

end PaperLean
