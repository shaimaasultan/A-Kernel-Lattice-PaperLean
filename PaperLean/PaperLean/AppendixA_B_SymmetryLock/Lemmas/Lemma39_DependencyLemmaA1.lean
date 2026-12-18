import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.AppendixA_B_SymmetryLock.Lemmas.Lemma33_NonvanishingFactor

/-!
# Lemma 39: Dependency of Lemma A.1

- **Section group**: Appendices A–B — Symmetry–Lock Deformation & Dependency Map
- **Source line in extracted PDF text**: L7523
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 39 (Dependency of Lemma A.1). The factor
  h(a) = sin(π(2a - 1)) + (2a - 1)
arises from the odd companion around a = 1/2, and H(s, a) = s * h(a) is nonzero
whenever s ≠ 0 and h(a) ≠ 0.
```
-/

namespace PaperLean

/-- The odd companion phase factor `h(a) = sin(π (2a - 1)) + (2a - 1)`. -/
noncomputable def phaseFactorH (a : ℂ) : ℂ :=
  Complex.sin (Real.pi * (2 * a - 1)) + (2 * a - 1)

/-- `phaseFactorH` is antisymmetric (odd) with respect to the reflection `a ↦ 1 - a`. -/
theorem lemma39_phaseFactorH_odd (a : ℂ) :
    phaseFactorH (1 - a) = -phaseFactorH a := by
  unfold phaseFactorH
  have h1 : 2 * (1 - a) - 1 = -(2 * a - 1) := by ring
  rw [h1, mul_neg, Complex.sin_neg]
  ring

/-- Factorization linking `defH` to `phaseFactorH` and nonvanishing dependency. -/
theorem lemma39_dependency_lemma_a1 (s a : ℂ) (hs : s ≠ 0) (hh : phaseFactorH a ≠ 0) :
    defH s a ≠ 0 := by
  exact lemma33_nonvanishing_factor s a hs hh

end PaperLean
