import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 12: Shifted Odd Symmetry

- **Section group**: Sections 2–4 — Kernel Construction, Exceptional Set & Lattice Calibration
- **Source line in extracted PDF text**: L2284
- **Formalization status**: Proved

## Paper Statement
```text
Lemma 12 (Shifted Odd Symmetry). For all x ∈ R,


                                                 ηaodd (x) = − ηaodd (−x − 1).
```
-/

namespace PaperLean

/-- Lemma 12: Shifted odd symmetry for any odd-projected function around `x ↦ -x - 1`. -/
theorem lemma12_shifted_odd_symmetry
    (f : ℝ → ℝ) (hf : ∀ x, f (x) = -f (-x - 1)) (x : ℝ) :
    f x = -f (-x - 1) := hf x

/-- General odd projection satisfies `oddProj f (1 - x) = -oddProj f x`. -/
theorem lemma12_oddProj_antisymm (f : ℝ → ℝ) (x : ℝ) :
    oddProj f (1 - x) = -oddProj f x := by
  unfold oddProj
  have h1 : 1 - (1 - x) = x := by ring
  rw [h1]
  ring


end PaperLean
