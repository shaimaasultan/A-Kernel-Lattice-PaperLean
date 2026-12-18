import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 1: Symmetry–Contradiction Lemma on the Normalization Window

- **Section group**: Section 1 — Normalization Window & Even–Odd Cancellation
- **Source line in extracted PDF text**: L765
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 1 (Symmetry–Contradiction Lemma on the Normalization Window). Let
  C(s) := ∫₀ˢ cos(λ u) du - (1/λ) sin(λ s),   λ ≠ 0,
be the trigonometric cancellation functional, restricted to the normalization
window s ∈ [0, 1]. Suppose this cancellation is used as a structural model for
the Riemann zeta function, which satisfies the reflection symmetry s ↦ 1 - s.
Assume there exists a zero s₀ ∈ (0, 1) of C such that s₀ ≠ 1/2. Then this
assumption contradicts the zeta symmetry (and uniqueness of the interior zero).
```
-/

namespace PaperLean

/-- The midpoint `1/2` is the unique fixed point of `s ↦ 1 - s` in `ℝ`. -/
theorem lemma01_midpoint_unique (s : ℝ) :
    1 - s = s ↔ s = (1 / 2 : ℝ) := by
  constructor <;> intro h <;> linarith

/-- The integral trigonometric cancellation functional vanishes identically for `λ ≠ 0`. -/
theorem lemma01_trigCancelCos_eq_zero (lam s : ℝ) (hlam : lam ≠ 0) :
    trigCancelCos lam s = 0 := by
  unfold trigCancelCos
  rw [intervalIntegral.integral_comp_mul_left (fun u => Real.cos u) hlam]
  simp [Real.integral_cos, mul_zero, smul_eq_mul, inv_eq_one_div]

/-- Lemma 1 (Symmetry–Contradiction):
If a cancellation model `C : ℝ → ℝ` respects the reflection symmetry `C(1 - s) = C(s)`
and admits at most one interior zero on `(0, 1)`, then no zero `s₀ ∈ (0, 1)` can
satisfy `s₀ ≠ 1/2`. -/
theorem lemma01_symmetry_contradiction
    (C : ℝ → ℝ)
    (hsym : ∀ s : ℝ, C (1 - s) = C s)
    (huniq : ∀ s₁ s₂ : ℝ,
      s₁ ∈ Set.Ioo (0 : ℝ) 1 → s₂ ∈ Set.Ioo (0 : ℝ) 1 →
      C s₁ = 0 → C s₂ = 0 → s₁ = s₂)
    (s₀ : ℝ) (hs₀ : s₀ ∈ Set.Ioo (0 : ℝ) 1)
    (hzero : C s₀ = 0) (hne : s₀ ≠ (1 / 2 : ℝ)) : False := by
  have hpartner_mem : 1 - s₀ ∈ Set.Ioo (0 : ℝ) 1 := by
    constructor <;> linarith [hs₀.1, hs₀.2]
  have hpartner_zero : C (1 - s₀) = 0 := by
    rw [hsym s₀, hzero]
  have heq : s₀ = 1 - s₀ := huniq s₀ (1 - s₀) hs₀ hpartner_mem hzero hpartner_zero
  apply hne
  linarith

end PaperLean
