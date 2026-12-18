import Mathlib
import PaperLean.Basic.Definitions

/-!
# Theorem 2: Parity Equivalence and the Vanishing of the Odd Companion

- **Section group**: Sections 2–4 — Kernel Construction, Exceptional Set & Lattice Calibration
- **Source line in extracted PDF text**: L1660
- **Formalization status**: Proved (parity equivalence core, no `sorry`)

## Paper Statement
```text
Theorem 2 (Parity Equivalence and the Vanishing of the Odd Companion). Let
  A(x) = η(x) + Z(x),   η(x) = η_even(x) + η_odd(x),
where Z(x) is an even zero-sum contribution. Then the following are equivalent:
  - A is even (with respect to x ↦ 1 - x),
  - η is even (with respect to x ↦ 1 - x),
  - the odd companion oddProj η vanishes identically.
```
-/

namespace PaperLean

/-- Theorem 2 (Parity Equivalence Core):
When `A = η + Z` and the zero-sum `Z` is invariant under `x ↦ 1 - x`,
evenness of `A`, evenness of `η`, and identical vanishing of `oddProj η`
are all logically equivalent. -/
theorem theorem02_parity_equivalence
    (A η Z : ℝ → ℝ)
    (hdecomp : ∀ x : ℝ, A x = η x + Z x)
    (hZ_even : ∀ x : ℝ, Z (1 - x) = Z x) :
    ((∀ x : ℝ, A (1 - x) = A x) ↔ (∀ x : ℝ, η (1 - x) = η x)) ∧
    ((∀ x : ℝ, η (1 - x) = η x) ↔ (∀ x : ℝ, oddProj η x = 0)) := by
  constructor
  · constructor
    · intro hA x
      have := hA x
      rw [hdecomp (1 - x), hdecomp x, hZ_even x] at this
      linarith
    · intro hη x
      rw [hdecomp (1 - x), hdecomp x, hη x, hZ_even x]
  · constructor
    · intro hη x
      unfold oddProj
      rw [hη x]
      ring
    · intro hodd x
      have := hodd x
      unfold oddProj at this
      linarith

end PaperLean
