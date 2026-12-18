import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 23: Odd Zero–Sum Vanishes on the Lattice

- **Section group**: Sections 7–9 — Parity Separation, RH Contradiction & Main Equivalence
- **Source line in extracted PDF text**: L3027
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 23 (Odd Zero–Sum Vanishes on the Lattice). For all integers n,
  Z_{a, odd}(n / a) = 0.
```
-/

namespace PaperLean

/-- Lemma 23: From `A = Z + η`, vanishing of `oddProj A` on the lattice, and
vanishing of `oddProj η` on the lattice, `oddProj Z (n / a) = 0` for all `n ∈ ℤ`. -/
theorem lemma23_odd_zero_sum_vanishes
    (A Z η : ℝ → ℝ) (a : ℝ)
    (hdecomp : ∀ x : ℝ, A x = Z x + η x)
    (hA_odd : ∀ n : ℤ, oddProj A ((n : ℝ) / a) = 0)
    (hη_even : ∀ n : ℤ, η (1 - (n : ℝ) / a) = η ((n : ℝ) / a))
    (n : ℤ) :
    oddProj Z ((n : ℝ) / a) = 0 := by
  have hA := hA_odd n
  unfold oddProj at hA ⊢
  rw [hdecomp ((n : ℝ) / a), hdecomp (1 - (n : ℝ) / a), hη_even n] at hA
  linarith

end PaperLean
