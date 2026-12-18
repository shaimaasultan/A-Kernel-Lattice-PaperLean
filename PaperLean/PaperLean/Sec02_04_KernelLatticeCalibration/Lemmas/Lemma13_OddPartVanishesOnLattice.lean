import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 13: Odd Part Vanishes on the Lattice

- **Section group**: Sections 2–4 — Kernel Construction, Exceptional Set & Lattice Calibration
- **Source line in extracted PDF text**: L2321
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 13 (Odd Part Vanishes on the Lattice). For all n ∈ ℤ,
  A_{a, odd}(n / a) = 0.
Proof: At lattice points x = n / a calibrated to a constant value c, the
involution x ↦ 1 - x preserves the constant value, so the odd projection
(A(x) - A(1 - x)) / 2 vanishes identically on the lattice.
```
-/

namespace PaperLean

/-- Lemma 13: Whenever `A` takes the same constant value `c` at both `n / a` and
`1 - n / a` (e.g., calibrated to `-1/2` on the lattice), its odd projection vanishes. -/
theorem lemma13_odd_part_vanishes_on_lattice
    (A : ℝ → ℝ) (a c : ℝ) (n : ℤ)
    (h1 : A ((n : ℝ) / a) = c)
    (h2 : A (1 - (n : ℝ) / a) = c) :
    oddProj A ((n : ℝ) / a) = 0 := by
  unfold oddProj
  rw [h1, h2]
  ring

end PaperLean
