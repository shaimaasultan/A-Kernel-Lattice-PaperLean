import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.AppendixA_B_SymmetryLock.Lemmas.Lemma36_GeometricSliceCondition

/-!
# Lemma 37: Algebraic Compatibility

- **Section group**: Appendices A–B — Symmetry–Lock Deformation & Dependency Map
- **Source line in extracted PDF text**: L7365
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 37 (Algebraic Compatibility). Let P(S, a) = S - f_n(a), where
f_n(a) = a² / n - a + 1/2 (n ≠ 0). If S satisfies the geometric slice condition
(S - 1/2)² = g(a) with g(a) ≥ 0, then
  P(S, a) = 0  ↔  f_n(a) = 1/2 + √g(a) ∨ f_n(a) = 1/2 - √g(a).
```
-/

namespace PaperLean

/-- Real-valued algebraic curve `f_n(a) = a² / n - a + 1/2`. -/
noncomputable def defFnReal (a : ℝ) (n : ℕ) : ℝ :=
  a ^ 2 / (n : ℝ) - a + (1 / 2 : ℝ)

/-- Real-valued constraint `P(S, a) = S - f_n(a)`. -/
noncomputable def defPReal (S a : ℝ) (n : ℕ) : ℝ :=
  S - defFnReal a n

/-- Lemma 37: On any real geometric slice `(S - 1/2)² = g`, vanishing of `P(S, a)`
is equivalent to `f_n(a) = 1/2 ± √g`. -/
theorem lemma37_algebraic_compatibility (S a g : ℝ) (n : ℕ)
    (hg : 0 ≤ g) (hslice : (S - (1 / 2 : ℝ)) ^ 2 = g) :
    defPReal S a n = 0 →
      defFnReal a n = (1 / 2 : ℝ) + Real.sqrt g ∨
      defFnReal a n = (1 / 2 : ℝ) - Real.sqrt g := by
  intro hP
  have hS : S = defFnReal a n := sub_eq_zero.mp hP
  rw [← hS]
  exact (lemma36_geometric_slice_condition S g hg).mp hslice

end PaperLean
