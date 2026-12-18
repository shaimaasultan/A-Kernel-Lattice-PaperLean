import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec05_06_SpectralExplicitFormula.Lemmas.Lemma18_SpectralKernelIdentity

/-!
# Lemma 20: Functional–Equation Symmetry of `K_a`

- **Section group**: Sections 5–6 — Spectral Transform & Explicit Formula
- **Source line in extracted PDF text**: L2706
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 20 (Functional–Equation Symmetry of K_a). If Â_a(1 - s) = Â_a(s) and
L(1 - s) = -L(s) (from ξ(1 - s) = ξ(s)), then
  K_a(1 - s) = -K_a(s).
```
-/

namespace PaperLean

/-- Lemma 20: Anti-symmetry of `K_a = Â_a / L` under `s ↦ 1 - s`. -/
theorem lemma20_functional_eq_symmetry_ka
    (Ahat L : ℂ → ℂ) (s : ℂ)
    (hA_even : Ahat (1 - s) = Ahat s)
    (hL_odd : L (1 - s) = -L s) :
    spectralKernelRatio Ahat L (1 - s) = -spectralKernelRatio Ahat L s := by
  unfold spectralKernelRatio
  rw [hA_even, hL_odd, div_neg]

end PaperLean
