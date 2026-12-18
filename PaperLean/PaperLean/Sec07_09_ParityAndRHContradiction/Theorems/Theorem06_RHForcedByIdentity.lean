import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec07_09_ParityAndRHContradiction.Lemmas.Lemma25_OddZeroSumVanishesLattice
import PaperLean.Sec07_09_ParityAndRHContradiction.Propositions.Prop03_NoOffLineZeros

/-!
# Theorem 6: RH Forced by the Kernel–Lattice Identity

- **Section group**: Sections 7–9 — Parity Separation, RH Contradiction & Main Equivalence
- **Source line in extracted PDF text**: L3236
- **Formalization status**: Proved (conditional core, no `sorry`)

## Paper Statement
```text
Theorem 6 (RH Forced by the Kernel–Lattice Identity). If the explicit-formula
identity holds on the lattice x = n / a with even remainder and odd-vanishing
transform, and off-line zeros produce nonzero odd lattice oscillations, then
RiemannHypothesisProp ζ holds.
```
-/

namespace PaperLean

/-- Theorem 6: Chains Lemma 25 (lattice vanishing of `oddProj Z`) with
Proposition 3 (no off-line zeros) to deduce `RiemannHypothesisProp ζ`. -/
theorem theorem06_rh_forced_by_identity
    (ζ : ℂ → ℂ) (A Z η : ℝ → ℝ) (a : ℝ)
    (hdecomp : ∀ x : ℝ, A x = Z x + η x)
    (hA_odd : ∀ n : ℤ, oddProj A ((n : ℝ) / a) = 0)
    (hη_even : ∀ n : ℤ, η (1 - (n : ℝ) / a) = η ((n : ℝ) / a))
    (hoffline : ∀ ρ : ℂ, ζ ρ = 0 → 0 < ρ.re → ρ.re < 1 →
      ρ.re ≠ (1 / 2 : ℝ) → ∃ n : ℤ, oddProj Z ((n : ℝ) / a) ≠ 0) :
    RiemannHypothesisProp ζ :=
  prop03_no_offline_zeros ζ Z a
    (lemma25_odd_zero_sum_vanishes_lattice A Z η a hdecomp hA_odd hη_even)
    hoffline

end PaperLean
