import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 11: Functional–Equation Symmetry

- **Section group**: Sections 2–4 — Kernel Construction, Exceptional Set & Lattice Calibration
- **Source line in extracted PDF text**: L2257
- **Formalization status**: Proved

## Paper Statement
```text
Lemma 11 (Functional–Equation Symmetry). For all x ∈ R,


                                                      Ka (1 − x) = Ka (x).
```
-/

namespace PaperLean

/-- Lemma 11: Functional-equation symmetry `K_a(1 - x) = K_a(x)` for any even normalization `N_a`. -/
theorem lemma11_functional_equation_symmetry
    (a : ℝ) (N : ℝ → ℝ) (hN : ∀ x, N (1 - x) = N x) (x : ℝ) :
    cotKernel a N (1 - x) = cotKernel a N x := by
  unfold cotKernel
  have h1 : 1 - (1 - x) = x := by ring
  rw [h1, hN x]
  ring


end PaperLean
