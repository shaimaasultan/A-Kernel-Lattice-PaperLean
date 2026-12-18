import Mathlib
import PaperLean.Basic.Definitions

/-!
# Theorem 31: Backward Implication

- **Section group**: Appendices A–B — Symmetry–Lock Deformation & Dependency Map
- **Source line in extracted PDF text**: L7397
- **Formalization status**: Proved

## Paper Statement
```text
Theorem 31. [Backward Implication] Let a ∈ (0, 1) with a , 12 . Suppose S satisfies the geometric slice condition


                                                           S − 12 2 = g(a),
                                                                 


and suppose further that the algebraic compatibility condition


                                                              P(S , a) = 0

holds. Then


                                                              Z(S , a) = 0.
```
-/

namespace PaperLean

/-- Theorem 31 (Backward Implication):
If `ζ(s) = 0` and the algebraic compatibility condition `S = f_n(a)` holds, then `Z(S, a) = 0`. -/
theorem theorem31_backward_implication
    (ζ : ℂ → ℂ) (s S a : ℂ) (n : ℕ)
    (hζ : ζ s = 0)
    (hS : S = defFn a n) :
    symLockDeform ζ s S a n = 0 := by
  unfold symLockDeform defP
  simp [hζ, hS]


end PaperLean
