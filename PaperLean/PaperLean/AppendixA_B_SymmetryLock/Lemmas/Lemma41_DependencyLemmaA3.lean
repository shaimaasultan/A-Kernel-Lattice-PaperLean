import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.AppendixA_B_SymmetryLock.Theorems.Theorem30_ForwardImplication

/-!
# Lemma 41: Dependency of Lemma A.3

- **Section group**: Appendices A–B — Symmetry–Lock Deformation & Dependency Map
- **Source line in extracted PDF text**: L7540
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 41 (Dependency of Lemma A.3). Whenever an admissible lock satisfies
H(s, a) ≠ 0, P(S, a) = 0, and Z(S, a) = 0, the lock condition forces ζ(s) = 0.
```
-/

namespace PaperLean

/-- Lemma 41: Direct delegation to the forward implication (Theorem 30). -/
theorem lemma41_dependency_lemma_a3
    (ζ : ℂ → ℂ) (s S a : ℂ) (n : ℕ)
    (hH : defH s a ≠ 0)
    (hP : defP S a n = 0)
    (hZ : symLockDeform ζ s S a n = 0) :
    ζ s = 0 :=
  theorem30_forward_implication ζ s S a n hH hP hZ

end PaperLean
