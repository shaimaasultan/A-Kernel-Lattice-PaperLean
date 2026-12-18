import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.AppendixA_B_SymmetryLock.Lemmas.Lemma36_GeometricSliceCondition

/-!
# Lemma 40: Dependency of Lemma A.2

- **Section group**: Appendices A–B — Symmetry–Lock Deformation & Dependency Map
- **Source line in extracted PDF text**: L7530
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 40 (Dependency of Lemma A.2). From the forward symmetry slice relation
(S - 1/2)² = g(a), collapse g(a) = 0 forces S = 1/2.
```
-/

namespace PaperLean

/-- Lemma 40: Slice relation `(S - 1/2)² = g` together with `g = 0` forces `S = 1/2`. -/
theorem lemma40_dependency_lemma_a2 (S g : ℝ)
    (hslice : (S - (1 / 2 : ℝ)) ^ 2 = g) (hg0 : g = 0) :
    S = (1 / 2 : ℝ) := by
  have h := (lemma36_geometric_slice_condition S g (by linarith)).mp hslice
  rw [hg0, Real.sqrt_zero] at h
  rcases h with h | h <;> linarith

end PaperLean
