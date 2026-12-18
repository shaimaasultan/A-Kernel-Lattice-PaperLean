import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 26: Irrational–Frequency Odd Oscillation

- **Section group**: Sections 7–9 — Parity Separation, RH Contradiction & Main Equivalence
- **Source line in extracted PDF text**: L3165
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 26 (Irrational–Frequency Odd Oscillation). If ω / π is irrational, then
sin(ω n) cannot vanish for any nonzero integer n ∈ ℤ \ {0}.
```
-/

namespace PaperLean

/-- Lemma 26: If `ω / π` is irrational, then `sin (ω * n) ≠ 0` for every nonzero integer `n`. -/
theorem lemma26_irrational_frequency_odd_osc
    (ω : ℝ) (hirr : Irrational (ω / Real.pi)) (n : ℤ) (hn : n ≠ 0) :
    Real.sin (ω * (n : ℝ)) ≠ 0 := by
  intro hsin
  obtain ⟨k, hk⟩ := Real.sin_eq_zero_iff.mp hsin
  have hpi : (Real.pi : ℝ) ≠ 0 := Real.pi_ne_zero
  have hn_r : (n : ℝ) ≠ 0 := Int.cast_ne_zero.mpr hn
  have hrat : ω / Real.pi = ((k : ℚ) / (n : ℚ) : ℚ) := by
    push_cast
    field_simp [hpi, hn_r]
    linarith
  exact hirr ⟨(k : ℚ) / (n : ℚ), hrat.symm⟩

end PaperLean
