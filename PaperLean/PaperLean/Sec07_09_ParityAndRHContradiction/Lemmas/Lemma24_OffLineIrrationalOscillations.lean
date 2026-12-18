import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 24: Off–Line Zeros Produce Irrational–Frequency Odd Oscillations

- **Section group**: Sections 7–9 — Parity Separation, RH Contradiction & Main Equivalence
- **Source line in extracted PDF text**: L3071
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 24 (Off–Line Zeros Produce Irrational–Frequency Odd Oscillations).
If β ≠ 0 and the frequency ω = (1/2 + β) / a is not an integer multiple of π,
then the modulated odd oscillation exp(-γ n / a) * sin(ω n) is nonzero for
some integer n (in fact already at n = 1).
```
-/

namespace PaperLean

/-- Lemma 24: A non-resonant frequency (`∀ k : ℤ, ω ≠ k * π`) produces a strictly
nonzero exponentially modulated sine oscillation on the integer lattice. -/
theorem lemma24_offline_irrational_oscillation
    (ω γ a : ℝ) (hω : ∀ k : ℤ, ω ≠ k * Real.pi) :
    ∃ n : ℤ, Real.exp (-(γ * (n : ℝ) / a)) * Real.sin (ω * (n : ℝ)) ≠ 0 := by
  refine ⟨1, ?_⟩
  apply mul_ne_zero (Real.exp_ne_zero _)
  simp only [Int.cast_one, mul_one]
  intro hsin
  obtain ⟨k, hk⟩ := Real.sin_eq_zero_iff.mp hsin
  exact hω k hk.symm

end PaperLean
