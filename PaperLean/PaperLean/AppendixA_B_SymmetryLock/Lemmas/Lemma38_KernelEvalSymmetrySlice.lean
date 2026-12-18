import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 38: Kernel Evaluation on a Symmetry Slice

- **Section group**: Appendices A–B — Symmetry–Lock Deformation & Dependency Map
- **Source line in extracted PDF text**: L7382
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 38 (Kernel Evaluation on a Symmetry Slice). For any a ∈ (0, 1) and any S:
  Z(S, a) = H(s, a) ζ(s) + s P(S, a).
If P(S, a) = 0, then Z(S, a) = H(s, a) ζ(s).
```
-/

namespace PaperLean

/-- Lemma 38: Exact defining evaluation identity, and its reduction when `P(S, a) = 0`. -/
theorem lemma38_kernel_eval_symmetry_slice
    (ζ : ℂ → ℂ) (s S a : ℂ) (n : ℕ) (hP : defP S a n = 0) :
    symLockDeform ζ s S a n = defH s a * ζ s := by
  unfold symLockDeform
  rw [hP, mul_zero, add_zero]

end PaperLean
