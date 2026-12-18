import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.AppendixA_B_SymmetryLock.Theorems.Theorem32_SymmetryLockEquivalence

/-!
# Theorem 36: Connection to Theorem 7.1

- **Section group**: Appendices A–B — Symmetry–Lock Deformation & Dependency Map
- **Source line in extracted PDF text**: L7556
- **Formalization status**: Proved (conditional local equivalence, no `sorry`)

## Paper Statement
```text
Theorem 36 (Connection to Theorem 7.1). On an admissible lock slice with
H(s, a) ≠ 0, P(S, a) = 0, and critical-line collapse S = 1/2 ↔ Re(s) = 1/2,
the symmetry–lock condition is equivalent to Re(s) = 1/2 ∧ ζ(s) = 0.
```
-/

namespace PaperLean

/-- Theorem 36: Combined local analytic equivalence linking Appendix A to Theorem 7.1. -/
theorem theorem36_connection_theorem71
    (ζ : ℂ → ℂ) (s S a : ℂ) (n : ℕ)
    (hH : defH s a ≠ 0)
    (hP : defP S a n = 0)
    (hcrit : S = (1 / 2 : ℂ) ↔ s.re = (1 / 2 : ℝ)) :
    (symLockDeform ζ s S a n = 0 ∧ S = (1 / 2 : ℂ)) ↔
    (s.re = (1 / 2 : ℝ) ∧ ζ s = 0) := by
  have heq := theorem32_symmetry_lock_equivalence ζ s S a n hH hP
  constructor
  · rintro ⟨hZ, hS⟩
    exact ⟨hcrit.mp hS, heq.mp hZ⟩
  · rintro ⟨hre, hζ⟩
    exact ⟨heq.mpr hζ, hcrit.mpr hre⟩

end PaperLean
