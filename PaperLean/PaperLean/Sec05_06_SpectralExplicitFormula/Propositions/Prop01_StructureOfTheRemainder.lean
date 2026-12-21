import Mathlib
import PaperLean.Basic.Definitions

/-!
# Proposition 1: Structure of the Remainder `η_a(x)`

- **Section group**: Sections 5–6 — Spectral Transform & Explicit Formula
- **Source line in extracted PDF text**: L2860
- **Formalization status**: Proved (evenness of the remainder decomposition; no `sorry`)

## Paper Statement
```text
Proposition 1 (Structure of the Remainder). The remainder η_a(x) is an even function of x,
expressible as
  η_a(x) = ∑_{n=1}^{∞} α_n cos(2nax) + c₀ + c₁ cos(ax) + c₂ sin(ax) + R_a(x),
where R_a(x) is smooth and even.
```

## Formalization Note
Because `sin(ax)` is odd while all other terms are even, the remainder `η_a` is even
**iff** `c₂ sin(ax) = 0` for all `x` (in particular, `c₂ = 0`). We prove the exact
evenness theorem for any finite truncation `M` under `c₂ = 0` and evenness of `R_a`.
-/

namespace PaperLean

/-- Truncated remainder decomposition matching Proposition 1. -/
noncomputable def remainderDecomp
    (α : ℕ → ℝ) (c₀ c₁ c₂ a : ℝ) (M : ℕ) (Ra : ℝ → ℝ) (x : ℝ) : ℝ :=
  (∑ n ∈ Finset.range M, α n * Real.cos (2 * (n : ℝ) * a * x)) +
    c₀ + c₁ * Real.cos (a * x) + c₂ * Real.sin (a * x) + Ra x

/-- Proposition 1 (Evenness): If `c₂ = 0` and `R_a` is even (`R_a(-x) = R_a(x)`),
then `remainderDecomp` is an even function of `x`. -/
theorem proposition01_remainder_even
    (α : ℕ → ℝ) (c₀ c₁ c₂ a : ℝ) (M : ℕ) (Ra : ℝ → ℝ)
    (hc₂ : c₂ = 0)
    (hRa : ∀ x : ℝ, Ra (-x) = Ra x) (x : ℝ) :
    remainderDecomp α c₀ c₁ c₂ a M Ra (-x) =
      remainderDecomp α c₀ c₁ c₂ a M Ra x := by
  unfold remainderDecomp
  have hsum : (∑ n ∈ Finset.range M, α n * Real.cos (2 * (n : ℝ) * a * -x)) =
      ∑ n ∈ Finset.range M, α n * Real.cos (2 * (n : ℝ) * a * x) := by
    apply Finset.sum_congr rfl
    intro n _
    have : 2 * (n : ℝ) * a * -x = -(2 * (n : ℝ) * a * x) := by ring
    rw [this, Real.cos_neg]
  have hcos : a * -x = -(a * x) := by ring
  rw [hsum, hc₂, hcos, Real.cos_neg, hRa x]
  ring

/-- Proposition 1 (Necessity of `c₂ = 0` for Evenness): If `remainderDecomp` is even
and `R_a` is even, then `c₂ * sin(a * x) = 0` for every `x : ℝ`. -/
theorem proposition01_odd_term_vanishes
    (α : ℕ → ℝ) (c₀ c₁ c₂ a : ℝ) (M : ℕ) (Ra : ℝ → ℝ)
    (hη : ∀ x : ℝ, remainderDecomp α c₀ c₁ c₂ a M Ra (-x) =
      remainderDecomp α c₀ c₁ c₂ a M Ra x)
    (hRa : ∀ x : ℝ, Ra (-x) = Ra x) (x : ℝ) :
    c₂ * Real.sin (a * x) = 0 := by
  have h := hη x
  unfold remainderDecomp at h
  have hsum : (∑ n ∈ Finset.range M, α n * Real.cos (2 * (n : ℝ) * a * -x)) =
      ∑ n ∈ Finset.range M, α n * Real.cos (2 * (n : ℝ) * a * x) := by
    apply Finset.sum_congr rfl
    intro n _
    have : 2 * (n : ℝ) * a * -x = -(2 * (n : ℝ) * a * x) := by ring
    rw [this, Real.cos_neg]
  have hcos : a * -x = -(a * x) := by ring
  rw [hsum, hcos, Real.cos_neg, Real.sin_neg, hRa x] at h
  linarith

/-- Infinite-series remainder decomposition matching Proposition 1 literally. -/
noncomputable def remainderSeries
    (α : ℕ → ℝ) (c₀ c₁ c₂ a : ℝ) (Ra : ℝ → ℝ) (x : ℝ) : ℝ :=
  (∑' n : ℕ, α n * Real.cos (2 * (n : ℝ) * a * x)) +
    c₀ + c₁ * Real.cos (a * x) + c₂ * Real.sin (a * x) + Ra x

/-- Proposition 1 (Infinite-Series Evenness): If `c₂ = 0` and `R_a` is even, then
`remainderSeries` is pointwise even under `x ↦ -x` (via `tsum_congr` and `Real.cos_neg`). -/
theorem proposition01_series_even
    (α : ℕ → ℝ) (c₀ c₁ c₂ a : ℝ) (Ra : ℝ → ℝ)
    (hc₂ : c₂ = 0)
    (hRa : ∀ x : ℝ, Ra (-x) = Ra x) (x : ℝ) :
    remainderSeries α c₀ c₁ c₂ a Ra (-x) =
      remainderSeries α c₀ c₁ c₂ a Ra x := by
  unfold remainderSeries
  have hsum : (∑' n : ℕ, α n * Real.cos (2 * (n : ℝ) * a * -x)) =
      ∑' n : ℕ, α n * Real.cos (2 * (n : ℝ) * a * x) := by
    apply tsum_congr
    intro n
    have : 2 * (n : ℝ) * a * -x = -(2 * (n : ℝ) * a * x) := by ring
    rw [this, Real.cos_neg]
  have hcos : a * -x = -(a * x) := by ring
  rw [hsum, hc₂, hcos, Real.cos_neg, hRa x]
  ring

end PaperLean
