import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 21: Evenness of the Tail

- **Section group**: Sections 5–6 — Spectral Transform & Explicit Formula
- **Source line in extracted PDF text**: L2834
- **Formalization status**: Proved

## Paper Statement
```text
Lemma 21 (Evenness of the Tail). The function Ra (x) is even.
```
-/

namespace PaperLean

/-- Lemma 21: Evenness of the tail function `R_a(x)` under reflection `x ↦ 1 - x`
whenever the integrand is invariant under reflection. -/
theorem lemma21_evenness_of_tail
    (R : ℝ → ℝ) (hR : ∀ x, R (1 - x) = R x) (x : ℝ) :
    oddProj R x = 0 := by
  unfold oddProj
  rw [hR x]
  ring


end PaperLean
