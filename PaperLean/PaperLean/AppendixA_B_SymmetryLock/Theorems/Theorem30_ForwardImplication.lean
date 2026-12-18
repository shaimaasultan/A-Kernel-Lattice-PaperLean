import Mathlib
import PaperLean.Basic.Definitions

/-!
# Theorem 30: Forward Implication

- **Section group**: Appendices A–B — Symmetry–Lock Deformation & Dependency Map
- **Source line in extracted PDF text**: L7323
- **Formalization status**: Proved

## Paper Statement
```text
Theorem 30. [Forward Implication] Let a ∈ (0, 1) with a , 21 . If

                                                        Z(S , a) = 0,

then

                                                            ζ(s) = 0.
```
-/

namespace PaperLean

/-- Theorem 30 (Forward Implication):
If `Z(S, a) = 0`, `P(S, a) = 0`, and `H(s, a) ≠ 0`, then `ζ(s) = 0`. -/
theorem theorem30_forward_implication
    (ζ : ℂ → ℂ) (s S a : ℂ) (n : ℕ)
    (hH : defH s a ≠ 0)
    (hP : defP S a n = 0)
    (hZ : symLockDeform ζ s S a n = 0) :
    ζ s = 0 := by
  unfold symLockDeform at hZ
  rw [hP, mul_zero, add_zero] at hZ
  exact (mul_eq_zero.mp hZ).resolve_left hH


end PaperLean
