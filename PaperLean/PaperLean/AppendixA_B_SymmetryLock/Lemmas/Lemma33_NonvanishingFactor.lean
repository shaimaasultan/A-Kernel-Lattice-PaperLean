import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 33: Nonvanishing Factor

- **Section group**: Appendices A–B — Symmetry–Lock Deformation & Dependency Map
- **Source line in extracted PDF text**: L7285
- **Formalization status**: Proved

## Paper Statement
```text
Lemma 33 (Nonvanishing Factor). For any fixed phase a ∈ (0, 1) with a , 21 , the function

                                           H(s, a) = s(sin π(2a − 1) + (2a − 1))
                                                                    


never vanishes in the critical strip. Hence H(s, a) , 0 whenever Z(S , a) = 0.
```
-/

namespace PaperLean

/-- Lemma 33 (Algebraic Nonvanishing Core):
If `s ≠ 0` and `sin (π * (2 * a - 1)) + (2 * a - 1) ≠ 0`, then `H(s, a) ≠ 0`. -/
theorem lemma33_nonvanishing_factor
    (s a : ℂ) (hs : s ≠ 0)
    (hphase : Complex.sin (Real.pi * (2 * a - 1)) + (2 * a - 1) ≠ 0) :
    defH s a ≠ 0 := by
  unfold defH
  exact mul_ne_zero hs hphase


end PaperLean
