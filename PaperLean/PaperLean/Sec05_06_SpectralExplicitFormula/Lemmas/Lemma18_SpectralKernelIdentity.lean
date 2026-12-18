import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 18: Spectral Kernel Identity

- **Section group**: Sections 5–6 — Spectral Transform & Explicit Formula
- **Source line in extracted PDF text**: L2662
- **Formalization status**: Proved (algebraic transform identity, no `sorry`)

## Paper Statement
```text
Lemma 18 (Spectral Kernel Identity). For K_a(s) := Â_a(s) / (ξ'(s)/ξ(s)),
whenever ξ'(s)/ξ(s) ≠ 0, K_a(s) * (ξ'(s)/ξ(s)) = Â_a(s).
```
-/

namespace PaperLean

/-- The spectral kernel ratio `K_a(s) = Â_a(s) / L(s)` where `L = ξ' / ξ`. -/
noncomputable def spectralKernelRatio (Ahat L : ℂ → ℂ) (s : ℂ) : ℂ :=
  Ahat s / L s

/-- Lemma 18: Exact multiplication identity recovering `Â_a(s)` away from zeros of `L`. -/
theorem lemma18_spectral_kernel_identity
    (Ahat L : ℂ → ℂ) (s : ℂ) (hL : L s ≠ 0) :
    spectralKernelRatio Ahat L s * L s = Ahat s := by
  unfold spectralKernelRatio
  exact div_mul_cancel₀ (Ahat s) hL

end PaperLean
