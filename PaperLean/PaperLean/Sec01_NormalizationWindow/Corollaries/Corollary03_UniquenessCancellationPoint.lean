import Mathlib
import PaperLean.Basic.Definitions
import PaperLean.Sec01_NormalizationWindow.Lemmas.Lemma01_SymmetryContradiction
import PaperLean.Sec01_NormalizationWindow.Lemmas.Lemma03_NecessityNormalizationWindow

/-!
# Corollary 3: Structural Uniqueness of the Cancellation Point

- **Section group**: Section 1 — Normalization Window & Even–Odd Cancellation
- **Source line in extracted PDF text**: L1218
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Corollary 3 (Structural Uniqueness of the Cancellation Point). For the harmonic
pair (cos(π u), sin(π u)), the half-interval integral satisfies
  ∫₀^{s/2} cos(π u) du = (1/π) sin(π s / 2),
and under reflection symmetry s ↦ 1 - s with uniqueness on (0, 1), the only
structurally admissible cancellation point in (0, 1) is s = 1/2.
```
-/

namespace PaperLean

/-- Harmonic half-interval integral identity with exact `1 / π` factor. -/
theorem corollary03_harmonic_half_integral (s : ℝ) :
    (∫ u in (0 : ℝ)..(s / 2), Real.cos (Real.pi * u)) =
      (1 / Real.pi) * Real.sin (Real.pi * s / 2) := by
  have hpi : (Real.pi : ℝ) ≠ 0 := Real.pi_ne_zero
  rw [lemma03_integral_cos_mul Real.pi (s / 2) hpi]
  congr 2
  ring

/-- Corollary 3 (Structural Uniqueness of the Cancellation Point):
Within any reflection-symmetric cancellation model having at most one interior
zero on `(0, 1)`, every interior zero equals `1/2`. -/
theorem corollary03_unique_cancellation_point
    (C : ℝ → ℝ)
    (hsym : ∀ s : ℝ, C (1 - s) = C s)
    (huniq : ∀ s₁ s₂ : ℝ,
      s₁ ∈ Set.Ioo (0 : ℝ) 1 → s₂ ∈ Set.Ioo (0 : ℝ) 1 →
      C s₁ = 0 → C s₂ = 0 → s₁ = s₂)
    (s : ℝ) (hs : s ∈ Set.Ioo (0 : ℝ) 1) (hzero : C s = 0) :
    s = (1 / 2 : ℝ) := by
  by_contra hne
  exact lemma01_symmetry_contradiction C hsym huniq s hs hzero hne

end PaperLean
