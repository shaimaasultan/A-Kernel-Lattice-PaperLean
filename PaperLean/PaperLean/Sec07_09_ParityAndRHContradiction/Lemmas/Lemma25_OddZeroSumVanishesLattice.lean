import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec07_09_ParityAndRHContradiction.Lemmas.Lemma23_OddZeroSumVanishes

/-!
# Lemma 25: Odd Zero–Sum Vanishes on the Lattice

- **Section group**: Sections 7–9 — Parity Separation, RH Contradiction & Main Equivalence
- **Source line in extracted PDF text**: L3125
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 25 (Odd Zero–Sum Vanishes on the Lattice). For all integers n,
  Z_{a, odd}(n / a) = 0.
```
-/

namespace PaperLean

/-- Lemma 25: Universal lattice vanishing of the odd zero-sum (reuses Lemma 23). -/
theorem lemma25_odd_zero_sum_vanishes_lattice
    (A Z η : ℝ → ℝ) (a : ℝ)
    (hdecomp : ∀ x : ℝ, A x = Z x + η x)
    (hA_odd : ∀ n : ℤ, oddProj A ((n : ℝ) / a) = 0)
    (hη_even : ∀ n : ℤ, η (1 - (n : ℝ) / a) = η ((n : ℝ) / a)) :
    ∀ n : ℤ, oddProj Z ((n : ℝ) / a) = 0 :=
  fun n => lemma23_odd_zero_sum_vanishes A Z η a hdecomp hA_odd hη_even n

end PaperLean
