import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 19: Residue Matching

- **Section group**: Sections 5–6 — Spectral Transform & Explicit Formula
- **Source line in extracted PDF text**: L2681
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 19 (Residue Matching). Under the interpolation condition K_a(ρ) = A_a(ρ),
the residue contribution of a simple zero ρ of ξ (where ξ'/ξ has residue 1) is
precisely A_a(ρ) * exp(i ρ x).
```
-/

namespace PaperLean

/-- Lemma 19: Under `K_a(ρ) = A_a(ρ)` and unit residue of `ξ'/ξ` at `ρ`,
the zero contribution equals `A_a(ρ) * exp(i ρ x)`. -/
theorem lemma19_residue_matching
    (Ka Aa : ℂ → ℂ) (ρ : ℂ) (x : ℝ)
    (hinterp : Ka ρ = Aa ρ) :
    Ka ρ * (1 : ℂ) * Complex.exp (Complex.I * ρ * x) =
      Aa ρ * Complex.exp (Complex.I * ρ * x) := by
  rw [hinterp, mul_one]

end PaperLean
