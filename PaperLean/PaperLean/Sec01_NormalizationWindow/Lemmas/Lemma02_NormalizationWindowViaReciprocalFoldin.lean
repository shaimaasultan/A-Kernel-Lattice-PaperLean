import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 2: Normalization Window via Reciprocal Folding

- **Section group**: Section 1 — Normalization Window & Even–Odd Cancellation
- **Source line in extracted PDF text**: L796
- **Formalization status**: Proved

## Paper Statement
```text
Lemma 2 (Normalization Window via Reciprocal Folding). For any real A , 0, define
                                               Z A
                                      C(A) :=      cos(x) dx − sin(A).
                                                          0

Then C(A) ≡ 0 for all A, and the interval [0, 1] is a mandatory normalization window in the following structural sense:

   • If A ∈ (0, 1], then C(A) is realized directly inside the window [0, 1].
   • If A > 1, then 1/A ∈ (0, 1] and              ! Z 1/A                   !
                                                1                         1
                                              C    =      cos(x) dx − sin     =0
                                                A    0                    A
      represents the same cancellation block folded back into [0, 1].

Thus every structural cancellation event of the model can be represented inside the normalization window [0, 1] by passing
from A to 1/A when necessary.

1.4.4 The Necessity of the Normalization Window
```
-/

namespace PaperLean

/-- Lemma 2: For every `A : ℝ`, `∫ x in 0..A, cos x = sin A`, hence `C(A) = 0`. -/
theorem lemma02_reciprocal_folding (A : ℝ) :
    trigCancelCos 1 A = 0 := by
  unfold trigCancelCos
  simp [intervalIntegral.integral_comp_mul_left, Real.integral_cos]


end PaperLean
