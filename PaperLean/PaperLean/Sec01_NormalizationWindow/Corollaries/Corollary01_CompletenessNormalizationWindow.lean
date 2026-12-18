import Mathlib
import PaperLean.Basic.Definitions

/-!
# Corollary 1: Completeness of the Normalization Window

- **Section group**: Section 1 — Normalization Window & Even–Odd Cancellation
- **Source line in extracted PDF text**: L898
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Corollary 1 (Completeness of the Normalization Window). Let λ ≠ 0 and consider
the trigonometric cancellation model based on ∫₀ˢ cos(λ u) du = (1/λ) sin(λ s).
Then the normalization window [0, 1] is structurally complete for the zero set:
every admissible zero of the model is either contained in [0, 1] or is a
periodic translate of a zero in [0, 1].
```
-/

namespace PaperLean

/-- Every zero of `sin (λ s)` is an integer multiple of `π / λ` translated from `0 ∈ [0, 1]`. -/
theorem corollary01_periodic_translate_from_zero (lam s : ℝ) (hlam : lam ≠ 0)
    (hs : Real.sin (lam * s) = 0) :
    ∃ k : ℤ, s = 0 + k * Real.pi / lam := by
  rw [Real.sin_eq_zero_iff] at hs
  obtain ⟨k, hk⟩ := hs
  refine ⟨k, ?_⟩
  field_simp [hlam]
  linarith

/-- Corollary 1 (Completeness of the Normalization Window `[0, 1]`):
For any `λ ≠ 0` and `s ∈ ℝ`, `sin (λ s) = 0` if and only if `s` is a periodic
translate (by `k π / λ`, `k ∈ ℤ`) of a zero `s₀ ∈ [0, 1]`. -/
theorem corollary01_completeness_window (lam s : ℝ) (hlam : lam ≠ 0) :
    Real.sin (lam * s) = 0 ↔
      ∃ s₀ ∈ Set.Icc (0 : ℝ) 1, ∃ k : ℤ,
        Real.sin (lam * s₀) = 0 ∧ s = s₀ + k * Real.pi / lam := by
  constructor
  · intro hs
    obtain ⟨k, hk⟩ := corollary01_periodic_translate_from_zero lam s hlam hs
    refine ⟨0, ⟨le_rfl, zero_le_one⟩, k, ?_, hk⟩
    simp
  · rintro ⟨s₀, _, k, hs₀, rfl⟩
    have harg : lam * (s₀ + k * Real.pi / lam) = lam * s₀ + k * Real.pi := by
      field_simp [hlam]
    rw [harg, Real.sin_add_int_mul_pi]
    simp [hs₀]

end PaperLean
