import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 22: Constructive Existence of the Calibration Kernel `N_a`

- **Section group**: Sections 5–6 — Spectral Transform & Explicit Formula
- **Source line in extracted PDF text**: L2926
- **Formalization status**: Proved (pointwise construction & parity, no `sorry`)

## Paper Statement
```text
Lemma 22 (Constructive existence of the calibration kernel N_a). Given an even
target A_a and an even nonvanishing denominator D_a, setting
  N_a(x) := -A_a(x) / D_a(x)
yields an even function satisfying A_a(x) = -D_a(x) * N_a(x).
```
-/

namespace PaperLean

/-- Pointwise calibration function `N_a(x) = -A_a(x) / D_a(x)`. -/
noncomputable def calibN (Aa Da : ℝ → ℝ) (x : ℝ) : ℝ :=
  -Aa x / Da x

/-- Lemma 22 (Calibration Identity): `-D_a(x) * N_a(x) = A_a(x)` whenever `D_a(x) ≠ 0`. -/
theorem lemma22_calibration_identity
    (Aa Da : ℝ → ℝ) (x : ℝ) (hD : Da x ≠ 0) :
    -Da x * calibN Aa Da x = Aa x := by
  unfold calibN
  field_simp [hD]

/-- Lemma 22 (Evenness Preservation): If `A_a` and `D_a` are invariant under
`x ↦ 1 - x`, then `N_a` is also invariant under `x ↦ 1 - x`. -/
theorem lemma22_calibration_even
    (Aa Da : ℝ → ℝ)
    (hA : ∀ x, Aa (1 - x) = Aa x)
    (hD : ∀ x, Da (1 - x) = Da x) (x : ℝ) :
    calibN Aa Da (1 - x) = calibN Aa Da x := by
  unfold calibN
  rw [hA x, hD x]

end PaperLean
