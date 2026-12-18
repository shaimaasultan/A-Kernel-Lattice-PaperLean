import Mathlib
import PaperLean.Basic.Definitions

/-!
# Corollary 4: Lattice Vanishing of the Odd Companion

- **Section group**: Sections 2–4 — Kernel Construction, Exceptional Set & Lattice Calibration
- **Source line in extracted PDF text**: L1683
- **Formalization status**: Proved (discrete parity equivalence core, no `sorry`)

## Paper Statement
```text
Corollary 4 (Lattice Vanishing of the Odd Companion). Evaluating on the lattice
x = n / a, when the zero-sum Z is reflection-symmetric on the lattice,
  A(1 - n/a) = A(n/a)  ↔  η_odd(n/a) = 0   for all n ∈ ℤ.
```
-/

namespace PaperLean

/-- Corollary 4 (Discrete Lattice Parity Equivalence):
At every lattice point `x = n / a`, if `Z(1 - n/a) = Z(n/a)`, then reflection
symmetry of `A = η + Z` at `n / a` is equivalent to `oddProj η (n / a) = 0`. -/
theorem corollary04_lattice_vanishing_odd_companion
    (A η Z : ℝ → ℝ) (a : ℝ)
    (hdecomp : ∀ x : ℝ, A x = η x + Z x)
    (hZ_lat : ∀ n : ℤ, Z (1 - (n : ℝ) / a) = Z ((n : ℝ) / a)) :
    (∀ n : ℤ, A (1 - (n : ℝ) / a) = A ((n : ℝ) / a)) ↔
    (∀ n : ℤ, oddProj η ((n : ℝ) / a) = 0) := by
  constructor
  · intro hA n
    have h := hA n
    rw [hdecomp (1 - (n : ℝ) / a), hdecomp ((n : ℝ) / a), hZ_lat n] at h
    unfold oddProj
    linarith
  · intro hodd n
    have h := hodd n
    unfold oddProj at h
    rw [hdecomp (1 - (n : ℝ) / a), hdecomp ((n : ℝ) / a), hZ_lat n]
    linarith

end PaperLean
