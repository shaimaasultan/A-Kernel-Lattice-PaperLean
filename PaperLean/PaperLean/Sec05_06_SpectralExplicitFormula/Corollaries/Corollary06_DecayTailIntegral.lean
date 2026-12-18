import Mathlib
import PaperLean.Basic.Definitions

/-!
# Corollary 6: Decay of the Tail Integral

- **Section group**: Sections 5–6 — Spectral Transform & Explicit Formula
- **Source line in extracted PDF text**: L2521
- **Formalization status**: Proved (exact finite-interval bound, no `sorry`)

## Paper Statement
```text
Corollary 6 (Decay of the tail integral). For any C ≥ 0, T > 0, and integer
N ≥ 2, integrating C / t^N on [T, R] (for any R ≥ T) gives
  ∫ₜ=T^R C / t^N dt ≤ C / T^(N - 1).
```
-/

namespace PaperLean

/-- Corollary 6: Quantitative decay bound for the finite tail integral of `C * t^(-N)`
over `[T, R]` (`T > 0`, `R ≥ T`, `N ≥ 2`, `C ≥ 0`). -/
theorem corollary06_decay_tail_integral
    (C T R : ℝ) (N : ℕ)
    (hC : 0 ≤ C) (hT : 0 < T) (hR : T ≤ R) (hN : 2 ≤ N) :
    (∫ t in T..R, C * t ^ (-(N : ℝ))) ≤ C / T ^ (N - 1) := by
  have hne : -(N : ℝ) ≠ -1 := by
    intro h
    have h1 : (N : ℝ) = 1 := by linarith
    have : N = 1 := by exact_mod_cast h1
    omega
  have h0 : (0 : ℝ) ∉ Set.uIcc T R := by
    rw [Set.uIcc_of_le hR]
    intro hmem
    linarith [hmem.1]
  rw [intervalIntegral.integral_const_mul, integral_rpow (Or.inr ⟨hne, h0⟩)]
  have hexp : -(N : ℝ) + 1 = -((N - 1 : ℕ) : ℝ) := by
    have hcast : ((N - 1 : ℕ) : ℝ) = (N : ℝ) - 1 := by
      exact Nat.cast_sub (by omega : 1 ≤ N)
    linarith
  rw [hexp]
  have hpos_m : (0 : ℝ) < ((N - 1 : ℕ) : ℝ) := by
    exact_mod_cast (by omega : 0 < N - 1)
  have hR_nonneg : 0 ≤ R ^ (-((N - 1 : ℕ) : ℝ)) :=
    Real.rpow_nonneg (by linarith) _
  have hT_eq : T ^ (-((N - 1 : ℕ) : ℝ)) = (T ^ (N - 1))⁻¹ := by
    rw [Real.rpow_neg hT.le, Real.rpow_natCast]
  have hnum : (R ^ (-((N - 1 : ℕ) : ℝ)) - T ^ (-((N - 1 : ℕ) : ℝ))) /
      (-((N - 1 : ℕ) : ℝ)) =
      (T ^ (-((N - 1 : ℕ) : ℝ)) - R ^ (-((N - 1 : ℕ) : ℝ))) /
      (((N - 1 : ℕ) : ℝ)) := by ring
  rw [hnum, hT_eq]
  have hge1 : (1 : ℝ) ≤ ((N - 1 : ℕ) : ℝ) := by
    exact_mod_cast (by omega : 1 ≤ N - 1)
  have hfrac : ((T ^ (N - 1))⁻¹ - R ^ (-((N - 1 : ℕ) : ℝ))) / ((N - 1 : ℕ) : ℝ) ≤
      (T ^ (N - 1))⁻¹ := by
    have hsub : (T ^ (N - 1))⁻¹ - R ^ (-((N - 1 : ℕ) : ℝ)) ≤ (T ^ (N - 1))⁻¹ := by
      linarith
    have hdiv : ((T ^ (N - 1))⁻¹ - R ^ (-((N - 1 : ℕ) : ℝ))) / ((N - 1 : ℕ) : ℝ) ≤
        (T ^ (N - 1))⁻¹ / ((N - 1 : ℕ) : ℝ) :=
      div_le_div_of_nonneg_right hsub hpos_m.le
    have hle1 : (T ^ (N - 1))⁻¹ / ((N - 1 : ℕ) : ℝ) ≤ (T ^ (N - 1))⁻¹ :=
      div_le_self (inv_nonneg.mpr (pow_nonneg hT.le _)) hge1
    linarith
  calc C * (((T ^ (N - 1))⁻¹ - R ^ (-((N - 1 : ℕ) : ℝ))) / ((N - 1 : ℕ) : ℝ))
      ≤ C * (T ^ (N - 1))⁻¹ := mul_le_mul_of_nonneg_left hfrac hC
    _ = C / T ^ (N - 1) := by ring

end PaperLean
