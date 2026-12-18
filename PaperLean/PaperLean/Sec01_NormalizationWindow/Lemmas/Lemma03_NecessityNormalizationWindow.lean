import Mathlib
import PaperLean.Basic.Definitions

/-!
# Lemma 3: Necessity of the Normalization Window for the General Integral Form

- **Section group**: Section 1 — Normalization Window & Even–Odd Cancellation
- **Source line in extracted PDF text**: L814
- **Formalization status**: Proved (no `sorry`)

## Paper Statement
```text
Lemma 3 (Necessity of the Normalization Window for the General Integral Form).
For any real λ ≠ 0, the trigonometric identity
  ∫₀ˢ cos(λ u) du = (1/λ) sin(λ s)
holds for all real s. When this relation is used as a structural cancellation
model, the interval [0, 1] is a necessary normalization window: outside [0, 1],
the zero set s_k = k π / λ repeats periodically with period π / |λ|.
```
-/

namespace PaperLean

/-- Fundamental integral identity for any `λ ≠ 0` and `s ∈ ℝ`. -/
theorem lemma03_integral_cos_mul (lam s : ℝ) (hlam : lam ≠ 0) :
    (∫ u in (0 : ℝ)..s, Real.cos (lam * u)) = (1 / lam) * Real.sin (lam * s) := by
  rw [intervalIntegral.integral_comp_mul_left (fun u => Real.cos u) hlam]
  simp [Real.integral_cos, mul_zero, smul_eq_mul, inv_eq_one_div]

/-- Exact characterization of the zeros of `s ↦ sin (λ s)` for `λ ≠ 0`. -/
theorem lemma03_sin_zero_iff (lam s : ℝ) (hlam : lam ≠ 0) :
    Real.sin (lam * s) = 0 ↔ ∃ k : ℤ, s = k * Real.pi / lam := by
  rw [Real.sin_eq_zero_iff]
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨k, ?_⟩
    field_simp [hlam]
    linarith
  · rintro ⟨k, rfl⟩
    refine ⟨k, ?_⟩
    field_simp [hlam]

/-- Periodicity of the zero set of `sin (λ s)` under shifts by `k π / λ`. -/
theorem lemma03_periodicity_zero_set (lam s : ℝ) (hlam : lam ≠ 0) (k : ℤ) :
    Real.sin (lam * (s + k * Real.pi / lam)) = 0 ↔ Real.sin (lam * s) = 0 := by
  have harg : lam * (s + k * Real.pi / lam) = lam * s + k * Real.pi := by
    field_simp [hlam]
  rw [harg, Real.sin_add_int_mul_pi]
  simp

end PaperLean
