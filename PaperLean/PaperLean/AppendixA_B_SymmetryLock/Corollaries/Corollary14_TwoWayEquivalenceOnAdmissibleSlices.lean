import Mathlib
import PaperLean.Basic.Definitions

/-!
# Corollary 14: Two–Way Equivalence on Admissible Slices

- **Section group**: Appendices A–B — Symmetry–Lock Deformation & Dependency Map
- **Source line in extracted PDF text**: L7423
- **Formalization status**: Proved

## Paper Statement
```text
Corollary 14 (Two–Way Equivalence on Admissible Slices). For any admissible phase a ∈ (0, 1) with a , 12 , the
deformation kernel satisfies


                                                 Z(S , a) = 0      ⇐⇒         ζ(s) = 0,

whenever S lies on a symmetry slice determined by the geometric relation (S − 12 )2 = g(a) and the algebraic constraint
P(S , a) = 0.


                                                                  140

A.5 Equivalence
Combining the forward implication (Theorem 30) and the backward implication (Theorem 31) yields a two–way equiva-
lence between the kernel–lattice symmetry–lock criterion and the Riemann Hypothesis.
The forward direction shows that every nontrivial zero of ζ(s) generates an admissible lock (a, S ) satisfying both the
geometric slice relation

                                                           S − 12 2 = g(a)
                                                                 

and the lock identity

                                                            Z(S , a) = 0.

The backward direction proves that any admissible lock satisfying the slice relation and the algebraic constraint
```
-/

namespace PaperLean

/-- Corollary 14: Two-way equivalence on admissible slices (`S = f_n(a)` and `H(s, a) ≠ 0`). -/
theorem corollary14_two_way_equivalence_slices
    (ζ : ℂ → ℂ) (s S a : ℂ) (n : ℕ)
    (hH : defH s a ≠ 0)
    (hS : S = defFn a n) :
    symLockDeform ζ s S a n = 0 ↔ ζ s = 0 := by
  have hP : defP S a n = 0 := by unfold defP; rw [hS]; ring
  constructor
  · intro hZ
    unfold symLockDeform at hZ
    rw [hP, mul_zero, add_zero] at hZ
    exact (mul_eq_zero.mp hZ).resolve_left hH
  · intro hζ
    unfold symLockDeform
    rw [hζ, hP]
    ring


end PaperLean
