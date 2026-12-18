import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 34: Algebraic Constraint

- **Section group**: Appendices A–B — Symmetry–Lock Deformation & Dependency Map
- **Source line in extracted PDF text**: L7297
- **Formalization status**: Proved

## Paper Statement
```text
Lemma 34 (Algebraic Constraint). Let

                                                                        a2    1
                                  P(S , a) = S − fn (a),     fn (a) =      −a+ ,    n , 0.
                                                                        n     2
Then

                                                P(S , a) = 0 ⇐⇒ S = fn (a).
```
-/

namespace PaperLean

/-- Lemma 34: Algebraic constraint `P(S, a) = 0 ↔ S = f_n(a)`. -/
theorem lemma34_algebraic_constraint (S a : ℂ) (n : ℕ) :
    defP S a n = 0 ↔ S = defFn a n := by
  unfold defP
  exact sub_eq_zero


end PaperLean
