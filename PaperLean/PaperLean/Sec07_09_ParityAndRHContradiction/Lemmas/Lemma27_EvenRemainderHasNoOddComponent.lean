import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 27: Even Remainder Has No Odd Component

- **Section group**: Sections 7–9 — Parity Separation, RH Contradiction & Main Equivalence
- **Source line in extracted PDF text**: L3179
- **Formalization status**: Proved

## Paper Statement
```text
Lemma 27 (Even Remainder Has No Odd Component).

                                                                   ηa,odd (x) = 0.                           (6.13)
```
-/

namespace PaperLean

/-- Lemma 27: Any even remainder (`η(1 - x) = η(x)`) has identically vanishing odd projection. -/
theorem lemma27_even_remainder_no_odd_part
    (η : ℝ → ℝ) (hη : ∀ x, η (1 - x) = η x) (x : ℝ) :
    oddProj η x = 0 := by
  unfold oddProj
  rw [hη x]
  ring


end PaperLean
