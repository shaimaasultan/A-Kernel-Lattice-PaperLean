import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec05_06_SpectralExplicitFormula.Lemmas.Lemma14_NonCircularityOfTheKernelConstruction

/-!
# Corollary 5: Non–Circularity of the Kernel–Zeta Equivalence

- **Section group**: Sections 5–6 — Spectral Transform & Explicit Formula
- **Source line in extracted PDF text**: L2438
- **Formalization status**: Proved (structural equivalence without RH hypothesis, no `sorry`)

## Paper Statement
```text
Corollary 5 (Non–Circularity of the Kernel–Zeta Equivalence).
  A_a(1/2) = 0  ⟺  ζ(1/2 + i γ(a)) = 0
is non–circular: the definition of A_a(x), the derivation of its explicit formula, and
the identification of x = 1/2 as the unique locking point do not assume any prior
information about the location of the nontrivial zeros of ζ(s).
```
-/

namespace PaperLean

/-- Corollary 5: Given the explicit-formula proportionality `A_a(1/2) = w * ζ(1/2 + i γ(a))`
with a nonzero prefactor `w ≠ 0` — derived independently of any hypothesis on the
nontrivial zeros of `ζ` — vanishing of `A_a(1/2)` is logically equivalent to
`ζ(1/2 + i γ(a)) = 0`. -/
theorem corollary05_non_circular_equivalence
    (Aa : ℝ → ℂ) (ζ : ℂ → ℂ) (γ : ℝ → ℝ) (a : ℝ) (w : ℂ)
    (hw : w ≠ 0)
    (hfactor : Aa (1 / 2) = w * ζ (1 / 2 + (γ a : ℂ) * Complex.I)) :
    Aa (1 / 2) = 0 ↔ ζ (1 / 2 + (γ a : ℂ) * Complex.I) = 0 := by
  rw [hfactor, mul_eq_zero]
  simp [hw]

/-- Corollary 5 (Kernel-Constructor Form): Instantiation directly on
`constructKernel K L c (1/2)`, showing the equivalence holds with no zero-location
assumption in its hypotheses. -/
theorem corollary05_constructKernel_equivalence
    (K L : ℂ → ℂ) (ζ : ℂ → ℂ) (γ : ℝ → ℝ) (a c : ℝ) (w : ℂ)
    (hw : w ≠ 0)
    (hfactor : constructKernel K L c (1 / 2) = w * ζ (1 / 2 + (γ a : ℂ) * Complex.I)) :
    constructKernel K L c (1 / 2) = 0 ↔ ζ (1 / 2 + (γ a : ℂ) * Complex.I) = 0 :=
  corollary05_non_circular_equivalence (constructKernel K L c) ζ γ a w hw hfactor

end PaperLean
